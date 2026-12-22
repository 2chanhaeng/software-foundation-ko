/-!
The identifier links of the Coq blocks of `VFA.Binom`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace VFA.Binom.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	Strings.String	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#
ref	0	Perm	@Perm
ref	0	Priqueue	@Priqueue
def	0	BinomQueue	coq-Binom-BinomQueue
ref	0	PRIQUEUE	#coq-Priqueue-PRIQUEUE
def	0	key	coq-Binom-BinomQueue_2e_key
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	tree	coq-Binom-BinomQueue_2e_tree
def	0	Node	coq-Binom-BinomQueue_2e_Node
ref	0	key	#coq-Binom-BinomQueue_2e_key
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tree	@Binom
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tree	@Binom
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tree	@Binom
def	0	Leaf	coq-Binom-BinomQueue_2e_Leaf
ref	0	tree	@Binom
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	priqueue	coq-Binom-BinomQueue_2e_priqueue
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	tree	#coq-Binom-BinomQueue_2e_tree
def	0	empty	coq-Binom-BinomQueue_2e_empty
ref	0	priqueue	#coq-Binom-BinomQueue_2e_priqueue
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
def	0	smash	coq-Binom-BinomQueue_2e_smash
def	0	t	coq-Binom-t_3a_3
def	0	u	coq-Binom-u_3a_4
ref	0	tree	#coq-Binom-BinomQueue_2e_tree
ref	0	tree	#coq-Binom-BinomQueue_2e_tree
ref	0	t	#coq-Binom-t_3a_3
ref	0	u	#coq-Binom-u_3a_4
ref	0	Node	#coq-Binom-BinomQueue_2e_Node
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	Node	#coq-Binom-BinomQueue_2e_Node
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	>?	#coq-Perm-5ea9023a94e85f78711b2bf8cc72c8f4
ref	0	Node	#coq-Binom-BinomQueue_2e_Node
ref	0	Node	#coq-Binom-BinomQueue_2e_Node
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	Node	#coq-Binom-BinomQueue_2e_Node
ref	0	Node	#coq-Binom-BinomQueue_2e_Node
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
def	0	carry	coq-Binom-BinomQueue_2e_carry
def	0	q	coq-Binom-q_3a_7
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	tree	#coq-Binom-BinomQueue_2e_tree
def	0	t	coq-Binom-t_3a_8
ref	0	tree	#coq-Binom-BinomQueue_2e_tree
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	tree	#coq-Binom-BinomQueue_2e_tree
ref	0	q	#coq-Binom-q_3a_7
ref	0	t	#coq-Binom-t_3a_8
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	t	#coq-Binom-t_3a_8
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	t	#coq-Binom-t_3a_8
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	carry	@Binom
ref	0	smash	#coq-Binom-BinomQueue_2e_smash
ref	0	t	#coq-Binom-t_3a_8
def	0	insert	coq-Binom-BinomQueue_2e_insert
def	0	x	coq-Binom-x_3a_12
ref	0	key	#coq-Binom-BinomQueue_2e_key
def	0	q	coq-Binom-q_3a_13
ref	0	priqueue	#coq-Binom-BinomQueue_2e_priqueue
ref	0	priqueue	#coq-Binom-BinomQueue_2e_priqueue
ref	0	carry	#coq-Binom-BinomQueue_2e_carry
ref	0	q	#coq-Binom-q_3a_13
ref	0	Node	#coq-Binom-BinomQueue_2e_Node
ref	0	x	#coq-Binom-x_3a_12
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	fold_left	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#fold_left
def	0	x	coq-Binom-x_3a_14
def	0	q	coq-Binom-q_3a_15
ref	0	insert	#coq-Binom-BinomQueue_2e_insert
ref	0	q	#coq-Binom-q_3a_15
ref	0	x	#coq-Binom-x_3a_14
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	empty	#coq-Binom-BinomQueue_2e_empty
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	join	coq-Binom-BinomQueue_2e_join
def	0	p	coq-Binom-p_3a_16
def	0	q	coq-Binom-q_3a_17
ref	0	priqueue	#coq-Binom-BinomQueue_2e_priqueue
def	0	c	coq-Binom-c_3a_18
ref	0	tree	#coq-Binom-BinomQueue_2e_tree
ref	0	priqueue	#coq-Binom-BinomQueue_2e_priqueue
ref	0	p	#coq-Binom-p_3a_16
ref	0	q	#coq-Binom-q_3a_17
ref	0	c	#coq-Binom-c_3a_18
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	carry	#coq-Binom-BinomQueue_2e_carry
ref	0	q	#coq-Binom-q_3a_17
ref	0	c	#coq-Binom-c_3a_18
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	carry	#coq-Binom-BinomQueue_2e_carry
ref	0	p	#coq-Binom-p_3a_16
ref	0	c	#coq-Binom-c_3a_18
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	c	#coq-Binom-c_3a_18
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	join	@Binom
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	join	@Binom
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	Node	#coq-Binom-BinomQueue_2e_Node
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	join	@Binom
ref	0	smash	#coq-Binom-BinomQueue_2e_smash
ref	0	c	#coq-Binom-c_3a_18
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	join	@Binom
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	Node	#coq-Binom-BinomQueue_2e_Node
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	join	@Binom
ref	0	smash	#coq-Binom-BinomQueue_2e_smash
ref	0	c	#coq-Binom-c_3a_18
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	c	#coq-Binom-c_3a_18
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	join	@Binom
ref	0	smash	#coq-Binom-BinomQueue_2e_smash
def	0	unzip	coq-Binom-BinomQueue_2e_unzip
def	0	t	coq-Binom-t_3a_23
ref	0	tree	#coq-Binom-BinomQueue_2e_tree
def	0	cont	coq-Binom-cont_3a_24
ref	0	priqueue	#coq-Binom-BinomQueue_2e_priqueue
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	priqueue	#coq-Binom-BinomQueue_2e_priqueue
ref	0	priqueue	#coq-Binom-BinomQueue_2e_priqueue
ref	0	t	#coq-Binom-t_3a_23
ref	0	Node	#coq-Binom-BinomQueue_2e_Node
ref	0	unzip	@Binom
def	0	q	coq-Binom-q_3a_27
ref	0	Node	#coq-Binom-BinomQueue_2e_Node
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	cont	#coq-Binom-cont_3a_24
ref	0	q	#coq-Binom-q_3a_27
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	cont	#coq-Binom-cont_3a_24
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
def	0	heap_delete_max	coq-Binom-BinomQueue_2e_heap_delete_max
def	0	t	coq-Binom-t_3a_28
ref	0	tree	#coq-Binom-BinomQueue_2e_tree
ref	0	priqueue	#coq-Binom-BinomQueue_2e_priqueue
ref	0	t	#coq-Binom-t_3a_28
ref	0	Node	#coq-Binom-BinomQueue_2e_Node
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	unzip	#coq-Binom-BinomQueue_2e_unzip
def	0	u	coq-Binom-u_3a_30
ref	0	u	#coq-Binom-u_3a_30
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
def	0	find_max'	coq-Binom-BinomQueue_2e_find_max_27_
def	0	current	coq-Binom-current_3a_31
ref	0	key	#coq-Binom-BinomQueue_2e_key
def	0	q	coq-Binom-q_3a_32
ref	0	priqueue	#coq-Binom-BinomQueue_2e_priqueue
ref	0	key	#coq-Binom-BinomQueue_2e_key
ref	0	q	#coq-Binom-q_3a_32
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	current	#coq-Binom-current_3a_31
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	find_max'	@Binom
ref	0	current	#coq-Binom-current_3a_31
ref	0	Node	#coq-Binom-BinomQueue_2e_Node
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	find_max'	@Binom
ref	0	>?	#coq-Perm-5ea9023a94e85f78711b2bf8cc72c8f4
ref	0	current	#coq-Binom-current_3a_31
ref	0	current	#coq-Binom-current_3a_31
def	0	find_max	coq-Binom-BinomQueue_2e_find_max
def	0	q	coq-Binom-q_3a_35
ref	0	priqueue	#coq-Binom-BinomQueue_2e_priqueue
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	key	#coq-Binom-BinomQueue_2e_key
ref	0	q	#coq-Binom-q_3a_35
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	find_max	@Binom
ref	0	Node	#coq-Binom-BinomQueue_2e_Node
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	find_max'	#coq-Binom-BinomQueue_2e_find_max_27_
def	0	delete_max_aux	coq-Binom-BinomQueue_2e_delete_max_aux
def	0	m	coq-Binom-m_3a_38
ref	0	key	#coq-Binom-BinomQueue_2e_key
def	0	p	coq-Binom-p_3a_39
ref	0	priqueue	#coq-Binom-BinomQueue_2e_priqueue
ref	0	priqueue	#coq-Binom-BinomQueue_2e_priqueue
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	priqueue	#coq-Binom-BinomQueue_2e_priqueue
ref	0	p	#coq-Binom-p_3a_39
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
def	0	j	coq-Binom-j_3a_42
def	0	k	coq-Binom-k_3a_43
ref	0	delete_max_aux	@Binom
ref	0	m	#coq-Binom-m_3a_38
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	j	#coq-Binom-j_3a_42
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	k	#coq-Binom-k_3a_43
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	Node	#coq-Binom-BinomQueue_2e_Node
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	m	#coq-Binom-m_3a_38
ref	0	>?	#coq-Perm-5ea9023a94e85f78711b2bf8cc72c8f4
def	0	j	coq-Binom-j_3a_44
def	0	k	coq-Binom-k_3a_45
ref	0	delete_max_aux	@Binom
ref	0	m	#coq-Binom-m_3a_38
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	Node	#coq-Binom-BinomQueue_2e_Node
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	j	#coq-Binom-j_3a_44
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	k	#coq-Binom-k_3a_45
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	heap_delete_max	#coq-Binom-BinomQueue_2e_heap_delete_max
ref	0	Node	#coq-Binom-BinomQueue_2e_Node
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	delete_max	coq-Binom-BinomQueue_2e_delete_max
def	0	q	coq-Binom-q_3a_46
ref	0	priqueue	#coq-Binom-BinomQueue_2e_priqueue
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	key	#coq-Binom-BinomQueue_2e_key
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	priqueue	#coq-Binom-BinomQueue_2e_priqueue
ref	0	find_max	#coq-Binom-BinomQueue_2e_find_max
ref	0	q	#coq-Binom-q_3a_46
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
def	0	p'	coq-Binom-p_27__3a_47
def	0	q'	coq-Binom-q_27__3a_48
ref	0	delete_max_aux	#coq-Binom-BinomQueue_2e_delete_max_aux
ref	0	q	#coq-Binom-q_3a_46
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	join	#coq-Binom-BinomQueue_2e_join
ref	0	p'	#coq-Binom-p_27__3a_47
ref	0	q'	#coq-Binom-q_27__3a_48
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	merge	coq-Binom-BinomQueue_2e_merge
def	0	p	coq-Binom-p_3a_49
def	0	q	coq-Binom-q_3a_50
ref	0	priqueue	#coq-Binom-BinomQueue_2e_priqueue
ref	0	join	#coq-Binom-BinomQueue_2e_join
ref	0	p	#coq-Binom-p_3a_49
ref	0	q	#coq-Binom-q_3a_50
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	pow2heap'	coq-Binom-BinomQueue_2e_pow2heap_27_
def	0	n	coq-Binom-n_3a_51
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	m	coq-Binom-m_3a_52
ref	0	key	#coq-Binom-BinomQueue_2e_key
def	0	t	coq-Binom-t_3a_53
ref	0	tree	#coq-Binom-BinomQueue_2e_tree
ref	0	n	#coq-Binom-n_3a_51
ref	0	m	#coq-Binom-m_3a_52
ref	0	t	#coq-Binom-t_3a_53
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	Node	#coq-Binom-BinomQueue_2e_Node
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	Node	#coq-Binom-BinomQueue_2e_Node
ref	0	m	#coq-Binom-m_3a_52
ref	0	≥	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#73030c22bc0b1fa771c65aa5414c65f9
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	pow2heap'	@Binom
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	pow2heap'	@Binom
ref	0	m	#coq-Binom-m_3a_52
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	pow2heap	coq-Binom-BinomQueue_2e_pow2heap
def	0	n	coq-Binom-n_3a_58
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	t	coq-Binom-t_3a_59
ref	0	tree	#coq-Binom-BinomQueue_2e_tree
ref	0	t	#coq-Binom-t_3a_59
ref	0	Node	#coq-Binom-BinomQueue_2e_Node
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	pow2heap'	#coq-Binom-BinomQueue_2e_pow2heap_27_
ref	0	n	#coq-Binom-n_3a_58
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	priq'	coq-Binom-BinomQueue_2e_priq_27_
def	0	i	coq-Binom-i_3a_61
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	l	coq-Binom-l_3a_62
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	tree	#coq-Binom-BinomQueue_2e_tree
ref	0	l	#coq-Binom-l_3a_62
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	pow2heap	#coq-Binom-BinomQueue_2e_pow2heap
ref	0	i	#coq-Binom-i_3a_61
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	priq'	@Binom
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	i	#coq-Binom-i_3a_61
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	priq	coq-Binom-BinomQueue_2e_priq
def	0	q	coq-Binom-q_3a_65
ref	0	priqueue	#coq-Binom-BinomQueue_2e_priqueue
ref	0	priq'	#coq-Binom-BinomQueue_2e_priq_27_
ref	0	q	#coq-Binom-q_3a_65
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	empty_priq	coq-Binom-BinomQueue_2e_empty_priq
ref	0	priq	#coq-Binom-BinomQueue_2e_priq
ref	0	empty	#coq-Binom-BinomQueue_2e_empty
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	smash_valid	coq-Binom-BinomQueue_2e_smash_valid
def	0	n	coq-Binom-n_3a_66
def	0	t	coq-Binom-t_3a_67
def	0	u	coq-Binom-u_3a_68
ref	0	pow2heap	#coq-Binom-BinomQueue_2e_pow2heap
ref	0	n	#coq-Binom-n_3a_66
ref	0	t	#coq-Binom-t_3a_67
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	pow2heap	#coq-Binom-BinomQueue_2e_pow2heap
ref	0	n	#coq-Binom-n_3a_66
ref	0	u	#coq-Binom-u_3a_68
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	pow2heap	#coq-Binom-BinomQueue_2e_pow2heap
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-Binom-n_3a_66
ref	0	smash	#coq-Binom-BinomQueue_2e_smash
ref	0	t	#coq-Binom-t_3a_67
ref	0	u	#coq-Binom-u_3a_68
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	carry_valid	coq-Binom-BinomQueue_2e_carry_valid
def	0	n	coq-Binom-n_3a_69
def	0	q	coq-Binom-q_3a_70
ref	0	priq'	#coq-Binom-BinomQueue_2e_priq_27_
ref	0	n	#coq-Binom-n_3a_69
ref	0	q	#coq-Binom-q_3a_70
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	t	coq-Binom-t_3a_71
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	t	#coq-Binom-t_3a_71
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	pow2heap	#coq-Binom-BinomQueue_2e_pow2heap
ref	0	n	#coq-Binom-n_3a_69
ref	0	t	#coq-Binom-t_3a_71
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	priq'	#coq-Binom-BinomQueue_2e_priq_27_
ref	0	n	#coq-Binom-n_3a_69
ref	0	carry	#coq-Binom-BinomQueue_2e_carry
ref	0	q	#coq-Binom-q_3a_70
ref	0	t	#coq-Binom-t_3a_71
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	insert_priq	coq-Binom-BinomQueue_2e_insert_priq
def	0	x	coq-Binom-x_3a_72
def	0	q	coq-Binom-q_3a_73
ref	0	priq	#coq-Binom-BinomQueue_2e_priq
ref	0	q	#coq-Binom-q_3a_73
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	priq	#coq-Binom-BinomQueue_2e_priq
ref	0	insert	#coq-Binom-BinomQueue_2e_insert
ref	0	x	#coq-Binom-x_3a_72
ref	0	q	#coq-Binom-q_3a_73
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	join_valid	coq-Binom-BinomQueue_2e_join_valid
def	0	p	coq-Binom-p_3a_74
def	0	q	coq-Binom-q_3a_75
def	0	c	coq-Binom-c_3a_76
def	0	n	coq-Binom-n_3a_77
ref	0	priq'	#coq-Binom-BinomQueue_2e_priq_27_
ref	0	n	#coq-Binom-n_3a_77
ref	0	p	#coq-Binom-p_3a_74
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	priq'	#coq-Binom-BinomQueue_2e_priq_27_
ref	0	n	#coq-Binom-n_3a_77
ref	0	q	#coq-Binom-q_3a_75
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	c	#coq-Binom-c_3a_76
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	pow2heap	#coq-Binom-BinomQueue_2e_pow2heap
ref	0	n	#coq-Binom-n_3a_77
ref	0	c	#coq-Binom-c_3a_76
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	priq'	#coq-Binom-BinomQueue_2e_priq_27_
ref	0	n	#coq-Binom-n_3a_77
ref	0	join	#coq-Binom-BinomQueue_2e_join
ref	0	p	#coq-Binom-p_3a_74
ref	0	q	#coq-Binom-q_3a_75
ref	0	c	#coq-Binom-c_3a_76
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	merge_priq	coq-Binom-BinomQueue_2e_merge_priq
def	0	p	coq-Binom-p_3a_78
def	0	q	coq-Binom-q_3a_79
ref	0	priq	#coq-Binom-BinomQueue_2e_priq
ref	0	p	#coq-Binom-p_3a_78
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	priq	#coq-Binom-BinomQueue_2e_priq
ref	0	q	#coq-Binom-q_3a_79
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	priq	#coq-Binom-BinomQueue_2e_priq
ref	0	merge	#coq-Binom-BinomQueue_2e_merge
ref	0	p	#coq-Binom-p_3a_78
ref	0	q	#coq-Binom-q_3a_79
ref	0	merge	#coq-Binom-BinomQueue_2e_merge
ref	0	join_valid	#coq-Binom-BinomQueue_2e_join_valid
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	delete_max_Some_priq	coq-Binom-BinomQueue_2e_delete_max_Some_priq
def	0	p	coq-Binom-p_3a_80
def	0	q	coq-Binom-q_3a_81
def	0	k	coq-Binom-k_3a_82
ref	0	priq	#coq-Binom-BinomQueue_2e_priq
ref	0	p	#coq-Binom-p_3a_80
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	delete_max	#coq-Binom-BinomQueue_2e_delete_max
ref	0	p	#coq-Binom-p_3a_80
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	k	#coq-Binom-k_3a_82
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	q	#coq-Binom-q_3a_81
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	priq	#coq-Binom-BinomQueue_2e_priq
ref	0	q	#coq-Binom-q_3a_81
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	tree_elems	coq-Binom-BinomQueue_2e_tree_elems
ref	0	tree	#coq-Binom-BinomQueue_2e_tree
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	key	#coq-Binom-BinomQueue_2e_key
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	tree_elems_leaf	coq-Binom-BinomQueue_2e_tree_elems_leaf
ref	0	tree_elems	@Binom
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
def	0	tree_elems_node	coq-Binom-BinomQueue_2e_tree_elems_node
def	0	bl	coq-Binom-bl_3a_85
def	0	br	coq-Binom-br_3a_86
def	0	v	coq-Binom-v_3a_87
def	0	tl	coq-Binom-tl_3a_88
def	0	tr	coq-Binom-tr_3a_89
def	0	b	coq-Binom-b_3a_90
ref	0	tree_elems	@Binom
ref	0	tl	#coq-Binom-tl_3a_88
ref	0	bl	#coq-Binom-bl_3a_85
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tree_elems	@Binom
ref	0	tr	#coq-Binom-tr_3a_89
ref	0	br	#coq-Binom-br_3a_86
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Permutation	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation
ref	0	b	#coq-Binom-b_3a_90
ref	0	v	#coq-Binom-v_3a_87
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	bl	#coq-Binom-bl_3a_85
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	br	#coq-Binom-br_3a_86
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tree_elems	@Binom
ref	0	Node	#coq-Binom-BinomQueue_2e_Node
ref	0	v	#coq-Binom-v_3a_87
ref	0	tl	#coq-Binom-tl_3a_88
ref	0	tr	#coq-Binom-tr_3a_89
ref	0	b	#coq-Binom-b_3a_90
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	priqueue_elems	coq-Binom-BinomQueue_2e_priqueue_elems
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	tree	#coq-Binom-BinomQueue_2e_tree
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	key	#coq-Binom-BinomQueue_2e_key
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	manual_grade_for_priqueue_elems	coq-Binom-BinomQueue_2e_manual_grade_for_priqueue_elems
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	Abs	coq-Binom-BinomQueue_2e_Abs
def	0	p	coq-Binom-p_3a_93
ref	0	priqueue	#coq-Binom-BinomQueue_2e_priqueue
def	0	al	coq-Binom-al_3a_94
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	key	#coq-Binom-BinomQueue_2e_key
ref	0	priqueue_elems	#coq-Binom-BinomQueue_2e_priqueue_elems
ref	0	p	#coq-Binom-p_3a_93
ref	0	al	#coq-Binom-al_3a_94
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	tree_elems_ext	coq-Binom-BinomQueue_2e_tree_elems_ext
def	0	t	coq-Binom-t_3a_95
def	0	e₁	coq-Binom-e1_3a_96
def	0	e₂	coq-Binom-e2_3a_97
ref	0	Permutation	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation
ref	0	e₁	#coq-Binom-e1_3a_96
ref	0	e₂	#coq-Binom-e2_3a_97
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tree_elems	#coq-Binom-BinomQueue_2e_tree_elems
ref	0	t	#coq-Binom-t_3a_95
ref	0	e₁	#coq-Binom-e1_3a_96
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tree_elems	#coq-Binom-BinomQueue_2e_tree_elems
ref	0	t	#coq-Binom-t_3a_95
ref	0	e₂	#coq-Binom-e2_3a_97
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	tree_perm	coq-Binom-BinomQueue_2e_tree_perm
def	0	t	coq-Binom-t_3a_98
def	0	e₁	coq-Binom-e1_3a_99
def	0	e₂	coq-Binom-e2_3a_100
ref	0	tree_elems	#coq-Binom-BinomQueue_2e_tree_elems
ref	0	t	#coq-Binom-t_3a_98
ref	0	e₁	#coq-Binom-e1_3a_99
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tree_elems	#coq-Binom-BinomQueue_2e_tree_elems
ref	0	t	#coq-Binom-t_3a_98
ref	0	e₂	#coq-Binom-e2_3a_100
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Permutation	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation
ref	0	e₁	#coq-Binom-e1_3a_99
ref	0	e₂	#coq-Binom-e2_3a_100
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	priqueue_elems_ext	coq-Binom-BinomQueue_2e_priqueue_elems_ext
def	0	q	coq-Binom-q_3a_101
def	0	e₁	coq-Binom-e1_3a_102
def	0	e₂	coq-Binom-e2_3a_103
ref	0	Permutation	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation
ref	0	e₁	#coq-Binom-e1_3a_102
ref	0	e₂	#coq-Binom-e2_3a_103
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	priqueue_elems	#coq-Binom-BinomQueue_2e_priqueue_elems
ref	0	q	#coq-Binom-q_3a_101
ref	0	e₁	#coq-Binom-e1_3a_102
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	priqueue_elems	#coq-Binom-BinomQueue_2e_priqueue_elems
ref	0	q	#coq-Binom-q_3a_101
ref	0	e₂	#coq-Binom-e2_3a_103
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	abs_perm	coq-Binom-BinomQueue_2e_abs_perm
def	0	p	coq-Binom-p_3a_104
def	0	al	coq-Binom-al_3a_105
def	0	bl	coq-Binom-bl_3a_106
ref	0	priq	#coq-Binom-BinomQueue_2e_priq
ref	0	p	#coq-Binom-p_3a_104
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Abs	#coq-Binom-BinomQueue_2e_Abs
ref	0	p	#coq-Binom-p_3a_104
ref	0	al	#coq-Binom-al_3a_105
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Abs	#coq-Binom-BinomQueue_2e_Abs
ref	0	p	#coq-Binom-p_3a_104
ref	0	bl	#coq-Binom-bl_3a_106
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Permutation	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation
ref	0	al	#coq-Binom-al_3a_105
ref	0	bl	#coq-Binom-bl_3a_106
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	tree_can_relate	coq-Binom-BinomQueue_2e_tree_can_relate
def	0	t	coq-Binom-t_3a_107
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	al	coq-Binom-al_3a_108
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	tree_elems	#coq-Binom-BinomQueue_2e_tree_elems
ref	0	t	#coq-Binom-t_3a_107
ref	0	al	#coq-Binom-al_3a_108
def	0	can_relate	coq-Binom-BinomQueue_2e_can_relate
def	0	p	coq-Binom-p_3a_109
ref	0	priq	#coq-Binom-BinomQueue_2e_priq
ref	0	p	#coq-Binom-p_3a_109
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	al	coq-Binom-al_3a_110
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	Abs	#coq-Binom-BinomQueue_2e_Abs
ref	0	p	#coq-Binom-p_3a_109
ref	0	al	#coq-Binom-al_3a_110
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	empty_relate	coq-Binom-BinomQueue_2e_empty_relate
ref	0	Abs	#coq-Binom-BinomQueue_2e_Abs
ref	0	empty	#coq-Binom-BinomQueue_2e_empty
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	smash_elems	coq-Binom-BinomQueue_2e_smash_elems
def	0	n	coq-Binom-n_3a_111
def	0	t	coq-Binom-t_3a_112
def	0	u	coq-Binom-u_3a_113
def	0	bt	coq-Binom-bt_3a_114
def	0	bu	coq-Binom-bu_3a_115
ref	0	pow2heap	#coq-Binom-BinomQueue_2e_pow2heap
ref	0	n	#coq-Binom-n_3a_111
ref	0	t	#coq-Binom-t_3a_112
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	pow2heap	#coq-Binom-BinomQueue_2e_pow2heap
ref	0	n	#coq-Binom-n_3a_111
ref	0	u	#coq-Binom-u_3a_113
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tree_elems	#coq-Binom-BinomQueue_2e_tree_elems
ref	0	t	#coq-Binom-t_3a_112
ref	0	bt	#coq-Binom-bt_3a_114
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tree_elems	#coq-Binom-BinomQueue_2e_tree_elems
ref	0	u	#coq-Binom-u_3a_113
ref	0	bu	#coq-Binom-bu_3a_115
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tree_elems	#coq-Binom-BinomQueue_2e_tree_elems
ref	0	smash	#coq-Binom-BinomQueue_2e_smash
ref	0	t	#coq-Binom-t_3a_112
ref	0	u	#coq-Binom-u_3a_113
ref	0	bt	#coq-Binom-bt_3a_114
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	bu	#coq-Binom-bu_3a_115
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	carry_elems	coq-Binom-BinomQueue_2e_carry_elems
def	0	n	coq-Binom-n_3a_116
def	0	q	coq-Binom-q_3a_117
ref	0	priq'	#coq-Binom-BinomQueue_2e_priq_27_
ref	0	n	#coq-Binom-n_3a_116
ref	0	q	#coq-Binom-q_3a_117
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	t	coq-Binom-t_3a_118
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	t	#coq-Binom-t_3a_118
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	pow2heap	#coq-Binom-BinomQueue_2e_pow2heap
ref	0	n	#coq-Binom-n_3a_116
ref	0	t	#coq-Binom-t_3a_118
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	eq	coq-Binom-eq_3a_119
def	0	et	coq-Binom-et_3a_120
ref	0	priqueue_elems	#coq-Binom-BinomQueue_2e_priqueue_elems
ref	0	q	#coq-Binom-q_3a_117
ref	0	eq	#coq-Binom-eq_3a_119
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tree_elems	#coq-Binom-BinomQueue_2e_tree_elems
ref	0	t	#coq-Binom-t_3a_118
ref	0	et	#coq-Binom-et_3a_120
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	priqueue_elems	#coq-Binom-BinomQueue_2e_priqueue_elems
ref	0	carry	#coq-Binom-BinomQueue_2e_carry
ref	0	q	#coq-Binom-q_3a_117
ref	0	t	#coq-Binom-t_3a_118
ref	0	eq	#coq-Binom-eq_3a_119
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	et	#coq-Binom-et_3a_120
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
def	0	insert_relate	coq-Binom-BinomQueue_2e_insert_relate
def	0	p	coq-Binom-p_3a_121
def	0	al	coq-Binom-al_3a_122
def	0	k	coq-Binom-k_3a_123
ref	0	priq	#coq-Binom-BinomQueue_2e_priq
ref	0	p	#coq-Binom-p_3a_121
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Abs	#coq-Binom-BinomQueue_2e_Abs
ref	0	p	#coq-Binom-p_3a_121
ref	0	al	#coq-Binom-al_3a_122
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Abs	#coq-Binom-BinomQueue_2e_Abs
ref	0	insert	#coq-Binom-BinomQueue_2e_insert
ref	0	k	#coq-Binom-k_3a_123
ref	0	p	#coq-Binom-p_3a_121
ref	0	k	#coq-Binom-k_3a_123
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	al	#coq-Binom-al_3a_122
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	join_elems	coq-Binom-BinomQueue_2e_join_elems
def	0	p	coq-Binom-p_3a_124
def	0	q	coq-Binom-q_3a_125
def	0	c	coq-Binom-c_3a_126
def	0	n	coq-Binom-n_3a_127
ref	0	priq'	#coq-Binom-BinomQueue_2e_priq_27_
ref	0	n	#coq-Binom-n_3a_127
ref	0	p	#coq-Binom-p_3a_124
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	priq'	#coq-Binom-BinomQueue_2e_priq_27_
ref	0	n	#coq-Binom-n_3a_127
ref	0	q	#coq-Binom-q_3a_125
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	c	#coq-Binom-c_3a_126
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Leaf	#coq-Binom-BinomQueue_2e_Leaf
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	pow2heap	#coq-Binom-BinomQueue_2e_pow2heap
ref	0	n	#coq-Binom-n_3a_127
ref	0	c	#coq-Binom-c_3a_126
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	pe	coq-Binom-pe_3a_128
def	0	qe	coq-Binom-qe_3a_129
def	0	ce	coq-Binom-ce_3a_130
ref	0	priqueue_elems	#coq-Binom-BinomQueue_2e_priqueue_elems
ref	0	p	#coq-Binom-p_3a_124
ref	0	pe	#coq-Binom-pe_3a_128
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	priqueue_elems	#coq-Binom-BinomQueue_2e_priqueue_elems
ref	0	q	#coq-Binom-q_3a_125
ref	0	qe	#coq-Binom-qe_3a_129
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	tree_elems	#coq-Binom-BinomQueue_2e_tree_elems
ref	0	c	#coq-Binom-c_3a_126
ref	0	ce	#coq-Binom-ce_3a_130
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	priqueue_elems	#coq-Binom-BinomQueue_2e_priqueue_elems
ref	0	join	#coq-Binom-BinomQueue_2e_join
ref	0	p	#coq-Binom-p_3a_124
ref	0	q	#coq-Binom-q_3a_125
ref	0	c	#coq-Binom-c_3a_126
ref	0	ce	#coq-Binom-ce_3a_130
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	pe	#coq-Binom-pe_3a_128
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	qe	#coq-Binom-qe_3a_129
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	merge_relate	coq-Binom-BinomQueue_2e_merge_relate
def	0	p	coq-Binom-p_3a_131
def	0	q	coq-Binom-q_3a_132
def	0	pl	coq-Binom-pl_3a_133
def	0	ql	coq-Binom-ql_3a_134
def	0	al	coq-Binom-al_3a_135
ref	0	priq	#coq-Binom-BinomQueue_2e_priq
ref	0	p	#coq-Binom-p_3a_131
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	priq	#coq-Binom-BinomQueue_2e_priq
ref	0	q	#coq-Binom-q_3a_132
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Abs	#coq-Binom-BinomQueue_2e_Abs
ref	0	p	#coq-Binom-p_3a_131
ref	0	pl	#coq-Binom-pl_3a_133
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Abs	#coq-Binom-BinomQueue_2e_Abs
ref	0	q	#coq-Binom-q_3a_132
ref	0	ql	#coq-Binom-ql_3a_134
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Abs	#coq-Binom-BinomQueue_2e_Abs
ref	0	merge	#coq-Binom-BinomQueue_2e_merge
ref	0	p	#coq-Binom-p_3a_131
ref	0	q	#coq-Binom-q_3a_132
ref	0	al	#coq-Binom-al_3a_135
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Permutation	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation
ref	0	al	#coq-Binom-al_3a_135
ref	0	pl	#coq-Binom-pl_3a_133
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	ql	#coq-Binom-ql_3a_134
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
def	0	delete_max_None_relate	coq-Binom-BinomQueue_2e_delete_max_None_relate
def	0	p	coq-Binom-p_3a_136
ref	0	priq	#coq-Binom-BinomQueue_2e_priq
ref	0	p	#coq-Binom-p_3a_136
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Abs	#coq-Binom-BinomQueue_2e_Abs
ref	0	p	#coq-Binom-p_3a_136
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	delete_max	#coq-Binom-BinomQueue_2e_delete_max
ref	0	p	#coq-Binom-p_3a_136
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
def	0	delete_max_Some_relate	coq-Binom-BinomQueue_2e_delete_max_Some_relate
def	0	p	coq-Binom-p_3a_137
def	0	q	coq-Binom-q_3a_138
ref	0	priqueue	#coq-Binom-BinomQueue_2e_priqueue
def	0	k	coq-Binom-k_3a_139
def	0	pl	coq-Binom-pl_3a_140
def	0	ql	coq-Binom-ql_3a_141
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	key	#coq-Binom-BinomQueue_2e_key
ref	0	priq	#coq-Binom-BinomQueue_2e_priq
ref	0	p	#coq-Binom-p_3a_137
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Abs	#coq-Binom-BinomQueue_2e_Abs
ref	0	p	#coq-Binom-p_3a_137
ref	0	pl	#coq-Binom-pl_3a_140
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	delete_max	#coq-Binom-BinomQueue_2e_delete_max
ref	0	p	#coq-Binom-p_3a_137
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	k	#coq-Binom-k_3a_139
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	q	#coq-Binom-q_3a_138
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Abs	#coq-Binom-BinomQueue_2e_Abs
ref	0	q	#coq-Binom-q_3a_138
ref	0	ql	#coq-Binom-ql_3a_141
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Permutation	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Sorting.Permutation.html#Permutation
ref	0	pl	#coq-Binom-pl_3a_140
ref	0	k	#coq-Binom-k_3a_139
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	ql	#coq-Binom-ql_3a_141
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	Forall	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#Forall
ref	0	ge	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#ge
ref	0	k	#coq-Binom-k_3a_139
ref	0	ql	#coq-Binom-ql_3a_141
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
ref	0	BinomQueue	#coq-Binom-BinomQueue
"#

end VFA.Binom.CoqLinks

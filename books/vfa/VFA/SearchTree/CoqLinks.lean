/-!
The identifier links of the Coq blocks of `VFA.SearchTree`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace VFA.SearchTree.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
def	0	key	coq-SearchTree-key
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	tree	coq-SearchTree-tree
def	0	V	coq-SearchTree-V_3a_1
def	0	E	coq-SearchTree-E
def	0	T	coq-SearchTree-T
def	0	l	coq-SearchTree-l_3a_4
ref	0	tree	@SearchTree
ref	0	V	#coq-SearchTree-V_3a_1
def	0	k	coq-SearchTree-k_3a_5
ref	0	key	#coq-SearchTree-key
def	0	v	coq-SearchTree-v_3a_6
ref	0	V	#coq-SearchTree-V_3a_1
def	0	r	coq-SearchTree-r_3a_7
ref	0	tree	@SearchTree
ref	0	V	#coq-SearchTree-V_3a_1
ref	0	E	#coq-SearchTree-E
ref	0	T	#coq-SearchTree-T
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	ex_tree	coq-SearchTree-ex_tree
ref	0	tree	#coq-SearchTree-tree
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	T	#coq-SearchTree-T
ref	0	T	#coq-SearchTree-T
ref	0	E	#coq-SearchTree-E
ref	0	E	#coq-SearchTree-E
ref	0	T	#coq-SearchTree-T
ref	0	E	#coq-SearchTree-E
ref	0	E	#coq-SearchTree-E
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	empty_tree	coq-SearchTree-empty_tree
def	0	V	coq-SearchTree-V_3a_8
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_8
ref	0	E	#coq-SearchTree-E
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	bound	coq-SearchTree-bound
def	0	V	coq-SearchTree-V_3a_9
def	0	k	coq-SearchTree-k_3a_10
ref	0	key	#coq-SearchTree-key
def	0	t	coq-SearchTree-t_3a_11
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_9
ref	0	t	#coq-SearchTree-t_3a_11
ref	0	E	#coq-SearchTree-E
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	T	#coq-SearchTree-T
ref	0	k	#coq-SearchTree-k_3a_10
ref	0	<?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	bound	@SearchTree
ref	0	k	#coq-SearchTree-k_3a_10
ref	0	k	#coq-SearchTree-k_3a_10
ref	0	>?	#coq-Perm-5ea9023a94e85f78711b2bf8cc72c8f4
ref	0	bound	@SearchTree
ref	0	k	#coq-SearchTree-k_3a_10
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	lookup	coq-SearchTree-lookup
def	0	V	coq-SearchTree-V_3a_14
def	0	d	coq-SearchTree-d_3a_15
ref	0	V	#coq-SearchTree-V_3a_14
def	0	k	coq-SearchTree-k_3a_16
ref	0	key	#coq-SearchTree-key
def	0	t	coq-SearchTree-t_3a_17
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_14
ref	0	V	#coq-SearchTree-V_3a_14
ref	0	t	#coq-SearchTree-t_3a_17
ref	0	E	#coq-SearchTree-E
ref	0	d	#coq-SearchTree-d_3a_15
ref	0	T	#coq-SearchTree-T
ref	0	k	#coq-SearchTree-k_3a_16
ref	0	<?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	lookup	@SearchTree
ref	0	d	#coq-SearchTree-d_3a_15
ref	0	k	#coq-SearchTree-k_3a_16
ref	0	k	#coq-SearchTree-k_3a_16
ref	0	>?	#coq-Perm-5ea9023a94e85f78711b2bf8cc72c8f4
ref	0	lookup	@SearchTree
ref	0	d	#coq-SearchTree-d_3a_15
ref	0	k	#coq-SearchTree-k_3a_16
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	insert	coq-SearchTree-insert
def	0	V	coq-SearchTree-V_3a_20
def	0	k	coq-SearchTree-k_3a_21
ref	0	key	#coq-SearchTree-key
def	0	v	coq-SearchTree-v_3a_22
ref	0	V	#coq-SearchTree-V_3a_20
def	0	t	coq-SearchTree-t_3a_23
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_20
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_20
ref	0	t	#coq-SearchTree-t_3a_23
ref	0	E	#coq-SearchTree-E
ref	0	T	#coq-SearchTree-T
ref	0	E	#coq-SearchTree-E
ref	0	k	#coq-SearchTree-k_3a_21
ref	0	v	#coq-SearchTree-v_3a_22
ref	0	E	#coq-SearchTree-E
ref	0	T	#coq-SearchTree-T
ref	0	k	#coq-SearchTree-k_3a_21
ref	0	<?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	T	#coq-SearchTree-T
ref	0	insert	@SearchTree
ref	0	k	#coq-SearchTree-k_3a_21
ref	0	v	#coq-SearchTree-v_3a_22
ref	0	k	#coq-SearchTree-k_3a_21
ref	0	>?	#coq-Perm-5ea9023a94e85f78711b2bf8cc72c8f4
ref	0	T	#coq-SearchTree-T
ref	0	insert	@SearchTree
ref	0	k	#coq-SearchTree-k_3a_21
ref	0	v	#coq-SearchTree-v_3a_22
ref	0	T	#coq-SearchTree-T
ref	0	k	#coq-SearchTree-k_3a_21
ref	0	v	#coq-SearchTree-v_3a_22
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	Tests	coq-SearchTree-Tests
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	bst_ex₁	coq-SearchTree-Tests_2e_bst_ex1
ref	0	insert	#coq-SearchTree-insert
ref	0	insert	#coq-SearchTree-insert
ref	0	insert	#coq-SearchTree-insert
ref	0	empty_tree	#coq-SearchTree-empty_tree
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	ex_tree	#coq-SearchTree-ex_tree
def	0	bst_ex₂	coq-SearchTree-Tests_2e_bst_ex2
ref	0	lookup	#coq-SearchTree-lookup
ref	0	ex_tree	#coq-SearchTree-ex_tree
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	bst_ex₃	coq-SearchTree-Tests_2e_bst_ex3
ref	0	lookup	#coq-SearchTree-lookup
ref	0	ex_tree	#coq-SearchTree-ex_tree
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	bst_ex₄	coq-SearchTree-Tests_2e_bst_ex4
ref	0	bound	#coq-SearchTree-bound
ref	0	ex_tree	#coq-SearchTree-ex_tree
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	Tests	#coq-SearchTree-Tests
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	NotBst	coq-SearchTree-NotBst
def	0	t	coq-SearchTree-NotBst_2e_t
ref	0	tree	#coq-SearchTree-tree
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	T	#coq-SearchTree-T
ref	0	T	#coq-SearchTree-T
ref	0	E	#coq-SearchTree-E
ref	0	E	#coq-SearchTree-E
ref	0	T	#coq-SearchTree-T
ref	0	E	#coq-SearchTree-E
ref	0	E	#coq-SearchTree-E
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	not_bst_lookup_wrong	coq-SearchTree-NotBst_2e_not_bst_lookup_wrong
ref	0	lookup	#coq-SearchTree-lookup
ref	0	t	#coq-SearchTree-NotBst_2e_t
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	not	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#not
ref	0	NotBst	#coq-SearchTree-NotBst
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	ForallT	coq-SearchTree-ForallT
def	0	V	coq-SearchTree-V_3a_26
def	0	P	coq-SearchTree-P_3a_27
ref	0	key	#coq-SearchTree-key
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	V	#coq-SearchTree-V_3a_26
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	t	coq-SearchTree-t_3a_28
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_26
ref	0	t	#coq-SearchTree-t_3a_28
ref	0	E	#coq-SearchTree-E
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	T	#coq-SearchTree-T
ref	0	P	#coq-SearchTree-P_3a_27
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	ForallT	@SearchTree
ref	0	P	#coq-SearchTree-P_3a_27
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	ForallT	@SearchTree
ref	0	P	#coq-SearchTree-P_3a_27
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	BST	coq-SearchTree-BST
def	0	V	coq-SearchTree-V_3a_31
ref	0	tree	#coq-SearchTree-tree
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	BST_E	coq-SearchTree-BST_E
ref	0	BST	@SearchTree
ref	0	E	#coq-SearchTree-E
def	0	BST_T	coq-SearchTree-BST_T
def	0	l	coq-SearchTree-l_3a_34
def	0	x	coq-SearchTree-x_3a_35
def	0	v	coq-SearchTree-v_3a_36
def	0	r	coq-SearchTree-r_3a_37
ref	0	ForallT	#coq-SearchTree-ForallT
def	0	y	coq-SearchTree-y_3a_38
ref	0	y	#coq-SearchTree-y_3a_38
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	x	#coq-SearchTree-x_3a_35
ref	0	l	#coq-SearchTree-l_3a_34
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ForallT	#coq-SearchTree-ForallT
def	0	y	coq-SearchTree-y_3a_39
ref	0	y	#coq-SearchTree-y_3a_39
ref	0	>	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'>'_x
ref	0	x	#coq-SearchTree-x_3a_35
ref	0	r	#coq-SearchTree-r_3a_37
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	BST	@SearchTree
ref	0	l	#coq-SearchTree-l_3a_34
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	BST	@SearchTree
ref	0	r	#coq-SearchTree-r_3a_37
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	BST	@SearchTree
ref	0	T	#coq-SearchTree-T
ref	0	l	#coq-SearchTree-l_3a_34
ref	0	x	#coq-SearchTree-x_3a_35
ref	0	v	#coq-SearchTree-v_3a_36
ref	0	r	#coq-SearchTree-r_3a_37
ref	0	BST	#coq-SearchTree-BST
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	is_BST_ex	coq-SearchTree-is_BST_ex
ref	0	BST	#coq-SearchTree-BST
ref	0	ex_tree	#coq-SearchTree-ex_tree
ref	0	ex_tree	#coq-SearchTree-ex_tree
def	0	not_BST_ex	coq-SearchTree-not_BST_ex
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	BST	#coq-SearchTree-BST
ref	0	NotBst.t	@SearchTree
ref	0	NotBst.t	@SearchTree
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	empty_tree_BST	coq-SearchTree-empty_tree_BST
def	0	V	coq-SearchTree-V_3a_40
ref	0	BST	#coq-SearchTree-BST
ref	0	empty_tree	#coq-SearchTree-empty_tree
ref	0	V	#coq-SearchTree-V_3a_40
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	ForallT_insert	coq-SearchTree-ForallT_insert
def	0	V	coq-SearchTree-V_3a_41
def	0	P	coq-SearchTree-P_3a_42
ref	0	key	#coq-SearchTree-key
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	V	#coq-SearchTree-V_3a_41
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	t	coq-SearchTree-t_3a_43
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_41
ref	0	ForallT	#coq-SearchTree-ForallT
ref	0	P	#coq-SearchTree-P_3a_42
ref	0	t	#coq-SearchTree-t_3a_43
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	k	coq-SearchTree-k_3a_44
ref	0	key	#coq-SearchTree-key
def	0	v	coq-SearchTree-v_3a_45
ref	0	V	#coq-SearchTree-V_3a_41
ref	0	P	#coq-SearchTree-P_3a_42
ref	0	k	#coq-SearchTree-k_3a_44
ref	0	v	#coq-SearchTree-v_3a_45
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ForallT	#coq-SearchTree-ForallT
ref	0	P	#coq-SearchTree-P_3a_42
ref	0	insert	#coq-SearchTree-insert
ref	0	k	#coq-SearchTree-k_3a_44
ref	0	v	#coq-SearchTree-v_3a_45
ref	0	t	#coq-SearchTree-t_3a_43
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	insert_BST	coq-SearchTree-insert_BST
def	0	V	coq-SearchTree-V_3a_46
def	0	k	coq-SearchTree-k_3a_47
ref	0	key	#coq-SearchTree-key
def	0	v	coq-SearchTree-v_3a_48
ref	0	V	#coq-SearchTree-V_3a_46
def	0	t	coq-SearchTree-t_3a_49
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_46
ref	0	BST	#coq-SearchTree-BST
ref	0	t	#coq-SearchTree-t_3a_49
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	BST	#coq-SearchTree-BST
ref	0	insert	#coq-SearchTree-insert
ref	0	k	#coq-SearchTree-k_3a_47
ref	0	v	#coq-SearchTree-v_3a_48
ref	0	t	#coq-SearchTree-t_3a_49
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	lookup_empty	coq-SearchTree-lookup_empty
def	0	V	coq-SearchTree-V_3a_50
def	0	d	coq-SearchTree-d_3a_51
ref	0	V	#coq-SearchTree-V_3a_50
def	0	k	coq-SearchTree-k_3a_52
ref	0	key	#coq-SearchTree-key
ref	0	lookup	#coq-SearchTree-lookup
ref	0	d	#coq-SearchTree-d_3a_51
ref	0	k	#coq-SearchTree-k_3a_52
ref	0	empty_tree	#coq-SearchTree-empty_tree
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	d	#coq-SearchTree-d_3a_51
def	0	lookup_insert_eq	coq-SearchTree-lookup_insert_eq
def	0	V	coq-SearchTree-V_3a_53
def	0	t	coq-SearchTree-t_3a_54
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_53
def	0	d	coq-SearchTree-d_3a_55
ref	0	V	#coq-SearchTree-V_3a_53
def	0	k	coq-SearchTree-k_3a_56
ref	0	key	#coq-SearchTree-key
def	0	v	coq-SearchTree-v_3a_57
ref	0	V	#coq-SearchTree-V_3a_53
ref	0	lookup	#coq-SearchTree-lookup
ref	0	d	#coq-SearchTree-d_3a_55
ref	0	k	#coq-SearchTree-k_3a_56
ref	0	insert	#coq-SearchTree-insert
ref	0	k	#coq-SearchTree-k_3a_56
ref	0	v	#coq-SearchTree-v_3a_57
ref	0	t	#coq-SearchTree-t_3a_54
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	v	#coq-SearchTree-v_3a_57
ref	0	<?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	>?	#coq-Perm-5ea9023a94e85f78711b2bf8cc72c8f4
ref	0	<?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	>?	#coq-Perm-5ea9023a94e85f78711b2bf8cc72c8f4
ref	0	<?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	>?	#coq-Perm-5ea9023a94e85f78711b2bf8cc72c8f4
ref	0	<?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	>?	#coq-Perm-5ea9023a94e85f78711b2bf8cc72c8f4
ref	0	<?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	>?	#coq-Perm-5ea9023a94e85f78711b2bf8cc72c8f4
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
ref	0	=?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	=?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	<=?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	<=?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	<?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	<?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	>=?	#coq-Perm-911767defbca4d8b1a0af5b4111529f1
ref	0	>=?	#coq-Perm-911767defbca4d8b1a0af5b4111529f1
ref	0	>?	#coq-Perm-5ea9023a94e85f78711b2bf8cc72c8f4
ref	0	>?	#coq-Perm-5ea9023a94e85f78711b2bf8cc72c8f4
def	0	lookup_insert_eq'	coq-SearchTree-lookup_insert_eq_27_
def	0	V	coq-SearchTree-V_3a_58
def	0	t	coq-SearchTree-t_3a_59
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_58
def	0	d	coq-SearchTree-d_3a_60
ref	0	V	#coq-SearchTree-V_3a_58
def	0	k	coq-SearchTree-k_3a_61
ref	0	key	#coq-SearchTree-key
def	0	v	coq-SearchTree-v_3a_62
ref	0	V	#coq-SearchTree-V_3a_58
ref	0	lookup	#coq-SearchTree-lookup
ref	0	d	#coq-SearchTree-d_3a_60
ref	0	k	#coq-SearchTree-k_3a_61
ref	0	insert	#coq-SearchTree-insert
ref	0	k	#coq-SearchTree-k_3a_61
ref	0	v	#coq-SearchTree-v_3a_62
ref	0	t	#coq-SearchTree-t_3a_59
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	v	#coq-SearchTree-v_3a_62
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	lookup_insert_neq	coq-SearchTree-lookup_insert_neq
def	0	V	coq-SearchTree-V_3a_63
def	0	t	coq-SearchTree-t_3a_64
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_63
def	0	d	coq-SearchTree-d_3a_65
ref	0	V	#coq-SearchTree-V_3a_63
def	0	k	coq-SearchTree-k_3a_66
def	0	k'	coq-SearchTree-k_27__3a_67
ref	0	key	#coq-SearchTree-key
def	0	v	coq-SearchTree-v_3a_68
ref	0	V	#coq-SearchTree-V_3a_63
ref	0	k	#coq-SearchTree-k_3a_66
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	k'	#coq-SearchTree-k_27__3a_67
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	lookup	#coq-SearchTree-lookup
ref	0	d	#coq-SearchTree-d_3a_65
ref	0	k'	#coq-SearchTree-k_27__3a_67
ref	0	insert	#coq-SearchTree-insert
ref	0	k	#coq-SearchTree-k_3a_66
ref	0	v	#coq-SearchTree-v_3a_68
ref	0	t	#coq-SearchTree-t_3a_64
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	lookup	#coq-SearchTree-lookup
ref	0	d	#coq-SearchTree-d_3a_65
ref	0	k'	#coq-SearchTree-k_27__3a_67
ref	0	t	#coq-SearchTree-t_3a_64
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	manual_grade_for_bound_correct	coq-SearchTree-manual_grade_for_bound_correct
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	bound_default	coq-SearchTree-bound_default
def	0	V	coq-SearchTree-V_3a_69
def	0	k	coq-SearchTree-k_3a_70
ref	0	key	#coq-SearchTree-key
def	0	d	coq-SearchTree-d_3a_71
ref	0	V	#coq-SearchTree-V_3a_69
def	0	t	coq-SearchTree-t_3a_72
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_69
ref	0	bound	#coq-SearchTree-bound
ref	0	k	#coq-SearchTree-k_3a_70
ref	0	t	#coq-SearchTree-t_3a_72
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	lookup	#coq-SearchTree-lookup
ref	0	d	#coq-SearchTree-d_3a_71
ref	0	k	#coq-SearchTree-k_3a_70
ref	0	t	#coq-SearchTree-t_3a_72
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	d	#coq-SearchTree-d_3a_71
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
ref	0	lookup_empty	#coq-SearchTree-lookup_empty
def	0	V	coq-SearchTree-V_3a_73
def	0	d	coq-SearchTree-d_3a_74
ref	0	V	#coq-SearchTree-V_3a_73
def	0	k	coq-SearchTree-k_3a_75
ref	0	key	#coq-SearchTree-key
ref	0	lookup	#coq-SearchTree-lookup
ref	0	d	#coq-SearchTree-d_3a_74
ref	0	k	#coq-SearchTree-k_3a_75
ref	0	empty_tree	#coq-SearchTree-empty_tree
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	d	#coq-SearchTree-d_3a_74
ref	0	t_apply_empty	#coq-Maps-t_apply_empty
def	0	V	coq-SearchTree-V_3a_76
def	0	k	coq-SearchTree-k_3a_77
ref	0	key	#coq-SearchTree-key
def	0	d	coq-SearchTree-d_3a_78
ref	0	V	#coq-SearchTree-V_3a_76
ref	0	t_empty	#coq-Maps-t_empty
ref	0	d	#coq-SearchTree-d_3a_78
ref	0	k	#coq-SearchTree-k_3a_77
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	d	#coq-SearchTree-d_3a_78
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
ref	0	lookup_insert_eq	#coq-SearchTree-lookup_insert_eq
def	0	V	coq-SearchTree-V_3a_79
def	0	t	coq-SearchTree-t_3a_80
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_79
def	0	d	coq-SearchTree-d_3a_81
ref	0	V	#coq-SearchTree-V_3a_79
def	0	k	coq-SearchTree-k_3a_82
ref	0	key	#coq-SearchTree-key
def	0	v	coq-SearchTree-v_3a_83
ref	0	V	#coq-SearchTree-V_3a_79
ref	0	lookup	#coq-SearchTree-lookup
ref	0	d	#coq-SearchTree-d_3a_81
ref	0	k	#coq-SearchTree-k_3a_82
ref	0	insert	#coq-SearchTree-insert
ref	0	k	#coq-SearchTree-k_3a_82
ref	0	v	#coq-SearchTree-v_3a_83
ref	0	t	#coq-SearchTree-t_3a_80
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	v	#coq-SearchTree-v_3a_83
ref	0	t_update_eq	#coq-Maps-t_update_eq
def	0	V	coq-SearchTree-V_3a_84
def	0	m	coq-SearchTree-m_3a_85
ref	0	total_map	#coq-Maps-total_map
ref	0	V	#coq-SearchTree-V_3a_84
def	0	k	coq-SearchTree-k_3a_86
ref	0	key	#coq-SearchTree-key
def	0	v	coq-SearchTree-v_3a_87
ref	0	V	#coq-SearchTree-V_3a_84
ref	0	t_update	#coq-Maps-t_update
ref	0	m	#coq-SearchTree-m_3a_85
ref	0	k	#coq-SearchTree-k_3a_86
ref	0	v	#coq-SearchTree-v_3a_87
ref	0	k	#coq-SearchTree-k_3a_86
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	v	#coq-SearchTree-v_3a_87
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
ref	0	lookup_insert_neq	#coq-SearchTree-lookup_insert_neq
def	0	V	coq-SearchTree-V_3a_88
def	0	t	coq-SearchTree-t_3a_89
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_88
def	0	d	coq-SearchTree-d_3a_90
ref	0	V	#coq-SearchTree-V_3a_88
def	0	k	coq-SearchTree-k_3a_91
def	0	k'	coq-SearchTree-k_27__3a_92
ref	0	key	#coq-SearchTree-key
def	0	v	coq-SearchTree-v_3a_93
ref	0	V	#coq-SearchTree-V_3a_88
ref	0	k	#coq-SearchTree-k_3a_91
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	k'	#coq-SearchTree-k_27__3a_92
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	lookup	#coq-SearchTree-lookup
ref	0	d	#coq-SearchTree-d_3a_90
ref	0	k'	#coq-SearchTree-k_27__3a_92
ref	0	insert	#coq-SearchTree-insert
ref	0	k	#coq-SearchTree-k_3a_91
ref	0	v	#coq-SearchTree-v_3a_93
ref	0	t	#coq-SearchTree-t_3a_89
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	lookup	#coq-SearchTree-lookup
ref	0	d	#coq-SearchTree-d_3a_90
ref	0	k'	#coq-SearchTree-k_27__3a_92
ref	0	t	#coq-SearchTree-t_3a_89
ref	0	t_update_neq	#coq-Maps-t_update_neq
def	0	V	coq-SearchTree-V_3a_94
def	0	v	coq-SearchTree-v_3a_95
ref	0	V	#coq-SearchTree-V_3a_94
def	0	k	coq-SearchTree-k_3a_96
def	0	k'	coq-SearchTree-k_27__3a_97
ref	0	key	#coq-SearchTree-key
def	0	m	coq-SearchTree-m_3a_98
ref	0	total_map	#coq-Maps-total_map
ref	0	V	#coq-SearchTree-V_3a_94
ref	0	k	#coq-SearchTree-k_3a_96
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	k'	#coq-SearchTree-k_27__3a_97
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	t_update	#coq-Maps-t_update
ref	0	m	#coq-SearchTree-m_3a_98
ref	0	k	#coq-SearchTree-k_3a_96
ref	0	v	#coq-SearchTree-v_3a_95
ref	0	k'	#coq-SearchTree-k_27__3a_97
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-SearchTree-m_3a_98
ref	0	k'	#coq-SearchTree-k_27__3a_97
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
ref	0	t_update_shadow	#coq-Maps-t_update_shadow
def	0	V	coq-SearchTree-V_3a_99
def	0	m	coq-SearchTree-m_3a_100
ref	0	total_map	#coq-Maps-total_map
ref	0	V	#coq-SearchTree-V_3a_99
def	0	v₁	coq-SearchTree-v1_3a_101
def	0	v₂	coq-SearchTree-v2_3a_102
ref	0	V	#coq-SearchTree-V_3a_99
def	0	k	coq-SearchTree-k_3a_103
ref	0	key	#coq-SearchTree-key
ref	0	t_update	#coq-Maps-t_update
ref	0	t_update	#coq-Maps-t_update
ref	0	m	#coq-SearchTree-m_3a_100
ref	0	k	#coq-SearchTree-k_3a_103
ref	0	v₁	#coq-SearchTree-v1_3a_101
ref	0	k	#coq-SearchTree-k_3a_103
ref	0	v₂	#coq-SearchTree-v2_3a_102
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	t_update	#coq-Maps-t_update
ref	0	m	#coq-SearchTree-m_3a_100
ref	0	k	#coq-SearchTree-k_3a_103
ref	0	v₂	#coq-SearchTree-v2_3a_102
ref	0	t_update_same	#coq-Maps-t_update_same
def	0	V	coq-SearchTree-V_3a_104
def	0	k	coq-SearchTree-k_3a_105
ref	0	key	#coq-SearchTree-key
def	0	m	coq-SearchTree-m_3a_106
ref	0	total_map	#coq-Maps-total_map
ref	0	V	#coq-SearchTree-V_3a_104
ref	0	t_update	#coq-Maps-t_update
ref	0	m	#coq-SearchTree-m_3a_106
ref	0	k	#coq-SearchTree-k_3a_105
ref	0	m	#coq-SearchTree-m_3a_106
ref	0	k	#coq-SearchTree-k_3a_105
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-SearchTree-m_3a_106
ref	0	t_update_permute	#coq-Maps-t_update_permute
def	0	V	coq-SearchTree-V_3a_107
def	0	v₁	coq-SearchTree-v1_3a_108
def	0	v₂	coq-SearchTree-v2_3a_109
ref	0	V	#coq-SearchTree-V_3a_107
def	0	k₁	coq-SearchTree-k1_3a_110
def	0	k₂	coq-SearchTree-k2_3a_111
ref	0	key	#coq-SearchTree-key
def	0	m	coq-SearchTree-m_3a_112
ref	0	total_map	#coq-Maps-total_map
ref	0	V	#coq-SearchTree-V_3a_107
ref	0	k₂	#coq-SearchTree-k2_3a_111
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	k₁	#coq-SearchTree-k1_3a_110
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	t_update	#coq-Maps-t_update
ref	0	t_update	#coq-Maps-t_update
ref	0	m	#coq-SearchTree-m_3a_112
ref	0	k₂	#coq-SearchTree-k2_3a_111
ref	0	v₂	#coq-SearchTree-v2_3a_109
ref	0	k₁	#coq-SearchTree-k1_3a_110
ref	0	v₁	#coq-SearchTree-v1_3a_108
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	t_update	#coq-Maps-t_update
ref	0	t_update	#coq-Maps-t_update
ref	0	m	#coq-SearchTree-m_3a_112
ref	0	k₁	#coq-SearchTree-k1_3a_110
ref	0	v₁	#coq-SearchTree-v1_3a_108
ref	0	k₂	#coq-SearchTree-k2_3a_111
ref	0	v₂	#coq-SearchTree-v2_3a_109
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	lookup_insert_shadow	coq-SearchTree-lookup_insert_shadow
def	0	V	coq-SearchTree-V_3a_113
def	0	t	coq-SearchTree-t_3a_114
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_113
def	0	v	coq-SearchTree-v_3a_115
def	0	v'	coq-SearchTree-v_27__3a_116
def	0	d	coq-SearchTree-d_3a_117
ref	0	V	#coq-SearchTree-V_3a_113
def	0	k	coq-SearchTree-k_3a_118
def	0	k'	coq-SearchTree-k_27__3a_119
ref	0	key	#coq-SearchTree-key
ref	0	lookup	#coq-SearchTree-lookup
ref	0	d	#coq-SearchTree-d_3a_117
ref	0	k'	#coq-SearchTree-k_27__3a_119
ref	0	insert	#coq-SearchTree-insert
ref	0	k	#coq-SearchTree-k_3a_118
ref	0	v	#coq-SearchTree-v_3a_115
ref	0	insert	#coq-SearchTree-insert
ref	0	k	#coq-SearchTree-k_3a_118
ref	0	v'	#coq-SearchTree-v_27__3a_116
ref	0	t	#coq-SearchTree-t_3a_114
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	lookup	#coq-SearchTree-lookup
ref	0	d	#coq-SearchTree-d_3a_117
ref	0	k'	#coq-SearchTree-k_27__3a_119
ref	0	insert	#coq-SearchTree-insert
ref	0	k	#coq-SearchTree-k_3a_118
ref	0	v	#coq-SearchTree-v_3a_115
ref	0	t	#coq-SearchTree-t_3a_114
ref	0	=?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#ad2ec4e405f68c46c0a176e3e94ae2e3
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	lookup_insert_same	coq-SearchTree-lookup_insert_same
def	0	V	coq-SearchTree-V_3a_120
def	0	k	coq-SearchTree-k_3a_121
def	0	k'	coq-SearchTree-k_27__3a_122
ref	0	key	#coq-SearchTree-key
def	0	d	coq-SearchTree-d_3a_123
ref	0	V	#coq-SearchTree-V_3a_120
def	0	t	coq-SearchTree-t_3a_124
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_120
ref	0	lookup	#coq-SearchTree-lookup
ref	0	d	#coq-SearchTree-d_3a_123
ref	0	k'	#coq-SearchTree-k_27__3a_122
ref	0	insert	#coq-SearchTree-insert
ref	0	k	#coq-SearchTree-k_3a_121
ref	0	lookup	#coq-SearchTree-lookup
ref	0	d	#coq-SearchTree-d_3a_123
ref	0	k	#coq-SearchTree-k_3a_121
ref	0	t	#coq-SearchTree-t_3a_124
ref	0	t	#coq-SearchTree-t_3a_124
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	lookup	#coq-SearchTree-lookup
ref	0	d	#coq-SearchTree-d_3a_123
ref	0	k'	#coq-SearchTree-k_27__3a_122
ref	0	t	#coq-SearchTree-t_3a_124
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
def	0	lookup_insert_permute	coq-SearchTree-lookup_insert_permute
def	0	V	coq-SearchTree-V_3a_125
def	0	v₁	coq-SearchTree-v1_3a_126
def	0	v₂	coq-SearchTree-v2_3a_127
def	0	d	coq-SearchTree-d_3a_128
ref	0	V	#coq-SearchTree-V_3a_125
def	0	k₁	coq-SearchTree-k1_3a_129
def	0	k₂	coq-SearchTree-k2_3a_130
def	0	k'	coq-SearchTree-k_27__3a_131
ref	0	key	#coq-SearchTree-key
def	0	t	coq-SearchTree-t_3a_132
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_125
ref	0	k₁	#coq-SearchTree-k1_3a_129
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	k₂	#coq-SearchTree-k2_3a_130
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	lookup	#coq-SearchTree-lookup
ref	0	d	#coq-SearchTree-d_3a_128
ref	0	k'	#coq-SearchTree-k_27__3a_131
ref	0	insert	#coq-SearchTree-insert
ref	0	k₁	#coq-SearchTree-k1_3a_129
ref	0	v₁	#coq-SearchTree-v1_3a_126
ref	0	insert	#coq-SearchTree-insert
ref	0	k₂	#coq-SearchTree-k2_3a_130
ref	0	v₂	#coq-SearchTree-v2_3a_127
ref	0	t	#coq-SearchTree-t_3a_132
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	lookup	#coq-SearchTree-lookup
ref	0	d	#coq-SearchTree-d_3a_128
ref	0	k'	#coq-SearchTree-k_27__3a_131
ref	0	insert	#coq-SearchTree-insert
ref	0	k₂	#coq-SearchTree-k2_3a_130
ref	0	v₂	#coq-SearchTree-v2_3a_127
ref	0	insert	#coq-SearchTree-insert
ref	0	k₁	#coq-SearchTree-k1_3a_129
ref	0	v₁	#coq-SearchTree-v1_3a_126
ref	0	t	#coq-SearchTree-t_3a_132
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
def	0	insert_shadow_equality	coq-SearchTree-insert_shadow_equality
def	0	V	coq-SearchTree-V_3a_133
def	0	t	coq-SearchTree-t_3a_134
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_133
def	0	k	coq-SearchTree-k_3a_135
ref	0	key	#coq-SearchTree-key
def	0	v	coq-SearchTree-v_3a_136
def	0	v'	coq-SearchTree-v_27__3a_137
ref	0	V	#coq-SearchTree-V_3a_133
ref	0	insert	#coq-SearchTree-insert
ref	0	k	#coq-SearchTree-k_3a_135
ref	0	v	#coq-SearchTree-v_3a_136
ref	0	insert	#coq-SearchTree-insert
ref	0	k	#coq-SearchTree-k_3a_135
ref	0	v'	#coq-SearchTree-v_27__3a_137
ref	0	t	#coq-SearchTree-t_3a_134
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	insert	#coq-SearchTree-insert
ref	0	k	#coq-SearchTree-k_3a_135
ref	0	v	#coq-SearchTree-v_3a_136
ref	0	t	#coq-SearchTree-t_3a_134
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
def	0	insert_same_equality_breaks	coq-SearchTree-insert_same_equality_breaks
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	V	coq-SearchTree-V_3a_138
def	0	d	coq-SearchTree-d_3a_139
ref	0	V	#coq-SearchTree-V_3a_138
def	0	t	coq-SearchTree-t_3a_140
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_138
def	0	k	coq-SearchTree-k_3a_141
ref	0	key	#coq-SearchTree-key
ref	0	),	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	insert	#coq-SearchTree-insert
ref	0	k	#coq-SearchTree-k_3a_141
ref	0	lookup	#coq-SearchTree-lookup
ref	0	d	#coq-SearchTree-d_3a_139
ref	0	k	#coq-SearchTree-k_3a_141
ref	0	t	#coq-SearchTree-t_3a_140
ref	0	t	#coq-SearchTree-t_3a_140
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	t	#coq-SearchTree-t_3a_140
def	0	insert_permute_equality_breaks	coq-SearchTree-insert_permute_equality_breaks
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	V	coq-SearchTree-V_3a_142
def	0	v₁	coq-SearchTree-v1_3a_143
def	0	v₂	coq-SearchTree-v2_3a_144
ref	0	V	#coq-SearchTree-V_3a_142
def	0	k₁	coq-SearchTree-k1_3a_145
def	0	k₂	coq-SearchTree-k2_3a_146
ref	0	key	#coq-SearchTree-key
def	0	t	coq-SearchTree-t_3a_147
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_142
ref	0	),	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	k₁	#coq-SearchTree-k1_3a_145
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	k₂	#coq-SearchTree-k2_3a_146
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	insert	#coq-SearchTree-insert
ref	0	k₁	#coq-SearchTree-k1_3a_145
ref	0	v₁	#coq-SearchTree-v1_3a_143
ref	0	insert	#coq-SearchTree-insert
ref	0	k₂	#coq-SearchTree-k2_3a_146
ref	0	v₂	#coq-SearchTree-v2_3a_144
ref	0	t	#coq-SearchTree-t_3a_147
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	insert	#coq-SearchTree-insert
ref	0	k₂	#coq-SearchTree-k2_3a_146
ref	0	v₂	#coq-SearchTree-v2_3a_144
ref	0	insert	#coq-SearchTree-insert
ref	0	k₁	#coq-SearchTree-k1_3a_145
ref	0	v₁	#coq-SearchTree-v1_3a_143
ref	0	t	#coq-SearchTree-t_3a_147
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
def	0	elements	coq-SearchTree-elements
def	0	V	coq-SearchTree-V_3a_148
def	0	t	coq-SearchTree-t_3a_149
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_148
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	key	#coq-SearchTree-key
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	V	#coq-SearchTree-V_3a_148
ref	0	t	#coq-SearchTree-t_3a_149
ref	0	E	#coq-SearchTree-E
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	T	#coq-SearchTree-T
ref	0	elements	@SearchTree
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	elements	@SearchTree
def	0	elements_ex	coq-SearchTree-elements_ex
ref	0	elements	#coq-SearchTree-elements
ref	0	ex_tree	#coq-SearchTree-ex_tree
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
def	0	elements_complete_broken_spec	coq-SearchTree-elements_complete_broken_spec
def	0	V	coq-SearchTree-V_3a_152
def	0	k	coq-SearchTree-k_3a_153
ref	0	key	#coq-SearchTree-key
def	0	v	coq-SearchTree-v_3a_154
def	0	d	coq-SearchTree-d_3a_155
ref	0	V	#coq-SearchTree-V_3a_152
def	0	t	coq-SearchTree-t_3a_156
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_152
ref	0	BST	#coq-SearchTree-BST
ref	0	t	#coq-SearchTree-t_3a_156
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	lookup	#coq-SearchTree-lookup
ref	0	d	#coq-SearchTree-d_3a_155
ref	0	k	#coq-SearchTree-k_3a_153
ref	0	t	#coq-SearchTree-t_3a_156
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	v	#coq-SearchTree-v_3a_154
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	In	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#In
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	k	#coq-SearchTree-k_3a_153
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	v	#coq-SearchTree-v_3a_154
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	elements	#coq-SearchTree-elements
ref	0	t	#coq-SearchTree-t_3a_156
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
def	0	elements_complete_broken	coq-SearchTree-elements_complete_broken
ref	0	elements_complete_broken_spec	#coq-SearchTree-elements_complete_broken_spec
ref	0	elements_complete_broken_spec	#coq-SearchTree-elements_complete_broken_spec
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
def	0	elements_complete_spec	coq-SearchTree-elements_complete_spec
def	0	V	coq-SearchTree-V_3a_157
def	0	k	coq-SearchTree-k_3a_158
ref	0	key	#coq-SearchTree-key
def	0	v	coq-SearchTree-v_3a_159
def	0	d	coq-SearchTree-d_3a_160
ref	0	V	#coq-SearchTree-V_3a_157
def	0	t	coq-SearchTree-t_3a_161
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_157
ref	0	bound	#coq-SearchTree-bound
ref	0	k	#coq-SearchTree-k_3a_158
ref	0	t	#coq-SearchTree-t_3a_161
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	lookup	#coq-SearchTree-lookup
ref	0	d	#coq-SearchTree-d_3a_160
ref	0	k	#coq-SearchTree-k_3a_158
ref	0	t	#coq-SearchTree-t_3a_161
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	v	#coq-SearchTree-v_3a_159
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	In	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#In
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	k	#coq-SearchTree-k_3a_158
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	v	#coq-SearchTree-v_3a_159
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	elements	#coq-SearchTree-elements
ref	0	t	#coq-SearchTree-t_3a_161
"#

/-- Links of the Coq block `(links := 36)`. -/
def b36 : String := r#"
def	0	elements_complete	coq-SearchTree-elements_complete
ref	0	elements_complete_spec	#coq-SearchTree-elements_complete_spec
"#

/-- Links of the Coq block `(links := 37)`. -/
def b37 : String := r#"
def	0	elements_correct_spec	coq-SearchTree-elements_correct_spec
def	0	V	coq-SearchTree-V_3a_162
def	0	k	coq-SearchTree-k_3a_163
ref	0	key	#coq-SearchTree-key
def	0	v	coq-SearchTree-v_3a_164
def	0	d	coq-SearchTree-d_3a_165
ref	0	V	#coq-SearchTree-V_3a_162
def	0	t	coq-SearchTree-t_3a_166
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_162
ref	0	BST	#coq-SearchTree-BST
ref	0	t	#coq-SearchTree-t_3a_166
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	In	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#In
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	k	#coq-SearchTree-k_3a_163
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	v	#coq-SearchTree-v_3a_164
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	elements	#coq-SearchTree-elements
ref	0	t	#coq-SearchTree-t_3a_166
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bound	#coq-SearchTree-bound
ref	0	k	#coq-SearchTree-k_3a_163
ref	0	t	#coq-SearchTree-t_3a_166
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	lookup	#coq-SearchTree-lookup
ref	0	d	#coq-SearchTree-d_3a_165
ref	0	k	#coq-SearchTree-k_3a_163
ref	0	t	#coq-SearchTree-t_3a_166
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	v	#coq-SearchTree-v_3a_164
"#

/-- Links of the Coq block `(links := 38)`. -/
def b38 : String := r#"
ref	0	Forall_app	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#Forall_app
"#

/-- Links of the Coq block `(links := 39)`. -/
def b39 : String := r#"
def	0	uncurry	coq-SearchTree-uncurry
def	0	X	coq-SearchTree-X_3a_167
def	0	Y	coq-SearchTree-Y_3a_168
def	0	Z	coq-SearchTree-Z_3a_169
def	0	f	coq-SearchTree-f_3a_170
ref	0	X	#coq-SearchTree-X_3a_167
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Y	#coq-SearchTree-Y_3a_168
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Z	#coq-SearchTree-Z_3a_169
def	0	(	coq-SearchTree-pat_3a_173
def	0	a	coq-SearchTree-a_3a_172
def	0	b	coq-SearchTree-b_3a_171
ref	0	f	#coq-SearchTree-f_3a_170
ref	0	a	#coq-SearchTree-a_3a_172
ref	0	b	#coq-SearchTree-b_3a_171
ref	0	uncurry	#coq-SearchTree-uncurry
def	0	elements_preserves_forall	coq-SearchTree-elements_preserves_forall
def	0	V	coq-SearchTree-V_3a_174
def	0	P	coq-SearchTree-P_3a_175
ref	0	key	#coq-SearchTree-key
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	V	#coq-SearchTree-V_3a_174
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	t	coq-SearchTree-t_3a_176
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_174
ref	0	ForallT	#coq-SearchTree-ForallT
ref	0	P	#coq-SearchTree-P_3a_175
ref	0	t	#coq-SearchTree-t_3a_176
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Forall	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#Forall
ref	0	uncurry	#coq-SearchTree-uncurry
ref	0	P	#coq-SearchTree-P_3a_175
ref	0	elements	#coq-SearchTree-elements
ref	0	t	#coq-SearchTree-t_3a_176
"#

/-- Links of the Coq block `(links := 40)`. -/
def b40 : String := r#"
def	0	elements_preserves_relation	coq-SearchTree-elements_preserves_relation
def	0	V	coq-SearchTree-V_3a_177
def	0	k	coq-SearchTree-k_3a_178
def	0	k'	coq-SearchTree-k_27__3a_179
ref	0	key	#coq-SearchTree-key
def	0	v	coq-SearchTree-v_3a_180
ref	0	V	#coq-SearchTree-V_3a_177
def	0	t	coq-SearchTree-t_3a_181
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_177
def	0	R	coq-SearchTree-R_3a_182
ref	0	key	#coq-SearchTree-key
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	key	#coq-SearchTree-key
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ForallT	#coq-SearchTree-ForallT
def	0	y	coq-SearchTree-y_3a_183
ref	0	R	#coq-SearchTree-R_3a_182
ref	0	y	#coq-SearchTree-y_3a_183
ref	0	k'	#coq-SearchTree-k_27__3a_179
ref	0	t	#coq-SearchTree-t_3a_181
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	In	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#In
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	k	#coq-SearchTree-k_3a_178
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	v	#coq-SearchTree-v_3a_180
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	elements	#coq-SearchTree-elements
ref	0	t	#coq-SearchTree-t_3a_181
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	R	#coq-SearchTree-R_3a_182
ref	0	k	#coq-SearchTree-k_3a_178
ref	0	k'	#coq-SearchTree-k_27__3a_179
"#

/-- Links of the Coq block `(links := 41)`. -/
def b41 : String := r#"
def	0	elements_correct	coq-SearchTree-elements_correct
ref	0	elements_correct_spec	#coq-SearchTree-elements_correct_spec
"#

/-- Links of the Coq block `(links := 42)`. -/
def b42 : String := r#"
def	0	elements_complete_inverse	coq-SearchTree-elements_complete_inverse
def	0	V	coq-SearchTree-V_3a_184
def	0	k	coq-SearchTree-k_3a_185
ref	0	key	#coq-SearchTree-key
def	0	v	coq-SearchTree-v_3a_186
ref	0	V	#coq-SearchTree-V_3a_184
def	0	t	coq-SearchTree-t_3a_187
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_184
ref	0	BST	#coq-SearchTree-BST
ref	0	t	#coq-SearchTree-t_3a_187
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bound	#coq-SearchTree-bound
ref	0	k	#coq-SearchTree-k_3a_185
ref	0	t	#coq-SearchTree-t_3a_187
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	In	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#In
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	k	#coq-SearchTree-k_3a_185
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	v	#coq-SearchTree-v_3a_186
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	elements	#coq-SearchTree-elements
ref	0	t	#coq-SearchTree-t_3a_187
"#

/-- Links of the Coq block `(links := 43)`. -/
def b43 : String := r#"
def	0	bound_value	coq-SearchTree-bound_value
def	0	V	coq-SearchTree-V_3a_188
def	0	k	coq-SearchTree-k_3a_189
ref	0	key	#coq-SearchTree-key
def	0	t	coq-SearchTree-t_3a_190
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_188
ref	0	bound	#coq-SearchTree-bound
ref	0	k	#coq-SearchTree-k_3a_189
ref	0	t	#coq-SearchTree-t_3a_190
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	v	coq-SearchTree-v_3a_191
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	d	coq-SearchTree-d_3a_192
ref	0	lookup	#coq-SearchTree-lookup
ref	0	d	#coq-SearchTree-d_3a_192
ref	0	k	#coq-SearchTree-k_3a_189
ref	0	t	#coq-SearchTree-t_3a_190
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	v	#coq-SearchTree-v_3a_191
"#

/-- Links of the Coq block `(links := 44)`. -/
def b44 : String := r#"
def	0	elements_correct_inverse	coq-SearchTree-elements_correct_inverse
def	0	V	coq-SearchTree-V_3a_193
def	0	k	coq-SearchTree-k_3a_194
ref	0	key	#coq-SearchTree-key
def	0	t	coq-SearchTree-t_3a_195
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_193
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	v	coq-SearchTree-v_3a_196
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	In	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#In
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	k	#coq-SearchTree-k_3a_194
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	v	#coq-SearchTree-v_3a_196
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	elements	#coq-SearchTree-elements
ref	0	t	#coq-SearchTree-t_3a_195
ref	1	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bound	#coq-SearchTree-bound
ref	0	k	#coq-SearchTree-k_3a_194
ref	0	t	#coq-SearchTree-t_3a_195
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
"#

/-- Links of the Coq block `(links := 45)`. -/
def b45 : String := r#"
def	0	sorted_app	coq-SearchTree-sorted_app
def	0	l₁	coq-SearchTree-l1_3a_197
def	0	l₂	coq-SearchTree-l2_3a_198
def	0	x	coq-SearchTree-x_3a_199
ref	0	Sort.sorted	#coq-Sort-sorted
ref	0	l₁	#coq-SearchTree-l1_3a_197
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Sort.sorted	#coq-Sort-sorted
ref	0	l₂	#coq-SearchTree-l2_3a_198
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Forall	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#Forall
def	0	n	coq-SearchTree-n_3a_200
ref	0	n	#coq-SearchTree-n_3a_200
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	x	#coq-SearchTree-x_3a_199
ref	0	l₁	#coq-SearchTree-l1_3a_197
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Forall	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#Forall
def	0	n	coq-SearchTree-n_3a_201
ref	0	n	#coq-SearchTree-n_3a_201
ref	0	>	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'>'_x
ref	0	x	#coq-SearchTree-x_3a_199
ref	0	l₂	#coq-SearchTree-l2_3a_198
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Sort.sorted	#coq-Sort-sorted
ref	0	l₁	#coq-SearchTree-l1_3a_197
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	x	#coq-SearchTree-x_3a_199
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	l₂	#coq-SearchTree-l2_3a_198
"#

/-- Links of the Coq block `(links := 46)`. -/
def b46 : String := r#"
def	0	list_keys	coq-SearchTree-list_keys
def	0	V	coq-SearchTree-V_3a_202
def	0	lst	coq-SearchTree-lst_3a_203
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	key	#coq-SearchTree-key
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	V	#coq-SearchTree-V_3a_202
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
ref	0	fst	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#fst
ref	0	lst	#coq-SearchTree-lst_3a_203
"#

/-- Links of the Coq block `(links := 47)`. -/
def b47 : String := r#"
def	0	sorted_elements	coq-SearchTree-sorted_elements
def	0	V	coq-SearchTree-V_3a_204
def	0	t	coq-SearchTree-t_3a_205
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_204
ref	0	BST	#coq-SearchTree-BST
ref	0	t	#coq-SearchTree-t_3a_205
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Sort.sorted	#coq-Sort-sorted
ref	0	list_keys	#coq-SearchTree-list_keys
ref	0	elements	#coq-SearchTree-elements
ref	0	t	#coq-SearchTree-t_3a_205
"#

/-- Links of the Coq block `(links := 48)`. -/
def b48 : String := r#"
def	0	disjoint	coq-SearchTree-disjoint
def	0	X	coq-SearchTree-X_3a_206
def	0	l₁	coq-SearchTree-l1_3a_207
def	0	l₂	coq-SearchTree-l2_3a_208
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	X	#coq-SearchTree-X_3a_206
def	0	x	coq-SearchTree-x_3a_209
ref	0	X	#coq-SearchTree-X_3a_206
ref	0	In	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#In
ref	0	x	#coq-SearchTree-x_3a_209
ref	0	l₁	#coq-SearchTree-l1_3a_207
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	In	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#In
ref	0	x	#coq-SearchTree-x_3a_209
ref	0	l₂	#coq-SearchTree-l2_3a_208
"#

/-- Links of the Coq block `(links := 49)`. -/
def b49 : String := r#"
def	0	NoDup_append	coq-SearchTree-NoDup_append
def	0	X	coq-SearchTree-X_3a_210
def	0	l₁	coq-SearchTree-l1_3a_211
def	0	l₂	coq-SearchTree-l2_3a_212
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	X	#coq-SearchTree-X_3a_210
ref	0	NoDup	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#NoDup
ref	0	l₁	#coq-SearchTree-l1_3a_211
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	NoDup	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#NoDup
ref	0	l₂	#coq-SearchTree-l2_3a_212
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	disjoint	#coq-SearchTree-disjoint
ref	0	l₁	#coq-SearchTree-l1_3a_211
ref	0	l₂	#coq-SearchTree-l2_3a_212
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	NoDup	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#NoDup
ref	0	l₁	#coq-SearchTree-l1_3a_211
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	l₂	#coq-SearchTree-l2_3a_212
"#

/-- Links of the Coq block `(links := 50)`. -/
def b50 : String := r#"
def	0	elements_nodup_keys	coq-SearchTree-elements_nodup_keys
def	0	V	coq-SearchTree-V_3a_213
def	0	t	coq-SearchTree-t_3a_214
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_213
ref	0	BST	#coq-SearchTree-BST
ref	0	t	#coq-SearchTree-t_3a_214
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	NoDup	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#NoDup
ref	0	list_keys	#coq-SearchTree-list_keys
ref	0	elements	#coq-SearchTree-elements
ref	0	t	#coq-SearchTree-t_3a_214
"#

/-- Links of the Coq block `(links := 51)`. -/
def b51 : String := r#"
def	0	fast_elements_tr	coq-SearchTree-fast_elements_tr
def	0	V	coq-SearchTree-V_3a_215
def	0	t	coq-SearchTree-t_3a_216
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_215
def	0	acc	coq-SearchTree-acc_3a_217
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	key	#coq-SearchTree-key
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	V	#coq-SearchTree-V_3a_215
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	key	#coq-SearchTree-key
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	V	#coq-SearchTree-V_3a_215
ref	0	t	#coq-SearchTree-t_3a_216
ref	0	E	#coq-SearchTree-E
ref	0	acc	#coq-SearchTree-acc_3a_217
ref	0	T	#coq-SearchTree-T
ref	0	fast_elements_tr	@SearchTree
ref	1	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	fast_elements_tr	@SearchTree
ref	0	acc	#coq-SearchTree-acc_3a_217
def	0	fast_elements	coq-SearchTree-fast_elements
def	0	V	coq-SearchTree-V_3a_220
def	0	t	coq-SearchTree-t_3a_221
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_220
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	key	#coq-SearchTree-key
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	V	#coq-SearchTree-V_3a_220
ref	0	fast_elements_tr	#coq-SearchTree-fast_elements_tr
ref	0	t	#coq-SearchTree-t_3a_221
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
"#

/-- Links of the Coq block `(links := 52)`. -/
def b52 : String := r#"
def	0	fast_elements_tr_helper	coq-SearchTree-fast_elements_tr_helper
def	0	V	coq-SearchTree-V_3a_222
def	0	t	coq-SearchTree-t_3a_223
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_222
def	0	lst	coq-SearchTree-lst_3a_224
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	key	#coq-SearchTree-key
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	V	#coq-SearchTree-V_3a_222
ref	0	fast_elements_tr	#coq-SearchTree-fast_elements_tr
ref	0	t	#coq-SearchTree-t_3a_223
ref	0	lst	#coq-SearchTree-lst_3a_224
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	elements	#coq-SearchTree-elements
ref	0	t	#coq-SearchTree-t_3a_223
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	lst	#coq-SearchTree-lst_3a_224
def	0	fast_elements_eq_elements	coq-SearchTree-fast_elements_eq_elements
def	0	V	coq-SearchTree-V_3a_225
def	0	t	coq-SearchTree-t_3a_226
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_225
ref	0	fast_elements	#coq-SearchTree-fast_elements
ref	0	t	#coq-SearchTree-t_3a_226
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	elements	#coq-SearchTree-elements
ref	0	t	#coq-SearchTree-t_3a_226
"#

/-- Links of the Coq block `(links := 53)`. -/
def b53 : String := r#"
def	0	fast_elements_correct	coq-SearchTree-fast_elements_correct
def	0	V	coq-SearchTree-V_3a_227
def	0	k	coq-SearchTree-k_3a_228
ref	0	key	#coq-SearchTree-key
def	0	v	coq-SearchTree-v_3a_229
def	0	d	coq-SearchTree-d_3a_230
ref	0	V	#coq-SearchTree-V_3a_227
def	0	t	coq-SearchTree-t_3a_231
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_227
ref	0	BST	#coq-SearchTree-BST
ref	0	t	#coq-SearchTree-t_3a_231
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	In	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#In
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	k	#coq-SearchTree-k_3a_228
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	v	#coq-SearchTree-v_3a_229
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	fast_elements	#coq-SearchTree-fast_elements
ref	0	t	#coq-SearchTree-t_3a_231
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bound	#coq-SearchTree-bound
ref	0	k	#coq-SearchTree-k_3a_228
ref	0	t	#coq-SearchTree-t_3a_231
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	lookup	#coq-SearchTree-lookup
ref	0	d	#coq-SearchTree-d_3a_230
ref	0	k	#coq-SearchTree-k_3a_228
ref	0	t	#coq-SearchTree-t_3a_231
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	v	#coq-SearchTree-v_3a_229
ref	0	fast_elements_eq_elements	#coq-SearchTree-fast_elements_eq_elements
ref	0	elements_correct	#coq-SearchTree-elements_correct
"#

/-- Links of the Coq block `(links := 54)`. -/
def b54 : String := r#"
def	0	elements_empty	coq-SearchTree-elements_empty
def	0	V	coq-SearchTree-V_3a_232
ref	0	elements	#coq-SearchTree-elements
ref	0	V	#coq-SearchTree-V_3a_232
ref	0	empty_tree	#coq-SearchTree-empty_tree
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
"#

/-- Links of the Coq block `(links := 55)`. -/
def b55 : String := r#"
def	0	kvs_insert	coq-SearchTree-kvs_insert
def	0	V	coq-SearchTree-V_3a_233
def	0	k	coq-SearchTree-k_3a_234
ref	0	key	#coq-SearchTree-key
def	0	v	coq-SearchTree-v_3a_235
ref	0	V	#coq-SearchTree-V_3a_233
def	0	kvs	coq-SearchTree-kvs_3a_236
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	key	#coq-SearchTree-key
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	V	#coq-SearchTree-V_3a_233
ref	0	kvs	#coq-SearchTree-kvs_3a_236
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	k	#coq-SearchTree-k_3a_234
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	v	#coq-SearchTree-v_3a_235
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	k	#coq-SearchTree-k_3a_234
ref	0	<?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	k	#coq-SearchTree-k_3a_234
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	v	#coq-SearchTree-v_3a_235
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	kvs	#coq-SearchTree-kvs_3a_236
ref	0	k	#coq-SearchTree-k_3a_234
ref	0	>?	#coq-Perm-5ea9023a94e85f78711b2bf8cc72c8f4
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	kvs_insert	@SearchTree
ref	0	k	#coq-SearchTree-k_3a_234
ref	0	v	#coq-SearchTree-v_3a_235
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	k	#coq-SearchTree-k_3a_234
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	v	#coq-SearchTree-v_3a_235
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
"#

/-- Links of the Coq block `(links := 56)`. -/
def b56 : String := r#"
def	0	kvs_insert_split	coq-SearchTree-kvs_insert_split
def	0	V	coq-SearchTree-V_3a_239
def	0	v	coq-SearchTree-v_3a_240
def	0	v₀	coq-SearchTree-v0_3a_241
ref	0	V	#coq-SearchTree-V_3a_239
def	0	e₁	coq-SearchTree-e1_3a_242
def	0	e₂	coq-SearchTree-e2_3a_243
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	key	#coq-SearchTree-key
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	V	#coq-SearchTree-V_3a_239
def	0	k	coq-SearchTree-k_3a_244
def	0	k₀	coq-SearchTree-k0_3a_245
ref	0	key	#coq-SearchTree-key
ref	0	Forall	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#Forall
def	1	(	coq-SearchTree-pat_3a_247
def	0	k'	coq-SearchTree-k_27__3a_246
ref	0	k'	#coq-SearchTree-k_27__3a_246
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	k₀	#coq-SearchTree-k0_3a_245
ref	0	e₁	#coq-SearchTree-e1_3a_242
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Forall	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#Forall
def	1	(	coq-SearchTree-pat_3a_249
def	0	k'	coq-SearchTree-k_27__3a_248
ref	0	k'	#coq-SearchTree-k_27__3a_248
ref	0	>	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'>'_x
ref	0	k₀	#coq-SearchTree-k0_3a_245
ref	0	e₂	#coq-SearchTree-e2_3a_243
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	kvs_insert	#coq-SearchTree-kvs_insert
ref	0	k	#coq-SearchTree-k_3a_244
ref	0	v	#coq-SearchTree-v_3a_240
ref	0	e₁	#coq-SearchTree-e1_3a_242
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	k₀	#coq-SearchTree-k0_3a_245
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	v₀	#coq-SearchTree-v0_3a_241
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	e₂	#coq-SearchTree-e2_3a_243
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	k	#coq-SearchTree-k_3a_244
ref	0	<?	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#6b7621b45fff0af5e2b2cbb2bc2d4e1d
ref	0	k₀	#coq-SearchTree-k0_3a_245
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	kvs_insert	#coq-SearchTree-kvs_insert
ref	0	k	#coq-SearchTree-k_3a_244
ref	0	v	#coq-SearchTree-v_3a_240
ref	0	e₁	#coq-SearchTree-e1_3a_242
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	k₀	#coq-SearchTree-k0_3a_245
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	v₀	#coq-SearchTree-v0_3a_241
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	e₂	#coq-SearchTree-e2_3a_243
ref	0	k	#coq-SearchTree-k_3a_244
ref	0	>?	#coq-Perm-5ea9023a94e85f78711b2bf8cc72c8f4
ref	0	k₀	#coq-SearchTree-k0_3a_245
ref	0	e₁	#coq-SearchTree-e1_3a_242
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	k₀	#coq-SearchTree-k0_3a_245
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	v₀	#coq-SearchTree-v0_3a_241
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	::(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	kvs_insert	#coq-SearchTree-kvs_insert
ref	0	k	#coq-SearchTree-k_3a_244
ref	0	v	#coq-SearchTree-v_3a_240
ref	0	e₂	#coq-SearchTree-e2_3a_243
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	e₁	#coq-SearchTree-e1_3a_242
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	k	#coq-SearchTree-k_3a_244
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	v	#coq-SearchTree-v_3a_240
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	e₂	#coq-SearchTree-e2_3a_243
"#

/-- Links of the Coq block `(links := 57)`. -/
def b57 : String := r#"
def	0	kvs_insert_elements	coq-SearchTree-kvs_insert_elements
def	0	V	coq-SearchTree-V_3a_250
def	0	t	coq-SearchTree-t_3a_251
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_250
ref	0	BST	#coq-SearchTree-BST
ref	0	t	#coq-SearchTree-t_3a_251
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	k	coq-SearchTree-k_3a_252
ref	0	key	#coq-SearchTree-key
def	0	v	coq-SearchTree-v_3a_253
ref	0	V	#coq-SearchTree-V_3a_250
ref	0	elements	#coq-SearchTree-elements
ref	0	insert	#coq-SearchTree-insert
ref	0	k	#coq-SearchTree-k_3a_252
ref	0	v	#coq-SearchTree-v_3a_253
ref	0	t	#coq-SearchTree-t_3a_251
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	kvs_insert	#coq-SearchTree-kvs_insert
ref	0	k	#coq-SearchTree-k_3a_252
ref	0	v	#coq-SearchTree-v_3a_253
ref	0	elements	#coq-SearchTree-elements
ref	0	t	#coq-SearchTree-t_3a_251
"#

/-- Links of the Coq block `(links := 58)`. -/
def b58 : String := r#"
def	0	map_of_list	coq-SearchTree-map_of_list
def	0	V	coq-SearchTree-V_3a_254
def	0	el	coq-SearchTree-el_3a_255
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	key	#coq-SearchTree-key
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	V	#coq-SearchTree-V_3a_254
ref	0	partial_map	#coq-Maps-partial_map
ref	0	V	#coq-SearchTree-V_3a_254
ref	0	el	#coq-SearchTree-el_3a_255
ref	0	[]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ae9a5e1034e143b218b09d8e454472bd
ref	0	empty	#coq-Maps-empty
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	update	#coq-Maps-update
ref	0	map_of_list	@SearchTree
def	0	Abs	coq-SearchTree-Abs
def	0	V	coq-SearchTree-V_3a_258
def	0	t	coq-SearchTree-t_3a_259
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_258
ref	0	partial_map	#coq-Maps-partial_map
ref	0	V	#coq-SearchTree-V_3a_258
ref	0	map_of_list	#coq-SearchTree-map_of_list
ref	0	elements	#coq-SearchTree-elements
ref	0	t	#coq-SearchTree-t_3a_259
"#

/-- Links of the Coq block `(links := 59)`. -/
def b59 : String := r#"
def	0	find	coq-SearchTree-find
def	0	V	coq-SearchTree-V_3a_260
def	0	d	coq-SearchTree-d_3a_261
ref	0	V	#coq-SearchTree-V_3a_260
def	0	k	coq-SearchTree-k_3a_262
ref	0	key	#coq-SearchTree-key
def	0	m	coq-SearchTree-m_3a_263
ref	0	partial_map	#coq-Maps-partial_map
ref	0	V	#coq-SearchTree-V_3a_260
ref	0	V	#coq-SearchTree-V_3a_260
ref	0	m	#coq-SearchTree-m_3a_263
ref	0	k	#coq-SearchTree-k_3a_262
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	d	#coq-SearchTree-d_3a_261
"#

/-- Links of the Coq block `(links := 60)`. -/
def b60 : String := r#"
def	0	map_bound	coq-SearchTree-map_bound
def	0	V	coq-SearchTree-V_3a_264
def	0	k	coq-SearchTree-k_3a_265
ref	0	key	#coq-SearchTree-key
def	0	m	coq-SearchTree-m_3a_266
ref	0	partial_map	#coq-Maps-partial_map
ref	0	V	#coq-SearchTree-V_3a_264
ref	0	bool	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bool
ref	0	m	#coq-SearchTree-m_3a_266
ref	0	k	#coq-SearchTree-k_3a_265
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	true	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#true
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
"#

/-- Links of the Coq block `(links := 61)`. -/
def b61 : String := r#"
def	0	in_fst	coq-SearchTree-in_fst
def	0	X	coq-SearchTree-X_3a_267
def	0	Y	coq-SearchTree-Y_3a_268
def	0	lst	coq-SearchTree-lst_3a_269
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	X	#coq-SearchTree-X_3a_267
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	Y	#coq-SearchTree-Y_3a_268
def	0	x	coq-SearchTree-x_3a_270
ref	0	X	#coq-SearchTree-X_3a_267
def	0	y	coq-SearchTree-y_3a_271
ref	0	Y	#coq-SearchTree-Y_3a_268
ref	0	In	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#In
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	x	#coq-SearchTree-x_3a_270
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	y	#coq-SearchTree-y_3a_271
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	lst	#coq-SearchTree-lst_3a_269
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	In	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#In
ref	0	x	#coq-SearchTree-x_3a_270
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
ref	0	fst	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#fst
ref	0	lst	#coq-SearchTree-lst_3a_269
"#

/-- Links of the Coq block `(links := 62)`. -/
def b62 : String := r#"
def	0	in_map_of_list	coq-SearchTree-in_map_of_list
def	0	V	coq-SearchTree-V_3a_272
def	0	el	coq-SearchTree-el_3a_273
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	key	#coq-SearchTree-key
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	V	#coq-SearchTree-V_3a_272
def	0	k	coq-SearchTree-k_3a_274
ref	0	key	#coq-SearchTree-key
def	0	v	coq-SearchTree-v_3a_275
ref	0	V	#coq-SearchTree-V_3a_272
ref	0	NoDup	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#NoDup
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
ref	0	fst	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#fst
ref	0	el	#coq-SearchTree-el_3a_273
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	In	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#In
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	k	#coq-SearchTree-k_3a_274
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	v	#coq-SearchTree-v_3a_275
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	el	#coq-SearchTree-el_3a_273
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	map_of_list	#coq-SearchTree-map_of_list
ref	0	el	#coq-SearchTree-el_3a_273
ref	0	k	#coq-SearchTree-k_3a_274
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	v	#coq-SearchTree-v_3a_275
"#

/-- Links of the Coq block `(links := 63)`. -/
def b63 : String := r#"
def	0	not_in_map_of_list	coq-SearchTree-not_in_map_of_list
def	0	V	coq-SearchTree-V_3a_276
def	0	el	coq-SearchTree-el_3a_277
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	key	#coq-SearchTree-key
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	V	#coq-SearchTree-V_3a_276
def	0	k	coq-SearchTree-k_3a_278
ref	0	key	#coq-SearchTree-key
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	In	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#In
ref	0	k	#coq-SearchTree-k_3a_278
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
ref	0	fst	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#fst
ref	0	el	#coq-SearchTree-el_3a_277
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	map_of_list	#coq-SearchTree-map_of_list
ref	0	el	#coq-SearchTree-el_3a_277
ref	0	k	#coq-SearchTree-k_3a_278
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 64)`. -/
def b64 : String := r#"
def	0	empty_relate	coq-SearchTree-empty_relate
def	0	V	coq-SearchTree-V_3a_279
ref	0	Abs	#coq-SearchTree-Abs
ref	0	V	#coq-SearchTree-V_3a_279
ref	0	empty_tree	#coq-SearchTree-empty_tree
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	empty	#coq-Maps-empty
"#

/-- Links of the Coq block `(links := 65)`. -/
def b65 : String := r#"
def	0	bound_relate	coq-SearchTree-bound_relate
def	0	V	coq-SearchTree-V_3a_280
def	0	t	coq-SearchTree-t_3a_281
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_280
def	0	k	coq-SearchTree-k_3a_282
ref	0	key	#coq-SearchTree-key
ref	0	BST	#coq-SearchTree-BST
ref	0	t	#coq-SearchTree-t_3a_281
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	map_bound	#coq-SearchTree-map_bound
ref	0	k	#coq-SearchTree-k_3a_282
ref	0	Abs	#coq-SearchTree-Abs
ref	0	t	#coq-SearchTree-t_3a_281
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	bound	#coq-SearchTree-bound
ref	0	k	#coq-SearchTree-k_3a_282
ref	0	t	#coq-SearchTree-t_3a_281
"#

/-- Links of the Coq block `(links := 66)`. -/
def b66 : String := r#"
def	0	lookup_relate	coq-SearchTree-lookup_relate
def	0	V	coq-SearchTree-V_3a_283
def	0	t	coq-SearchTree-t_3a_284
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_283
def	0	d	coq-SearchTree-d_3a_285
ref	0	V	#coq-SearchTree-V_3a_283
def	0	k	coq-SearchTree-k_3a_286
ref	0	key	#coq-SearchTree-key
ref	0	BST	#coq-SearchTree-BST
ref	0	t	#coq-SearchTree-t_3a_284
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	find	#coq-SearchTree-find
ref	0	d	#coq-SearchTree-d_3a_285
ref	0	k	#coq-SearchTree-k_3a_286
ref	0	Abs	#coq-SearchTree-Abs
ref	0	t	#coq-SearchTree-t_3a_284
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	lookup	#coq-SearchTree-lookup
ref	0	d	#coq-SearchTree-d_3a_285
ref	0	k	#coq-SearchTree-k_3a_286
ref	0	t	#coq-SearchTree-t_3a_284
"#

/-- Links of the Coq block `(links := 67)`. -/
def b67 : String := r#"
def	0	insert_relate	coq-SearchTree-insert_relate
def	0	V	coq-SearchTree-V_3a_287
def	0	t	coq-SearchTree-t_3a_288
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_287
def	0	k	coq-SearchTree-k_3a_289
ref	0	key	#coq-SearchTree-key
def	0	v	coq-SearchTree-v_3a_290
ref	0	V	#coq-SearchTree-V_3a_287
ref	0	BST	#coq-SearchTree-BST
ref	0	t	#coq-SearchTree-t_3a_288
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Abs	#coq-SearchTree-Abs
ref	0	insert	#coq-SearchTree-insert
ref	0	k	#coq-SearchTree-k_3a_289
ref	0	v	#coq-SearchTree-v_3a_290
ref	0	t	#coq-SearchTree-t_3a_288
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	update	#coq-Maps-update
ref	0	Abs	#coq-SearchTree-Abs
ref	0	t	#coq-SearchTree-t_3a_288
ref	0	k	#coq-SearchTree-k_3a_289
ref	0	v	#coq-SearchTree-v_3a_290
ref	0	Abs	#coq-SearchTree-Abs
ref	0	kvs_insert_elements	#coq-SearchTree-kvs_insert_elements
ref	0	elements	#coq-SearchTree-elements
"#

/-- Links of the Coq block `(links := 68)`. -/
def b68 : String := r#"
def	0	elements_relate	coq-SearchTree-elements_relate
def	0	V	coq-SearchTree-V_3a_291
def	0	t	coq-SearchTree-t_3a_292
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_291
ref	0	BST	#coq-SearchTree-BST
ref	0	t	#coq-SearchTree-t_3a_292
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	map_of_list	#coq-SearchTree-map_of_list
ref	0	elements	#coq-SearchTree-elements
ref	0	t	#coq-SearchTree-t_3a_292
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Abs	#coq-SearchTree-Abs
ref	0	t	#coq-SearchTree-t_3a_292
ref	0	Abs	#coq-SearchTree-Abs
"#

/-- Links of the Coq block `(links := 69)`. -/
def b69 : String := r#"
def	0	union	coq-SearchTree-union
def	0	X	coq-SearchTree-X_3a_293
def	0	m₁	coq-SearchTree-m1_3a_294
def	0	m₂	coq-SearchTree-m2_3a_295
ref	0	partial_map	#coq-Maps-partial_map
ref	0	X	#coq-SearchTree-X_3a_293
ref	0	partial_map	#coq-Maps-partial_map
ref	0	X	#coq-SearchTree-X_3a_293
def	0	k	coq-SearchTree-k_3a_296
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	m₁	#coq-SearchTree-m1_3a_294
ref	0	k	#coq-SearchTree-k_3a_296
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	m₂	#coq-SearchTree-m2_3a_295
ref	0	k	#coq-SearchTree-k_3a_296
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 70)`. -/
def b70 : String := r#"
def	0	union_left	coq-SearchTree-union_left
def	0	X	coq-SearchTree-X_3a_297
def	0	m₁	coq-SearchTree-m1_3a_298
def	0	m₂	coq-SearchTree-m2_3a_299
ref	0	partial_map	#coq-Maps-partial_map
ref	0	X	#coq-SearchTree-X_3a_297
def	0	k	coq-SearchTree-k_3a_300
ref	0	m₂	#coq-SearchTree-m2_3a_299
ref	0	k	#coq-SearchTree-k_3a_300
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	union	#coq-SearchTree-union
ref	0	m₁	#coq-SearchTree-m1_3a_298
ref	0	m₂	#coq-SearchTree-m2_3a_299
ref	0	k	#coq-SearchTree-k_3a_300
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m₁	#coq-SearchTree-m1_3a_298
ref	0	k	#coq-SearchTree-k_3a_300
def	0	union_right	coq-SearchTree-union_right
def	0	X	coq-SearchTree-X_3a_301
def	0	m₁	coq-SearchTree-m1_3a_302
def	0	m₂	coq-SearchTree-m2_3a_303
ref	0	partial_map	#coq-Maps-partial_map
ref	0	X	#coq-SearchTree-X_3a_301
def	0	k	coq-SearchTree-k_3a_304
ref	0	m₁	#coq-SearchTree-m1_3a_302
ref	0	k	#coq-SearchTree-k_3a_304
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	union	#coq-SearchTree-union
ref	0	m₁	#coq-SearchTree-m1_3a_302
ref	0	m₂	#coq-SearchTree-m2_3a_303
ref	0	k	#coq-SearchTree-k_3a_304
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m₂	#coq-SearchTree-m2_3a_303
ref	0	k	#coq-SearchTree-k_3a_304
def	0	union_both	coq-SearchTree-union_both
def	0	X	coq-SearchTree-X_3a_305
def	0	m₁	coq-SearchTree-m1_3a_306
def	0	m₂	coq-SearchTree-m2_3a_307
ref	0	partial_map	#coq-Maps-partial_map
ref	0	X	#coq-SearchTree-X_3a_305
def	0	k	coq-SearchTree-k_3a_308
def	0	v₁	coq-SearchTree-v1_3a_309
def	0	v₂	coq-SearchTree-v2_3a_310
ref	0	m₁	#coq-SearchTree-m1_3a_306
ref	0	k	#coq-SearchTree-k_3a_308
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	v₁	#coq-SearchTree-v1_3a_309
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	m₂	#coq-SearchTree-m2_3a_307
ref	0	k	#coq-SearchTree-k_3a_308
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	v₂	#coq-SearchTree-v2_3a_310
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	union	#coq-SearchTree-union
ref	0	m₁	#coq-SearchTree-m1_3a_306
ref	0	m₂	#coq-SearchTree-m2_3a_307
ref	0	k	#coq-SearchTree-k_3a_308
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 71)`. -/
def b71 : String := r#"
def	0	union_update_right	coq-SearchTree-union_update_right
def	0	X	coq-SearchTree-X_3a_311
def	0	m₁	coq-SearchTree-m1_3a_312
def	0	m₂	coq-SearchTree-m2_3a_313
ref	0	partial_map	#coq-Maps-partial_map
ref	0	X	#coq-SearchTree-X_3a_311
def	0	k	coq-SearchTree-k_3a_314
def	0	v	coq-SearchTree-v_3a_315
ref	0	m₁	#coq-SearchTree-m1_3a_312
ref	0	k	#coq-SearchTree-k_3a_314
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	update	#coq-Maps-update
ref	0	union	#coq-SearchTree-union
ref	0	m₁	#coq-SearchTree-m1_3a_312
ref	0	m₂	#coq-SearchTree-m2_3a_313
ref	0	k	#coq-SearchTree-k_3a_314
ref	0	v	#coq-SearchTree-v_3a_315
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	union	#coq-SearchTree-union
ref	0	m₁	#coq-SearchTree-m1_3a_312
ref	0	update	#coq-Maps-update
ref	0	m₂	#coq-SearchTree-m2_3a_313
ref	0	k	#coq-SearchTree-k_3a_314
ref	0	v	#coq-SearchTree-v_3a_315
def	0	union_update_left	coq-SearchTree-union_update_left
def	0	X	coq-SearchTree-X_3a_316
def	0	m₁	coq-SearchTree-m1_3a_317
def	0	m₂	coq-SearchTree-m2_3a_318
ref	0	partial_map	#coq-Maps-partial_map
ref	0	X	#coq-SearchTree-X_3a_316
def	0	k	coq-SearchTree-k_3a_319
def	0	v	coq-SearchTree-v_3a_320
ref	0	m₂	#coq-SearchTree-m2_3a_318
ref	0	k	#coq-SearchTree-k_3a_319
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	update	#coq-Maps-update
ref	0	union	#coq-SearchTree-union
ref	0	m₁	#coq-SearchTree-m1_3a_317
ref	0	m₂	#coq-SearchTree-m2_3a_318
ref	0	k	#coq-SearchTree-k_3a_319
ref	0	v	#coq-SearchTree-v_3a_320
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	union	#coq-SearchTree-union
ref	0	update	#coq-Maps-update
ref	0	m₁	#coq-SearchTree-m1_3a_317
ref	0	k	#coq-SearchTree-k_3a_319
ref	0	v	#coq-SearchTree-v_3a_320
ref	0	m₂	#coq-SearchTree-m2_3a_318
"#

/-- Links of the Coq block `(links := 72)`. -/
def b72 : String := r#"
def	0	map_of_tree	coq-SearchTree-map_of_tree
def	0	V	coq-SearchTree-V_3a_321
def	0	t	coq-SearchTree-t_3a_322
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_321
ref	0	partial_map	#coq-Maps-partial_map
ref	0	V	#coq-SearchTree-V_3a_321
ref	0	t	#coq-SearchTree-t_3a_322
ref	0	E	#coq-SearchTree-E
ref	0	empty	#coq-Maps-empty
ref	0	T	#coq-SearchTree-T
ref	0	update	#coq-Maps-update
ref	0	union	#coq-SearchTree-union
ref	0	map_of_tree	@SearchTree
ref	0	map_of_tree	@SearchTree
"#

/-- Links of the Coq block `(links := 73)`. -/
def b73 : String := r#"
def	0	map_of_tree_prop	coq-SearchTree-map_of_tree_prop
def	0	V	coq-SearchTree-V_3a_325
def	0	P	coq-SearchTree-P_3a_326
ref	0	key	#coq-SearchTree-key
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	V	#coq-SearchTree-V_3a_325
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	t	coq-SearchTree-t_3a_327
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_325
ref	0	ForallT	#coq-SearchTree-ForallT
ref	0	P	#coq-SearchTree-P_3a_326
ref	0	t	#coq-SearchTree-t_3a_327
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	k	coq-SearchTree-k_3a_328
def	0	v	coq-SearchTree-v_3a_329
ref	0	map_of_tree	#coq-SearchTree-map_of_tree
ref	0	t	#coq-SearchTree-t_3a_327
ref	0	k	#coq-SearchTree-k_3a_328
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	v	#coq-SearchTree-v_3a_329
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-SearchTree-P_3a_326
ref	0	k	#coq-SearchTree-k_3a_328
ref	0	v	#coq-SearchTree-v_3a_329
"#

/-- Links of the Coq block `(links := 74)`. -/
def b74 : String := r#"
def	0	Abs'	coq-SearchTree-Abs_27_
def	0	V	coq-SearchTree-V_3a_330
def	0	t	coq-SearchTree-t_3a_331
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_330
ref	0	partial_map	#coq-Maps-partial_map
ref	0	V	#coq-SearchTree-V_3a_330
ref	0	map_of_tree	#coq-SearchTree-map_of_tree
ref	0	t	#coq-SearchTree-t_3a_331
def	0	empty_relate'	coq-SearchTree-empty_relate_27_
def	0	V	coq-SearchTree-V_3a_332
ref	0	Abs'	#coq-SearchTree-Abs_27_
ref	0	V	#coq-SearchTree-V_3a_332
ref	0	empty_tree	#coq-SearchTree-empty_tree
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	empty	#coq-Maps-empty
"#

/-- Links of the Coq block `(links := 75)`. -/
def b75 : String := r#"
def	0	bound_relate'	coq-SearchTree-bound_relate_27_
def	0	V	coq-SearchTree-V_3a_333
def	0	t	coq-SearchTree-t_3a_334
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_333
def	0	k	coq-SearchTree-k_3a_335
ref	0	key	#coq-SearchTree-key
ref	0	BST	#coq-SearchTree-BST
ref	0	t	#coq-SearchTree-t_3a_334
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	map_bound	#coq-SearchTree-map_bound
ref	0	k	#coq-SearchTree-k_3a_335
ref	0	Abs'	#coq-SearchTree-Abs_27_
ref	0	t	#coq-SearchTree-t_3a_334
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	bound	#coq-SearchTree-bound
ref	0	k	#coq-SearchTree-k_3a_335
ref	0	t	#coq-SearchTree-t_3a_334
"#

/-- Links of the Coq block `(links := 76)`. -/
def b76 : String := r#"
def	0	lookup_relate'	coq-SearchTree-lookup_relate_27_
def	0	V	coq-SearchTree-V_3a_336
def	0	d	coq-SearchTree-d_3a_337
ref	0	V	#coq-SearchTree-V_3a_336
def	0	t	coq-SearchTree-t_3a_338
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_336
def	0	k	coq-SearchTree-k_3a_339
ref	0	key	#coq-SearchTree-key
ref	0	BST	#coq-SearchTree-BST
ref	0	t	#coq-SearchTree-t_3a_338
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	find	#coq-SearchTree-find
ref	0	d	#coq-SearchTree-d_3a_337
ref	0	k	#coq-SearchTree-k_3a_339
ref	0	Abs'	#coq-SearchTree-Abs_27_
ref	0	t	#coq-SearchTree-t_3a_338
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	lookup	#coq-SearchTree-lookup
ref	0	d	#coq-SearchTree-d_3a_337
ref	0	k	#coq-SearchTree-k_3a_339
ref	0	t	#coq-SearchTree-t_3a_338
"#

/-- Links of the Coq block `(links := 77)`. -/
def b77 : String := r#"
def	0	insert_relate'	coq-SearchTree-insert_relate_27_
def	0	V	coq-SearchTree-V_3a_340
def	0	k	coq-SearchTree-k_3a_341
ref	0	key	#coq-SearchTree-key
def	0	v	coq-SearchTree-v_3a_342
ref	0	V	#coq-SearchTree-V_3a_340
def	0	t	coq-SearchTree-t_3a_343
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_340
ref	0	BST	#coq-SearchTree-BST
ref	0	t	#coq-SearchTree-t_3a_343
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Abs'	#coq-SearchTree-Abs_27_
ref	0	insert	#coq-SearchTree-insert
ref	0	k	#coq-SearchTree-k_3a_341
ref	0	v	#coq-SearchTree-v_3a_342
ref	0	t	#coq-SearchTree-t_3a_343
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	update	#coq-Maps-update
ref	0	Abs'	#coq-SearchTree-Abs_27_
ref	0	t	#coq-SearchTree-t_3a_343
ref	0	k	#coq-SearchTree-k_3a_341
ref	0	v	#coq-SearchTree-v_3a_342
"#

/-- Links of the Coq block `(links := 78)`. -/
def b78 : String := r#"
def	0	map_of_list_app	coq-SearchTree-map_of_list_app
def	0	V	coq-SearchTree-V_3a_344
def	0	el₁	coq-SearchTree-el1_3a_345
def	0	el₂	coq-SearchTree-el2_3a_346
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	key	#coq-SearchTree-key
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	V	#coq-SearchTree-V_3a_344
ref	0	disjoint	#coq-SearchTree-disjoint
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
ref	0	fst	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#fst
ref	0	el₁	#coq-SearchTree-el1_3a_345
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
ref	0	fst	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#fst
ref	0	el₂	#coq-SearchTree-el2_3a_346
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	map_of_list	#coq-SearchTree-map_of_list
ref	0	el₁	#coq-SearchTree-el1_3a_345
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	el₂	#coq-SearchTree-el2_3a_346
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	union	#coq-SearchTree-union
ref	0	map_of_list	#coq-SearchTree-map_of_list
ref	0	el₁	#coq-SearchTree-el1_3a_345
ref	0	map_of_list	#coq-SearchTree-map_of_list
ref	0	el₂	#coq-SearchTree-el2_3a_346
"#

/-- Links of the Coq block `(links := 79)`. -/
def b79 : String := r#"
def	0	elements_relate'	coq-SearchTree-elements_relate_27_
def	0	V	coq-SearchTree-V_3a_347
def	0	t	coq-SearchTree-t_3a_348
ref	0	tree	#coq-SearchTree-tree
ref	0	V	#coq-SearchTree-V_3a_347
ref	0	BST	#coq-SearchTree-BST
ref	0	t	#coq-SearchTree-t_3a_348
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	map_of_list	#coq-SearchTree-map_of_list
ref	0	elements	#coq-SearchTree-elements
ref	0	t	#coq-SearchTree-t_3a_348
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Abs'	#coq-SearchTree-Abs_27_
ref	0	t	#coq-SearchTree-t_3a_348
"#

end VFA.SearchTree.CoqLinks

/-!
The identifier links of the Coq blocks of `LF.IndProp`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace LF.IndProp.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	Logic	@Logic
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	div2	coq-IndProp-div2
def	0	n	coq-IndProp-n_3a_1
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-IndProp-n_3a_1
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	div2	@IndProp
ref	0	n	#coq-IndProp-n_3a_1
def	0	csf	coq-IndProp-csf
def	0	n	coq-IndProp-n_3a_4
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	even	#coq-Basics-even
ref	0	n	#coq-IndProp-n_3a_4
ref	0	div2	#coq-IndProp-div2
ref	0	n	#coq-IndProp-n_3a_4
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	n	#coq-IndProp-n_3a_4
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	reaches1_in	coq-IndProp-reaches1_in
def	0	n	coq-IndProp-n_3a_5
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-IndProp-n_3a_5
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	reaches1_in	@IndProp
ref	0	csf	#coq-IndProp-csf
ref	0	n	#coq-IndProp-n_3a_5
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	Collatz_holds_for	coq-IndProp-Collatz_holds_for
def	0	n	coq-IndProp-n_3a_7
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-IndProp-n_3a_7
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	even	#coq-Basics-even
ref	0	n	#coq-IndProp-n_3a_7
ref	0	Collatz_holds_for	@IndProp
ref	0	div2	#coq-IndProp-div2
ref	0	n	#coq-IndProp-n_3a_7
ref	0	Collatz_holds_for	@IndProp
ref	1	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	n	#coq-IndProp-n_3a_7
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	Chf_one	coq-IndProp-Chf_one
ref	0	Collatz_holds_for	@IndProp
def	0	Chf_even	coq-IndProp-Chf_even
def	0	n	coq-IndProp-n_3a_12
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	even	#coq-Basics-even
ref	0	n	#coq-IndProp-n_3a_12
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Collatz_holds_for	@IndProp
ref	0	div2	#coq-IndProp-div2
ref	0	n	#coq-IndProp-n_3a_12
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Collatz_holds_for	@IndProp
ref	0	n	#coq-IndProp-n_3a_12
def	0	Chf_odd	coq-IndProp-Chf_odd
def	0	n	coq-IndProp-n_3a_13
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	even	#coq-Basics-even
ref	0	n	#coq-IndProp-n_3a_13
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Collatz_holds_for	@IndProp
ref	1	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	n	#coq-IndProp-n_3a_13
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Collatz_holds_for	@IndProp
ref	0	n	#coq-IndProp-n_3a_13
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	Collatz_holds_for_12	coq-IndProp-Collatz_holds_for_12
ref	0	Collatz_holds_for	#coq-IndProp-Collatz_holds_for
ref	0	Chf_even	#coq-IndProp-Chf_even
ref	0	Chf_even	#coq-IndProp-Chf_even
ref	0	Chf_odd	#coq-IndProp-Chf_odd
ref	0	Chf_even	#coq-IndProp-Chf_even
ref	0	Chf_odd	#coq-IndProp-Chf_odd
ref	0	Chf_even	#coq-IndProp-Chf_even
ref	0	Chf_even	#coq-IndProp-Chf_even
ref	0	Chf_even	#coq-IndProp-Chf_even
ref	0	Chf_even	#coq-IndProp-Chf_even
ref	0	Chf_one	#coq-IndProp-Chf_one
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	collatz	coq-IndProp-collatz
def	0	n	coq-IndProp-n_3a_14
ref	0	n	#coq-IndProp-n_3a_14
ref	0	≠	#coq-Logic-_3a__3a_type_scope_3a_x__27__3c__3e__27__x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Collatz_holds_for	#coq-IndProp-Collatz_holds_for
ref	0	n	#coq-IndProp-n_3a_14
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	le	coq-IndProp-LePlayground_2e_le
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	le_n	coq-IndProp-LePlayground_2e_le_n
def	0	n	coq-IndProp-n_3a_19
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	le	@IndProp
ref	0	n	#coq-IndProp-n_3a_19
ref	0	n	#coq-IndProp-n_3a_19
def	0	le_S	coq-IndProp-LePlayground_2e_le_S
def	0	n	coq-IndProp-n_3a_20
def	0	m	coq-IndProp-m_3a_21
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	le	@IndProp
ref	0	n	#coq-IndProp-n_3a_20
ref	0	m	#coq-IndProp-m_3a_21
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	le	@IndProp
ref	0	n	#coq-IndProp-n_3a_20
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	m	#coq-IndProp-m_3a_21
def	0	"	coq-IndProp-cb64d0a831d53b1988bc970d96f89db0
ref	0	le	#coq-IndProp-LePlayground_2e_le
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	le_3_5	coq-IndProp-LePlayground_2e_le_3_5
ref	0	≤	#coq-IndProp-cb64d0a831d53b1988bc970d96f89db0
ref	0	le_S	#coq-IndProp-LePlayground_2e_le_S
ref	0	le_S	#coq-IndProp-LePlayground_2e_le_S
ref	0	le_n	#coq-IndProp-LePlayground_2e_le_n
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	clos_trans	coq-IndProp-clos_trans
def	0	X	coq-IndProp-X_3a_22
def	0	R	coq-IndProp-R_3a_23
ref	0	X	#coq-IndProp-X_3a_22
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	X	#coq-IndProp-X_3a_22
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	t_step	coq-IndProp-t_step
def	0	x	coq-IndProp-x_3a_26
def	0	y	coq-IndProp-y_3a_27
ref	0	X	#coq-IndProp-X_3a_22
ref	0	R	#coq-IndProp-R_3a_23
ref	0	x	#coq-IndProp-x_3a_26
ref	0	y	#coq-IndProp-y_3a_27
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	clos_trans	@IndProp
ref	0	R	#coq-IndProp-R_3a_23
ref	0	x	#coq-IndProp-x_3a_26
ref	0	y	#coq-IndProp-y_3a_27
def	0	t_trans	coq-IndProp-t_trans
def	0	x	coq-IndProp-x_3a_28
def	0	y	coq-IndProp-y_3a_29
def	0	z	coq-IndProp-z_3a_30
ref	0	X	#coq-IndProp-X_3a_22
ref	0	clos_trans	@IndProp
ref	0	R	#coq-IndProp-R_3a_23
ref	0	x	#coq-IndProp-x_3a_28
ref	0	y	#coq-IndProp-y_3a_29
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	clos_trans	@IndProp
ref	0	R	#coq-IndProp-R_3a_23
ref	0	y	#coq-IndProp-y_3a_29
ref	0	z	#coq-IndProp-z_3a_30
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	clos_trans	@IndProp
ref	0	R	#coq-IndProp-R_3a_23
ref	0	x	#coq-IndProp-x_3a_28
ref	0	z	#coq-IndProp-z_3a_30
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	Person	coq-IndProp-Person
def	0	Sage	coq-IndProp-Sage
def	0	Cleo	coq-IndProp-Cleo
def	0	Ridley	coq-IndProp-Ridley
def	0	Moss	coq-IndProp-Moss
def	0	parent_of	coq-IndProp-parent_of
ref	0	Person	#coq-IndProp-Person
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Person	#coq-IndProp-Person
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	po_SC	coq-IndProp-po_SC
ref	0	parent_of	@IndProp
ref	0	Sage	#coq-IndProp-Sage
ref	0	Cleo	#coq-IndProp-Cleo
def	0	po_SR	coq-IndProp-po_SR
ref	0	parent_of	@IndProp
ref	0	Sage	#coq-IndProp-Sage
ref	0	Ridley	#coq-IndProp-Ridley
def	0	po_CM	coq-IndProp-po_CM
ref	0	parent_of	@IndProp
ref	0	Cleo	#coq-IndProp-Cleo
ref	0	Moss	#coq-IndProp-Moss
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	ancestor_of	coq-IndProp-ancestor_of
ref	0	Person	#coq-IndProp-Person
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Person	#coq-IndProp-Person
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	clos_trans	#coq-IndProp-clos_trans
ref	0	parent_of	#coq-IndProp-parent_of
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	ancestor_of_ex	coq-IndProp-ancestor_of_ex
ref	0	ancestor_of	#coq-IndProp-ancestor_of
ref	0	Sage	#coq-IndProp-Sage
ref	0	Moss	#coq-IndProp-Moss
ref	0	ancestor_of	#coq-IndProp-ancestor_of
ref	0	t_trans	#coq-IndProp-t_trans
ref	0	Cleo	#coq-IndProp-Cleo
ref	0	t_step	#coq-IndProp-t_step
ref	0	po_SC	#coq-IndProp-po_SC
ref	0	t_step	#coq-IndProp-t_step
ref	0	po_CM	#coq-IndProp-po_CM
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	clos_refl_trans	coq-IndProp-clos_refl_trans
def	0	X	coq-IndProp-X_3a_35
def	0	R	coq-IndProp-R_3a_36
ref	0	X	#coq-IndProp-X_3a_35
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	X	#coq-IndProp-X_3a_35
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	rt_step	coq-IndProp-rt_step
def	0	x	coq-IndProp-x_3a_39
def	0	y	coq-IndProp-y_3a_40
ref	0	X	#coq-IndProp-X_3a_35
ref	0	R	#coq-IndProp-R_3a_36
ref	0	x	#coq-IndProp-x_3a_39
ref	0	y	#coq-IndProp-y_3a_40
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	clos_refl_trans	@IndProp
ref	0	R	#coq-IndProp-R_3a_36
ref	0	x	#coq-IndProp-x_3a_39
ref	0	y	#coq-IndProp-y_3a_40
def	0	rt_refl	coq-IndProp-rt_refl
def	0	x	coq-IndProp-x_3a_41
ref	0	X	#coq-IndProp-X_3a_35
ref	0	clos_refl_trans	@IndProp
ref	0	R	#coq-IndProp-R_3a_36
ref	0	x	#coq-IndProp-x_3a_41
ref	0	x	#coq-IndProp-x_3a_41
def	0	rt_trans	coq-IndProp-rt_trans
def	0	x	coq-IndProp-x_3a_42
def	0	y	coq-IndProp-y_3a_43
def	0	z	coq-IndProp-z_3a_44
ref	0	X	#coq-IndProp-X_3a_35
ref	0	clos_refl_trans	@IndProp
ref	0	R	#coq-IndProp-R_3a_36
ref	0	x	#coq-IndProp-x_3a_42
ref	0	y	#coq-IndProp-y_3a_43
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	clos_refl_trans	@IndProp
ref	0	R	#coq-IndProp-R_3a_36
ref	0	y	#coq-IndProp-y_3a_43
ref	0	z	#coq-IndProp-z_3a_44
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	clos_refl_trans	@IndProp
ref	0	R	#coq-IndProp-R_3a_36
ref	0	x	#coq-IndProp-x_3a_42
ref	0	z	#coq-IndProp-z_3a_44
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	cs	coq-IndProp-cs
def	0	n	coq-IndProp-n_3a_45
def	0	m	coq-IndProp-m_3a_46
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	csf	#coq-IndProp-csf
ref	0	n	#coq-IndProp-n_3a_45
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-IndProp-m_3a_46
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	cms	coq-IndProp-cms
def	0	n	coq-IndProp-n_3a_47
def	0	m	coq-IndProp-m_3a_48
ref	0	clos_refl_trans	#coq-IndProp-clos_refl_trans
ref	0	cs	#coq-IndProp-cs
ref	0	n	#coq-IndProp-n_3a_47
ref	0	m	#coq-IndProp-m_3a_48
def	0	collatz'	coq-IndProp-collatz_27_
def	0	n	coq-IndProp-n_3a_49
ref	0	n	#coq-IndProp-n_3a_49
ref	0	≠	#coq-Logic-_3a__3a_type_scope_3a_x__27__3c__3e__27__x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	cms	#coq-IndProp-cms
ref	0	n	#coq-IndProp-n_3a_49
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	Perm3	coq-IndProp-Perm3
def	0	X	coq-IndProp-X_3a_52
ref	0	list	#coq-Poly-list
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	list	#coq-Poly-list
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	perm3_swap12	coq-IndProp-perm3_swap12
def	0	a	coq-IndProp-a_3a_55
def	0	b	coq-IndProp-b_3a_56
def	0	c	coq-IndProp-c_3a_57
ref	0	X	#coq-IndProp-X_3a_52
ref	0	Perm3	@IndProp
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	a	#coq-IndProp-a_3a_55
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	b	#coq-IndProp-b_3a_56
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	c	#coq-IndProp-c_3a_57
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	b	#coq-IndProp-b_3a_56
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	a	#coq-IndProp-a_3a_55
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	c	#coq-IndProp-c_3a_57
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
def	0	perm3_swap23	coq-IndProp-perm3_swap23
def	0	a	coq-IndProp-a_3a_58
def	0	b	coq-IndProp-b_3a_59
def	0	c	coq-IndProp-c_3a_60
ref	0	X	#coq-IndProp-X_3a_52
ref	0	Perm3	@IndProp
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	a	#coq-IndProp-a_3a_58
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	b	#coq-IndProp-b_3a_59
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	c	#coq-IndProp-c_3a_60
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	a	#coq-IndProp-a_3a_58
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	c	#coq-IndProp-c_3a_60
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	b	#coq-IndProp-b_3a_59
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
def	0	perm3_trans	coq-IndProp-perm3_trans
def	0	l₁	coq-IndProp-l1_3a_61
def	0	l₂	coq-IndProp-l2_3a_62
def	0	l₃	coq-IndProp-l3_3a_63
ref	0	list	#coq-Poly-list
ref	0	X	#coq-IndProp-X_3a_52
ref	0	Perm3	@IndProp
ref	0	l₁	#coq-IndProp-l1_3a_61
ref	0	l₂	#coq-IndProp-l2_3a_62
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Perm3	@IndProp
ref	0	l₂	#coq-IndProp-l2_3a_62
ref	0	l₃	#coq-IndProp-l3_3a_63
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Perm3	@IndProp
ref	0	l₁	#coq-IndProp-l1_3a_61
ref	0	l₃	#coq-IndProp-l3_3a_63
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	ev	coq-IndProp-ev
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	ev_0	coq-IndProp-ev_0
ref	0	ev	@IndProp
def	0	ev_SS	coq-IndProp-ev_SS
def	0	n	coq-IndProp-n_3a_66
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	H	coq-IndProp-H_3a_67
ref	0	ev	@IndProp
ref	0	n	#coq-IndProp-n_3a_66
ref	0	ev	@IndProp
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-IndProp-n_3a_66
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	wrong_ev	coq-IndProp-wrong_ev
def	0	n	coq-IndProp-n_3a_68
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	wrong_ev_0	coq-IndProp-wrong_ev_0
ref	0	wrong_ev	@IndProp
def	0	wrong_ev_SS	coq-IndProp-wrong_ev_SS
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
ref	0	ev_0	#coq-IndProp-ev_0
ref	0	ev	#coq-IndProp-ev
ref	0	ev_SS	#coq-IndProp-ev_SS
def	0	n	coq-IndProp-n_3a_71
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	ev	#coq-IndProp-ev
ref	0	n	#coq-IndProp-n_3a_71
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ev	#coq-IndProp-ev
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-IndProp-n_3a_71
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	EvPlayground	coq-IndProp-EvPlayground
def	0	ev	coq-IndProp-EvPlayground_2e_ev
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	ev_0	coq-IndProp-EvPlayground_2e_ev_0
ref	0	ev	@IndProp
def	0	ev_SS	coq-IndProp-EvPlayground_2e_ev_SS
def	0	n	coq-IndProp-n_3a_74
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	ev	@IndProp
ref	0	n	#coq-IndProp-n_3a_74
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ev	@IndProp
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-IndProp-n_3a_74
ref	0	EvPlayground	#coq-IndProp-EvPlayground
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	ev_4	coq-IndProp-ev_4
ref	0	ev	#coq-IndProp-ev
ref	0	ev_SS	#coq-IndProp-ev_SS
ref	0	ev_SS	#coq-IndProp-ev_SS
ref	0	ev_0	#coq-IndProp-ev_0
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	ev_4'	coq-IndProp-ev_4_27_
ref	0	ev	#coq-IndProp-ev
ref	0	ev_SS	#coq-IndProp-ev_SS
ref	0	ev_SS	#coq-IndProp-ev_SS
ref	0	ev_0	#coq-IndProp-ev_0
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	ev_plus4	coq-IndProp-ev_plus4
def	0	n	coq-IndProp-n_3a_75
ref	0	ev	#coq-IndProp-ev
ref	0	n	#coq-IndProp-n_3a_75
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ev	#coq-IndProp-ev
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-IndProp-n_3a_75
ref	0	ev_SS	#coq-IndProp-ev_SS
ref	0	ev_SS	#coq-IndProp-ev_SS
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	ev_double	coq-IndProp-ev_double
def	0	n	coq-IndProp-n_3a_76
ref	0	ev	#coq-IndProp-ev
ref	0	double	#coq-Induction-double
ref	0	n	#coq-IndProp-n_3a_76
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
def	0	Perm3_rev	coq-IndProp-Perm3_rev
ref	0	Perm3	#coq-IndProp-Perm3
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	perm3_trans	#coq-IndProp-perm3_trans
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	perm3_trans	#coq-IndProp-perm3_trans
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	perm3_swap12	#coq-IndProp-perm3_swap12
ref	0	perm3_swap23	#coq-IndProp-perm3_swap23
ref	0	perm3_swap12	#coq-IndProp-perm3_swap12
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	Perm3_rev'	coq-IndProp-Perm3_rev_27_
ref	0	Perm3	#coq-IndProp-Perm3
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	perm3_trans	#coq-IndProp-perm3_trans
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	perm3_trans	#coq-IndProp-perm3_trans
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	perm3_swap12	#coq-IndProp-perm3_swap12
ref	0	perm3_swap23	#coq-IndProp-perm3_swap23
ref	0	perm3_swap12	#coq-IndProp-perm3_swap12
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	Perm3_ex₁	coq-IndProp-Perm3_ex1
ref	0	Perm3	#coq-IndProp-Perm3
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
def	0	Perm3_refl	coq-IndProp-Perm3_refl
def	0	X	coq-IndProp-X_3a_77
def	0	a	coq-IndProp-a_3a_78
def	0	b	coq-IndProp-b_3a_79
def	0	c	coq-IndProp-c_3a_80
ref	0	X	#coq-IndProp-X_3a_77
ref	0	Perm3	#coq-IndProp-Perm3
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	a	#coq-IndProp-a_3a_78
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	b	#coq-IndProp-b_3a_79
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	c	#coq-IndProp-c_3a_80
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	a	#coq-IndProp-a_3a_78
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	b	#coq-IndProp-b_3a_79
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	c	#coq-IndProp-c_3a_80
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
def	0	ev_inversion	coq-IndProp-ev_inversion
def	0	n	coq-IndProp-n_3a_81
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	ev	#coq-IndProp-ev
ref	0	n	#coq-IndProp-n_3a_81
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	n	#coq-IndProp-n_3a_81
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	n'	coq-IndProp-n_27__3a_82
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	n	#coq-IndProp-n_3a_81
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n'	#coq-IndProp-n_27__3a_82
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	ev	#coq-IndProp-ev
ref	0	n'	#coq-IndProp-n_27__3a_82
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
def	0	le_inversion	coq-IndProp-le_inversion
def	0	n	coq-IndProp-n_3a_83
def	0	m	coq-IndProp-m_3a_84
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	le	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#le
ref	0	n	#coq-IndProp-n_3a_83
ref	0	m	#coq-IndProp-m_3a_84
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	n	#coq-IndProp-n_3a_83
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-IndProp-m_3a_84
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	m'	coq-IndProp-m_27__3a_85
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	m	#coq-IndProp-m_3a_84
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	m'	#coq-IndProp-m_27__3a_85
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	le	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#le
ref	0	n	#coq-IndProp-n_3a_83
ref	0	m'	#coq-IndProp-m_27__3a_85
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
def	0	evSS_ev	coq-IndProp-evSS_ev
def	0	n	coq-IndProp-n_3a_86
ref	0	ev	#coq-IndProp-ev
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-IndProp-n_3a_86
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ev	#coq-IndProp-ev
ref	0	n	#coq-IndProp-n_3a_86
ref	0	ev_inversion	#coq-IndProp-ev_inversion
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
def	0	evSS_ev'	coq-IndProp-evSS_ev_27_
def	0	n	coq-IndProp-n_3a_87
ref	0	ev	#coq-IndProp-ev
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-IndProp-n_3a_87
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ev	#coq-IndProp-ev
ref	0	n	#coq-IndProp-n_3a_87
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
def	0	one_not_even	coq-IndProp-one_not_even
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	ev	#coq-IndProp-ev
ref	0	ev_inversion	#coq-IndProp-ev_inversion
def	0	one_not_even'	coq-IndProp-one_not_even_27_
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	ev	#coq-IndProp-ev
"#

/-- Links of the Coq block `(links := 34)`. -/
def b34 : String := r#"
def	0	SSSSev__even	coq-IndProp-SSSSev__even
def	0	n	coq-IndProp-n_3a_88
ref	0	ev	#coq-IndProp-ev
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-IndProp-n_3a_88
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ev	#coq-IndProp-ev
ref	0	n	#coq-IndProp-n_3a_88
"#

/-- Links of the Coq block `(links := 35)`. -/
def b35 : String := r#"
def	0	ev5_nonsense	coq-IndProp-ev5_nonsense
ref	0	ev	#coq-IndProp-ev
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 36)`. -/
def b36 : String := r#"
def	0	inversion_ex₁	coq-IndProp-inversion_ex1
def	0	n	coq-IndProp-n_3a_89
def	0	m	coq-IndProp-m_3a_90
def	0	o	coq-IndProp-o_3a_91
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	n	#coq-IndProp-n_3a_89
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	m	#coq-IndProp-m_3a_90
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	o	#coq-IndProp-o_3a_91
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	o	#coq-IndProp-o_3a_91
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	n	#coq-IndProp-n_3a_89
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	m	#coq-IndProp-m_3a_90
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
def	0	inversion_ex₂	coq-IndProp-inversion_ex2
def	0	n	coq-IndProp-n_3a_92
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-IndProp-n_3a_92
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 37)`. -/
def b37 : String := r#"
def	0	ev_Even_firsttry	coq-IndProp-ev_Even_firsttry
def	0	n	coq-IndProp-n_3a_93
ref	0	ev	#coq-IndProp-ev
ref	0	n	#coq-IndProp-n_3a_93
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Even	#coq-Logic-Even
ref	0	n	#coq-IndProp-n_3a_93
ref	0	Even	#coq-Logic-Even
"#

/-- Links of the Coq block `(links := 38)`. -/
def b38 : String := r#"
ref	0	div2	#coq-IndProp-div2
"#

/-- Links of the Coq block `(links := 39)`. -/
def b39 : String := r#"
def	0	ev_Even	coq-IndProp-ev_Even
def	0	n	coq-IndProp-n_3a_94
ref	0	ev	#coq-IndProp-ev
ref	0	n	#coq-IndProp-n_3a_94
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Even	#coq-Logic-Even
ref	0	n	#coq-IndProp-n_3a_94
ref	0	Even	#coq-Logic-Even
ref	0	div2	#coq-IndProp-div2
"#

/-- Links of the Coq block `(links := 40)`. -/
def b40 : String := r#"
def	0	ev_Even_iff	coq-IndProp-ev_Even_iff
def	0	n	coq-IndProp-n_3a_95
ref	0	ev	#coq-IndProp-ev
ref	0	n	#coq-IndProp-n_3a_95
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	Even	#coq-Logic-Even
ref	0	n	#coq-IndProp-n_3a_95
ref	0	ev_Even	#coq-IndProp-ev_Even
ref	0	Even	#coq-Logic-Even
ref	0	ev_double	#coq-IndProp-ev_double
"#

/-- Links of the Coq block `(links := 41)`. -/
def b41 : String := r#"
def	0	ev_sum	coq-IndProp-ev_sum
def	0	n	coq-IndProp-n_3a_96
def	0	m	coq-IndProp-m_3a_97
ref	0	ev	#coq-IndProp-ev
ref	0	n	#coq-IndProp-n_3a_96
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ev	#coq-IndProp-ev
ref	0	m	#coq-IndProp-m_3a_97
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ev	#coq-IndProp-ev
ref	0	n	#coq-IndProp-n_3a_96
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-IndProp-m_3a_97
"#

/-- Links of the Coq block `(links := 42)`. -/
def b42 : String := r#"
def	0	ev_ev__ev	coq-IndProp-ev_ev__ev
def	0	n	coq-IndProp-n_3a_98
def	0	m	coq-IndProp-m_3a_99
ref	0	ev	#coq-IndProp-ev
ref	0	n	#coq-IndProp-n_3a_98
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-IndProp-m_3a_99
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ev	#coq-IndProp-ev
ref	0	n	#coq-IndProp-n_3a_98
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ev	#coq-IndProp-ev
ref	0	m	#coq-IndProp-m_3a_99
"#

/-- Links of the Coq block `(links := 43)`. -/
def b43 : String := r#"
def	0	ev_plus_plus	coq-IndProp-ev_plus_plus
def	0	n	coq-IndProp-n_3a_100
def	0	m	coq-IndProp-m_3a_101
def	0	p	coq-IndProp-p_3a_102
ref	0	ev	#coq-IndProp-ev
ref	0	n	#coq-IndProp-n_3a_100
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-IndProp-m_3a_101
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ev	#coq-IndProp-ev
ref	0	n	#coq-IndProp-n_3a_100
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	p	#coq-IndProp-p_3a_102
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ev	#coq-IndProp-ev
ref	0	m	#coq-IndProp-m_3a_101
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	p	#coq-IndProp-p_3a_102
"#

/-- Links of the Coq block `(links := 44)`. -/
def b44 : String := r#"
def	0	clos_refl_trans	coq-IndProp-clos_refl_trans_remainder_2e_clos_refl_trans
def	0	X	coq-IndProp-X_3a_103
def	0	R	coq-IndProp-R_3a_104
ref	0	X	#coq-IndProp-X_3a_103
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	X	#coq-IndProp-X_3a_103
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	rt_step	coq-IndProp-clos_refl_trans_remainder_2e_rt_step
def	0	x	coq-IndProp-x_3a_107
def	0	y	coq-IndProp-y_3a_108
ref	0	X	#coq-IndProp-X_3a_103
ref	0	R	#coq-IndProp-R_3a_104
ref	0	x	#coq-IndProp-x_3a_107
ref	0	y	#coq-IndProp-y_3a_108
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	clos_refl_trans	@IndProp
ref	0	R	#coq-IndProp-R_3a_104
ref	0	x	#coq-IndProp-x_3a_107
ref	0	y	#coq-IndProp-y_3a_108
def	0	rt_refl	coq-IndProp-clos_refl_trans_remainder_2e_rt_refl
def	0	x	coq-IndProp-x_3a_109
ref	0	X	#coq-IndProp-X_3a_103
ref	0	clos_refl_trans	@IndProp
ref	0	R	#coq-IndProp-R_3a_104
ref	0	x	#coq-IndProp-x_3a_109
ref	0	x	#coq-IndProp-x_3a_109
def	0	rt_trans	coq-IndProp-clos_refl_trans_remainder_2e_rt_trans
def	0	x	coq-IndProp-x_3a_110
def	0	y	coq-IndProp-y_3a_111
def	0	z	coq-IndProp-z_3a_112
ref	0	X	#coq-IndProp-X_3a_103
ref	0	clos_refl_trans	@IndProp
ref	0	R	#coq-IndProp-R_3a_104
ref	0	x	#coq-IndProp-x_3a_110
ref	0	y	#coq-IndProp-y_3a_111
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	clos_refl_trans	@IndProp
ref	0	R	#coq-IndProp-R_3a_104
ref	0	y	#coq-IndProp-y_3a_111
ref	0	z	#coq-IndProp-z_3a_112
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	clos_refl_trans	@IndProp
ref	0	R	#coq-IndProp-R_3a_104
ref	0	x	#coq-IndProp-x_3a_110
ref	0	z	#coq-IndProp-z_3a_112
"#

/-- Links of the Coq block `(links := 45)`. -/
def b45 : String := r#"
def	0	isDiagonal	coq-IndProp-isDiagonal
def	0	X	coq-IndProp-X_3a_113
def	0	R	coq-IndProp-R_3a_114
ref	0	X	#coq-IndProp-X_3a_113
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	X	#coq-IndProp-X_3a_113
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x	coq-IndProp-x_3a_115
def	0	y	coq-IndProp-y_3a_116
ref	0	R	#coq-IndProp-R_3a_114
ref	0	x	#coq-IndProp-x_3a_115
ref	0	y	#coq-IndProp-y_3a_116
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	x	#coq-IndProp-x_3a_115
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	y	#coq-IndProp-y_3a_116
"#

/-- Links of the Coq block `(links := 46)`. -/
def b46 : String := r#"
def	0	closure_of_diagonal_is_diagonal	coq-IndProp-closure_of_diagonal_is_diagonal
def	0	X	coq-IndProp-X_3a_117
def	0	R	coq-IndProp-R_3a_118
ref	0	X	#coq-IndProp-X_3a_117
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	X	#coq-IndProp-X_3a_117
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	isDiagonal	#coq-IndProp-isDiagonal
ref	0	R	#coq-IndProp-R_3a_118
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	isDiagonal	#coq-IndProp-isDiagonal
ref	0	clos_refl_trans	#coq-IndProp-clos_refl_trans
ref	0	R	#coq-IndProp-R_3a_118
"#

/-- Links of the Coq block `(links := 47)`. -/
def b47 : String := r#"
def	0	ev'	coq-IndProp-ev_27_
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	ev'_0	coq-IndProp-ev_27__0
ref	0	ev'	@IndProp
def	0	ev'_2	coq-IndProp-ev_27__2
ref	0	ev'	@IndProp
def	0	ev'_sum	coq-IndProp-ev_27__sum
def	0	n	coq-IndProp-n_3a_121
def	0	m	coq-IndProp-m_3a_122
def	0	Hn	coq-IndProp-Hn_3a_123
ref	0	ev'	@IndProp
ref	0	n	#coq-IndProp-n_3a_121
def	0	Hm	coq-IndProp-Hm_3a_124
ref	0	ev'	@IndProp
ref	0	m	#coq-IndProp-m_3a_122
ref	0	ev'	@IndProp
ref	0	n	#coq-IndProp-n_3a_121
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-IndProp-m_3a_122
"#

/-- Links of the Coq block `(links := 48)`. -/
def b48 : String := r#"
def	0	ev'_ev	coq-IndProp-ev_27__ev
def	0	n	coq-IndProp-n_3a_125
ref	0	ev'	#coq-IndProp-ev_27_
ref	0	n	#coq-IndProp-n_3a_125
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	ev	#coq-IndProp-ev
ref	0	n	#coq-IndProp-n_3a_125
"#

/-- Links of the Coq block `(links := 49)`. -/
def b49 : String := r#"
def	0	Perm3Reminder	coq-IndProp-Perm3Reminder
def	0	Perm3	coq-IndProp-Perm3Reminder_2e_Perm3
def	0	X	coq-IndProp-X_3a_126
ref	0	list	#coq-Poly-list
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	list	#coq-Poly-list
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	perm3_swap12	coq-IndProp-Perm3Reminder_2e_perm3_swap12
def	0	a	coq-IndProp-a_3a_129
def	0	b	coq-IndProp-b_3a_130
def	0	c	coq-IndProp-c_3a_131
ref	0	X	#coq-IndProp-X_3a_126
ref	0	Perm3	@IndProp
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	a	#coq-IndProp-a_3a_129
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	b	#coq-IndProp-b_3a_130
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	c	#coq-IndProp-c_3a_131
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	b	#coq-IndProp-b_3a_130
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	a	#coq-IndProp-a_3a_129
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	c	#coq-IndProp-c_3a_131
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
def	0	perm3_swap23	coq-IndProp-Perm3Reminder_2e_perm3_swap23
def	0	a	coq-IndProp-a_3a_132
def	0	b	coq-IndProp-b_3a_133
def	0	c	coq-IndProp-c_3a_134
ref	0	X	#coq-IndProp-X_3a_126
ref	0	Perm3	@IndProp
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	a	#coq-IndProp-a_3a_132
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	b	#coq-IndProp-b_3a_133
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	c	#coq-IndProp-c_3a_134
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	a	#coq-IndProp-a_3a_132
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	c	#coq-IndProp-c_3a_134
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	b	#coq-IndProp-b_3a_133
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
def	0	perm3_trans	coq-IndProp-Perm3Reminder_2e_perm3_trans
def	0	l₁	coq-IndProp-l1_3a_135
def	0	l₂	coq-IndProp-l2_3a_136
def	0	l₃	coq-IndProp-l3_3a_137
ref	0	list	#coq-Poly-list
ref	0	X	#coq-IndProp-X_3a_126
ref	0	Perm3	@IndProp
ref	0	l₁	#coq-IndProp-l1_3a_135
ref	0	l₂	#coq-IndProp-l2_3a_136
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Perm3	@IndProp
ref	0	l₂	#coq-IndProp-l2_3a_136
ref	0	l₃	#coq-IndProp-l3_3a_137
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Perm3	@IndProp
ref	0	l₁	#coq-IndProp-l1_3a_135
ref	0	l₃	#coq-IndProp-l3_3a_137
ref	0	Perm3Reminder	#coq-IndProp-Perm3Reminder
def	0	Perm3_symm	coq-IndProp-Perm3_symm
def	0	X	coq-IndProp-X_3a_138
def	0	l₁	coq-IndProp-l1_3a_139
def	0	l₂	coq-IndProp-l2_3a_140
ref	0	list	#coq-Poly-list
ref	0	X	#coq-IndProp-X_3a_138
ref	0	Perm3	#coq-IndProp-Perm3
ref	0	l₁	#coq-IndProp-l1_3a_139
ref	0	l₂	#coq-IndProp-l2_3a_140
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	Perm3	#coq-IndProp-Perm3
ref	0	l₂	#coq-IndProp-l2_3a_140
ref	0	l₁	#coq-IndProp-l1_3a_139
ref	0	perm3_swap12	#coq-IndProp-perm3_swap12
ref	0	perm3_swap23	#coq-IndProp-perm3_swap23
ref	0	perm3_trans	#coq-IndProp-perm3_trans
"#

/-- Links of the Coq block `(links := 50)`. -/
def b50 : String := r#"
def	0	Perm3_In	coq-IndProp-Perm3_In
def	0	X	coq-IndProp-X_3a_141
def	0	x	coq-IndProp-x_3a_142
ref	0	X	#coq-IndProp-X_3a_141
def	0	l₁	coq-IndProp-l1_3a_143
def	0	l₂	coq-IndProp-l2_3a_144
ref	0	list	#coq-Poly-list
ref	0	X	#coq-IndProp-X_3a_141
ref	0	Perm3	#coq-IndProp-Perm3
ref	0	l₁	#coq-IndProp-l1_3a_143
ref	0	l₂	#coq-IndProp-l2_3a_144
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	In	#coq-Logic-In
ref	0	x	#coq-IndProp-x_3a_142
ref	0	l₁	#coq-IndProp-l1_3a_143
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	In	#coq-Logic-In
ref	0	x	#coq-IndProp-x_3a_142
ref	0	l₂	#coq-IndProp-l2_3a_144
"#

/-- Links of the Coq block `(links := 51)`. -/
def b51 : String := r#"
def	0	Perm3_NotIn	coq-IndProp-Perm3_NotIn
def	0	X	coq-IndProp-X_3a_145
def	0	x	coq-IndProp-x_3a_146
ref	0	X	#coq-IndProp-X_3a_145
def	0	l₁	coq-IndProp-l1_3a_147
def	0	l₂	coq-IndProp-l2_3a_148
ref	0	list	#coq-Poly-list
ref	0	X	#coq-IndProp-X_3a_145
ref	0	Perm3	#coq-IndProp-Perm3
ref	0	l₁	#coq-IndProp-l1_3a_147
ref	0	l₂	#coq-IndProp-l2_3a_148
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	In	#coq-Logic-In
ref	0	x	#coq-IndProp-x_3a_146
ref	0	l₁	#coq-IndProp-l1_3a_147
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	In	#coq-Logic-In
ref	0	x	#coq-IndProp-x_3a_146
ref	0	l₂	#coq-IndProp-l2_3a_148
"#

/-- Links of the Coq block `(links := 52)`. -/
def b52 : String := r#"
def	0	Perm3_example2	coq-IndProp-Perm3_example2
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	Perm3	#coq-IndProp-Perm3
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
"#

/-- Links of the Coq block `(links := 53)`. -/
def b53 : String := r#"
def	0	Playground	coq-IndProp-Playground
"#

/-- Links of the Coq block `(links := 54)`. -/
def b54 : String := r#"
def	0	le	coq-IndProp-Playground_2e_le
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	le_n	coq-IndProp-Playground_2e_le_n
def	0	n	coq-IndProp-n_3a_151
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	le	@IndProp
ref	0	n	#coq-IndProp-n_3a_151
ref	0	n	#coq-IndProp-n_3a_151
def	0	le_S	coq-IndProp-Playground_2e_le_S
def	0	n	coq-IndProp-n_3a_152
def	0	m	coq-IndProp-m_3a_153
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	H	coq-IndProp-H_3a_154
ref	0	le	@IndProp
ref	0	n	#coq-IndProp-n_3a_152
ref	0	m	#coq-IndProp-m_3a_153
ref	0	le	@IndProp
ref	0	n	#coq-IndProp-n_3a_152
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	m	#coq-IndProp-m_3a_153
def	0	"	coq-IndProp-54393287b5cd7fe8cf0ab9e9f4e17431
ref	0	le	#coq-IndProp-Playground_2e_le
"#

/-- Links of the Coq block `(links := 55)`. -/
def b55 : String := r#"
def	0	test_le₁	coq-IndProp-Playground_2e_test_le1
ref	0	≤	#coq-IndProp-54393287b5cd7fe8cf0ab9e9f4e17431
ref	0	le_n	#coq-IndProp-Playground_2e_le_n
def	0	test_le₂	coq-IndProp-Playground_2e_test_le2
ref	0	≤	#coq-IndProp-54393287b5cd7fe8cf0ab9e9f4e17431
ref	0	le_S	#coq-IndProp-Playground_2e_le_S
ref	0	le_S	#coq-IndProp-Playground_2e_le_S
ref	0	le_S	#coq-IndProp-Playground_2e_le_S
ref	0	le_n	#coq-IndProp-Playground_2e_le_n
def	0	test_le₃	coq-IndProp-Playground_2e_test_le3
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	≤	#coq-IndProp-54393287b5cd7fe8cf0ab9e9f4e17431
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 56)`. -/
def b56 : String := r#"
def	0	lt	coq-IndProp-Playground_2e_lt
def	0	n	coq-IndProp-n_3a_155
def	0	m	coq-IndProp-m_3a_156
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	le	#coq-IndProp-Playground_2e_le
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-IndProp-n_3a_155
ref	0	m	#coq-IndProp-m_3a_156
def	0	"	coq-IndProp-Playground_2e__3a__3a__3a_x__27__3c__27__x
ref	0	lt	#coq-IndProp-Playground_2e_lt
"#

/-- Links of the Coq block `(links := 57)`. -/
def b57 : String := r#"
def	0	ge	coq-IndProp-Playground_2e_ge
def	0	m	coq-IndProp-m_3a_157
def	0	n	coq-IndProp-n_3a_158
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	le	#coq-IndProp-Playground_2e_le
ref	0	n	#coq-IndProp-n_3a_158
ref	0	m	#coq-IndProp-m_3a_157
def	0	"	coq-IndProp-347e97e92df06ee9a46ec7d8185e30a1
ref	0	ge	#coq-IndProp-Playground_2e_ge
ref	0	Playground	#coq-IndProp-Playground
"#

/-- Links of the Coq block `(links := 58)`. -/
def b58 : String := r#"
def	0	le_trans	coq-IndProp-le_trans
def	0	m	coq-IndProp-m_3a_159
def	0	n	coq-IndProp-n_3a_160
def	0	o	coq-IndProp-o_3a_161
ref	0	m	#coq-IndProp-m_3a_159
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	n	#coq-IndProp-n_3a_160
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-IndProp-n_3a_160
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	o	#coq-IndProp-o_3a_161
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	m	#coq-IndProp-m_3a_159
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	o	#coq-IndProp-o_3a_161
def	0	O_le_n	coq-IndProp-O_le_n
def	0	n	coq-IndProp-n_3a_162
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	n	#coq-IndProp-n_3a_162
def	0	n_le_m__Sn_le_Sm	coq-IndProp-n_le_m__Sn_le_Sm
def	0	n	coq-IndProp-n_3a_163
def	0	m	coq-IndProp-m_3a_164
ref	0	n	#coq-IndProp-n_3a_163
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	m	#coq-IndProp-m_3a_164
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-IndProp-n_3a_163
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	m	#coq-IndProp-m_3a_164
def	0	Sn_le_Sm__n_le_m	coq-IndProp-Sn_le_Sm__n_le_m
def	0	n	coq-IndProp-n_3a_165
def	0	m	coq-IndProp-m_3a_166
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-IndProp-n_3a_165
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	m	#coq-IndProp-m_3a_166
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-IndProp-n_3a_165
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	m	#coq-IndProp-m_3a_166
def	0	le_plus_l	coq-IndProp-le_plus_l
def	0	a	coq-IndProp-a_3a_167
def	0	b	coq-IndProp-b_3a_168
ref	0	a	#coq-IndProp-a_3a_167
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	a	#coq-IndProp-a_3a_167
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	b	#coq-IndProp-b_3a_168
"#

/-- Links of the Coq block `(links := 59)`. -/
def b59 : String := r#"
def	0	plus_le	coq-IndProp-plus_le
def	0	n₁	coq-IndProp-n1_3a_169
def	0	n₂	coq-IndProp-n2_3a_170
def	0	m	coq-IndProp-m_3a_171
ref	0	n₁	#coq-IndProp-n1_3a_169
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n₂	#coq-IndProp-n2_3a_170
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	m	#coq-IndProp-m_3a_171
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n₁	#coq-IndProp-n1_3a_169
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	m	#coq-IndProp-m_3a_171
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	n₂	#coq-IndProp-n2_3a_170
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	m	#coq-IndProp-m_3a_171
def	0	plus_le_cases	coq-IndProp-plus_le_cases
def	0	n	coq-IndProp-n_3a_172
def	0	m	coq-IndProp-m_3a_173
def	0	p	coq-IndProp-p_3a_174
def	0	q	coq-IndProp-q_3a_175
ref	0	n	#coq-IndProp-n_3a_172
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-IndProp-m_3a_173
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	p	#coq-IndProp-p_3a_174
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	q	#coq-IndProp-q_3a_175
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-IndProp-n_3a_172
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	p	#coq-IndProp-p_3a_174
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	m	#coq-IndProp-m_3a_173
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	q	#coq-IndProp-q_3a_175
"#

/-- Links of the Coq block `(links := 60)`. -/
def b60 : String := r#"
def	0	plus_le_compat_l	coq-IndProp-plus_le_compat_l
def	0	n	coq-IndProp-n_3a_176
def	0	m	coq-IndProp-m_3a_177
def	0	p	coq-IndProp-p_3a_178
ref	0	n	#coq-IndProp-n_3a_176
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	m	#coq-IndProp-m_3a_177
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	p	#coq-IndProp-p_3a_178
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-IndProp-n_3a_176
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	p	#coq-IndProp-p_3a_178
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-IndProp-m_3a_177
def	0	plus_le_compat_r	coq-IndProp-plus_le_compat_r
def	0	n	coq-IndProp-n_3a_179
def	0	m	coq-IndProp-m_3a_180
def	0	p	coq-IndProp-p_3a_181
ref	0	n	#coq-IndProp-n_3a_179
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	m	#coq-IndProp-m_3a_180
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-IndProp-n_3a_179
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	p	#coq-IndProp-p_3a_181
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	m	#coq-IndProp-m_3a_180
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	p	#coq-IndProp-p_3a_181
def	0	le_plus_trans	coq-IndProp-le_plus_trans
def	0	n	coq-IndProp-n_3a_182
def	0	m	coq-IndProp-m_3a_183
def	0	p	coq-IndProp-p_3a_184
ref	0	n	#coq-IndProp-n_3a_182
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	m	#coq-IndProp-m_3a_183
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-IndProp-n_3a_182
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	m	#coq-IndProp-m_3a_183
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	p	#coq-IndProp-p_3a_184
"#

/-- Links of the Coq block `(links := 61)`. -/
def b61 : String := r#"
def	0	lt_ge_cases	coq-IndProp-lt_ge_cases
def	0	n	coq-IndProp-n_3a_185
def	0	m	coq-IndProp-m_3a_186
ref	0	n	#coq-IndProp-n_3a_185
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	m	#coq-IndProp-m_3a_186
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	n	#coq-IndProp-n_3a_185
ref	0	≥	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#73030c22bc0b1fa771c65aa5414c65f9
ref	0	m	#coq-IndProp-m_3a_186
def	0	n_lt_m__n_le_m	coq-IndProp-n_lt_m__n_le_m
def	0	n	coq-IndProp-n_3a_187
def	0	m	coq-IndProp-m_3a_188
ref	0	n	#coq-IndProp-n_3a_187
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	m	#coq-IndProp-m_3a_188
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-IndProp-n_3a_187
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	m	#coq-IndProp-m_3a_188
def	0	plus_lt	coq-IndProp-plus_lt
def	0	n₁	coq-IndProp-n1_3a_189
def	0	n₂	coq-IndProp-n2_3a_190
def	0	m	coq-IndProp-m_3a_191
ref	0	n₁	#coq-IndProp-n1_3a_189
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n₂	#coq-IndProp-n2_3a_190
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	m	#coq-IndProp-m_3a_191
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n₁	#coq-IndProp-n1_3a_189
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	m	#coq-IndProp-m_3a_191
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	n₂	#coq-IndProp-n2_3a_190
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	m	#coq-IndProp-m_3a_191
"#

/-- Links of the Coq block `(links := 62)`. -/
def b62 : String := r#"
def	0	leb_sound	coq-IndProp-leb_sound
def	0	n	coq-IndProp-n_3a_192
def	0	m	coq-IndProp-m_3a_193
ref	0	n	#coq-IndProp-n_3a_192
ref	0	<=?	#coq-Basics-0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	m	#coq-IndProp-m_3a_193
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-IndProp-n_3a_192
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	m	#coq-IndProp-m_3a_193
def	0	leb_complete	coq-IndProp-leb_complete
def	0	n	coq-IndProp-n_3a_194
def	0	m	coq-IndProp-m_3a_195
ref	0	n	#coq-IndProp-n_3a_194
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	m	#coq-IndProp-m_3a_195
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-IndProp-n_3a_194
ref	0	<=?	#coq-Basics-0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	m	#coq-IndProp-m_3a_195
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
"#

/-- Links of the Coq block `(links := 63)`. -/
def b63 : String := r#"
def	0	leb_iff	coq-IndProp-leb_iff
def	0	n	coq-IndProp-n_3a_196
def	0	m	coq-IndProp-m_3a_197
ref	0	n	#coq-IndProp-n_3a_196
ref	0	<=?	#coq-Basics-0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	m	#coq-IndProp-m_3a_197
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	n	#coq-IndProp-n_3a_196
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	m	#coq-IndProp-m_3a_197
def	0	leb_true_trans	coq-IndProp-leb_true_trans
def	0	n	coq-IndProp-n_3a_198
def	0	m	coq-IndProp-m_3a_199
def	0	o	coq-IndProp-o_3a_200
ref	0	n	#coq-IndProp-n_3a_198
ref	0	<=?	#coq-Basics-0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	m	#coq-IndProp-m_3a_199
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	m	#coq-IndProp-m_3a_199
ref	0	<=?	#coq-Basics-0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	o	#coq-IndProp-o_3a_200
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	n	#coq-IndProp-n_3a_198
ref	0	<=?	#coq-Basics-0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	o	#coq-IndProp-o_3a_200
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
"#

/-- Links of the Coq block `(links := 64)`. -/
def b64 : String := r#"
def	0	R	coq-IndProp-R
"#

/-- Links of the Coq block `(links := 65)`. -/
def b65 : String := r#"
def	0	R	coq-IndProp-R_2e_R
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	c₁	coq-IndProp-R_2e_c1
ref	0	R	@IndProp
def	0	c₂	coq-IndProp-R_2e_c2
def	0	m	coq-IndProp-m_3a_203
def	0	n	coq-IndProp-n_3a_204
def	0	o	coq-IndProp-o_3a_205
def	0	H	coq-IndProp-H_3a_206
ref	0	R	@IndProp
ref	0	m	#coq-IndProp-m_3a_203
ref	0	n	#coq-IndProp-n_3a_204
ref	0	o	#coq-IndProp-o_3a_205
ref	0	R	@IndProp
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	m	#coq-IndProp-m_3a_203
ref	0	n	#coq-IndProp-n_3a_204
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	o	#coq-IndProp-o_3a_205
def	0	c₃	coq-IndProp-R_2e_c3
def	0	m	coq-IndProp-m_3a_207
def	0	n	coq-IndProp-n_3a_208
def	0	o	coq-IndProp-o_3a_209
def	0	H	coq-IndProp-H_3a_210
ref	0	R	@IndProp
ref	0	m	#coq-IndProp-m_3a_207
ref	0	n	#coq-IndProp-n_3a_208
ref	0	o	#coq-IndProp-o_3a_209
ref	0	R	@IndProp
ref	0	m	#coq-IndProp-m_3a_207
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-IndProp-n_3a_208
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	o	#coq-IndProp-o_3a_209
def	0	c₄	coq-IndProp-R_2e_c4
def	0	m	coq-IndProp-m_3a_211
def	0	n	coq-IndProp-n_3a_212
def	0	o	coq-IndProp-o_3a_213
def	0	H	coq-IndProp-H_3a_214
ref	0	R	@IndProp
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	m	#coq-IndProp-m_3a_211
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-IndProp-n_3a_212
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	o	#coq-IndProp-o_3a_213
ref	0	R	@IndProp
ref	0	m	#coq-IndProp-m_3a_211
ref	0	n	#coq-IndProp-n_3a_212
ref	0	o	#coq-IndProp-o_3a_213
def	0	c₅	coq-IndProp-R_2e_c5
def	0	m	coq-IndProp-m_3a_215
def	0	n	coq-IndProp-n_3a_216
def	0	o	coq-IndProp-o_3a_217
def	0	H	coq-IndProp-H_3a_218
ref	0	R	@IndProp
ref	0	m	#coq-IndProp-m_3a_215
ref	0	n	#coq-IndProp-n_3a_216
ref	0	o	#coq-IndProp-o_3a_217
ref	0	R	@IndProp
ref	0	n	#coq-IndProp-n_3a_216
ref	0	m	#coq-IndProp-m_3a_215
ref	0	o	#coq-IndProp-o_3a_217
"#

/-- Links of the Coq block `(links := 66)`. -/
def b66 : String := r#"
def	0	manual_grade_for_R_provability	coq-IndProp-R_2e_manual_grade_for_R_provability
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 67)`. -/
def b67 : String := r#"
def	0	fR	coq-IndProp-R_2e_fR
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	R_equiv_fR	coq-IndProp-R_2e_R_equiv_fR
def	0	m	coq-IndProp-m_3a_219
def	0	n	coq-IndProp-n_3a_220
def	0	o	coq-IndProp-o_3a_221
ref	0	R	#coq-IndProp-R_2e_R
ref	0	m	#coq-IndProp-m_3a_219
ref	0	n	#coq-IndProp-n_3a_220
ref	0	o	#coq-IndProp-o_3a_221
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	fR	#coq-IndProp-R_2e_fR
ref	0	m	#coq-IndProp-m_3a_219
ref	0	n	#coq-IndProp-n_3a_220
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	o	#coq-IndProp-o_3a_221
"#

/-- Links of the Coq block `(links := 68)`. -/
def b68 : String := r#"
ref	0	R	#coq-IndProp-R
"#

/-- Links of the Coq block `(links := 69)`. -/
def b69 : String := r#"
def	0	subseq	coq-IndProp-subseq
ref	0	list	#coq-Poly-list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	list	#coq-Poly-list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	subseq_refl	coq-IndProp-subseq_refl
def	0	l	coq-IndProp-l_3a_224
ref	0	list	#coq-Poly-list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	subseq	#coq-IndProp-subseq
ref	0	l	#coq-IndProp-l_3a_224
ref	0	l	#coq-IndProp-l_3a_224
def	0	subseq_app	coq-IndProp-subseq_app
def	0	l₁	coq-IndProp-l1_3a_225
def	0	l₂	coq-IndProp-l2_3a_226
def	0	l₃	coq-IndProp-l3_3a_227
ref	0	list	#coq-Poly-list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	subseq	#coq-IndProp-subseq
ref	0	l₁	#coq-IndProp-l1_3a_225
ref	0	l₂	#coq-IndProp-l2_3a_226
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	subseq	#coq-IndProp-subseq
ref	0	l₁	#coq-IndProp-l1_3a_225
ref	0	l₂	#coq-IndProp-l2_3a_226
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	l₃	#coq-IndProp-l3_3a_227
def	0	subseq_trans	coq-IndProp-subseq_trans
def	0	l₁	coq-IndProp-l1_3a_228
def	0	l₂	coq-IndProp-l2_3a_229
def	0	l₃	coq-IndProp-l3_3a_230
ref	0	list	#coq-Poly-list
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	subseq	#coq-IndProp-subseq
ref	0	l₁	#coq-IndProp-l1_3a_228
ref	0	l₂	#coq-IndProp-l2_3a_229
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	subseq	#coq-IndProp-subseq
ref	0	l₂	#coq-IndProp-l2_3a_229
ref	0	l₃	#coq-IndProp-l3_3a_230
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	subseq	#coq-IndProp-subseq
ref	0	l₁	#coq-IndProp-l1_3a_228
ref	0	l₃	#coq-IndProp-l3_3a_230
"#

/-- Links of the Coq block `(links := 70)`. -/
def b70 : String := r#"
def	0	total_relation	coq-IndProp-total_relation
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	total_relation_is_total	coq-IndProp-total_relation_is_total
def	0	n	coq-IndProp-n_3a_233
def	0	m	coq-IndProp-m_3a_234
ref	0	total_relation	#coq-IndProp-total_relation
ref	0	n	#coq-IndProp-n_3a_233
ref	0	m	#coq-IndProp-m_3a_234
"#

/-- Links of the Coq block `(links := 71)`. -/
def b71 : String := r#"
def	0	empty_relation	coq-IndProp-empty_relation
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	empty_relation_is_empty	coq-IndProp-empty_relation_is_empty
def	0	n	coq-IndProp-n_3a_237
def	0	m	coq-IndProp-m_3a_238
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	empty_relation	#coq-IndProp-empty_relation
ref	0	n	#coq-IndProp-n_3a_237
ref	0	m	#coq-IndProp-m_3a_238
"#

/-- Links of the Coq block `(links := 72)`. -/
def b72 : String := r#"
def	0	reg_exp	coq-IndProp-reg_exp
def	0	T	coq-IndProp-T_3a_239
def	0	EmptySet	coq-IndProp-EmptySet
def	0	EmptyStr	coq-IndProp-EmptyStr
def	0	Char	coq-IndProp-Char
def	0	t	coq-IndProp-t_3a_242
ref	0	T	#coq-IndProp-T_3a_239
def	0	App	coq-IndProp-App
def	0	r₁	coq-IndProp-r1_3a_243
def	0	r₂	coq-IndProp-r2_3a_244
ref	0	reg_exp	@IndProp
ref	0	T	#coq-IndProp-T_3a_239
def	0	Union	coq-IndProp-Union
def	0	r₁	coq-IndProp-r1_3a_245
def	0	r₂	coq-IndProp-r2_3a_246
ref	0	reg_exp	@IndProp
ref	0	T	#coq-IndProp-T_3a_239
def	0	Star	coq-IndProp-Star
def	0	r	coq-IndProp-r_3a_247
ref	0	reg_exp	@IndProp
ref	0	T	#coq-IndProp-T_3a_239
ref	0	EmptySet	#coq-IndProp-EmptySet
ref	0	EmptyStr	#coq-IndProp-EmptyStr
ref	0	Char	#coq-IndProp-Char
ref	0	App	#coq-IndProp-App
ref	0	Union	#coq-IndProp-Union
ref	0	Star	#coq-IndProp-Star
"#

/-- Links of the Coq block `(links := 73)`. -/
def b73 : String := r#"
def	0	exp_match	coq-IndProp-exp_match
def	0	T	coq-IndProp-T_3a_248
ref	0	list	#coq-Poly-list
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	MEmpty	coq-IndProp-MEmpty
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	EmptyStr	#coq-IndProp-EmptyStr
def	0	MChar	coq-IndProp-MChar
def	0	x	coq-IndProp-x_3a_251
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	x	#coq-IndProp-x_3a_251
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	(	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Char	#coq-IndProp-Char
ref	0	x	#coq-IndProp-x_3a_251
ref	0	)	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
def	0	MApp	coq-IndProp-MApp
def	0	s₁	coq-IndProp-s1_3a_252
def	0	re₁	coq-IndProp-re1_3a_253
def	0	s₂	coq-IndProp-s2_3a_254
def	0	re₂	coq-IndProp-re2_3a_255
def	0	H₁	coq-IndProp-H1_3a_256
ref	0	s₁	#coq-IndProp-s1_3a_252
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re₁	#coq-IndProp-re1_3a_253
def	0	H₂	coq-IndProp-H2_3a_257
ref	0	s₂	#coq-IndProp-s2_3a_254
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re₂	#coq-IndProp-re2_3a_255
ref	0	(	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	s₁	#coq-IndProp-s1_3a_252
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₂	#coq-IndProp-s2_3a_254
ref	0	)	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	(	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	App	#coq-IndProp-App
ref	0	re₁	#coq-IndProp-re1_3a_253
ref	0	re₂	#coq-IndProp-re2_3a_255
ref	0	)	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
def	0	MUnionL	coq-IndProp-MUnionL
def	0	s₁	coq-IndProp-s1_3a_258
def	0	re₁	coq-IndProp-re1_3a_259
def	0	re₂	coq-IndProp-re2_3a_260
def	0	H₁	coq-IndProp-H1_3a_261
ref	0	s₁	#coq-IndProp-s1_3a_258
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re₁	#coq-IndProp-re1_3a_259
ref	0	s₁	#coq-IndProp-s1_3a_258
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	(	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Union	#coq-IndProp-Union
ref	0	re₁	#coq-IndProp-re1_3a_259
ref	0	re₂	#coq-IndProp-re2_3a_260
ref	0	)	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
def	0	MUnionR	coq-IndProp-MUnionR
def	0	s₂	coq-IndProp-s2_3a_262
def	0	re₁	coq-IndProp-re1_3a_263
def	0	re₂	coq-IndProp-re2_3a_264
def	0	H₂	coq-IndProp-H2_3a_265
ref	0	s₂	#coq-IndProp-s2_3a_262
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re₂	#coq-IndProp-re2_3a_264
ref	0	s₂	#coq-IndProp-s2_3a_262
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	(	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Union	#coq-IndProp-Union
ref	0	re₁	#coq-IndProp-re1_3a_263
ref	0	re₂	#coq-IndProp-re2_3a_264
ref	0	)	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
def	0	MStar0	coq-IndProp-MStar0
def	0	re	coq-IndProp-re_3a_266
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	(	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Star	#coq-IndProp-Star
ref	0	re	#coq-IndProp-re_3a_266
ref	0	)	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
def	0	MStarApp	coq-IndProp-MStarApp
def	0	s₁	coq-IndProp-s1_3a_267
def	0	s₂	coq-IndProp-s2_3a_268
def	0	re	coq-IndProp-re_3a_269
def	0	H₁	coq-IndProp-H1_3a_270
ref	0	s₁	#coq-IndProp-s1_3a_267
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re	#coq-IndProp-re_3a_269
def	0	H₂	coq-IndProp-H2_3a_271
ref	0	s₂	#coq-IndProp-s2_3a_268
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	(	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Star	#coq-IndProp-Star
ref	0	re	#coq-IndProp-re_3a_269
ref	0	)	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	(	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	s₁	#coq-IndProp-s1_3a_267
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₂	#coq-IndProp-s2_3a_268
ref	0	)	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	(	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Star	#coq-IndProp-Star
ref	0	re	#coq-IndProp-re_3a_269
ref	0	)	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
def	0	"	coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	exp_match	@IndProp
"#

/-- Links of the Coq block `(links := 74)`. -/
def b74 : String := r#"
def	0	reg_exp_ex₁	coq-IndProp-reg_exp_ex1
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Char	#coq-IndProp-Char
ref	0	MChar	#coq-IndProp-MChar
def	0	reg_exp_ex₂	coq-IndProp-reg_exp_ex2
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	App	#coq-IndProp-App
ref	0	Char	#coq-IndProp-Char
ref	0	Char	#coq-IndProp-Char
ref	0	MApp	#coq-IndProp-MApp
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	MChar	#coq-IndProp-MChar
ref	0	MChar	#coq-IndProp-MChar
"#

/-- Links of the Coq block `(links := 75)`. -/
def b75 : String := r#"
def	0	reg_exp_ex₃	coq-IndProp-reg_exp_ex3
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Char	#coq-IndProp-Char
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
"#

/-- Links of the Coq block `(links := 76)`. -/
def b76 : String := r#"
def	0	reg_exp_of_list	coq-IndProp-reg_exp_of_list
def	0	T	coq-IndProp-T_3a_272
def	0	l	coq-IndProp-l_3a_273
ref	0	list	#coq-Poly-list
ref	0	T	#coq-IndProp-T_3a_272
ref	0	l	#coq-IndProp-l_3a_273
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	EmptyStr	#coq-IndProp-EmptyStr
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	App	#coq-IndProp-App
ref	0	Char	#coq-IndProp-Char
ref	0	reg_exp_of_list	@IndProp
def	0	reg_exp_ex₄	coq-IndProp-reg_exp_ex4
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	reg_exp_of_list	#coq-IndProp-reg_exp_of_list
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	MApp	#coq-IndProp-MApp
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	MChar	#coq-IndProp-MChar
ref	0	MApp	#coq-IndProp-MApp
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	MChar	#coq-IndProp-MChar
ref	0	MApp	#coq-IndProp-MApp
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	MChar	#coq-IndProp-MChar
ref	0	MEmpty	#coq-IndProp-MEmpty
"#

/-- Links of the Coq block `(links := 77)`. -/
def b77 : String := r#"
def	0	MStar1	coq-IndProp-MStar1
def	0	T	coq-IndProp-T_3a_276
def	0	s	coq-IndProp-s_3a_277
def	0	re	coq-IndProp-re_3a_278
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-IndProp-T_3a_276
ref	0	s	#coq-IndProp-s_3a_277
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re	#coq-IndProp-re_3a_278
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	s	#coq-IndProp-s_3a_277
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Star	#coq-IndProp-Star
ref	0	re	#coq-IndProp-re_3a_278
ref	0	app_nil_r	#coq-Poly-app_nil_r
ref	0	MStarApp	#coq-IndProp-MStarApp
ref	0	MStar0	#coq-IndProp-MStar0
"#

/-- Links of the Coq block `(links := 78)`. -/
def b78 : String := r#"
def	0	EmptySet_is_empty	coq-IndProp-EmptySet_is_empty
def	0	T	coq-IndProp-T_3a_279
def	0	s	coq-IndProp-s_3a_280
ref	0	list	#coq-Poly-list
ref	0	T	#coq-IndProp-T_3a_279
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	s	#coq-IndProp-s_3a_280
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	EmptySet	#coq-IndProp-EmptySet
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
def	0	MUnion'	coq-IndProp-MUnion_27_
def	0	T	coq-IndProp-T_3a_281
def	0	s	coq-IndProp-s_3a_282
ref	0	list	#coq-Poly-list
ref	0	T	#coq-IndProp-T_3a_281
def	0	re₁	coq-IndProp-re1_3a_283
def	0	re₂	coq-IndProp-re2_3a_284
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-IndProp-T_3a_281
ref	0	s	#coq-IndProp-s_3a_282
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re₁	#coq-IndProp-re1_3a_283
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	s	#coq-IndProp-s_3a_282
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re₂	#coq-IndProp-re2_3a_284
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	s	#coq-IndProp-s_3a_282
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Union	#coq-IndProp-Union
ref	0	re₁	#coq-IndProp-re1_3a_283
ref	0	re₂	#coq-IndProp-re2_3a_284
"#

/-- Links of the Coq block `(links := 79)`. -/
def b79 : String := r#"
def	0	MStar'	coq-IndProp-MStar_27_
def	0	T	coq-IndProp-T_3a_285
def	0	ss	coq-IndProp-ss_3a_286
ref	0	list	#coq-Poly-list
ref	0	list	#coq-Poly-list
ref	0	T	#coq-IndProp-T_3a_285
def	0	re	coq-IndProp-re_3a_287
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-IndProp-T_3a_285
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	s	coq-IndProp-s_3a_288
ref	0	In	#coq-Logic-In
ref	0	s	#coq-IndProp-s_3a_288
ref	0	ss	#coq-IndProp-ss_3a_286
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	s	#coq-IndProp-s_3a_288
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re	#coq-IndProp-re_3a_287
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	fold	#coq-Poly-fold
ref	0	app	#coq-Poly-app
ref	0	ss	#coq-IndProp-ss_3a_286
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Star	#coq-IndProp-Star
ref	0	re	#coq-IndProp-re_3a_287
"#

/-- Links of the Coq block `(links := 80)`. -/
def b80 : String := r#"
def	0	EmptyStr'	coq-IndProp-EmptyStr_27_
def	0	T	coq-IndProp-T_3a_289
ref	0	Star	#coq-IndProp-Star
ref	0	T	#coq-IndProp-T_3a_289
ref	0	EmptySet	#coq-IndProp-EmptySet
"#

/-- Links of the Coq block `(links := 81)`. -/
def b81 : String := r#"
def	0	re_chars	coq-IndProp-re_chars
def	0	T	coq-IndProp-T_3a_290
def	0	re	coq-IndProp-re_3a_291
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-IndProp-T_3a_290
ref	0	list	#coq-Poly-list
ref	0	T	#coq-IndProp-T_3a_290
ref	0	re	#coq-IndProp-re_3a_291
ref	0	EmptySet	#coq-IndProp-EmptySet
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	EmptyStr	#coq-IndProp-EmptyStr
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	Char	#coq-IndProp-Char
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	App	#coq-IndProp-App
ref	0	re_chars	@IndProp
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	re_chars	@IndProp
ref	0	Union	#coq-IndProp-Union
ref	0	re_chars	@IndProp
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	re_chars	@IndProp
ref	0	Star	#coq-IndProp-Star
ref	0	re_chars	@IndProp
ref	0	re	#coq-IndProp-re_3a_291
"#

/-- Links of the Coq block `(links := 82)`. -/
def b82 : String := r#"
def	0	in_re_match	coq-IndProp-in_re_match
def	0	T	coq-IndProp-T_3a_294
def	0	s	coq-IndProp-s_3a_295
ref	0	list	#coq-Poly-list
ref	0	T	#coq-IndProp-T_3a_294
def	0	re	coq-IndProp-re_3a_296
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-IndProp-T_3a_294
def	0	x	coq-IndProp-x_3a_297
ref	0	T	#coq-IndProp-T_3a_294
ref	0	s	#coq-IndProp-s_3a_295
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re	#coq-IndProp-re_3a_296
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	In	#coq-Logic-In
ref	0	x	#coq-IndProp-x_3a_297
ref	0	s	#coq-IndProp-s_3a_295
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	In	#coq-Logic-In
ref	0	x	#coq-IndProp-x_3a_297
ref	0	re_chars	#coq-IndProp-re_chars
ref	0	re	#coq-IndProp-re_3a_296
"#

/-- Links of the Coq block `(links := 83)`. -/
def b83 : String := r#"
ref	0	In_app_iff	#coq-Logic-In_app_iff
ref	0	In_app_iff	#coq-Logic-In_app_iff
ref	0	In_app_iff	#coq-Logic-In_app_iff
"#

/-- Links of the Coq block `(links := 84)`. -/
def b84 : String := r#"
ref	0	In_app_iff	#coq-Logic-In_app_iff
"#

/-- Links of the Coq block `(links := 85)`. -/
def b85 : String := r#"
def	0	re_not_empty	coq-IndProp-re_not_empty
def	0	T	coq-IndProp-T_3a_298
def	0	re	coq-IndProp-re_3a_299
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-IndProp-T_3a_298
ref	0	bool	#coq-Basics-bool
def	0	re_not_empty_correct	coq-IndProp-re_not_empty_correct
def	0	T	coq-IndProp-T_3a_301
def	0	re	coq-IndProp-re_3a_302
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-IndProp-T_3a_301
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	s	coq-IndProp-s_3a_303
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	s	#coq-IndProp-s_3a_303
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re	#coq-IndProp-re_3a_302
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	re_not_empty	#coq-IndProp-re_not_empty
ref	0	re	#coq-IndProp-re_3a_302
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
"#

/-- Links of the Coq block `(links := 86)`. -/
def b86 : String := r#"
def	0	star_app	coq-IndProp-star_app
def	0	T	coq-IndProp-T_3a_304
def	0	s₁	coq-IndProp-s1_3a_305
def	0	s₂	coq-IndProp-s2_3a_306
ref	0	list	#coq-Poly-list
ref	0	T	#coq-IndProp-T_3a_304
def	0	re	coq-IndProp-re_3a_307
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-IndProp-T_3a_304
ref	0	s₁	#coq-IndProp-s1_3a_305
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Star	#coq-IndProp-Star
ref	0	re	#coq-IndProp-re_3a_307
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	s₂	#coq-IndProp-s2_3a_306
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Star	#coq-IndProp-Star
ref	0	re	#coq-IndProp-re_3a_307
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	s₁	#coq-IndProp-s1_3a_305
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₂	#coq-IndProp-s2_3a_306
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Star	#coq-IndProp-Star
ref	0	re	#coq-IndProp-re_3a_307
"#

/-- Links of the Coq block `(links := 87)`. -/
def b87 : String := r#"
def	0	T	coq-IndProp-T_3a_308
def	0	s₁	coq-IndProp-s1_3a_309
def	0	s₂	coq-IndProp-s2_3a_310
ref	0	list	#coq-Poly-list
ref	0	T	#coq-IndProp-T_3a_308
def	0	re	coq-IndProp-re_3a_311
def	0	re'	coq-IndProp-re_27__3a_312
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-IndProp-T_3a_308
ref	0	re'	#coq-IndProp-re_27__3a_312
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Star	#coq-IndProp-Star
ref	0	re	#coq-IndProp-re_3a_311
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	s₁	#coq-IndProp-s1_3a_309
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re'	#coq-IndProp-re_27__3a_312
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	s₂	#coq-IndProp-s2_3a_310
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Star	#coq-IndProp-Star
ref	0	re	#coq-IndProp-re_3a_311
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	s₁	#coq-IndProp-s1_3a_309
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₂	#coq-IndProp-s2_3a_310
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Star	#coq-IndProp-Star
ref	0	re	#coq-IndProp-re_3a_311
"#

/-- Links of the Coq block `(links := 88)`. -/
def b88 : String := r#"
def	0	T	coq-IndProp-T_3a_313
def	0	s₁	coq-IndProp-s1_3a_314
def	0	s₂	coq-IndProp-s2_3a_315
ref	0	list	#coq-Poly-list
ref	0	T	#coq-IndProp-T_3a_313
def	0	re	coq-IndProp-re_3a_316
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-IndProp-T_3a_313
ref	0	s₁	#coq-IndProp-s1_3a_314
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Star	#coq-IndProp-Star
ref	0	re	#coq-IndProp-re_3a_316
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	s₂	#coq-IndProp-s2_3a_315
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Star	#coq-IndProp-Star
ref	0	re	#coq-IndProp-re_3a_316
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	s₁	#coq-IndProp-s1_3a_314
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₂	#coq-IndProp-s2_3a_315
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Star	#coq-IndProp-Star
ref	0	re	#coq-IndProp-re_3a_316
ref	0	Star	#coq-IndProp-Star
"#

/-- Links of the Coq block `(links := 89)`. -/
def b89 : String := r#"
ref	0	app_assoc	#coq-Poly-app_assoc
ref	0	MStarApp	#coq-IndProp-MStarApp
"#

/-- Links of the Coq block `(links := 90)`. -/
def b90 : String := r#"
def	0	MStar''	coq-IndProp-MStar_27__27_
def	0	T	coq-IndProp-T_3a_317
def	0	s	coq-IndProp-s_3a_318
ref	0	list	#coq-Poly-list
ref	0	T	#coq-IndProp-T_3a_317
def	0	re	coq-IndProp-re_3a_319
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-IndProp-T_3a_317
ref	0	s	#coq-IndProp-s_3a_318
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Star	#coq-IndProp-Star
ref	0	re	#coq-IndProp-re_3a_319
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	ss	coq-IndProp-ss_3a_320
ref	0	list	#coq-Poly-list
ref	0	list	#coq-Poly-list
ref	0	T	#coq-IndProp-T_3a_317
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	s	#coq-IndProp-s_3a_318
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	fold	#coq-Poly-fold
ref	0	app	#coq-Poly-app
ref	0	ss	#coq-IndProp-ss_3a_320
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
def	0	s'	coq-IndProp-s_27__3a_321
ref	0	In	#coq-Logic-In
ref	0	s'	#coq-IndProp-s_27__3a_321
ref	0	ss	#coq-IndProp-ss_3a_320
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	s'	#coq-IndProp-s_27__3a_321
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re	#coq-IndProp-re_3a_319
"#

/-- Links of the Coq block `(links := 91)`. -/
def b91 : String := r#"
def	0	Pumping	coq-IndProp-Pumping
def	0	pumping_constant	coq-IndProp-Pumping_2e_pumping_constant
def	0	T	coq-IndProp-T_3a_322
def	0	re	coq-IndProp-re_3a_323
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-IndProp-T_3a_322
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	re	#coq-IndProp-re_3a_323
ref	0	EmptySet	#coq-IndProp-EmptySet
ref	0	EmptyStr	#coq-IndProp-EmptyStr
ref	0	Char	#coq-IndProp-Char
ref	0	App	#coq-IndProp-App
ref	0	pumping_constant	@IndProp
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	pumping_constant	@IndProp
ref	0	Union	#coq-IndProp-Union
ref	0	pumping_constant	@IndProp
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	pumping_constant	@IndProp
ref	0	Star	#coq-IndProp-Star
ref	0	pumping_constant	@IndProp
"#

/-- Links of the Coq block `(links := 92)`. -/
def b92 : String := r#"
def	0	pumping_constant_ge_1	coq-IndProp-Pumping_2e_pumping_constant_ge_1
def	0	T	coq-IndProp-T_3a_326
def	0	re	coq-IndProp-re_3a_327
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-IndProp-T_3a_326
ref	0	pumping_constant	#coq-IndProp-Pumping_2e_pumping_constant
ref	0	re	#coq-IndProp-re_3a_327
ref	0	≥	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#73030c22bc0b1fa771c65aa5414c65f9
ref	0	le_n	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#le_n
ref	0	le_n	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#le_n
ref	0	le_S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#le_S
ref	0	le_n	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#le_n
ref	0	le_trans	#coq-IndProp-le_trans
ref	0	pumping_constant	#coq-IndProp-Pumping_2e_pumping_constant
ref	0	le_plus_l	#coq-IndProp-le_plus_l
ref	0	le_trans	#coq-IndProp-le_trans
ref	0	pumping_constant	#coq-IndProp-Pumping_2e_pumping_constant
ref	0	le_plus_l	#coq-IndProp-le_plus_l
def	0	pumping_constant_0_false	coq-IndProp-Pumping_2e_pumping_constant_0_false
def	0	T	coq-IndProp-T_3a_328
def	0	re	coq-IndProp-re_3a_329
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-IndProp-T_3a_328
ref	0	pumping_constant	#coq-IndProp-Pumping_2e_pumping_constant
ref	0	re	#coq-IndProp-re_3a_329
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	pumping_constant	#coq-IndProp-Pumping_2e_pumping_constant
ref	0	≥	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#73030c22bc0b1fa771c65aa5414c65f9
ref	0	pumping_constant_ge_1	#coq-IndProp-Pumping_2e_pumping_constant_ge_1
"#

/-- Links of the Coq block `(links := 93)`. -/
def b93 : String := r#"
def	0	napp	coq-IndProp-Pumping_2e_napp
def	0	T	coq-IndProp-T_3a_330
def	0	n	coq-IndProp-n_3a_331
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	l	coq-IndProp-l_3a_332
ref	0	list	#coq-Poly-list
ref	0	T	#coq-IndProp-T_3a_330
ref	0	list	#coq-Poly-list
ref	0	T	#coq-IndProp-T_3a_330
ref	0	n	#coq-IndProp-n_3a_331
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	l	#coq-IndProp-l_3a_332
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	napp	@IndProp
ref	0	l	#coq-IndProp-l_3a_332
"#

/-- Links of the Coq block `(links := 94)`. -/
def b94 : String := r#"
def	0	napp_plus	coq-IndProp-Pumping_2e_napp_plus
def	0	T	coq-IndProp-T_3a_335
def	0	n	coq-IndProp-n_3a_336
def	0	m	coq-IndProp-m_3a_337
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	l	coq-IndProp-l_3a_338
ref	0	list	#coq-Poly-list
ref	0	T	#coq-IndProp-T_3a_335
ref	0	napp	#coq-IndProp-Pumping_2e_napp
ref	0	n	#coq-IndProp-n_3a_336
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-IndProp-m_3a_337
ref	0	l	#coq-IndProp-l_3a_338
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	napp	#coq-IndProp-Pumping_2e_napp
ref	0	n	#coq-IndProp-n_3a_336
ref	0	l	#coq-IndProp-l_3a_338
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	napp	#coq-IndProp-Pumping_2e_napp
ref	0	m	#coq-IndProp-m_3a_337
ref	0	l	#coq-IndProp-l_3a_338
ref	0	app_assoc	#coq-Poly-app_assoc
def	0	napp_star	coq-IndProp-Pumping_2e_napp_star
def	0	T	coq-IndProp-T_3a_339
def	0	m	coq-IndProp-m_3a_340
def	0	s₁	coq-IndProp-s1_3a_341
def	0	s₂	coq-IndProp-s2_3a_342
def	0	re	coq-IndProp-re_3a_343
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-IndProp-T_3a_339
ref	0	s₁	#coq-IndProp-s1_3a_341
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re	#coq-IndProp-re_3a_343
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	s₂	#coq-IndProp-s2_3a_342
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Star	#coq-IndProp-Star
ref	0	re	#coq-IndProp-re_3a_343
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	napp	#coq-IndProp-Pumping_2e_napp
ref	0	m	#coq-IndProp-m_3a_340
ref	0	s₁	#coq-IndProp-s1_3a_341
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₂	#coq-IndProp-s2_3a_342
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Star	#coq-IndProp-Star
ref	0	re	#coq-IndProp-re_3a_343
ref	0	app_assoc	#coq-Poly-app_assoc
ref	0	MStarApp	#coq-IndProp-MStarApp
"#

/-- Links of the Coq block `(links := 95)`. -/
def b95 : String := r#"
def	0	weak_pumping_char	coq-IndProp-Pumping_2e_weak_pumping_char
def	0	T	coq-IndProp-T_3a_344
def	0	x	coq-IndProp-x_3a_345
ref	0	T	#coq-IndProp-T_3a_344
ref	0	pumping_constant	#coq-IndProp-Pumping_2e_pumping_constant
ref	0	Char	#coq-IndProp-Char
ref	0	x	#coq-IndProp-x_3a_345
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	length	#coq-Poly-length
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	x	#coq-IndProp-x_3a_345
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	s₁	coq-IndProp-s1_3a_346
def	0	s₂	coq-IndProp-s2_3a_347
def	0	s₃	coq-IndProp-s3_3a_348
ref	0	list	#coq-Poly-list
ref	0	T	#coq-IndProp-T_3a_344
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	x	#coq-IndProp-x_3a_345
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	s₁	#coq-IndProp-s1_3a_346
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₂	#coq-IndProp-s2_3a_347
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₃	#coq-IndProp-s3_3a_348
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	s₂	#coq-IndProp-s2_3a_347
ref	0	≠	#coq-Logic-_3a__3a_type_scope_3a_x__27__3c__3e__27__x
ref	0	[	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
def	0	m	coq-IndProp-m_3a_349
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	s₁	#coq-IndProp-s1_3a_346
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	napp	#coq-IndProp-Pumping_2e_napp
ref	0	m	#coq-IndProp-m_3a_349
ref	0	s₂	#coq-IndProp-s2_3a_347
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₃	#coq-IndProp-s3_3a_348
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Char	#coq-IndProp-Char
ref	0	x	#coq-IndProp-x_3a_345
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
"#

/-- Links of the Coq block `(links := 96)`. -/
def b96 : String := r#"
def	0	weak_pumping_app	coq-IndProp-Pumping_2e_weak_pumping_app
def	0	T	coq-IndProp-T_3a_350
def	0	s₁	coq-IndProp-s1_3a_351
def	0	s₂	coq-IndProp-s2_3a_352
ref	0	list	#coq-Poly-list
ref	0	T	#coq-IndProp-T_3a_350
def	0	re₁	coq-IndProp-re1_3a_353
def	0	re₂	coq-IndProp-re2_3a_354
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-IndProp-T_3a_350
ref	0	s₁	#coq-IndProp-s1_3a_351
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re₁	#coq-IndProp-re1_3a_353
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	s₂	#coq-IndProp-s2_3a_352
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re₂	#coq-IndProp-re2_3a_354
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	pumping_constant	#coq-IndProp-Pumping_2e_pumping_constant
ref	0	re₁	#coq-IndProp-re1_3a_353
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	length	#coq-Poly-length
ref	0	s₁	#coq-IndProp-s1_3a_351
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	s₂	coq-IndProp-s2_3a_355
def	0	s₃	coq-IndProp-s3_3a_356
def	0	s₄	coq-IndProp-s4_3a_357
ref	0	list	#coq-Poly-list
ref	0	T	#coq-IndProp-T_3a_350
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	s₁	#coq-IndProp-s1_3a_351
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	s₂	#coq-IndProp-s2_3a_355
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₃	#coq-IndProp-s3_3a_356
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₄	#coq-IndProp-s4_3a_357
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	s₃	#coq-IndProp-s3_3a_356
ref	0	≠	#coq-Logic-_3a__3a_type_scope_3a_x__27__3c__3e__27__x
ref	0	[	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
def	0	m	coq-IndProp-m_3a_358
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	s₂	#coq-IndProp-s2_3a_355
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	napp	#coq-IndProp-Pumping_2e_napp
ref	0	m	#coq-IndProp-m_3a_358
ref	0	s₃	#coq-IndProp-s3_3a_356
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₄	#coq-IndProp-s4_3a_357
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re₁	#coq-IndProp-re1_3a_353
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	pumping_constant	#coq-IndProp-Pumping_2e_pumping_constant
ref	0	re₂	#coq-IndProp-re2_3a_354
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	length	#coq-Poly-length
ref	0	s₂	#coq-IndProp-s2_3a_352
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	s₁	coq-IndProp-s1_3a_359
def	0	s₃	coq-IndProp-s3_3a_360
def	0	s₄	coq-IndProp-s4_3a_361
ref	0	list	#coq-Poly-list
ref	0	T	#coq-IndProp-T_3a_350
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	s₂	#coq-IndProp-s2_3a_352
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	s₁	#coq-IndProp-s1_3a_359
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₃	#coq-IndProp-s3_3a_360
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₄	#coq-IndProp-s4_3a_361
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	s₃	#coq-IndProp-s3_3a_360
ref	0	≠	#coq-Logic-_3a__3a_type_scope_3a_x__27__3c__3e__27__x
ref	0	[	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
def	0	m	coq-IndProp-m_3a_362
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	s₁	#coq-IndProp-s1_3a_359
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	napp	#coq-IndProp-Pumping_2e_napp
ref	0	m	#coq-IndProp-m_3a_362
ref	0	s₃	#coq-IndProp-s3_3a_360
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₄	#coq-IndProp-s4_3a_361
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re₂	#coq-IndProp-re2_3a_354
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	pumping_constant	#coq-IndProp-Pumping_2e_pumping_constant
ref	0	App	#coq-IndProp-App
ref	0	re₁	#coq-IndProp-re1_3a_353
ref	0	re₂	#coq-IndProp-re2_3a_354
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	length	#coq-Poly-length
ref	0	s₁	#coq-IndProp-s1_3a_351
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₂	#coq-IndProp-s2_3a_352
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	s₀	coq-IndProp-s0_3a_363
def	0	s₃	coq-IndProp-s3_3a_364
def	0	s₄	coq-IndProp-s4_3a_365
ref	0	list	#coq-Poly-list
ref	0	T	#coq-IndProp-T_3a_350
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	s₁	#coq-IndProp-s1_3a_351
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₂	#coq-IndProp-s2_3a_352
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	s₀	#coq-IndProp-s0_3a_363
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₃	#coq-IndProp-s3_3a_364
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₄	#coq-IndProp-s4_3a_365
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	s₃	#coq-IndProp-s3_3a_364
ref	0	≠	#coq-Logic-_3a__3a_type_scope_3a_x__27__3c__3e__27__x
ref	0	[	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
def	0	m	coq-IndProp-m_3a_366
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	s₀	#coq-IndProp-s0_3a_363
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	napp	#coq-IndProp-Pumping_2e_napp
ref	0	m	#coq-IndProp-m_3a_366
ref	0	s₃	#coq-IndProp-s3_3a_364
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₄	#coq-IndProp-s4_3a_365
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	App	#coq-IndProp-App
ref	0	re₁	#coq-IndProp-re1_3a_353
ref	0	re₂	#coq-IndProp-re2_3a_354
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	pumping_constant	#coq-IndProp-Pumping_2e_pumping_constant
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	length	#coq-Poly-length
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	pumping_constant	#coq-IndProp-Pumping_2e_pumping_constant
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	length	#coq-Poly-length
"#

/-- Links of the Coq block `(links := 97)`. -/
def b97 : String := r#"
def	0	weak_pumping_union_l	coq-IndProp-Pumping_2e_weak_pumping_union_l
def	0	T	coq-IndProp-T_3a_367
def	0	s₁	coq-IndProp-s1_3a_368
ref	0	list	#coq-Poly-list
ref	0	T	#coq-IndProp-T_3a_367
def	0	re₁	coq-IndProp-re1_3a_369
def	0	re₂	coq-IndProp-re2_3a_370
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-IndProp-T_3a_367
ref	0	s₁	#coq-IndProp-s1_3a_368
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re₁	#coq-IndProp-re1_3a_369
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	pumping_constant	#coq-IndProp-Pumping_2e_pumping_constant
ref	0	re₁	#coq-IndProp-re1_3a_369
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	length	#coq-Poly-length
ref	0	s₁	#coq-IndProp-s1_3a_368
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	s₂	coq-IndProp-s2_3a_371
def	0	s₃	coq-IndProp-s3_3a_372
def	0	s₄	coq-IndProp-s4_3a_373
ref	0	list	#coq-Poly-list
ref	0	T	#coq-IndProp-T_3a_367
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	s₁	#coq-IndProp-s1_3a_368
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	s₂	#coq-IndProp-s2_3a_371
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₃	#coq-IndProp-s3_3a_372
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₄	#coq-IndProp-s4_3a_373
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	s₃	#coq-IndProp-s3_3a_372
ref	0	≠	#coq-Logic-_3a__3a_type_scope_3a_x__27__3c__3e__27__x
ref	0	[	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
def	0	m	coq-IndProp-m_3a_374
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	s₂	#coq-IndProp-s2_3a_371
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	napp	#coq-IndProp-Pumping_2e_napp
ref	0	m	#coq-IndProp-m_3a_374
ref	0	s₃	#coq-IndProp-s3_3a_372
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₄	#coq-IndProp-s4_3a_373
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re₁	#coq-IndProp-re1_3a_369
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	pumping_constant	#coq-IndProp-Pumping_2e_pumping_constant
ref	0	Union	#coq-IndProp-Union
ref	0	re₁	#coq-IndProp-re1_3a_369
ref	0	re₂	#coq-IndProp-re2_3a_370
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	length	#coq-Poly-length
ref	0	s₁	#coq-IndProp-s1_3a_368
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	s₀	coq-IndProp-s0_3a_375
def	0	s₂	coq-IndProp-s2_3a_376
def	0	s₃	coq-IndProp-s3_3a_377
ref	0	list	#coq-Poly-list
ref	0	T	#coq-IndProp-T_3a_367
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	s₁	#coq-IndProp-s1_3a_368
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	s₀	#coq-IndProp-s0_3a_375
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₂	#coq-IndProp-s2_3a_376
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₃	#coq-IndProp-s3_3a_377
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	s₂	#coq-IndProp-s2_3a_376
ref	0	≠	#coq-Logic-_3a__3a_type_scope_3a_x__27__3c__3e__27__x
ref	0	[	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
def	0	m	coq-IndProp-m_3a_378
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	s₀	#coq-IndProp-s0_3a_375
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	napp	#coq-IndProp-Pumping_2e_napp
ref	0	m	#coq-IndProp-m_3a_378
ref	0	s₂	#coq-IndProp-s2_3a_376
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₃	#coq-IndProp-s3_3a_377
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Union	#coq-IndProp-Union
ref	0	re₁	#coq-IndProp-re1_3a_369
ref	0	re₂	#coq-IndProp-re2_3a_370
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	pumping_constant	#coq-IndProp-Pumping_2e_pumping_constant
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	length	#coq-Poly-length
"#

/-- Links of the Coq block `(links := 98)`. -/
def b98 : String := r#"
def	0	weak_pumping_union_r	coq-IndProp-Pumping_2e_weak_pumping_union_r
def	0	T	coq-IndProp-T_3a_379
def	0	s₂	coq-IndProp-s2_3a_380
ref	0	list	#coq-Poly-list
ref	0	T	#coq-IndProp-T_3a_379
def	0	re₁	coq-IndProp-re1_3a_381
def	0	re₂	coq-IndProp-re2_3a_382
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-IndProp-T_3a_379
ref	0	s₂	#coq-IndProp-s2_3a_380
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re₂	#coq-IndProp-re2_3a_382
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	pumping_constant	#coq-IndProp-Pumping_2e_pumping_constant
ref	0	re₂	#coq-IndProp-re2_3a_382
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	length	#coq-Poly-length
ref	0	s₂	#coq-IndProp-s2_3a_380
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	s₁	coq-IndProp-s1_3a_383
def	0	s₃	coq-IndProp-s3_3a_384
def	0	s₄	coq-IndProp-s4_3a_385
ref	0	list	#coq-Poly-list
ref	0	T	#coq-IndProp-T_3a_379
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	s₂	#coq-IndProp-s2_3a_380
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	s₁	#coq-IndProp-s1_3a_383
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₃	#coq-IndProp-s3_3a_384
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₄	#coq-IndProp-s4_3a_385
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	s₃	#coq-IndProp-s3_3a_384
ref	0	≠	#coq-Logic-_3a__3a_type_scope_3a_x__27__3c__3e__27__x
ref	0	[	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
def	0	m	coq-IndProp-m_3a_386
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	s₁	#coq-IndProp-s1_3a_383
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	napp	#coq-IndProp-Pumping_2e_napp
ref	0	m	#coq-IndProp-m_3a_386
ref	0	s₃	#coq-IndProp-s3_3a_384
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₄	#coq-IndProp-s4_3a_385
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re₂	#coq-IndProp-re2_3a_382
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	pumping_constant	#coq-IndProp-Pumping_2e_pumping_constant
ref	0	Union	#coq-IndProp-Union
ref	0	re₁	#coq-IndProp-re1_3a_381
ref	0	re₂	#coq-IndProp-re2_3a_382
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	length	#coq-Poly-length
ref	0	s₂	#coq-IndProp-s2_3a_380
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	s₁	coq-IndProp-s1_3a_387
def	0	s₀	coq-IndProp-s0_3a_388
def	0	s₃	coq-IndProp-s3_3a_389
ref	0	list	#coq-Poly-list
ref	0	T	#coq-IndProp-T_3a_379
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	s₂	#coq-IndProp-s2_3a_380
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	s₁	#coq-IndProp-s1_3a_387
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₀	#coq-IndProp-s0_3a_388
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₃	#coq-IndProp-s3_3a_389
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	s₀	#coq-IndProp-s0_3a_388
ref	0	≠	#coq-Logic-_3a__3a_type_scope_3a_x__27__3c__3e__27__x
ref	0	[	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
def	0	m	coq-IndProp-m_3a_390
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	s₁	#coq-IndProp-s1_3a_387
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	napp	#coq-IndProp-Pumping_2e_napp
ref	0	m	#coq-IndProp-m_3a_390
ref	0	s₀	#coq-IndProp-s0_3a_388
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₃	#coq-IndProp-s3_3a_389
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Union	#coq-IndProp-Union
ref	0	re₁	#coq-IndProp-re1_3a_381
ref	0	re₂	#coq-IndProp-re2_3a_382
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
"#

/-- Links of the Coq block `(links := 99)`. -/
def b99 : String := r#"
def	0	weak_pumping_star_zero	coq-IndProp-Pumping_2e_weak_pumping_star_zero
def	0	T	coq-IndProp-T_3a_391
def	0	re	coq-IndProp-re_3a_392
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-IndProp-T_3a_391
ref	0	pumping_constant	#coq-IndProp-Pumping_2e_pumping_constant
ref	0	Star	#coq-IndProp-Star
ref	0	re	#coq-IndProp-re_3a_392
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	length	#coq-Poly-length
ref	0	T	#coq-IndProp-T_3a_391
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	s₁	coq-IndProp-s1_3a_393
def	0	s₂	coq-IndProp-s2_3a_394
def	0	s₃	coq-IndProp-s3_3a_395
ref	0	list	#coq-Poly-list
ref	0	T	#coq-IndProp-T_3a_391
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	[	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	s₁	#coq-IndProp-s1_3a_393
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₂	#coq-IndProp-s2_3a_394
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₃	#coq-IndProp-s3_3a_395
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	s₂	#coq-IndProp-s2_3a_394
ref	0	≠	#coq-Logic-_3a__3a_type_scope_3a_x__27__3c__3e__27__x
ref	0	[	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
def	0	m	coq-IndProp-m_3a_396
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	s₁	#coq-IndProp-s1_3a_393
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	napp	#coq-IndProp-Pumping_2e_napp
ref	0	m	#coq-IndProp-m_3a_396
ref	0	s₂	#coq-IndProp-s2_3a_394
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₃	#coq-IndProp-s3_3a_395
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Star	#coq-IndProp-Star
ref	0	re	#coq-IndProp-re_3a_392
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
"#

/-- Links of the Coq block `(links := 100)`. -/
def b100 : String := r#"
def	0	weak_pumping_star_app	coq-IndProp-Pumping_2e_weak_pumping_star_app
def	0	T	coq-IndProp-T_3a_397
def	0	s₁	coq-IndProp-s1_3a_398
def	0	s₂	coq-IndProp-s2_3a_399
ref	0	list	#coq-Poly-list
ref	0	T	#coq-IndProp-T_3a_397
def	0	re	coq-IndProp-re_3a_400
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-IndProp-T_3a_397
ref	0	s₁	#coq-IndProp-s1_3a_398
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re	#coq-IndProp-re_3a_400
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	s₂	#coq-IndProp-s2_3a_399
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Star	#coq-IndProp-Star
ref	0	re	#coq-IndProp-re_3a_400
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	pumping_constant	#coq-IndProp-Pumping_2e_pumping_constant
ref	0	re	#coq-IndProp-re_3a_400
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	length	#coq-Poly-length
ref	0	s₁	#coq-IndProp-s1_3a_398
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	s₂	coq-IndProp-s2_3a_401
def	0	s₃	coq-IndProp-s3_3a_402
def	0	s₄	coq-IndProp-s4_3a_403
ref	0	list	#coq-Poly-list
ref	0	T	#coq-IndProp-T_3a_397
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	s₁	#coq-IndProp-s1_3a_398
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	s₂	#coq-IndProp-s2_3a_401
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₃	#coq-IndProp-s3_3a_402
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₄	#coq-IndProp-s4_3a_403
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	s₃	#coq-IndProp-s3_3a_402
ref	0	≠	#coq-Logic-_3a__3a_type_scope_3a_x__27__3c__3e__27__x
ref	0	[	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
def	0	m	coq-IndProp-m_3a_404
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	s₂	#coq-IndProp-s2_3a_401
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	napp	#coq-IndProp-Pumping_2e_napp
ref	0	m	#coq-IndProp-m_3a_404
ref	0	s₃	#coq-IndProp-s3_3a_402
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₄	#coq-IndProp-s4_3a_403
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re	#coq-IndProp-re_3a_400
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	pumping_constant	#coq-IndProp-Pumping_2e_pumping_constant
ref	0	Star	#coq-IndProp-Star
ref	0	re	#coq-IndProp-re_3a_400
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	length	#coq-Poly-length
ref	0	s₂	#coq-IndProp-s2_3a_399
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	s₁	coq-IndProp-s1_3a_405
def	0	s₃	coq-IndProp-s3_3a_406
def	0	s₄	coq-IndProp-s4_3a_407
ref	0	list	#coq-Poly-list
ref	0	T	#coq-IndProp-T_3a_397
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	s₂	#coq-IndProp-s2_3a_399
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	s₁	#coq-IndProp-s1_3a_405
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₃	#coq-IndProp-s3_3a_406
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₄	#coq-IndProp-s4_3a_407
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	s₃	#coq-IndProp-s3_3a_406
ref	0	≠	#coq-Logic-_3a__3a_type_scope_3a_x__27__3c__3e__27__x
ref	0	[	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
def	0	m	coq-IndProp-m_3a_408
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	s₁	#coq-IndProp-s1_3a_405
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	napp	#coq-IndProp-Pumping_2e_napp
ref	0	m	#coq-IndProp-m_3a_408
ref	0	s₃	#coq-IndProp-s3_3a_406
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₄	#coq-IndProp-s4_3a_407
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Star	#coq-IndProp-Star
ref	0	re	#coq-IndProp-re_3a_400
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	pumping_constant	#coq-IndProp-Pumping_2e_pumping_constant
ref	0	Star	#coq-IndProp-Star
ref	0	re	#coq-IndProp-re_3a_400
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	length	#coq-Poly-length
ref	0	s₁	#coq-IndProp-s1_3a_398
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₂	#coq-IndProp-s2_3a_399
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	s₀	coq-IndProp-s0_3a_409
def	0	s₃	coq-IndProp-s3_3a_410
def	0	s₄	coq-IndProp-s4_3a_411
ref	0	list	#coq-Poly-list
ref	0	T	#coq-IndProp-T_3a_397
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	s₁	#coq-IndProp-s1_3a_398
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₂	#coq-IndProp-s2_3a_399
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	s₀	#coq-IndProp-s0_3a_409
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₃	#coq-IndProp-s3_3a_410
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₄	#coq-IndProp-s4_3a_411
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	s₃	#coq-IndProp-s3_3a_410
ref	0	≠	#coq-Logic-_3a__3a_type_scope_3a_x__27__3c__3e__27__x
ref	0	[	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
def	0	m	coq-IndProp-m_3a_412
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	s₀	#coq-IndProp-s0_3a_409
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	napp	#coq-IndProp-Pumping_2e_napp
ref	0	m	#coq-IndProp-m_3a_412
ref	0	s₃	#coq-IndProp-s3_3a_410
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₄	#coq-IndProp-s4_3a_411
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Star	#coq-IndProp-Star
ref	0	re	#coq-IndProp-re_3a_400
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	app_length	#coq-Poly-app_length
ref	0	length	#coq-Poly-length
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	length	#coq-Poly-length
ref	0	≠	#coq-Logic-_3a__3a_type_scope_3a_x__27__3c__3e__27__x
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	length	#coq-Poly-length
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	pumping_constant	#coq-IndProp-Pumping_2e_pumping_constant
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	pumping_constant	#coq-IndProp-Pumping_2e_pumping_constant
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	length	#coq-Poly-length
"#

/-- Links of the Coq block `(links := 101)`. -/
def b101 : String := r#"
def	0	weak_pumping	coq-IndProp-Pumping_2e_weak_pumping
def	0	T	coq-IndProp-T_3a_413
def	0	re	coq-IndProp-re_3a_414
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-IndProp-T_3a_413
def	0	s	coq-IndProp-s_3a_415
ref	0	s	#coq-IndProp-s_3a_415
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re	#coq-IndProp-re_3a_414
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	pumping_constant	#coq-IndProp-Pumping_2e_pumping_constant
ref	0	re	#coq-IndProp-re_3a_414
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	length	#coq-Poly-length
ref	0	s	#coq-IndProp-s_3a_415
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	s₁	coq-IndProp-s1_3a_416
def	0	s₂	coq-IndProp-s2_3a_417
def	0	s₃	coq-IndProp-s3_3a_418
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	s	#coq-IndProp-s_3a_415
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	s₁	#coq-IndProp-s1_3a_416
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₂	#coq-IndProp-s2_3a_417
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₃	#coq-IndProp-s3_3a_418
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	s₂	#coq-IndProp-s2_3a_417
ref	0	≠	#coq-Logic-_3a__3a_type_scope_3a_x__27__3c__3e__27__x
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
def	0	m	coq-IndProp-m_3a_419
ref	0	s₁	#coq-IndProp-s1_3a_416
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	napp	#coq-IndProp-Pumping_2e_napp
ref	0	m	#coq-IndProp-m_3a_419
ref	0	s₂	#coq-IndProp-s2_3a_417
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₃	#coq-IndProp-s3_3a_418
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re	#coq-IndProp-re_3a_414
ref	0	weak_pumping_char	#coq-IndProp-Pumping_2e_weak_pumping_char
ref	0	weak_pumping_app	#coq-IndProp-Pumping_2e_weak_pumping_app
ref	0	weak_pumping_union_l	#coq-IndProp-Pumping_2e_weak_pumping_union_l
ref	0	weak_pumping_union_r	#coq-IndProp-Pumping_2e_weak_pumping_union_r
ref	0	weak_pumping_star_zero	#coq-IndProp-Pumping_2e_weak_pumping_star_zero
ref	0	weak_pumping_star_app	#coq-IndProp-Pumping_2e_weak_pumping_star_app
"#

/-- Links of the Coq block `(links := 102)`. -/
def b102 : String := r#"
def	0	pumping	coq-IndProp-Pumping_2e_pumping
def	0	T	coq-IndProp-T_3a_420
def	0	re	coq-IndProp-re_3a_421
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	T	#coq-IndProp-T_3a_420
def	0	s	coq-IndProp-s_3a_422
ref	0	s	#coq-IndProp-s_3a_422
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re	#coq-IndProp-re_3a_421
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	pumping_constant	#coq-IndProp-Pumping_2e_pumping_constant
ref	0	re	#coq-IndProp-re_3a_421
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	length	#coq-Poly-length
ref	0	s	#coq-IndProp-s_3a_422
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	s₁	coq-IndProp-s1_3a_423
def	0	s₂	coq-IndProp-s2_3a_424
def	0	s₃	coq-IndProp-s3_3a_425
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	s	#coq-IndProp-s_3a_422
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	s₁	#coq-IndProp-s1_3a_423
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₂	#coq-IndProp-s2_3a_424
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₃	#coq-IndProp-s3_3a_425
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	s₂	#coq-IndProp-s2_3a_424
ref	0	≠	#coq-Logic-_3a__3a_type_scope_3a_x__27__3c__3e__27__x
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	length	#coq-Poly-length
ref	0	s₁	#coq-IndProp-s1_3a_423
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	length	#coq-Poly-length
ref	0	s₂	#coq-IndProp-s2_3a_424
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	pumping_constant	#coq-IndProp-Pumping_2e_pumping_constant
ref	0	re	#coq-IndProp-re_3a_421
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
def	0	m	coq-IndProp-m_3a_426
ref	0	s₁	#coq-IndProp-s1_3a_423
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	napp	#coq-IndProp-Pumping_2e_napp
ref	0	m	#coq-IndProp-m_3a_426
ref	0	s₂	#coq-IndProp-s2_3a_424
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₃	#coq-IndProp-s3_3a_425
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re	#coq-IndProp-re_3a_421
"#

/-- Links of the Coq block `(links := 103)`. -/
def b103 : String := r#"
ref	0	Pumping	#coq-IndProp-Pumping
"#

/-- Links of the Coq block `(links := 104)`. -/
def b104 : String := r#"
def	0	filter_not_empty_In	coq-IndProp-filter_not_empty_In
def	0	n	coq-IndProp-n_3a_427
def	0	l	coq-IndProp-l_3a_428
ref	0	filter	#coq-Poly-filter
def	0	x	coq-IndProp-x_3a_429
ref	0	n	#coq-IndProp-n_3a_427
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	x	#coq-IndProp-x_3a_429
ref	0	l	#coq-IndProp-l_3a_428
ref	0	≠	#coq-Logic-_3a__3a_type_scope_3a_x__27__3c__3e__27__x
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	In	#coq-Logic-In
ref	0	n	#coq-IndProp-n_3a_427
ref	0	l	#coq-IndProp-l_3a_428
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	eqb_eq	#coq-Logic-eqb_eq
"#

/-- Links of the Coq block `(links := 105)`. -/
def b105 : String := r#"
def	0	reflect	coq-IndProp-reflect
def	0	P	coq-IndProp-P_3a_430
ref	0	bool	#coq-Basics-bool
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	ReflectT	coq-IndProp-ReflectT
def	0	H	coq-IndProp-H_3a_433
ref	0	P	#coq-IndProp-P_3a_430
ref	0	reflect	@IndProp
ref	0	P	#coq-IndProp-P_3a_430
ref	0	true	#coq-Basics-true
def	0	ReflectF	coq-IndProp-ReflectF
def	0	H	coq-IndProp-H_3a_434
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	P	#coq-IndProp-P_3a_430
ref	0	reflect	@IndProp
ref	0	P	#coq-IndProp-P_3a_430
ref	0	false	#coq-Basics-false
"#

/-- Links of the Coq block `(links := 106)`. -/
def b106 : String := r#"
def	0	iff_reflect	coq-IndProp-iff_reflect
def	0	P	coq-IndProp-P_3a_435
def	0	b	coq-IndProp-b_3a_436
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-IndProp-P_3a_435
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	b	#coq-IndProp-b_3a_436
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	reflect	#coq-IndProp-reflect
ref	0	P	#coq-IndProp-P_3a_435
ref	0	b	#coq-IndProp-b_3a_436
ref	0	ReflectT	#coq-IndProp-ReflectT
ref	0	ReflectF	#coq-IndProp-ReflectF
"#

/-- Links of the Coq block `(links := 107)`. -/
def b107 : String := r#"
def	0	reflect_iff	coq-IndProp-reflect_iff
def	0	P	coq-IndProp-P_3a_437
def	0	b	coq-IndProp-b_3a_438
ref	0	reflect	#coq-IndProp-reflect
ref	0	P	#coq-IndProp-P_3a_437
ref	0	b	#coq-IndProp-b_3a_438
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-IndProp-P_3a_437
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	b	#coq-IndProp-b_3a_438
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 108)`. -/
def b108 : String := r#"
def	0	eqb_spec	coq-IndProp-eqb_spec
def	0	n	coq-IndProp-n_3a_439
def	0	m	coq-IndProp-m_3a_440
ref	0	reflect	#coq-IndProp-reflect
ref	0	n	#coq-IndProp-n_3a_439
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-IndProp-m_3a_440
ref	0	n	#coq-IndProp-n_3a_439
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	m	#coq-IndProp-m_3a_440
ref	0	iff_reflect	#coq-IndProp-iff_reflect
ref	0	eqb_eq	#coq-Logic-eqb_eq
"#

/-- Links of the Coq block `(links := 109)`. -/
def b109 : String := r#"
def	0	filter_not_empty_In'	coq-IndProp-filter_not_empty_In_27_
def	0	n	coq-IndProp-n_3a_441
def	0	l	coq-IndProp-l_3a_442
ref	0	filter	#coq-Poly-filter
def	0	x	coq-IndProp-x_3a_443
ref	0	n	#coq-IndProp-n_3a_441
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	x	#coq-IndProp-x_3a_443
ref	0	l	#coq-IndProp-l_3a_442
ref	0	≠	#coq-Logic-_3a__3a_type_scope_3a_x__27__3c__3e__27__x
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	In	#coq-Logic-In
ref	0	n	#coq-IndProp-n_3a_441
ref	0	l	#coq-IndProp-l_3a_442
ref	0	eqb_spec	#coq-IndProp-eqb_spec
"#

/-- Links of the Coq block `(links := 110)`. -/
def b110 : String := r#"
def	0	count	coq-IndProp-count
def	0	n	coq-IndProp-n_3a_444
def	0	l	coq-IndProp-l_3a_445
ref	0	l	#coq-IndProp-l_3a_445
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-IndProp-n_3a_444
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	count	@IndProp
ref	0	n	#coq-IndProp-n_3a_444
def	0	eqb_spec_practice	coq-IndProp-eqb_spec_practice
def	0	n	coq-IndProp-n_3a_448
def	0	l	coq-IndProp-l_3a_449
ref	0	count	#coq-IndProp-count
ref	0	n	#coq-IndProp-n_3a_448
ref	0	l	#coq-IndProp-l_3a_449
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	~(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	In	#coq-Logic-In
ref	0	n	#coq-IndProp-n_3a_448
ref	0	l	#coq-IndProp-l_3a_449
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
"#

/-- Links of the Coq block `(links := 111)`. -/
def b111 : String := r#"
def	0	nostutter	coq-IndProp-nostutter
def	0	X	coq-IndProp-X_3a_450
ref	0	list	#coq-Poly-list
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 112)`. -/
def b112 : String := r#"
def	0	test_nostutter_1	coq-IndProp-test_nostutter_1
ref	0	nostutter	#coq-IndProp-nostutter
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
def	0	test_nostutter_2	coq-IndProp-test_nostutter_2
ref	0	nostutter	#coq-IndProp-nostutter
ref	0	nil	#coq-Poly-nil
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
def	0	test_nostutter_3	coq-IndProp-test_nostutter_3
ref	0	nostutter	#coq-IndProp-nostutter
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
def	0	test_nostutter_4	coq-IndProp-test_nostutter_4
ref	0	not	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#not
ref	0	nostutter	#coq-IndProp-nostutter
ref	0	[	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	;	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
ref	0	]	#coq-Poly-fa57d319973f6d58544a8887d0d48ea6
def	0	manual_grade_for_nostutter	coq-IndProp-manual_grade_for_nostutter
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 113)`. -/
def b113 : String := r#"
def	0	merge	coq-IndProp-merge
def	0	X	coq-IndProp-X_3a_453
ref	0	list	#coq-Poly-list
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	list	#coq-Poly-list
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	list	#coq-Poly-list
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	merge_filter	coq-IndProp-merge_filter
def	0	X	coq-IndProp-X_3a_456
def	0	test	coq-IndProp-test_3a_457
ref	0	X	#coq-IndProp-X_3a_456
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	bool	#coq-Basics-bool
def	0	l	coq-IndProp-l_3a_458
def	0	l₁	coq-IndProp-l1_3a_459
def	0	l₂	coq-IndProp-l2_3a_460
ref	0	list	#coq-Poly-list
ref	0	X	#coq-IndProp-X_3a_456
ref	0	merge	#coq-IndProp-merge
ref	0	l₁	#coq-IndProp-l1_3a_459
ref	0	l₂	#coq-IndProp-l2_3a_460
ref	0	l	#coq-IndProp-l_3a_458
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	All	#coq-Logic-All
def	0	n	coq-IndProp-n_3a_461
ref	0	test	#coq-IndProp-test_3a_457
ref	0	n	#coq-IndProp-n_3a_461
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
ref	0	l₁	#coq-IndProp-l1_3a_459
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	All	#coq-Logic-All
def	0	n	coq-IndProp-n_3a_462
ref	0	test	#coq-IndProp-test_3a_457
ref	0	n	#coq-IndProp-n_3a_462
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
ref	0	l₂	#coq-IndProp-l2_3a_460
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	filter	#coq-Poly-filter
ref	0	test	#coq-IndProp-test_3a_457
ref	0	l	#coq-IndProp-l_3a_458
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	l₁	#coq-IndProp-l1_3a_459
"#

/-- Links of the Coq block `(links := 114)`. -/
def b114 : String := r#"
def	0	pal	coq-IndProp-pal
def	0	X	coq-IndProp-X_3a_463
ref	0	list	#coq-Poly-list
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	pal_app_rev	coq-IndProp-pal_app_rev
def	0	X	coq-IndProp-X_3a_466
def	0	l	coq-IndProp-l_3a_467
ref	0	list	#coq-Poly-list
ref	0	X	#coq-IndProp-X_3a_466
ref	0	pal	#coq-IndProp-pal
ref	0	l	#coq-IndProp-l_3a_467
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	(	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	rev	#coq-Poly-rev
ref	0	l	#coq-IndProp-l_3a_467
ref	0	)	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
def	0	pal_rev	coq-IndProp-pal_rev
def	0	X	coq-IndProp-X_3a_468
def	0	l	coq-IndProp-l_3a_469
ref	0	list	#coq-Poly-list
ref	0	X	#coq-IndProp-X_3a_468
ref	0	pal	#coq-IndProp-pal
ref	0	l	#coq-IndProp-l_3a_469
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	l	#coq-IndProp-l_3a_469
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	rev	#coq-Poly-rev
ref	0	l	#coq-IndProp-l_3a_469
"#

/-- Links of the Coq block `(links := 115)`. -/
def b115 : String := r#"
def	0	palindrome_converse	coq-IndProp-palindrome_converse
def	0	X	coq-IndProp-X_3a_470
def	0	l	coq-IndProp-l_3a_471
ref	0	list	#coq-Poly-list
ref	0	X	#coq-IndProp-X_3a_470
ref	0	l	#coq-IndProp-l_3a_471
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	rev	#coq-Poly-rev
ref	0	l	#coq-IndProp-l_3a_471
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	pal	#coq-IndProp-pal
ref	0	l	#coq-IndProp-l_3a_471
"#

/-- Links of the Coq block `(links := 116)`. -/
def b116 : String := r#"
def	0	In	coq-IndProp-RecallIn_2e_In
def	0	A	coq-IndProp-A_3a_472
def	0	x	coq-IndProp-x_3a_473
ref	0	A	#coq-IndProp-A_3a_472
def	0	l	coq-IndProp-l_3a_474
ref	0	list	#coq-Poly-list
ref	0	A	#coq-IndProp-A_3a_472
ref	0	l	#coq-IndProp-l_3a_474
ref	0	[]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	x	#coq-IndProp-x_3a_473
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	In	@IndProp
ref	0	A	#coq-IndProp-A_3a_472
ref	0	x	#coq-IndProp-x_3a_473
"#

/-- Links of the Coq block `(links := 117)`. -/
def b117 : String := r#"
def	0	manual_grade_for_NoDup_disjoint_etc	coq-IndProp-manual_grade_for_NoDup_disjoint_etc
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 118)`. -/
def b118 : String := r#"
def	0	in_split	coq-IndProp-in_split
def	0	X	coq-IndProp-X_3a_477
def	0	x	coq-IndProp-x_3a_478
ref	0	X	#coq-IndProp-X_3a_477
def	0	l	coq-IndProp-l_3a_479
ref	0	list	#coq-Poly-list
ref	0	X	#coq-IndProp-X_3a_477
ref	0	In	#coq-Logic-In
ref	0	x	#coq-IndProp-x_3a_478
ref	0	l	#coq-IndProp-l_3a_479
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	l₁	coq-IndProp-l1_3a_480
def	0	l₂	coq-IndProp-l2_3a_481
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	l	#coq-IndProp-l_3a_479
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	l₁	#coq-IndProp-l1_3a_480
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	x	#coq-IndProp-x_3a_478
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	l₂	#coq-IndProp-l2_3a_481
"#

/-- Links of the Coq block `(links := 119)`. -/
def b119 : String := r#"
def	0	repeats	coq-IndProp-repeats
def	0	X	coq-IndProp-X_3a_482
ref	0	list	#coq-Poly-list
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	manual_grade_for_check_repeats	coq-IndProp-manual_grade_for_check_repeats
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	#coq-Poly-11c698c8685bb8ab1cf725545c085ac4
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 120)`. -/
def b120 : String := r#"
def	0	pigeonhole_principle	coq-IndProp-pigeonhole_principle
ref	0	excluded_middle	#coq-Logic-excluded_middle
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	X	coq-IndProp-X_3a_485
def	0	l₁	coq-IndProp-l1_3a_486
def	0	l₂	coq-IndProp-l2_3a_487
ref	0	list	#coq-Poly-list
ref	0	X	#coq-IndProp-X_3a_485
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	x	coq-IndProp-x_3a_488
ref	0	In	#coq-Logic-In
ref	0	x	#coq-IndProp-x_3a_488
ref	0	l₁	#coq-IndProp-l1_3a_486
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	In	#coq-Logic-In
ref	0	x	#coq-IndProp-x_3a_488
ref	0	l₂	#coq-IndProp-l2_3a_487
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	length	#coq-Poly-length
ref	0	l₂	#coq-IndProp-l2_3a_487
ref	0	<	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#::nat_scope:x_'<'_x
ref	0	length	#coq-Poly-length
ref	0	l₁	#coq-IndProp-l1_3a_486
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	repeats	#coq-IndProp-repeats
ref	0	l₁	#coq-IndProp-l1_3a_486
"#

/-- Links of the Coq block `(links := 121)`. -/
def b121 : String := r#"
ref	0	Strings.Ascii	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.Ascii.html#
def	0	string	coq-IndProp-string
ref	0	list	#coq-Poly-list
ref	0	ascii	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.Ascii.html#ascii
"#

/-- Links of the Coq block `(links := 122)`. -/
def b122 : String := r#"
def	0	provable_equiv_true	coq-IndProp-provable_equiv_true
def	0	P	coq-IndProp-P_3a_489
ref	0	P	#coq-IndProp-P_3a_489
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-IndProp-P_3a_489
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	True	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#True
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 123)`. -/
def b123 : String := r#"
def	0	not_equiv_false	coq-IndProp-not_equiv_false
def	0	P	coq-IndProp-P_3a_490
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	P	#coq-IndProp-P_3a_490
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	P	#coq-IndProp-P_3a_490
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
"#

/-- Links of the Coq block `(links := 124)`. -/
def b124 : String := r#"
def	0	null_matches_none	coq-IndProp-null_matches_none
def	0	s	coq-IndProp-s_3a_491
ref	0	string	#coq-IndProp-string
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	s	#coq-IndProp-s_3a_491
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	EmptySet	#coq-IndProp-EmptySet
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	not_equiv_false	#coq-IndProp-not_equiv_false
ref	0	not	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#not
"#

/-- Links of the Coq block `(links := 125)`. -/
def b125 : String := r#"
def	0	empty_matches_eps	coq-IndProp-empty_matches_eps
def	0	s	coq-IndProp-s_3a_492
ref	0	string	#coq-IndProp-string
ref	0	s	#coq-IndProp-s_3a_492
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	EmptyStr	#coq-IndProp-EmptyStr
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	s	#coq-IndProp-s_3a_492
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	MEmpty	#coq-IndProp-MEmpty
"#

/-- Links of the Coq block `(links := 126)`. -/
def b126 : String := r#"
def	0	empty_nomatch_ne	coq-IndProp-empty_nomatch_ne
def	0	a	coq-IndProp-a_3a_493
ref	0	ascii	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.Ascii.html#ascii
def	0	s	coq-IndProp-s_3a_494
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	a	#coq-IndProp-a_3a_493
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	s	#coq-IndProp-s_3a_494
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	EmptyStr	#coq-IndProp-EmptyStr
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	not_equiv_false	#coq-IndProp-not_equiv_false
ref	0	not	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#not
"#

/-- Links of the Coq block `(links := 127)`. -/
def b127 : String := r#"
def	0	char_nomatch_char	coq-IndProp-char_nomatch_char
def	0	a	coq-IndProp-a_3a_495
def	0	b	coq-IndProp-b_3a_496
ref	0	ascii	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.Ascii.html#ascii
def	0	s	coq-IndProp-s_3a_497
ref	0	b	#coq-IndProp-b_3a_496
ref	0	≠	#coq-Logic-_3a__3a_type_scope_3a_x__27__3c__3e__27__x
ref	0	a	#coq-IndProp-a_3a_495
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	b	#coq-IndProp-b_3a_496
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	s	#coq-IndProp-s_3a_497
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Char	#coq-IndProp-Char
ref	0	a	#coq-IndProp-a_3a_495
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	False	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#False
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	not_equiv_false	#coq-IndProp-not_equiv_false
ref	0	not	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#not
"#

/-- Links of the Coq block `(links := 128)`. -/
def b128 : String := r#"
def	0	char_eps_suffix	coq-IndProp-char_eps_suffix
def	0	a	coq-IndProp-a_3a_498
ref	0	ascii	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.Ascii.html#ascii
def	0	s	coq-IndProp-s_3a_499
ref	0	a	#coq-IndProp-a_3a_498
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	s	#coq-IndProp-s_3a_499
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Char	#coq-IndProp-Char
ref	0	a	#coq-IndProp-a_3a_498
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	s	#coq-IndProp-s_3a_499
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	[	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	MChar	#coq-IndProp-MChar
"#

/-- Links of the Coq block `(links := 129)`. -/
def b129 : String := r#"
def	0	app_exists	coq-IndProp-app_exists
def	0	s	coq-IndProp-s_3a_500
ref	0	string	#coq-IndProp-string
def	0	re₀	coq-IndProp-re0_3a_501
def	0	re₁	coq-IndProp-re1_3a_502
ref	0	s	#coq-IndProp-s_3a_500
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	App	#coq-IndProp-App
ref	0	re₀	#coq-IndProp-re0_3a_501
ref	0	re₁	#coq-IndProp-re1_3a_502
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	s₀	coq-IndProp-s0_3a_503
def	0	s₁	coq-IndProp-s1_3a_504
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	s	#coq-IndProp-s_3a_500
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	s₀	#coq-IndProp-s0_3a_503
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₁	#coq-IndProp-s1_3a_504
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	s₀	#coq-IndProp-s0_3a_503
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re₀	#coq-IndProp-re0_3a_501
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	s₁	#coq-IndProp-s1_3a_504
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re₁	#coq-IndProp-re1_3a_502
ref	0	MApp	#coq-IndProp-MApp
"#

/-- Links of the Coq block `(links := 130)`. -/
def b130 : String := r#"
def	0	app_ne	coq-IndProp-app_ne
def	0	a	coq-IndProp-a_3a_505
ref	0	ascii	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.Ascii.html#ascii
def	0	s	coq-IndProp-s_3a_506
def	0	re₀	coq-IndProp-re0_3a_507
def	0	re₁	coq-IndProp-re1_3a_508
ref	0	a	#coq-IndProp-a_3a_505
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	s	#coq-IndProp-s_3a_506
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	(	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	App	#coq-IndProp-App
ref	0	re₀	#coq-IndProp-re0_3a_507
ref	0	re₁	#coq-IndProp-re1_3a_508
ref	0	)	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	[	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re₀	#coq-IndProp-re0_3a_507
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	a	#coq-IndProp-a_3a_505
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	s	#coq-IndProp-s_3a_506
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re₁	#coq-IndProp-re1_3a_508
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	s₀	coq-IndProp-s0_3a_509
def	0	s₁	coq-IndProp-s1_3a_510
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	s	#coq-IndProp-s_3a_506
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	s₀	#coq-IndProp-s0_3a_509
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₁	#coq-IndProp-s1_3a_510
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	a	#coq-IndProp-a_3a_505
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	s₀	#coq-IndProp-s0_3a_509
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re₀	#coq-IndProp-re0_3a_507
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	s₁	#coq-IndProp-s1_3a_510
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re₁	#coq-IndProp-re1_3a_508
"#

/-- Links of the Coq block `(links := 131)`. -/
def b131 : String := r#"
def	0	union_disj	coq-IndProp-union_disj
def	0	s	coq-IndProp-s_3a_511
ref	0	string	#coq-IndProp-string
def	0	re₀	coq-IndProp-re0_3a_512
def	0	re₁	coq-IndProp-re1_3a_513
ref	0	s	#coq-IndProp-s_3a_511
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Union	#coq-IndProp-Union
ref	0	re₀	#coq-IndProp-re0_3a_512
ref	0	re₁	#coq-IndProp-re1_3a_513
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	s	#coq-IndProp-s_3a_511
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re₀	#coq-IndProp-re0_3a_512
ref	0	∨	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#f031fe1957c4a4a8e217aa46af2b4e25
ref	0	s	#coq-IndProp-s_3a_511
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re₁	#coq-IndProp-re1_3a_513
ref	0	MUnionL	#coq-IndProp-MUnionL
ref	0	MUnionR	#coq-IndProp-MUnionR
"#

/-- Links of the Coq block `(links := 132)`. -/
def b132 : String := r#"
def	0	star_ne	coq-IndProp-star_ne
def	0	a	coq-IndProp-a_3a_514
ref	0	ascii	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.Ascii.html#ascii
def	0	s	coq-IndProp-s_3a_515
def	0	re	coq-IndProp-re_3a_516
ref	0	a	#coq-IndProp-a_3a_514
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	s	#coq-IndProp-s_3a_515
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Star	#coq-IndProp-Star
ref	0	re	#coq-IndProp-re_3a_516
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	s₀	coq-IndProp-s0_3a_517
def	0	s₁	coq-IndProp-s1_3a_518
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	s	#coq-IndProp-s_3a_515
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	s₀	#coq-IndProp-s0_3a_517
ref	0	++	#coq-Poly-f03f7a04ef75ff3ac66ca5c23554e52e
ref	0	s₁	#coq-IndProp-s1_3a_518
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	a	#coq-IndProp-a_3a_514
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	s₀	#coq-IndProp-s0_3a_517
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re	#coq-IndProp-re_3a_516
ref	0	∧	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#ba2b0e492d2b4675a0acf3ea92aabadd
ref	0	s₁	#coq-IndProp-s1_3a_518
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	Star	#coq-IndProp-Star
ref	0	re	#coq-IndProp-re_3a_516
"#

/-- Links of the Coq block `(links := 133)`. -/
def b133 : String := r#"
def	0	refl_matches_eps	coq-IndProp-refl_matches_eps
def	0	m	coq-IndProp-m_3a_519
def	0	re	coq-IndProp-re_3a_520
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	ascii	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.Ascii.html#ascii
ref	0	reflect	#coq-IndProp-reflect
ref	0	[	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	]	#coq-Poly-2c60282cbb04e070c60ae01e76f3865a
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re	#coq-IndProp-re_3a_520
ref	0	m	#coq-IndProp-m_3a_519
ref	0	re	#coq-IndProp-re_3a_520
"#

/-- Links of the Coq block `(links := 134)`. -/
def b134 : String := r#"
def	0	match_eps	coq-IndProp-match_eps
def	0	re	coq-IndProp-re_3a_521
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	ascii	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.Ascii.html#ascii
ref	0	bool	#coq-Basics-bool
"#

/-- Links of the Coq block `(links := 135)`. -/
def b135 : String := r#"
def	0	match_eps_refl	coq-IndProp-match_eps_refl
ref	0	refl_matches_eps	#coq-IndProp-refl_matches_eps
ref	0	match_eps	#coq-IndProp-match_eps
"#

/-- Links of the Coq block `(links := 136)`. -/
def b136 : String := r#"
def	0	is_der	coq-IndProp-is_der
def	0	re	coq-IndProp-re_3a_523
def	0	a	coq-IndProp-a_3a_524
ref	0	ascii	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.Ascii.html#ascii
def	0	re'	coq-IndProp-re_27__3a_525
def	0	s	coq-IndProp-s_3a_526
ref	0	a	#coq-IndProp-a_3a_524
ref	0	::	#coq-Poly-_3a__3a__3a_x__27__3a__3a__27__x
ref	0	s	#coq-IndProp-s_3a_526
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re	#coq-IndProp-re_3a_523
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	s	#coq-IndProp-s_3a_526
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re'	#coq-IndProp-re_27__3a_525
"#

/-- Links of the Coq block `(links := 137)`. -/
def b137 : String := r#"
def	0	derives	coq-IndProp-derives
def	0	d	coq-IndProp-d_3a_527
def	0	a	coq-IndProp-a_3a_528
def	0	re	coq-IndProp-re_3a_529
ref	0	is_der	#coq-IndProp-is_der
ref	0	re	#coq-IndProp-re_3a_529
ref	0	a	#coq-IndProp-a_3a_528
ref	0	d	#coq-IndProp-d_3a_527
ref	0	a	#coq-IndProp-a_3a_528
ref	0	re	#coq-IndProp-re_3a_529
"#

/-- Links of the Coq block `(links := 138)`. -/
def b138 : String := r#"
def	0	derive	coq-IndProp-derive
def	0	a	coq-IndProp-a_3a_530
ref	0	ascii	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.Ascii.html#ascii
def	0	re	coq-IndProp-re_3a_531
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	ascii	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.Ascii.html#ascii
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	ascii	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.Ascii.html#ascii
"#

/-- Links of the Coq block `(links := 139)`. -/
def b139 : String := r#"
def	0	c	coq-IndProp-c
ref	0	ascii_of_nat	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.Ascii.html#ascii_of_nat
def	0	d	coq-IndProp-d
ref	0	ascii_of_nat	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.Ascii.html#ascii_of_nat
"#

/-- Links of the Coq block `(links := 140)`. -/
def b140 : String := r#"
def	0	test_der0	coq-IndProp-test_der0
ref	0	match_eps	#coq-IndProp-match_eps
ref	0	derive	#coq-IndProp-derive
ref	0	c	#coq-IndProp-c
ref	0	EmptySet	#coq-IndProp-EmptySet
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
"#

/-- Links of the Coq block `(links := 141)`. -/
def b141 : String := r#"
def	0	test_der1	coq-IndProp-test_der1
ref	0	match_eps	#coq-IndProp-match_eps
ref	0	derive	#coq-IndProp-derive
ref	0	c	#coq-IndProp-c
ref	0	Char	#coq-IndProp-Char
ref	0	c	#coq-IndProp-c
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
"#

/-- Links of the Coq block `(links := 142)`. -/
def b142 : String := r#"
def	0	test_der2	coq-IndProp-test_der2
ref	0	match_eps	#coq-IndProp-match_eps
ref	0	derive	#coq-IndProp-derive
ref	0	c	#coq-IndProp-c
ref	0	Char	#coq-IndProp-Char
ref	0	d	#coq-IndProp-d
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
"#

/-- Links of the Coq block `(links := 143)`. -/
def b143 : String := r#"
def	0	test_der3	coq-IndProp-test_der3
ref	0	match_eps	#coq-IndProp-match_eps
ref	0	derive	#coq-IndProp-derive
ref	0	c	#coq-IndProp-c
ref	0	App	#coq-IndProp-App
ref	0	Char	#coq-IndProp-Char
ref	0	c	#coq-IndProp-c
ref	0	EmptyStr	#coq-IndProp-EmptyStr
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
"#

/-- Links of the Coq block `(links := 144)`. -/
def b144 : String := r#"
def	0	test_der4	coq-IndProp-test_der4
ref	0	match_eps	#coq-IndProp-match_eps
ref	0	derive	#coq-IndProp-derive
ref	0	c	#coq-IndProp-c
ref	0	App	#coq-IndProp-App
ref	0	EmptyStr	#coq-IndProp-EmptyStr
ref	0	Char	#coq-IndProp-Char
ref	0	c	#coq-IndProp-c
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
"#

/-- Links of the Coq block `(links := 145)`. -/
def b145 : String := r#"
def	0	test_der5	coq-IndProp-test_der5
ref	0	match_eps	#coq-IndProp-match_eps
ref	0	derive	#coq-IndProp-derive
ref	0	c	#coq-IndProp-c
ref	0	Star	#coq-IndProp-Star
ref	0	Char	#coq-IndProp-Char
ref	0	c	#coq-IndProp-c
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
"#

/-- Links of the Coq block `(links := 146)`. -/
def b146 : String := r#"
def	0	test_der6	coq-IndProp-test_der6
ref	0	match_eps	#coq-IndProp-match_eps
ref	0	derive	#coq-IndProp-derive
ref	0	d	#coq-IndProp-d
ref	0	derive	#coq-IndProp-derive
ref	0	c	#coq-IndProp-c
ref	0	App	#coq-IndProp-App
ref	0	Char	#coq-IndProp-Char
ref	0	c	#coq-IndProp-c
ref	0	Char	#coq-IndProp-Char
ref	0	d	#coq-IndProp-d
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
"#

/-- Links of the Coq block `(links := 147)`. -/
def b147 : String := r#"
def	0	test_der7	coq-IndProp-test_der7
ref	0	match_eps	#coq-IndProp-match_eps
ref	0	derive	#coq-IndProp-derive
ref	0	d	#coq-IndProp-d
ref	0	derive	#coq-IndProp-derive
ref	0	c	#coq-IndProp-c
ref	0	App	#coq-IndProp-App
ref	0	Char	#coq-IndProp-Char
ref	0	d	#coq-IndProp-d
ref	0	Char	#coq-IndProp-Char
ref	0	c	#coq-IndProp-c
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
"#

/-- Links of the Coq block `(links := 148)`. -/
def b148 : String := r#"
def	0	derive_corr	coq-IndProp-derive_corr
ref	0	derives	#coq-IndProp-derives
ref	0	derive	#coq-IndProp-derive
"#

/-- Links of the Coq block `(links := 149)`. -/
def b149 : String := r#"
def	0	matches_regex	coq-IndProp-matches_regex
def	0	m	coq-IndProp-m_3a_533
def	0	s	coq-IndProp-s_3a_534
ref	0	string	#coq-IndProp-string
def	0	re	coq-IndProp-re_3a_535
ref	0	reflect	#coq-IndProp-reflect
ref	0	s	#coq-IndProp-s_3a_534
ref	0	=~	#coq-IndProp-70ea788eca33f3ac1bb7ed2e8169c791
ref	0	re	#coq-IndProp-re_3a_535
ref	0	m	#coq-IndProp-m_3a_533
ref	0	s	#coq-IndProp-s_3a_534
ref	0	re	#coq-IndProp-re_3a_535
"#

/-- Links of the Coq block `(links := 150)`. -/
def b150 : String := r#"
def	0	regex_match	coq-IndProp-regex_match
def	0	s	coq-IndProp-s_3a_536
ref	0	string	#coq-IndProp-string
def	0	re	coq-IndProp-re_3a_537
ref	0	reg_exp	#coq-IndProp-reg_exp
ref	0	ascii	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.Ascii.html#ascii
ref	0	bool	#coq-Basics-bool
"#

/-- Links of the Coq block `(links := 151)`. -/
def b151 : String := r#"
def	0	regex_match_correct	coq-IndProp-regex_match_correct
ref	0	matches_regex	#coq-IndProp-matches_regex
ref	0	regex_match	#coq-IndProp-regex_match
"#

end LF.IndProp.CoqLinks

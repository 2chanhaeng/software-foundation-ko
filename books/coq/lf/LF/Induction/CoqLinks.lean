/-!
The identifier links of the Coq blocks of `LF.Induction`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace LF.Induction.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	Basics	@Basics
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	add_0_r_firsttry	coq-Induction-add_0_r_firsttry
def	0	n	coq-Induction-n_3a_1
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Induction-n_3a_1
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Induction-n_3a_1
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	add_0_r_secondtry	coq-Induction-add_0_r_secondtry
def	0	n	coq-Induction-n_3a_2
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Induction-n_3a_2
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Induction-n_3a_2
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	add_0_r	coq-Induction-add_0_r
def	0	n	coq-Induction-n_3a_3
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Induction-n_3a_3
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Induction-n_3a_3
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	minus_n_n	coq-Induction-minus_n_n
def	0	n	coq-Induction-n_3a_4
ref	0	minus	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#minus
ref	0	n	#coq-Induction-n_3a_4
ref	0	n	#coq-Induction-n_3a_4
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	mul_0_r	coq-Induction-mul_0_r
def	0	n	coq-Induction-n_3a_5
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Induction-n_3a_5
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	plus_n_Sm	coq-Induction-plus_n_Sm
def	0	n	coq-Induction-n_3a_6
def	0	m	coq-Induction-m_3a_7
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-Induction-n_3a_6
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-Induction-m_3a_7
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Induction-n_3a_6
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	m	#coq-Induction-m_3a_7
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
def	0	add_comm	coq-Induction-add_comm
def	0	n	coq-Induction-n_3a_8
def	0	m	coq-Induction-m_3a_9
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Induction-n_3a_8
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-Induction-m_3a_9
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Induction-m_3a_9
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-Induction-n_3a_8
def	0	add_assoc	coq-Induction-add_assoc
def	0	n	coq-Induction-n_3a_10
def	0	m	coq-Induction-m_3a_11
def	0	p	coq-Induction-p_3a_12
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Induction-n_3a_10
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-Induction-m_3a_11
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	p	#coq-Induction-p_3a_12
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-Induction-n_3a_10
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-Induction-m_3a_11
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	p	#coq-Induction-p_3a_12
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	double	coq-Induction-double
def	0	n	coq-Induction-n_3a_13
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Induction-n_3a_13
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	double	@Induction
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	double_plus	coq-Induction-double_plus
def	0	n	coq-Induction-n_3a_16
ref	0	double	#coq-Induction-double
ref	0	n	#coq-Induction-n_3a_16
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Induction-n_3a_16
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-Induction-n_3a_16
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	eqb_refl	coq-Induction-eqb_refl
def	0	n	coq-Induction-n_3a_17
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Induction-n_3a_17
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	n	#coq-Induction-n_3a_17
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	even_S	coq-Induction-even_S
def	0	n	coq-Induction-n_3a_18
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	even	#coq-Basics-even
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-Induction-n_3a_18
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	negb	#coq-Basics-negb
ref	0	even	#coq-Basics-even
ref	0	n	#coq-Induction-n_3a_18
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	mult_0_plus'	coq-Induction-mult_0_plus_27_
def	0	n	coq-Induction-n_3a_19
def	0	m	coq-Induction-m_3a_20
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	n	#coq-Induction-n_3a_19
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	)	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	m	#coq-Induction-m_3a_20
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Induction-n_3a_19
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	m	#coq-Induction-m_3a_20
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	add_comm	#coq-Induction-add_comm
ref	0	add_comm	#coq-Induction-add_comm
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	plus_rearrange_firsttry	coq-Induction-plus_rearrange_firsttry
def	0	n	coq-Induction-n_3a_21
def	0	m	coq-Induction-m_3a_22
def	0	p	coq-Induction-p_3a_23
def	0	q	coq-Induction-q_3a_24
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-Induction-n_3a_21
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-Induction-m_3a_22
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	p	#coq-Induction-p_3a_23
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	q	#coq-Induction-q_3a_24
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-Induction-m_3a_22
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-Induction-n_3a_21
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	p	#coq-Induction-p_3a_23
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	q	#coq-Induction-q_3a_24
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	add_comm	#coq-Induction-add_comm
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	plus_rearrange	coq-Induction-plus_rearrange
def	0	n	coq-Induction-n_3a_25
def	0	m	coq-Induction-m_3a_26
def	0	p	coq-Induction-p_3a_27
def	0	q	coq-Induction-q_3a_28
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-Induction-n_3a_25
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-Induction-m_3a_26
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	p	#coq-Induction-p_3a_27
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	q	#coq-Induction-q_3a_28
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-Induction-m_3a_26
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-Induction-n_3a_25
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	p	#coq-Induction-p_3a_27
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	q	#coq-Induction-q_3a_28
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	add_comm	#coq-Induction-add_comm
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	add_assoc'	coq-Induction-add_assoc_27_
def	0	n	coq-Induction-n_3a_29
def	0	m	coq-Induction-m_3a_30
def	0	p	coq-Induction-p_3a_31
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Induction-n_3a_29
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-Induction-m_3a_30
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	p	#coq-Induction-p_3a_31
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-Induction-n_3a_29
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-Induction-m_3a_30
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	p	#coq-Induction-p_3a_31
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	add_assoc''	coq-Induction-add_assoc_27__27_
def	0	n	coq-Induction-n_3a_32
def	0	m	coq-Induction-m_3a_33
def	0	p	coq-Induction-p_3a_34
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Induction-n_3a_32
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-Induction-m_3a_33
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	p	#coq-Induction-p_3a_34
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-Induction-n_3a_32
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-Induction-m_3a_33
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	p	#coq-Induction-p_3a_34
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
def	0	manual_grade_for_add_comm_informal	coq-Induction-manual_grade_for_add_comm_informal
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	manual_grade_for_eqb_refl_informal	coq-Induction-manual_grade_for_eqb_refl_informal
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	add_shuffle3	coq-Induction-add_shuffle3
def	0	n	coq-Induction-n_3a_35
def	0	m	coq-Induction-m_3a_36
def	0	p	coq-Induction-p_3a_37
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Induction-n_3a_35
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-Induction-m_3a_36
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	p	#coq-Induction-p_3a_37
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	m	#coq-Induction-m_3a_36
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-Induction-n_3a_35
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	p	#coq-Induction-p_3a_37
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	mul_comm	coq-Induction-mul_comm
def	0	m	coq-Induction-m_3a_38
def	0	n	coq-Induction-n_3a_39
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	m	#coq-Induction-m_3a_38
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	n	#coq-Induction-n_3a_39
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Induction-n_3a_39
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	m	#coq-Induction-m_3a_38
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
def	0	leb_refl	coq-Induction-leb_refl
def	0	n	coq-Induction-n_3a_40
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Induction-n_3a_40
ref	0	<=?	#coq-Basics-0f31f5c1c6b6a21a3a187247222bc9e4
ref	0	n	#coq-Induction-n_3a_40
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
def	0	zero_neqb_S	coq-Induction-zero_neqb_S
def	0	n	coq-Induction-n_3a_41
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	(	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-Induction-n_3a_41
ref	0	)	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
def	0	andb_false_r	coq-Induction-andb_false_r
def	0	b	coq-Induction-b_3a_42
ref	0	bool	#coq-Basics-bool
ref	0	andb	#coq-Basics-andb
ref	0	b	#coq-Induction-b_3a_42
ref	0	false	#coq-Basics-false
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
def	0	S_neqb_0	coq-Induction-S_neqb_0
def	0	n	coq-Induction-n_3a_43
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-Induction-n_3a_43
ref	0	)	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	=?	#coq-Basics-ad2ec4e405f68c46c0a176e3e94ae2e3
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	#coq-Basics-false
def	0	mult_1_l	coq-Induction-mult_1_l
def	0	n	coq-Induction-n_3a_44
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	n	#coq-Induction-n_3a_44
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Induction-n_3a_44
def	0	all3_spec	coq-Induction-all3_spec
def	0	b	coq-Induction-b_3a_45
def	0	c	coq-Induction-c_3a_46
ref	0	bool	#coq-Basics-bool
ref	0	orb	#coq-Basics-orb
ref	0	andb	#coq-Basics-andb
ref	0	b	#coq-Induction-b_3a_45
ref	0	c	#coq-Induction-c_3a_46
ref	0	orb	#coq-Basics-orb
ref	0	negb	#coq-Basics-negb
ref	0	b	#coq-Induction-b_3a_45
ref	0	negb	#coq-Basics-negb
ref	0	c	#coq-Induction-c_3a_46
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	true	#coq-Basics-true
def	0	mult_plus_distr_r	coq-Induction-mult_plus_distr_r
def	0	n	coq-Induction-n_3a_47
def	0	m	coq-Induction-m_3a_48
def	0	p	coq-Induction-p_3a_49
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	(	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	n	#coq-Induction-n_3a_47
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-Induction-m_3a_48
ref	0	)	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	p	#coq-Induction-p_3a_49
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	n	#coq-Induction-n_3a_47
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	p	#coq-Induction-p_3a_49
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	(	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	m	#coq-Induction-m_3a_48
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	p	#coq-Induction-p_3a_49
ref	0	)	#coq-Basics-0dacc1786c5ba797d47dd85006231633
def	0	mult_assoc	coq-Induction-mult_assoc
def	0	n	coq-Induction-n_3a_50
def	0	m	coq-Induction-m_3a_51
def	0	p	coq-Induction-p_3a_52
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	n	#coq-Induction-n_3a_50
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	(	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	m	#coq-Induction-m_3a_51
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	p	#coq-Induction-p_3a_52
ref	0	)	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	(	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	n	#coq-Induction-n_3a_50
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	m	#coq-Induction-m_3a_51
ref	0	)	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	×	#coq-Basics-ea2ff3d561159081cea6fb2e8113cc54
ref	0	p	#coq-Induction-p_3a_52
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	bin	coq-Induction-bin
def	0	Z	coq-Induction-Z
def	0	B₀	coq-Induction-B0
def	0	n	coq-Induction-n_3a_55
ref	0	bin	@Induction
def	0	B₁	coq-Induction-B1
def	0	n	coq-Induction-n_3a_56
ref	0	bin	@Induction
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	incr	coq-Induction-incr
def	0	m	coq-Induction-m_3a_57
ref	0	bin	#coq-Induction-bin
ref	0	bin	#coq-Induction-bin
def	0	bin_to_nat	coq-Induction-bin_to_nat
def	0	m	coq-Induction-m_3a_59
ref	0	bin	#coq-Induction-bin
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	bin_to_nat_pres_incr	coq-Induction-bin_to_nat_pres_incr
def	0	b	coq-Induction-b_3a_61
ref	0	bin	#coq-Induction-bin
ref	0	bin_to_nat	#coq-Induction-bin_to_nat
ref	0	incr	#coq-Induction-incr
ref	0	b	#coq-Induction-b_3a_61
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	+	#coq-Basics-0dacc1786c5ba797d47dd85006231633
ref	0	bin_to_nat	#coq-Induction-bin_to_nat
ref	0	b	#coq-Induction-b_3a_61
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	nat_to_bin	coq-Induction-nat_to_bin
def	0	n	coq-Induction-n_3a_62
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	bin	#coq-Induction-bin
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	nat_bin_nat	coq-Induction-nat_bin_nat
def	0	n	coq-Induction-n_3a_64
ref	0	bin_to_nat	#coq-Induction-bin_to_nat
ref	0	nat_to_bin	#coq-Induction-nat_to_bin
ref	0	n	#coq-Induction-n_3a_64
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Induction-n_3a_64
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
def	0	bin_nat_bin_fails	coq-Induction-bin_nat_bin_fails
def	0	b	coq-Induction-b_3a_65
ref	0	nat_to_bin	#coq-Induction-nat_to_bin
ref	0	bin_to_nat	#coq-Induction-bin_to_nat
ref	0	b	#coq-Induction-b_3a_65
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	b	#coq-Induction-b_3a_65
"#

/-- Links of the Coq block `(links := 27)`. -/
def b27 : String := r#"
def	0	double_incr	coq-Induction-double_incr
def	0	n	coq-Induction-n_3a_66
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	double	#coq-Induction-double
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	n	#coq-Induction-n_3a_66
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	double	#coq-Induction-double
ref	0	n	#coq-Induction-n_3a_66
"#

/-- Links of the Coq block `(links := 28)`. -/
def b28 : String := r#"
def	0	double_bin	coq-Induction-double_bin
def	0	b	coq-Induction-b_3a_67
ref	0	bin	#coq-Induction-bin
ref	0	bin	#coq-Induction-bin
"#

/-- Links of the Coq block `(links := 29)`. -/
def b29 : String := r#"
def	0	double_bin_zero	coq-Induction-double_bin_zero
ref	0	double_bin	#coq-Induction-double_bin
ref	0	Z	#coq-Induction-Z
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Z	#coq-Induction-Z
"#

/-- Links of the Coq block `(links := 30)`. -/
def b30 : String := r#"
def	0	double_incr_bin	coq-Induction-double_incr_bin
def	0	b	coq-Induction-b_3a_68
ref	0	double_bin	#coq-Induction-double_bin
ref	0	incr	#coq-Induction-incr
ref	0	b	#coq-Induction-b_3a_68
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	incr	#coq-Induction-incr
ref	0	incr	#coq-Induction-incr
ref	0	double_bin	#coq-Induction-double_bin
ref	0	b	#coq-Induction-b_3a_68
"#

/-- Links of the Coq block `(links := 31)`. -/
def b31 : String := r#"
def	0	b	coq-Induction-b_3a_69
ref	0	nat_to_bin	#coq-Induction-nat_to_bin
ref	0	bin_to_nat	#coq-Induction-bin_to_nat
ref	0	b	#coq-Induction-b_3a_69
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	b	#coq-Induction-b_3a_69
"#

/-- Links of the Coq block `(links := 32)`. -/
def b32 : String := r#"
def	0	normalize	coq-Induction-normalize
def	0	b	coq-Induction-b_3a_70
ref	0	bin	#coq-Induction-bin
ref	0	bin	#coq-Induction-bin
"#

/-- Links of the Coq block `(links := 33)`. -/
def b33 : String := r#"
def	0	bin_nat_bin	coq-Induction-bin_nat_bin
def	0	b	coq-Induction-b_3a_72
ref	0	nat_to_bin	#coq-Induction-nat_to_bin
ref	0	bin_to_nat	#coq-Induction-bin_to_nat
ref	0	b	#coq-Induction-b_3a_72
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	normalize	#coq-Induction-normalize
ref	0	b	#coq-Induction-b_3a_72
"#

end LF.Induction.CoqLinks

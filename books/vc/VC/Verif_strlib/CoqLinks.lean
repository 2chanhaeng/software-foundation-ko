/-!
The identifier links of the Coq blocks of `VC.Verif_strlib`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace VC.Verif_strlib.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	VC.Preface	@Preface
def	0	CompSpecs	coq-Verif_strlib-CompSpecs
def	0	Vprog	coq-Verif_strlib-Vprog
ref	0	Stdlib.Strings.Ascii	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.Ascii.html#
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	string_to_list_byte	coq-Verif_strlib-string_to_list_byte
def	0	s	coq-Verif_strlib-s_3a_1
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	s	#coq-Verif_strlib-s_3a_1
ref	0	EmptyString	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#EmptyString
ref	0	nil	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nil
ref	0	String	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#String
ref	0	Z.of_N	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.of_N
ref	0	Ascii.N_of_ascii	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.Ascii.html#N_of_ascii
ref	0	::	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#::list_scope:x_'::'_x
ref	0	string_to_list_byte	@Verif_strlib
def	0	Hello	coq-Verif_strlib-Hello
def	0	Hello'	coq-Verif_strlib-Hello_27_
ref	0	string_to_list_byte	#coq-Verif_strlib-string_to_list_byte
ref	0	Hello	#coq-Verif_strlib-Hello
ref	0	string_to_list_byte	#coq-Verif_strlib-string_to_list_byte
ref	0	Hello	#coq-Verif_strlib-Hello
def	0	StringDemo	coq-Verif_strlib-StringDemo
def	0	p	coq-Verif_strlib-StringDemo_2e_p
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
ref	0	p	#coq-Verif_strlib-StringDemo_2e_p
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	1	Vbyte	coq-Verif_strlib-Unnamed_thm
def	0	Vbyte	coq-Verif_strlib-Unnamed_thm0
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
ref	0	Hello'	#coq-Verif_strlib-Hello_27_
ref	0	p	#coq-Verif_strlib-StringDemo_2e_p
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	In	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#In
ref	0	Hello'	#coq-Verif_strlib-Hello_27_
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
ref	0	Hello'	#coq-Verif_strlib-Hello_27_
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	p	#coq-Verif_strlib-StringDemo_2e_p
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
ref	0	Hello'	#coq-Verif_strlib-Hello_27_
ref	0	p	#coq-Verif_strlib-StringDemo_2e_p
ref	0	StringDemo	#coq-Verif_strlib-StringDemo
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	demonstrate_cstring1	coq-Verif_strlib-demonstrate_cstring1
def	0	i	coq-Verif_strlib-i_3a_6
def	0	contents	coq-Verif_strlib-contents_3a_7
def	0	H	coq-Verif_strlib-H_3a_8
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	In	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#In
ref	0	contents	#coq-Verif_strlib-contents_3a_7
def	0	H₀	coq-Verif_strlib-H0_3a_9
ref	0	i	#coq-Verif_strlib-i_3a_6
ref	0	contents	#coq-Verif_strlib-contents_3a_7
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
def	0	H₁	coq-Verif_strlib-H1_3a_10
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	i	#coq-Verif_strlib-i_3a_6
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	Zlength	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.Zcomplements.html#Zlength
ref	0	contents	#coq-Verif_strlib-contents_3a_7
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#bdb3edde5f841a282ce8fc1b00e3d211
ref	0	i	#coq-Verif_strlib-i_3a_6
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	<	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#bdb3edde5f841a282ce8fc1b00e3d211
ref	0	Zlength	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.Zcomplements.html#Zlength
ref	0	contents	#coq-Verif_strlib-contents_3a_7
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
ref	0	<	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'<'_x
ref	0	Zlength	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.Zcomplements.html#Zlength
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	demonstrate_cstring2	coq-Verif_strlib-demonstrate_cstring2
def	0	i	coq-Verif_strlib-i_3a_11
def	0	contents	coq-Verif_strlib-contents_3a_12
def	0	H	coq-Verif_strlib-H_3a_13
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	In	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#In
ref	0	contents	#coq-Verif_strlib-contents_3a_12
def	0	H₀	coq-Verif_strlib-H0_3a_14
ref	0	i	#coq-Verif_strlib-i_3a_11
ref	0	contents	#coq-Verif_strlib-contents_3a_12
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
def	0	H₁	coq-Verif_strlib-H1_3a_15
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	i	#coq-Verif_strlib-i_3a_11
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#6f909ea2391c6073ff1047e870dd64e2
ref	0	Zlength	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.Zcomplements.html#Zlength
ref	0	contents	#coq-Verif_strlib-contents_3a_12
ref	0	i	#coq-Verif_strlib-i_3a_11
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Zlength	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.Zcomplements.html#Zlength
ref	0	contents	#coq-Verif_strlib-contents_3a_12
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	strlen_spec	coq-Verif_strlib-strlen_spec
def	0	sh	coq-Verif_strlib-sh_3a_16
def	0	s	coq-Verif_strlib-s_3a_17
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
def	0	str	coq-Verif_strlib-str_3a_18
ref	0	sh	#coq-Verif_strlib-sh_3a_16
ref	0	str	#coq-Verif_strlib-str_3a_18
ref	0	sh	#coq-Verif_strlib-sh_3a_16
ref	0	s	#coq-Verif_strlib-s_3a_17
ref	0	str	#coq-Verif_strlib-str_3a_18
ref	0	Zlength	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.Zcomplements.html#Zlength
ref	0	s	@Verif_strlib
ref	0	sh	@Verif_strlib
ref	0	s	@Verif_strlib
ref	0	str	@Verif_strlib
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	strcpy_spec	coq-Verif_strlib-strcpy_spec
def	0	wsh	coq-Verif_strlib-wsh_3a_22
def	0	rsh	coq-Verif_strlib-rsh_3a_23
def	0	dest	coq-Verif_strlib-dest_3a_24
def	0	n	coq-Verif_strlib-n_3a_25
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	src	coq-Verif_strlib-src_3a_26
def	0	s	coq-Verif_strlib-s_3a_27
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	wsh	#coq-Verif_strlib-wsh_3a_22
ref	0	rsh	#coq-Verif_strlib-rsh_3a_23
ref	0	Zlength	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.Zcomplements.html#Zlength
ref	0	s	#coq-Verif_strlib-s_3a_27
ref	0	<	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'<'_x
ref	0	n	#coq-Verif_strlib-n_3a_25
ref	0	dest	#coq-Verif_strlib-dest_3a_24
ref	0	src	#coq-Verif_strlib-src_3a_26
ref	0	wsh	#coq-Verif_strlib-wsh_3a_22
ref	0	n	#coq-Verif_strlib-n_3a_25
ref	0	dest	#coq-Verif_strlib-dest_3a_24
ref	0	rsh	#coq-Verif_strlib-rsh_3a_23
ref	0	s	#coq-Verif_strlib-s_3a_27
ref	0	src	#coq-Verif_strlib-src_3a_26
ref	0	dest	@Verif_strlib
ref	0	wsh	@Verif_strlib
ref	0	s	@Verif_strlib
ref	0	n	@Verif_strlib
ref	0	dest	@Verif_strlib
ref	0	rsh	@Verif_strlib
ref	0	s	@Verif_strlib
ref	0	src	@Verif_strlib
"#

/-- Links of the Coq block `(links := 13)`. -/
def b13 : String := r#"
def	0	strcmp_spec	coq-Verif_strlib-strcmp_spec
def	0	sh₁	coq-Verif_strlib-sh1_3a_34
def	0	sh₂	coq-Verif_strlib-sh2_3a_35
def	0	str1	coq-Verif_strlib-str1_3a_36
def	0	s₁	coq-Verif_strlib-s1_3a_37
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
def	0	str2	coq-Verif_strlib-str2_3a_38
def	0	s₂	coq-Verif_strlib-s2_3a_39
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	sh₁	#coq-Verif_strlib-sh1_3a_34
ref	0	sh₂	#coq-Verif_strlib-sh2_3a_35
ref	0	str1	#coq-Verif_strlib-str1_3a_36
ref	0	str2	#coq-Verif_strlib-str2_3a_38
ref	0	sh₁	#coq-Verif_strlib-sh1_3a_34
ref	0	s₁	#coq-Verif_strlib-s1_3a_37
ref	0	str1	#coq-Verif_strlib-str1_3a_36
ref	0	sh₂	#coq-Verif_strlib-sh2_3a_35
ref	0	s₂	#coq-Verif_strlib-s2_3a_39
ref	0	str2	#coq-Verif_strlib-str2_3a_38
def	0	i	coq-Verif_strlib-i_3a_46
ref	0	i	#coq-Verif_strlib-i_3a_46
ref	0	s₁	@Verif_strlib
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	s₂	@Verif_strlib
ref	0	s₁	@Verif_strlib
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	s₂	@Verif_strlib
ref	0	i	#coq-Verif_strlib-i_3a_46
ref	0	sh₁	@Verif_strlib
ref	0	s₁	@Verif_strlib
ref	0	str1	@Verif_strlib
ref	0	sh₂	@Verif_strlib
ref	0	s₂	@Verif_strlib
ref	0	str2	@Verif_strlib
def	0	Gprog	coq-Verif_strlib-Gprog
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	strlen_spec	#coq-Verif_strlib-strlen_spec
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	strcpy_spec	#coq-Verif_strlib-strcpy_spec
ref	0	;	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
ref	0	strcmp_spec	#coq-Verif_strlib-strcmp_spec
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#e76c6291366b599375c28eba0aae94bb
"#

/-- Links of the Coq block `(links := 14)`. -/
def b14 : String := r#"
def	0	body_strlen	coq-Verif_strlib-body_strlen
ref	0	Vprog	#coq-Verif_strlib-Vprog
ref	0	Gprog	#coq-Verif_strlib-Gprog
ref	0	strlen_spec	#coq-Verif_strlib-strlen_spec
"#

/-- Links of the Coq block `(links := 15)`. -/
def b15 : String := r#"
def	0	i	coq-Verif_strlib-i_3a_47
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#bdb3edde5f841a282ce8fc1b00e3d211
ref	0	i	#coq-Verif_strlib-i_3a_47
ref	0	<	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#bdb3edde5f841a282ce8fc1b00e3d211
ref	0	Zlength	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.Zcomplements.html#Zlength
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	i	#coq-Verif_strlib-i_3a_47
ref	0	Zlength	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.Zcomplements.html#Zlength
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
"#

/-- Links of the Coq block `(links := 16)`. -/
def b16 : String := r#"
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	false	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#false
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
def	0	n	coq-Verif_strlib-n_3a_49
ref	0	n	#coq-Verif_strlib-n_3a_49
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	n	#coq-Verif_strlib-n_3a_49
"#

/-- Links of the Coq block `(links := 17)`. -/
def b17 : String := r#"
def	0	strcpy_then_clause	coq-Verif_strlib-strcpy_then_clause
def	0	wsh	coq-Verif_strlib-wsh_3a_51
def	0	dest	coq-Verif_strlib-dest_3a_52
def	0	n	coq-Verif_strlib-n_3a_53
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
def	0	s	coq-Verif_strlib-s_3a_54
ref	0	list	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#list
ref	0	Zlength	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.Zcomplements.html#Zlength
ref	0	s	#coq-Verif_strlib-s_3a_54
ref	0	<	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'<'_x
ref	0	n	#coq-Verif_strlib-n_3a_53
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	In	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#In
ref	0	s	#coq-Verif_strlib-s_3a_54
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	wsh	#coq-Verif_strlib-wsh_3a_51
ref	0	n	#coq-Verif_strlib-n_3a_53
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
ref	0	Zlength	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.Zcomplements.html#Zlength
ref	0	s	#coq-Verif_strlib-s_3a_54
ref	0	s	#coq-Verif_strlib-s_3a_54
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	n	#coq-Verif_strlib-n_3a_53
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	Zlength	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.Zcomplements.html#Zlength
ref	0	s	#coq-Verif_strlib-s_3a_54
ref	0	Zlength	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.Zcomplements.html#Zlength
ref	0	s	#coq-Verif_strlib-s_3a_54
ref	0	s	#coq-Verif_strlib-s_3a_54
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	dest	#coq-Verif_strlib-dest_3a_52
ref	0	wsh	#coq-Verif_strlib-wsh_3a_51
ref	0	n	#coq-Verif_strlib-n_3a_53
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
ref	0	s	#coq-Verif_strlib-s_3a_54
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	n	#coq-Verif_strlib-n_3a_53
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	Zlength	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.Zcomplements.html#Zlength
ref	0	s	#coq-Verif_strlib-s_3a_54
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	dest	#coq-Verif_strlib-dest_3a_52
"#

/-- Links of the Coq block `(links := 18)`. -/
def b18 : String := r#"
def	0	strcpy_else_clause	coq-Verif_strlib-strcpy_else_clause
def	0	wsh	coq-Verif_strlib-wsh_3a_55
def	0	dest	coq-Verif_strlib-dest_3a_56
def	0	n	coq-Verif_strlib-n_3a_57
def	0	s	coq-Verif_strlib-s_3a_58
def	0	i	coq-Verif_strlib-i_3a_59
ref	0	Zlength	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.Zcomplements.html#Zlength
ref	0	s	#coq-Verif_strlib-s_3a_58
ref	0	<	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'<'_x
ref	0	n	#coq-Verif_strlib-n_3a_57
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	¬	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#63a68285c81db8f9bc456233bb9ed181
ref	0	In	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#In
ref	0	s	#coq-Verif_strlib-s_3a_58
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#bdb3edde5f841a282ce8fc1b00e3d211
ref	0	i	#coq-Verif_strlib-i_3a_59
ref	0	<	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#bdb3edde5f841a282ce8fc1b00e3d211
ref	0	Zlength	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.Zcomplements.html#Zlength
ref	0	s	#coq-Verif_strlib-s_3a_58
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	i	#coq-Verif_strlib-i_3a_59
ref	0	s	#coq-Verif_strlib-s_3a_58
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	≠	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<>'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	wsh	#coq-Verif_strlib-wsh_3a_55
ref	0	n	#coq-Verif_strlib-n_3a_57
ref	0	i	#coq-Verif_strlib-i_3a_59
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
ref	0	i	#coq-Verif_strlib-i_3a_59
ref	0	s	#coq-Verif_strlib-s_3a_58
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	n	#coq-Verif_strlib-n_3a_57
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	i	#coq-Verif_strlib-i_3a_59
ref	0	i	#coq-Verif_strlib-i_3a_59
ref	0	s	#coq-Verif_strlib-s_3a_58
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	dest	#coq-Verif_strlib-dest_3a_56
ref	0	wsh	#coq-Verif_strlib-wsh_3a_55
ref	0	n	#coq-Verif_strlib-n_3a_57
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
ref	0	i	#coq-Verif_strlib-i_3a_59
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	s	#coq-Verif_strlib-s_3a_58
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	n	#coq-Verif_strlib-n_3a_57
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	(	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	i	#coq-Verif_strlib-i_3a_59
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	dest	#coq-Verif_strlib-dest_3a_56
"#

/-- Links of the Coq block `(links := 19)`. -/
def b19 : String := r#"
def	0	data_at_Vundef_example	coq-Verif_strlib-data_at_Vundef_example
def	0	i	coq-Verif_strlib-i_3a_60
def	0	n	coq-Verif_strlib-n_3a_61
def	0	sh	coq-Verif_strlib-sh_3a_62
def	0	p	coq-Verif_strlib-p_3a_63
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#bdb3edde5f841a282ce8fc1b00e3d211
ref	0	i	#coq-Verif_strlib-i_3a_60
ref	0	<	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#bdb3edde5f841a282ce8fc1b00e3d211
ref	0	n	#coq-Verif_strlib-n_3a_61
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	sh	#coq-Verif_strlib-sh_3a_62
ref	0	n	#coq-Verif_strlib-n_3a_61
ref	0	i	#coq-Verif_strlib-i_3a_60
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	n	#coq-Verif_strlib-n_3a_61
ref	0	-(	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	i	#coq-Verif_strlib-i_3a_60
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	p	#coq-Verif_strlib-p_3a_63
ref	0	sh	#coq-Verif_strlib-sh_3a_62
ref	0	n	#coq-Verif_strlib-n_3a_61
ref	0	i	#coq-Verif_strlib-i_3a_60
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	n	#coq-Verif_strlib-n_3a_61
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	i	#coq-Verif_strlib-i_3a_60
ref	0	p	#coq-Verif_strlib-p_3a_63
"#

/-- Links of the Coq block `(links := 20)`. -/
def b20 : String := r#"
ref	1	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	-(	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	app_assoc	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#app_assoc
"#

/-- Links of the Coq block `(links := 21)`. -/
def b21 : String := r#"
def	0	i	coq-Verif_strlib-i_3a_64
def	0	n	coq-Verif_strlib-n_3a_65
def	0	sh	coq-Verif_strlib-sh_3a_66
def	0	p	coq-Verif_strlib-p_3a_67
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#bdb3edde5f841a282ce8fc1b00e3d211
ref	0	i	#coq-Verif_strlib-i_3a_64
ref	0	<	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#bdb3edde5f841a282ce8fc1b00e3d211
ref	0	n	#coq-Verif_strlib-n_3a_65
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	sh	#coq-Verif_strlib-sh_3a_66
ref	0	n	#coq-Verif_strlib-n_3a_65
ref	0	i	#coq-Verif_strlib-i_3a_64
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	n	#coq-Verif_strlib-n_3a_65
ref	0	-(	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	i	#coq-Verif_strlib-i_3a_64
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	p	#coq-Verif_strlib-p_3a_67
ref	0	sh	#coq-Verif_strlib-sh_3a_66
ref	0	n	#coq-Verif_strlib-n_3a_65
ref	0	i	#coq-Verif_strlib-i_3a_64
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	n	#coq-Verif_strlib-n_3a_65
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	i	#coq-Verif_strlib-i_3a_64
ref	0	p	#coq-Verif_strlib-p_3a_67
ref	1	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	(	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	-(	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	)	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	)	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	app_assoc	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#app_assoc
"#

/-- Links of the Coq block `(links := 22)`. -/
def b22 : String := r#"
def	0	cancel_example	coq-Verif_strlib-cancel_example
def	0	sh	coq-Verif_strlib-sh_3a_68
def	0	i	coq-Verif_strlib-i_3a_69
def	0	j	coq-Verif_strlib-j_3a_70
def	0	p	coq-Verif_strlib-p_3a_71
def	0	q	coq-Verif_strlib-q_3a_72
ref	0	sh	#coq-Verif_strlib-sh_3a_68
ref	0	i	#coq-Verif_strlib-i_3a_69
ref	0	p	#coq-Verif_strlib-p_3a_71
ref	0	sh	#coq-Verif_strlib-sh_3a_68
ref	0	j	#coq-Verif_strlib-j_3a_70
ref	0	q	#coq-Verif_strlib-q_3a_72
ref	0	sh	#coq-Verif_strlib-sh_3a_68
ref	0	i	#coq-Verif_strlib-i_3a_69
ref	0	p	#coq-Verif_strlib-p_3a_71
ref	0	sh	#coq-Verif_strlib-sh_3a_68
ref	0	q	#coq-Verif_strlib-q_3a_72
"#

/-- Links of the Coq block `(links := 23)`. -/
def b23 : String := r#"
def	0	body_strcpy	coq-Verif_strlib-body_strcpy
ref	0	Vprog	#coq-Verif_strlib-Vprog
ref	0	Gprog	#coq-Verif_strlib-Gprog
ref	0	strcpy_spec	#coq-Verif_strlib-strcpy_spec
"#

/-- Links of the Coq block `(links := 24)`. -/
def b24 : String := r#"
def	0	i	coq-Verif_strlib-i_3a_73
ref	0	Z	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Numbers.BinNums.html#Z
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#bdb3edde5f841a282ce8fc1b00e3d211
ref	0	i	#coq-Verif_strlib-i_3a_73
ref	0	<	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#bdb3edde5f841a282ce8fc1b00e3d211
ref	0	Zlength	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.Zcomplements.html#Zlength
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	i	#coq-Verif_strlib-i_3a_73
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
ref	0	i	#coq-Verif_strlib-i_3a_73
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	-	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#::Z_scope:x_'-'_x
ref	0	i	#coq-Verif_strlib-i_3a_73
ref	0	Zlength	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.Zcomplements.html#Zlength
ref	0	+	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#46584eddd5fdb16176a10a2843177d3a
ref	0	map	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Lists.ListDef.html#map
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
"#

/-- Links of the Coq block `(links := 25)`. -/
def b25 : String := r#"
def	0	stringlit_1_contents	coq-Verif_strlib-stringlit_1_contents
ref	0	Hello'	#coq-Verif_strlib-Hello_27_
ref	0	++	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#bc347c51eaf667706ae54503b26d52c6
ref	0	[	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
ref	0	]	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Lists.List.html#ddd65c2f7ee73ecec433744948d846bb
def	0	example_call_strcpy_spec	coq-Verif_strlib-example_call_strcpy_spec
def	0	gv	coq-Verif_strlib-gv_3a_75
ref	0	gv	#coq-Verif_strlib-gv_3a_75
ref	0	Hello'	#coq-Verif_strlib-Hello_27_
ref	0	gv	#coq-Verif_strlib-gv_3a_75
ref	0	Z.of_N	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.ZArith.BinInt.html#Z.of_N
ref	0	Ascii.N_of_ascii	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.Ascii.html#N_of_ascii
ref	0	Hello'	#coq-Verif_strlib-Hello_27_
ref	0	gv	@Verif_strlib
def	0	body_example_call_strcpy	coq-Verif_strlib-body_example_call_strcpy
ref	0	Vprog	#coq-Verif_strlib-Vprog
ref	0	Gprog	#coq-Verif_strlib-Gprog
ref	0	example_call_strcpy_spec	#coq-Verif_strlib-example_call_strcpy_spec
"#

/-- Links of the Coq block `(links := 26)`. -/
def b26 : String := r#"
def	0	body_strcmp	coq-Verif_strlib-body_strcmp
ref	0	Vprog	#coq-Verif_strlib-Vprog
ref	0	Gprog	#coq-Verif_strlib-Gprog
ref	0	strcmp_spec	#coq-Verif_strlib-strcmp_spec
"#

end VC.Verif_strlib.CoqLinks

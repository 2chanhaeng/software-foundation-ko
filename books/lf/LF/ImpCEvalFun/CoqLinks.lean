/-!
The identifier links of the Coq blocks of `LF.ImpCEvalFun`.

One string per block with `(links := N)`: a line per linked
token, in reading order, as `KIND SKIP TOKEN TARGET` separated by
tabs
(see `SFVerso.CoqLinks`). A block whose code no longer matches its
table fails to build and names the table.
-/

namespace LF.ImpCEvalFun.CoqLinks

/-- Links of the Coq block `(links := 1)`. -/
def b1 : String := r#"
ref	0	Lia	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.micromega.Lia.html#
ref	0	Arith	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.Arith.html#
ref	0	PeanoNat	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#
ref	0	Nat	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.PeanoNat.html#Nat
ref	0	EqNat	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Arith.EqNat.html#
ref	0	Imp	@Imp
ref	0	Maps	@Maps
"#

/-- Links of the Coq block `(links := 2)`. -/
def b2 : String := r#"
def	0	ceval_step1	coq-ImpCEvalFun-ceval_step1
def	0	st	coq-ImpCEvalFun-st_3a_1
ref	0	state	#coq-Imp-state
def	0	c	coq-ImpCEvalFun-c_3a_2
ref	0	com	#coq-Imp-com
ref	0	state	#coq-Imp-state
ref	0	c	#coq-ImpCEvalFun-c_3a_2
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	skip	#coq-Imp-_3a_com_3a_com_scope_3a__27_skip_27_
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	st	#coq-ImpCEvalFun-st_3a_1
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	!->	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	aeval	#coq-Imp-aeval
ref	0	st	#coq-ImpCEvalFun-st_3a_1
ref	0	;	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	st	#coq-ImpCEvalFun-st_3a_1
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	;	#coq-Imp-313afe74ec81f2da17d8e7bca3b042e7
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
def	0	st'	coq-ImpCEvalFun-st_27__3a_5
ref	0	ceval_step1	@ImpCEvalFun
ref	0	st	#coq-ImpCEvalFun-st_3a_1
ref	0	ceval_step1	@ImpCEvalFun
ref	0	st'	#coq-ImpCEvalFun-st_27__3a_5
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	if	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	then	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	else	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	end	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	beval	#coq-Imp-beval
ref	0	st	#coq-ImpCEvalFun-st_3a_1
ref	0	ceval_step1	@ImpCEvalFun
ref	0	st	#coq-ImpCEvalFun-st_3a_1
ref	0	ceval_step1	@ImpCEvalFun
ref	0	st	#coq-ImpCEvalFun-st_3a_1
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	while	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	do	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	end	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	st	#coq-ImpCEvalFun-st_3a_1
"#

/-- Links of the Coq block `(links := 3)`. -/
def b3 : String := r#"
def	0	ceval_step2	coq-ImpCEvalFun-ceval_step2
def	0	st	coq-ImpCEvalFun-st_3a_6
ref	0	state	#coq-Imp-state
def	0	c	coq-ImpCEvalFun-c_3a_7
ref	0	com	#coq-Imp-com
def	0	i	coq-ImpCEvalFun-i_3a_8
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	state	#coq-Imp-state
ref	0	i	#coq-ImpCEvalFun-i_3a_8
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	empty_st	#coq-Imp-empty_st
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	c	#coq-ImpCEvalFun-c_3a_7
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	skip	#coq-Imp-_3a_com_3a_com_scope_3a__27_skip_27_
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	st	#coq-ImpCEvalFun-st_3a_6
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	!->	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	aeval	#coq-Imp-aeval
ref	0	st	#coq-ImpCEvalFun-st_3a_6
ref	0	;	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	st	#coq-ImpCEvalFun-st_3a_6
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	;	#coq-Imp-313afe74ec81f2da17d8e7bca3b042e7
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
def	0	st'	coq-ImpCEvalFun-st_27__3a_12
ref	0	ceval_step2	@ImpCEvalFun
ref	0	st	#coq-ImpCEvalFun-st_3a_6
ref	0	ceval_step2	@ImpCEvalFun
ref	0	st'	#coq-ImpCEvalFun-st_27__3a_12
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	if	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	then	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	else	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	end	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	beval	#coq-Imp-beval
ref	0	st	#coq-ImpCEvalFun-st_3a_6
ref	0	ceval_step2	@ImpCEvalFun
ref	0	st	#coq-ImpCEvalFun-st_3a_6
ref	0	ceval_step2	@ImpCEvalFun
ref	0	st	#coq-ImpCEvalFun-st_3a_6
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	while	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	do	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	end	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	beval	#coq-Imp-beval
ref	0	st	#coq-ImpCEvalFun-st_3a_6
def	0	st'	coq-ImpCEvalFun-st_27__3a_13
ref	0	ceval_step2	@ImpCEvalFun
ref	0	st	#coq-ImpCEvalFun-st_3a_6
ref	0	ceval_step2	@ImpCEvalFun
ref	0	st'	#coq-ImpCEvalFun-st_27__3a_13
ref	0	c	#coq-ImpCEvalFun-c_3a_7
ref	0	st	#coq-ImpCEvalFun-st_3a_6
"#

/-- Links of the Coq block `(links := 4)`. -/
def b4 : String := r#"
def	0	ceval_step3	coq-ImpCEvalFun-ceval_step3
def	0	st	coq-ImpCEvalFun-st_3a_14
ref	0	state	#coq-Imp-state
def	0	c	coq-ImpCEvalFun-c_3a_15
ref	0	com	#coq-Imp-com
def	0	i	coq-ImpCEvalFun-i_3a_16
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	state	#coq-Imp-state
ref	0	i	#coq-ImpCEvalFun-i_3a_16
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	c	#coq-ImpCEvalFun-c_3a_15
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	skip	#coq-Imp-_3a_com_3a_com_scope_3a__27_skip_27_
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	st	#coq-ImpCEvalFun-st_3a_14
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	!->	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	aeval	#coq-Imp-aeval
ref	0	st	#coq-ImpCEvalFun-st_3a_14
ref	0	;	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	st	#coq-ImpCEvalFun-st_3a_14
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	;	#coq-Imp-313afe74ec81f2da17d8e7bca3b042e7
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	ceval_step3	@ImpCEvalFun
ref	0	st	#coq-ImpCEvalFun-st_3a_14
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	ceval_step3	@ImpCEvalFun
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	if	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	then	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	else	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	end	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	beval	#coq-Imp-beval
ref	0	st	#coq-ImpCEvalFun-st_3a_14
ref	0	ceval_step3	@ImpCEvalFun
ref	0	st	#coq-ImpCEvalFun-st_3a_14
ref	0	ceval_step3	@ImpCEvalFun
ref	0	st	#coq-ImpCEvalFun-st_3a_14
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	while	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	do	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	end	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	beval	#coq-Imp-beval
ref	0	st	#coq-ImpCEvalFun-st_3a_14
ref	0	ceval_step3	@ImpCEvalFun
ref	0	st	#coq-ImpCEvalFun-st_3a_14
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	ceval_step3	@ImpCEvalFun
ref	0	c	#coq-ImpCEvalFun-c_3a_15
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	st	#coq-ImpCEvalFun-st_3a_14
"#

/-- Links of the Coq block `(links := 5)`. -/
def b5 : String := r#"
def	0	"	coq-ImpCEvalFun-62477b7afd503535b975999cfb4088ca
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
def	0	ceval_step	coq-ImpCEvalFun-ceval_step
def	0	st	coq-ImpCEvalFun-st_3a_20
ref	0	state	#coq-Imp-state
def	0	c	coq-ImpCEvalFun-c_3a_21
ref	0	com	#coq-Imp-com
def	0	i	coq-ImpCEvalFun-i_3a_22
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	state	#coq-Imp-state
ref	0	i	#coq-ImpCEvalFun-i_3a_22
ref	0	O	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#O
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	S	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#S
ref	0	c	#coq-ImpCEvalFun-c_3a_21
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	skip	#coq-Imp-_3a_com_3a_com_scope_3a__27_skip_27_
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	st	#coq-ImpCEvalFun-st_3a_20
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	!->	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	aeval	#coq-Imp-aeval
ref	0	st	#coq-ImpCEvalFun-st_3a_20
ref	0	;	#coq-Maps-630986d105c0f1782d085b9a306379a7
ref	0	st	#coq-ImpCEvalFun-st_3a_20
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	;	#coq-Imp-313afe74ec81f2da17d8e7bca3b042e7
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	LETOPT	#coq-ImpCEvalFun-62477b7afd503535b975999cfb4088ca
def	0	st'	coq-ImpCEvalFun-st_27__3a_26
ref	0	<==	#coq-ImpCEvalFun-62477b7afd503535b975999cfb4088ca
ref	0	ceval_step	@ImpCEvalFun
ref	0	st	#coq-ImpCEvalFun-st_3a_20
ref	0	IN	#coq-ImpCEvalFun-62477b7afd503535b975999cfb4088ca
ref	0	ceval_step	@ImpCEvalFun
ref	0	st'	#coq-ImpCEvalFun-st_27__3a_26
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	if	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	then	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	else	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	end	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	beval	#coq-Imp-beval
ref	0	st	#coq-ImpCEvalFun-st_3a_20
ref	0	ceval_step	@ImpCEvalFun
ref	0	st	#coq-ImpCEvalFun-st_3a_20
ref	0	ceval_step	@ImpCEvalFun
ref	0	st	#coq-ImpCEvalFun-st_3a_20
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	while	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	do	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	end	#coq-Imp-_3a_com_3a_com_scope_3a__27_while_27__x__27_do_27__x__27_end_27_
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	beval	#coq-Imp-beval
ref	0	st	#coq-ImpCEvalFun-st_3a_20
ref	0	LETOPT	#coq-ImpCEvalFun-62477b7afd503535b975999cfb4088ca
def	0	st'	coq-ImpCEvalFun-st_27__3a_27
ref	0	<==	#coq-ImpCEvalFun-62477b7afd503535b975999cfb4088ca
ref	0	ceval_step	@ImpCEvalFun
ref	0	st	#coq-ImpCEvalFun-st_3a_20
ref	0	IN	#coq-ImpCEvalFun-62477b7afd503535b975999cfb4088ca
ref	0	ceval_step	@ImpCEvalFun
ref	0	st'	#coq-ImpCEvalFun-st_27__3a_27
ref	0	c	#coq-ImpCEvalFun-c_3a_21
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	st	#coq-ImpCEvalFun-st_3a_20
def	0	test_ceval	coq-ImpCEvalFun-test_ceval
def	0	st	coq-ImpCEvalFun-st_3a_28
ref	0	state	#coq-Imp-state
def	0	c	coq-ImpCEvalFun-c_3a_29
ref	0	com	#coq-Imp-com
ref	0	ceval_step	#coq-ImpCEvalFun-ceval_step
ref	0	st	#coq-ImpCEvalFun-st_3a_28
ref	0	c	#coq-ImpCEvalFun-c_3a_29
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	st	#coq-ImpCEvalFun-st_3a_28
ref	0	X	#coq-Imp-X
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	st	#coq-ImpCEvalFun-st_3a_28
ref	0	Y	#coq-Imp-Y
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	st	#coq-ImpCEvalFun-st_3a_28
ref	0	Z	#coq-Imp-Z
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
def	0	example_test_ceval	coq-ImpCEvalFun-example_test_ceval
ref	0	test_ceval	#coq-ImpCEvalFun-test_ceval
ref	0	empty_st	#coq-Imp-empty_st
ref	0	<{	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	X	#coq-Imp-X
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	;	#coq-Imp-313afe74ec81f2da17d8e7bca3b042e7
ref	0	if	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	(	#coq-Imp-580550f3f61a5037a1d7c9e0a8b2f874
ref	0	X	#coq-Imp-X
ref	0	≤	#coq-Imp-d43f15edd52d29ae8e0f90730a25ed5c
ref	0	)	#coq-Imp-580550f3f61a5037a1d7c9e0a8b2f874
ref	0	then	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	Y	#coq-Imp-Y
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	else	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	Z	#coq-Imp-Z
ref	0	:=	#coq-Imp-91e9aa710642047a93142bdf557f1a1b
ref	0	end	#coq-Imp-_3a_com_3a_com_scope_3a__27_if_27__x__27_then_27__x__27_else_27__x__27_end_27_
ref	0	}>	#coq-Imp-23430cd9e427d30c054d4f029e39cb7f
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
"#

/-- Links of the Coq block `(links := 6)`. -/
def b6 : String := r#"
def	0	pup_to_n	coq-ImpCEvalFun-pup_to_n
ref	0	com	#coq-Imp-com
def	0	pup_to_n_1	coq-ImpCEvalFun-pup_to_n_1
ref	0	test_ceval	#coq-ImpCEvalFun-test_ceval
ref	0	X	#coq-Imp-X
ref	0	!->	#coq-Imp-c78e6ed7f05f8146dc2bcb368255bece
ref	0	pup_to_n	#coq-ImpCEvalFun-pup_to_n
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#e6756e10c36f149b18b4a8741ed83079
"#

/-- Links of the Coq block `(links := 7)`. -/
def b7 : String := r#"
def	0	ceval_step__ceval	coq-ImpCEvalFun-ceval_step__ceval
def	0	c	coq-ImpCEvalFun-c_3a_30
def	0	st	coq-ImpCEvalFun-st_3a_31
def	0	st'	coq-ImpCEvalFun-st_27__3a_32
ref	0	(	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	i	coq-ImpCEvalFun-i_3a_33
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	ceval_step	#coq-ImpCEvalFun-ceval_step
ref	0	st	#coq-ImpCEvalFun-st_3a_31
ref	0	c	#coq-ImpCEvalFun-c_3a_30
ref	0	i	#coq-ImpCEvalFun-i_3a_33
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	st'	#coq-ImpCEvalFun-st_27__3a_32
ref	0	)	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-ImpCEvalFun-st_3a_31
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	c	#coq-ImpCEvalFun-c_3a_30
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	st'	#coq-ImpCEvalFun-st_27__3a_32
ref	0	E_Skip	#coq-Imp-E_Skip
ref	0	E_Asgn	#coq-Imp-E_Asgn
ref	0	ceval_step	#coq-ImpCEvalFun-ceval_step
ref	0	E_Seq	#coq-Imp-E_Seq
ref	0	beval	#coq-Imp-beval
ref	0	E_IfTrue	#coq-Imp-E_IfTrue
ref	0	E_IfFalse	#coq-Imp-E_IfFalse
ref	0	beval	#coq-Imp-beval
ref	0	ceval_step	#coq-ImpCEvalFun-ceval_step
ref	0	E_WhileTrue	#coq-Imp-E_WhileTrue
ref	0	E_WhileFalse	#coq-Imp-E_WhileFalse
"#

/-- Links of the Coq block `(links := 8)`. -/
def b8 : String := r#"
def	0	manual_grade_for_ceval_step__ceval_inf	coq-ImpCEvalFun-manual_grade_for_ceval_step__ceval_inf
ref	0	option	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#option
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	0	×	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#11c698c8685bb8ab1cf725545c085ac4
ref	0	string	https://rocq-prover.org/doc/V9.0.0/stdlib//Stdlib.Strings.String.html#string
ref	0	None	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#None
"#

/-- Links of the Coq block `(links := 9)`. -/
def b9 : String := r#"
def	0	ceval_step_more	coq-ImpCEvalFun-ceval_step_more
def	0	i₁	coq-ImpCEvalFun-i1_3a_34
def	0	i₂	coq-ImpCEvalFun-i2_3a_35
def	0	st	coq-ImpCEvalFun-st_3a_36
def	0	st'	coq-ImpCEvalFun-st_27__3a_37
def	0	c	coq-ImpCEvalFun-c_3a_38
ref	0	i₁	#coq-ImpCEvalFun-i1_3a_34
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	i₂	#coq-ImpCEvalFun-i2_3a_35
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ceval_step	#coq-ImpCEvalFun-ceval_step
ref	0	st	#coq-ImpCEvalFun-st_3a_36
ref	0	c	#coq-ImpCEvalFun-c_3a_38
ref	0	i₁	#coq-ImpCEvalFun-i1_3a_34
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	st'	#coq-ImpCEvalFun-st_27__3a_37
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	ceval_step	#coq-ImpCEvalFun-ceval_step
ref	0	st	#coq-ImpCEvalFun-st_3a_36
ref	0	c	#coq-ImpCEvalFun-c_3a_38
ref	0	i₂	#coq-ImpCEvalFun-i2_3a_35
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	st'	#coq-ImpCEvalFun-st_27__3a_37
ref	0	≤	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Peano.html#cb53cf0ee22c036a03b4a9281c68b5a3
ref	0	ceval_step	#coq-ImpCEvalFun-ceval_step
ref	0	beval	#coq-Imp-beval
ref	0	beval	#coq-Imp-beval
ref	0	ceval_step	#coq-ImpCEvalFun-ceval_step
"#

/-- Links of the Coq block `(links := 10)`. -/
def b10 : String := r#"
def	0	ceval__ceval_step	coq-ImpCEvalFun-ceval__ceval_step
def	0	c	coq-ImpCEvalFun-c_3a_39
def	0	st	coq-ImpCEvalFun-st_3a_40
def	0	st'	coq-ImpCEvalFun-st_27__3a_41
ref	0	st	#coq-ImpCEvalFun-st_3a_40
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	c	#coq-ImpCEvalFun-c_3a_39
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	st'	#coq-ImpCEvalFun-st_27__3a_41
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	i	coq-ImpCEvalFun-i_3a_42
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	ceval_step	#coq-ImpCEvalFun-ceval_step
ref	0	st	#coq-ImpCEvalFun-st_3a_40
ref	0	c	#coq-ImpCEvalFun-c_3a_39
ref	0	i	#coq-ImpCEvalFun-i_3a_42
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	st'	#coq-ImpCEvalFun-st_27__3a_41
"#

/-- Links of the Coq block `(links := 11)`. -/
def b11 : String := r#"
def	0	ceval_and_ceval_step_coincide	coq-ImpCEvalFun-ceval_and_ceval_step_coincide
def	0	c	coq-ImpCEvalFun-c_3a_43
def	0	st	coq-ImpCEvalFun-st_3a_44
def	0	st'	coq-ImpCEvalFun-st_27__3a_45
ref	0	st	#coq-ImpCEvalFun-st_3a_44
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	c	#coq-ImpCEvalFun-c_3a_43
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	st'	#coq-ImpCEvalFun-st_27__3a_45
ref	0	↔	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'<->'_x
ref	0	∃	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
def	0	i	coq-ImpCEvalFun-i_3a_46
ref	0	,	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#a883bdd010993579f99d60b3775bcf54
ref	0	ceval_step	#coq-ImpCEvalFun-ceval_step
ref	0	st	#coq-ImpCEvalFun-st_3a_44
ref	0	c	#coq-ImpCEvalFun-c_3a_43
ref	0	i	#coq-ImpCEvalFun-i_3a_46
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	Some	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#Some
ref	0	st'	#coq-ImpCEvalFun-st_27__3a_45
ref	0	ceval__ceval_step	#coq-ImpCEvalFun-ceval__ceval_step
ref	0	ceval_step__ceval	#coq-ImpCEvalFun-ceval_step__ceval
"#

/-- Links of the Coq block `(links := 12)`. -/
def b12 : String := r#"
def	0	ceval_deterministic'	coq-ImpCEvalFun-ceval_deterministic_27_
def	0	c	coq-ImpCEvalFun-c_3a_47
def	0	st	coq-ImpCEvalFun-st_3a_48
def	0	st₁	coq-ImpCEvalFun-st1_3a_49
def	0	st₂	coq-ImpCEvalFun-st2_3a_50
ref	0	st	#coq-ImpCEvalFun-st_3a_48
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	c	#coq-ImpCEvalFun-c_3a_47
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	st₁	#coq-ImpCEvalFun-st1_3a_49
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st	#coq-ImpCEvalFun-st_3a_48
ref	0	=[	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	c	#coq-ImpCEvalFun-c_3a_47
ref	0	]=>	#coq-Imp-6037d1f4787d63984beccd5510872ee9
ref	0	st₂	#coq-ImpCEvalFun-st2_3a_50
ref	0	→	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#::type_scope:x_'->'_x
ref	0	st₁	#coq-ImpCEvalFun-st1_3a_49
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
ref	0	st₂	#coq-ImpCEvalFun-st2_3a_50
ref	0	ceval__ceval_step	#coq-ImpCEvalFun-ceval__ceval_step
ref	0	ceval__ceval_step	#coq-ImpCEvalFun-ceval__ceval_step
ref	0	ceval_step_more	#coq-ImpCEvalFun-ceval_step_more
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
ref	0	ceval_step_more	#coq-ImpCEvalFun-ceval_step_more
ref	0	+	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Nat.html#0dacc1786c5ba797d47dd85006231633
"#

end LF.ImpCEvalFun.CoqLinks

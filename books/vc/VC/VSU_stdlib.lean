import VersoManual
import SFVerso
import VC.VSU_stdlib.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "VSU\\_stdlib: malloc/free/exit의 공리화" =>
%%%
tag := "VSU_stdlib"
file := "VSU_stdlib"
number := false
%%%

```coq (links := 1)
Require Import VST.floyd.proofauto.
Require Import VST.floyd.VSU.
Require Import VC.stdlib.
Require Import VC.Spec_stdlib.

#[export] Instance CompSpecs : compspecs. make_compspecs prog. Defined.
```

공리화된 외부 함수를 위한 VSU도 다른 VSU와 거의 같습니다. 다만 `Definition`과 `Lemma` 대신 `Axiom`을 쓴다는 점이 다릅니다.

이 VSU는 APD를 하나도 임포트하지 않으므로 `Section`이 필요 없습니다.

보통이라면 이 시점에서 `mem_mgr` 술어가 어떻게 구현되는지 보여 주는 `M`을 구성할 것입니다. 하지만 여기서는 그냥 공리로 둡니다.

```coq (links := 2)
Axiom M: MallocFreeAPD.

Axiom make_mem_mgr: ∀ gv, emp |-- mem_mgr M gv.
```

보통이라면 이 시점에서 모듈이 내보내는 각 함수에 대해 `semax_body` 보조정리를 증명할 것입니다. 하지만 여기서는 외부 함수이므로 `body_lemma_of_funspec` 형태를 사용하고, 이를 공리로 적습니다.

```coq (links := 3)
Axiom body_malloc:
 ∀ {Espec: OracleKind} {cs: compspecs} ,
   VST.floyd.library.body_lemma_of_funspec EF_malloc (snd (malloc_spec_sz M)).

Axiom body_free:
 ∀ {Espec: OracleKind} {cs: compspecs} ,
   VST.floyd.library.body_lemma_of_funspec EF_free (snd (free_spec_sz M)).

Axiom body_exit:
 ∀ {Espec: OracleKind},
  VST.floyd.library.body_lemma_of_funspec
    (EF_external "exit" (mksignature (Xint :: nil) Xvoid cc_default))
    (snd (exit_spec)).
```

# 내부 함수
%%%
tag := "VSU_stdlib-lab200"
file := "Internal-functions"
number := false
%%%

내부(내보내지 않는) 함수가 하나 있으므로, 늘 하던 대로 이 함수의 funspec을 작성해야 합니다. 바로 `placeholder`인데, 이것은 `clightgen`이 `malloc`, `free`, `exit`에 대한 외부 선언을 유지하도록 강제하는 것 말고는 아무 쓸모가 없는 함수입니다. 아무도 `placeholder()`를 호출하지 않을 것이므로, 사전 조건이 `False`인 자명한 funspec을 줄 수 있습니다.

```coq (links := 4)
Notation placeholder_spec :=
  (* VST 버그 814를 우회하기 위해 Definition 대신 Notation으로 정의합니다 *)
    (_placeholder, vacuous_funspec (Internal f_placeholder)).
```

# VSU의 구성 요소 정의하기
%%%
tag := "VSU_stdlib-lab201"
file := "Definining-the-pieces-of-a-VSU"
number := false
%%%

이제 늘 하던 방식대로 구성 요소들을 하나로 모을 수 있습니다.

```coq (links := 5)
  Definition MF_ASI: funspecs := MallocFreeASI M.
  Definition MF_imported_specs:funspecs :=  nil.
  Definition MF_internal_specs: funspecs := placeholder_spec::MF_ASI.
  Definition MF_globals: globals → mpred:= Spec_stdlib.mem_mgr M.
  Definition MFVprog : varspecs. mk_varspecs prog. Defined.
  Definition MFGprog: funspecs := MF_imported_specs ++ MF_internal_specs.
```

# 컴포넌트와 VSU 구성하기
%%%
tag := "VSU_stdlib-lab202"
file := "Constructing-the-Component-and-the-VSU"
number := false
%%%

이 보조정리는 아래의 `solve_SF_external` `(body_malloc)`에 필요합니다. 기본 목적은 외부 함수의 사후 조건이 보장하는 반환값이, 그 함수의 C 언어 반환 타입이 정하는 호출 규약과 엄밀하게 호환되도록 하는 것입니다. 보조정리의 구체적인 형태는 아래 solve\_SF\_external의 증명 목표에서 가져온 것입니다.

```coq (links := 6)
Lemma semax_func_cons_malloc_aux {cs: compspecs} (gv: globals)
         (gx : genviron) (ret : option val) n:
 (EX x : val,
  (PROP ( )
   RETURN (x) SEP (mem_mgr M gv;
             if eq_dec x nullval
             then emp
             else malloc_token_sz M Ews n x × memory_block Ews n x))
    (make_ext_rval gx (rettype_of_type (tptr tvoid)) ret)) &&
  !! Builtins0.val_opt_has_rettype ret
     (rettype_of_type (tptr tvoid))
 |-- !! tc_option_val (tptr tvoid) ret.
Proof.
 intros.
 Intros p.
 rewrite <- insert_local.
 rewrite lower_andp.
 apply derives_extract_prop; intro.
 red in H₀; unfold_lift in H₀; destruct H₀.
 destruct ret; try contradiction.
 unfold eval_id in H₀; simpl in H₀. subst v.
 if_tac. rewrite H₀; entailer!.
 renormalize. entailer!.
 simpl. auto.
Qed.

  Definition MF_E : funspecs := MF_ASI.
```

각 VSU에는 자신의 "지역 상태"를 이루는 비공개 전역 변수가 있을 수 있습니다. 이 `VSU_initializer` 보조정리는 그런 변수의 초깃값에 대해 어떻게 추론할지를 계산합니다. 하지만 stdlib.c 모듈에는 전역 변수가 하나도 없으므로, 여기서 `initialize` 보조정리는 꽤 자명합니다. 더 흥미로운 예는 `VSU_stdlib2.v`의 `initialize` 보조정리를 보세요.

```coq (links := 7)
Lemma initialize: VSU_initializer prog MF_globals.
Proof.
InitGPred_tac.
apply make_mem_mgr.
Qed.
```

이제 하위 구성 요소가 모두 준비되었으니 VSU로 묶을 수 있습니다.

```coq (links := 8)
Definition MallocFreeVSU: @VSU NullExtension.Espec
         MF_E MF_imported_specs ltac:(QPprog prog) MF_ASI MF_globals.
  Proof.
  mkVSU prog MF_internal_specs.
    - solve_SF_external (@body_malloc NullExtension.Espec CompSpecs).
       apply (semax_func_cons_malloc_aux gv gx ret n).
    - solve_SF_external (@body_free NullExtension.Espec CompSpecs).
    - solve_SF_external (@body_exit NullExtension.Espec).
    - apply initialize.
Qed.
```

## 다음 장: {ref "VSU_main"}[VSU\_main]
%%%
tag := "VSU_stdlib-lab203"
number := false
%%%

```coq
(* 2026-08-24 10:27 *)
```

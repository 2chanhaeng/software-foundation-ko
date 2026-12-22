import VersoManual
import SFVerso
import VC.VSU_triang.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "VSU\\_triang: Triang 모듈의 VSU 검증" =>
%%%
tag := "VSU_triang"
file := "VSU_triang"
number := false
%%%

이 장에서는 `triang2.c`가 `Spec_triang`의 명세를 구현함을 증명하는 VSU를 구성합니다.

# 임포트
%%%
tag := "VSU_triang-lab193"
file := "Imports"
number := false
%%%

* 표준 모듈인 `floyd.proofauto`와 `floyd.VSU`를 임포트합니다.

* 이 모듈은 `stack2.c`의 함수를 호출하므로 `Spec_stack`을 임포트해야 합니다.

* 이 모듈은 `TriangASI`를 구현하므로, 그것을 정의하는 `Spec_triang`을 임포트해야 합니다.

* 이 모듈은 `MallocFreeAPD`는 사용하지만 `MallocFreeASI`는 (직접) 사용하지 않습니다. 즉, `mem_mgr` 술어는 사용하지만 malloc이나 free 함수는 하나도 호출하지 않습니다. 만약 APD를 ASI와 다른 파일에 정의해 두었다면 그중 한 파일만 임포트하면 되었을 것입니다. 지금 상태에서는 `Spec_stdlib`을 임포트합니다.

* 그리고 C 프로그램 `triang2`를 임포트해야 합니다.

```coq (links := 1)
Require Import VST.floyd.proofauto.
Require Import VST.floyd.VSU.
Require Import VC.Spec_stdlib.
Require Import VC.Spec_stack.
Require Import VC.Spec_triang.
Require Import VC.triang2.
#[export] Instance CompSpecs : compspecs. make_compspecs prog. Defined.
```

# VSU의 매개변수
%%%
tag := "VSU_triang-lab194"
file := "Parameters-for-the-VSU"
number := false
%%%

늘 그렇듯이, 섹션을 만들어 임포트한 APD들로 VSU를 매개변수화합니다.

```coq (links := 2)
Section Triang_VSU.
Variable M: MallocFreeAPD.
Variable STACK: StackAPD.
```

## 연습문제: 별 3개, 표준 (Triang\_private)
%%%
tag := "VSU_triang-lab195"
number := false
%%%

두 비공개 내부 함수의 funspec을 작성하고, 이를 `Triang_private`에 나열하세요. 힌트: {ref "Verif_triang"}[Verif\_triang]에서 복사해 와서 고치되, 필요하면 (`decreasing` 같은) 보조 정의도 함께 가져오세요. 예시로 {ref "VSU_stack"}[VSU\_stack]의 `Stack_private`를 참고하세요.

```coq (links := 3)
Definition push_increasing_spec : ident × funspec
 (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Definition pop_and_add_spec  : ident × funspec
 (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Definition Triang_private : funspecs := [
  (* 여기를 채우세요 *)
  ].
☐
```

```coq (links := 4)
Definition Triang_imports : funspecs := StackASI M STACK.
Definition Triang_internals : funspecs := Triang_private ++ (TriangASI M).
Definition Triang_Gprog : funspecs := Triang_imports ++ Triang_internals.
Definition Triang_Vprog : varspecs. mk_varspecs prog. Defined.
```

## 연습문제: 별 2개, 표준 (body\_push\_increasing)
%%%
tag := "VSU_triang-lab196"
number := false
%%%

push\_increasing에 대한 semax\_body 보조정리를 증명하세요. {ref "Verif_triang"}[Verif\_triang]에 대한 여러분의 해답에서 정의와 보조정리를 복사해 오는 것이 좋을 것입니다.

```coq (links := 5)
Lemma body_push_increasing: semax_body Triang_Vprog Triang_Gprog
                         f_push_increasing push_increasing_spec.
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준 (body\_pop\_and\_add)
%%%
tag := "VSU_triang-lab197"
number := false
%%%

pop\_and\_add에 대한 semax\_body 보조정리를 증명하세요. {ref "Verif_triang"}[Verif\_triang]에 대한 여러분의 해답에서 정의와 보조정리를 복사해 오는 것이 좋을 것입니다.

```coq (links := 6)
Lemma body_pop_and_add: semax_body Triang_Vprog Triang_Gprog f_pop_and_add pop_and_add_spec.
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 표준 (body\_triang)
%%%
tag := "VSU_triang-lab198"
number := false
%%%

triang 함수의 정확성을 증명하세요.

증명이 거의 끝나갈 무렵, 다음과 같은 증명 목표를 만날 수도 있습니다. `stackrep` `STACK` `nil` `st` `|--` `emp`

이 목표가 생기는 이유는 현재 단언은 `...` `SEP(mem_mgr` `M` `gv;` `stackrep` `STACK` `nil` `st)` 인데, triang의 사후 조건에는 `...` `SEP(mem_mgr` `M` `gv)` 만 들어 있기 때문입니다.

이것은 명세와 추상화가 실제로는 서로 들어맞지 않는다는 사실을 보여 주는 증상입니다! 이 문제를 고치는 방법은 세 가지가 있습니다.

* `triang`의 사후 조건을 `...SEP(mem_mgr` `M` `gv;` `TT)`로 고칩니다. 이는 `triang`에 "공간 누수"가 허용된다는 뜻입니다. 즉, `triang`이 무언가를 할당해 놓고 해제하지 않을 수도 있습니다.

* StackAPD의 Rocq 레코드에 필드를 하나 더 추가합니다. `stackrep_nil:` `∀` `st,` `stackrep` `STACK` `[]` `st` `|--` `emp`. 이는 스택의 저수준 표현이 무엇이든 빈 스택은 언제나 메모리를 전혀 사용하지 않는다고 명시하는 것입니다. 우리의 `stack2.c` 구현에서는 이것이 참이지만, 이것이 참이 아닌 다른 스택 구현도 쉽게 떠올릴 수 있습니다. 따라서 이렇게 설계하면 인터페이스의 일반성이 제한됩니다.

* Stack API에 또 다른 함수 `freestack`을 추가합니다. 사전 조건은 `SEP(mem_mgr` `M` `gv;` `stackrep` `STACK` `st)`, 사후 조건은 `SEP(mem_mgr` `M` `gv)` 정도로 하면 될 것입니다. 그런 다음 `triang` 함수의 끝에서 이 함수를 호출합니다.

  이 선택지 중 어느 것이든 소프트웨어 공학의 설계 결정으로서 정당하지만, 요점은 _어떤_ 선택이든 반드시 내려야 한다는 것입니다. 그러지 않으면 이 모듈 묶음(stack, triang)은 검증할 수 없습니다.

  임시방편으로, 다음 공리를 가정하여 body\_triang의 검증을 마칠 수 있습니다.

```coq (links := 7)
Axiom stackrep_nil: ∀ st, stackrep STACK [] st |-- emp.

Lemma body_triang: semax_body Triang_Vprog Triang_Gprog f_triang (triang_spec M).
(* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 8)
Definition TriangVSU: @VSU NullExtension.Espec nil Triang_imports
     ltac:(QPprog prog) (TriangASI M) emp.
Proof.
```

`body_push_increasing` 등을 올바르게 정의했다면 다음이 통할 것입니다.

```coq (links := 9)
(* mkVSU prog Triang_internals.
 + solve_SF_internal body_push_increasing.
   solve_SF_internal body_push_increasing.
 + solve_SF_internal body_pop_and_add.
 + solve_SF_internal body_triang. *)
(* 여기를 채우세요 *) Admitted.

End Triang_VSU.
```

# 다음 장: {ref "VSU_stdlib"}[VSU\_stdlib]
%%%
tag := "VSU_triang-lab199"
file := "Next-Chapter-VSU-stdlib"
number := false
%%%

```coq
(* 2026-08-24 10:27 *)
```

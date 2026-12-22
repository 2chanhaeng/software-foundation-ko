import VersoManual
import SFVerso
import VC.VSU_main2.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "VSU\\_main2: stdlib 대신 stdlib2와 링킹하기" =>
%%%
tag := "VSU_main2"
file := "VSU_main2"
number := false
%%%

이 장에서는 stack/triang 프로그램을 stdlib(malloc/free/exit를 외부 함수로 공리화한 것) 대신 stdlib2(malloc/free/exit를 우리가 내부에서 직접 구현한 것)와 링킹합니다.

두 프로그램은 완전히 똑같은 main.c 프로그램을 사용합니다.

```
#include <stddef.h>
#include "stdlib.h"
#include "stack2.h"
#include "triang2.h"

int main(void) {
  return triang(10);
}
```

유일한 차이는 Makefile에 있을 것입니다. Unix의 `ld` 또는 `cc` 명령이 프로그램들을 stdlib.o 대신 stdlib2.o와 함께 링킹하게 됩니다.

이 장의 Rocq 코드는 {ref "VSU_main"}[VSU\_main]의 코드와 사실상 같습니다. 클라이언트 프로그램(main.c)은 stdlib 모듈의 비공개 데이터 표현 같은 것을 전혀 몰라야 하기 때문입니다. 유일한 차이는 몇몇 곳에 `stdlib` 대신 `stdlib2`라고 적혀 있다는 점뿐입니다.

이에 더해, privatizeExports보다 더 일반적인 메커니즘인 restrictExports라는 새 개념도 보여 줍니다.

# main의 VSU
%%%
tag := "VSU_main2-lab226"
file := "The-VSU-for-main"
number := false
%%%

이 VSU는 늘 쓰는 표준 서두로 시작합니다.

```coq (links := 1)
Require Import VST.floyd.proofauto.
Require Import VST.floyd.VSU.
Require Import VC.main2.
Require VC.stdlib2 VC.stack2 VC.triang2.
Require VC.Spec_stdlib VC.Spec_stack VC.Spec_triang.

Require VC.VSU_stdlib2 VC.VSU_stack VC.VSU_triang.
#[export] Instance Compspecs: compspecs. make_compspecs VC.main2.prog. Defined.

Definition M : Spec_stdlib.MallocFreeAPD := VSU_stdlib2.M.
Definition STACK : Spec_stack.StackAPD := VSU_stack.STACK M.

Time Definition stacktriangVSU1 := ltac:(linkVSUs
         (VSU_stack.StackVSU M) (VSU_triang.TriangVSU M STACK)).
   (* 1.98초에서 6초까지 걸림 *)
```

## VSU의 Exports를 조정하는 또 다른 방법
%%%
tag := "VSU_main2-lab227"
number := false
%%%

{ref "VSU_main"}[VSU\_main]에서 `stacktriangVSU`를 얻으려고 `stacktriangVSU1`의 Exports 리스트를 제한해야 했음을 떠올려 봅시다. 그때는 `privatizeExports`를 사용했습니다. 하지만 때로는 Exports 리스트를 _그에 더해_ 다른 방식으로도 제한하고 싶을 때가 있습니다. funspec\_sub를 사용해 funspec 일부를 약화해서 추상화 수준을 높이는(클라이언트에게 정보를 덜 주는) 것입니다.

이 stack+triang+main 프로그램에서는 그렇게 할 필요가 없지만, 과정을 보여 주기 위해 해 보겠습니다.

```coq
Check restrictExports. (* :  VSU E Imports p Exports GP -> funspecs -> Type *)

Check prove_restrictExports. (*
 : forall (v: VSU ?E ?Imports ?p ?Exports ?GP )
          (Exports': funspecs),
       list_norepet (map fst Exports') ->
       Forall (funspec_sub_in ?Exports) Exports' ->
       restrictExports v Exports'  *)
```

VSU v가 주어졌을 때, `restrictExports` `v` `Exports'`는 Exports 리스트를 Exports'로 바꾼 새 VSU의 타입입니다.

보조정리 `prove_restrictExports`의 내용은 다음과 같습니다.

* Exports'에 중복된 식별자가 하나도 없고,

* Exports'의 모든 (id,fspec')마다 funspec\_sub (fspec,fspec')를 만족하는 (id,fspec)가 Exports에 있다면,

* Exports'를 익스포트 목록으로 갖는 새 VSU가 존재합니다.

이제 이것을 사용해 `stacktriangVSU`를 만들어 보겠습니다.

```coq (links := 2)
Eval simpl in VSU_Exports stacktriangVSU1. (* newstack, push, pop, triang *)

Lemma stacktriangVSU:
   restrictExports stacktriangVSU1
   (Spec_triang.TriangASI M).
Proof.
prove_restrictExports.
```

이 시점에서 우리는 TriangASI에 있는 모든 (id,fspec')에 대해 `funspec_sub`를 증명해야 합니다. 해당하는 것은 `triang_spec` 하나뿐입니다. 그러니 글머리 기호가 붙은 하위 목표도 하나뿐입니다. 그리고 (이번에 restrictExports를 사용할 때는) Exports와 Exports' 사이에서 funspec을 바꾸지 않았으므로, `funspec_sub_refl`로 이를 증명할 수 있습니다.

```coq (links := 3)
- apply funspec_sub_refl.
Qed.

Eval hnf in VSU_Exports stacktriangVSU. (* newstack, push, pop, triang *)
```

funspec\_sub를 사용해 VSU를 조정하고 추상화하는 더 본격적인 사례는 다음을 참고하세요: "Verified Software Units", by Lennart Beringer, ESOP'21.

## restrictExports에 관한 여담 끝
%%%
tag := "VSU_main2-lab228"
number := false
%%%

```coq (links := 4)
Time Definition coreVSU :=
   privatizeExports
   ltac:(linkVSUs stacktriangVSU VSU_stdlib2.MallocFreeVSU)
  [stdlib._malloc; stdlib._free; stdlib._exit] .

Time Definition whole_prog := ltac:(QPlink_progs (QPprog prog) (VSU_prog coreVSU)).
```

`main`의 funspec은 {ref "VSU_main"}[VSU\_main]에서와 똑같습니다.

```coq (links := 5)
Definition main_spec :=
 DECLARE _main
 WITH gv: globals
 PRE [ ] main_pre whole_prog tt gv
 POST[ tint ]
    PROP()
    RETURN (Vint (Int.repr 55))
    SEP(TT).

Definition Vprog: varspecs := QPvarspecs whole_prog.

Definition Main_imports: funspecs := Spec_triang.TriangASI M.
Definition Main_Gprog : funspecs := Main_imports ++ [main_spec].

Lemma body_main: semax_body Vprog Main_Gprog f_main main_spec.
```

{ref "VSU_main"}[VSU\_main]에 있는 `body_main`의 증명과 똑같습니다.

```coq (links := 6)
(* 여기를 채우세요 *) Admitted.

Definition MainComp:  MainCompType nil ltac:(QPprog prog) coreVSU whole_prog (snd main_spec) emp.
Proof.
mkComponent prog.
solve_SF_internal body_main.
Qed.

Lemma WholeComp: WholeCompType coreVSU MainComp.
Proof. proveWholeComponent. Qed.

Lemma WholeProgSafe: WholeProgSafeType WholeComp tt.
Proof. proveWholeProgSafe. Qed.

Eval red in WholeProgSafeType WholeComp tt.

(* 2026-08-24 10:27 *)
```

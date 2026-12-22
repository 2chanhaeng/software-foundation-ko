import VersoManual
import SFVerso
import VC.VSU_stdlib2.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "VSU\\_stdlib2: C로 작성한 malloc/free/exit" =>
%%%
tag := "VSU_stdlib2"
file := "VSU_stdlib2"
number := false
%%%

malloc, free, exit를 외부 함수로 공리화했던 {ref "VSU_stdlib"}[VSU\_stdlib]과 달리, 이 장에서는 이 함수들을 평범한 C 함수로 만들고 그 정확성을 증명합니다. 이 장에서는 모듈 전용인 전역 변수를 다루는 방법을 보여 줍니다.

C 코드에는 `stdlib.h` 인터페이스가 있고, 이를 구현하는 두 가지 대안 `stdlib.c`와 `stdlib2.c`가 있는데, 둘은 서로 꽤 독립적입니다.

증명 쪽에는 명세 `Spec_stdlib.MallocFreeASI`(즉 "malloc-free 추상 명세 인터페이스(Abstract Specification Interface)")가 있고, 증명까지 갖춘 두 가지 대안 구현 `VSU_stdlib.MallocFreeVSU`와 `VSU_stdlib2.MallocFreeVSU`가 있습니다.

이 장에서 만드는 것은 그중 두 번째 VSU입니다.

# C 프로그램
%%%
tag := "VSU_stdlib2-lab210"
file := "The-C-program"
number := false
%%%

다음이 우리의 C 프로그램입니다. 변수 `pool,` `pool_index,` `freelist`는 모듈 안에서 전역이지만, 모듈 전용으로 쓰려는 것이라 모듈의 클라이언트가 직접 조작해서는 안 된다는 점에 주목하세요. 게다가 이 변수들에는 의미 있는 초기 상태를 나타내는 초깃값(`pool_index=0,` `freelist=NULL`, 그리고 암묵적으로 0으로 초기화되는 `pool`)이 있습니다.

```
/* stdlib2.c */
#include <stddef.h>
#include "stdlib.h"

struct cell {struct cell *a, *b, *c, *d;};

#define N 80000

struct cell pool[N];
int pool_index = 0;
struct cell *freelist=NULL;

void *malloc (size_t n) {
  struct cell *p;
  if (n>sizeof(struct cell)) return NULL;
  if (freelist) {
    p = freelist;
    freelist = p->a;
  } else if (pool_index < N) {
    p = pool+pool_index++;
  } else p=NULL;
  return (void* ) p;
}

void free (void *p) {
  struct cell *pp = p;
  if (pp==NULL) return;
  pp->a = freelist;
  freelist=pp;
}

void exit (int n) {
  while (1) ;
}
```

보다시피 malloc은 크기가 0부터 sizeof(struct cell)까지, 즉 최대 네 워드 길이인 블록을 할당할 수 있습니다. 그보다 큰 malloc 요청은 NULL을 반환하는데, 이는 malloc으로서 적법한 동작입니다. 또한 풀의 최대 크기는 N=80000이며, 이를 넘어서면 malloc은 NULL을 반환합니다.

exit() 함수는 무한 루프를 돌기 때문에, 부분 정확성을 다루는 우리의 호어 논리에서 사후 조건 False를 만족합니다.

# 늘 쓰는 상투적인 준비 코드
%%%
tag := "VSU_stdlib2-lab211"
file := "The-normal-boilerplate"
number := false
%%%

```coq (links := 1)
Require Import VST.floyd.proofauto.
Require Import VST.floyd.VSU.
Require Import VC.stdlib2.
Require Import VC.Spec_stdlib.
#[export] Instance CompSpecs : compspecs. make_compspecs stdlib2.prog. Defined.
```

평소처럼 표현 관계를 정의합니다. 먼저 자유 리스트에 대한 것인데, 이는 {ref "VSU_stack"}[VSU\_stack]에서와 거의 같은 그냥 연결 리스트입니다.

```coq (links := 2)
Definition tcell := Tstruct _cell noattr.

Fixpoint freelistrep (n: nat) (p: val) : mpred :=
 match n with
 | S n' ⇒ EX y: val,
        !! malloc_compatible (sizeof tcell) p &&
        data_at Ews tcell (y, (Vundef, (Vundef, Vundef))) p ×
        freelistrep n' y
 | O ⇒ !! (p = nullval) && emp
 end.

Arguments freelistrep n p : simpl never.

Lemma freelistrep_local_prop: ∀ n p,
   freelistrep n p |--  !! (is_pointer_or_null p ∧ (n=0↔p=nullval) ∧ (n>0↔isptr p))%nat.
(* 여기를 채우세요 *) Admitted.
#[export] Hint Resolve freelistrep_local_prop : saturate_local.

Lemma freelistrep_valid_pointer:
  ∀ n p,
   freelistrep n p |-- valid_pointer p.
(* 여기를 채우세요 *) Admitted.
#[export] Hint Resolve freelistrep_valid_pointer : valid_pointer.
☐
```

# malloc\_token
%%%
tag := "VSU_stdlib2-lab212"
file := "malloc-token"
number := false
%%%

사용자가 `p` `=` `malloc(7);`을 실행한다고 해 봅시다. 그러면 `p`는 새로 할당된 7바이트짜리 블록을 가리킵니다. 그렇다면 `malloc_token(p)`는 무엇을 나타낼까요?

* 보통은 `free(p)`가 블록의 크기를 알아낼 방법이 있어야 합니다. 주소 p 바로 앞에 크기를 담은 헤더 워드를 두는 식으로 할 수 있습니다(다른 방법도 있기는 합니다). 보통은 이 헤더 워드가 malloc\_token이 나타내는 것의 일부입니다. 하지만 이 구현에서는 모든 블록의 크기가 같으므로 그런 헤더가 필요 없습니다.

* 메모리 관리자의 자유 리스트에 있는 블록은 모두 크기가 sizeof(tcell)인데, 이는 `sizeof(size_t)=4`일 때 16바이트이고 `sizeof(size_t)=8`일 때 32바이트입니다. `malloc(7)`이 블록을 두 조각으로 나누면, malloc\_token은 두 번째 조각, 즉 블록에서 오프셋 7부터 끝까지의 부분을 나타냅니다. 아래 정의에 나오는 `memory_block`이 바로 그것입니다.

* 또한 malloc\_token에는 주소 `p`에 관한 명제적 사실 세 가지가 들어 있어서, `free()` 함수가 나뉜 블록의 두 부분을 다시 합치는 데 도움을 줍니다.

```coq (links := 3)
Definition malloc_token_sz (sh: share) (n: Z) (p: val) : mpred :=
  !! (field_compatible tcell [] p
      ∧ malloc_compatible (sizeof tcell) p
      ∧ 0 ≤ n ≤ sizeof tcell)
 &&  memory_block Ews (sizeof tcell - n) (offset_val n p).
```

## 연습문제: 별 2개, 표준 (malloc\_token\_properties)
%%%
tag := "VSU_stdlib2-lab213"
number := false
%%%

```coq (links := 4)
Lemma malloc_token_sz_valid_pointer:
    ∀ (sh : share) (sz : Z)  (p : val),
            sz ≤ 0 →
              malloc_token_sz sh sz p |-- valid_pointer p.
(* 여기를 채우세요 *) Admitted.

Lemma  malloc_token_sz_local_facts :
   ∀ (sh : share) (sz : Z) (p : val),
     malloc_token_sz sh sz p |-- !! malloc_compatible sz p.
(* 여기를 채우세요 *) Admitted.
☐
```

다음 세 줄은 불투명한 상수를 정의하는데, 그럼에도 rep\_lia는 이 상수를 펼칠 수 있습니다. VC.pdf의 65장 "Opaque Constants"를 보세요.

```coq (links := 5)
Definition N : Z := proj1_sig (opaque_constant 80000).
Definition N_eq : N=_ := proj2_sig (opaque_constant _).
#[export] Hint Rewrite N_eq : rep_lia.
```

## 여담 (건너뛰어도 됩니다)
%%%
tag := "VSU_stdlib2-lab214"
number := false
%%%

```coq (links := 6)
Module Digression.
```

누군가 소스 프로그램 stdlib2.c를 고쳐서 80000 대신 다른 상수를 넣었다고 해 봅시다. 그러면 검증 스크립트가 알아서 맞춰 바뀌기를 바랄 것입니다. `Definition` `N` `:` `Z` `:=` `...` 줄을 고쳐서 상수를 마법처럼 자동으로 찾아내도록 해 봅시다.

첫 단계는 상수를 찾는 것입니다. CompCert clightgen이 stdlib2.c로부터 만들어 낸 stdlib2.v에서 변수 정의 v\_pool을 찾아볼 수 있습니다. 이제 `gvar_info(v_pool)`에서 숫자 80000이 어디에 나타나는지 보세요.

```coq
Compute gvar_info (stdlib2.v_pool).
  (*   = Tarray
         (Tstruct 57 {| attr_volatile := false; attr_alignas := None |})
         80000
         {| attr_volatile := false; attr_alignas := None |}
     : type *)
```

그 숫자를 자동으로 추출하기는 쉽습니다.

```coq
Compute match gvar_info (stdlib2.v_pool) with Tarray _ n _ ⇒ n | _ ⇒ 0 end.
  (*  = 80000: Z *)
```

다음과 같은 `N`의 정의는 잘 동작하지 않습니다. N이 상수가 아니라 match 식이 되기 때문입니다.

```coq (links := 7)
Definition N' := match gvar_info (stdlib2.v_pool) with Tarray _ n _ ⇒ n | _ ⇒ 0 end.
Print N'. (* N' = match gvar_info v_pool with Tarray _ n _ => n | _ => 0 end *)
```

그러니 대신 다음 Rocq 요령을 씁니다.

```coq (links := 8)
Definition N'' :=
  ltac:(let x := constr:(match gvar_info (stdlib2.v_pool) with
                         | Tarray _ n _ ⇒ n
                         | _ ⇒ 0 end)
        in let x := eval compute in x in exact x).
Print N''. (* N'' = 80000 : Z *)
```

이제 N''은 버리고, 두 가지 요령을 합쳐 봅시다.

* 명시적으로 재작성하지 않는 한 펼쳐지지 않는 상수를 정의하는 `opaque_constant`, 그리고

* 프로그램 자체에서 상수의 값을 추출하는 것.

```coq (links := 9)
Definition N := proj1_sig (opaque_constant
                            (ltac:(let x := constr:(match gvar_info (stdlib2.v_pool) with
                                          Tarray _ n _ ⇒ n | _ ⇒ 0 end)
                                    in let x := eval compute in x in exact x))).
Definition N_eq : N=_ := proj2_sig (opaque_constant _).
#[export] Hint Rewrite N_eq : rep_lia.
Check N_eq. (* : N = 80000 *)

End Digression.
```

## 여담 끝. 건너뛰어서 다행이지 않나요?
%%%
tag := "VSU_stdlib2-lab215"
number := false
%%%

# mem\_mgr APD 정의하기
%%%
tag := "VSU_stdlib2-lab216"
file := "Defining-the-mem-mgr-APD"
number := false
%%%

이 `mem_mgr` 술어는 이 모듈의 전역 상태 변수 `pool`, `pool_index`, `freelist`의 내용을 특징짓는, 클라이언트 관점의 추상 술어입니다.

```coq (links := 10)
Definition mem_mgr (gv: globals) : mpred :=
 EX i: Z, EX p: val, EX frees: nat,
  !! (0 ≤ i ≤ N) &&
  data_at Ews tint (Vint (Int.repr i)) (gv _pool_index) ×
  data_at_ Ews (tarray tcell (N-i))
     (field_address0 (tarray tcell N) [ArraySubsc i]  (gv _pool)) ×
  data_at Ews (tptr tcell) p (gv _freelist) ×
  freelistrep frees p.

Definition M : MallocFreeAPD :=
    Build_MallocFreeAPD mem_mgr malloc_token_sz
           malloc_token_sz_valid_pointer malloc_token_sz_local_facts.
```

# Vprog와 Gprog 구성하기
%%%
tag := "VSU_stdlib2-lab217"
file := "Constructing-Vprog-and-Gprog"
number := false
%%%

```coq (links := 11)
  Definition MF_ASI: funspecs := MallocFreeASI M.
  Definition MF_imported_specs:funspecs :=  nil.
  Definition MF_internal_specs: funspecs := MF_ASI.
  Definition MF_globals gv : mpred:= Spec_stdlib.mem_mgr M gv.
  Definition MFVprog : varspecs. mk_varspecs stdlib2.prog. Defined.
  Definition MFGprog: funspecs := MF_imported_specs ++ MF_internal_specs.
```

## 연습문제: 별 3개, 표준 (stdlib2\_body\_malloc)
%%%
tag := "VSU_stdlib2-lab218"
number := false
%%%

```coq (links := 12)
Lemma body_malloc: semax_body MFVprog MFGprog f_malloc (malloc_spec_sz M).
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 표준 (stdlib2\_body\_free)
%%%
tag := "VSU_stdlib2-lab219"
number := false
%%%

```coq (links := 13)
Lemma body_free: semax_body MFVprog MFGprog f_free (free_spec_sz M).
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준 (stdlib2\_body\_exit)
%%%
tag := "VSU_stdlib2-lab220"
number := false
%%%

```coq (links := 14)
Lemma body_exit: semax_body MFVprog MFGprog f_exit exit_spec.
(* 여기를 채우세요 *) Admitted.
☐
```

# 전역 데이터의 초기화
%%%
tag := "VSU_stdlib2-lab221"
file := "Initializers-for-global-data"
number := false
%%%

```coq
Check @Comp_MkInitPred.
```

각 VSU에는 그 VSU의 "지역 상태"를 이루는 전용 전역 변수가 있을 수 있습니다. VSU의 클라이언트는 이 변수들에 직접 접근해서는 안 되며, 분리 논리에서는 이 변수들 전체를 하나의 추상 술어로 추상화해야 합니다. 이 변수들에는 어떤 추상 상태를 구체적으로 표현하는 초깃값이 있을 수 있으므로, 그 초깃값이 추상 술어의 올바른 상태를 제대로 표현한다는 공리가 VSU 인터페이스에 필요합니다(VSU 구현에서는 이것을 보조정리로 증명합니다).

## 연습문제: 별 2개, 표준 (stdlib2\_initialize)
%%%
tag := "VSU_stdlib2-lab222"
number := false
%%%

```coq (links := 15)
Lemma initialize: VSU_initializer prog MF_globals.
Proof.
InitGPred_tac.
unfold MF_globals.
(* 여기를 채우세요 *) Admitted.
```

## VSU의 구성 요소 정의하기
%%%
tag := "VSU_stdlib2-lab223"
number := false
%%%

이제 평소와 같은 방식으로 구성 요소들을 하나로 합칠 수 있습니다.

# 컴포넌트와 VSU 구성하기
%%%
tag := "VSU_stdlib2-lab224"
file := "Constructing-the-Component-and-the-VSU"
number := false
%%%

```coq (links := 16)
  Definition MF_Externs : funspecs := nil.

Definition MallocFreeVSU: @VSU NullExtension.Espec
         MF_Externs MF_imported_specs ltac:(QPprog prog) MF_ASI MF_globals.
  Proof.
 mkVSU prog MF_internal_specs.
    - solve_SF_internal body_malloc.
    - solve_SF_internal body_free.
    - solve_SF_internal body_exit.
    - apply initialize; auto.
Qed.
```

## 다음 장: {ref "VSU_main2"}[VSU\_main2]
%%%
tag := "VSU_stdlib2-lab225"
number := false
%%%

```coq
(* 2026-08-24 10:27 *)
```

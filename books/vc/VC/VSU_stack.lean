import VersoManual
import SFVerso
import VC.VSU_stack.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "VSU\\_stack: Stack 모듈의 VSU 검증" =>
%%%
tag := "VSU_stack"
file := "VSU_stack"
number := false
%%%

# stack2.c
%%%
tag := "VSU_stack-lab183"
file := "stack2-c"
number := false
%%%

stack2.c 모듈은 stack.c를 조금 고친 것입니다. 내부 함수 surely\_malloc을 사용하는데, ASI 모듈 인터페이스에서 내보내지 않는 지역 함수를 어떻게 다루는지 보여 주려는 것일 뿐입니다.

```
    #include <stddef.h>
    #include "stdlib.h"
    #include "stack2.h"

    struct cons { int value; struct cons *next; };

    struct stack { struct cons *top; };

    void *surely_malloc (size_t n) {
      void *p = malloc(n);
      if (!p) exit(1);
      return p;
    }

    struct stack *newstack(void) {
      struct stack *p;
      p = (struct stack * ) surely_malloc(sizeof (struct stack));
      p->top = NULL;
      return p;
    }

    void push (struct stack *p, int i) {
      struct cons *q;
      q = (struct cons * ) surely_malloc(sizeof (struct cons));
      q->value = i;
      q->next = p->top;
      p->top = q;
    }

    int pop (struct stack *p) {
      struct cons *q;
      int i;
      q = p->top;
      p->top = q->next;
      i = q->value;
      free(q);
      return i;
    }
```

# VSU 구축하기
%%%
tag := "VSU_stack-lab184"
file := "Building-the-VSU"
number := false
%%%

이제 개별 모듈의 구현을 검증할 수 있습니다. 즉, 모듈마다 VSU, 곧 검증된 소프트웨어 단위(Verified Software Unit)를 하나씩 만들어 냅니다.

이 검증들은 저마다 다른 VSU가 아니라 ASI(추상 명세 인터페이스, abstract specification interface)만을 임포트합니다. 즉, 한 모듈의 검증은 다른 모듈의 구현(이나 검증)이 아니라 인터페이스에만 의존합니다.

평소처럼 floyd.proofauto를 임포트하는 것으로 시작하되, floyd.VSU 지원 라이브러리도 함께 임포트합니다.

```coq
Require Import VST.floyd.proofauto.
Require Import VST.floyd.VSU.
```

다음으로, 임포트하는 모듈들의 ASI와 이 모듈 자신의 ASI를 임포트합니다. `stack2.c`는 (우리의 stdlib 모듈이 내보내는) malloc/free 라이브러리를 사용하므로, `Spec_stack`뿐 아니라 `Spec_stdlib`도 임포트합니다.

```coq (links := 1)
Require Import VC.Spec_stdlib.
Require Import VC.Spec_stack.
```

다음으로, 평소처럼 (clightgen이 파싱한) C 프로그램 파일을 임포트합니다. 다만 이번에는 이 모듈만 임포트하면 됩니다.

```coq
Require Import VC.stack2.
```

_CompSpecs_는 "composite specifications(합성 명세)"의 줄임말로, 이 모듈에 정의된 구조체 타입과 공용체 타입에 대한 CompCert의 기술을 말합니다. 프로그램을 이루는 여러 모듈, 즉 함께 링킹될 여러 .c 파일은 저마다 다른 구조체와 공용체를 가질 수 있습니다. 여기서는 _이_ 모듈의 compspecs를 처리합니다. 여기서 `prog`는 실제로는 VC.stack2.prog입니다.

```coq (links := 2)
#[export] Instance CompSpecs : compspecs. make_compspecs prog. Defined.
```

우리의 ASI는 자신이 사용하는 APD로 매개변수화되어 있고, 이를 위해 {ref "Spec_stack"}[Spec\_stack]에서 Section을 사용했음을 떠올려 봅시다. StackASI는 (M: MallocFreeAPD)와 (STACK: StackAPD)로 매개변수화되어 있었습니다.

Stack VSU도 같은 두 APD를 사용합니다. 앞에서처럼 M은 매개변수가 됩니다. 하지만 STACK은 매개변수가 아닙니다. 이 APD는 이번 검증에서 직접 만들고 인스턴스화할 것이기 때문입니다. 따라서 우리의 `Section` `Stack_VSU`는 오직 M으로 매개변수화하기 위한 것입니다.

```coq (links := 3)
Section Stack_VSU.
Variable M: MallocFreeAPD.
```

## 먼저 APD 인스턴스화하기
%%%
tag := "VSU_stack-lab185"
number := false
%%%

이제 StackAPD의 인스턴스를 만들 차례입니다. 그러려면 {ref "Verif_stack"}[Verif\_stack]에서 만들었던 것과 같은 `stack` mpred를 만들어야 합니다. 이 연습문제에서는 {ref "Verif_stack"}[Verif\_stack]의 해당 연습문제에 대한 여러분의 해답을 붙여 넣어, StackAPD의 정의에 이르기까지 차례로 채워 나갑니다.

### 연습문제: 별 2개, 표준 (STACK)
%%%
tag := "VSU_stack-lab186"
number := false
%%%

```coq (links := 4)
Fixpoint listrep (il: list Z) (p: val) : mpred :=
 match il with
 | i::il' ⇒ EX y: val, 
        malloc_token M Ews (Tstruct _cons noattr) p ×
        data_at Ews (Tstruct _cons noattr) (Vint (Int.repr i),y) p ×
        listrep il' y
 | nil ⇒ !! (p = nullval) && emp
 end.

Lemma listrep_local_prop: ∀ il p, listrep il p |--
        !! (is_pointer_or_null p  ∧ (p=nullval ↔ il=nil)).
(* 여기를 채우세요 *) Admitted.
Local Hint Resolve listrep_local_prop : saturate_local.

Lemma listrep_valid_pointer:
  ∀ il p,
   listrep il p |-- valid_pointer p.
(* 여기를 채우세요 *) Admitted.
Local Hint Resolve listrep_valid_pointer : valid_pointer.

Definition stack (il: list Z) (p: val) :=
 EX q: val,
  malloc_token M Ews (Tstruct _stack noattr) p × 
  data_at Ews (Tstruct _stack noattr) q p ×
  listrep il q.

Arguments stack il p : simpl never.

Lemma stack_local_prop: ∀ il p, stack il p |--  !! (isptr p).
(* 여기를 채우세요 *) Admitted.
Local Hint Resolve stack_local_prop : saturate_local.

Lemma stack_valid_pointer:
  ∀ il p,
   stack il p |-- valid_pointer p.
(* 여기를 채우세요 *) Admitted.
Local Hint Resolve stack_valid_pointer : valid_pointer.
☐
```

이제 `stack` 술어와 그에 관한 두 보조정리를 한데 붙여서, StackAPD의 인스턴스인 STACK을 만들 수 있습니다.

```coq (links := 5)
Definition STACK : StackAPD := 
    Build_StackAPD stack stack_local_prop stack_valid_pointer.
```

# 내부 함수
%%%
tag := "VSU_stack-lab187"
file := "Internal-functions"
number := false
%%%

내부 함수마다 funspec이 필요합니다. funspec을 ({ref "Spec_stack"}[Spec\_stack] 같은) ASI에 두는 내보내는 함수와 달리, 내부 함수의 funspec은 여기 VSU 안에 둡니다.

```coq (links := 6)
Definition surely_malloc_spec :=
  DECLARE _surely_malloc
   WITH t:type, gv: globals
   PRE [ size_t ]
       PROP (0 ≤ sizeof t ≤ Ptrofs.max_unsigned;
                complete_legal_cosu_type t = true;
                natural_aligned natural_alignment t = true)
       PARAMS (Vptrofs (Ptrofs.repr (sizeof t))) GLOBALS (gv)
       SEP (mem_mgr M gv)
    POST [ tptr tvoid ] EX p:_,
       PROP ()
       RETURN (p)
       SEP (mem_mgr M gv; malloc_token M Ews t p × data_at_ Ews t p).
```

## Vprog와 Gprog 만들기
%%%
tag := "VSU_stack-lab188"
number := false
%%%

VSU의 Imports는 그 VSU가 임포트하는 모듈들의 ASI를 모두 이어 붙인 것일 뿐입니다.

```coq (links := 7)
Definition Stack_imports : funspecs := MallocFreeASI M.
```

모듈의 Privates는 지역적으로 정의된 함수 중 클라이언트가 사용하도록 내보내지 _않을_ 함수들의 funspec입니다.

```coq (links := 8)
Definition Stack_private : funspecs := [surely_malloc_spec].
```

Internals는 Privates와 그 밖의 내부 funspec을 합친 것일 뿐입니다. 모듈이 임포트한 함수를 다시 내보내지 _않는다면_, 여기서 보듯이 Internals는 Privates에 Exports를 더한 것과 같습니다.

```coq (links := 9)
Definition Stack_internals : funspecs := Stack_private ++ (StackASI M STACK).
```

Gprog는 각 semax\_body를 증명할 때 바탕이 되는 것으로, 언제나 Imports에 Internals를 더한 것입니다.

```coq (links := 10)
Definition Stack_Gprog : funspecs := Stack_imports ++ Stack_internals.
```

Main을 제외한 모든 모듈에서 Vprog는 다음과 같이 계산합니다.

```coq (links := 11)
Definition Stack_Vprog : varspecs. mk_varspecs prog. Defined.
```

## 함수 본문의 증명
%%%
tag := "VSU_stack-lab189"
number := false
%%%

### 연습문제: 별 2개, 표준 (stack\_bodies)
%%%
tag := "VSU_stack-lab190"
number := false
%%%

{ref "Verif_stack"}[Verif\_stack]에서 이 증명들을 복사해 와서 알맞게 고치세요.

```coq (links := 12)
Lemma body_pop: semax_body Stack_Vprog Stack_Gprog f_pop (pop_spec M STACK).
Proof.
start_function.
simpl stackrep.
(* 여기를 채우세요 *) Admitted.

Lemma body_push: semax_body Stack_Vprog Stack_Gprog f_push (push_spec M STACK).
Proof.
start_function.
simpl stackrep.
forward_call (Tstruct _cons noattr, gv).
(* 여기를 채우세요 *) Admitted.

Lemma body_newstack: semax_body Stack_Vprog Stack_Gprog f_newstack (newstack_spec M STACK).
Proof.
start_function.
(* 여기를 채우세요 *) Admitted.

Lemma body_surely_malloc: semax_body Stack_Vprog Stack_Gprog f_surely_malloc surely_malloc_spec.
Proof.
start_function.
forward_call (malloc_spec_sub M t) gv.
(* 여기를 채우세요 *) Admitted.
☐
```

# VSU 구성하기
%%%
tag := "VSU_stack-lab191"
file := "Construction-of-the-VSU"
number := false
%%%

입출력을 하는 프로그램에는 그 상호작용을 규정하는 "외부 명세(External Specification)", 즉 `Espec`이 필요합니다. 프로그램의 모든 VSU는 같은 Espec을 사용해야 합니다. 이 프로그램은 입출력을 전혀 하지 않으므로, 다음과 같이 표준적인 자명한 Espec을 사용하면 됩니다.

```coq
#[export] Existing Instance NullExtension.Espec.
```

위의 `semax_body` 증명들은 어떤 Espec을 쓰는지에 전혀 의존하지 않았으므로, 어떤 Espec으로든 그대로 옮겨 쓸 수 있다는 점에 유의하세요. 이 중 일부가 입출력을 했다면 그렇지 않았을 것입니다.

StackVSU를 구성하려면, 먼저 다음과 같이 그 _타입_을 정의합니다.

```coq (links := 13)
Lemma StackVSU: VSU nil Stack_imports ltac:(QPprog stack2.prog)
                                           (StackASI M STACK) emp.
```

즉,

* nil은 이 모듈의 Externs이고,

* `Stack_imports`는 이 모듈의 Imports이며,

* `prog`는 이 모듈의 _프로그램_을 `QPprog` 택틱으로 `QP.program`으로 변환한 것이고,

* `StackASI`는 이 모듈의 Exports이며,

* `emp`는 전역 변수 지정자입니다. 이 스택 모듈 구현에는 자기만의 전역 변수가 없기 때문입니다.

StackVSU 보조정리를 진술했으니 이제 증명해 봅시다. `mkVSU` 줄에는 인자가 두 개 있습니다. 하나는 C 프로그램(stack2.prog)이고, 다른 하나는 (VSU의 _타입_에는 언급되지 않은) Internals입니다. 그러고 나면 .c 파일에 정의된 함수 본문마다 하위 목표가 하나씩 생깁니다. 각 하위 목표에서 `solve_SF_internal`은 여러분이 증명해 둔 알맞은 `semax_body` 보조정리를 사용해 목표를 해결합니다.

```coq (links := 14)
Proof.
  mkVSU prog Stack_internals.
  + solve_SF_internal body_surely_malloc.
  + solve_SF_internal body_newstack.
  +
```

각 하위 목표에 어떤 `semax_body` 증명을 넣어야 하는지는 어떻게 알 수 있을까요? 간단합니다. 하위 목표는 `SF` `Gprog` `name` `fundef` `funspec` 꼴인데, 이 경우 name은 `_surely_malloc`이고 fundef는 `Internal` `f_surely_malloc`이므로, 여기에 넣어야 할 것이 `body_surely_malloc`이라는 것은 꽤 분명합니다.

```coq (links := 15)
      solve_SF_internal body_push.
  + solve_SF_internal body_pop.
Qed.

End Stack_VSU.
```

## 다음 장: {ref "VSU_triang"}[VSU\_triang]
%%%
tag := "VSU_stack-lab192"
number := false
%%%

```coq
(* 2026-08-24 10:27 *)
```

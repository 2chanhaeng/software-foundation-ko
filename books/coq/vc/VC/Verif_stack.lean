import VersoManual
import SFVerso
import VC.Verif_stack.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Verif\\_stack: 연결 리스트로 구현한 스택 ADT" =>
%%%
tag := "Verif_stack"
file := "Verif_stack"
number := false
%%%

다음은 작은 C 프로그램 `stack.c`입니다.

```
    #include <stddef.h>

    extern void * malloc (size_t n);
    extern void free (void *p);
    extern void exit(int n);

    struct cons {
      int value;
      struct cons *next;
    };

    struct stack {
      struct cons *top;
    };

    struct stack *newstack(void) {
      struct stack *p;
      p = (struct stack * ) malloc (sizeof (struct stack));
      if (!p) exit(1);
      p->top = NULL;
      return p;
    }

    void push (struct stack *p, int i) {
      struct cons *q;
      q = (struct cons * ) malloc (sizeof (struct cons));
      if (!q) exit(1);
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

이 프로그램은 스택 ADT(추상 데이터 타입)를 구현합니다.

* 새 스택을 만들려면 이렇게 합니다: `st` `=` `newstack();`

* 정수 `i`를 스택에 푸시하려면 이렇게 합니다: `push(st,i);`

* 스택에서 팝하려면 이렇게 합니다: `i=pop(st);`

이 스택은 cons 셀(`struct` `cons`)로 이루어진 연결 리스트를 가리키는 헤더 노드(`struct` `stack`)로 구현되어 있습니다.

# 검증해 봅시다!
%%%
tag := "Verif_stack-lab44"
file := "Let-s-verify"
number := false
%%%

```coq (links := 1)
Require VC.Preface. (* 올바른 버전의 VST인지 확인합니다 *)
Require Import VST.floyd.proofauto.
Require Import VST.floyd.library.
Require Import VC.stack.
#[export] Instance CompSpecs : compspecs. make_compspecs prog. Defined.
Definition Vprog : varspecs. mk_varspecs prog. Defined.
Require Import VC.hints. (* 이 튜토리얼을 위한 특별한 힌트를 가져옵니다. *)
```

# malloc과 free
%%%
tag := "Verif_stack-lab45"
file := "Malloc-and-free"
number := false
%%%

C의 malloc/free 라이브러리를 쓸 때는 `p=malloc(n);`이라고 써서 `n`바이트짜리 블록을 가리키는 포인터 `p`를 얻고, 그 블록을 다 쓰고 나면 `free(p)`를 호출해 블록을 해제합니다. 그런데 `free` 함수는 몇 바이트를 해제해야 하는지 어떻게 알까요?

답은 이렇습니다. malloc/free 라이브러리는 주소 `p` 바로 앞에 "헤더" 필드를 하나 더 두기 때문에, 실제로 얻는 것은 다음과 같습니다.

```
      +-----------+
      | header    |
      +-----------+
  p-->|  zero     |
      +-----------+
      |  one      |
      +-----------+
      |  two      |
      +-----------+
```

여기서는 `header=3`입니다.

분리 논리에서는 이것을 다음과 같이 기술할 수 있습니다.

* `malloc_token` `Ews` `p` `×` `data_at` `Ews` `(Tstruct` `_mystruct` `noattr)` `(zero,one,two)` `p`

여기서 `malloc_token` `Ews` `p`는 다음 그림을 나타냅니다.

```
      +-----------+
      | header    |
      +-----------+
  p-->
```

물론 malloc/free 라이브러리는 `p`가 가리키는 블록의 크기를 "기억하는" 방법이 이와 다를 수도 있으므로, `malloc_token`의 표현이 _반드시_ 오프셋 -1 위치의 워드라고 할 수는 없습니다. 그래서 malloc/free 라이브러리의 클라이언트는 `malloc_token`을 추상 술어로 취급합니다. 이제 malloc과 free의 함수 명세는 대략 다음과 같습니다.

```coq (links := 2)
Definition malloc_spec_example  :=
 DECLARE _malloc
 WITH t:type, gv: globals
 PRE [ tuint ]
    PROP (0 ≤ sizeof t ≤ Int.max_unsigned;
          complete_legal_cosu_type t = true;
          natural_aligned natural_alignment t = true)
    PARAMS (Vint (Int.repr (sizeof t)))
    SEP (mem_mgr gv)
 POST [ tptr tvoid ] EX p:_,
    PROP ()
    RETURN (p)
    SEP (mem_mgr gv;
            if eq_dec p nullval then emp
            else (malloc_token Ews t p × data_at_ Ews t p)).

Definition free_spec_example :=
 DECLARE _free
 WITH t: type, p:val, gv: globals
 PRE [ tptr tvoid ]
     PROP ()
     PARAMS (p)
     SEP (mem_mgr gv; malloc_token Ews t p; data_at_ Ews t p)
 POST [ Tvoid ]
     PROP () RETURN () SEP (mem_mgr gv).
```

소스 프로그램에 `malloc(sizeof(t))`라고 적혀 있다면, `forward_call`에는 (WITH 증인으로) C 타입 `t`를 넘겨야 합니다. malloc은 NULL을 반환할 수도 있는데, 그 경우 사후 조건의 SEP 부분은 `emp`입니다. 아니면 포인터를 반환할 수도 있는데, 그 경우에는 `data_at_` `Ews` `t` `p`를 얻고, 덤으로 `malloc_token` `Ews` `t` `p`도 공짜로 얻습니다. 하지만 그 `malloc_token`을 잃어버리면 안 됩니다! 나중에 객체를 해제할 때 그것을 `free` 함수에 넘겨 주어야 하기 때문입니다.

SEP 술어 `data_at_` `Ews` `t` `p`는 타입 `t`의 _초기화되지 않은_ 구조체입니다. 이는 `data_at` `Ews` `t` `(default_val` `t)` `p`와 동치입니다. `default_val`은 기본적으로 `Vundef` 값으로 가득 찬 구조체나 배열입니다.

# 연결 리스트의 명세
%%%
tag := "Verif_stack-lab46"
file := "Specification-of-linked-lists"
number := false
%%%

{ref "Verif_reverse"}[Verif\_reverse]의 연결 리스트와 매우 비슷합니다.

```coq (links := 3)
Fixpoint listrep (il: list Z) (p: val) : mpred :=
 match il with
 | i::il' ⇒ EX y: val, 
        malloc_token Ews (Tstruct _cons noattr) p ×
        data_at Ews (Tstruct _cons noattr) (Vint (Int.repr i),y) p ×
        listrep il' y
 | nil ⇒ !! (p = nullval) && emp
 end.
```

사용자가 정의한 분리 술어에 대한 증명 자동화는 다음과 같이 자동 단순화를 꺼 두면 더 잘 동작합니다.

```coq (links := 4)
Arguments listrep il p : simpl never.
```

늘 그렇듯이 힌트 데이터베이스 `saturate_local`과 `valid_pointer`를 채워 넣어야 합니다.

## 연습문제: 별 1개, 표준 (stack\_listrep\_properties)
%%%
tag := "Verif_stack-lab47"
number := false
%%%

```coq (links := 5)
Lemma listrep_local_prop: ∀ il p, listrep il p |--
        !! (is_pointer_or_null p  ∧ (p=nullval ↔ il=nil)).
```

이것을 어떻게 증명했는지 기억해 낼 수 있는지 시도해 보세요. 아니면 {ref "Verif_reverse"}[Verif\_reverse]를 다시 보고 어떻게 했는지 확인해 보세요.

```coq (links := 6)
(* 여기를 채우세요 *) Admitted.
#[export] Hint Resolve listrep_local_prop : saturate_local.

Lemma listrep_valid_pointer:
  ∀ il p,
   listrep il p |-- valid_pointer p.
```

이것을 어떻게 증명했는지 기억해 낼 수 있는지 시도해 보세요. 아니면 {ref "Verif_reverse"}[Verif\_reverse]를 다시 보고 어떻게 했는지 확인해 보세요.

```coq
(* 여기를 채우세요 *) Admitted.
#[export] Hint Resolve listrep_valid_pointer : valid_pointer.
☐
```

# 스택 자료 구조의 명세
%%%
tag := "Verif_stack-lab48"
file := "Specification-of-stack-data-structure"
number := false
%%%

우리의 스택 자료 구조는 다음과 같이 생겼습니다.

```
      +-----------+
      | token     |
      +-----------+       +---------
  p-->|  top------+---q-->| linked list...
      +-----------+       +---------
```

스택 객체 `p`는 필드 `top` 하나(와 malloc 토큰)를 가진 헤더 노드를 가리킵니다. `top` 필드의 _내용_은 연결 리스트를 가리키는 어떤 포인터 `q`입니다.

```coq (links := 7)
Definition stack (il: list Z) (p: val) :=
 EX q: val,
  malloc_token Ews (Tstruct _stack noattr) p × 
  data_at Ews (Tstruct _stack noattr) q p ×
  listrep il q.

Arguments stack il p : simpl never.
```

## 연습문제: 별 1개, 표준 (stack\_properties)
%%%
tag := "Verif_stack-lab49"
number := false
%%%

```coq (links := 8)
Lemma stack_local_prop: ∀ il p, stack il p |--  !! (isptr p).
(* 여기를 채우세요 *) Admitted.
#[export] Hint Resolve stack_local_prop : saturate_local.

Lemma stack_valid_pointer:
  ∀ il p,
   stack il p |-- valid_pointer p.
(* 여기를 채우세요 *) Admitted.
#[export] Hint Resolve stack_valid_pointer : valid_pointer.
☐
```

# 스택 연산의 함수 명세
%%%
tag := "Verif_stack-lab50"
file := "Function-specifications-for-the-stack-operations"
number := false
%%%

```coq (links := 9)
Definition newstack_spec : ident × funspec :=
 DECLARE _newstack
 WITH gv: globals
 PRE [ ] 
    PROP () PARAMS() GLOBALS(gv) SEP (mem_mgr gv)
 POST [ tptr (Tstruct _stack noattr) ] 
    EX p: val, PROP ( ) RETURN (p) SEP (stack nil p; mem_mgr gv).

Definition push_spec : ident × funspec :=
 DECLARE _push
 WITH p: val, i: Z, il: list Z, gv: globals
 PRE [ tptr (Tstruct _stack noattr), tint ] 
    PROP (Int.min_signed ≤ i ≤ Int.max_signed) 
    PARAMS (p; Vint (Int.repr i)) GLOBALS(gv) 
    SEP (stack il p; mem_mgr gv)
 POST [ tvoid ] 
    PROP ( ) RETURN () SEP (stack (i::il) p; mem_mgr gv).

Definition pop_spec : ident × funspec :=
 DECLARE _pop
 WITH p: val, i: Z, il: list Z, gv: globals
 PRE [ tptr (Tstruct _stack noattr) ] 
    PROP () 
    PARAMS (p) GLOBALS(gv) 
    SEP (stack (i::il) p; mem_mgr gv)
 POST [ tint ] 
    PROP ( ) RETURN (Vint (Int.repr i)) SEP (stack il p; mem_mgr gv).
```

모든 함수 명세를 한데 모으면 다음과 같습니다.

```coq (links := 10)
Definition Gprog : funspecs :=
        ltac:(with_library prog [
                   newstack_spec; push_spec; pop_spec
 ]).
```

# 함수 본문의 증명
%%%
tag := "Verif_stack-lab51"
file := "Proofs-of-the-function-bodies"
number := false
%%%

_추상 데이터 타입_(ADT)은 _표현_과 _연산_들의 집합이 함께 제공되는 타입입니다. ADT의 클라이언트는 표현을 결코 보지 못하고, 연산을 호출할 뿐입니다. 반면 연산의 구현은 표현을 직접 다뤄야 합니다.

여기서는 `stack`이 우리의 ADT입니다. 연산은 `newstack`, `push`, `pop`입니다. 이 연산들의 클라이언트는 `stack` `il` `p`만 봅니다. 여기서 `il`은 클라이언트가 스택에 푸시한 값들의 리스트이고, `p`는 클라이언트의 "핸들", 즉 스택 표현의 주소입니다. 클라이언트는 추상 리스트 `il`이 C 자료 구조에서 단일 연결 리스트로 표현되는지, 이중 연결 리스트로 표현되는지, 배열로 표현되는지, 아니면 다른 어떤 자료 구조로 표현되는지 알지 못합니다. 클라이언트는 정의 `stack`을 _결코 펼치지 않습니다_.

연산 `newstack,` `push,` `pop`은 C로 구현되어 있고, (이 경우에는) 단일 연결 리스트를 직접 다룹니다. `newstack,` `push,` `pop`의 정확성을 증명할 때는 표현을 알아야 합니다. 따라서,

힌트: `body_pop`, `body_push`, `body_newstack`을 시작할 때 가장 먼저 해야 할 일은 `unfold` `stack` `in` `×`입니다.

## 연습문제: 별 2개, 표준 (body\_pop)
%%%
tag := "Verif_stack-lab52"
number := false
%%%

```coq (links := 11)
Lemma body_pop: semax_body Vprog Gprog f_pop pop_spec.
Proof.
start_function.
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준 (body\_push)
%%%
tag := "Verif_stack-lab53"
number := false
%%%

```coq (links := 12)
Lemma body_push: semax_body Vprog Gprog f_push push_spec.
Proof.
start_function.
forward_call (Tstruct _cons noattr, gv).
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준 (body\_newstack)
%%%
tag := "Verif_stack-lab54"
number := false
%%%

```coq (links := 13)
Lemma body_newstack: semax_body Vprog Gprog f_newstack newstack_spec.
Proof.
start_function.
(* 여기를 채우세요 *) Admitted.
☐
```

```coq
(* 2026-08-24 10:27 *)
```

import VersoManual
import SFVerso
import VC.Spec_stack.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Spec\\_stack: Stack 모듈의 VSU 명세" =>
%%%
tag := "Spec_stack"
file := "Spec_stack"
number := false
%%%

{ref "Verif_stack"}[Verif\_stack]에서 설명한 Stack 모듈을 떠올려 봅시다. `stack.c`에는 사실 "stack"과 "triang"이라는 두 모듈이 들어 있었다는 것도 떠올려 봅시다. 이번에는 이 프로그램을 다음과 같이 네 조각으로 나누겠습니다.

* 외부 라이브러리 함수 malloc, free, exit을 기술하는 `stdlib.c`(그리고 `stdlib.h`)

* newstack, push, pop이 들어 있는 `stack2.c`(그리고 `stack2.h`)

* push\_increasing, pop\_and\_add, triang이 들어 있는 `triang2.c`(그리고 `triang2.h`)

* triang을 호출하는 main 함수가 들어 있는 `main2.c`

`stack` 모듈에는 다음과 같은 헤더 파일 `stack2.h`가 있습니다.

```
    /* stack2.h */
    #include <stddef.h>
    struct stack;
    struct stack *newstack(void);
    void push (struct stack *p, int i);
    int pop (struct stack *p);
```

# 검증해 봅시다!
%%%
tag := "Spec_stack-lab166"
file := "Let-s-verify"
number := false
%%%

```coq (links := 1)
Require Import VST.floyd.proofauto.
Require Import VC.stack2.
Require Import VC.Spec_stdlib.
```

## 추상 술어 선언(APD)
%%%
tag := "Spec_stack-lab167"
number := false
%%%

{ref "Verif_stack"}[Verif\_stack]에서 보았듯이 stack 모듈은 추상 데이터 타입, 즉 표현은 감추고 연산자는 공개하는 자료 구조를 구현합니다. C 프로그램에서 이 타입의 이름은 `struct` `stack`이며, 위의 헤더 파일에서는 `struct` `stack` `{...fields...};` 대신 `struct` `stack;`이라고 써서 표현이 비공개라는 점을 강조합니다.

이는 `stack.h`만 가져오는 .c 파일은 개별 필드에 접근할 수 없으며, <struct stack \*> 타입의 값을 만들고 조작하려면 API 함수 `newstack`, `push`, `pop`을 써야 한다는 뜻입니다. C 프로그램은 이를 엄밀하게 _강제_할 수는 없습니다. 클라이언트가 <struct stack \{...fields...\}>를 선언하거나 <struct stack \*> 타입의 값을 다른 타입으로 캐스팅해서 "속임수"를 쓸 수 있기 때문입니다. 하지만 VST 검증에서는 이 데이터 추상화를 강제_할 수 있습니다_. 그 방법은 _추상 술어 선언_(Abstract Predicate Declaration, APD)을 만드는 것입니다.

```coq (links := 2)
Record StackAPD := {
  stackrep: list Z → val → mpred;
  stackrep_local_facts: ∀ il p, stackrep il p |-- !! (isptr p);
  stackrep_valid_pointer: ∀ il p, stackrep il p |-- valid_pointer p
}.
```

여기서 `stackrep`은 {ref "Verif_stack"}[Verif\_stack]의 `stack`과 같은 역할을 합니다. 즉 스택에 대한 분리 논리 표현 관계입니다. 특히 `stackrep` `il` `p`는 "주소 p에 시퀀스 il을 표현하는 자료 구조가 있다"라고 말하는 `mpred`입니다. 다만 여기서 다른 점은 그 표현이 _무엇_인지는 말하지 않고 타입 시그니처 `list` `Z` `→` `val` `→` `mpred`만 준다는 것입니다. 또한 {ref "Verif_stack"}[Verif\_stack]에서 했던 것처럼 이 관계에 대한 `local_facts` 보조정리와 `valid_pointer` 보조정리를 제공해야 하지만, 여기서는 이것들을 정리가 아니라 공리로 제시할 뿐입니다. 이 모든 것을 하나의 레코드로 묶은 것이 _추상 술어 선언_(APD)입니다. 클라이언트는 자료 구조가 실제로 어떻게 표현되는지, 즉 stackrep 술어의 세부 사항을 전혀 알 필요가 없습니다.

`stackrep`의 타입을 살펴보면, ...

```coq (links := 3)
Check stackrep. (* : StackAPD -> list Z -> val -> mpred *)
```

_인스턴스_ `S:StackAPD`가 주어지면 `stackrep` `S`는 `list` `Z` `→` `val` `→` `mpred` 타입의 관계가 된다는 것을 알 수 있습니다. 지금은 아직 인스턴스가 없습니다. 어쨌든 이것은 표현을 모듈의 구현이 제공하게 될 추상 데이터 타입이고, 이 파일에서는 구현이 아니라 인터페이스만 기술하고 있기 때문입니다.

이제 {ref "Verif_stack"}[Verif\_stack]에서 했던 것처럼 stackrep에 대한 보조정리/공리를 각각의 힌트 데이터베이스에 추가합니다.

```coq
#[export] Hint Resolve stackrep_local_facts : saturate_local.
#[export] Hint Resolve stackrep_valid_pointer: valid_pointer.
```

## 추상 명세 인터페이스(ASI)
%%%
tag := "Spec_stack-lab168"
number := false
%%%

한 모듈과 다른 모듈 사이의 명세 인터페이스는 주로 클라이언트 모듈이 호출할 수 있는 API 함수들의 _funspec_으로 이루어집니다. 추상 명세 인터페이스(Abstract Specification Interface, ASI)에서는 이 funspec들을 제시하되 그 증명은 제시하지 않습니다. 이 funspec들은 사전 조건과 사후 조건에서 APD인 분리 논리 술어(mpred)를 사용할 수 있으며(이 모듈의 것이든 다른 모듈의 것이든), 이 APD들은 모듈의 매개변수가 됩니다. funspec에서는 `data_at` 같은 일반적인 mpred도 사용할 수 있습니다.

이 경우 Stack ASI는 두 개의 APD를 참조해야 합니다. 하나는 MallocFree 모듈에서 가져오는 `MallocFreeAPD`이고, 다른 하나는 이 모듈이 내보낼 `StackAPD`입니다. 즉 모든 funspec은 `M`(`MallocFreeAPD`의 인스턴스)과 STACK(`StackAPD`의 인스턴스)으로 매개변수화됩니다. 이를 위해 `Section`을 사용합니다.

```coq (links := 4)
Section StackASI.
Variable M: MallocFreeAPD.
Variable STACK: StackAPD.
```

이제 funspec들은 {ref "Verif_stack"}[Verif\_stack]에서와 똑같아 보이지만, `mem_mgr` 대신 `mem_mgr` `M`이라고 쓰고 `stack` 대신 `stackrep` `STACK`이라고 쓴다는 점만 다릅니다. 참고로 {ref "Verif_stack"}[Verif\_stack]에서 식별자 mem\_mgr은 `VST.floyd.library.mem_mgr`을 가리켰지만, 여기서는 그것과 같지 않은 `Spec_stdlib.mem_mgr`을 가리킵니다. 이에 대해서는 {ref "Spec_stdlib"}[Spec\_stdlib] 장에서 설명하겠습니다.

```coq (links := 5)
Locate mem_mgr. (* VC.Spec_stdlib.mem_mgr의 약칭 *)
Check mem_mgr. (* MallocFreeAPD -> globals -> mpred. *)

Definition newstack_spec : ident × funspec :=
 DECLARE _newstack
 WITH gv: globals
 PRE [ ] 
    PROP () PARAMS() GLOBALS(gv) SEP (mem_mgr M gv)
 POST [ tptr (Tstruct _stack noattr) ] 
    EX p: val, PROP ( ) RETURN (p) 
               SEP (stackrep STACK nil p; mem_mgr M gv).

Definition push_spec : ident × funspec :=
 DECLARE _push
 WITH p: val, i: Z, il: list Z, gv: globals
 PRE [ tptr (Tstruct _stack noattr), tint ] 
    PROP (Int.min_signed ≤ i ≤ Int.max_signed) 
    PARAMS (p; Vint (Int.repr i)) GLOBALS(gv) 
    SEP (stackrep STACK il p; mem_mgr M gv)
 POST [ tvoid ] 
    PROP ( ) RETURN ()
    SEP (stackrep STACK (i::il) p; mem_mgr M gv).

Definition pop_spec : ident × funspec :=
 DECLARE _pop
 WITH p: val, i: Z, il: list Z, gv: globals
 PRE [ tptr (Tstruct _stack noattr) ] 
    PROP () 
    PARAMS (p) GLOBALS(gv) 
    SEP (stackrep STACK (i::il) p; mem_mgr M gv)
 POST [ tint ] 
    PROP ( ) RETURN (Vint (Int.repr i))
    SEP (stackrep STACK il p; mem_mgr M gv).
```

이제 "Stack 추상 명세 인터페이스"는 내보내는 funspec들의 리스트일 뿐입니다.

```coq (links := 6)
Definition StackASI : funspecs := [  newstack_spec; push_spec; pop_spec ].

End StackASI.
```

그리고 StackASI가 섹션의 Variable들로 매개변수화된다는 점을 기억하세요.

```coq (links := 7)
Check StackASI. (*   : MallocFreeAPD -> StackAPD -> funspecs *)
```

## 다음 장: {ref "Spec_triang"}[Spec\_triang]
%%%
tag := "Spec_stack-lab169"
number := false
%%%

```coq
(* 2026-08-24 10:27 *)
```

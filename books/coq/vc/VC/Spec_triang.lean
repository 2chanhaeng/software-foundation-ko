import VersoManual
import SFVerso
import VC.Spec_triang.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Spec\\_triang: Triang 모듈의 VSU 명세" =>
%%%
tag := "Spec_triang"
file := "Spec_triang"
number := false
%%%

이제 `triang2` 모듈의 ASI(추상 명세 인터페이스, abstract specification interface)를 작성해 봅시다.

# triang2.h
%%%
tag := "Spec_triang-lab170"
file := "triang2-h"
number := false
%%%

```
#include <stddef.h>
int triang (int n);
```

이 헤더 파일을 보면 `triang` 모듈이 함수를 딱 하나만 내보낸다는 것을 알 수 있습니다. 그 함수는 입력의 삼각수, 즉 1+2+...+n을 계산합니다.

# triang2.c
%%%
tag := "Spec_triang-lab171"
file := "triang2-c"
number := false
%%%

```
#include <stddef.h>
#include "stdlib.h"
#include "stack2.h"
#include "triang2.h"

void push_increasing (struct stack *st, int n) {
  int i=0;
  while (i<n) { i++; push(st,i); }
}

int pop_and_add (struct stack *st, int n) {
  int i=0;
  int t, s=0;
  while (i<n) { t=pop(st); s += t; i++; }
  return s;
}

int triang(int n) {
  struct stack *st;
  int i,t,s;
  st = newstack();
  push_increasing(st, n);
  s = pop_and_add(st, n);
  return s;
}
```

`triang2.c` 파일의 `push_increasing` 함수와 `pop_and_add` 함수는 {ref "Verif_stack"}[Verif\_stack]에 있던 것과 똑같습니다. 이 함수들은 모듈의 _내부_ 함수이며 밖으로 내보내지 않습니다. 보통의 C 프로그램이라면 가시성을 제한하려고 이 함수들을 _static_으로 만들 수도 있겠지만, 여기서는 두 가지 이유로 그렇게 하지 않습니다.

* VSU의 명세 기능을 이용해 증명에서 지역성을 강제할 것입니다.

* `triang` 모듈을 여러 개의 .c 파일로 구성하고, 서로 다른 .c 파일이 서로의 "내부" 함수를 참조하게 할 수도 있습니다. 이런 경우 C에서는 _static_이 통하지 않지만, 우리의 VSU로는 여전히 모듈 구조를 명세할 수 있습니다.

# 검증해 봅시다!
%%%
tag := "Spec_triang-lab172"
file := "Let-s-verify"
number := false
%%%

```coq (links := 1)
Require Import VST.floyd.proofauto.
Require Import VC.triang2.
Require Import VC.Spec_stdlib.
Require Import VC.Spec_stack.
```

## 추상 술어 선언(APD)
%%%
tag := "Spec_triang-lab173"
number := false
%%%

이 모듈은 외부 인터페이스에서 추상 데이터 타입을 하나도 사용하지 않습니다. `int` `triang` `(int` `n)`에 쓰인 타입은 `int` 타입뿐입니다. 따라서 이 모듈에는 APD가 전혀 필요하지 않습니다.

반대로, API에서 추상 데이터 타입을 둘 이상 사용하는 모듈이라면 APD가 둘 이상 있을 수도 있습니다. APD와 ASI가 일대일로 대응하는 것은 아닙니다.

## 추상 명세 인터페이스(ASI)
%%%
tag := "Spec_triang-lab174"
number := false
%%%

늘 하던 대로, APD 매개변수를 도입하기 위해 섹션을 만듭니다.

```coq (links := 2)
Section TriangASI.
```

`triang` 함수가 사전 조건과 사후 조건에서 `mem_mgr`를 사용하므로 MallocFreeAPD를 언급해야 합니다.

```coq (links := 3)
Variable M: MallocFreeAPD.
```

이 모듈의 _구현_은 StackAPD를 사용하지만, 그 사용은 순전히 내부적인 것이므로 외부 인터페이스 명세에서 언급할 필요가 없습니다.

### 연습문제: 별 2개, 표준 (triang\_spec)
%%%
tag := "Spec_triang-lab175"
number := false
%%%

triang 함수를 제대로 명세하도록 이 funspec을 고치세요. 제안: 삼각수가 오버플로하지 않도록, 사전 조건의 PROP 절에서 입력의 크기를 대략 최대 정수의 제곱근 정도로 제한하는 것이 아주 합리적입니다.

```coq (links := 4)
Definition triang_spec : ident × funspec :=
 DECLARE _triang
 WITH gv: globals (*... 추가 WITH 변수... *)
(* 여기를 채우세요 *)
 PRE [ 
(* 여기를 채우세요 *)
       ] 
    PROP (
(* 여기를 채우세요 *)
     ) 
    PARAMS( 
(* 여기를 채우세요 *)
     ) 
    GLOBALS(gv) 
    SEP (mem_mgr M gv)
 POST [ tint ] 
    (* 제안: 이 사후 조건에는 EX가 필요 없지만,
       원한다면 추가해도 됩니다. *)
    PROP ( 
(* 여기를 채우세요 *)
    )
    RETURN (
(* 여기를 채우세요 *)
    ) 
    SEP (mem_mgr M gv).
```

이 부분을 제대로 맞추지 못하면 {ref "VSU_triang"}[VSU\_triang]\(`triang.c`의 검증)을 증명할 때나 {ref "VSU_main"}[VSU\_main]\(클라이언트의 검증)을 증명할 때 알아차리게 될 것입니다. 그때는 여기로 돌아와서 funspec을 고치면 됩니다.

☐

`push_increasing` 함수와 `pop_and_add` 함수는 모듈 밖으로 내보내지 않으므로(`triang`이 내부에서만 사용합니다), 그 funspec을 여기서 언급할 필요가 없습니다.

### Triang ASI 완성하기
%%%
tag := "Spec_triang-lab176"
number := false
%%%

이제 "Triang 추상 명세 인터페이스"는 그저 내보내는 funspec들의 리스트일 뿐입니다.

```coq (links := 5)
Definition TriangASI : funspecs := [  triang_spec ].

End TriangASI.
```

그리고 StackASI는 섹션의 Variable들로 매개변수화되어 있다는 것을 기억하세요.

```coq (links := 6)
Check TriangASI. (*   : MallocFreeAPD -> funspecs *)
```

## 다음 장: {ref "Spec_stdlib"}[Spec\_stdlib]
%%%
tag := "Spec_triang-lab177"
number := false
%%%

```coq
(* 2026-08-24 10:27 *)
```

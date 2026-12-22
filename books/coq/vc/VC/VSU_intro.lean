import VersoManual
import SFVerso

open Verso.Genre Manual
open SFVerso

#doc (Manual) "VSU\\_intro: 검증된 소프트웨어 단위 소개" =>
%%%
tag := "VSU_intro"
file := "VSU_intro"
number := false
%%%

# 돌아보기: 단일 모듈 프로그램
%%%
tag := "VSU_intro-lab156"
file := "Looking-back-single-module-programs"
number := false
%%%

지금까지 C의 여러 자료 구조(배열, 포인터, 구조체, 정수)와 제어 구조(함수, if-then-else, 루프), 그리고 추상화 구조(데이터 추상화, 모듈 인터페이스)를 사용하는 프로그램을 검증하는 방법을 살펴보았습니다. 마무리 연습문제(해시 테이블)에서는 이 모든 것을 한꺼번에 보여 주었을 뿐 아니라 핵심 개념 하나도 함께 보여 주었습니다. 바로 함수형 모델을 사용해 증명을 계층화하는 것인데, 이렇게 하면 함수형 모델의 성질에 관한 증명({ref "Hashfun"}[Hashfun])이 C 프로그램이 함수형 모델을 정제(refine)한다는 것을 보이는 구현 증명({ref "Verif_hash"}[Verif\_hash])과 깔끔하게 분리됩니다.

# 다음 단계: 모듈식 프로그램의 모듈식 검증
%%%
tag := "VSU_intro-lab157"
file := "Next-modular-verification-of-modular-programs"
number := false
%%%

모듈식 프로그램을 검증하기 위한 VST의 기능은 "검증된 소프트웨어 단위(Verified Software Units, VSU)"라고 부르며, Lennart Beringer가 설계하고 구현했습니다.

C의 프로그램 모듈은

* 하나 이상의 .c 파일로 구현되고,

* .h 파일에 기술된 어떤 함수들의 집합(API)을 내보내며,

* (경우에 따라) 내보내지 않는 비공개 함수를 가지고,

* 다른 모듈로부터 .h 파일에 기술된 여러 함수 집합을 가져오며,

* (경우에 따라) 그 표현을 클라이언트 모듈에게 감춰야 하는 자료 구조를 다루고,

* (경우에 따라) 자기만의 전역 변수를 가지는데, (경우에 따라) 다른 모듈이 이 변수를 직접 조작해서는 안 됩니다.

C 프로그래밍 언어에는 한 .c 파일 안에서만 "전역"이고 그 .c 파일 밖으로는 내보내지 않는 `static` 함수와 변수라는 개념이 있지만, 우리는 이 기능에 의존하지 않을 것입니다.

* 그 이유 중 하나는 하나의 "모듈"이 둘 이상의 .c 파일로 구현될 수도 있는데, `static` 키워드는 그런 경우까지 일반화되지 않기 때문이고,

* 또 하나는 이런 종류의 지역성을 Verifiable C의 "VSU" 기능으로 강제할 것이기 때문입니다.

따라서 모듈의 비공개 함수와 비공개 변수도 C의 의미로는 `extern`이 됩니다.

앞 장들에서 이미 본 C 프로그램들(stack, strlib, hash)은 이미 이런 의미의 프로그램 모듈로 작성되어 있습니다. 하지만 {ref "Verif_stack"}[Verif\_stack]과 {ref "Verif_hash"}[Verif\_hash]의 VST 검증은 데이터 추상화를 강제하지 않으며, 모듈들을 서로 링킹하는 방법도 보여 주지 않습니다. 그것이 바로 VSU, 즉 검증된 소프트웨어 단위가 할 일이며, 다음 장들에서는 바로 그 .c 프로그램들을 VSU 스타일로 검증하는 방법을 보여 줍니다.

한 모듈(예를 들어 "Stack")의 VSU 검증은 보통 다음과 같은 별도의 파일들로 이루어집니다.

* `Model_stack.v`: 함수형 모델입니다. `hash.v`가 우리 해시 테이블의 함수형 모델이었던 것과 똑같은 의미입니다. 하지만 스택의 함수형 모델은 그저 Rocq 리스트일 만큼 아주 단순하므로, 이것은 Spec\_stack.v에 합쳐 넣겠습니다.

* `Spec_stack.v`: 스택 모듈의 API 명세입니다. 클라이언트가 가져오는 것이 바로 이 파일이며, 여기에는 (예를 들어) funspec과 추상 데이터 타입(ADT)의 이름이 들어 있습니다. 중요한 점은 이 파일에 함수 본문의 _구현_이나 ADT의 표현에 관한 내용은 전혀 없고, API를 통해 내보낼 의도가 없는 내부 함수에 대한 언급도 전혀 없다는 것입니다.

* `VSU_stack.v`는 스택 모듈의 구현인 `stack.c`가 `Spec_stack.v`의 API 명세를 올바르게 구현한다는 증명입니다.

# 검증할 Stack/Triang 프로그램
%%%
tag := "VSU_intro-lab158"
file := "A-Stack-Triang-program-to-verify"
number := false
%%%

VSU 검증 연습으로, {ref "Verif_stack"}[Verif\_stack]과 {ref "Verif_triang"}[Verif\_triang]에서 소개한 `stack.c` 프로그램을 사용하겠습니다. 하지만 먼저 이 프로그램을 모듈로 나누어 봅시다.

## stdlib.h
%%%
tag := "VSU_intro-lab159"
number := false
%%%

```
  #include <stddef.h>
  extern void * malloc (size_t n);
  extern void free (void *p);
  extern void exit(int n);
```

## stack2.h
%%%
tag := "VSU_intro-lab160"
number := false
%%%

```
  struct stack;
  struct stack *newstack(void);
  void push (struct stack *p, int i);
  int pop (struct stack *p);
```

## triang2.h
%%%
tag := "VSU_intro-lab161"
number := false
%%%

```
  int triang (int n);
```

## main2.c
%%%
tag := "VSU_intro-lab162"
number := false
%%%

```
  #include "triang2.h"
  int main(void) { return triang(10); }
```

물론 여기에 stack2.h와 triang2.h에 대응하는 모듈을 구현하는 stack2.c와 triang2.c도 함께 있습니다.

## 검증해 봅시다!
%%%
tag := "VSU_intro-lab163"
number := false
%%%

이것으로 서론을 마쳤으니, 다음 장인 {ref "Spec_stack"}[Spec\_stack]으로 넘어가면 됩니다.

## 주의
%%%
tag := "VSU_intro-lab164"
number := false
%%%

VSU는 아직 새로운 기능이라서, 일부 VSU 택틱은 뭔가 잘못되었을 때 그다지 좋은 오류 진단 정보를 주지 못합니다.

## 다음 장: {ref "Spec_stack"}[Spec\_stack]
%%%
tag := "VSU_intro-lab165"
number := false
%%%

```coq
(* 2026-08-24 10:27 *)
```

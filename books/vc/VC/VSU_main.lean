import VersoManual
import SFVerso
import VC.VSU_main.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "VSU\\_main: main VSU로 모든 VSU를 함께 링킹하기" =>
%%%
tag := "VSU_main"
file := "VSU_main"
number := false
%%%

이 파일은 "main" 함수를 위한 VSU이면서, 동시에 모든 VSU를 함께 링킹해 완전히 검증된 프로그램을 만드는 방법을 보여 줍니다.

VST의 분리 논리에서 `main()` 함수는 특별합니다. 그 사전 조건의 SEP 절에 _모든_ 모듈의 _모든_ 전역 변수가 들어 있기 때문입니다.

이 예제(stdlib/stack/triang/main)에서는 어느 모듈에도 전역 변수가 없으므로 이 점이 그다지 눈에 띄지 않을 것입니다. 하지만 일반적으로 각 모듈에는 초기화되어 있거나 기본값 0으로 초기화되는 저마다의 "extern" 또는 "static" 전역 변수가 있습니다. 이 변수들이 프로그램의 (분리 논리적 의미에서의) 초기 풋프린트를 이룹니다.

각 모듈, 즉 각 .c 파일 또는 각 VSU가 자기 전역 변수(의 일부)를 "표현이 감춰진 비공개 변수"로 관리하리라고 기대할 수 있습니다. 모듈의 클라이언트는 추상 술어, 즉 APD를 사용해 이를 가리킬 수 있습니다.

실제로 `mem_mgr` 술어가 정확히 이 역할을 합니다. 이 술어는 malloc/free 시스템이 자유 리스트(free-list)를 관리하는 데 쓰는 자료 구조에 대한 추상화 역할을 합니다. 다음과 같이 쓰면,

```
     Precondition: PROP ... LOCAL ... SEP(mem_mgr M gv; other_stuff)
       p = malloc(n);
     Precondition: PROP ... LOCAL ... SEP(data_at ...; mem_mgr M gv; other_stuff)
```

사후 조건의 `mem_mgr` `M` `gv`는 사전 조건의 `mem_mgr` `M` `gv`와 비교해 자유 리스트의 _다른 상태_(항목 하나가 제거된 상태)를 나타냅니다.

VST에서 어떤 프로그램을 검증하든, main의 사전 조건(`main_pre`로 표기)에는 이런 전역 변수가 모두 들어 있습니다. 앞으로 보게 되듯이, VSU용 `start_function` 택틱은 각 VSU에 딸린 mkInitPred 보조정리를 사용해 이 변수들을 모듈별 APD로 추상화하는 일을 맡습니다.

# main을 위한 VSU
%%%
tag := "VSU_main-lab204"
file := "The-VSU-for-main"
number := false
%%%

이 VSU는 표준적인 서두로 시작합니다.

```coq (links := 1)
Require Import VST.floyd.proofauto.
Require Import VST.floyd.VSU.
Require Import VC.main2.
Require VC.stdlib VC.stack2 VC.triang2.
Require VC.Spec_stdlib VC.Spec_stack VC.Spec_triang.
```

## main 함수의 funspec
%%%
tag := "VSU_main-lab205"
number := false
%%%

main의 funspec은 모든 모듈의 모든 전역 변수의 초깃값을 모두 가리키므로, `main_spec`을 작성하기 전에 모든 모듈을 하나의 프로그램으로 링킹해야 합니다.

먼저, 지금까지 만든 VSU들에 접근할 수 있게 합니다.

```coq (links := 2)
Require VC.VSU_stdlib VC.VSU_stack VC.VSU_triang.

#[export] Instance CompSpecs : compspecs. make_compspecs prog. Defined.
```

이 VSU들은 추상 술어 정의(Abstract Predicate Definition, APD)로 매개변수화되어 있습니다.

* malloc/free 라이브러리의 내부 데이터 표현인 `M`,

* 스택 모듈의 내부 데이터 표현인 `STACK`.

예를 들어 StackVSU는 M으로 매개변수화되어 있고, TriangVSU는 M과 STACK 둘 다로 매개변수화되어 있습니다.

하지만 이제 프로그램 전체를 링킹할 때는 이 매개변수들을 각각의 VSU에서 정의된 실제 표현으로 인스턴스화해야 합니다.

```coq (links := 3)
Definition M : Spec_stdlib.MallocFreeAPD := VSU_stdlib.M.
Definition STACK : Spec_stack.StackAPD := VSU_stack.STACK M.
Definition stackVSU := VSU_stack.StackVSU M.
Definition triangVSU := VSU_triang.TriangVSU M STACK.
```

각 VSU에는 다음이 있습니다.

* `Externs`: 시스템 호출이나 VST에서 증명하지 않을 어셈블리 언어 함수처럼, C 프로그램 전체의 완전히 바깥에 있는 함수들입니다. 이 함수들에 대해 우리가 제시하는 함수 명세(funspec)는 _공리_입니다(하지만 이 공리들을 Rocq에서 정리로 증명하는 방법은 Mansky 외의 2020년 논문 "Connecting Higher-Order Separation Logic to a First-Order Outside World"를 참고하세요).

* `Imports`: _이_ 모듈의 바깥에 있지만 다른 VSU에서 증명될 함수들입니다. `Imports` 리스트는 이 함수들에 대해 어떤 funspec을 가정하는지 말해 줍니다.

* `Exports`: 이 모듈에서 내보내는 함수들로, 그 funspec은 증명으로 보장됩니다.

* `G`: 모듈의 _내부_ 함수들의 funspec입니다. 이 함수들은 내보내지 않고 다른 모듈에서 쓰이지도 않으므로, 이 funspec들을 "공개"할 필요가 없습니다. 이들은 내보내는 함수들의 `semax_body` 증명을 뒷받침하기 위해서만 존재했습니다. 따라서 `G` 리스트는 VSU의 비공개 요소이며 Rocq의 불투명성 메커니즘으로 감춰집니다.

  StackVSU와 TriangVSU의 Externs, Imports, Exports를 살펴봅시다.

```coq (links := 4)
Eval hnf in VSU_Externs stackVSU. (* nil *)
Eval hnf in VSU_Imports stackVSU. (* malloc, free, exit *)
Eval hnf in VSU_Exports stackVSU. (* newstack, push, pop *)

Eval hnf in VSU_Externs triangVSU. (* nil *)
Eval hnf in VSU_Imports triangVSU. (* newstack, push, pop *)
Eval hnf in VSU_Exports triangVSU. (* triang *)
```

`stackVSU`와 `triangVSU`를 함께 링킹해 `stacktriangVSU1`을 만듭니다.

```coq (links := 5)
Definition stacktriangVSU1 := ltac:(linkVSUs stackVSU triangVSU).
```

VSU를 C=linkVSUs(A,B)처럼 링킹하면, C의 Imports는 A와 B의 Imports의 합집합에서 A와 B에 정의된 함수(및 extern)를 _뺀_ 것입니다. 예를 들어 newstack, push, pop은 triangVSU가 임포트하지만, stackVSU가 제공하므로 stacktriangVSU의 Imports에는 들어 있지 않습니다.

마찬가지로 C의 Exports는 A와 B의 Exports의 합집합입니다.

```coq (links := 6)
Eval simpl in VSU_Externs stacktriangVSU1. (* nil *)
Eval simpl in VSU_Imports stacktriangVSU1. (* malloc, free, exit *)
Eval simpl in VSU_Exports stacktriangVSU1. (* newstack, push, pop, triang *)
```

stack+triang을 하나의 모듈로 본다면, 클라이언트의 관점은 무엇일까요? (힌트: 클라이언트는 main.c이니, main()은 어떤 함수들을 호출할까요?) 클라이언트는 N의 삼각수를 계산합니다. 그러므로 이 모듈은 클라이언트에게 `newstack,push,pop`을 내보내지 말고 `triang`만 내보내야 합니다. 스택 함수들은 triang 함수를 뒷받침하기 위해서만 존재합니다.

triang만 내보내는 stack+triang VSU를 만들려면, stacktriangVSU1에서 시작해 클라이언트에게 감추고 싶은 세 함수를 비공개로 만듭니다. 다음과 같습니다.

```coq (links := 7)
Definition stacktriangVSU :=
 privatizeExports stacktriangVSU1
  [stack2._newstack; stack2._push; stack2._pop].
```

그렇게 하고 나면 이 새 VSU가 내보내는 것들을 살펴볼 수 있습니다.

```coq (links := 8)
Eval simpl in VSU_Exports stacktriangVSU. (* triang *)
```

다음으로 MallocFreeVSU를 살펴봅시다.

```coq (links := 9)
Eval hnf in VSU_Externs VSU_stdlib.MallocFreeVSU. (* malloc, free, exit *)
Eval hnf in VSU_Imports VSU_stdlib.MallocFreeVSU. (* nil *)
Eval hnf in VSU_Exports VSU_stdlib.MallocFreeVSU. (* malloc, free, exit *)
```

여기서 알 수 있는 것(VSU\_stdlib.v를 읽었다면 이미 알았을 내용)은 malloc, free, exit가 _외부_ 함수라는 점, 즉 우리가 검증하고 있는 C 프로그램 전체 안에서 구현되지 않는다는 점입니다. MallocFree 모듈(stdlib.c)이 이 함수들을 다시 내보내고 나면, 클라이언트(stackVSU 등)는 그 차이를 모른 채 이 함수들을 평범한 Imports로 취급합니다.

stacktriangVSU를 MallocFreeVSU와 링킹합니다. privateExports 단계도 따로 Definition을 만들 필요 없이 동시에 할 수 있습니다.

```coq (links := 10)
Time Definition coreVSU :=
   privatizeExports
   ltac:(linkVSUs stacktriangVSU VSU_stdlib.MallocFreeVSU)
  [stdlib._malloc; stdlib._free; stdlib._exit] .

Eval simpl in VSU_Externs coreVSU. (* malloc, free, exit *)
Eval simpl in VSU_Imports coreVSU. (* nil *)
Eval simpl in VSU_Exports coreVSU. (* triang *)
```

이것을 "core" VSU라고 부르는 데는 분명한 이유가 있습니다. main()을 제외한 모든 것이기 때문입니다. main()은 특별하게 다뤄야 합니다. `main` 함수는 다른 모듈에 있는 것까지 포함해 모든 전역 변수의 초깃값을 받는 함수이기 때문입니다. 이는 분리 논리가 이런 변수들을 다루는 방식의 한 특징일 뿐입니다.

따라서 "레시피"는 이렇습니다. 먼저 main을 제외한 모든 것을 포함하는 coreVSU를 구성하고, 그다음 main을 포함한 프로그램 전체인 whole\_prog를 구성합니다.

```coq (links := 11)
Time Definition whole_prog := ltac:(QPlink_progs (QPprog prog) (VSU_prog coreVSU)).
```

whole\_prog에서 핵심은 main을 _포함한_ 모든 전역 변수의 초기화 식이 이 안에 들어 있다는 점입니다.

`main`의 funspec은 사전 조건으로 `main_pre` `p` `z` `gv`를 가져야 합니다. 여기서

* `p`는 프로그램(예를 들어 모든 .c 파일을 함께 링킹한 것)이고,

* `z`는 바깥 세계의 초기 상태를 특징짓는 "외부 오라클"이며,

* `gv`는 늘 쓰는 전역 변수 매핑입니다.

stacktriang 프로그램은 바깥 세계와 상호작용하지 않으므로, 외부 오라클의 타입은 그냥 `unit`이면 되고 `z`로는 `tt`를 쓸 수 있습니다. 다시 말해, 우리는 이 프로그램의 모든 VSU에서 Espec으로 NullExtension.Espec을 사용해 왔고, `@OK_ty` `NullExtension.Espec` `=` `tt`입니다.

정의 `main_pre` `p` `z` `gv`는 프로그램 `p`의 초기화된 전역 변수를 모두 특징짓는 분리 논리 mpred를 계산합니다.

이 경우 `main_spec`의 사후 조건은 main이 10번째 삼각수를 반환한다고 말합니다.

```coq (links := 12)
Definition main_spec :=
 DECLARE _main
 WITH gv: globals
 PRE [ ] main_pre whole_prog tt gv
 POST[ tint ]
    PROP()
    RETURN (Vint (Int.repr 55))
    SEP(TT).
```

곧 `semax_body` `V` `G` `f_main` `main_spec`을 증명할 것입니다. 여기서 `f_main`은 main.c의 함수 본문이고, main\_spec은 바로 위의 funspec입니다.

```coq
Locate f_main. (* VC main2.f_main *)
```

semax\_body를 증명하려면 CompSpecs(@semax\_body의 암묵적 매개변수)가 필요합니다. 이것은 다른 모듈에서와 똑같이, 평소처럼 VC.main2.prog로부터 계산합니다.

```coq (links := 13)
#[export] Instance Compspecs: compspecs. make_compspecs VC.main2.prog. Defined.
```

이 `Instance`는 바로 위의 `Require` 문들보다 _뒤에_ 만드는 것이 중요합니다. 그래야 타입클래스 해결이 `VSU_stdlib.CompSpecs`, `VSU_stack.CompSpecs` 등이 아니라 이 `compspecs` 인스턴스를 찾게 됩니다.

`body_main` 보조정리에는 Vprog가 필요한데, 이 경우에는 프로그램 전체의 `varspecs`여야 합니다.

```coq (links := 14)
Definition Vprog: varspecs := QPvarspecs whole_prog.
```

main의 Gprog는 평소처럼 이 모듈의 모든 함수의 funspec에 이 모듈의 Imports를 더한 것입니다.

```coq (links := 15)
Definition Main_imports: funspecs := Spec_triang.TriangASI M.
Definition Main_Gprog : funspecs := Main_imports ++ [main_spec].
```

# body\_main의 증명
%%%
tag := "VSU_main-lab206"
file := "Proof-of-body-main"
number := false
%%%

`main`에 대한 `semax_body` 증명은 다른 증명들과 _거의_ 같지만, `start_function` 전에 `pose` `proof` `Core_VSU`를 한다는 점이 다릅니다. 이는 `start_function`에게 `Core_VSU`의 `mkInitPred` 보조정리들을 사용해 모든 전역 변수를 처리할 수 있다고 알려 줍니다.

```coq (links := 16)
Lemma body_main: semax_body Vprog Main_Gprog f_main main_spec.
Proof.
pose coreVSU.
start_function.
fold M. (* 이것이 왜 필요한지는 아래의 "연습문제: 삭제"를 참고하세요 *)
```

이제 사전 조건의 SEP 절은 `(Spec_stdlib.mem_mgr` `M` `gv;` `has_ext` `tt)` 입니다.

일반적으로는 상태 술어를 가진 VSU마다 절이 하나씩 있고, 여기에 외부 세계를 특징짓는 `has_ext` 절이 더해집니다. 입출력을 하지 않는 이 프로그램에서는 외부 세계가 자명하며, 유닛 값 `tt`로 특징지어집니다. 이 프로그램에서는 모듈 하나만 상태 술어를 가지는데, 바로 `mem_mgr` 술어를 가진 `stdlib` 모듈입니다. 그 술어는 `pose` `proof` `Core_VSU`로부터 신호를 받은 `start_function`이 SEP 절에 넣은 것입니다.

이제 평소처럼 함수 본문의 정확성을 증명하세요. `triang` 함수에 대한 `forward_call(XX)`로 시작합니다. 매개변수 XX는 여러분이 {ref "Spec_triang"}[Spec\_triang]의 `triang_spec`의 WITH 절에 무엇을 넣었는지에 따라 달라집니다.

```coq
(* 여기를 채우세요 *) Admitted.
```

연습문제: `body_main`의 증명을 마쳤다면, 되돌아가서 `body_main` 윗부분의 `fold` `M`을 지우고 `forward_call` 바로 다음 지점까지 진행해 보세요. 아마 여기에서 (fold M; cancel)로 증명할 수 있는 추가 증명 의무가 보일 것입니다. 이를 보면 함수 맨 위에 있는 `fold` `M`이 왜 유용한지 알 수 있습니다.

# Main 컴포넌트와 전체 컴포넌트
%%%
tag := "VSU_main-lab207"
file := "The-Main-Component-the-Whole-Component"
number := false
%%%

여기에는 서로 다른 개념(과 타입)이 여럿 있습니다.

* `Clight.program`은 clightgen이 만들어 내는 Clight 프로그램의 추상 구문 트리(AST)입니다.

* `QP.program`은 그 AST의 다른 버전으로, Rocq 안에서 계산으로 링킹하기에 더 효율적입니다.

* `Component`는 QP.program에 대한 정확성 증명(및 기타 성질의 증명)의 모음입니다.

* `VSU`는 내부 funspec이 Rocq의 추상화 메커니즘(sigT)으로 감춰지고, 컴포넌트의 varspecs가 표준 형태로 되어 있는 `Component`입니다.

보통의 모듈과 달리 main.c(또는 main()이 들어 있는 모듈)는 VSU로 만들지 않습니다. 이 모듈은 다른 모든 모듈의 "varspecs"(즉 전역 변수 초기화 식의 명세)를 임포트하므로 약간 비표준적이기 때문입니다. 대신 `Component`를 만듭니다.

```coq (links := 17)
Definition MainComp:  MainCompType nil ltac:(QPprog prog) coreVSU whole_prog (snd main_spec) emp.
Proof.
mkComponent prog.
```

이제 Main 모듈의 각 함수마다, (보통의 컴포넌트에서) `mkVSU` 뒤에 하던 것과 똑같이 solve\_SF\_internal을 하나씩 둡니다.

```coq (links := 18)
- solve_SF_internal body_main.
Qed.
```

(위의) MainCompType의 인자는 다음과 같습니다.

* nil: main()이 시스템 호출을 직접 부르는 경우에 대비한 Main의 Externs입니다(이 경우에는 하나도 없습니다).

* (QPprog prog): main.c 프로그램입니다.

* coreVSU: main.c를 제외한 프로그램 전체의 VSU입니다.

* whole\_prog: main.c+core를 포함한 프로그램 전체입니다.

* snd main\_spec: main 함수의 funspec입니다.

* emp: main.c의 모든 전역 변수를 분리 논리로 특징지은 것입니다(이 경우에는 전역 변수가 하나도 없습니다).

Main 컴포넌트를 만들었으니, 이것을 coreVSU와 링킹해 프로그램 전체에 대응하는 Component를 구성합니다.

```coq (links := 19)
Lemma WholeComp: WholeCompType coreVSU MainComp.
Proof. proveWholeComponent. Qed.
```

# 건전성!
%%%
tag := "VSU_main-lab208"
file := "Soundness"
number := false
%%%

```coq
Import SeparationLogicSoundness.VericMinimumSeparationLogic.CSHL_Defs.
Require Import VST.veric.SequentialClight.
```

VST의 프로그램 논리는 Clight의 연산 의미론에 대해 건전하다는 것이 증명되어 있습니다. 이것은 다음을 뜻합니다.

* 어떤 프로그램이 자신의 명세를 만족한다는 것을 VST에서 증명하면(`@semax_prog` `Espec` `CompSpecs` `prog` `init` `V` `G`로 표기),

* 그 프로그램은 (CompCert Clight의 연산 의미론에서) 그 명세대로 동작합니다.

```coq
About semax_prog. (*
   semax_prog : forall {Espec : OracleKind},
          compspecs -> Clight.program -> OK_ty -> varspecs -> funspecs -> Prop *)
```

`semax_prog`는 기본적으로 prog의 모든 함수 본문이 G에 있는 자신의 funspec을 만족하며, 그 밖의 유용한 부수 조건들도 성립한다는 뜻입니다.

어떤 프로그램에 대해 `semax_prog`를 증명하기만 하면, 다음 건전성 정리를 적용해 그 프로그램이 올바르게 실행된다는 것을 증명할 수 있습니다.

```coq
Check whole_program_sequential_safety_ext.
```

복잡한 정리 진술이지만, 주된 전제는 다음이고,

* `semax_prog` `prog` `initial_oracle` `V` `G`

이는 "프로그램이 올바름을 증명했다"는 뜻입니다. 주된 결론은 다음이며,

* `step_lemmas.dry_safeN` `...`

이는 "프로그램이 안전하게 실행되고, 명세된 대로 외부 환경과 올바르게 상호작용한다"는 뜻입니다.

VSU 시스템에서 우리가 원하는 것은, 이 VSU들을 (MainComponent와) 모두 함께 링킹해 얻은 C 프로그램이 `semax_prog`를 만족한다는 증명입니다. 그 정리가 바로 여기 있습니다.

```coq (links := 20)
Lemma WholeProgSafe: WholeProgSafeType WholeComp tt.
Proof. proveWholeProgSafe. Qed.
```

그리고 WholeProgSafeType을 펼쳐 보면 방금 무엇을 증명했는지 확인할 수 있습니다.

```coq (links := 21)
Eval red in (WholeProgSafeType WholeComp tt).
(*   {G : funspecs
       | semax_prog (prog_of_component WholeComp) tt (QPvarspecs whole_prog) G} *)
```

다시 말해, WholeComponent에 대응하는 Clight 프로그램이 올바르다고 증명되게 하는 (프로그램의 모든 함수에 대한) funspec의 완전한 집합 `G`가 존재한다는 것입니다. 이제 `whole_program_sequential_safety_ext`를 적용하면 프로그램이 올바르게 실행된다는 따름정리를 얻을 수 있습니다.

## 다음 장: {ref "VSU_stdlib2"}[VSU\_stdlib2]
%%%
tag := "VSU_main-lab209"
number := false
%%%

```coq
(* 2026-08-24 10:27 *)
```

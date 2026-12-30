// QuickChickTool: QuickChick 명령줄 도구: 이 판의 몫. 본문은 /common/qc/quickchicktool.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/qc/quickchicktool.typ": quickchicktool
#show: chapter
#let linked = link-table(read("quickchicktool.links.tsv"))

#let ids = (
  "QuickChickTool": <qc-QuickChickTool>,
  "개요": <qc-QuickChickTool-lab103>,
  "산술식": <qc-QuickChickTool-lab104>,
  "QuickChick 테스트 표기": <qc-QuickChickTool-lab105>,
  "섹션": <qc-QuickChickTool-lab106>,
  "변이 테스팅": <qc-QuickChickTool-lab107>,
  "저수준 스택 기계": <qc-QuickChickTool-lab108>,
  "QuickChick 명령줄 도구의 플래그": <qc-QuickChickTool-lab109>,
)

#let parts = (
  // QuickChickTool
  // 개요
  "개요 1": [
이 장에서는 지금까지 본 예제보다 규모가 큰 프로젝트의 테스팅을 지원하는 QuickChick 명령줄 도구를 소개합니다. 이 명령줄 도구는 다음과 같은 유용한 기능을 제공합니다.
],
  "개요 2": [
이 장은 명령줄 도구를 다루기 때문에 대부분의 SF 장과는 읽는 느낌이 조금 다릅니다. 이 장에서 다루는 코드는 고수준 식 언어를 저수준 스택 기계로 옮기는 간단한 컴파일러로, QuickChick 저장소의 `stack-compiler` 디렉터리(#link("https://github.com/QuickChick/QuickChick/tree/master/examples/stack-compiler"))에 있습니다. 이 코드는 두 파일로 나뉘어 있는데, `Exp.v`에는 고수준 식 언어가, `Stack.v`에는 저수준 스택 기계와 컴파일러가 들어 있습니다. 이 장의 본문은 여러분이 그 디렉터리를 `qc`의 하위 디렉터리로 복사해 두었다고 가정하며, 명령줄에 무엇을 입력해야 하는지, 또 그 하위 디렉터리의 어디를 봐야 하는지를 필요할 때마다 알려 줍니다.
],
  "개요 3": ```
quickChick -color -top Stack
```,
  "개요 4": [
`-color` 플래그는 출력을 읽기 쉽도록 특정 줄에 색을 입힙니다. `-top` 플래그는 컴파일에 쓰일 이름공간을 지정하며, `_CoqProject` 파일에 있는 `-R` 또는 `-Q` 명령과 같아야 합니다. 이 명령을 실행하면 터미널에 꽤 많은 출력이 나올 것입니다.
],
  "개요 5": ```
    Testing mutant 2 (./Exp.v: line 20): Plus-copy-paste-error
```,
  "개요 6": ```
    Testing base...
    make -f Makefile.coq
    make[1]: Entering directory '/home/lemonidas/sfdev/qc/_qc_stack-compiler.tmp'
    COQDEP VFILES
    COQC Exp.v
    COQC Stack.v
    COQC QuickChickTop.v
    make[1]: Leaving directory '/home/lemonidas/sfdev/qc/_qc_stack-compiler.tmp'
    Checking Exp.optimize_correct_prop...
    +++ Passed 10000 tests (0 discards)
    Checking Stack.compiles_correctly...
    +++ Passed 10000 tests (0 discards)
```,
  "개요 7": [
이 장의 뒷부분에서 보겠지만, `QuickChick` 명령줄 도구는 소스에서 `QuickChick` 테스트를 모아 효율적인 단 한 번의 추출로 한꺼번에 실행합니다. 이를 위해 도구는 모든 파일(여기서는 `Exp.v`와 `Stack.v`)을 현재 디렉터리의 "형제"인 새 하위 디렉터리에 복사합니다(즉 `quickChick`을 실행한 디렉터리와 새 디렉터리가 같은 부모 디렉터리의 하위 디렉터리입니다). 이 새 디렉터리의 이름은 항상 `_qc_<DIRNAME>.tmp`입니다. `QuickChick`은 실행할 모든 테스트와 추가 추출 지시문을 담은 새 파일 `QuickChickTop.v`도 만들어 냅니다.
],
  "개요 8": [
`QuickChick` 명령줄 도구의 출력을 따라가 보면, 도구가 하는 일은 `_qc_stack-compiler.tmp`의 모든 것을 컴파일하는 것뿐입니다. 이때 원래 개발의 `Makefile`은 그대로 쓰고, `_CoqProject`는 새 파일 `QuickChickTop.v`를 포함하도록 수정해서 씁니다. 이 컴파일 과정에서 필요한 모든 파일이 _개별_ OCaml 모듈로 추출되고, 이 모듈들은 다시 `ocamlbuild`로 컴파일된 뒤 실행됩니다. 서로 다른 OCaml 모듈로 따로 추출하기 때문에, 새로 추출한 모듈이 실제로 달라졌는지를 판별해 그에 따라 다시 컴파일할지 말지를 정할 수 있습니다. 덕분에 서로 다른 변이체 사이에서도, 또 `quickChick`을 여러 번 호출할 때에도 컴파일 작업을 재사용할 수 있습니다!
],
  // 산술식
  "산술식 1": [
`stack-compiler` 하위 디렉터리의 코드는 `Exp`와 `Stack`이라는 두 모듈로 이루어져 있고, 각 모듈에는 여러 정의와 속성이 들어 있습니다. 맨 위의 몇몇 `Import` 다음에, `Exp` 모듈은 _섹션 선언_으로 시작합니다.
],
  "산술식 2": ```coq
(*! Section arithmetic_expressions *)
```,
  "산술식 3": [
quickChick 섹션이 무엇이고 어떻게 쓰는지는 이 장의 뒷부분에서 설명합니다.
],
  "exp": linked(1)[```coq
Inductive exp : Type :=
  | ANum : nat → exp
  | APlus : exp → exp → exp
  | AMinus : exp → exp → exp
  | AMult : exp → exp → exp.
```],
  "산술식 4": [
단순한 데이터 타입인 `exp`에 대해서는 QuickChick이 생성기, 축소기, 프린터를 자동으로 유도해 줄 수 있습니다.
],
  "산술식 5": ```coq
QCDerive (Arbitrary, Show) for exp.
```,
  "eval": linked(2)[```coq
Fixpoint eval (e : exp) : nat :=
  match e with
  | ANum n ⇒ n
  | APlus e₁ e₂ ⇒ (eval e₁) + (eval e₂)
  | AMinus e₁ e₂  ⇒ (eval e₁) - (eval e₂)
  | AMult e₁ e₂ ⇒ (eval e₁) × (eval e₂)
  end.
```],
  "optimize": linked(3)[```coq
Fixpoint optimize (e : exp) : exp :=
  match e with
  | ANum n ⇒ ANum n
  | APlus e (ANum 0)  ⇒ optimize e
  | APlus (ANum 0) e  ⇒ optimize e
  | APlus e₁ e₂ ⇒ APlus (optimize e₁) (optimize e₂)
  | AMinus e (ANum 0) ⇒ optimize e
  | AMinus e₁ e₂ ⇒ AMinus (optimize e₁) (optimize e₂)
  | AMult e₁ e₂ ⇒ AMult (optimize e₁) (optimize e₂)
  end.
```],
  "optimize_correct_prop": [
#linked(4)[```coq
Definition optimize_correct_prop (e : exp) := eval (optimize e) = eval e?.
```]

```coq
(*! QuickChick optimize_correct_prop. *)
```
],
  "산술식 6": ```
    QuickChecking optimize_correct_prop
    +++ Passed 10000 tests (0 discards)
```,
  "산술식 7": [
== QuickChick 테스트 표기 <qc-QuickChickTool-lab105>
],
  "산술식 8": [
앞 장들에서는 `QuickChick` 명령을 주석 안에 넣어 두고, 독자가 주석을 풀어 직접 실행해 보도록 권했습니다. 권 전체를 컴파일할 때 테스트를 하나하나 전부 실행하지 않으려고 그렇게 한 것입니다. `QuickChick` 명령을 주석 처리하지 않고 그대로 두면, 테스트마다 그 지점까지의 권 전체를 추출하고, 추출한 OCaml 코드를 컴파일하고, 테스트를 실행한 뒤(성공하는 경우 기본값으로 최대 10000번), 결과를 보고하게 됩니다. 이 과정은 작은 개발에서는 대개 충분하지만, 큰 Rocq 파일이나 여러 파일로 이루어진 개발, 또는 테스트해야 할 속성이 많은 경우에는 금세 감당할 수 없게 됩니다.
],
  "산술식 9": [
명령줄 도구의 주요 기능 하나는 모든 QuickChick 명령을 모아 추출과 컴파일을 _단 한 번_만 수행하고, 모든 테스트의 결과를 보고하는 것입니다. 이는 특별한 QuickChick 표기로 이루어집니다.
],
  "산술식 10": [
이 QuickChick 주석은 파일 안의 다른 모든 QuickChick 전용 표기와 마찬가지로 느낌표로 시작한다는 점에 주목하세요. _느낌표로 시작하는 주석은 QuickChick 명령줄 도구의 파서에게 특별한 의미가 있으며, 테스트나 섹션, 변이체를 나타냅니다_.
],
  "산술식 11": [
위 표기는 속성 `optimize_correct_prop`의 테스트를 정의합니다. 단순하게 하기 위해, 각 테스트 표기에는 `optimize_correct_prop`처럼 _이름이 붙은_ 속성이 있어야 합니다. 즉, 파일 안에서 직접 실행할 때는 아래와 같은 명령도 잘 실행되지만, 명령줄 도구에서는 테스트 표기에 정의된 상수를 써야 합니다.
],
  "산술식 12": ```coq
QuickChick (fun e ⇒ eval (optimize e) = eval e?).
```,
  // 섹션
  "섹션 1": [
큰 개발을 진행하는 도중에는 지금 한창 고치고 있는 부분에 테스트를 집중할 수 있으면 유용합니다. 예를 들어 고수준 언어의 최적화기를 이리저리 손보고 있다면, 코드 생성기의 (이미 성공하는) 테스트를 다시 실행하느라 시간을 쓰는 것은 바람직하지 않습니다. 바로 이럴 때 QuickChick의 섹션이 필요합니다.
],
  "섹션 2": [
QuickChick에는 두 가지 섹션 선언이 있습니다. `Exp` 모듈의 첫 번째 섹션 선언은 단순히 "arithmetic\_expressions"라는 이름으로 식별할 수 있는 새 블록의 시작을 정의합니다.
],
  "섹션 3": ```coq
(*! Section arithmetic_expressions *)
```,
  "섹션 4": ```coq
(*! Section optimizations *)(*! extends arithmetic_expressions *)
```,
  "섹션 5": ```
quickChick -color -top Stack -s optimizations
```,
  "섹션 6": ```
    Testing base...
    make -f Makefile.coq
    make[1]: Entering directory '/home/lemonidas/sfdev/qc/_qc_stack-compiler.tmp'
    COQDEP VFILES
    COQC Exp.v
    COQC Stack.v
    COQC QuickChickTop.v
    make[1]: Leaving directory '/home/lemonidas/sfdev/qc/_qc_stack-compiler.tmp'
    Checking Exp.optimize_correct_prop...
    +++ Passed 10000 tests (0 discards)
    ... etc ...
```,
  "섹션 7": [
표준 인자(`-color`, `-top` `Stack`)에 더해, `-s` 플래그로 `optimizations` 섹션에만 관심이 있다고 지정했습니다. 그래서 이번에는 기준 개발을 테스트할 때 `optimizations`에 있는 테스트 하나만 실행되었습니다.
],
  // 변이 테스팅
  "변이 테스팅 1": [
QuickChick 명령줄 도구의 마지막 주요 기능은 _변이 테스팅_입니다.
],
  "변이 테스팅 2": [
소프트웨어 산출물을 무작위 테스팅할 때 자연스럽게 떠오르는 질문은, 그 테스팅이 정말 좋은 테스팅인가 하는 것입니다. 속성이 10000번의 테스트를 통과한 것은 모든 것이 올바르기 때문일까요, 아니면 입력 공간을 충분히 다루지 못했기 때문일까요? 테스팅은 얼마나 해야 충분할까요? 변이 테스팅은 테스트하는 산출물이나 속성에 일부러 버그를 집어넣은 뒤 테스트가 그 버그를 찾아내는지 확인함으로써 이런 질문에 답하는 데 쓸 수 있습니다.
],
  "변이 테스팅 3": ```coq
(*! *)
  | APlus e₁ e₂ ⇒ (eval e₁) + (eval e₂)
(*!! Plus-copy-paste-error *)
(*! | APlus e₁ e₂ => (eval e₁) + (eval e₁) *)
```,
  "변이 테스팅 4": [
QuickChick 변이체는 세 부분으로 이루어집니다. 첫째는 변이체의 시작을 나타내는 표기입니다. 이 표기는 항상 똑같습니다.
],
  "변이 테스팅 5": ```coq
(*! *)
```,
  "변이 테스팅 6": [
그다음에는 변이체의 이름을 선택적으로 (하지만 되도록) 붙일 수 있는데, 파서를 돕기 위해 느낌표 두 개로 시작합니다.
],
  "변이 테스팅 7": ```coq
(*!! Plus-copy-paste-error *)
```,
  "변이 테스팅 8": [
마지막으로, 원래 코드의 변이를 각각 느낌표 하나짜리 QuickChick 표기에 담아 넣습니다. 변이 코드는 원래 코드를 글자 그대로 대체할 수 있어야 합니다. 여기서는 복사·붙여넣기 실수로 덧셈의 두 피연산자 모두에서 `e₁`을 평가하게 되었습니다.
],
  "변이 테스팅 9": ```coq
(*! *)
  | AMinus e (ANum 0) ⇒ optimize e
(*!! Minus-Reverse *)
(*!
  | AMinus (ANum 0) e => optimize e
*)
```,
  "변이 테스팅 10": ```
quickChick -color -top Stack -s optimizations
```,
  "변이 테스팅 11": ```
    Testing mutant 0 (./Exp.v: line 35): Minus-Reverse
    make -f Makefile.coq
    make[1]: Entering directory '/home/lemonidas/sfdev/qc/_qc_stack-compiler.tmp'
    COQDEP VFILES
    COQC Exp.v
    COQC Stack.v
    COQC QuickChickTop.v
    make[1]: Leaving directory '/home/lemonidas/sfdev/qc/_qc_stack-compiler.tmp'
    AMinus (ANum 0) (ANum 1)
    Checking Exp.optimize_correct_prop...
    *** Failed after 13 tests and 4 shrinks. (0 discards)

    Testing mutant 1 (./Exp.v: line 20): Plus-copy-paste-error
    make -f Makefile.coq
    make[1]: Entering directory '/home/lemonidas/sfdev/qc/_qc_stack-compiler.tmp'
    COQDEP VFILES
    COQC Exp.v
    COQC Stack.v
    COQC QuickChickTop.v
    make[1]: Leaving directory '/home/lemonidas/sfdev/qc/_qc_stack-compiler.tmp'
    APlus (ANum 1) (ANum 0)
    Checking Exp.optimize_correct_prop...
    *** Failed after 5 tests and 3 shrinks. (0 discards)
    All tests produced the expected results
```,
  // 저수준 스택 기계
  "sinstr": linked(5)[```coq
Inductive sinstr : Type :=
| SPush : nat → sinstr
| SPlus : sinstr
| SMinus : sinstr
| SMult : sinstr.
```],
  "execute": linked(6)[```coq
Fixpoint execute (stack : list nat) (prog : list sinstr) : list nat :=
  match (prog, stack) with
  | (nil,             _           ) ⇒ stack
  | (SPush n::prog',  _           ) ⇒ execute (n::stack) prog'
  | (SPlus::prog',    m::n::stack') ⇒ execute ((m+n)::stack') prog'
  | (SMinus::prog',   m::n::stack') ⇒ execute ((m-n)::stack') prog'
  | (SMult::prog',    m::n::stack') ⇒ execute ((m×n)::stack') prog'
  | (_::prog',        _           ) ⇒ execute stack prog'
  end.
```],
  "compile": linked(7)[```coq
Fixpoint compile (e : exp) : list sinstr :=
  match e with
  | ANum n ⇒ [SPush n]
  | APlus  e₁ e₂ ⇒ compile e₁ ++ compile e₂ ++ [SPlus]
  | AMinus e₁ e₂ ⇒ compile e₁ ++ compile e₂ ++ [SMinus]
  | AMult  e₁ e₂ ⇒ compile e₁ ++ compile e₂ ++ [SMult]
  end.
```],
  "저수준 스택 기계 1": [
위의 컴파일 과정에서 우리는 초보 컴파일러 작성자가 흔히 하는 실수를 저질렀습니다. (QuickChick을 실행하지 않고도 찾아낼 수 있나요?)
],
  "compiles_correctly": linked(8)[```coq
Definition compiles_correctly (e : exp) := (execute [] (compile e)) = [eval e]?.

(*! QuickChick compiles_correctly. *)
```],
  "저수준 스택 기계 2": ```
===>
    QuickChecking compiles_correctly
    AMinus (ANum 0) (ANum 1)
    *** Failed after 3 tests and 2 shrinks. (0 discards)
```,
  "저수준 스택 기계 3": ```coq
Fixpoint compile (e : exp) : list sinstr :=
  match e with
  | ANum n ⇒ [SPush n]
(*! *)
| APlus  e₁ e₂ ⇒ compile e₂ ++ compile e₁ ++ [SPlus]
  | AMinus e₁ e₂ ⇒ compile e₂ ++ compile e₁ ++ [SMinus]
  | AMult  e₁ e₂ ⇒ compile e₂ ++ compile e₁ ++ [SMult]
(*!! Wrong associativity *)
(*!
  | APlus  e₁ e₂ => compile e₁ ++ compile e₂ ++ SPlus
  | AMinus e₁ e₂ => compile e₁ ++ compile e₂ ++ SMinus
  | AMult  e₁ e₂ => compile e₁ ++ compile e₂ ++ SMult
*)
  end.
```,
  "저수준 스택 기계 4": [
이제 다른 명령을 실행해 `compiles_correctly`를 테스트할 수 있습니다. `-s` `stack`을 써서 `stack` 섹션만 검사합니다.
],
  "저수준 스택 기계 5": ```
quickChick -color -top Stack -s stack
```,
  "저수준 스택 기계 6": ```
    Testing base...
    make -f Makefile.coq
    make[1]: Entering directory '/home/lemonidas/sfdev/qc/_qc_stack-compiler.tmp'
    COQDEP VFILES
    COQC Exp.v
    COQC Stack.v
    COQC QuickChickTop.v
    make[1]: Leaving directory '/home/lemonidas/sfdev/qc/_qc_stack-compiler.tmp'
    Checking Stack.compiles_correctly...
    +++ Passed 10000 tests (0 discards)

    Testing mutant 0 (./Stack.v: line 33): Wrong associativity
    make -f Makefile.coq
    make[1]: Entering directory '/home/lemonidas/sfdev/qc/_qc_stack-compiler.tmp'
    COQDEP VFILES
    COQC Stack.v
    COQC QuickChickTop.v
    make[1]: Leaving directory '/home/lemonidas/sfdev/qc/_qc_stack-compiler.tmp'
    AMinus (ANum 0) (ANum 1)
    Checking Stack.compiles_correctly...
    *** Failed after 5 tests and 6 shrinks. (0 discards)

    Testing mutant 1 (./Exp.v: line 20): Plus-copy-paste-error
    make -f Makefile.coq
    make[1]: Entering directory '/home/lemonidas/sfdev/qc/_qc_stack-compiler.tmp'
    COQDEP VFILES
    COQC Exp.v
    COQC Stack.v
    COQC QuickChickTop.v
    make[1]: Leaving directory '/home/lemonidas/sfdev/qc/_qc_stack-compiler.tmp'
    APlus (ANum 0) (ANum 1)
    Checking Stack.compiles_correctly...
    *** Failed after 5 tests and 2 shrinks. (0 discards)
    All tests produced the expected results
```,
  "저수준 스택 기계 7": [
주 속성은 성공하지만, 두 변이체(확장 때문에 포함된 `arithmetic_expressions`의 변이체와 `stack`의 변이체)는 모두 실패하는 것을 볼 수 있습니다.
],
  "저수준 스택 기계 8": [
== QuickChick 명령줄 도구의 플래그 <qc-QuickChickTool-lab109>
],
  "저수준 스택 기계 9": [
도구의 플래그에 대한 자세한 정보는 #link(<qc-QuickChickInterface>)[QuickChickInterface]에 있는 참조 매뉴얼을 보세요.
],
  "저수준 스택 기계 10": ```coq
(* 2026-08-24 10:31 *)
```,
)

#quickchicktool(..side(ids, parts))

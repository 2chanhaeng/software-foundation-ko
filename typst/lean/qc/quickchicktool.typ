// QuickChickTool: QuickChick 명령줄 도구: 이 판의 몫. 본문은 /common/qc/quickchicktool.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/qc/quickchicktool.typ": quickchicktool
#show: chapter

#let ids = (
  "QuickChickTool": <qc-QuickChickTool>,
  "개요": <qc-QuickChickTool--1>,
  "산술식": <qc-QuickChickTool--2>,
  "QuickChick 테스트 표기": <qc-QuickChickTool--3>,
  "섹션": <qc-QuickChickTool--4>,
  "변이 테스팅": <qc-QuickChickTool--5>,
  "저수준 스택 기계": <qc-QuickChickTool--6>,
  "QuickChick 명령줄 도구의 플래그": <qc-QuickChickTool--7>,
)

#let tokens = (
  "Exp.v": (body: [`Exp.lean`], batchim: true),
  "Stack.v": (body: [`Stack.lean`], batchim: true),
  "quickChick": (body: [`qctool`], batchim: true, rieul: true),
  "APlus e₁ e₂": (body: [`plus e₁ e₂`], batchim: false),
  "Push": (body: [`push`], batchim: false),
  "eval e": (body: [`e.eval`], batchim: true, rieul: true),
  "장 제목": (body: [QuickChickTool: 명령줄 도구 qctool], batchim: false),
)

#let parts = (
  // QuickChickTool
  // 개요
  "개요 1": [
이 장에서는 지금까지 본 예제보다 규모가 큰 프로젝트의 테스팅을 지원하는 명령줄 도구 `qctool`을 소개합니다. 원문이 소개하는 것은 QuickChick의 명령줄 도구인데, Plausible에는 그런 도구가 없어서 이 한국어판이 같은 일을 하는 도구를 Lean으로 만들었습니다. 이 명령줄 도구는 다음과 같은 유용한 기능을 제공합니다.
],
  "개요 2": [
이 장은 명령줄 도구를 다루기 때문에 대부분의 SF 장과는 읽는 느낌이 조금 다릅니다. 이 장에서 다루는 코드는 고수준 식 언어를 저수준 스택 기계로 옮기는 간단한 컴파일러로, 이 한국어판 저장소(#link(REPOSITORY-URL))의 `lean/qctool/examples/stack-compiler` 디렉터리에 있습니다. 원문이 쓰는 QuickChick 저장소의 `stack-compiler` 예제(#link("https://github.com/QuickChick/QuickChick/tree/master/examples/stack-compiler"))를 Lean으로 옮긴 것입니다. 이 코드는 두 파일로 나뉘어 있는데, `Exp.lean`에는 고수준 식 언어가, `Stack.lean`에는 저수준 스택 기계와 컴파일러가 들어 있습니다. `stack-compiler`는 Plausible과 `qctool`을 의존성으로 받는 Lake 프로젝트여서, 그 디렉터리에서 `lake exe qctool`로 도구를 실행할 수 있습니다(도구의 자세한 사용법은 `lean/qctool/README.md`에 있습니다). 이 장의 본문은 명령줄에 무엇을 입력해야 하는지, 또 그 디렉터리의 어디를 봐야 하는지를 필요할 때마다 알려 줍니다.
],
  "개요 3": ```
lake exe qctool -color -seed 42
```,
  "개요 4": [
`-color` 플래그는 출력을 읽기 쉽도록 특정 줄에 색을 입힙니다. `-seed` 플래그는 무작위 시드를 고정해 실행할 때마다 같은 테스트 입력이 생성되게 합니다. 이 장에 실린 출력은 모두 `-seed 42`로 얻은 것이어서, 여러분이 실행해도 같은 반례가 나옵니다. 원문의 QuickChick 도구는 `-top` 플래그로 프로젝트의 논리 경로(`_CoqProject`의 `-R`이나 `-Q`에 적은 이름)를 받지만, `qctool`은 모듈 이름을 파일 경로에서 알아내므로 이런 플래그가 필요 없습니다. 이 명령을 실행하면 터미널에 꽤 많은 출력이 나올 것입니다.
],
  "개요 5": ```
    Testing mutant 0 (./Exp.lean: line 23): Plus-copy-paste-error
```,
  "개요 6": ```
    Testing base...
    lake build
    Built Exp
    Built Stack
    lake env lean --run QCTop.lean
    Checking Exp.optimizeCorrectProp...
    +++ Passed 100 tests (0 discards)
    Checking Stack.compilesCorrectly...
    +++ Passed 100 tests (0 discards)
```,
  "개요 7": [
이 장의 뒷부분에서 보겠지만, `qctool`은 소스에서 테스트 표기를 모아 단 한 번의 빌드로 한꺼번에 실행합니다. 이를 위해 도구는 프로젝트의 모든 파일(여기서는 `Exp.lean`과 `Stack.lean`)을 현재 디렉터리의 "형제"인 새 하위 디렉터리에 복사합니다(즉 `qctool`을 실행한 디렉터리와 새 디렉터리가 같은 부모 디렉터리의 하위 디렉터리입니다). 이 새 디렉터리의 이름은 항상 `_qc_<DIRNAME>.tmp`입니다. `qctool`은 실행할 모든 테스트를 담은 새 파일 `QCTop.lean`도 만들어 냅니다.
],
  "개요 8": [
`qctool`의 출력을 따라가 보면, 도구가 하는 일은 `_qc_stack-compiler.tmp`에서 명령 두 개를 실행하는 것뿐입니다. 먼저 `lake build`로 프로젝트를 원래 설정 그대로 빌드합니다. `Built` 줄은 Lake가 실제로 다시 컴파일한 모듈입니다. 다음으로 `lake env lean --run QCTop.lean`으로 테스트를 실행합니다. `QCTop.lean`은 프로젝트의 모듈을 가져와 테스트를 차례로 실행하는 `main` 함수를 담은 Lean 파일이고, `lean --run`은 이 `main`을 Lean의 인터프리터로 실행합니다. 도구는 내용이 바뀐 파일만 다시 쓰고, Lake는 모듈의 빌드 결과를 복사본 안의 캐시(`.lake/qctool-cache`)에 모아 두므로, 전에 빌드한 적이 있는 내용의 모듈은 다시 컴파일하지 않고 캐시에서 꺼내 씁니다. 덕분에 서로 다른 변이체 사이에서도, 또 `qctool`을 여러 번 호출할 때에도 컴파일 작업을 재사용할 수 있습니다!
],
  // 산술식
  "산술식 1": [
`stack-compiler` 하위 디렉터리의 코드는 `Exp`와 `Stack`이라는 두 모듈로 이루어져 있고, 각 모듈에는 여러 정의와 속성이 들어 있습니다. 맨 위의 `import`와 `open` 다음에, `Exp` 모듈은 _섹션 선언_으로 시작합니다.
],
  "산술식 2": [
```lean
namespace QC.QuickChickTool

open Plausible
```

```lean
/-? section arithmetic_expressions -/
```
],
  "산술식 3": [
`qctool`의 섹션이 무엇이고 어떻게 쓰는지는 이 장의 뒷부분에서 설명합니다. Lean의 `section` 명령과는 상관이 없습니다.
],
  "exp": ```lean
inductive Exp where
  | num : Nat → Exp
  | plus : Exp → Exp → Exp
  | minus : Exp → Exp → Exp
  | mult : Exp → Exp → Exp
```,
  "산술식 4": [
단순한 데이터 타입인 `Exp`에 대해서는 생성기(`Arbitrary`)와 축소기(`Shrinkable`)는 Plausible이, 프린터(`Repr`)는 Lean이 자동으로 유도해 줄 수 있습니다.
],
  "산술식 5": ```lean
deriving instance Repr, Arbitrary, Shrinkable for Exp
```,
  "eval": ```lean
namespace Exp

def eval : Exp → Nat
  | num n => n
  | plus e₁ e₂ => eval e₁ + eval e₂
  | minus e₁ e₂ => eval e₁ - eval e₂
  | mult e₁ e₂ => eval e₁ * eval e₂
```,
  "optimize": ```lean
def optimize : Exp → Exp
  | num n => num n
  | plus e (num 0) => optimize e
  | plus (num 0) e => optimize e
  | plus e₁ e₂ => plus (optimize e₁) (optimize e₂)
  | minus e (num 0) => optimize e
  | minus e₁ e₂ => minus (optimize e₁) (optimize e₂)
  | mult e₁ e₂ => mult (optimize e₁) (optimize e₂)
```,
  "optimize_correct_prop": [
```lean
def optimizeCorrectProp (e : Exp) : Bool := eval (optimize e) = eval e
```

```lean
/-? test optimizeCorrectProp -/
```
],
  "산술식 6": ```
    Checking Exp.optimizeCorrectProp...
    +++ Passed 100 tests (0 discards)
```,
  "산술식 7": [
== 테스트 표기 <qc-QuickChickTool--3>
],
  "산술식 8": [
앞 장들에서는 `#test`나 `#eval Testable.check`를 파일 안에 그대로 두었습니다. 이렇게 하면 파일을 컴파일할 때마다, 그리고 편집기가 파일을 다시 검사할 때마다 그 자리에서 테스트가 실행되고(성공하는 경우 기본값으로 100번), 결과가 보고됩니다. 이 방식은 작은 개발에서는 대개 충분하지만, 큰 Lean 파일이나 여러 파일로 이루어진 개발, 또는 테스트해야 할 속성이 많은 경우에는 금세 감당할 수 없게 됩니다. 코드를 고칠 때마다 테스트가 전부 다시 실행되기 때문입니다.
],
  "산술식 9": [
명령줄 도구의 주요 기능 하나는 모든 테스트를 모아 빌드를 _단 한 번_만 수행하고, 모든 테스트의 결과를 보고하는 것입니다. 이는 특별한 주석 표기로 이루어집니다. 표기로 적은 테스트는 파일을 컴파일할 때는 실행되지 않고, 도구를 실행할 때만 실행됩니다.
],
  "산술식 10": [
이 테스트 표기는 파일 안의 다른 모든 `qctool` 전용 표기와 마찬가지로 `/-?`로 시작하는 블록 주석이라는 점에 주목하세요. _물음표로 시작하는 블록 주석은 `qctool`의 파서에게 특별한 의미가 있으며, 테스트나 섹션, 변이체를 나타냅니다_. Lean에게는 평범한 주석이므로, 표기가 들어 있는 파일도 표기가 없는 것처럼 그대로 컴파일됩니다. 원문 QuickChick의 표기는 느낌표로 시작하는 Rocq 주석 `(*! … *)`입니다. 하지만 Lean에서 `/-!`로 시작하는 블록 주석은 모듈 문서 주석이고 `/--`로 시작하는 블록 주석은 선언 문서 주석이어서, `qctool`은 Lean이 따로 쓰지 않는 물음표를 골랐습니다.
],
  "산술식 11": [
위 표기는 속성 `optimizeCorrectProp`의 테스트를 정의합니다. 단순하게 하기 위해, 각 테스트 표기에는 `optimizeCorrectProp`처럼 _이름이 붙은_ 속성이 있어야 합니다. 이름은 표기가 놓인 네임스페이스에서 찾으므로 여기서 테스트하는 것은 `Exp.optimizeCorrectProp`이고, 출력에도 이 이름이 나옵니다. 속성이 인자를 받는 함수이면 도구가 인자마다 `∀`를 씌워 테스트합니다. `Bool`을 돌려주는 속성 `p`라면 `∀ e, p e = true`를 테스트하는 것입니다. 즉, 파일 안에서 직접 실행할 때는 아래와 같은 명령도 잘 실행되지만, 명령줄 도구에서는 테스트 표기에 정의된 상수를 써야 합니다.
],
  "산술식 12": [
```lean
#eval Testable.check (∀ e : Exp, eval (optimize e) = eval e) { maxSize := 7 }
```

#output(severity: "information", ```
Unable to find a counter-example
```)
],
  // 섹션
  "섹션 1": [
큰 개발을 진행하는 도중에는 지금 한창 고치고 있는 부분에 테스트를 집중할 수 있으면 유용합니다. 예를 들어 고수준 언어의 최적화기를 이리저리 손보고 있다면, 코드 생성기의 (이미 성공하는) 테스트를 다시 실행하느라 시간을 쓰는 것은 바람직하지 않습니다. 바로 이럴 때 `qctool`의 섹션이 필요합니다.
],
  "섹션 2": [
`qctool`에는 두 가지 섹션 선언이 있습니다. `Exp` 모듈의 첫 번째 섹션 선언은 단순히 "arithmetic\_expressions"라는 이름으로 식별할 수 있는 새 블록의 시작을 정의합니다.
],
  "섹션 3": ```lean
/-? section arithmetic_expressions -/
```,
  "섹션 4": ```lean
/-? section optimizations extends arithmetic_expressions -/
```,
  "섹션 5": ```
lake exe qctool -color -seed 42 -s optimizations
```,
  "섹션 6": ```
    Testing base...
    lake build
    lake env lean --run QCTop.lean
    Checking Exp.optimizeCorrectProp...
    +++ Passed 100 tests (0 discards)
    ... etc ...
```,
  "섹션 7": [
표준 인자(`-color`, `-seed 42`)에 더해, `-s` 플래그로 `optimizations` 섹션에만 관심이 있다고 지정했습니다. 그래서 이번에는 기준 개발을 테스트할 때 `optimizations`에 있는 테스트 하나만 실행되었습니다. `Built` 줄이 하나도 없는 것은, 앞에서 실행할 때 빌드한 결과를 Lake가 캐시에서 꺼내 썼기 때문입니다.
],
  // 변이 테스팅
  "변이 테스팅 1": [
`qctool`의 마지막 주요 기능은 _변이 테스팅_입니다.
],
  "변이 테스팅 2": [
소프트웨어 산출물을 무작위 테스팅할 때 자연스럽게 떠오르는 질문은, 그 테스팅이 정말 좋은 테스팅인가 하는 것입니다. 속성이 100번의 테스트를 통과한 것은 모든 것이 올바르기 때문일까요, 아니면 입력 공간을 충분히 다루지 못했기 때문일까요? 테스팅은 얼마나 해야 충분할까요? 변이 테스팅은 테스트하는 산출물이나 속성에 일부러 버그를 집어넣은 뒤 테스트가 그 버그를 찾아내는지 확인함으로써 이런 질문에 답하는 데 쓸 수 있습니다.
],
  "변이 테스팅 3": code-role("display")[```lean
/-? -/
  | plus e₁ e₂ => eval e₁ + eval e₂
/-?? Plus-copy-paste-error -/
/-? | plus e₁ e₂ => eval e₁ + eval e₁ -/
```],
  "변이 테스팅 4": [
`qctool`의 변이체는 세 부분으로 이루어집니다. 첫째는 변이체의 시작을 나타내는 표기입니다. 이 표기는 항상 똑같습니다.
],
  "변이 테스팅 5": ```lean
/-? -/
```,
  "변이 테스팅 6": [
그다음에는 변이체의 이름을 선택적으로 (하지만 되도록) 붙일 수 있는데, 파서를 돕기 위해 물음표 두 개(`/-??`)로 시작합니다.
],
  "변이 테스팅 7": ```lean
/-?? Plus-copy-paste-error -/
```,
  "변이 테스팅 8": [
마지막으로, 원래 코드의 변이를 각각 물음표 하나짜리 표기 `/-? … -/`에 담아 넣습니다. 변이가 여러 개이면 변이마다 변이체가 하나씩 생깁니다. 변이 코드는 원래 코드를 글자 그대로 대체할 수 있어야 합니다. 표기가 줄에 홀로 놓여 있으면 줄 단위로 바뀌는데, 이 예처럼 한 줄짜리 변이는 원래 코드의 들여쓰기를 따릅니다. 여기서는 복사·붙여넣기 실수로 덧셈의 두 피연산자 모두에서 `e₁`을 평가하게 되었습니다.
],
  "변이 테스팅 9": code-role("display")[```lean
/-? -/
  | minus e (num 0) => optimize e
/-?? Minus-Reverse -/
/-?
  | minus (num 0) e => optimize e
-/
```],
  "변이 테스팅 10": ```
lake exe qctool -color -seed 42 -s optimizations
```,
  "변이 테스팅 11": ```
    Testing mutant 0 (./Exp.lean: line 23): Plus-copy-paste-error
    lake build
    lake env lean --run QCTop.lean
    Checking Exp.optimizeCorrectProp...
    e := Exp.plus (Exp.num 0) (Exp.num 1)
    issue: false does not hold
    *** Failed after 17 tests and 0 shrinks. (0 discards)

    Testing mutant 1 (./Exp.lean: line 37): Minus-Reverse
    lake build
    lake env lean --run QCTop.lean
    Checking Exp.optimizeCorrectProp...
    e := Exp.minus (Exp.num 0) (Exp.num 1)
    issue: false does not hold
    *** Failed after 22 tests and 0 shrinks. (0 discards)

    Mutants killed: 2 of 2
    All tests produced the expected results
```,
  // 저수준 스택 기계
  "sinstr": ```lean
end Exp

/-? section stack_instructions extends arithmetic_expressions -/

namespace Stack

inductive SInstr where
  | push : Nat → SInstr
  | plus : SInstr
  | minus : SInstr
  | mult : SInstr
```,
  "execute": ```lean
def execute (stack : List Nat) (prog : List SInstr) : List Nat :=
  match prog, stack with
  | [], _ => stack
  | .push n :: prog', _ => execute (n :: stack) prog'
  | .plus :: prog', m :: n :: stack' => execute ((m + n) :: stack') prog'
  | .minus :: prog', m :: n :: stack' => execute ((m - n) :: stack') prog'
  | .mult :: prog', m :: n :: stack' => execute ((m * n) :: stack') prog'
  | _ :: prog', _ => execute stack prog'
```,
  "compile": ```lean
def compile : Exp → List SInstr
  | .num n => [.push n]
  | .plus e₁ e₂ => compile e₁ ++ compile e₂ ++ [.plus]
  | .minus e₁ e₂ => compile e₁ ++ compile e₂ ++ [.minus]
  | .mult e₁ e₂ => compile e₁ ++ compile e₂ ++ [.mult]
```,
  "저수준 스택 기계 1": [
위의 컴파일 과정에서 우리는 초보 컴파일러 작성자가 흔히 하는 실수를 저질렀습니다. (테스트를 돌려 보지 않고도 찾아낼 수 있나요?)
],
  "compiles_correctly": [
```lean
def compilesCorrectly (e : Exp) : Bool := execute [] (compile e) = [e.eval]

/-? test compilesCorrectly -/
```

#code-role("error")[```lean
#eval Testable.check (∀ e : Exp, compilesCorrectly e) { randomSeed := some 42, maxSize := 7 }
```]

#output(severity: "error", ```
===================
Found a counter-example!
e := QC.QuickChickTool.Exp.minus (QC.QuickChickTool.Exp.num 0) (QC.QuickChickTool.Exp.num 1)
issue: false does not hold
(0 shrinks)
-------------------
```)
],
  "저수준 스택 기계 2": none,
  "저수준 스택 기계 3": code-role("display")[```lean
def compile : Exp → List SInstr
  | .num n => [.push n]
/-? -/
  | .plus e₁ e₂ => compile e₂ ++ compile e₁ ++ [.plus]
  | .minus e₁ e₂ => compile e₂ ++ compile e₁ ++ [.minus]
  | .mult e₁ e₂ => compile e₂ ++ compile e₁ ++ [.mult]
/-?? Wrong associativity -/
/-?
  | .plus e₁ e₂ => compile e₁ ++ compile e₂ ++ [.plus]
  | .minus e₁ e₂ => compile e₁ ++ compile e₂ ++ [.minus]
  | .mult e₁ e₂ => compile e₁ ++ compile e₂ ++ [.mult]
-/
```],
  "저수준 스택 기계 4": [
이제 다른 명령을 실행해 `compilesCorrectly`를 테스트할 수 있습니다. `-s stack_instructions`를 써서 `stack_instructions` 섹션만 검사합니다.
],
  "저수준 스택 기계 5": ```
lake exe qctool -color -seed 42 -s stack_instructions
```,
  "저수준 스택 기계 6": ```
    Testing base...
    lake build
    lake env lean --run QCTop.lean
    Checking Stack.compilesCorrectly...
    +++ Passed 100 tests (0 discards)

    Testing mutant 0 (./Exp.lean: line 23): Plus-copy-paste-error
    lake build
    lake env lean --run QCTop.lean
    Checking Stack.compilesCorrectly...
    e := Exp.plus (Exp.num 0) (Exp.num 1)
    issue: false does not hold
    *** Failed after 17 tests and 0 shrinks. (0 discards)

    Testing mutant 2 (./Stack.lean: line 30): Wrong associativity
    lake build
    lake env lean --run QCTop.lean
    Checking Stack.compilesCorrectly...
    e := Exp.minus (Exp.num 0) (Exp.num 1)
    issue: false does not hold
    *** Failed after 22 tests and 0 shrinks. (0 discards)

    Mutants killed: 2 of 2
    All tests produced the expected results
```,
  "저수준 스택 기계 7": [
주 속성은 성공하지만, 두 변이체(확장 때문에 포함된 `arithmetic_expressions`의 변이체와 `stack_instructions`의 변이체)는 모두 실패하는 것을 볼 수 있습니다. 변이체 번호는 프로젝트 전체에서 정해지므로 섹션을 골라 실행해도 바뀌지 않습니다. 그래서 `Wrong associativity` 변이체는 여기서도 2번입니다. 끝에서 두 번째 줄의 `Mutants killed: 2 of 2`는 테스트한 변이체 가운데 테스트가 잡아낸 것의 수입니다. 잡히지 않은 변이체가 있으면 그 아래에 한 줄씩 나오고, 마지막 줄은 예상하지 못한 결과가 있었다고 알립니다.
],
  "저수준 스택 기계 8": [
== qctool의 플래그 <qc-QuickChickTool--7>
],
  "저수준 스택 기계 9": [
`qctool -h`는 도구의 플래그를 모두 보여 줍니다. 이 장에서 쓴 `-color`, `-seed`, `-s` 말고도 다음 플래그가 있습니다.

- `-N n`: 속성마다 실행할 테스트 수입니다(기본값 100).
- `-size n`: 생성기에 주는 최대 크기입니다(기본값 7).
- `-m n`: `n`번 변이체만 테스트합니다. 기준 개발은 테스트하지 않습니다.
- `-tag name`: 이름이 `name`으로 시작하는 변이체만 테스트합니다. 기준 개발은 테스트하지 않습니다.
- `-nobase`: 기준 개발을 테스트하지 않습니다.
- `-failfast`: 예상하지 못한 결과가 처음 나오면 멈춥니다.
- `-v`: Lake와 테스트가 출력하는 것을 모두 보여 줍니다.

표기와 플래그의 자세한 설명, 그리고 원문의 QuickChick 도구와 다른 점은 `lean/qctool/README.md`에 있습니다.
],
  "저수준 스택 기계 10": ```lean
end Stack

end QC.QuickChickTool
```,
)

#quickchicktool(..side(ids, parts, tokens: tokens))

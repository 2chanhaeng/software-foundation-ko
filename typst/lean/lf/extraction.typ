// Extraction: Rocq에서 OCaml 추출하기: 이 판의 몫. 본문은 /common/lf/extraction.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/lf/extraction.typ": extraction
#show: chapter

#let ids = (
  "Extraction": <lf-Extraction>,
  "완전한 예제": <lf-Extraction--3>,
  "논의": <lf-Extraction--4>,
  "더 나아가기": <lf-Extraction--5>,
)

#let tokens = (
  "장 제목": (body: [Extraction: Lean 정의를 프로그램으로 실행하기], batchim: false),
)

#let parts = (
  // Extraction
  "Extraction 1": [
== 정의를 바로 실행하기 <lf-Extraction--1>
],
  "Extraction 2": [
Rocq에서는 Rocq로 작성한 프로그램에서 OCaml 같은 다른 언어의 효율적인 프로그램을 _추출(extraction)_한 다음, 그 언어의 컴파일러로 컴파일해서 실행합니다. Lean에서는 이런 단계가 따로 필요하지 않습니다. Lean은 정리를 증명하는 도구이면서 그 자체로 프로그래밍 언어이기도 해서, 우리가 작성한 정의를 Lean 컴파일러가 곧바로 효율적인 프로그램으로 컴파일하기 때문입니다. 이 장에서는 이 점을 이용해 앞의 두 장에서 만든 Imp 평가기와 파서를 실제 프로그램으로 실행해 봅니다.
],
  "Extraction 3": [
추출할 언어를 고를 필요도 없습니다. Lean 컴파일러는 정의를 먼저 C 코드로 옮기고, 이 C 코드를 C 컴파일러로 다시 기계어로 컴파일합니다.
],
  "Extraction 4": none,
  "Extraction 5": [
이제 실행할 정의를 불러옵니다. 직접 정의해도 되고 다른 모듈에서 가져와도 됩니다. 여기서는 #link(<lf-ImpCEvalFun>)[ImpCEvalFun] 장의 단계 인덱스 평가기를 가져와(`import LF.ImpCEvalFun`) 그 네임스페이스를 엽니다.
],
  "Extraction 6": ```lean
namespace Extraction

open ImpCEvalFun
open scoped Com MyGetElem
```,
  "Extraction 7": [
Rocq라면 이제 추출할 정의의 이름과 추출된 코드를 담을 파일의 이름을 알려 주는 명령을 내릴 차례입니다. Lean에서는 그럴 필요 없이 `#eval`로 곧바로 실행해 볼 수 있습니다.
],
  "Extraction 8": [
```lean
#eval testCeval ∅ (imp { X := 2; Y := X * 3 })
```

#output(severity: "information", ```
some (2, 6, 0)
```)
],
  "Extraction 9": [
`#eval`은 주어진 식을 컴파일해서 실행합니다. 모듈을 `lake build`로 빌드할 때도 Lean은 모듈 안의 정의를 컴파일하는데, 이때 만든 C 코드를 Lake가 빌드 디렉터리의 `ir` 폴더에 모듈마다 하나씩 남겨 둡니다. 이를테면 ImpCEvalFun 장의 C 코드는 `.lake/build/ir/LF/ImpCEvalFun.c`에 있습니다. 지금 이 파일을 열어 `cevalStep`이 어떤 C 함수가 되었는지 살펴보세요. (그 C 함수의 이름에는 `ImpCEvalFun_cevalStep`이 들어 있습니다.)
],
  "Extraction 10": [
== 특정 타입과 함수의 컴파일 <lf-Extraction--2>
],
  "Extraction 11": [
Rocq에서는 특정 `Inductive` 정의를 지정한 OCaml 타입으로 추출하도록 지시할 수 있습니다. Lean에는 이런 지시가 없는 대신, 컴파일러가 자주 쓰이는 몇몇 타입을 처음부터 특별하게 다룹니다. 그런 타입에 대해서는 컴파일러가 다음 두 가지를 정해 두었습니다.
],
  "Extraction 12": [
- 타입 자체를 C에서 어떻게 표현할지
- 각 생성자와, 생성자에 대한 패턴 매칭을 어떻게 옮길지
],
  "Extraction 13": none,
  "Extraction 14": [
예를 들어 `Bool`은 C의 8비트 정수로 표현되고(`false`는 `0`, `true`는 `1`), `Nat`은 `Nat.zero`와 `Nat.succ`로 이루어진 사슬이 아니라 작은 수는 기계 정수로, 큰 수는 임의 정밀도 정수로 표현됩니다. `Nat`에 대한 패턴 매칭도 이 표현에 맞추어 컴파일됩니다. `match n with | 0 => … | n' + 1 => …`는 `n`이 `0`과 같은지 비교하고, 같지 않으면 `n - 1`을 `n'`으로 삼는 코드가 됩니다. Rocq에서 `nat`을 OCaml의 `int`로 추출할 때 "재귀자(recursor)"로 넘겨 주는 OCaml 식 `(fun zero succ n -> if n=0 then zero () else succ (n-1))`이 하는 일과 같습니다. 덕분에 반복을 만 번 도는 Imp 프로그램도 순식간에 실행할 수 있습니다.
],
  "Extraction 15": [
```lean
#eval (cevalStep ∅
        (imp {
          X := 10000;
          while (X ≠ 0) {
            Y := Y + X;
            X := X - 1
          }
        })
        20000).map fun st => st[Y]
```

#output(severity: "information", ```
some 50005000
```)
],
  "Extraction 16": [
정의된 상수를 특정 C 함수로 컴파일하도록 지정할 수도 있습니다. 이때 쓰는 것이 `@[extern]` 속성(attribute)입니다. 예를 들어 Lean의 코어 라이브러리는 `Nat`의 덧셈과 곱셈을 다음과 같이 정의합니다. 정의 자체는 `Nat.succ`에 대한 재귀이지만, `@[extern]` 속성 때문에 컴파일된 코드에서는 이 정의 대신 Lean의 런타임에 C로 작성되어 있는 함수 `lean_nat_add`와 `lean_nat_mul`이 불립니다. (코어 라이브러리의 실제 정의에는 컴파일러를 위한 표시가 몇 가지 더 붙어 있습니다.)
],
  "Extraction 17": [
#code-role("recall")[```lean
@[extern "lean_nat_add"]
protected def Nat.add : Nat → Nat → Nat
  | n, .zero => n
  | n, .succ m => .succ (Nat.add n m)
```]

#code-role("recall")[```lean
@[extern "lean_nat_mul"]
protected def Nat.mul : Nat → Nat → Nat
  | _, .zero => .zero
  | n, .succ m => Nat.add (Nat.mul n m) n
```]
],
  "Extraction 18": [
중요: `@[extern]`이나, 다른 Lean 함수를 구현으로 쓰게 하는 `@[implemented_by]` 속성으로 바꿔 끼운 구현이 원래 정의와 같은지는 Lean이 검사하지 않습니다. 그것을 확인하는 것은 전적으로 _여러분의 책임_입니다. 예를 들어 `Nat`의 뺄셈을 더 빠른 64비트 기계 정수(`UInt64`)의 뺄셈으로 구현하고 싶은 유혹이 들 수도 있지만
],
  "Extraction 19": ```lean
def natSubFast (n m : Nat) : Nat :=
  (n.toUInt64 - m.toUInt64).toNat

@[implemented_by natSubFast]
def natSub (n m : Nat) : Nat := n - m
```,
  "Extraction 20": none,
  "Extraction 21": [
앞에서 연 `ImpCEvalFun.c` 파일로 돌아가, 연료 `i`에 대한 매칭이 `lean_nat_dec_eq`로 `i`를 `0`과 비교하고 `lean_nat_sub`로 `1`을 빼는 코드가 된 것을 확인해 보세요. 같은 폴더의 `Imp.c`를 보면 `Aexp.eval`의 덧셈, 뺄셈, 곱셈도 `lean_nat_add`, `lean_nat_sub`, `lean_nat_mul` 호출이 된 것을 볼 수 있습니다.
],
  // 완전한 예제
  "완전한 예제 1": [
Imp 프로그램을 평가기로 실행해 그 결과를 보려면, 평가기를 호출하고 결과를 출력하는 작은 구동 프로그램만 덧붙이면 됩니다.
],
  "완전한 예제 2": [
간단하게 하기 위해, 최종 상태에서 변수 `W`, `X`, `Y`, `Z`의 값을 출력하는 방식으로 결과를 보여 주겠습니다.
],
  "완전한 예제 3": [
또한 예제를 입력하기 쉽도록 #link(<lf-ImpParser>)[ImpParser] 장의 파서도 함께 씁시다. Rocq에서는 파서를 추출하기 전에 Rocq의 문자열과 OCaml의 문자열 사이의 대응을 먼저 설정해야 하지만, Lean에서는 그럴 필요가 없습니다. 파서가 다루는 `String`은 Lean의 기본 타입이고, 컴파일된 코드에서도 C 수준의 문자열로 표현됩니다. 파서를 쓰려면 그 장을 불러와(`import LF.ImpParser`) 네임스페이스를 열기만 하면 됩니다.
],
  "완전한 예제 4": ```lean
open ImpParser
```,
  "완전한 예제 5": [
Rocq에서는 파서가 문자열을 비교하는 데 쓰는 `string_dec`의 결과 타입 `sumbool`을 OCaml의 `bool`로 옮기도록 지시하는 일도 필요합니다. Lean에서 `if x = t then … else …`의 조건이 되는 `Decidable` 인스턴스는 컴파일된 코드에서 처음부터 `Bool` 값으로 표현되므로, 이것도 따로 할 일이 없습니다.
],
  "완전한 예제 6": none,
  "완전한 예제 7": [
추출할 것이 없으므로 곧바로 구동 프로그램을 작성합니다. Rocq에서는 구동 프로그램을 OCaml로 따로 작성해야 하지만, Lean에서는 구동 프로그램도 Lean으로 작성합니다. 다음 함수 `test`는 문자열로 된 Imp 프로그램을 구문 분석하고, 성공하면 빈 상태에서 연료 1000으로 `cevalStep`을 실행한 다음 그 결과를 출력합니다. `main`은 몇 가지 프로그램으로 `test`를 실행합니다. `#eval`은 이렇게 입출력을 하는 `IO` 동작도 실행할 수 있습니다.
],
  "완전한 예제 8": [
```lean
def test (s : String) : IO Unit := do
  IO.println ""
  IO.println ("Program: " ++ s)
  match parse s with
  | .noneE _ => IO.println "Syntax error"
  | .someE c =>
    let fuel := 1000
    match cevalStep ∅ c fuel with
    | none =>
      IO.println s!"Still running after {fuel} steps"
    | some res =>
      IO.println s!"Result: [{res[W]} {res[X]} {res[Y]} {res[Z]} ...]"

def main : IO Unit := do
  test "X:=1 ; Y:=2"
  test "true"  -- 구문 오류
  test "skip"
  test "skip;skip"
  test "while true do skip end"
  test "X:=3"
  test "X:=3; while 0<=X do skip end"
  test "X:=3; while 1<=X do Y:=Y+1; X:=X-1 end"
```

```lean
#eval main
```

#output(severity: "information", ```
Program: X:=1 ; Y:=2
Result: [0 1 2 0 ...]

Program: true
Syntax error

Program: skip
Result: [0 0 0 0 ...]

Program: skip;skip
Result: [0 0 0 0 ...]

Program: while true do skip end
Still running after 1000 steps

Program: X:=3
Result: [0 3 0 0 ...]

Program: X:=3; while 0<=X do skip end
Still running after 1000 steps

Program: X:=3; while 1<=X do Y:=Y+1; X:=X-1 end
Result: [0 0 3 0 ...]
```)
],
  "완전한 예제 9": [
구동 프로그램을 `#eval` 없이 독립된 프로그램으로 실행할 수도 있습니다. Lean 프로그램은 최상위에 정의된 `main : IO Unit`에서 시작하므로, `Extraction.main`을 부르는 `main` 하나만 정의한 파일을 만듭니다. 예를 들어 Lake 프로젝트 안에 `ImpDriver.lean`이라는 파일을 만들고, `import LF.Extraction` 다음 줄에 `def main : IO Unit := Extraction.main`이라고 씁니다.
],
  "완전한 예제 10": [
다음으로, 아래와 같이 이 파일을 실행합니다.
],
  "완전한 예제 11": ```
        lake env lean --run ImpDriver.lean
```,
  "완전한 예제 12": [
(`lake env`는 Lake 프로젝트에서 빌드한 모듈을 `lean`이 찾을 수 있게 해 주고, `--run`은 파일을 읽어 들인 다음 `main`을 실행하게 합니다. 기계어로 컴파일된 실행 파일을 만들려면 프로젝트 설정 파일 `lakefile.toml`에 이 파일을 `lean_exe` 대상으로 등록하고 `lake build`로 빌드합니다.)
],
  // 논의
  "논의 1": [
`cevalStep` 함수가 적절한 의미에서 평가 관계 `Com.EvalR`과 똑같이 동작함을 증명했으므로, 우리가 실행한 프로그램은 _인증된_ Imp 인터프리터로 볼 수 있습니다. 다만 그러려면 Lean 컴파일러와, `@[extern]`이나 `@[implemented_by]`로 바꿔 끼운 구현들이 올바르다고 믿어야 합니다. Rocq의 추출에서 추출기와 OCaml 컴파일러, 그리고 `Extract` 지시들을 믿어야 하는 것과 마찬가지입니다. 물론 우리가 쓰는 파서는 인증되지 않았습니다. 파서에 대해서는 아무것도 증명하지 않았으니까요!
],
  // 더 나아가기
  "더 나아가기 1": [
Lean으로 프로그램을 작성하고 컴파일하는 방법은 _Functional Programming in Lean_에서 더 자세히 배울 수 있습니다. Rocq의 추출에 대한 더 자세한 내용은 _Verified Functional Algorithms_(_Software Foundations_ 3권)의 Extract 장에서 찾아볼 수 있습니다.
],
  "더 나아가기 2": ```lean
end Extraction
```,
)

#extraction(..side(ids, parts, tokens: tokens))

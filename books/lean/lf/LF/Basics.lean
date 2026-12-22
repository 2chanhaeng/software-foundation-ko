prelude
import SFLMeta

open Verso.Genre Manual
open SFLMeta

#doc (Manual) "Basics: Lean으로 하는 함수형 프로그래밍" =>
%%%
tag := "Basics"
htmlSplit := .never
file := "Basics"
%%%

:::instructors
TIMING:
In Rocq, this file and Induction.lean each used to take about an hour to
get through in a not-too-rushed fashion (with questions, etc.).
This may need to be revised now that the chapter has been converted to Lean! Please edit this note to reflect your own experience teaching it.

You may want to assign both files together as the homework for the
first week, depending on the level of the class.  Just Basics is
fairly light for many students, but in a mixed class there will
be people that struggle with some of it.

PRESENTATION ADVICE: Working with the .lean file directly in VS Code
is recommended for the first few lectures, so students see exactly
what's in the source file.

If you don't have Lean installed yet:
* Install Lean 4 through the VS Code extension.
* Start a new terminal session to pick up environment changes.
* Run `make`.
* Run `make serve`. Navigate to "http://localhost:8000/lf/student/html/" to start reading.
* Make a copy of "\_out/lf/student/lean" to start solving as if you were a student.
:::

이 장에서는 함수형 프로그램을 작성하고 그 프로그램이 어떻게 동작하는지 증명하는 데 필요한 Lean의 가장 핵심적인 기능 몇 가지를 소개합니다.

# 소개

::::full
프로그래밍의 _함수형 스타일_은 단순한 수학적 직관에 바탕을 둡니다. 프로그램이란 본질적으로 수학적 함수, 즉 입력을 출력에 대응시킬 뿐인 함수를 계산하는 구체적인 수단이라는 것입니다. (파일이나 네트워크 패킷을 읽고 쓰는 것처럼 부수 효과가 있는 프로그램조차 _모나드_ 같은 개념을 이용하면 이런 식으로 나타낼 수 있습니다.) 프로그램과 수학적 함수 사이의 이런 연결 덕분에 프로그램의 동작에 대해 정밀하고도 형식적으로 추론할 수 있습니다. 즉, 프로그램에 대한 _성질을 증명_할 수 있습니다.

이 함수형 스타일이 "함수형 프로그래밍"에서 "함수형"이라는 말이 가진 한 가지 뜻입니다. 또 다른 뜻은 함수를 _일급_ 값으로, 즉 다른 함수에 인자로 넘기거나, 결과로 반환하거나, 자료 구조에 담는 등의 일을 할 수 있는 값으로 쓰는 것을 중시한다는 점입니다. 함수를 데이터처럼 다룰 수 있다는 인식에서 유용하고 강력한 프로그래밍 관용구가 많이 생겨납니다.

함수형 언어에 흔히 있는 다른 기능으로는 풍부한 자료 구조를 쉽게 만들고 다룰 수 있게 해 주는 _대수적 데이터 타입_과 _패턴 매칭_, 그리고 추상화와 코드 재사용을 돕는 _다형적 타입_이 있습니다. Lean은 이 기능을 모두 제공하며, 이 책에서도 자주 보게 될 것입니다.

이 장의 앞부분에서는 Lean이라는 함수형 프로그래밍 언어의 핵심 요소 몇 가지를 소개합니다. 뒷부분에서는 _택틱_을 사용해 프로그램의 성질을 증명하는 방법을 보여 줍니다.
::::

# 데이터와 함수

:::terse
In Lean, we can build practically everything from first principles
using _inductive definitions_.
:::

::::full
Lean이 원시적으로 제공하는 것은 극히 적습니다. 예를 들어 Lean은 불리언, 정수, 문자열 같은 흔한 _원자적 데이터 타입_ 묶음을 기본으로 제공하지 않습니다. 대신 Lean의 표준 라이브러리가 리스트, 해시 테이블 등 그 밖에 자주 쓰는 자료 구조의 방대한 모음과 함께 이것들을 _정의_합니다. 이때 쓰는 것은 강력하고 범용적인 단 하나의 메커니즘, 바로 _귀납적 정의_입니다. 귀납적 정의로 도입한 타입을 _귀납 타입_이라고 부르는데, "귀납"이라는 말은 ({ref "Induction"}[다음 장]에서 보겠지만) 그 타입의 값에 대해 추론할 때 수학적 귀납법을 쓴다는 것을 암시합니다.

귀납적 정의가 어떻게 동작하는지 보여 주고 그 표현력을 드러내기 위해, 이 과정에서 사용하는 데이터 타입 대부분을 표준 라이브러리에서 가져오지 않고 처음부터 직접 정의하는 것으로 시작하겠습니다. (나중에는 라이브러리에 있는 판으로 갈아타서, 그것들에 대해 이미 증명되어 있는 온갖 성질을 활용할 것입니다.)
::::

## 요일 (열거 타입)

:::terse
An inductive definition for an _enumerated type_:
:::

::::full
아주 간단한 예부터 시작해 봅시다. 다음 선언은 Lean에게 데이터 값들의 집합에 이름을 붙이라고, 즉 _타입_을 정의하라고 지시합니다.
::::

```lean
inductive Day : Type where
  | monday
  | tuesday
  | wednesday
  | thursday
  | friday
  | saturday
  | sunday
```

::::full
새 타입의 이름은 {name}`Day`이고, 그 원소는 `monday`, `tuesday` 등입니다. 이것들을 {name}`Day` 타입의 _생성자_라고도 부릅니다. 이런 종류의 귀납 타입은 그 타입에 속하는 값들이 정의 안에 명시적으로 나열되어 있으므로 흔히 _열거 타입_이라고 부릅니다.

{name}`Day`를 정의했으니, 이제 요일을 다루는 Lean 함수를 작성할 수 있습니다.
::::

:::slidebreak
:::

:::terse
A function on days:
:::

```lean
def nextWorkingDay (d : Day) : Day :=
  match d with
  | Day.monday    => Day.tuesday
  | Day.tuesday   => Day.wednesday
  | Day.wednesday => Day.thursday
  | Day.thursday  => Day.friday
  | Day.friday    => Day.monday
  | Day.saturday  => Day.monday
  | Day.sunday    => Day.monday
```

::::full
이 함수의 인자 타입과 결과 타입이 첫 줄에 명시적으로 선언되어 있다는 점에 유의하세요. 대부분의 함수형 프로그래밍 언어와 마찬가지로 Lean은 이런 타입이 명시적으로 주어지지 않아도 스스로 알아낼 수 있는 경우가 많습니다. 즉, _타입 추론_을 할 수 있습니다. 하지만 읽기 쉽도록 대개는 타입을 적어 두겠습니다.

둘째 줄의 `match`는 _패턴 매칭_을 위한 Lean의 키워드로, 패턴 매칭은 데이터를 살펴보고 그에 따라 결정을 내리는 함수형 프로그래밍의 방식입니다. `match d with...`를 평가할 때 Lean은 `d`의 구조를 살펴서 어느 경우를 실행할지 정합니다. 예를 들어 `d`가 `Day.monday`이면 `match` 문의 첫 번째 경우를 평가하고, `d`가 `Day.friday`이면 다섯 번째 경우를 평가합니다. (패턴 매칭에 대해서는 할 이야기가 훨씬 더 많습니다! 그 밖의 기능은 필요할 때마다 소개하겠습니다.)

예를 들어 그냥 `monday`가 아니라 {name}`Day.monday`라고 쓴 것처럼, `Day`의 생성자를 쓸 때 _한정_해서 썼다는 것을 눈치챘을지도 모르겠습니다. Lean은 모든 생성자를 그 타입에 연결된 _네임스페이스_ 안에 넣고, 생성자를 쓸 때는 대개 앞에 네임스페이스를 붙이도록 요구합니다. 다만 이 요구 사항을 때로는 완화할 수 있다는 것을 나중에 보게 될 것입니다.

_어떤_ 패턴이나 객체, 함수든 그 타입을 알고 싶을 때는 VS Code에서든 이 장의 HTML 판에서든 마우스를 그 위에 올려 보면 됩니다.
::::

:::slidebreak
:::

:::terse
Evaluation:
:::

::::full
함수를 정의했으면 몇 가지 예에서 제대로 동작하는지 확인해 봐야 합니다. Lean에서는 이를 위한 방법이 몇 가지 있습니다. 하나는 `#eval` 명령으로 `nextWorkingDay`가 들어 있는 복합식을 평가하는 것입니다.
::::

```lean (name := nextWDay)
#eval nextWorkingDay Day.friday
```

```leanOutput nextWDay
Day.monday
```

```lean (name := nextNextWDay)
#eval nextWorkingDay (nextWorkingDay Day.saturday)
```

```leanOutput nextNextWDay
Day.tuesday
```

함수를 호출한 결과가 무엇이 되리라고 _기대하는지_를 Lean의 `example` 형태로 기록해 둘 수도 있습니다.

```lean
example : nextWorkingDay (nextWorkingDay Day.saturday) = Day.tuesday := by
  rfl
```

::::full
이 선언은 `saturday` 다음의 두 번째 평일이 `tuesday`라고 주장합니다. 이렇게 주장한 다음에는 Lean에게 그것을 _검증_해 달라고 요청할 수도 있습니다. `by rfl`은 "방금 한 주장은 등식의 양변이 같은 항으로 평가된다는 것을 관찰하면 증명할 수 있다"라고 읽으면 됩니다.

여기서 {tactic}`rfl`은 "reflexivity"(반사성)라고 읽는데, 반사성이란 어떤 값이든 자기 자신과 같다는 원리입니다. 평가하고 나면 등식의 양변이 같은 값이 되므로, 이 주장은 반사성에 의해 참입니다. 만약 다음과 같이 다른 주장을 했다면

```lean +error
example : nextWorkingDay (nextWorkingDay Day.saturday) = Day.monday := by rfl
```

Lean은 그것을 검증하지 못하고 대신 오류를 알릴 것입니다.

(`sf_expect_failure_in` 표시는 뒤따르는 식에 일부러 오류를 넣었으니 파일 전체를 망가진 것으로 표시하지 말라고 Lean에게 알려 줍니다.)
::::

::::terse
The {tactic}`rfl` tactic is used to observe that both sides of an equal sign evaluate to the same value.
::::

## 여담: VS Code Lean 확장 사용하기

:::suppressPreviousHeaderWhenTerse
:::

::::full
아직 해 보지 않았다면, 지금이 [Lean 확장](https://marketplace.visualstudio.com/items?itemName=leanprover.lean4)을 설치한 VS Code를 띄우고 이 책의 Lean 소스에서 이 파일 `Basics.lean`을 불러오기에 아주 좋은 때입니다. 위의 예를 찾아서 Lean InfoView 패널에 나오는 결과를 살펴보세요.

이 패널에는 `#eval` 같은 명령의 결과(특정 `#eval`을 클릭하면 볼 수 있습니다)와, 증명을 작성하는 중이라면 현재 목표 상태가 표시됩니다. InfoView의 내용은 언제나 커서를 따라갑니다.

Windows와 Linux에서는 타입이나 변수 이름을 Ctrl-클릭하면 그 정의로 이동합니다. macOS에서는 대신 Command-클릭을 합니다. 위의 `#eval`에 나오는 `nextWorkingDay`로 시험해 보세요.

소스 코드의 식 위에 마우스를 올려 그 타입을 볼 수도 있습니다. 위의 `#eval`에 나오는 {name}`nextWorkingDay`와 `Day.saturday`로 시험해 보세요. `#eval` 명령 자체 위에 마우스를 올리면 그 출력이 (맨 위에) 담긴 팝업이 나타납니다. 본문에서는 때때로 명령 아래에 그 명령에 대한 Lean의 응답을 보여 주는데, 명령 위에 마우스를 올려 그 내용과 맞는지 확인할 수 있습니다.

`#eval` 명령을 직접 추가해서 다른 입력도 시험해 보세요. Lean은 파일을 편집하는 동안 계속 타입 검사를 하므로, 바꾼 내용의 결과를 바로 볼 수 있습니다.
::::

## 불리언

::::full
위의 요일과 같은 방식으로, 원소 `true`와 `false`를 나열해서 불리언의 표준 타입 `Bool`을 정의할 수 있습니다. 여기서는 불리언을 처음부터 만드는 개념을 익히기 위해 우리만의 `MyBool`을 정의합니다. 우리가 정의하는 `MyBool`은 Lean에 내장된 {name}`Bool`과 동등하며, 나중에는 이 내장 타입으로 갈아탈 것입니다. 이름을 `MyBool`이라고 붙인 것은 내장된 이름과 충돌하지 않게 하기 위해서입니다. 이 장의 뒷부분에서는 이런 충돌을 피하는 다른 방법을 보여 줄 것입니다. 직접 만든 자연수를 새 `NatPlayground` 네임스페이스 안에 넣어서, Lean에 내장된 {name}`Nat`과 충돌하지 않으면서도 `Nat`이라고 부를 수 있게 할 것입니다.
::::
:::dev "Benjamin Pierce (bcpierce00)"
This still doesn't explain WHY we are doing things two different ways.  And I don't understand why myself, so I can't explain it. :-)
:::

::::terse
Another familiar enumerated type; we'll switch to Lean's built-in `Bool` later:
::::

```lean
inductive MyBool : Type where
  | true
  | false
```
:::full
다음으로, 출력 형식을 조절하는 데 도움이 되는 Lean 지시어를 두어 개 실행합니다. 이 지시어들이 정확히 무슨 뜻인지는 지금으로서는 중요하지 않습니다. 몰라도 이 책의 나머지 내용을 모두 이해할 수 있습니다. 그래서 이런 명령들(그리고 나중에 나올 비슷한 부분들)은 `.lean` 파일에서는 `THE FOLLOWING DETAILS CAN BE SKIPPED` 주석으로, HTML 판에서는 접힌 부분으로 표시해 두겠습니다. 궁금하면 얼마든지 들여다봐도 되고(HTML에서는 삼각형을 클릭하면 펼쳐집니다), 그냥 건너뛰어 다음 내용으로 계속 진행해도 됩니다.
:::
:::details
```lean
variable (b : MyBool) (n m : Nat)
set_option pp.fieldNotation false
```
:::

::::full
다음 명령은 {name}`MyBool` 타입에 연결된 네임스페이스를 엽니다. 그러면 이후의 정의들은 {name}`MyBool` 네임스페이스에 속하게 됩니다. Lean에서는 보통 어떤 타입에 대한 함수를 그 타입의 네임스페이스 안에 정의하는데, 이렇게 하면 다른 곳에 있는 같은 이름의 함수(예를 들어 내장 {name}`Bool` 타입에 대한 함수)와 이름이 충돌하지 않습니다. 네임스페이스는 아래에서 자세히 다룹니다.
::::

::::terse
This command opens the namespace associated with the {name}`MyBool` type:
::::

```lean
namespace MyBool
```

불리언에 대한 함수도 요일에 대한 함수와 같은 방식으로 정의할 수 있습니다.

```lean
def not (b : MyBool) : MyBool :=
  match b with
  | MyBool.true => MyBool.false
  | MyBool.false => MyBool.true
```

:::slidebreak
:::

```lean
def and (b1 : MyBool) (b2 : MyBool) : MyBool :=
  match b1 with
  | MyBool.true => b2
  | MyBool.false => MyBool.false

def or (b1 : MyBool) (b2 : MyBool) : MyBool :=
  match b1 with
  | MyBool.true => MyBool.true
  | MyBool.false => b2
```

::::full
`and`와 `or`의 정의는 Lean에서 인자가 여러 개인 함수를 정의하는 구문을 보여 줍니다. 그에 대응하는, 인자가 여러 개인 함수를 적용하는 구문은 다음 테스트들에서 볼 수 있습니다. 이 테스트들은 사실상 `or` 함수의 완전한 명세, 즉 진리표를 이룹니다.
::::

:::terse
Note the syntax for defining multi-argument functions (`and` and `or`).
:::

```lean
example : or MyBool.true  MyBool.false = MyBool.true  := by rfl
example : or MyBool.false MyBool.false = MyBool.false := by rfl
example : or MyBool.false MyBool.true  = MyBool.true  := by rfl
example : or MyBool.true  MyBool.true  = MyBool.true  := by rfl
```

Lean에서는 이런 함수에 기호로 된 표기법을 정의할 수도 있습니다.

```lean
local prefix:40 (priority := high) "!" => not
local infixl:35 (priority := high) " && " => and
local infixl:30 (priority := high) " || " => or
```

```lean
example :
    (MyBool.false || MyBool.false || MyBool.true) = MyBool.true := by rfl

example : (!MyBool.false) = MyBool.true := by rfl
```

::::full
이런 기호 표기법이 어떻게 동작하는지에 대한 기술적인 세부 사항은 Lean 공부를 한참 더 진행한 뒤에나 이해하면 됩니다.

:::details
Lean의 표기법 시스템은 매우 유연합니다. `||`나 `&&` 같은 연산자는 우선순위와 결합 방향을 지정해서 정의합니다. 예를 들어 위의 `infixl` 지시어는 `&&`가 우선순위 35인 왼쪽 결합 중위 연산자이고, `||` 역시 왼쪽 결합 중위 연산자이며 우선순위는 30이라고 정합니다. 따라서 `MyBool.true || MyBool.false && MyBool.false`는 `MyBool.true || (MyBool.false && MyBool.false)`로 파싱됩니다.

사용자 정의 표기법은 `notation`, `infixl`, `infixr`, `prefix`, `postfix` 명령으로 정의하며, 그중 몇 가지는 나중에 (역시 건너뛰어도 되는 절에서) 보게 될 것입니다.
:::
::::

:::slidebreak
:::

::::exercise (rating := 1) (name := "nand") (checkVisibility := false)
{tactic}`sorry` 키워드는 완성되지 않은 증명이나 정의를 대신하는 자리표시자입니다. 연습문제에서는 여러분에게 남겨 둔 부분을 나타내는 데 이것을 씁니다. 즉, 여러분이 할 일은 {tactic}`sorry`를 실제 정의와 증명으로 바꾸는 것입니다.

아래의 {tactic}`sorry`를 지우고 함수 정의를 완성하세요. 이 함수는 입력 중 하나 또는 둘 다 {name}`MyBool.false`이면 {name}`MyBool.true`를 반환해야 합니다. 아래의 `example` 주장들을 Lean이 검증할 수 있는지 확인하세요.

```lean
def nand (b1 : MyBool) (b2 : MyBool) : MyBool
  := solution!(match b1 with
  | MyBool.true => not b2
  | MyBool.false => MyBool.true)

theorem nand_test1 : nand MyBool.true  MyBool.false = MyBool.true  := solution!(by rfl)
theorem nand_test2 : nand MyBool.false MyBool.false = MyBool.true  := solution!(by rfl)
theorem nand_test3 : nand MyBool.false MyBool.true  = MyBool.true  := solution!(by rfl)
theorem nand_test4 : nand MyBool.true  MyBool.true  = MyBool.false := solution!(by rfl)
```

:::autogradedHole nand
:::

:::gradeTheorem "0.25" nand_test1 nand_test2 nand_test3 nand_test4
:::

::::

:::::terse
Going forward, most exercises will be omitted from the "terse" version of the notes used
in lecture. The "full" version (used online and for homeworks) contains both longer
explanations and all the exercises.
:::::

:::::full
::::exercise (rating := 1) (name := "and3")
아래의 `and3` 함수에 대해서도 같은 일을 하세요. 이 함수는 입력이 모두 {name}`MyBool.true`일 때 {name}`MyBool.true`를 반환하고, 그렇지 않으면 {name}`MyBool.false`를 반환해야 합니다.

```lean
def and3 (b1 : MyBool) (b2 : MyBool) (b3 : MyBool) : MyBool
  := solution!(and b1 (and b2 b3))

theorem and3_test1 : and3 MyBool.true  MyBool.true  MyBool.true  = MyBool.true  := solution!(by rfl)
theorem and3_test2 : and3 MyBool.false MyBool.true  MyBool.true  = MyBool.false := solution!(by rfl)
theorem and3_test3 : and3 MyBool.true  MyBool.false MyBool.true  = MyBool.false := solution!(by rfl)
theorem and3_test4 : and3 MyBool.true  MyBool.true  MyBool.false = MyBool.false := solution!(by rfl)
```

:::autogradedHole and3
:::

:::gradeTheorem "0.25" and3_test1 and3_test2 and3_test3 and3_test4
:::
::::
:::::

:::slidebreak
:::

# 증명 맛보기

::::full
불리언에 대한 기본 함수를 몇 개 정의했으니, 이제 그 함수들의 간단한 성질을 _증명_하는 방법을 알아봅시다. 다음은 `&&`에 대한 간단한 규칙입니다.

```display
모든 불리언 값 b에 대해, (MyBool.true && b) = b
```

이것은 _명제_, 즉 증명을 시도해 볼 수 있는 논리적 주장의 예입니다. 이 명제는 모든 {name}`MyBool` `b`에 대해 {lean}`MyBool.true && b`가 {lean}`b`와 같다고 말합니다.

이 명제를 Lean으로는 어떻게 쓸까요? 이렇게 씁니다.

```display
theorem true_and : ∀ (b : MyBool), (MyBool.true && b) = b
```

`theorem` 키워드는 우리가 명제를 진술하고 있다는 것(그리고 결국에는 증명하리라는 것)을 나타냅니다. 첫 번째 `:` 뒤의 글이 우리가 증명하려는 명제입니다.

이 명제는 앞에 기호가 몇 개 더 붙었을 뿐, 처음에 본 비형식적인 명제와 많이 닮았다는 것을 알 수 있을 것입니다. "forall"이라고 읽는 `∀` 기호는 _전칭 양화사_로, 명제에 나오는 변수 {lean}`b`를 "양화"합니다. 변수를 `∀`로 양화한다는 것은 그 명제가 변수의 타입에 속하는 가능한 모든 값에 적용된다는 뜻입니다. 여기서는 {lean}`b`에 {lean}`MyBool` 타입을 표기해서, 이 명제가 {lean}`MyBool` 타입의 모든 {lean}`b`에 대해 성립한다는 것을 나타냅니다.

증명하려는 정리를 진술했으니, 이제 증명을 살펴봅시다.
::::

::::terse
Let's prove something simple about booleans:
::::

```lean
theorem true_and : ∀ (b : MyBool), (MyBool.true && b) = b := by
  intro b
  rfl
```

::::full
이것은 무슨 뜻일까요?

먼저 `by` 키워드는 그 뒤에 오는 것이 _택틱_의 나열이라는 것을 알립니다. `by` 뒤의 `intro b`와 {tactic}`rfl`이 바로 택틱의 예입니다. 택틱 이름 위에 마우스를 올리면 Lean이 그 택틱의 설명 문서를 보여 줍니다.

택틱은 _증명 상태_를 조작하는데, 증명 상태는 Lean InfoView 패널에서 볼 수 있습니다. 증명 상태는 _턴스타일_(turnstile)이라고 읽는 기호 ⊢로 나뉩니다. 턴스타일 앞부분이 _문맥_이고, 뒷부분이 _목표_입니다. 문맥은 증명의 어느 시점에서 우리가 알고 있는 것, 즉 현재의 가정들을 기록하고, 목표는 그 시점에서 증명하려는 것입니다.

각 택틱은 목표나 문맥, 또는 둘 다를 조작해서 "해결"에 더 가까운 상태로 나아갑니다. 택틱은 현재 목표를 _닫아서_(해결해서) 그 증명을 끝낼 수도 있습니다.

이 용어들을 염두에 두고 위의 예를 차근차근 살펴봅시다.
::::

::::terse
And now let's see it in a bit more detail:
::::

```lean
theorem true_and_explained : ∀ (b : MyBool), (MyBool.true && b) = b := by
  /- 여기로 커서를 옮기면(클릭하면) InfoView에서 처음 증명 상태를
     볼 수 있습니다. 온라인으로 책을 보고 있다면
     대신 `by` 뒤의 흰 버튼을 클릭하세요.
     문맥(⊢ 앞부분)은 비어 있습니다.
     목표는 `∀ (b : MyBool), (MyBool.true && b) = b`입니다. -/
  intro b
  /- 이제 여기(또는 `intro b` 뒤의 흰 버튼)를 클릭해서
     이 택틱을 적용한 결과로 생긴 새 증명 상태를
     살펴보세요. `intro b`가 _문맥_을 어떻게 바꾸었는지 보세요.
     이제 문맥에 `b : MyBool`이 들어 있습니다.

    `intro` 택틱은 `∀`로 양화된 변수에 이름을 붙이는 데 씁니다.
    우리는 모든 `MyBool`에 대한 성질을 증명하려는 것이므로,
    알지 못하는 `MyBool` `b`를 하나 도입하고 바로 이 `b`에 대해
    성질이 성립함을 증명하는 식으로 진행합니다. 비형식적으로는
    이 단계를 이렇게 읽을 수 있습니다. "모든 `MyBool` `b`에 대해
    <어떤 성질>을 증명하고 싶다. 그러니 `b`가 임의의 `MyBool`이라고 하자...
    <그리고 이어서 바로 이 `b`에 대해 성질을 증명한다>..."
    `b`는 임의로 고른 것이므로, 이제 모든 `b`에 대해 성질을
    증명한 셈입니다.

    ∀로 시작하는 정리의 증명은 보통
    `intro`로 시작합니다.

    위의 `example`들에서처럼 `rfl` 택틱을 쓸 수 있습니다.
    이 택틱은 동등성에 대한 목표 가운데 양변이 반사성 원리에
    따라 서로 같은 것을 닫습니다. 그런데 지금
    목표를 살펴보면 `(MyBool.true && b) = b`인데, 등식의 두 변이
    글자 그대로 똑같지는 않으므로 "반사성에 의해 참"으로는
    보이지 않을 수도 있습니다. 하지만 이 택틱은 비교하기 전에
    등식의 양변을 _평가_합니다. 이
    경우에는 `and`의 정의를 보면, 첫 번째 인자가
    `MyBool.true`일 때 결과가 두 번째 인자라는 것을 알 수 있습니다.
    따라서 두 항 `MyBool.true && b`와 `b`는 한쪽이 다른 쪽으로
    평가되므로 실제로 같습니다.
  -/
  rfl
  /- 이제 증명이 끝났습니다! Lean InfoView에 "No goals"라고 나옵니다. -/
```

::::full
잘 알려진 몇몇 다른 언어(Python, Haskell 등)와 마찬가지로 Lean은 _공백에 민감_합니다. 즉, 증명의 들여쓰기가 중요하며, 들여쓰기를 바꾸면 증명의 의미가 달라질 수 있고 대개는 증명이 깨집니다.

다음과 같이 썼다면 오류가 났을 것입니다.

```lean +error (name := indent)
theorem true_and_wrong : ∀ (b : MyBool), (MyBool.true && b) = b := by
  intro b
    rfl
```

Lean 파일에서 오류 메시지를 보려면 `sf_expect_failure_in`을 잠시 `sf_expect_failure_in?`으로 바꿔 보세요. 다음과 같은 메시지가 보일 것입니다.

```leanOutput indent
Tactic `introN` failed: There are no additional binders or `let` bindings in the goal to introduce

b : MyBool
⊢ (true && b) = b
```

Lean이 이렇게 불평하는 것은 {tactic}`rfl`이 `intro b`와 같은 들여쓰기 수준에 있지 않아서, 이 두 택틱이 의도한 대로 차례로 이어진다고 인식하지 못하기 때문입니다.

일반적으로 같은 목표에 차례로 적용하는 택틱들은 같은 들여쓰기 수준으로 다음 줄들에 이어서 쓰거나, 아니면 다음처럼 같은 줄에 쓰고 `;`로 구분해야 합니다.

```lean
theorem true_and' : ∀ (b : MyBool), (MyBool.true && b) = b := by
  intro b; rfl
```
::::

:::::full
::::exercise (rating := 1) (name := "false_or_exercise")
직접 해 볼 수 있는 간단한 증명입니다. {tactic}`sorry`를 지우고 증명을 채워 넣으세요.

```lean
theorem false_or : ∀ (b : MyBool), (MyBool.false || b) = b := by
  solution!
    intro b
    rfl
```

:::gradeTheorem 1 false_or
:::
::::

이 책에서는 여러분이 실제 증명으로 바꿔 넣을 자리를 나타내는 자리표시자로 {tactic}`sorry`를 자주 씁니다. 이것은 Lean에게 정리를 증명하려 하지 말고 그냥 주어진 사실로 받아들이라고 알려 줍니다. 긴 증명을 작성해 나갈 때 유용할 수 있습니다.

하지만 조심하세요. {tactic}`sorry`라고 쓸 때마다, 안전하고 형식적으로 검사되는 Lean의 세계에 완전히 터무니없는 것이 들어올 수 있도록 문을 열어 두는 셈입니다!

```lean -keep
theorem really_bad : MyBool.true = MyBool.false := by sorry
```

지금까지 본 불리언에 대한 사실들은 꽤 단순해서, 이를 증명하는 데 필요한 택틱도 꽤 단순합니다. 이 책 전체에 걸쳐 새로운 택틱과 증명 기법을 차츰 소개할 것이고, 그에 따라 증명할 수 있는 명제도 점점 풍부해질 것입니다.

직접 불리언을 정의하고 그 기본 성질 몇 가지를 증명하는 방법을 보았으니, 이제 Lean에 내장된 {name}`Bool` 타입으로 갈아탑시다. 이 타입은 구조는 같지만 유용한 함수와 보조정리가 많이 딸려 있습니다.
:::::

::::terse
Now we'll switch to Lean's definition of booleans.
::::

```lean
end MyBool
```

## 여담: Lean의 유니코드

:::suppressPreviousHeaderWhenTerse
:::

::::full
참고로 `∀`, `⊢` 두 기호는 평범한 ASCII 문자가 아니라 유니코드 기호입니다. VS Code용 Lean 확장은 이런 기호를 편리하게 입력하는 단축 입력 기능을 제공합니다. `\`(백슬래시)를 입력하고 이어서 기호의 이름(그 기호의 "단축 코드")을 입력하기만 하면, 확장이 그것을 자동으로 실제 기호로 바꿔 줍니다. 예를 들어 `\all` 또는 `\forall`을 입력하면 `∀` 기호가 나오고, `\->` 또는 `\to`를 입력하면 `→` 기호가 나옵니다. 화면에 보이는 유니코드 기호를 어떤 백슬래시 입력으로 만드는지 알고 싶으면 그 위에 마우스를 올려 보면 됩니다. 유니코드 단축 코드의 전체 목록을 보려면 명령 팔레트를 열고(Windows/Linux에서는 Ctrl+Shift+P, macOS에서는 Cmd+Shift+P) "Lean 4: Show Unicode Input Abbreviations"를 입력한 뒤 Enter를 누르세요.
::::

## 타입

::::full
Lean의 모든 식에는 그 식이 어떤 종류의 값을 계산하는지 나타내는 타입이 있습니다. `#check` 명령은 Lean에게 식의 타입을 출력하라고 요청합니다.
::::

::::terse
We can use `#check` to check the type of an expression:
::::

```lean (name := true)
#check Bool.true
```

```leanOutput true
Bool.true : Bool
```

::::full
`#check` 뒤의 식 다음에 콜론과 타입을 붙이면, Lean은 그 식의 타입이 주어진 타입과 일치하는지 검증하고 일치하지 않으면 오류를 알립니다.
::::

```lean (name := true2)
#check (Bool.true : Bool)
#check (Bool.not Bool.true : Bool)
```

```leanOutput true2
true : Bool
```

```leanOutput true2
!true : Bool
```

::::full
{name}`Bool.not` 같은 함수도 {name}`Bool.true`나 {name}`Bool.false`와 마찬가지로 그 자체로 평범한 값입니다. 함수의 타입을 _함수 타입_이라고 부르며, 화살표를 써서 적습니다.
::::

```lean
#check Bool.not
```

::::full
{name}`Bool.not`의 타입은 {lean}`Bool → Bool`이라고 쓰고 "`Bool` 화살표 `Bool`"이라고 읽는데, 이는 "{name}`Bool` 타입의 입력이 주어지면 이 함수는 {name}`Bool` 타입의 출력을 내놓는다"라는 뜻으로 읽을 수 있습니다. 마찬가지로 {lean}`Bool → Bool → Bool`이라고 쓰는 {name}`Bool.and`의 타입은 "각각 {name}`Bool` 타입인 입력 두 개가 주어지면 이 함수는 {name}`Bool` 타입의 출력을 내놓는다"라는 뜻으로 읽을 수 있습니다.
::::

## 기존 타입으로 새 타입 만들기

::::full
지금까지 본 열거 타입은 그 정의가 유한한 원소 집합, 즉 생성자들을 명시적으로 나열하기 때문에 그런 이름이 붙었습니다. 다음은 좀 더 흥미로운 귀납 타입 정의인 `Color`로, 생성자 중 하나가 인자를 받습니다.
::::

:::terse
A more interesting type definition:
:::

```lean
inductive RGB : Type where
  | red
  | green
  | blue

inductive Color : Type where
  | black
  | white
  | primary (p : RGB)
```

:::full
_생성자 식_은 생성자를 0개 이상의 다른 생성자나 생성자 식에 적용해서 만드는데, 이때 선언된 생성자 인자의 개수와 타입을 지켜야 합니다. 예를 들어 다음은 올바른 생성자 식이지만...

- {name}`RGB.red`
- {name}`Bool.true`
- {name}`Color.primary` {name}`RGB.red`

...다음은 그렇지 않습니다.

- `RGB.red Color.primary`
- `Bool.true RGB.red`
- `Color.primary (Color.primary RGB.red)`
:::

:::slidebreak
:::

{name}`Day`와 {name}`MyBool`에서 했던 것처럼, 패턴 매칭을 사용해 색에 대한 함수를 정의할 수 있습니다.

```lean
def monochrome (c : Color) : Bool :=
  match c with
  | Color.black => Bool.true
  | Color.white => Bool.true
  | Color.primary p => Bool.false
```

:::full
`primary` 생성자는 인자를 받으므로, `.primary`와 매칭되는 패턴에는 변수나 알맞은 타입의 상수, 또는 `_` 중 하나가 들어가야 합니다. Lean에서는 생성자의 인자가 상관없을 때 _와일드카드_라고 부르는 `_`를 쓰는 것이 관례입니다. `monochrome`의 정의에서는 `Color.primary`의 인자를 쓰지 않으므로, 다음과 같이 정의하는 편이 더 관용적입니다.
:::

:::terse
We can use a _wildcard_ pattern `_` to match something we don't care about:
:::

```lean
def monochrome' (c : Color) : Bool :=
  match c with
  | Color.black => Bool.true
  | Color.white => Bool.true
  | Color.primary _ => Bool.false
```

{name}`Color.primary`에 상수 인자를 써서 특정 원색과 매칭할 수도 있습니다.

```lean
def isRed (c : Color) : Bool :=
  match c with
  | Color.black => Bool.false
  | Color.white => Bool.false
  | Color.primary RGB.red => Bool.true
  | Color.primary _ => Bool.false
```

:::ignore
```lean -show
variable (c : Color) (r : RGB)
```
:::

:::full
패턴 {lean}`Color.primary RGB.red`는 {lean}`c`가 인자 {name}`RGB.red`를 받은 {name}`Color.primary`일 때만 매칭됩니다. 패턴 {lean}`Color.primary _`는 모든 {name}`Color.primary` 색과 매칭되지만, 패턴은 순서대로 검사되므로 색이 {name}`RGB.red`이면 {lean}`Color.primary _` 경우에는 결코 도달하지 않습니다.
:::

같은 함수를 작성하는 또 다른 방법은 match 문을 명시적으로 중첩하는 것입니다.

```lean
def isRed' (c : Color) : Bool :=
  match c with
  | Color.black => Bool.false
  | Color.white => Bool.false
  | Color.primary r =>
    match r with
    | RGB.red => Bool.true
    | _ => Bool.false
```

이 {name}`isRed'` 함수는 {name}`isRed`와 같은 결과를 냅니다. 또한 이 함수는 패턴 변수를 해당 분기에서 _사용_하는 예도 보여 줍니다.

:::::full
{lean}`Color.primary r` 패턴은 {name}`RGB` 인자를 변수 {lean}`r`에 저장한 다음, 그 인자에 대해 패턴 매칭을 해서 최종 결과를 만들어 냅니다.

::::exercise (rating := 1) (name := "is_weekend")
`Day`를 받아서 그날이 주말일 때 그리고 그때에만 `true`를 반환하는 함수를 정의하세요.

그런 다음 아래 `example` 블록들의 우변을 채우세요. 둘 다 올바르게 했다면 이 블록들은 오류를 내지 않고 {tactic}`sorry`도 쓰지 않을 것입니다.

힌트: 가능한 요일 하나하나에 대해 패턴 매칭을 해서 이 함수를 작성할 수도 있고, 더 짧은 해답을 궁리해 볼 수도 있습니다...

```lean
def is_weekend (d : Day) : Bool
  := solution!
    (match d with
    | Day.saturday => true
    | Day.sunday => true
    | _ => false
    )

theorem is_weekend_test1 : is_weekend Day.sunday = true := solution!(by rfl)
theorem is_weekend_test2 : is_weekend Day.friday = false := solution!(by rfl)
```

:::autogradedHole is_weekend
:::

:::gradeTheorem "0.5" is_weekend_test1 is_weekend_test2
:::
::::

::::exercise (rating := 1) (name := "isInversion")
두 색을 받아서 두 번째 색이 첫 번째 색의 _반전_이면 `true`를, 그렇지 않으면 `false`를 반환하는 함수를 정의하세요.

반전은 경우별로 정의됩니다. 검은색은 흰색의 반전이고, 그 반대도 마찬가지입니다. 빨간색은 파란색의 반전이고, 그 반대도 마찬가지입니다. 초록색은 어떤 색의 반전도 아닙니다.

앞에서처럼 `example` 블록들의 우변을 작성해서 {tactic}`sorry` 없이 통과하도록 하세요.

```lean
def isInversion (c1 c2 : Color) : Bool
  := solution!
    (match c1, c2 with
    | Color.black, Color.white => Bool.true
    | Color.white, Color.black => Bool.true
    | Color.primary RGB.red, Color.primary RGB.blue => Bool.true
    | Color.primary RGB.blue, Color.primary RGB.red => Bool.true
    | _, _ => false
    )

theorem isInversion_test1 : isInversion Color.black Color.white = true := solution!(by rfl)
theorem isInversion_test2 : isInversion Color.white Color.black = Bool.true := solution!(by rfl)
theorem isInversion_test3 : isInversion (Color.primary RGB.red) (Color.primary RGB.blue) = Bool.true :=
  solution!(by rfl)
theorem isInversion_test4 : isInversion (Color.primary RGB.green) (Color.primary RGB.red) = Bool.false :=
  solution!(by rfl)
```

:::autogradedHole isInversion
:::

:::gradeTheorem "0.25" isInversion_test1 isInversion_test2 isInversion_test3 isInversion_test4
:::
::::
:::::

## 네임스페이스

::::full
이 장에서는 이미 몇 군데에서, 서로 충돌할 수 있는 이름들을 관리하기 위해 Lean의 _네임스페이스_ 시스템을 사용했습니다. 이제 이 시스템이 어떻게 동작하는지 더 자세히 들여다볼 수 있을 만큼 충분히 살펴보았습니다.

선언들을 `namespace X ... end X`로 감싸면, 바깥에서 그 안에 선언된 이름을 가리킬 때는 그냥 `foo`가 아니라 `X.foo`처럼 접두사 `X.`를 붙여야 합니다. 규모가 큰 Lean 프로젝트에서는 다른 프로그래밍 언어에서 모듈을 쓰는 것과 비슷하게 네임스페이스를 사용해 정의와 정리를 조직합니다.
::::

:::terse
`namespace` declarations create separate namespaces.
:::

```lean (name := ns1)
def myFoo : Bool := true
namespace Playground
def myFoo : RGB := RGB.blue
end Playground

#check myFoo
#check Playground.myFoo
```

```leanOutput ns1
myFoo : Bool
```

```leanOutput ns1
Playground.myFoo : RGB
```

:::full
네임스페이스는 닫았다가 나중에 몇 번이든 다시 열어서, 새 정의를 추가하거나 기존 정의에 더 편리하게 접근할 수 있습니다. `namespace` 안에 있을 때는 그 네임스페이스의 정의를 접두사 없이 가리킬 수 있습니다.
:::

```lean (name := ns2)
namespace Playground
def myBar : RGB := myFoo
end Playground

#check Playground.myBar
```

```leanOutput ns2
Playground.myBar : RGB
```

::::full
Lean은 귀납 타입의 각 생성자에 {name}`RGB.blue`처럼 타입 이름을 접두사로 붙인 이름을 줍니다. {name}`RGB` `namespace`에 들어가면 그 생성자들을 `RGB` 접두사 없이 쓸 수 있습니다. 예를 들어 아래에서는 그냥 `blue`라고 쓸 수 있습니다.
::::

::::terse
The names of an inductive type's constructors are prefixed by the type's name.
::::

```lean
namespace RGB
def myBlue : RGB := blue
end RGB
```

최상위 정의의 이름 앞에도 네임스페이스를 접두사로 붙일 수 있는데, 그러면 정의 본문에서는 그 네임스페이스가 임시로 열립니다.

```lean (name := rgb_1)
-- 다음은 정의가 `RGB.`로 한정되어 있으므로 동작합니다
def RGB.myOtherBlue : RGB := myBlue

#check RGB.myBlue
#check RGB.myOtherBlue
```

```leanOutput rgb_1
RGB.myBlue : RGB
```

```leanOutput rgb_1
RGB.myOtherBlue : RGB
```

```lean +error (name := rgb_2)
-- 이것은 동작하지 않습니다. 식별자가 정의되어 있지 않습니다
#check myBlue
```

```leanOutput rgb_2
Unknown identifier `myBlue`
```

::::full
마찬가지로 `nextWorkingDay`의 정의를 `Day` 네임스페이스 안에서 다음과 같이 다시 쓸 수 있습니다.
::::

```lean
def Day.nextWorkingDay' (d : Day) : Day :=
  match d with
  | monday    => tuesday
  | tuesday   => wednesday
  | wednesday => thursday
  | thursday  => friday
  | friday    => monday
  | saturday  => monday
  | sunday    => monday
```

:::full
`open`을 써서 네임스페이스의 정의들을 현재 스코프로 가져올 수도 있습니다. 그러고 나면 그 네임스페이스의 정의는 무엇이든 접두사 없이 가리킬 수 있습니다.
:::

:::terse
`open` brings definitions from a namespace into scope.
:::

```lean (name := ns_1)
namespace MyNamespace
def myDef : Bool := Bool.true
end MyNamespace

open MyNamespace

#check myDef
```

```leanOutput ns_1
MyNamespace.myDef : Bool
```

네임스페이스의 정의 전부가 아니라 _일부_만 현재 스코프로 가져오고 싶다면 `open (...)` 형태를 쓸 수 있습니다.

```lean (name := ns_2)
namespace MyOtherNamespace
def myHiddenDef : Bool := Bool.true
def myVisibleDef : Bool := Bool.false
end MyOtherNamespace

open MyOtherNamespace (myVisibleDef)

-- 이제 `myVisibleDef`는 한정하지 않고 쓸 수 있습니다:
#check myVisibleDef
```

```leanOutput ns_2
MyOtherNamespace.myVisibleDef : Bool
```

하지만 `open`에 포함하지 않은 `myHiddenDef`는 여전히 한정해서 써야 합니다.

```lean +error (name := ns_3)
#check myHiddenDef
```

```leanOutput ns_3
Unknown identifier `myHiddenDef`
```

::::full
{name}`true`, {name}`false` 같은 생성자와 {name}`not` 같은 함수를 {name}`Bool`로 한정하지 않고도, 또 `Bool` `namespace`를 명시적으로 `open`하지 않고도 쓸 수 있는 이유가 궁금할지도 모르겠습니다. Lean에는 `namespace`의 이름을 접두사 없이 _내보내는_(export) 방법이 있는데, 그 효과는 이후 코드에서 그 `namespace`를 선택적으로 `open`하는 것과 같습니다. Lean의 프렐류드(prelude)는 표준 라이브러리에서 자주 쓰는 이름들을 이렇게 내보내 둡니다. 이 메커니즘은 거의 쓰이지 않으므로 여기서는 설명하지 않겠습니다.
::::

::::terse
Lean's prelude exports common names from the `Bool` `namespace`.
::::

```lean (name := tt)
#check Bool.true
#check true
```

```leanOutput tt
Bool.true : Bool
```

```leanOutput tt
Bool.true : Bool
```

::::full
마지막으로, Lean은 `.`으로 시작하는 이름의 빠진 접두사를 식의 기대 타입을 이용해 채울 수 있는 경우가 많습니다. 그래서 완전히 한정한 {name}`Day.monday` 꼴 대신 그냥 `.monday`라고 쓸 수 있습니다.

예를 들어 기대 타입이 {name}`Day`이면 Lean은 `.monday`를 {name}`Day.monday`로 해석합니다. 문맥으로 기대 타입이 정해지지 않으면 Lean은 오류를 보고합니다.

따라서 예를 들어 {name}`nextWorkingDay`를 다음과 같이, 매칭하는 값과 반환하는 값 모두에 짧은 꼴을 써서 작성할 수도 있습니다.
::::

::::terse
Lean can often use the expected type to resolve a name beginning with `.`:
::::

```lean
def nextWorkingDay' (d : Day) : Day :=
  match d with
  | .monday    => .tuesday
  | .tuesday   => .wednesday
  | .wednesday => .thursday
  | .thursday  => .friday
  | .friday    => .monday
  | .saturday  => .monday
  | .sunday    => .monday
```

::::full
여기서는 `d`의 타입과 함수의 반환 타입이 모두 {name}`Day`로 선언되어 있습니다. 그래서 함수 본문에서 `.monday` 꼴을 쓰면 Lean은 그것이 `Day.monday`를 뜻할 수밖에 없다는 것을 알아낼 수 있습니다. 하지만 아래 예에는 기대 타입이 없어서, Lean은 `.true`라는 이름의 선언 가운데 어느 것을 의도했는지 정할 수 없습니다. 이럴 때는 오류가 납니다.
::::

::::terse
Here, Lean can't figure out which version of `.true` we mean.
::::

```lean +error (name := am)
#check .true
```

```leanOutput am
Invalid dotted identifier notation: The expected type of `.true` could not be determined

Hint: Using one of these would be unambiguous:
  [apply] `true`
  [apply] `MyBool.true`
  [apply] `Lake.Toml.true`
  [apply] `Lean.LBool.true`
  [apply] `Std.Do.ExceptConds.true`
  [apply] `Lean.Meta.Grind.Filter.true`
```

하지만 다음 예에서는 {name}`Bool.not`이 {name}`Bool` 인자를 받으므로, Lean은 여기의 `.true`가 {name}`Bool`이어야 한다는 것을 압니다.

```lean (name := bt)
#check (Bool.not .true)
```

```leanOutput bt
!true : Bool
```

:::::full

::::exercise (rating := 1) (name := "custom_namespace_checks") (manual := true)
아래 각 명령의 출력을 예측해 보세요. 이 명령들이 어느 네임스페이스 안에 있느냐에 따라 결과가 달라질까요? 어떻게 달라질까요?

```
#check .black           -- 여기에 예측을 적으세요.
#check Color.black      -- 여기에 예측을 적으세요.
#check RGB              -- 여기에 예측을 적으세요.
#check Playground.myFoo -- 여기에 예측을 적으세요.
```

예측을 다 적었으면 이 줄들을 주석에서 꺼내 책의 실행되는 부분에 복사해 넣고 평가해 보세요.
::::

:::grade
```
GRADE_MANUAL 1: custom_namespace_checks
```
:::
:::::

## 매개변수가 여러 개인 생성자 (튜플 타입)

:::dev "Mike Hicks (mwhicks1)" PotentialImprovement
This content is not needed -- we introduce tuples in Lists as
NatProd. However, a bunch of this text is interesting, so we should
consider moving it (and perhaps examples too) to improve
that section.
:::

```lean
namespace Playground
```

::::full
귀납 타입의 생성자는 매개변수를 0개나 1개만이 아니라 여러 개 가질 수도 있습니다. 이 기능을 이용하면 Lean에서 _튜플 타입_을 정의할 수 있습니다.

예로 니블(nibble, 바이트의 절반)을 이루는 4비트를 표현하는 경우를 생각해 봅시다. 먼저 {name}`Bool`과 닮은 데이터 타입 `Bit`을 (가능한 두 비트 값에 생성자 `b1`과 `b0`을 써서) 정의하고, 그다음 비트 네 개의 튜플인 데이터 타입 `Nibble`을 정의합니다.
::::

:::terse
A `Nibble` is half a byte — four bits.
:::

```lean (name := nb1)
inductive Bit : Type where
  | b1
  | b0

inductive Nibble : Type where
  | bits (x0 x1 x2 x3 : Bit)

#check Nibble.bits .b1 .b0 .b1 .b0
```

```leanOutput nb1
Nibble.bits Bit.b1 Bit.b0 Bit.b1 Bit.b0 : Nibble
```

::::full
`bits` 생성자는 생성자와 함수 모두에 쓸 수 있는, 매개변수가 여러 개인 선언의 편의 기능 하나를 보여 줍니다. 변수의 타입이 모두 같으므로 `(x0 : Bit) (x1 : Bit) ...`라고 쓰는 대신 `(x0 x1 ... : Bit)`이라고 쓰는 것입니다. 앞에서 본 함수 정의 {name}`MyBool.or`에서도 `or (b1 : MyBool) (b2 : MyBool)` 대신 `or (b1 b2 : MyBool)`이라고 써서 똑같이 할 수 있었습니다.

`bits` 생성자는 내용물을 감싸는 포장지 역할을 합니다. 포장은 패턴 매칭을 할 때 풀립니다. 아래의 `allZero` 함수가 그 예로, 이 함수는 `Nibble`의 비트가 모두 `b0`인지 검사합니다.
::::

:::slidebreak
:::

:::terse
We can deconstruct a Nibble by pattern matching.
:::

```lean
def allZero (nb : Nibble) : Bool :=
  match nb with
  | .bits .b0 .b0 .b0 .b0 => true
  | .bits _   _   _   _   => false

example : allZero (.bits .b1 .b0 .b1 .b0) = false := by rfl
example : allZero (.bits .b0 .b0 .b0 .b0) = true  := by rfl

end Playground
```

### 구조체

:::suppressPreviousHeaderWhenTerse
:::

생성자가 하나뿐인 귀납 타입은 다른 프로그래밍 언어의 레코드 타입에 해당하는 `structure`로 정의할 수도 있습니다.

```lean
structure NibbleStruct : Type where
  x0 : Playground.Bit
  x1 : Playground.Bit
  x2 : Playground.Bit
  x3 : Playground.Bit
```

:::full
이 타입의 인스턴스는 `.bits .b0 .b0 .b0 .b0`처럼 만드는 대신 다음과 같이 씁니다.
:::

```lean (name := nbs)
#check NibbleStruct.mk .b0 .b0 .b0 .b0
```

```leanOutput nbs
{ x0 := Playground.Bit.b0, x1 := Playground.Bit.b0, x2 := Playground.Bit.b0, x3 := Playground.Bit.b0 } : NibbleStruct
```

`.mk` 생성자는 Lean이 알아서 만들어 줍니다.

:::full
구조체 값을 만드는 더 좋은 방법은 필드 이름을 써서 각 필드에 값을 지정하는 것입니다.
:::

```lean
def zeroNibble : NibbleStruct := {
    x0 := .b0
    x1 := .b0
    x2 := .b0
    x3 := .b0
  }
```

:::full
결과 타입이 {name}`NibbleStruct` 타입으로 선언되어 있으므로 Lean은 우리가 어느 구조체의 어느 필드를 말하는지 압니다. {name}`NibbleStruct.mk`와 달리 이 생성 구문은 필드의 순서에 의존하지 않습니다.

구조체를 처음부터 만드는 것 말고도 기존 구조체를 "갱신"할 수도 있습니다. 즉, 기존 구조체의 필드 일부를 재사용하면서 새 구조체를 만들 수 있습니다.
:::

:::terse
We can "update" a structure like this:
:::

```lean
def setFirstTwoBits (old : NibbleStruct)
    (newX0 : Playground.Bit)
    (newX1 : Playground.Bit) : NibbleStruct :=
  { old with x0 := newX0, x1 := newX1 }
```

:::full
식 `{ old with ... }`는 `x0`과 `x1`에는 주어진 값이 들어 있고 나머지 필드는 `old`에서 복사해 온 새 {name}`NibbleStruct` 값을 만듭니다. `old`가 수정되지 않았다는 점을 기억하세요. 우리는 기존 구조체에서 출발해 새 구조체를 만든 것입니다.
:::

:::terse
When variables and field names match, construction is easier.
:::

```lean
def makeNibbleStruct (x0 x1 x2 x3 : Playground.Bit) : NibbleStruct :=
  { x0, x1, x2, x3 }
```

:::full
필드와 그 값을 제공하는 변수의 이름이 같으면 Lean에서는 이름만 쓸 수 있습니다. 따라서 `{ x0, x1, x2, x3 }`는 `{ x0 := x0, x1 := x1, x2 := x2, x3 := x3 }`의 줄임 표기입니다. 이를 _필드 약식 표기_(field abbreviation)이라고 합니다.
:::

## 자연수

::::full
장의 이 부분은 네임스페이스 안에 넣어서, 우리가 직접 만드는 수의 정의가 표준 라이브러리의 정의와 충돌하지 않게 합니다. 우리의 정의는 표준 정의와 같으며, 책의 나머지 부분에서는 표준 정의를 씁니다.
::::

```lean
namespace NatPlayground
```

::::full
지금까지 정의한 타입은 {name}`Day`, {name}`MyBool`, {name}`Playground.Bit` 같은 열거 타입이든, 이들로 만든 {name}`Playground.Nibble` 같은 튜플 타입이든 모두 유한합니다. 반면에 자연수는 무한 집합이므로, 이를 표현하려면 조금 더 풍부한 형태의 귀납 타입 선언, 바로 _재귀적_ 귀납 타입을 써야 합니다.

재귀가 필요하다는 점은 분명하지만, 수를 재귀적으로 정의해 표현하는 방법은 여러 가지가 있어 그중에서 고를 수 있습니다. 여러분은 틀림없이 0부터 9까지의 숫자를 써서 예를 들어 123이라는 수를 만드는 십진 표기법(밑 10)에 익숙할 것입니다. 같은 수를 7B로 나타내는 십육진 표기법(밑 16)이나, 173으로 나타내는 팔진법(밑 8), 또는 1111011로 나타내는 이진법(밑 2)도 접해 보았을 가능성이 큽니다. 숫자를 열거 타입으로 표현하면 이 가운데 어느 것이든 자연수의 표현으로 쓸 수 있습니다.

이 선택지 각각이 유용한 상황이 있습니다. 이진 표현은 숫자를 서로 다른 두 전압 수준만으로 나타낼 수 있어서 회로가 단순해지므로 컴퓨터 하드웨어에서 중요합니다.

여기서는 증명을 간결하게 하려고 그보다도 더 단순한 _일진_(밑 1) 표현을 고릅니다. Lean 데이터 타입으로 나타낼 때 이 표현은 생성자 두 개를 씁니다. `zero` 생성자는 수 0을 나타냅니다. `succ` 생성자는 자연수 {lean}`n`의 표현에 적용하여 {lean}`n + 1`의 표현을 만들어 내는데, 여기서 `succ`은 "후자(successor)"를 뜻합니다. 그러면 수 {lean}`n`은 `zero`에 `succ`을 `n`번 적용한 것으로 표현됩니다.

다음은 데이터 타입의 완전한 정의입니다.
::::

:::terse
For simplicity in proofs, we choose a _unary_ representation of natural numbers.
:::

```lean
inductive Nat : Type where
  | zero
  | succ (n : Nat)
```

:::full
Lean의 마법을 조금 부리면 0, 1, 2 같은 보통의 수 리터럴이 문맥상 말이 될 때마다 우리의 새 {name}`Nat` 타입의 값으로 해석되게 할 수도 있습니다. 기술적인 세부 사항은 중요하지 않습니다.
:::

:::details "라이브러리 Nat에서 SFL Nat으로의 강제 변환"
```lean
def ofNat : _root_.Nat → Nat
  | .zero => .zero
  | .succ n => .succ (ofNat n)

instance (n : _root_.Nat) : OfNat Nat n := ⟨ofNat n⟩
attribute [pp_nodot] Nat.succ
```
:::

:::full
수를 나타내는 줄임 표기를 몇 가지 정의하겠습니다. 어디서나 `.` 표기법을 쓰지 않아도 되도록 이것들을 `Nat` 네임스페이스 안에 넣습니다.
:::

:::terse
Eventually we'll swap to Lean's definition of natural numbers, which is very similar to this.
:::

```lean
namespace Nat

def one   : Nat := succ zero
def two   : Nat := succ one
def three : Nat := succ two
def four  : Nat := succ three
```

{name}`Nat`에 대한 함수도 작성할 수 있습니다.

```lean
def pred (n : Nat) : Nat :=
  match n with
  | zero => zero
  | succ n' => n'

def minusTwo (n : Nat) : Nat :=
  match n with
  | zero => zero
  | succ (zero) => zero
  | succ (succ n') => n'

#eval minusTwo four
```

{name}`succ`, {name}`pred`, {name}`minusTwo`의 타입을 살펴봅시다.

```lean (name := nat1)
#check (succ)
#check (pred)
#check (minusTwo)
```

```leanOutput nat1
succ : Nat → Nat
```

```leanOutput nat1
pred : Nat → Nat
```

```leanOutput nat1
minusTwo : Nat → Nat
```

이것들은 모두 수에 적용하여 수를 얻을 수 있는 것들입니다. 하지만 {name}`succ`과 나머지 둘 사이에는 차이가 있습니다.

::::full
{name}`pred`나 {name}`minusTwo` 같은 함수는 _계산 규칙_을 주어 정의하지만(예를 들어 {name}`pred`의 정의는 {lean}`pred (succ (succ zero))`를 {lean}`succ zero`로 단순화할 수 있다고 말해 줍니다), {name}`succ`의 정의에는 그런 동작이 붙어 있지 않습니다. 인자에 적용할 수 있다는 의미에서 함수와 비슷하기는 하지만, 실제로는 아무것도 _하지_ 않습니다! 그저 수를 적는 방법일 뿐입니다.
::::

:::slidebreak
:::

::::full
_재귀 함수_, 즉 기저 경우에 이를 때까지 자기 자신을 거듭 호출하는 함수도 정의할 수 있습니다. 재귀는 함수형 프로그래밍에서 반복 계산의 핵심이며, 이 강의에서는 재귀 함수를 아주 많이 사용할 것입니다.

먼저 간단한 재귀 함수 `even`을 정의하고, 그다음 조금 더 정교한 재귀 함수 `add`를 정의합니다.
::::

:::terse
Here are some recursive functions on natural numbers:
:::

```lean
def even (n : Nat) : Bool :=
  match n with
  | zero => true
  | succ (zero) => false
  | succ (succ n') => even n'

example : even one = false := by rfl
example : even four = true := by rfl
```

:::slidebreak
:::

`odd`도 비슷한 재귀 선언으로 정의할 수 있지만, 더 간단한 방법이 있습니다.

```lean
def odd (n : Nat) : Bool :=
  not (even n)

example : odd one = true := by rfl
example : odd four = false := by rfl
```

:::slidebreak
:::

다음 함수는 매개변수를 여러 개 받고, 그중 두 번째 매개변수에 대해 재귀합니다.

```lean
def add (n : Nat) (m : Nat) : Nat :=
  match m with
  | zero => n
  | succ m' => succ (add n m')
```

```lean (name := three_1)
#eval add one two -- succ (succ (succ zero)) -- 즉, 3입니다!
```

```leanOutput three_1
NatPlayground.Nat.succ (NatPlayground.Nat.succ (NatPlayground.Nat.succ (NatPlayground.Nat.zero)))
```

우리의 {name}`add` 함수에 대한 중위 표기법도 정의할 수 있습니다.

```lean
scoped infixl:65 " + " => add
```

```lean (name := three_2)
#eval one + two -- succ (succ (succ zero)) -- 즉, 이번에도 3입니다.
```

```leanOutput three_2
NatPlayground.Nat.succ (NatPlayground.Nat.succ (NatPlayground.Nat.succ (NatPlayground.Nat.zero)))
```

# 재작성에 의한 증명

## Lean에서 함수의 성질 증명하기

::::full
{name}`Nat`에 대해 재귀하면서 결과로도 {name}`Nat`을 돌려주는 {name}`add`는 좀 더 정교한 부류의 함수를 보여 주는 첫 번째 예입니다. 이 장과 이후의 장들에서는 `add`처럼 {name}`Nat` 같은 귀납 데이터 타입 위에서 동작하는 재귀 함수의 성질을, 그 동작에 관한 _단순화 규칙_(_특성화 보조정리_라고도 합니다)을 써서 _증명_할 것입니다.

다음은 {name}`add`에 관한 단순화 규칙입니다.

- {lean}`n + zero = n`

Lean에서는 이 규칙을 다음과 같이 씁니다.
::::

::::terse
We can prove properties of recursive functions like {name}`add`:
::::

```lean
theorem add_zero : ∀ n : Nat, n + zero = n := by
  intro n
  rfl
```

```lean (name := add_zero)
#check add_zero
```

```leanOutput add_zero
NatPlayground.Nat.add_zero (n : Nat) : n + zero = n
```

단순화 규칙 {name}`add_zero`를 이용하면 자연수에 관한 간단한 증명을 해낼 수 있습니다.

```lean
theorem add_zero_zero : ∀ n : Nat, n + zero + zero = n := by
  intro n
  rewrite [add_zero]
  rewrite [add_zero]
  rfl
```
::::full
이 증명은 다음 절에서 차근차근 살펴보겠습니다.
::::

## 증명 상태와 택틱

:::suppressPreviousHeaderWhenTerse
:::

::::full
{name}`add_zero_zero`의 증명에 쓰인 {tactic}`rewrite` 택틱은 증명의 목표를 등식에 따라 변환하는 데 쓰입니다. 대괄호 안의 {name}`add_zero`는 {tactic}`rewrite` 택틱에 주는 _인자_입니다.

이 정리를 다시 한번 자세히 살펴봅시다.
::::

::::terse
Here is the previous proof in more detail:
::::

```lean
theorem add_zero_zero_explained : ∀ n : Nat, n + zero + zero = n := by
  intro n
  /- `n`을 도입하고 나면 목표는 `n + zero + zero = n`입니다.
     이 식을 단순화하려면 어떻게 해야 할까요? 아래 rewrite의
     `add_zero` 위에 커서를 올려 보면 그 타입이
     `n + zero = n`임을 알 수 있습니다. 따라서 이 단순화 규칙을
     써서 목표에 나타난 `n + zero`를
     `n`으로 바꿀 수 있습니다. -/
  rewrite [add_zero]
  /- 이제 여기를 클릭해서 택틱을 실행한 결과로 생긴 새 증명
     상태를 확인해 보세요. 목표의 `n + zero + zero`가
     `n + zero`로 바뀐 것을 눈여겨보세요. -/
  rewrite [add_zero]
  /- 목표가 다시 `n + zero`에서 `n`으로 바뀝니다. 이제 증명
     상태는 양변이 같은 등식이므로 `rfl` 택틱으로
     닫을 수 있습니다. -/
  rfl
  /- 이제 증명이 끝났습니다! Lean InfoView는 목표가 없다고
     ("No goals") 알려 줍니다. -/
```

다음 증명을 직접 해 보세요(앞의 것과 비슷합니다).

```lean
theorem add_zero_zero_zero : ∀ n : Nat, n + zero + zero + zero = n := by
  workinclass!
    intro n
    rewrite [add_zero]
    rewrite [add_zero]
    rewrite [add_zero]
    rfl
```

## {tactic}`rewrite` 택틱

:::suppressPreviousHeaderWhenTerse
:::

::::full
{tactic}`rewrite` 택틱은 대괄호 안에 주어진 규칙(하나 또는 여러 개)에 따라 목표나 가설(의 일부)을 재작성하라고 Lean에게 지시합니다. 예를 들어 임의의 {lean}`n`에 대해 {lean}`n + zero`가 {lean}`n`과 같다는 규칙 {name}`add_zero`가 주어지면, 증명에 나타나는 {lean}`n + zero`는 어느 것이든 `rewrite [add_zero]`로 {lean}`n`으로 바꿀 수 있습니다.
::::

## {tactic}`rfl` 택틱

:::suppressPreviousHeaderWhenTerse
:::

::::full
{tactic}`rfl` 택틱은 임의의 `a`에 대해 `a = a` 꼴의 목표를 닫습니다. 이 택틱은 등식의 양변이 _정의상 같은지_, 즉 같은 항으로 축약되는지 검사합니다. (그러므로 특히 어떤 항이든 언제나 자기 자신과 정의상 같습니다.)
::::

::::terse
The {tactic}`rfl` closes a goal that looks like `a = a`, reducing both sides of the equality in
the process.
::::

## 새로운 {lean}`add` 규칙

::::full
다음은 덧셈에 관한 또 하나의 기본 규칙입니다.

{lean}`n + (succ m) = succ (n + m)`.

{name}`succ`을 이리저리 옮기려면 바로 이 규칙이 필요합니다.

Lean으로는 이렇게 씁니다.
::::

::::terse
Here's another rule we can use for {name}`add`:
::::

```lean
theorem add_succ : ∀ n m : Nat, n + (succ m) = succ (n + m) := by
  intro n m
  rfl
```

이제 {name}`add_succ`을 증명에 써 봅시다.

```lean
theorem add_one (n : Nat) : n + (succ zero) = succ n + zero := by
  rewrite [add_succ]
  rewrite [add_zero]
  rewrite [add_zero]
  rfl
```

::::full
이 증명들을 VS Code에서 한 단계씩 따라가 보기를 권합니다. 즉, 커서를 택틱 하나씩 지나가게 옮기면서 각 택틱이 증명 상태를 어떻게 바꾸는지 보고, {tactic}`rewrite`에 준 인자 하나하나 위에 마우스를 올려 그 타입을 확인해 보세요.
::::

## 축약 불가능성, 재작성, 증명 공학

::::full
Lean에도 다른 프로그래밍 언어와 마찬가지로 좋은 소프트웨어를 작성하기 위한 관례와 모범 사례가 있습니다. Lean은 객체 지향 프로그래밍에서 영감을 받아 _캡슐화_를 선호합니다. OOP에서는 객체의 필드를 인터페이스에 드러내는 것을 나쁜 스타일로 여깁니다. 그 대신 필드에는 (게터와 세터 같은) 객체의 메서드를 통해서만 접근할 수 있어야 합니다. 이렇게 하면 객체의 정의가 감춰지므로, 나중에 필드나 구현이 바뀌더라도 객체가 바깥 세계에 드러내는 인터페이스는 그대로 유지됩니다. 간단한 예제에서는 이런 관례가 지나치게 깐깐해 보일 수 있지만, 복잡한 코드베이스에서는 시스템이 유지 보수할 수 없는 지경에 이르지 않도록 막아 주는 중요한 불변식을 지키는 유일한 방법입니다.

Lean의 프로그램과 증명에도 같은 원칙이 적용됩니다. 이 장에서는 {tactic}`rfl`로 함수의 구현을 보이지 않게 펼치는 대신, 오로지 함수의 단순화 규칙만을 통해 함수에 관한 사실을 증명할 것입니다. 이렇게 하면 계산 단계가 모두 눈에 보이고, 증명이 함수의 정의가 아니라 인터페이스에 기대게 됩니다.

이렇게 할 수 있는 것은 기초가 되는 정리 {name}`add_zero`와 {name}`add_succ`이 {name}`add`의 동작을 특징지어 주므로 식을 단순화하는 데 {tactic}`rfl`을 쓸 필요가 없기 때문입니다. 대신 {name}`add`가 어떻게 평가되는지 기술하고 싶은 곳이라면 어디서든 이 정리들로 재작성하면 됩니다. 실제 Lean 개발 프로젝트에서는 단순화 규칙을 써서 증명을 작성하는 스타일이 표준이며, 모두가 그렇게 하기를 기대합니다.

앞으로 몇 장 동안은 이런 펼치기를 막기 위해 정의를 `attribute [irreducible]`로 표시합니다. 그러면 {tactic}`rfl`은 이 정의들을 뒤에서 몰래 펼칠 수 없고, 단순화 규칙으로 재작성하고 나서 남은 간단한 등식만 닫습니다. 당분간 `attribute [irreducible]`를 써서 단순화 규칙을 쓰는 스타일을 강제하는 것은, 앞으로 여러분이 이 스타일을 자연스럽게 받아들이게 하기 위해서입니다. 이 규율은 뒤의 장들에서 완화할 것입니다.
::::

::::terse
After proving the theorems that characterize a definition,
we mark the definition `irreducible` to require rewriting by them instead
of using {tactic}`rfl`.
::::

```lean
attribute [irreducible] add
```

이 단순화 규칙들은 일정한 패턴도 따릅니다. 최대한 분명하게 보이도록 `+` 표기법 없이 {name}`add`의 정의를 다시 살펴봅시다.

```lean
namespace AddPlayground

def add (n : Nat) (m : Nat) : Nat :=
  match m with
  | zero => n
  | succ m' => succ (add n m')

theorem add_zero : ∀ (n : Nat), add n zero = n := by
  intro n
  rfl

theorem add_succ : ∀ (n m : Nat), add n (succ m) = succ (add n m) := by
  intro n m
  rfl

end AddPlayground
```

::::full
{name}`add_zero`와 {name}`add_succ`은 각각 {name}`add`를 정의하는 `match` 문의 분기 하나에 대응하며, 그 경우에 {name}`add`의 평가가 어떻게 진행되는지 기술합니다. {name}`add_zero` 정리는 {lean}`add n zero`가 어떻게 평가되는지 기술하고, {name}`add_succ`은 {lean}`add n (succ m)`이 어떻게 평가되는지 (기호적으로) 기술합니다.

이것은 일반적인 패턴의 한 사례입니다. 귀납 타입에 대해 패턴 매칭하는 정의마다, 그 함수를 지나는 제어 흐름의 분기 하나당 단순화 규칙을 하나씩 마련할 것입니다.

그래서 예를 들어 `pred`의 정의에는 단순화 규칙이 두 개 필요합니다.
::::

::::terse
Each branch of a definition's control flow gets one simplification rule. Here are the two for
{name}`pred`:
::::

```lean
theorem pred_zero : pred zero = zero := by rfl
theorem pred_succ (n : Nat) : pred (succ n) = n := by rfl
```

이제 {name}`pred`의 단순화 규칙을 정의하고 증명했으니, 이 함수를 `irreducible`로 표시해서 이 보조정리들로 재작성하도록 강제할 수 있습니다.

```lean
attribute [irreducible] pred
```

마찬가지로 {name}`even`의 정의에 있는 세 분기마다 단순화 규칙이 하나씩 필요합니다.

```lean
theorem even_zero : even zero = true := by rfl
theorem even_one : even (succ zero) = false := by rfl
theorem even_succ_succ (n : Nat) : even (succ (succ n)) = even n := by rfl

attribute [irreducible] even odd
```

::::full
이 교재의 나머지 부분에서는 정의마다 단순화 규칙을 짝지어 둡니다. 이 규칙들을 증명한 다음에는 {tactic}`rfl`로 정의 속을 들여다보는 대신, 규칙을 써서 {tactic}`rewrite`할 것입니다.

언젠가는 이 단순화 규칙들을 _자동으로_ 적용하는 방법도 소개할 것입니다. 실제 Lean 개발 프로젝트에서는 자동화를 폭넓게 쓰며, 여러분도 이 책을 따라가면서 차츰 그렇게 하는 법을 배우게 됩니다. 지금은 이 초기 개념들을 자동화 없이 손으로 직접 익히는 것이 중요합니다. 더 강력한 도구를 소개할 즈음이면, 여러분은 그 도구를 정확하고 능숙하게 쓸 수 있는 기초를 갖추고 있을 것입니다.
::::

::::terse
From here on, we pair each definition with its simplification rules and rewrite by those rules
rather than {tactic}`rfl`-ing through the definition.
::::

## 숫자 표기 다루기

앞의 정의에서 알 수 있듯이 {name}`one`은 그저 {lean}`succ zero`이고, {name}`two`는 {lean}`succ one`이며, 나머지도 마찬가지입니다. 이 등식들에 대한 규칙도 작성할 수 있습니다.

```lean
theorem one_eq_succ_zero : one = succ zero := by rfl
theorem two_eq_succ_one : two = succ one := by rfl
theorem three_eq_succ_two : three = succ two := by rfl
theorem four_eq_succ_three : four = succ three := by rfl
```

:::::full
이 규칙들로 재작성하면 숫자 표기를 정의대로 풀어 쓸 수 있고, 그러면 {name}`add` 규칙들을 쓸 수 있게 됩니다. 다음은 이런 식으로 증명을 시작하는 예입니다.

::::exercise (rating := 1) (name := "nat_eq_rules")

{name}`add` 규칙들을 써서 증명을 마치세요.

```lean
theorem one_plus_one_eq_two : one + one = two := by
  rewrite [one_eq_succ_zero]
  solution!
    rewrite [add_succ]
    rewrite [add_zero]
    rfl
```

{lean}`two + two = four`에 대해서도 같은 방법을 써 보세요.

```lean
theorem two_plus_two_eq_four : two + two = four := by
  solution!
    rewrite [four_eq_succ_three, three_eq_succ_two,
             two_eq_succ_one, one_eq_succ_zero]
    rewrite [add_succ, add_succ, add_zero]
    rfl
```

:::gradeTheorem "0.5" one_plus_one_eq_two two_plus_two_eq_four
:::
::::
:::::

### 곱셈

::::full
덧셈이 어떻게 정의되는지 알았으니, 덧셈을 이용해 곱셈을 정의할 수 있습니다.
::::

:::slidebreak
:::

```lean
def mul (n m : Nat) : Nat :=
  match m with
  | zero => zero
  | succ m' => (mul n m') + n

scoped infixl:70 " * " => mul
```

::::exercise (rating := 1) (name := "mul_simpl_rules") (checkVisibility := false)
곱셈에도 우리가 성질을 증명할 다른 모든 함수와 마찬가지로 단순화 규칙이 있습니다.

{tactic}`sorry`를 지우고 아래에 있는 {name}`mul`의 단순화 규칙을 증명하세요. {name}`add`의 단순화 규칙에 대한 증명을 본보기로 삼으면 도움이 될 것입니다.

```lean
theorem mul_zero : ∀ n : Nat, n * zero = zero := by
  solution!
    intro n
    rfl

theorem mul_succ : ∀ n m : Nat, n * (succ m) = (n * m) + n := by
  solution!
    intro n m
    rfl

attribute [irreducible] mul
```

:::gradeTheorem "0.5" mul_zero mul_succ
:::
::::

단순화 규칙으로 재작성해서 이 정리를 증명하세요.

```lean
theorem zero_add_one : (zero + one : Nat) = one := by
  rewrite [one_eq_succ_zero]
  workinclass!
    rewrite [add_succ, add_zero]
    rfl
```

:::::full
{tactic}`rewrite`가 인자를 몇 개든 받을 수 있다는 점에 주목하세요. 예를 들어 모든 단순화 규칙으로 한꺼번에 재작성할 수도 있습니다.

재작성할 때마다 규칙 바로 뒤에 커서를 놓고 증명 상태를 확인해서 목표가 어떻게 바뀌는지 보세요. 증명을 작성하다 보면 자연스럽게 그렇게 하게 되므로, 규칙 여러 개를 담은 {tactic}`rewrite` 블록을 쓰기가 편리합니다.

::::exercise (rating := 2) (name := "test_mul_add")
```lean
theorem one_add_one : (one + one : Nat) = two := by
  rewrite [one_eq_succ_zero]
  solution!
    rewrite [add_succ, add_zero]
    rfl

theorem zero_mul_two : (zero * two : Nat) = zero := by
  rewrite [two_eq_succ_one, one_eq_succ_zero]
  solution!
    rewrite [mul_succ, mul_succ, mul_zero]
    rewrite [add_zero, add_zero]
    rfl

theorem one_mul_two : (one * two : Nat) = two := by
  rewrite [two_eq_succ_one, one_eq_succ_zero]
  solution!
    rewrite [mul_succ, mul_succ, mul_zero]
    rewrite [add_succ, add_zero, add_succ, add_zero]
    rfl

theorem two_mul_two : (two * two : Nat) = four := by
  rewrite [two_eq_succ_one, one_eq_succ_zero]
  solution!
    rewrite [mul_succ, mul_succ, mul_zero]
    rewrite [add_succ, add_succ, add_zero]
    rewrite [add_succ, add_succ, add_zero]
    rfl
```

:::gradeTheorem "0.5" one_add_one zero_mul_two one_mul_two two_mul_two
:::
::::
:::::

:::slidebreak
:::

### 동등성과 순서

::::full
Lean이 진짜로 내장된 기능에는 거의 기대지 않는다고 한 말은 빈말이 아닙니다. 동등성 검사조차도 기본 연산이 아니라, 사용자인 우리가 직접 다시 구현할 수도 있는 평범한 함수입니다.
::::

다음은 자연수가 같은지 검사해서 불리언을 내놓는 함수 `beq`입니다.

```lean
def beq (n m : Nat) : Bool :=
  match n with
  | zero => match m with
            | zero => true
            | succ _ => false
  | succ n' => match m with
               | zero => false
               | succ m' => beq n' m'
```

`n`과 `m`에 대해 동시에 패턴 매칭해서 이 함수를 작성할 수도 있습니다.

```lean
def beq' (n m : Nat) : Bool :=
  match n, m with
  | zero, zero => true
  | zero, succ _ => false
  | succ _, zero => false
  | succ n', succ m' => beq n' m'
```

`beq`와 `beq'`의 정의는 동치입니다.

:::slidebreak
:::

마찬가지로 `ble` 함수는 첫 번째 인자가 두 번째 인자보다 작거나 같은지 검사해서 불리언을 내놓습니다.

```lean
def ble (n m : Nat) : Bool :=
  match n with
  | zero => true
  | succ n' =>
      match m with
      | zero => false
      | succ m' => ble n' m'

theorem zero_ble (n : Nat) : ble zero n = true := by rfl
theorem succ_ble_zero (n : Nat) : ble (succ n) zero = false := by rfl
theorem succ_ble_succ (n m : Nat) : ble (succ n) (succ m) = ble n m := by rfl

example : ble two two = true  := by rfl
example : ble two four = true := by rfl
example : ble four two = false := by rfl
```

:::::full
::::exercise (rating := 1) (name := "blt")
{name}`ble`를 이용해서 "보다 작다"를 판정하는 함수를 정의하세요.

```lean
def blt (n m : Nat) : Bool := solution!(ble (succ n) m)

theorem blt_test1 : blt two two = false := solution!(by rfl)
theorem blt_test2 : blt two four = true  := solution!(by rfl)
theorem blt_test3 : blt four two = false := solution!(by rfl)

attribute [irreducible] blt ble
```

:::autogradedHole blt
:::

:::gradeTheorem "1/3" blt_test1 blt_test2 blt_test3
:::
::::
:::::

:::slidebreak
:::

{name}`beq`는 자주 쓸 것이므로 중위 표기법을 붙여 줍시다.

```lean
scoped infixl:30 " == " => beq
```

::::full
이제 둘 다 동등성처럼 보이는 기호 `=`, `==` 두 개를 보았습니다. 두 기호의 차이점과 공통점은 나중에 훨씬 더 자세히 이야기하겠습니다. 지금은 `x = y`는 우리가 증명을 시도해 볼 수 있는 논리적 _주장_, 즉 "명제"인 반면, `x == y`는 Lean이 그 값({name}`true` 또는 {name}`false`)을 계산할 수 있는 불리언 _식_이라는 점에 유의하세요.
::::

::::terse
Note that `==` and `=` are different; the former means {name}`beq` whereas the latter is a logical
claim. Here are our simplification rules.
::::

::::full
이제 새 표기법으로 {name}`beq`의 단순화 규칙도 정의할 수 있습니다. 이 함수를 지나는 제어 흐름의 네 가지 경우마다 하나씩입니다.
::::

```lean
theorem zero_beq_zero : (zero == zero) = true := by rfl
theorem zero_beq_succ (n : Nat) : (zero == (succ n)) = false := by rfl
theorem succ_beq_zero (n : Nat) : ((succ n) == zero) = false := by rfl
theorem succ_beq_succ (n m : Nat) : ((succ n) == (succ m)) = (n == m) := by rfl

attribute [irreducible] beq
```

::::full
여담: 단순화 규칙의 이름을 짓는 우리의 관례에는 규칙의 의미가 담겨 있습니다. `add_zero`와 `add_succ`에서 `zero`와 `succ`이 `add` 뒤에 온다는 점에 주목하세요. 이는 이 규칙들이 `add`의 _두 번째_ 인자에 따라 달라지고 첫 번째 인자는 신경 쓰지 않기 때문입니다.
:::dev "Benjamin Pierce (bcpierce00)"
So they would be called `zero_add` and `succ_add` if they depended on the first argument??
This explanation isn't making complete sense to me...
:::
또 위의 `beq` 규칙을 `zero_beq_zero`, `zero_beq_succ`처럼 쓰는 것은 이 규칙들이 `beq`의 첫 번째 인자와 두 번째 인자 모두에 관한 것이기 때문입니다. 이름에서 `beq`를 인자 사이에 두는 것은 이 함수를 보통 중위 표기법으로 쓰기 때문입니다. Lean에는 이렇게 정리 이름을 짓는 엄격한 스타일 관례가 없지만, 많은 개발자가 이 방식을 따릅니다.
:::dev "Benjamin Pierce (bcpierce00)"
We haven't really articulated an "approach" -- just given a couple of miscellaneous examples...
TO DO: Let's move this to UsingLean and broaden it.
:::
::::

## 자연수에 관한 일반적인 증명

:::terse
A (slightly) more interesting theorem:
:::

::::full
이제부터는 _일반적인_ 자연수에 관한 주장을 하기 시작합니다.

먼저 서로 같은 모든 수 {lean}`n`과 {lean}`m`({lean}`n = m`)에 대한 전칭 주장부터 해 봅시다. 화살표 기호는 "함의한다(implies)"라고 읽습니다. 이 기호는 `\to`나 `\->`나 `\r`로 입력합니다.

{tactic}`intro` 택틱은 전칭 양화된 변수들과 가설을 문맥으로 옮기면서 이름을 붙여 줍니다. 이제 목표는 가정 `h : n = m` 아래에서 {lean}`n + n = m + m`을 증명하는 것입니다.

Lean에게 바꿔 넣기를 지시하는 택틱은 이미 본 적이 있는 {tactic}`rewrite`입니다. 이 택틱은 앞서 증명한 정리를 인자로 받을 수 있는 것과 똑같이 문맥의 가설도 인자로 받을 수 있습니다. 여기서는 {lean}`n`과 {lean}`m`이 같다고 말하는 가설 `h`로 재작성해서 목표의 {lean}`n`을 {lean}`m`으로 바꾸려고 합니다.

재작성하고 나면 목표는 {lean}`m + m = m + m`이 되고, 이 목표는 {tactic}`rfl`로 닫을 수 있습니다.
::::

```lean
theorem add_id_example : ∀ n m : Nat,
    n = m → n + n = m + m := by
  intro n m
  intro h
  rewrite [h]
  rfl
```

:::::full
::::exercise (rating := 1) (name := "add_id_exercise")

{tactic}`sorry`를 지우고 증명을 채워 넣으세요.

```lean
theorem add_id_exercise : ∀ n m o : Nat,
    n = m → m = o → n + m = m + o := by
  solution!
    intro n m o h1 h2
    rewrite [h1, h2]
    rfl
```

:::gradeTheorem 1 add_id_exercise
:::
::::
:::::

:::slidebreak
:::

### 정리의 진술 표시하기

`#check` 명령은 앞서 선언한 보조정리와 정리의 진술을 살펴보는 데에도 쓸 수 있습니다.

```lean (name := mul_l)
#check mul_zero
#check mul_succ
```

```leanOutput mul_l
NatPlayground.Nat.mul_zero (n : Nat) : n * zero = zero
```

```leanOutput mul_l
NatPlayground.Nat.mul_succ (n m : Nat) : n * succ m = n * m + n
```

::::full
출력이 조금 달라 보일 수 있다는 점에 유의하세요. `#check`는 정리를 앞에서 도입할 때와는 다른 모습으로 보여 줍니다.

첫째, Lean은 정리의 완전히 한정된 이름 {name}`NatPlayground.Nat.mul_zero`를 출력할 수 있습니다. 이름에 붙은 한정 부분은 정리가 들어 있는 네임스페이스를 알려 주지만, 우리가 어느 선언을 말하는지 Lean이 알아낼 수 있을 때는 보통 더 짧은 이름 {name}`mul_zero`로 충분합니다.

둘째, Lean은 `mul_zero (n : Nat) : n * zero = zero`처럼 정리의 인자를 콜론 앞에 표시합니다. 인자를 콜론 앞에 바인더로 적는 방식을 _선언 헤더 스타일_(declaration-header style)이라고 합니다. 앞에서 보았듯이 같은 진술을 명시적인 전칭 양화사를 써서 적을 수도 있습니다.

```display
mul_zero : ∀ (n : Nat), n * zero = zero
```

진술을 선언 헤더 스타일로 쓰면 증명이 짧아집니다. 선언된 변수를 {tactic}`intro`로 추가하게 하는 대신 Lean이 알아서 문맥에 추가해 주기 때문입니다. 선언 헤더 스타일은 Lean의 관례이며, 앞으로는 대체로 이 스타일을 쓰겠습니다.
::::

::::terse
Lean displays universally quantified variables as binders before the colon, which is
the preferred _declaration-header style_ in Lean.
::::

:::slidebreak
:::

# 경우 분석에 의한 증명

::::full
물론 모든 것을 단순한 계산과 재작성만으로 증명할 수 있는 것은 아닙니다. 일반적으로 알려지지 않은 가상의 값(임의의 수, 불리언 등)이 있으면 증명이 막힐 수 있습니다.
::::

:::terse
Sometimes simple calculation and rewriting are not enough...
:::

```lean +error
example (n : Nat) : (succ zero + n == zero) = false := by
  /-
    여기서는 어떤 보조정리로도 재작성할 수 없습니다. `add`의 정의는 *두 번째*
    인자에 대해 매칭하는데, 여기서 그 인자는 알 수 없는 `n`이기 때문입니다!
  -/
```

::::full
Lean에게 경우를 나누어 따로따로 고려하라고 지시하는 택틱은 {tactic}`cases`라고 부릅니다.
::::

:::terse
We can use `cases` to perform case analysis:
:::

```lean
theorem add_one_neb_zero (n : Nat) : (succ zero + n == zero) = false := by
  cases n with
  | zero =>
    rewrite [add_zero, succ_beq_zero]
    rfl
  | succ n' =>
    rewrite [add_succ, succ_beq_zero]
    rfl
```

::::full
{tactic}`cases` 택틱은 하위 목표를 _두 개_ 만들어 내며, Lean이 정리를 받아들이게 하려면 이 둘을 각각 따로 증명해야 합니다. 만들어진 하위 목표에는 생성자의 이름이 꼬리표로 붙습니다. `| zero =>` 줄과 `| succ n' =>` 줄은 다음에 어느 하위 목표를 다룰지 고르고 변수 이름을 도입합니다. 또한 하위 경우에 들어갈 때마다 작업하는 들여쓰기 수준을 공백 두 칸만큼 늘린다는 점에도 유의하세요.

{tactic}`cases` 택틱은 귀납적으로 정의된 데이터 타입이라면 무엇에든 쓸 수 있습니다. 예를 들어 다음에는 이 택틱을 써서 불리언 부정이 대합적(involutive)이라는 것, 즉 부정이 자기 자신의 역함수라는 것을 증명합니다.
::::

:::slidebreak
:::

:::terse
Another example, using booleans:
:::

```lean
theorem not_involutive (b : Bool) : (!!b) = b := by
  cases b with
  | false =>
    rewrite [Bool.not_false, Bool.not_true]
    rfl
  | true =>
    rewrite [Bool.not_true, Bool.not_false]
    rfl
```

::::full
위 증명은 앞에서 증명하지 않은 단순화 규칙 몇 가지를 사용합니다. 이 규칙들은 Lean의 표준 라이브러리, 그중에서도 불리언을 다루는 부분에서 온 것입니다. 이런 정리를 표준 라이브러리에서 찾는 방법은 {ref "UsingLean"}[UsingLean] 장에서 다룹니다. 지금은 VS Code에서 이 정리들의 이름 위에 마우스를 올리면 Lean 확장 프로그램이 그 정리가 무엇을 증명하는지 보여 준다는 것만 알아 두세요.
::::

::::terse
Some of the above proofs use standard library lemmas; later on we will discuss how to search for
them yourself.
::::

:::slidebreak
:::

다음과 같이 경우 분석을 중첩할 수도 있습니다.

```lean
theorem and_commutative (b c : Bool) :
    (b && c) = (c && b) := by
  cases b with
  | true =>
    cases c with
    | true =>
      rewrite [Bool.and_self]
      rfl
    | false =>
      rewrite [Bool.and_false, Bool.and_true]
      rfl
  | false =>
    cases c with
    | true =>
      rewrite [Bool.and_true, Bool.and_false]
      rfl
    | false =>
      rewrite [Bool.and_self]
      rfl

theorem and3_exchange (b c d : Bool) :
    ((b && c) && d) = ((b && d) && c) := by
  cases b with
  | false =>
    cases c with
    | true =>
      cases d with
      | false =>
        rewrite [Bool.and_true, Bool.and_self]
        rfl
      | true =>
        rewrite [Bool.and_true]
        rfl
    | false =>
      cases d with
      | false =>
        rewrite [Bool.and_self]
        rfl
      | true =>
        rewrite [Bool.and_self, Bool.and_true]
        rfl
  | true =>
    cases c with
    | true =>
      cases d with
      | false =>
        rewrite [Bool.and_self, Bool.and_false, Bool.and_true]
        rfl
      | true =>
        rewrite [Bool.and_self]
        rfl
    | false =>
      cases d with
      | false =>
        rewrite [Bool.and_false]
        rfl
      | true =>
        rewrite [Bool.and_false, Bool.and_true, Bool.and_self]
        rfl
```

보다시피 경우를 나누는 증명은 매우 장황해질 수 있습니다. 경우 분석에 의한 증명을 더 짧게 쓸 수 있게 해 주는 택틱 몇 가지는 {ref "Tactics"}[Tactics] 장에서 소개합니다.

## 새로운 택틱: `rewrite ... at`과 {tactic}`exact`

:::suppressPreviousHeaderWhenTerse
:::

::::full
앞으로 나올 연습문제에서는 새로운 택틱 몇 가지가 쓸모 있을 것입니다.

`rewrite ... at` 택틱을 쓰면 목표 대신 가설을 재작성할 수 있습니다. 예를 들어 문맥에 `hp : p`가 있고 규칙 `r : p = q`가 있다면, `rewrite [r] at hp`는 가설을 `hp : q`로 바꿉니다.

{tactic}`exact` 택틱은 목표의 증명을 정확히 제시해서 목표를 닫습니다. 예를 들어 문맥에 `hp : p`가 있고 목표가 `p`라면 `exact hp`로 목표를 닫을 수 있습니다. `exact`를 쓸 때 `hp`를 조금 변형할 수도 있는데, 그 방법은 그것이 필요한 예제가 나올 때 설명하겠습니다.
::::

::::terse
You will need the `rewrite ... at` and {tactic}`exact` tactics to complete some exercises.
::::

:::::full
::::exercise (rating := 2) (name := "or_false_true")
다음 주장을 증명하세요.

팁: `(b || false)`에 대한 단순화 규칙의 이름은 {name}`Bool.or_false`입니다.

```lean
theorem or_false_true (b : Bool) (h : (b || false) = true) :
  b = true := by
  solution!
    rewrite [Bool.or_false] at h
    exact h
```

:::gradeTheorem 2 or_false_true
:::
::::

::::exercise (rating := 1) (name := "zero_neb_add_one")
```lean
theorem zero_neb_add_one (n : Nat) :
  (zero == (succ zero + n)) = false := by
  solution!
    cases n with
    | zero => rewrite [add_zero, zero_beq_succ]; rfl
    | succ n' => rewrite [add_succ, zero_beq_succ]; rfl
```

:::gradeTheorem 1 zero_neb_add_one
:::
::::
:::::

## 구조적 재귀 (선택 사항)

:::suppressPreviousHeaderWhenTerse
:::

:::::full
다음은 `even`의 정의를 그대로 옮겨 놓은 것입니다.

```lean
def even' (n : Nat) : Bool :=
  match n with
  | zero => true
  | succ (zero) => false
  | succ (succ n') => even' n'
```

Lean은 이 정의를 검사할 때 재귀가 종료하는지 확인합니다. 구체적으로는 재귀 인자가 _구조적으로 감소_하는지, 즉 정의의 본문에서 일어나는 모든 재귀 호출이 원래 입력보다 작은 인자에 대해 이루어지는지 검사합니다. 위의 {name}`even'` 예에서 {name}`even'`에 대한 재귀 호출의 인자는 변수 `n'`입니다. 패턴 매칭 덕분에 `n`이 `succ (succ n')`과 같다는 것을 알 수 있고, 따라서 `n'`이 `n`보다 작다는 것도 알 수 있습니다. 그래서 Lean의 종료 검사기는 `n'`을 {name}`even'`의 인자로 인정하고, 이 재귀 정의를 받아들입니다.

이 요구 사항은 Lean 설계의 근본적인 특징입니다. 이 요구 사항 덕분에 Lean의 논리에 받아들여지는 보통의 재귀 정의라면 어떤 것이든 모든 입력에 대해 종료한다는 것이 보장됩니다. 하지만 Lean의 종료 분석이 언제나 자동으로 알아낼 수 있는 것은 아니어서, 때로는 힌트를 주거나 함수를 조금 다른 방식으로 작성해야 합니다.

::::exercise (rating := 2) (name := "decreasing") (optional := true) (manual := true)
Lean에서 종료 검사가 어떻게 동작하는지 구체적으로 느껴 보기 위해, 모든 입력에 대해 실제로 종료하지만 Lean이 종료를 자동으로 증명하지 못해서 거부하는 (예를 들어 수에 대한 간단한 함수의) 합리적인 재귀 정의를 작성하는 방법을 찾아보세요.

:::solution

```lean +error
def factorial_bad (n : Nat) : Nat :=
  match n with
  | zero => (succ zero)
  | succ _ => n * factorial_bad (pred n)
```

This fails because Lean can't see that `pred n` is structurally smaller.
:::
::::
:::::

## 이진수

:::suppressPreviousHeaderWhenTerse
:::

:::::full
::::exercise (rating := 3) (name := "binary")
이진수를 (0과 1을 나타내는) 생성자 `b0`과 `b1`이 나열되다가 `z`로 끝나는 것으로 다루면, 자연수의 일진 표현을 더 효율적인 이진 표현으로 일반화할 수 있습니다.

예를 들면 다음과 같습니다.

```
   십진                  이진   일진
      0                     z   zero
      1                  b1 z   succ zero
      2             b0 (b1 z)   succ (succ zero)
      3             b1 (b1 z)   succ (succ (succ zero))
      4        b0 (b0 (b1 z))   succ (succ (succ (succ zero)))
      5        b1 (b0 (b1 z))   succ (succ (succ (succ (succ zero))))
      6        b0 (b1 (b1 z))   succ (succ (succ (succ (succ (succ zero)))))
      7        b1 (b1 (b1 z))   succ (succ (succ (succ (succ (succ (succ zero))))))
      8   b0 (b0 (b0 (b1 z)))   succ (succ (succ (succ (succ (succ (succ (succ zero)))))))
```

낮은 자리 비트가 왼쪽에, 높은 자리 비트가 오른쪽에 온다는 점에 유의하세요. 이진수를 보통 적는 방식과는 반대입니다. 이렇게 하면 이진수를 다루기가 더 쉬워집니다.

(이해도 확인: `b0 z`는 어떤 일진수를 나타낼까요?)

```lean
inductive Bin : Type where
  | z
  | b0 (n : Bin)
  | b1 (n : Bin)
```
:::details
```lean
attribute [pp_nodot] Bin.b1 Bin.b0
```
:::
```lean
def incr (m : Bin) : Bin
  := solution!(match m with
  | .z => .b1 .z
  | .b0 m' => .b1 m'
  | .b1 m' => .b0 (incr m'))

def binToNat (m : Bin) : Nat
  := solution!(match m with
  | .z => zero
  | .b0 m' => binToNat m' * two
  | .b1 m' => binToNat m' * two + one)

theorem incr_test1 : incr (.b1 .z) = .b0 (.b1 .z) := solution!(by rfl)
theorem incr_test2 : incr (.b0 (.b1 .z)) = .b1 (.b1 .z) := solution!(by rfl)
theorem incr_test3 : incr (.b1 (.b1 .z)) = .b0 (.b0 (.b1 .z)) := solution!(by rfl)

theorem incr_z : incr .z = .b1 .z := solution!(by rfl)
theorem incr_b0 (m : Bin) : incr (.b0 m) = .b1 m := solution!(by rfl)
theorem incr_b1 (m : Bin) : incr (.b1 m) = .b0 (incr m) := solution!(by rfl)

theorem binToNat_z : binToNat .z = zero := solution!(by rfl)
theorem binToNat_b0 (m : Bin) : binToNat (.b0 m) = binToNat m * two := solution!(by rfl)
theorem binToNat_b1 (m : Bin) : binToNat (.b1 m) = binToNat m * two + one := solution!(by rfl)
```

:::autogradedHole incr binToNat
:::

여기서는 앞에서 증명해 둔 {name}`zero_add_one`, {name}`one_add_one`, {name}`zero_mul_two`, {name}`one_mul_two`, {name}`two_mul_two`가 쓸모 있을 것입니다.

```lean
example : binToNat (.b0 (.b1 .z)) = two := solution!(by
  rewrite [binToNat_b0, binToNat_b1, binToNat_z]
  rewrite [zero_mul_two, zero_add_one, one_mul_two]
  rfl
)
theorem binToNat_test1 : binToNat (incr (.b1 .z)) = add one (binToNat (.b1 .z)) := solution!(by
    rewrite [binToNat_b1, binToNat_z, incr_b1, binToNat_b0, incr_z, binToNat_b1, binToNat_z]
    rewrite [zero_mul_two, zero_add_one, one_mul_two, one_add_one]
    rfl
)
theorem binToNat_test2 : binToNat (incr (incr (.b1 .z))) = add two (binToNat (.b1 .z)) := solution!(by
  rewrite [binToNat_b1, binToNat_z, incr_b1, incr_b0, binToNat_b1, incr_z, binToNat_b1, binToNat_z]
  rewrite [zero_mul_two, zero_add_one, one_mul_two]
  rfl
)
theorem binToNat_test3 : binToNat (.b0 (.b0 (.b1 .z))) = four := solution!(by
  rewrite [binToNat_b0, binToNat_b0, binToNat_b1, binToNat_z]
  rewrite [zero_mul_two, zero_add_one, one_mul_two, two_mul_two]
  rfl
)

attribute [irreducible] incr binToNat
```

:::gradeTheorem "0.5" incr_test1 incr_test2 incr_test3 binToNat_test1 binToNat_test2 binToNat_test3
:::
::::
:::::

```lean
end Nat
```

# 추가 연습문제

:::suppressPreviousHeaderWhenTerse
:::

## 몸풀기

:::suppressPreviousHeaderWhenTerse
:::

:::::full
::::exercise (rating := 1) (name := "identity_fn_applied_twice")
이제 여러분에게는 작지만 꽤 강력한 택틱 모음이 생겼습니다. 이 장의 마지막 절을 위한 몸풀기로, 지금까지 배운 택틱을 써서 불리언 함수에 관한 다음 정리를 증명하세요.

힌트: 타입만 맞는다면 `=` 기호가 들어 있는 가설은 _어떤 것이든_ {tactic}`rewrite`에 쓸 수 있습니다.

```lean
theorem identity_fn_applied_twice (f : Bool → Bool) :
    (∀ x : Bool, f x = x) →
    ∀ b : Bool, f (f b) = b := by
  solution!
    intro h b
    rewrite [h, h]
    rfl
```

:::gradeTheorem 1 identity_fn_applied_twice
:::
::::

::::exercise (rating := 1) (name := "negation_fn_applied_twice") (manual := true)
이번에는 앞의 정리와 비슷하되, 함수 `f`가 `f x = !x`라는 성질을 가진다고 가정하는 정리 `negation_fn_applied_twice`를 진술하고 증명하세요.

```lean
-- SOLUTION
theorem negation_fn_applied_twice (f : Bool → Bool) :
    (∀ x : Bool, f x = !x) →
    ∀ b : Bool, f (f b) = b := by
  intro h b
  rewrite [h, h]
  cases b with
  | true => rewrite [Bool.not_true, Bool.not_false]; rfl
  | false => rewrite [Bool.not_false, Bool.not_true]; rfl
-- END SOLUTION
```

:::grade
```
GRADE_MANUAL 1: negation_fn_applied_twice
```
:::
::::

::::exercise (rating := 3) (name := "and_eq_or") (optional := true)
다음 정리를 증명하세요.

```lean
theorem and_eq_or (b c : Bool) : (b && c) = (b || c) → b = c := by
  solution!
    intro h
    cases c with
    | true =>
      /-
        h : (b && true) = (b || true), 즉 h : b = true
      -/
      rewrite [Bool.and_true, Bool.or_true] at h
      rewrite [h]
      rfl
    | false =>
      /-
        h : (b && false) = (b || false), 즉 h : b = false
      -/
      rewrite [Bool.and_false, Bool.or_false] at h
      rewrite [h]
      rfl
```

::::
:::::

## 공항 연습문제

:::suppressPreviousHeaderWhenTerse
:::

:::::full
Lean의 기본 기능을 몇 가지 배웠으니, 이것들을 한데 엮는 연습문제로 이 장을 마무리해 봅시다.

이 연습문제에서는 공항을 거쳐 가는 여행자에 대한 정보를 저장하는 데이터베이스의 일부를 모델링합니다. 데이터베이스에는 여행자마다 항목이 하나씩 있고, 각 항목에는 그 여행자가 공항 절차의 어느 단계에 있는지와 현재 기내 반입 가방에 무엇이 들어 있는지가 기록됩니다.

이 항목들에 대한 연산 몇 가지를 구현하고, 데이터베이스의 동작이 갖추어야 할 성질을 진술한 다음, 구현이 그 성질들을 만족한다는 것을 증명하겠습니다.

```lean
namespace Airport
```

문제를 단순하게 하기 위해, 기내 반입 가방에는 허용 한도를 넘는 액체처럼 검사를 통과하지 못하게 만드는 금지 물품이 들어 있거나, 평범한 물품만 들어 있다고 합시다.

```lean
inductive BagContent : Type where
  | prohibited
  | ordinary
```

여행자가 체크인한 뒤에는 데이터베이스에 그 여행자의 기내 반입 가방이 가장 최근에 받은 보안 검색의 결과도 기록됩니다.

```lean
inductive ScreeningStatus : Type where
  | notScreened
  | cleared
  | blocked
```

다음으로, 여행자가 머무를 수 있는 공항 절차의 단계들을 정의합니다.
- 아직 항공권을 사지 않은 단계
- 항공권은 있지만 아직 체크인하지 않은 단계
- 체크인을 마친 단계. 이때 데이터베이스는 기내 반입 가방의 검색 상태도 함께 저장합니다.

데이터베이스 항목이 될 수 있는 이 형태들을 귀납 타입으로 직접 표현할 수 있습니다.
```lean
inductive Traveler : Type where
  | noTicket  (bagContent : BagContent)
  | ticketed  (bagContent : BagContent)
  | checkedIn (bagContent : BagContent) (screeningStatus : ScreeningStatus)
```

항공권을 사면 항공권이 없던 여행자가 항공권을 가진 여행자로 바뀝니다. 여행자가 이미 항공권을 가지고 있거나 이미 체크인을 마쳤다면 아무것도 바뀌지 않습니다.

::::exercise (rating := 1) (name := "buyTicket")
```lean
def buyTicket (t : Traveler) : Traveler := solution!(
  match t with
  | .noTicket bagContent => .ticketed bagContent
  | _ => t
)
theorem buyTicket_test1 : buyTicket (.noTicket .ordinary) = .ticketed .ordinary := solution!(by rfl)
theorem buyTicket_test2 : buyTicket (.checkedIn .prohibited .blocked) = .checkedIn .prohibited .blocked := solution!(by rfl)
```
:::autogradedHole buyTicket
:::
:::gradeTheorem "0.5" buyTicket_test1 buyTicket_test2
:::
::::

다음은 {name}`buyTicket`의 단순화 규칙입니다.

```lean
theorem buyTicket_noTicket (bagContent : BagContent) :
    buyTicket (.noTicket bagContent) = .ticketed bagContent := solution!(by rfl)

theorem buyTicket_ticketed (bagContent : BagContent) :
    buyTicket (.ticketed bagContent) = .ticketed bagContent := solution!(by rfl)

theorem buyTicket_checkedIn (bagContent : BagContent)
    (screeningStatus : ScreeningStatus) :
    buyTicket (.checkedIn bagContent screeningStatus) = .checkedIn bagContent screeningStatus := solution!(by rfl)

attribute [irreducible] buyTicket
```

이 시스템에 대해 처음으로 증명할 성질은 항공권 구매가 _멱등_(idempotent) 연산이라는 것입니다(즉, 두 번 수행해도 한 번 수행한 것과 효과가 같습니다).

::::exercise (rating := 2) (name := "buyTicket_idempotent")
```lean
theorem buyTicket_idempotent (t : Traveler) :
    buyTicket (buyTicket t) = buyTicket t := by
  solution!
    cases t with
    | noTicket =>
        rewrite [buyTicket_noTicket]
        rewrite [buyTicket_ticketed]
        rfl
    | ticketed =>
        rewrite [buyTicket_ticketed]
        rewrite [buyTicket_ticketed]
        rfl
    | checkedIn =>
        rewrite [buyTicket_checkedIn]
        rewrite [buyTicket_checkedIn]
        rfl
```
:::gradeTheorem 2 buyTicket_idempotent
:::
::::

여행자는 항공권을 산 뒤에만 체크인할 수 있습니다. 체크인하면 기내 반입 가방을 아직 검사해야 한다는 사실이 기록됩니다. 항공권을 사기 전이나 이미 체크인한 뒤에 `checkIn`을 호출하면 아무 일도 일어나지 않습니다.

::::exercise (rating := 1) (name := "checkIn")

```lean
def checkIn (t : Traveler) : Traveler := solution!(
  match t with
  | .ticketed bagContent => .checkedIn bagContent .notScreened
  | _ => t
)

theorem checkIn_test1 : checkIn (.noTicket .ordinary) = .noTicket .ordinary := solution!(by rfl)
theorem checkIn_test2 : checkIn (.ticketed .prohibited) = .checkedIn .prohibited .notScreened := solution!(by rfl)
theorem checkIn_test3 : checkIn (.checkedIn .ordinary .cleared) = .checkedIn .ordinary .cleared := solution!(by rfl)
```
:::autogradedHole checkIn
:::
:::gradeTheorem "1/3" checkIn_test1 checkIn_test2 checkIn_test3
:::
::::

이번에도 경우마다 단순화 규칙을 하나씩 기록해 둡니다.

```lean
theorem checkIn_noTicket (bagContent : BagContent) :
    checkIn (.noTicket bagContent) = .noTicket bagContent := solution!(by rfl)

theorem checkIn_ticketed (bagContent : BagContent) :
    checkIn (.ticketed bagContent) = .checkedIn bagContent .notScreened := solution!(by rfl)

theorem checkIn_checkedIn (bagContent : BagContent)
    (screeningStatus : ScreeningStatus) :
    checkIn (.checkedIn bagContent screeningStatus) = .checkedIn bagContent screeningStatus := solution!(by rfl)

attribute [irreducible] checkIn
```

아직 항공권이 없는 여행자는 항공권을 산 다음 체크인할 수 있습니다. 그러고 나면 여행자는 체크인한 상태가 되고, 기내 반입 가방은 보안 검색을 받아야 합니다.

::::exercise (rating := 1) (name := "buyTicket_then_checkIn")
```lean
theorem buyTicket_then_checkIn (bagContent : BagContent) :
    checkIn (buyTicket (.noTicket bagContent)) = .checkedIn bagContent .notScreened := by
  solution!
    rewrite [buyTicket_noTicket]
    rewrite [checkIn_ticketed]
    rfl
```
:::gradeTheorem 1 buyTicket_then_checkIn
:::
::::

기내 반입 가방 검사는 체크인한 뒤에만 이루어집니다. 평범한 물품만 든 가방은 통과되고, 금지 물품이 든 가방은 차단됩니다. 여행자가 체크인하지 않았다면 `inspectBag`은 아무것도 하지 않습니다.

::::exercise (rating := 1) (name := "inspectBag")
`inspectBag`을 정의하세요.

```lean
def inspectBag (t : Traveler) : Traveler := solution!(
  match t with
  | .checkedIn .ordinary _ => .checkedIn .ordinary .cleared
  | .checkedIn .prohibited _ => .checkedIn .prohibited .blocked
  | _ => t
)

theorem inspectBag_test1 : inspectBag (.ticketed .prohibited) = .ticketed .prohibited := solution!(by rfl)
theorem inspectBag_test2 : inspectBag (.checkedIn .ordinary .notScreened) = .checkedIn .ordinary .cleared := solution!(by rfl)
theorem inspectBag_test3 : inspectBag (.checkedIn .prohibited .notScreened) = .checkedIn .prohibited .blocked := solution!(by rfl)
```
:::autogradedHole inspectBag
:::
:::gradeTheorem "1/3" inspectBag_test1 inspectBag_test2 inspectBag_test3
:::
::::

이번에도 경우마다 특성화 보조정리를 하나씩 기록해 둡니다.

```lean
theorem inspectBag_noTicket (bagContent : BagContent) :
    inspectBag (.noTicket bagContent) = .noTicket bagContent := solution!(by rfl)

theorem inspectBag_ticketed (bagContent : BagContent) :
    inspectBag (.ticketed bagContent) = .ticketed bagContent := solution!(by rfl)

theorem inspectBag_ordinary (screeningStatus : ScreeningStatus) :
    inspectBag (.checkedIn .ordinary screeningStatus) = .checkedIn .ordinary .cleared := solution!(by rfl)

theorem inspectBag_prohibited (screeningStatus : ScreeningStatus) :
    inspectBag (.checkedIn .prohibited screeningStatus) = .checkedIn .prohibited .blocked := solution!(by rfl)

attribute [irreducible] inspectBag
```

::::exercise (rating := 2) (name := "inspectBag_idempotent")
바뀌지 않은 같은 기내 반입 가방을 두 번 검사하는 것이 한 번 검사하는 것과 효과가 같음을 보이세요.

```lean
theorem inspectBag_idempotent (t : Traveler) : inspectBag (inspectBag t) = inspectBag t := by
  solution!
    cases t with
    | noTicket bagContent =>
      rewrite [inspectBag_noTicket]
      rewrite [inspectBag_noTicket]
      rfl
    | ticketed bagContent =>
      rewrite [inspectBag_ticketed]
      rewrite [inspectBag_ticketed]
      rfl
    | checkedIn bagContent screeningStatus =>
      cases bagContent with
      | prohibited =>
        rewrite [inspectBag_prohibited]
        rewrite [inspectBag_prohibited]
        rfl
      | ordinary =>
        rewrite [inspectBag_ordinary]
        rewrite [inspectBag_ordinary]
        rfl
```
:::gradeTheorem 2 inspectBag_idempotent
:::
::::

여행자는 보안 검색대 안쪽 구역을 벗어났다가 다른 기내 반입 가방을 들고 돌아올 수도 있습니다. 이전 검색 결과는 예전 가방에 대한 것이므로, 여행자가 다시 들어가려면 새 가방은 검색을 다시 받아야 합니다.

::::exercise (rating := 1) (name := "changeBag")
`changeBag`을 정의하세요.
```lean
def changeBag (newContent : BagContent) (t : Traveler) : Traveler := solution!(
  match t with
  | .checkedIn _ _ => .checkedIn newContent .notScreened
  | .ticketed _ => .ticketed newContent
  | .noTicket _ => .noTicket newContent
)

theorem changeBag_test1 : changeBag .prohibited (.ticketed .ordinary) = .ticketed .prohibited := solution!(by rfl)
theorem changeBag_test2 : changeBag .prohibited (.checkedIn .ordinary .cleared) = .checkedIn .prohibited .notScreened := solution!(by rfl)
```
:::autogradedHole changeBag
:::
:::gradeTheorem "0.5" changeBag_test1 changeBag_test2
:::
::::

앞에서와 마찬가지로 경우마다 단순화 규칙을 하나씩 기록해 둡니다.

```lean
theorem changeBag_noTicket (newContent oldContent : BagContent) :
    changeBag newContent (.noTicket oldContent) = .noTicket newContent := solution!(by rfl)

theorem changeBag_ticketed (newContent oldContent : BagContent) :
    changeBag newContent (.ticketed oldContent) = .ticketed newContent := solution!(by rfl)

theorem changeBag_checkedIn (newContent oldContent : BagContent)
    (screeningStatus : ScreeningStatus) :
    changeBag newContent (.checkedIn oldContent screeningStatus) =
    .checkedIn newContent .notScreened := solution!(by rfl)

attribute [irreducible] changeBag
```

검사를 마친 가방을 바꾸면 검색 상태가 초기화된다는 것은 쉽게 알 수 있습니다. 다시 말해 {name}`inspectBag`과 {name}`changeBag`은 일반적으로 교환 가능하지 않습니다. 두 연산을 어떤 순서로 수행하느냐에 따라 결과가 달라질 수 있습니다.

하지만 여행자가 체크인하지 않았다면 {name}`inspectBag`은 아무것도 하지 않으므로, 기내 반입 가방을 바꾸는 것과 검사하는 것을 어느 순서로 수행해도 됩니다. 이런 경우는 두 가지입니다. 여행자에게 아직 항공권이 없을 수도 있고, 항공권은 있지만 아직 체크인하지 않았을 수도 있습니다.

::::exercise (rating := 2) (name := "inspectBag_changeBag_comm")
```lean
theorem inspectBag_changeBag_comm_noTicket
    (oldContent newContent : BagContent) :
    inspectBag (changeBag newContent (.noTicket oldContent)) =
    changeBag newContent (inspectBag (.noTicket oldContent)) := by
  solution!
    rewrite [changeBag_noTicket]
    rewrite [inspectBag_noTicket]
    rewrite [inspectBag_noTicket]
    rewrite [changeBag_noTicket]
    rfl

theorem inspectBag_changeBag_comm_ticketed
    (oldContent newContent : BagContent) :
    inspectBag (changeBag newContent (.ticketed oldContent)) =
    changeBag newContent (inspectBag (.ticketed oldContent)) := by
  solution!
    rewrite [changeBag_ticketed]
    rewrite [inspectBag_ticketed]
    rewrite [inspectBag_ticketed]
    rewrite [changeBag_ticketed]
    rfl
```
:::gradeTheorem 1 inspectBag_changeBag_comm_noTicket inspectBag_changeBag_comm_ticketed
:::
::::

```lean
end Airport
end NatPlayground
```
:::::

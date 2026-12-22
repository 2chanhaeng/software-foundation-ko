import VersoManual
import SFVerso
import LF.Basics.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Basics: Rocq으로 하는 함수형 프로그래밍" =>
%%%
tag := "Basics"
file := "Basics"
number := false
%%%

# 소개
%%%
tag := "Basics-lab22"
file := "Introduction"
number := false
%%%

프로그래밍의 _함수형 스타일_은 단순하고 일상적인 수학적 직관에 바탕을 둡니다. 어떤 프로시저나 메서드에 부수 효과가 없다면 (효율은 무시할 때) 그것에 대해 알아야 할 것은 입력을 출력으로 어떻게 대응시키는지뿐입니다. 즉, 그것을 단지 수학적 함수를 계산하는 구체적인 방법으로 생각할 수 있습니다. 이것이 "함수형 프로그래밍"에서 "함수형"이라는 말이 가진 한 가지 뜻입니다. 프로그램과 단순한 수학적 대상 사이의 이런 직접적인 연결 덕분에 프로그램의 정확성을 형식적으로 증명할 수도 있고, 프로그램의 동작에 대해 건전하게 비형식적으로 추론할 수도 있습니다.

함수형 프로그래밍이 "함수형"인 또 다른 뜻은 함수를 _일급_ 값으로, 즉 다른 함수에 인자로 넘기거나, 결과로 반환하거나, 자료 구조에 담는 등의 일을 할 수 있는 값으로 쓰는 것을 중시한다는 점입니다. 함수를 데이터처럼 다룰 수 있다는 인식에서 유용하고 강력한 프로그래밍 관용구가 많이 생겨납니다.

함수형 언어의 다른 흔한 특징으로는 풍부한 자료 구조를 쉽게 만들고 다룰 수 있게 해 주는 _대수적 데이터 타입_과 _패턴 매칭_, 그리고 추상화와 코드 재사용을 지원하는 _다형적 타입 시스템_이 있습니다. Rocq은 이 특징을 모두 갖추고 있습니다.

이 장의 앞부분에서는 Rocq의 고유한 함수형 프로그래밍 언어인 _Gallina_의 핵심 요소 몇 가지를 소개합니다. 뒷부분에서는 Gallina 프로그램의 성질을 증명하는 데 쓸 수 있는 기본 _택틱_ 몇 가지를 소개합니다.

# 숙제 제출 지침
%%%
tag := "Basics-lab23"
file := "Homework-Submission-Guidelines"
number := false
%%%

_Software Foundations_를 수업에서 사용한다면 강의자가 숙제 채점을 돕는 자동 스크립트를 쓸 수도 있습니다. 이 스크립트가 제대로 작동하도록 (그리고 여러분이 한 만큼 점수를 온전히 받도록!) 다음 규칙을 잘 지켜 주세요.

* 연습문제의 이름을 바꾸지 마세요. 그러면 채점 스크립트가 여러분의 해답을 찾지 못합니다.

* 연습문제를 지우지 마세요. 어떤 연습문제를 건너뛴다면(예를 들어 "선택"으로 표시되어 있거나 풀지 못해서) `.v` 파일에 미완성 증명을 남겨 두어도 괜찮습니다. 이때는 반드시 그 증명이 (예를 들어 `Abort`가 아니라) `Admitted` 키워드로 끝나도록 해 주세요.

* 해답에 추가 정의(보조 함수, 유용한 보조정리 등)를 써도 괜찮습니다. 이런 정의는 증명하라고 한 정리 앞에 두면 됩니다.

* 보조 보조정리를 도입했는데 결국 증명하지 못해 `Admitted`로 끝냈다면, 그 보조정리를 사용하는 주 정리도 `Qed`가 아니라 `Admitted`로 끝내야 합니다. 그래야 나중 연습문제를 풀 때 그 주 정리를 사용하더라도 부분 점수를 받을 수 있습니다.

또한 각 장(예를 들어 `Basics.v`)에는 그 장에서 완성한 숙제 문제의 점수를 자동으로 계산하는 _테스트 스크립트_(예를 들어 `BasicsTest.v`)가 딸려 있다는 것도 알게 될 것입니다. 이 스크립트는 주로 자동 채점 도구를 위한 것이지만, 제출하기 전에 파일 형식이 올바른지 다시 확인하는 데 써도 좋습니다. 터미널 창에서 "`make` `BasicsTest.vo`"를 입력하거나 다음과 같이 하세요.

```coq
rocq compile -Q . LF Basics.v
rocq compile -Q . LF BasicsTest.v
```

테스트 스크립트의 출력을 해석하는 방법은 이 장의 끝부분을 참고하세요.

`BasicsTest.v` 자체(또는 `Preface.v`)는 제출할 필요가 없습니다.

수업에서 과제 제출에 Canvas 시스템을 쓴다면...

* 과제를 여러 버전 제출하면 각각 다른 이름이 붙는 것을 볼 수 있습니다. 괜찮습니다. 가장 최근에 제출한 것이 채점됩니다.

* 여러 파일을 한꺼번에 제출한다면(즉, 같은 주에 두 장 이상이 과제로 나왔다면) 댓글 상자 바로 위에 있는 "Add another file" 버튼을 써서 모든 파일을 _한 번에_ 제출해야 합니다.

# 데이터와 함수
%%%
tag := "Basics-lab24"
file := "Data-and-Functions"
number := false
%%%

## 열거 타입
%%%
tag := "Basics-lab25"
number := false
%%%

Rocq에서 눈에 띄는 점 하나는 기본으로 내장된 기능이 _극히_ 적다는 것입니다. 예를 들어 Rocq은 흔히 볼 수 있는 원자적 데이터 타입들(불리언, 정수, 문자열 등)을 제공하는 대신, 새 데이터 타입을 처음부터 정의하는 강력한 메커니즘을 제공하며, 이 익숙한 타입들은 모두 그 메커니즘으로 만들 수 있는 사례입니다.

물론 Rocq 배포판에는 불리언, 수, 그리고 리스트나 해시 테이블 같은 흔한 자료 구조를 정의해 둔 방대한 표준 라이브러리도 함께 들어 있습니다. 하지만 이 라이브러리 정의에는 마법 같은 것도, 원시적인 것도 전혀 없습니다. 이를 보여 주기 위해 이 과정에서는 필요한 정의를 표준 라이브러리에서 가져오는 대신 거의 모두 직접 다시 정의하겠습니다.

## 요일
%%%
tag := "Basics-lab26"
number := false
%%%

데이터 타입 정의 메커니즘이 어떻게 작동하는지 알아보기 위해 아주 간단한 예부터 시작해 봅시다. 다음 선언은 우리가 데이터 값의 집합, 즉 _타입_을 정의하고 있다고 Rocq에게 알려 줍니다.

```coq (links := 1)
Inductive day : Type :=
  | monday
  | tuesday
  | wednesday
  | thursday
  | friday
  | saturday
  | sunday.
```

새 타입의 이름은 `day`이고, 그 원소는 `monday`, `tuesday` 등입니다.

`day`를 정의했으니 이제 요일을 다루는 함수를 작성할 수 있습니다.

```coq (links := 2)
Definition next_working_day (d:day) : day :=
  match d with
  | monday    ⇒ tuesday
  | tuesday   ⇒ wednesday
  | wednesday ⇒ thursday
  | thursday  ⇒ friday
  | friday    ⇒ monday
  | saturday  ⇒ monday
  | sunday    ⇒ monday
  end.
```

이 함수의 인자 타입과 반환 타입이 첫 줄에 명시적으로 선언되어 있다는 점에 유의하세요. 대부분의 함수형 프로그래밍 언어처럼 Rocq도 이런 타입이 명시적으로 주어지지 않으면 스스로 알아낼 수 있는 경우가 많습니다. 즉, _타입 추론_을 할 수 있습니다. 하지만 읽기 쉽도록 대개는 타입을 적어 두겠습니다.

함수를 정의했으면 몇 가지 예에서 제대로 작동하는지 확인해 볼 수 있습니다. Rocq에서 예를 시험하는 방법은 사실 세 가지가 있습니다. 첫째, `Compute` 명령을 써서 `next_working_day`가 들어간 복합 식을 평가할 수 있습니다.

```coq (links := 3)
Compute (next_working_day friday).
(* ==> monday : day *)

Compute (next_working_day (next_working_day saturday)).
(* ==> tuesday : day *)
```

(Rocq의 응답은 주석으로 보여 줍니다. 컴퓨터가 가까이 있다면 지금이 좋아하는 IDE에서 Rocq 인터프리터를 띄워 직접 해 보기에 아주 좋은 때입니다(설치 방법은 {ref "Preface"}[Preface]를 참고하세요). 이 책의 Rocq 소스에서 이 파일, `Basics.v`를 불러와 위의 예를 찾고, Rocq에 제출한 다음 결과를 살펴보세요.)

둘째, 결과가 무엇이 되리라고 _기대하는지_를 Rocq의 "예제(example)" 형태로 기록해 둘 수 있습니다.

```coq (links := 4)
Example test_next_working_day:
  (next_working_day (next_working_day saturday)) = tuesday.
```

이 선언은 두 가지 일을 합니다. 하나는 (`saturday` 다음 두 번째 근무일이 `tuesday`라는) 단언을 하는 것이고, 다른 하나는 그 단언에 나중에 가리킬 때 쓸 수 있는 이름을 붙이는 것입니다. 단언을 했으니 다음과 같이 Rocq에게 그것을 _검증_해 달라고 요청할 수도 있습니다.

```coq
Proof. simpl. reflexivity. Qed.
```

자세한 내용은 지금 당장 중요하지 않지만, 본질적으로 이 작은 스크립트는 "방금 한 단언은 등식의 양변이 같은 것으로 평가된다는 점을 관찰하면 증명할 수 있다"라고 읽을 수 있습니다.

셋째, Rocq에게 우리의 `Definition`으로부터 고성능 컴파일러가 있는 좀 더 전통적인 프로그래밍 언어(OCaml, Scheme, Haskell)의 프로그램을 _추출_하라고 요청할 수 있습니다. 이 기능은 Gallina로 작성하고 정확성을 증명한 알고리즘을 효율적인 기계어 코드로 옮기는 길을 열어 주기 때문에 매우 유용합니다.

(물론 OCaml/Haskell/Scheme 컴파일러와 Rocq의 추출 기능 자체의 정확성은 믿어야 하지만, 그래도 오늘날 대부분의 소프트웨어를 개발하는 방식에 비하면 큰 진전입니다!)

사실 이것이 Rocq을 개발한 주요 목적 가운데 하나입니다. 이 주제는 뒤의 장들에서 다시 다루겠습니다.

다음 줄의 `Require` `Export` 문은 Rocq에게 표준 라이브러리의 `String` 모듈을 사용하라고 알려 줍니다. 문자열은 뒤의 장들에서 여러 용도로 쓰겠지만, 채점 스크립트가 내부적으로 사용할 수 있도록 여기서 `Require`해 두어야 합니다.

```coq (links := 5)
From Stdlib Require Export String.
```

## 불리언
%%%
tag := "Basics-lab27"
number := false
%%%

위의 요일과 같은 방식으로, `true`와 `false`를 원소로 갖는 표준 불리언 타입 `bool`을 정의할 수 있습니다.

```coq (links := 6)
Inductive bool : Type :=
  | true
  | false.
```

불리언에 대한 함수도 앞에서와 같은 방식으로 정의할 수 있습니다.

```coq (links := 7)
Definition negb (b:bool) : bool :=
  match b with
  | true ⇒ false
  | false ⇒ true
  end.

Definition andb (b₁:bool) (b₂:bool) : bool :=
  match b₁ with
  | true ⇒ b₂
  | false ⇒ false
  end.

Definition orb (b₁:bool) (b₂:bool) : bool :=
  match b₁ with
  | true ⇒ true
  | false ⇒ b₂
  end.
```

(여기서는 모든 것을 처음부터 쌓아 올리기 위해 불리언을 직접 만들고 있지만, 물론 Rocq은 유용한 함수와 보조정리를 잔뜩 곁들인 불리언의 기본 구현을 제공합니다. 우리가 만드는 정의와 정리의 이름은 가능한 한 표준 라이브러리에 있는 것과 같게 지었습니다.)

이 가운데 마지막 두 정의는 인자가 여러 개인 함수를 정의하는 Rocq의 구문을 보여 줍니다. 이에 대응하는 다인자 _적용_ 구문은 다음 "단위 테스트"에서 볼 수 있는데, 이 테스트들은 `orb` 함수의 완전한 명세, 즉 진리표를 이룹니다.

```coq (links := 8)
Example test_orb1:  (orb true  false) = true.
Proof. simpl. reflexivity. Qed.
Example test_orb2:  (orb false false) = false.
Proof. simpl. reflexivity. Qed.
Example test_orb3:  (orb false true)  = true.
Proof. simpl. reflexivity. Qed.
Example test_orb4:  (orb true  true)  = true.
Proof. simpl. reflexivity. Qed.
```

방금 정의한 불리언 연산에 좀 더 익숙하고 읽기 쉬운 중위 구문을 도입할 수도 있습니다. `Notation` 명령은 기존 정의에 새로운 기호 표기법을 정의합니다.

```coq (links := 9)
Notation "x && y" := (andb x y).
Notation "x || y" := (orb x y).

Example test_orb5:  false || false || true = true.
Proof. simpl. reflexivity. Qed.
```

_표기법에 관한 참고_: `.v` 파일에서는 주석 안에 있는 Rocq 코드 조각을 대괄호로 감쌉니다. `rocq` `doc` 문서화 도구도 쓰는 이 관례 덕분에 코드 조각이 주변 글과 시각적으로 구분됩니다. HTML 버전에서는 이런 조각이 (대괄호 없이) 다른 글꼴로 나타납니다.

이 예들을 통해 Rocq 프로그래밍 언어의 기능을 하나 더 소개할 수 있습니다. 바로 조건식입니다...

```coq (links := 10)
Definition negb' (b:bool) : bool :=
  if b then false
  else true.

Definition andb' (b₁:bool) (b₂:bool) : bool :=
  if b₁ then b₂
  else false.

Definition orb' (b₁:bool) (b₂:bool) : bool :=
  if b₁ then true
  else b₂.
```

Rocq의 조건식은 다른 어떤 언어의 조건식과도 똑같지만, 작은 일반화가 하나 있습니다.

`bool` 타입이 내장되어 있지 않기 때문에, Rocq은 사실 정의에 절이 정확히 두 개 있는 귀납적으로 정의된 타입이라면 _어떤_ 타입에 대해서든 조건식을 지원합니다. 조건이 `Inductive` 정의의 첫 번째 절에 있는 "생성자"(이 경우에는 마침 `true`라는 이름입니다)로 평가되면 참으로, 두 번째 절의 생성자로 평가되면 거짓으로 간주합니다.

예를 들어 검은색(`b`)과 흰색(`w`)을 나타내는 두 생성자를 가진 데이터 타입 `bw`를 다음과 같이 정의하고, 조건식을 써서 이 타입의 값을 뒤집는 함수 `invert`를 정의할 수 있습니다.

```coq (links := 11)
Inductive bw : Type :=
  | bw_black
  | bw_white.

Definition invert (x: bw) : bw :=
  if x then bw_white
  else bw_black.

Compute (invert bw_black).
(* ==> bw_white : bw *)

Compute (invert bw_white).
(* ==> bw_black : bw *)
```

### 연습문제: 별 1개, 표준 (nandb)
%%%
tag := "Basics-lab28"
number := false
%%%

`Admitted` 명령은 미완성 증명의 자리를 채워 두는 용도로 쓸 수 있습니다. 연습문제에서는 여러분에게 남겨 둔 부분을 표시하는 데 이 명령을 씁니다. 즉, 여러분이 할 일은 `Admitted`를 실제 증명으로 바꾸는 것입니다.

아래의 "`Admitted.`"를 지우고 다음 함수의 정의를 완성하세요. 그런 다음 아래의 `Example` 단언들을 Rocq이 각각 검증할 수 있는지 확인하세요. (즉, 위의 `orb` 테스트를 본떠 각 증명을 채우고 Rocq이 받아들이는지 확인하세요.) 이 함수는 입력 중 하나 또는 둘 다 `false`이면 `true`를 반환해야 합니다.

힌트: 증명에서 `simpl`이 목표를 단순화하지 않는다면, 아마 `match` 식을 쓰지 않고 `nandb`를 정의했기 때문일 것입니다. `nandb`를 다르게 정의해 보거나, `simpl`을 건너뛰고 바로 `reflexivity`로 넘어가세요. 무슨 일이 일어나는지는 이 장의 뒷부분에서 설명하겠습니다.

```coq (links := 12)
Definition nandb (b₁:bool) (b₂:bool) : bool
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Example test_nandb1:               (nandb true false) = true.
(* 여기를 채우세요 *) Admitted.
Example test_nandb2:               (nandb false false) = true.
(* 여기를 채우세요 *) Admitted.
Example test_nandb3:               (nandb false true) = true.
(* 여기를 채우세요 *) Admitted.
Example test_nandb4:               (nandb true true) = false.
(* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 1개, 표준 (andb3)
%%%
tag := "Basics-lab29"
number := false
%%%

아래의 `andb3` 함수에 대해서도 똑같이 해 보세요. 이 함수는 입력이 모두 `true`이면 `true`를, 그렇지 않으면 `false`를 반환해야 합니다.

```coq (links := 13)
Definition andb3 (b₁:bool) (b₂:bool) (b₃:bool) : bool
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Example test_andb31:                 (andb3 true true true) = true.
(* 여기를 채우세요 *) Admitted.
Example test_andb32:                 (andb3 false true true) = false.
(* 여기를 채우세요 *) Admitted.
Example test_andb33:                 (andb3 true false true) = false.
(* 여기를 채우세요 *) Admitted.
Example test_andb34:                 (andb3 true true false) = false.
(* 여기를 채우세요 *) Admitted.
☐
```

## 타입
%%%
tag := "Basics-lab30"
number := false
%%%

Rocq의 모든 식에는 그 식이 어떤 종류의 것을 계산하는지 나타내는 타입이 있습니다. `Check` 명령은 Rocq에게 식의 타입을 출력하라고 요청합니다.

```coq (links := 14)
Check true.
(* ===> true : bool *)
```

`Check` 뒤에 오는 것 다음에 콜론과 타입 선언이 붙어 있으면, Rocq은 식의 타입이 주어진 타입과 일치하는지 검증하고 일치하지 않으면 오류를 알립니다.

```coq (links := 15)
Check true
  : bool.
Check (negb true)
  : bool.
```

`negb` 같은 함수 자체도 `true`나 `false`와 마찬가지로 데이터 값입니다. 함수의 타입은 _함수 타입_이라고 부르며 화살표로 적습니다.

```coq (links := 16)
Check negb
  : bool → bool.
```

`negb`의 타입은 `bool` `→` `bool`로 적고 "`bool` 화살표 `bool`"이라고 읽으며, "`bool` 타입의 입력이 주어지면 이 함수는 `bool` 타입의 출력을 만들어 낸다"라고 해석할 수 있습니다. 마찬가지로 `bool` `→` `bool` `→` `bool`로 적는 `andb`의 타입은 "각각 `bool` 타입인 입력 두 개가 주어지면 이 함수는 `bool` 타입의 출력을 만들어 낸다"라고 해석할 수 있습니다.

## 기존 타입으로 만드는 새 타입
%%%
tag := "Basics-lab31"
number := false
%%%

지금까지 정의한 타입은 단순한 "열거 타입"의 예입니다. 이런 타입의 정의는 _생성자_라고 부르는 원소들의 유한 집합을 명시적으로 나열합니다. 다음은 좀 더 흥미로운 타입 정의인 `color`로, 생성자 중 하나가 인자를 받습니다.

```coq (links := 17)
Inductive rgb : Type :=
  | red
  | green
  | blue.

Inductive color : Type :=
  | black
  | white
  | primary (p : rgb).
```

이것을 좀 더 자세히 살펴봅시다.

`Inductive` 정의는 두 가지 일을 합니다.

* 새로운 _생성자_들을 도입합니다. 예를 들어 `red`, `primary`, `true`, `false`, `monday` 등이 생성자입니다.

* 그 생성자들을 `bool`, `rgb`, `color` 같은 이름이 붙은 새 타입으로 묶습니다.

_생성자 식_은 선언된 생성자 인자의 개수와 타입을 지키면서, 생성자를 0개 이상의 다른 생성자나 생성자 식에 적용하여 만듭니다. 예를 들어 다음은 올바른 생성자 식입니다...

* `red`

* `true`

* `primary` `red`

* 등등

...하지만 다음은 그렇지 않습니다.

* `red` `primary`

* `true` `red`

* `primary` `(primary` `red)`

* 등등

특히 `rgb`와 `color`의 정의는 어떤 생성자 식이 집합 `rgb`와 `color`에 속하는지를 말해 줍니다.

* `red`, `green`, `blue`는 집합 `rgb`에 속합니다.

* `black`과 `white`는 집합 `color`에 속합니다.

* `p`가 집합 `rgb`에 속하는 생성자 식이면, `primary` `p`("생성자 `primary`를 인자 `p`에 적용한 것")는 집합 `color`에 속하는 생성자 식입니다.

* 이런 방식으로 만든 생성자 식_만_ 집합 `rgb`와 `color`에 속합니다.

`day`와 `bool`에서 했던 것처럼 패턴 매칭을 써서 색에 대한 함수를 정의할 수 있습니다.

```coq (links := 18)
Definition monochrome (c : color) : bool :=
  match c with
  | black ⇒ true
  | white ⇒ true
  | primary p ⇒ false
  end.
```

`primary` 생성자는 인자를 받으므로, `primary`에 매칭하는 패턴에는 방금 한 것처럼 변수(이름은 자유롭게 고를 수 있다는 점에 유의하세요)나 (아래처럼) 알맞은 타입의 상수가 들어가야 합니다.

```coq (links := 19)
Definition isred (c : color) : bool :=
  match c with
  | black ⇒ false
  | white ⇒ false
  | primary red ⇒ true
  | primary _ ⇒ false
  end.
```

여기서 패턴 "`primary` `_`"은 "생성자 `primary`를 `red`를 제외한 아무 `rgb` 생성자에 적용한 것"을 줄여 쓴 것입니다.

(와일드카드 패턴 `_`은 `monochrome`의 정의에 있는 더미 패턴 변수 `p`와 같은 효과를 냅니다.)

## 모듈
%%%
tag := "Basics-lab32"
number := false
%%%

Rocq은 큰 개발을 체계적으로 정리하는 데 도움이 되는 _모듈 시스템_을 제공합니다. 그 기능 대부분은 필요하지 않겠지만, 한 가지는 여기서 유용합니다. 선언들을 `Module` `X`와 `End` `X` 표시 사이에 넣으면, 파일에서 `End` 뒤의 나머지 부분에서는 그 정의들을 그냥 `foo`가 아니라 `X.foo` 같은 이름으로 가리키게 됩니다. 우리는 이 기능을 써서 정의의 스코프를 제한하고, 이름을 자유롭게 다시 쓸 수 있게 하겠습니다.

```coq (links := 20)
Module Playground.
  Definition foo : rgb := blue.
End Playground.

Definition foo : bool := true.

Check Playground.foo : rgb.
Check foo : bool.
```

## 튜플
%%%
tag := "Basics-lab33"
number := false
%%%

```coq (links := 21)
Module TuplePlayground.
```

매개변수가 여러 개인 생성자 하나로 튜플 타입을 만들 수 있습니다. 예로 니블(nybble, 바이트의 절반)을 이루는 4비트를 표현하는 경우를 생각해 봅시다. 먼저 `bool`과 닮은 데이터 타입 `bit`을 (가능한 두 비트 값에 생성자 `B₀`과 `B₁`을 써서) 정의하고, 그다음 본질적으로 비트 네 개의 튜플인 데이터 타입 `nybble`을 정의합니다.

```coq (links := 22)
Inductive bit : Type :=
  | B₁
  | B₀.

Inductive nybble : Type :=
  | bits (b₀ b₁ b₂ b₃ : bit).

Check (bits B₁ B₀ B₁ B₀)
  : nybble.
```

`bits` 생성자는 내용물을 감싸는 포장지 역할을 합니다. 포장을 푸는 일은 패턴 매칭으로 할 수 있습니다. 아래의 `all_zero` 함수가 그 예로, 이 함수는 니블의 비트가 모두 `B₀`인지 검사합니다.

```coq (links := 23)
Definition all_zero (nb : nybble) : bool :=
  match nb with
  | (bits B₀ B₀ B₀ B₀) ⇒ true
  | (bits _ _ _ _) ⇒ false
  end.
```

(여기서 밑줄(\_)은 _와일드카드 패턴_으로, 쓰지 않을 변수 이름을 지어내지 않아도 되게 해 줍니다.)

```coq (links := 24)
Compute (all_zero (bits B₁ B₀ B₁ B₀)).
(* ===> false : bool *)
Compute (all_zero (bits B₀ B₀ B₀ B₀)).
(* ===> true : bool *)

End TuplePlayground.
```

## 수
%%%
tag := "Basics-lab34"
number := false
%%%

이 절은 모듈 안에 넣어서, 우리가 직접 만드는 자연수 정의가 표준 라이브러리의 정의와 충돌하지 않게 합니다. 책의 나머지 부분에서는 표준 라이브러리의 정의를 쓰려고 합니다.

```coq (links := 25)
Module NatPlayground.
```

지금까지 정의한 타입은 모두, 즉 `day`, `bool`, `bit` 같은 "열거 타입"과 이들로 만든 `nybble` 같은 튜플 타입은 모두 유한합니다. 반면에 자연수는 무한 집합이므로, 이를 표현하려면 조금 더 풍부한 형태의 타입 선언을 써야 합니다.

수를 표현하는 방법은 여러 가지가 있습니다. 여러분은 틀림없이 0부터 9까지의 숫자를 써서 예를 들어 123이라는 수를 만드는 십진 표기법(밑 10)에 익숙할 것입니다. 같은 수를 7B로 나타내는 십육진 표기법(밑 16)이나, 173으로 나타내는 팔진법(밑 8), 또는 1111011로 나타내는 이진법(밑 2)도 접해 보았을 가능성이 큽니다. 숫자를 열거 타입으로 표현하면 이 가운데 어느 것이든 자연수의 표현으로 쓸 수 있습니다. 실제로 이 선택지 각각이 유용한 상황이 있습니다.

이진 표현은 컴퓨터 하드웨어에서 중요한데, 숫자를 서로 다른 두 전압 수준만으로 나타낼 수 있어서 회로가 단순해지기 때문입니다. 이와 비슷하게, 여기서 우리는 _증명_을 더 단순하게 만들어 주는 표현을 고르려고 합니다.

사실 이진법보다도 더 단순한 수 표현이 있습니다. 바로 숫자를 하나만 쓰는 일진법(밑 1)입니다. 우리 조상들이 동굴 벽에 금을 그어 날짜를 셌을 때 이런 방식을 썼을지도 모릅니다. 일진수를 Rocq 데이터 타입으로 표현하기 위해 생성자 두 개를 씁니다. 대문자 `O` 생성자는 0을 나타냅니다. `S` 생성자는 자연수 `n`의 표현에 적용하여 `n+1`의 표현을 만들어 내는데, 여기서 `S`는 "후자(successor)"(또는 "금(scratch)")를 뜻합니다. 다음은 데이터 타입의 완전한 정의입니다.

```coq (links := 26)
Inductive nat : Type :=
  | O
  | S (n : nat).
```

이 정의에서 0은 `O`로, 1은 `S` `O`로, 2는 `S` `(S` `O)`로 나타내는 식입니다.

이 정의의 절들은 비형식적으로 다음과 같이 읽을 수 있습니다.

* `O`는 자연수입니다(이것은 숫자 "`0`"이 아니라 글자 "`O`"라는 점을 기억하세요).

* `S`를 자연수 앞에 붙이면 또 다른 자연수가 됩니다. 즉, `n`이 자연수이면 `S` `n`도 자연수입니다.

이번에도 좀 더 자세히 살펴봅시다. `nat`의 정의는 집합 `nat`에 속하는 식을 어떻게 만들 수 있는지 말해 줍니다.

* 생성자 식 `O`는 집합 `nat`에 속합니다.

* `n`이 집합 `nat`에 속하는 생성자 식이면, `S` `n`도 집합 `nat`에 속하는 생성자 식입니다.

* 이 두 가지 방식으로 만든 생성자 식만 집합 `nat`에 속합니다.

이 조건들이 우리가 Rocq에게 준 `Inductive` 선언이 정확히 뜻하는 바입니다. 이 조건들에 따르면 생성자 식 `O`, 생성자 식 `S` `O`, 생성자 식 `S` `(S` `O)`, 생성자 식 `S` `(S` `(S` `O))` 등은 모두 집합 `nat`에 속하지만, `true`, `andb` `true` `false`, `S` `(S` `false)`, `O` `(O` `(O` `S))` 같은 다른 생성자 식은 속하지 않습니다.

여기서 중요한 점은 지금까지 우리가 한 일이 수의 _표현_, 즉 수를 적는 방법을 정의한 것뿐이라는 사실입니다. `O`와 `S`라는 이름은 임의로 정한 것이고 지금으로서는 아무 특별한 의미도 없습니다. 이들은 수를 적는 데 쓸 수 있는 서로 다른 두 표시일 뿐이며, 여기에 모든 `nat`은 `S` 표시 여러 개 뒤에 `O` 하나가 오는 문자열로 적는다는 규칙이 함께할 뿐입니다. 원한다면 본질적으로 같은 정의를 이렇게 쓸 수도 있습니다.

```coq (links := 27)
Inductive otherNat : Type :=
  | stop
  | tick (foo : otherNat).
```

이 표시들의 _해석_은 우리가 이 표시들을 써서 어떻게 계산하느냐에서 생겨납니다.

해석을 부여하려면 앞에서 불리언과 요일에 대해 했던 것처럼 자연수의 표현에 대해 패턴 매칭하는 함수를 작성하면 됩니다. 예를 들어 다음은 전자(predecessor) 함수입니다.

```coq (links := 28)
Definition pred (n : nat) : nat :=
  match n with
  | O ⇒ O
  | S n' ⇒ n'
  end.
```

두 번째 분기는 "어떤 `n'`에 대해 `n`이 `S` `n'` 꼴이면 `n'`을 반환한다"라고 읽을 수 있습니다.

다음 `End` 명령은 현재 모듈을 닫으므로, 이제 `nat`은 다시 표준 라이브러리의 타입을 가리키게 됩니다.

```coq (links := 29)
End NatPlayground.
```

자연수는 워낙 어디에나 쓰이는 데이터이므로, Rocq은 자연수를 파싱하고 출력하는 데 약간의 내장 마법을 제공합니다. 생성자 `S`와 `O`로 정의한 "일진" 표기 대신 보통의 십진 숫자를 쓸 수 있습니다. Rocq은 기본적으로 수를 십진 형태로 출력합니다.

```coq (links := 30)
Check (S (S (S (S O)))).
(* ===> 4 : nat *)

Definition minustwo (n : nat) : nat :=
  match n with
  | O ⇒ O
  | S O ⇒ O
  | S (S n') ⇒ n'
  end.

Compute (minustwo 4).
(* ===> 2 : nat *)
```

생성자 `S`는 `pred`나 `minustwo` 같은 함수와 마찬가지로 `nat` `→` `nat` 타입을 가집니다.

```coq (links := 31)
Check S        : nat → nat.
Check pred     : nat → nat.
Check minustwo : nat → nat.
```

이것들은 모두 수에 적용하여 수를 얻을 수 있는 것들입니다. 하지만 `S`와 나머지 둘 사이에는 근본적인 차이가 있습니다. `pred`나 `minustwo` 같은 함수는 _계산 규칙_을 주어 정의하지만(예를 들어 `pred`의 정의는 `pred` `2`를 `1`로 단순화할 수 있다고 말해 줍니다), `S`의 정의에는 그런 동작이 붙어 있지 않습니다. 인자에 적용할 수 있다는 의미에서 함수와 _비슷하기는_ 하지만, 실제로는 아무것도 _하지_ 않습니다! 그저 수를 적는 방법일 뿐입니다.

표준적인 십진 숫자를 생각해 봅시다. 숫자 `1`은 계산이 아니라 데이터 한 조각입니다. 백십일이라는 수를 뜻하려고 `111`이라고 쓸 때, 우리는 `1`을 세 번 써서 수의 구체적인 표현을 적고 있는 것입니다.

계속해서 수에 대한 함수를 몇 가지 더 정의해 봅시다.

수와 관련된 흥미로운 계산 대부분에는 단순한 패턴 매칭만으로는 부족하고 재귀도 필요합니다. 예를 들어 수 `n`이 짝수인지 확인하려면 `n-2`가 짝수인지 재귀적으로 확인해야 할 수 있습니다. 이런 함수는 `Definition` 대신 `Fixpoint` 키워드로 도입합니다.

```coq (links := 32)
Fixpoint even (n:nat) : bool :=
  match n with
  | O        ⇒ true
  | S O      ⇒ false
  | S (S n') ⇒ even n'
  end.
```

`odd`도 비슷한 `Fixpoint` 선언으로 정의할 수 있지만, 더 간단한 방법이 있습니다.

```coq (links := 33)
Definition odd (n:nat) : bool :=
  negb (even n).

Example test_odd1:    odd 1 = true.
Proof. simpl. reflexivity. Qed.
Example test_odd2:    odd 4 = false.
Proof. simpl. reflexivity. Qed.
```

(이 증명들을 한 단계씩 실행해 보면 `simpl`이 실제로는 목표에 아무 영향도 주지 않는다는 것을 알 수 있습니다. 모든 일은 `reflexivity`가 합니다. 그 이유는 곧 이야기하겠습니다.)

물론 인자가 여러 개인 함수도 재귀로 정의할 수 있습니다.

```coq (links := 34)
Module NatPlayground2.

Fixpoint plus (n : nat) (m : nat) : nat :=
  match n with
  | O ⇒ m
  | S n' ⇒ S (plus n' m)
  end.
```

3에 2를 더하면 5가 됩니다(휴!).

```coq (links := 35)
Compute (plus 3 2).
(* ===> 5 : nat *)
```

여기서 Rocq이 수행하는 단순화 단계를 다음과 같이 시각화할 수 있습니다.

```coq
(*      plus 3 2
   즉   plus (S (S (S O))) (S (S O))
    ==> S (plus (S (S O)) (S (S O)))
          match의 두 번째 절에 의해
    ==> S (S (plus (S O) (S (S O))))
          match의 두 번째 절에 의해
    ==> S (S (S (plus O (S (S O)))))
          match의 두 번째 절에 의해
    ==> S (S (S (S (S O))))
          match의 첫 번째 절에 의해
   즉   5  *)
```

표기상의 편의를 위해, 두 개 이상의 인자가 같은 타입이면 한데 묶을 수 있습니다. 다음 정의에서 `(n` `m` `:` `nat)`은 `(n` `:` `nat)` `(m` `:` `nat)`이라고 쓴 것과 똑같은 뜻입니다.

```coq (links := 36)
Fixpoint mult (n m : nat) : nat :=
  match n with
  | O ⇒ O
  | S n' ⇒ plus m (mult n' m)
  end.

Example test_mult1: (mult 3 3) = 9.
Proof. simpl. reflexivity. Qed.
```

두 식 사이에 쉼표를 넣으면 두 식을 한꺼번에 매칭할 수 있습니다.

```coq (links := 37)
Fixpoint minus (n m:nat) : nat :=
  match n, m with
  | O   , _    ⇒ O
  | S _ , O    ⇒ n
  | S n', S m' ⇒ minus n' m'
  end.

End NatPlayground2.

Fixpoint exp (base power : nat) : nat :=
  match power with
  | O ⇒ S O
  | S p ⇒ mult base (exp base p)
  end.
```

### 연습문제: 별 1개, 표준 (factorial)
%%%
tag := "Basics-lab35"
number := false
%%%

수학의 표준적인 계승 함수를 떠올려 봅시다.

```
       factorial(0)  =  1
       factorial(n)  =  n * factorial(n-1)     (n>0이면)
```

이것을 Rocq으로 옮겨 보세요.

힌트: 우리가 제공한 머리 부분과 여러분의 정의 사이에 반드시 `:=`를 넣으세요. "The reference factorial was not found in the current environment" 같은 오류가 보인다면 `:=`를 빠뜨렸다는 뜻입니다.

```coq (links := 38)
Fixpoint factorial (n:nat) : nat
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Example test_factorial1:          (factorial 3) = 6.
(* 여기를 채우세요 *) Admitted.
Example test_factorial2:          (factorial 5) = (mult 10 12).
(* 여기를 채우세요 *) Admitted.
☐
```

이번에도 덧셈, 뺄셈, 곱셈에 대한 표기법을 도입하면 수식을 더 쉽게 읽고 쓸 수 있습니다.

```coq (links := 39)
Notation "x + y" := (plus x y)
                       (at level 50, left associativity)
                       : nat_scope.
Notation "x - y" := (minus x y)
                       (at level 50, left associativity)
                       : nat_scope.
Notation "x * y" := (mult x y)
                       (at level 40, left associativity)
                       : nat_scope.

Check ((0 + 1) + 1) : nat.
```

(`level`, `associativity`, `nat_scope` 표기는 Rocq의 파서가 이 표기법들을 어떻게 다룰지 정합니다. 자세한 내용은 지금 당장은 중요하지 않지만, 관심 있는 독자는 이 장 끝의 "표기법 더 알아보기" 절을 확인해 보세요.)

이 선언들은 이미 만든 정의를 바꾸지 않는다는 점에 유의하세요. 이 선언들은 Rocq의 파서에게 `plus` `x` `y` 대신 `x` `+` `y`를 받아들이라고, 그리고 반대로 Rocq의 보기 좋은 출력기(pretty-printer)에게 `plus` `x` `y`를 `x` `+` `y`로 표시하라고 지시할 뿐입니다.

Rocq에는 내장된 것이 거의 없다고 했는데, 정말로 그렇습니다. 동등성 검사조차 사용자가 정의하는 연산입니다! 다음은 자연수의 동등성(`eq`uality)을 검사하여 불리언(`b`oolean)을 내놓는 함수 `eqb`입니다. 중첩된 `match`를 쓴 것에 유의하세요. `minus`에서처럼 동시 매칭을 쓸 수도 있었습니다.

```coq (links := 40)
Fixpoint eqb (n m : nat) : bool :=
  match n with
  | O ⇒ match m with
         | O ⇒ true
         | S m' ⇒ false
         end
  | S n' ⇒ match m with
            | O ⇒ false
            | S m' ⇒ eqb n' m'
            end
  end.
```

마찬가지로 `leb` 함수는 첫 번째 인자가 두 번째 인자보다 작거나 같은지 검사하여 불리언을 내놓습니다.

```coq (links := 41)
Fixpoint leb (n m : nat) : bool :=
  match n with
  | O ⇒ true
  | S n' ⇒
      match m with
      | O ⇒ false
      | S m' ⇒ leb n' m'
      end
  end.

Example test_leb1:                leb 2 2 = true.
Proof. simpl. reflexivity. Qed.
Example test_leb2:                leb 2 4 = true.
Proof. simpl. reflexivity. Qed.
Example test_leb3:                leb 4 2 = false.
Proof. simpl. reflexivity. Qed.
```

이 함수들(특히 `eqb`)은 자주 쓸 것이므로 중위 표기법을 붙여 줍시다.

```coq (links := 42)
Notation "x =? y" := (eqb x y) (at level 70) : nat_scope.
Notation "x <=? y" := (leb x y) (at level 70) : nat_scope.

Example test_leb3': (4 <=? 2) = false.
Proof. simpl. reflexivity. Qed.
```

이제 둘 다 동등성처럼 보이는 기호가 두 개 생겼습니다. `=`와 `=?`입니다. 이 둘의 차이점과 공통점은 나중에 훨씬 더 자세히 이야기하겠습니다. 지금 주목할 점은 `x` `=` `y`는 우리가 증명을 시도할 수 있는 논리적 _주장_, 즉 "명제"인 반면, `x` `=?` `y`는 그 값(`true` 또는 `false`)을 계산할 수 있는 불리언 _식_이라는 것입니다.

### 연습문제: 별 1개, 표준 (ltb)
%%%
tag := "Basics-lab36"
number := false
%%%

자연수에 대해 작은지(`l`ess-`t`han) 검사하여 불리언(`b`oolean)을 내놓는 `ltb` 함수의 정의를 채우세요.

힌트: 이번에는 새 `Fixpoint`를 만드는 대신 앞에서 정의한 함수를 이용해 정의하세요. 앞에서 정의한 함수 하나만으로도 할 수 있지만, 원한다면 둘을 써도 됩니다.

```coq (links := 43)
Definition ltb (n m : nat) : bool
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Notation "x <? y" := (ltb x y) (at level 70) : nat_scope.

Example test_ltb1:             (ltb 2 2) = false.
(* 여기를 채우세요 *) Admitted.
Example test_ltb2:             (ltb 2 4) = true.
(* 여기를 채우세요 *) Admitted.
Example test_ltb3:             (ltb 4 2) = false.
(* 여기를 채우세요 *) Admitted.
☐
```

# 단순화에 의한 증명
%%%
tag := "Basics-lab37"
file := "Proof-by-Simplification"
number := false
%%%

데이터 타입과 함수를 몇 가지 살펴보았으니, 이제 그 동작에 대한 성질을 진술하고 증명하는 쪽으로 넘어가 봅시다.

사실 우리는 이미 이 일을 시작했습니다. 앞 절들의 각 `Example`은 특정 입력에 대한 어떤 함수의 동작에 관해 정확한 주장을 했습니다. 이 주장들의 증명은 늘 같았습니다. `simpl`을 써서 등식의 양변을 단순화한 다음, `reflexivity`를 써서 양변의 값이 똑같은지 확인했습니다.

```coq (links := 44)
Example plus_1_1 : 1 + 1 = 2.
Proof. simpl. reflexivity. Qed.
```

같은 종류의 "단순화에 의한 증명"으로 더 흥미로운 성질도 증명할 수 있습니다. 예를 들어 `0`이 `+`의 왼쪽 "항등원"이라는 사실은 `n`이 무엇이든 `0` `+` `n`이 `n`으로 축약된다는 점만 관찰하면 증명할 수 있습니다. 이 사실은 `plus`의 정의에서 바로 읽어 낼 수 있습니다.

```coq (links := 45)
Theorem plus_O_n : ∀ n : nat, 0 + n = n.
Proof.
  intros n. simpl. reflexivity. Qed.
```

(위의 진술은 IDE에서 `.v` 파일로 볼 때와 브라우저에서 HTML 판으로 볼 때 다르게 보인다는 것을 알아챘을지도 모릅니다. `.v` 파일에서는 전칭 양화사 `∀`를 예약된 식별자 "forall"로 적습니다. `.v` 파일을 HTML로 변환하면 이것이 A를 거꾸로 뒤집은 표준 기호로 바뀝니다.)

여기서 `reflexivity`가 지금까지 말한 것보다 조금 더 강력하다는 점을 짚고 넘어가는 것이 좋겠습니다. 앞에서 본 예들에서 `simpl` 호출은 사실 필요하지 않았습니다. `reflexivity`는 양변이 같은지 확인할 때 어느 정도 단순화를 자동으로 하기 때문입니다. `simpl`은 단순화가 끝난 뒤 증명을 마치기 전의 중간 상태를 볼 수 있도록 넣었을 뿐입니다. 다음은 더 짧은 증명입니다.

```coq (links := 46)
Theorem plus_O_n' : ∀ n : nat, 0 + n = n.
Proof.
  intros n. reflexivity. Qed.
```

게다가 `reflexivity`가 `simpl`보다 단순화를 어느 정도 _더_ 많이 한다는 것도 알아 두면 유용합니다. 예를 들어 `reflexivity`는 정의된 항을 "펼쳐서" 그 정의의 우변으로 바꾸어 보기도 합니다. 이런 차이가 있는 이유는, reflexivity가 성공하면 목표 전체가 끝나므로 `reflexivity`가 이 모든 단순화와 펼치기로 만들어 낸 확장된 식을 들여다볼 필요가 없기 때문입니다. 반면 `simpl`은 그것이 만든 새 목표를 우리가 읽고 이해해야 할 수도 있는 상황에서 쓰므로, 정의를 무턱대고 확장해서 목표를 엉망인 상태로 남겨 두는 것은 바라지 않습니다.

방금 진술한 정리의 형태와 그 증명은 앞에서 본 더 간단한 예들과 거의 똑같습니다. 차이는 몇 가지뿐입니다.

첫째, `Example` 대신 `Theorem` 키워드를 썼습니다. 이 차이는 스타일의 문제일 뿐입니다. `Example`과 `Theorem` 키워드(그리고 `Lemma`, `Fact`, `Remark` 등 몇 가지 다른 키워드)는 Rocq에게 거의 같은 뜻입니다.

둘째, 양화사 `∀` `n:nat`을 덧붙여서 정리가 _모든_ 자연수 `n`에 대해 이야기하도록 했습니다. 비형식적으로는 이런 형태의 정리를 증명할 때 보통 "`n`이 어떤 수라고 하자..."로 시작합니다. 형식적으로는 증명에서 `intros` `n`으로 이를 수행하는데, 이 택틱은 `n`을 목표의 양화사에서 현재 가정들의 _문맥_으로 옮깁니다.

덧붙여 말하면, `intros` 절에서 `n` 대신 다른 식별자를 쓸 수도 있었습니다(물론 증명을 읽는 사람에게는 헷갈릴 수 있겠지만요).

```coq (links := 47)
Theorem plus_O_n'' : ∀ n : nat, 0 + n = n.
Proof.
  intros m. reflexivity. Qed.
```

`intros`, `simpl`, `reflexivity` 같은 키워드는 _택틱_의 예입니다. 택틱은 `Proof`와 `Qed` 사이에서 쓰여, 우리가 하는 어떤 주장을 검사하는 과정을 이끄는 명령입니다. 이 장의 나머지 부분에서 택틱을 몇 가지 더 보고, 앞으로 이어질 장들에서는 훨씬 더 많이 보게 될 것입니다.

비슷한 다른 정리들도 같은 패턴으로 증명할 수 있습니다.

```coq (links := 48)
Theorem plus_1_l : ∀ n:nat, 1 + n = S n.
Proof.
  intros n. reflexivity. Qed.

Theorem mult_0_l : ∀ n:nat, 0 × n = 0.
Proof.
  intros n. reflexivity. Qed.
```

이 정리 이름들에 붙은 접미사 `_l`은 "왼쪽에서(on the left)"라고 읽습니다.

이 증명들을 한 단계씩 실행해 보면서 문맥과 목표가 어떻게 바뀌는지 관찰해 볼 만합니다. `reflexivity` 앞에 `simpl` 호출을 넣어서, Rocq이 항들이 같은지 확인하기 전에 항에 수행하는 단순화를 살펴보아도 좋습니다.

# 재작성에 의한 증명
%%%
tag := "Basics-lab38"
file := "Proof-by-Rewriting"
number := false
%%%

다음 정리는 지금까지 본 것들보다 조금 더 흥미롭습니다.

```coq (links := 49)
Theorem plus_id_example : ∀ n m:nat,
  n = m →
  n + n = m + m.
```

이 정리는 모든 수 `n`과 `m`에 대한 전칭 주장을 하는 대신, `n` `=` `m`일 때만 성립하는 좀 더 특수한 성질을 이야기합니다. 화살표 기호는 "함의한다(implies)"라고 읽습니다.

앞에서처럼 그런 수 `n`과 `m`이 주어졌다고 가정하고 추론할 수 있어야 합니다. 또한 가설 `n` `=` `m`도 가정해야 합니다. `intros` 택틱은 이 세 가지를 모두 목표에서 현재 문맥의 가정으로 옮겨 줍니다.

`n`과 `m`은 임의의 수이므로 단순화만으로는 이 정리를 증명할 수 없습니다. 대신 `n` `=` `m`을 가정하고 있다면 목표 진술에서 `n`을 `m`으로 바꿔서 양변이 같은 식인 등식을 얻을 수 있다는 점을 관찰하여 증명합니다. Rocq에게 이 바꿔 넣기를 수행하라고 지시하는 택틱은 `rewrite`라고 부릅니다.

```coq
Proof.
  (* 두 양화사를 모두 문맥으로 옮긴다: *)
  intros n m.
  (* 가설을 문맥으로 옮긴다: *)
  intros H.
  (* 가설을 써서 목표를 재작성한다: *)
  rewrite → H.
  reflexivity. Qed.
```

증명의 첫 줄은 전칭 양화된 변수 `n`과 `m`을 문맥으로 옮깁니다. 두 번째 줄은 가설 `n` `=` `m`을 문맥으로 옮기고 그 이름을 `H`로 붙입니다. 세 번째 줄은 Rocq에게 등식 가설 `H`의 좌변을 우변으로 바꿔서 현재 목표(`n` `+` `n` `=` `m` `+` `m`)를 재작성하라고 지시합니다.

(`rewrite`에 있는 화살표 기호는 함의와는 아무 관계가 없습니다. 이 기호는 Rocq에게 재작성을 왼쪽에서 오른쪽으로 적용하라고 알려 줍니다. 실제로 화살표를 생략할 수 있으며, 그러면 Rocq은 기본적으로 왼쪽에서 오른쪽으로 재작성합니다. 오른쪽에서 왼쪽으로 재작성하려면 `rewrite` `<-`를 쓰세요. 위의 증명에서 이렇게 바꿔 보고 무엇이 달라지는지 살펴보세요.)

## 연습문제: 별 1개, 표준 (plus\_id\_exercise)
%%%
tag := "Basics-lab39"
number := false
%%%

"`Admitted.`"를 지우고 증명을 채우세요. (이 정리에는 가설이 _두_ 개, 즉 `n` `=` `m`과 `m` `=` `o`가 있으며, 각각 함의 화살표의 왼쪽에 있다는 점에 유의하세요.)

```coq (links := 50)
Theorem plus_id_exercise : ∀ n m o : nat,
  n = m → m = o → n + m = m + o.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

`Admitted` 명령은 Rocq에게 이 정리를 증명하려는 시도를 건너뛰고 그냥 주어진 사실로 받아들이고 싶다고 알려 줍니다. 이 명령은 긴 증명을 전개할 때 유용한 경우가 많습니다. 더 큰 논증을 펼치는 데 쓸모 있으리라 생각되는 보조 보조정리들을 진술하고, `Admitted`를 써서 당분간 그것들을 믿고 받아들인 뒤, 주된 논증이 말이 된다고 확신할 때까지 그 작업을 계속할 수 있습니다. 그런 다음 돌아가서 건너뛴 증명들을 채우면 됩니다.

하지만 조심하세요. `Admitted`라고 말할 때마다, 안전하고 형식적으로 검사되는 Rocq의 세계에 완전히 터무니없는 것이 들어올 수 있는 문을 열어 두는 셈입니다!

`Check` 명령으로 앞에서 선언한 보조정리와 정리의 진술을 살펴볼 수도 있습니다. 아래의 두 예는 표준 라이브러리에서 증명된 곱셈에 관한 보조정리입니다. (이것들을 직접 증명하는 방법은 다음 장에서 보겠습니다.)

```coq (links := 51)
Check mult_n_O.
(* ===> forall n : nat, 0 = n * 0 *)

Check mult_n_Sm.
(* ===> forall n m : nat, n * m + n = n * S m *)
```

`rewrite` 택틱은 문맥의 가설 대신 앞에서 증명한 정리와 함께 쓸 수도 있습니다. 아래 예에서처럼 앞서 증명한 정리의 진술에 양화된 변수가 있으면, Rocq은 그 정리 진술의 본체를 현재 목표와 맞춰 보면서 그 변수들에 알맞은 값을 채워 넣으려고 시도합니다.

```coq (links := 52)
Theorem mult_n_0_m_0 : ∀ p q : nat,
  (p × 0) + (q × 0) = 0.
Proof.
  intros p q.
  rewrite <- mult_n_O.
  rewrite <- mult_n_O.
  reflexivity. Qed.
```

## 연습문제: 별 1개, 표준 (mult\_n\_1)
%%%
tag := "Basics-lab40"
number := false
%%%

`mult_n_Sm`과 `mult_n_O`를 써서 다음 정리를 증명하세요. (`1`이 `S` `O`임을 떠올려 봅시다.)

```coq (links := 53)
Theorem mult_n_1 : ∀ p : nat,
  p × 1 = p.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

# 경우 분석에 의한 증명
%%%
tag := "Basics-lab41"
file := "Proof-by-Case-Analysis"
number := false
%%%

물론 모든 것을 단순한 계산과 재작성만으로 증명할 수 있는 것은 아닙니다. 일반적으로 알려지지 않은 가상의 값(임의의 수, 불리언, 리스트 등)이 단순화를 가로막을 수 있습니다. 예를 들어 다음 사실을 앞에서처럼 `simpl` 택틱으로 증명하려고 하면 막혀 버립니다. (그래서 `Abort` 명령을 써서 당분간 포기합니다.)

```coq (links := 54)
Theorem plus_1_neq_0_firsttry : ∀ n : nat,
  (n + 1) =? 0 = false.
Proof.
  intros n.
  simpl. (* 아무 일도 하지 않는다! *)
Abort.
```

막히는 이유는 `eqb`와 `+`의 정의가 둘 다 첫 번째 인자에 대해 `match`를 수행하는 것으로 시작하기 때문입니다. 여기서 `+`의 첫 번째 인자는 알려지지 않은 수 `n`이고, `eqb`의 인자는 복합 식 `n` `+` `1`이므로 어느 쪽도 단순화할 수 없습니다.

진전을 이루려면 `n`이 가질 수 있는 형태를 따로따로 고려해야 합니다. `n`이 `O`이면 `(n` `+` `1)` `=?` `0`의 최종 결과를 계산해서 그것이 정말로 `false`인지 확인할 수 있습니다. 그리고 어떤 `n'`에 대해 `n` `=` `S` `n'`이면, `n` `+` `1`이 정확히 어떤 수를 나타내는지는 모르지만 적어도 `S` 하나로 시작한다는 것은 계산할 수 있습니다. 그리고 이것만으로도 이번에도 `(n` `+` `1)` `=?` `0`이 `false`를 내놓는다는 것을 계산하기에 충분합니다.

Rocq에게 `n` `=` `O`인 경우와 `n` `=` `S` `n'`인 경우를 따로 고려하라고 지시하는 택틱은 `destruct`라고 부릅니다.

```coq (links := 55)
Theorem plus_1_neq_0 : ∀ n : nat,
  (n + 1) =? 0 = false.
Proof.
  intros n. destruct n as [| n'] eqn:E.
  - reflexivity.
  - reflexivity. Qed.
```

`destruct`는 하위 목표를 _두_ 개 만들어 내며, Rocq이 정리를 받아들이게 하려면 이 둘을 각각 따로 증명해야 합니다.

"`as` `[|` `n']`"라는 표기는 _도입 패턴_(intro pattern)이라고 부릅니다. 이것은 Rocq에게 각 하위 목표에서 어떤 변수 이름을 도입할지 알려 줍니다. 일반적으로 대괄호 사이에 들어가는 것은 `|`로 구분된 이름들의 _리스트의 리스트_입니다. 이 경우 `O` 생성자는 인자를 받지 않으므로 첫 번째 성분은 비어 있습니다. `S`는 인자가 하나인 생성자이므로 두 번째 성분은 이름 하나, `n'`을 줍니다.

각 하위 목표에서 Rocq은 그 하위 목표와 관련된 `n`에 관한 가정, 즉 `n` `=` `0` 또는 어떤 n'에 대해 `n` `=` `S` `n'`을 기억합니다. `eqn:E` 표기는 `destruct`에게 이 등식에 `E`라는 이름을 붙이라고 알려 줍니다. (`eqn:E` 표기를 빼면 Rocq은 하위 목표에서 이런 가정을 생략합니다. 가정을 명시적으로 쓰지 않는 증명이라면 조금 더 간결해지지만, 기록을 위해 남겨 두는 편이 더 좋은 습관입니다. 하위 목표를 다룰 때 지금 어디에 있는지 파악하는 데 도움이 되기 때문입니다.)

두 번째 줄과 세 번째 줄의 `-` 기호는 _글머리 기호_(bullet)라고 부르며, 증명에서 만들어진 두 하위 목표에 대응하는 부분을 표시합니다. 증명 스크립트에서 글머리 기호 뒤에 오는 부분은 해당 하위 목표에 대한 증명 전체입니다. 이 예에서는 각 하위 목표가 `reflexivity` 한 번으로 쉽게 증명되는데, `reflexivity` 자체가 어느 정도 단순화를 수행합니다. 예를 들어 두 번째 하위 목표에서는 먼저 `(S` `n'` `+` `1)`을 `S` `(n'` `+` `1)`로 재작성하고, 그다음 `eqb`를 펼친 뒤, `match`를 단순화하여 `(S` `n'` `+` `1)` `=?` `0`을 `false`로 단순화합니다.

경우를 글머리 기호로 표시하는 것은 선택 사항입니다. 글머리 기호가 없으면 Rocq은 그냥 여러분이 하위 목표를 차례로 하나씩 증명하기를 기대합니다. 하지만 글머리 기호를 쓰는 것은 좋은 생각이니 습관으로 들이세요! 우선 글머리 기호는 증명의 구조를 드러내 주어 가독성을 높입니다. 게다가 글머리 기호는 Rocq에게 다음 하위 목표를 검증하기 전에 현재 하위 목표가 완료되었는지 확인하라고 지시하므로, 서로 다른 하위 목표의 증명이 뒤섞이는 것을 막아 줍니다. 이런 문제는 큰 개발에서 특히 중요해지는데, 깨지기 쉬운 증명은 긴 디버깅 시간으로 이어질 수 있기 때문입니다!

Rocq에서 증명을 어떤 형식으로 써야 하는지, 예를 들어 어디서 줄을 바꾸고 증명의 각 부분을 어떻게 들여 써서 중첩 구조를 나타낼지에 대한 엄격한 규칙은 없습니다. 하지만 여러 하위 목표가 생겨나는 곳을 줄 맨 앞에 명시적인 글머리 기호로 표시해 두면, 배치의 다른 측면을 어떻게 정하든 증명은 거의 언제나 읽기 쉬워집니다.

여기서 줄 길이에 관해 다소 뻔한 조언도 하나 해 두는 것이 좋겠습니다. Rocq을 처음 쓰는 사람들은 때때로 극단으로 치우쳐서, 택틱 하나하나를 각각 한 줄에 쓰거나 증명 전체를 한 줄에 쓰곤 합니다. 좋은 스타일은 그 중간 어딘가에 있습니다. 한 가지 합리적인 지침은 한 줄을 80자(화면이 넓거나 눈이 좋다면 120자)로 제한하는 것입니다.

`destruct` 택틱은 귀납적으로 정의된 어떤 데이터 타입에도 쓸 수 있습니다. 예를 들어 다음에서는 이 택틱을 써서 불리언 부정이 대합적(involutive)이라는 것, 즉 부정이 자기 자신의 역이라는 것을 증명합니다.

```coq (links := 56)
Theorem negb_involutive : ∀ b : bool,
  negb (negb b) = b.
Proof.
  intros b. destruct b eqn:E.
  - reflexivity.
  - reflexivity. Qed.
```

여기서 `destruct`에는 `as` 절이 없다는 점에 유의하세요. `destruct`의 하위 경우 어디에서도 변수를 바인딩할 필요가 없으므로 이름을 지정할 필요가 없기 때문입니다. 사실 _어떤_ `destruct`에서든 `as` 절을 생략할 수 있으며, 그러면 Rocq이 변수 이름을 자동으로 채워 넣습니다. 하지만 이것은 일반적으로 나쁜 스타일로 여겨지는데, Rocq에게 맡겨 두면 헷갈리는 이름을 고르는 경우가 많기 때문입니다.

하위 목표 안에서 `destruct`를 호출해 증명할 거리를 더 만들어 내는 것이 유용할 때도 있습니다. 이럴 때는 서로 다른 "수준"의 목표를 표시하기 위해 서로 다른 종류의 글머리 기호를 씁니다. 예를 들면 다음과 같습니다.

```coq (links := 57)
Theorem andb_commutative : ∀ b c, andb b c = andb c b.
Proof.
  intros b c. destruct b eqn:Eb.
  - destruct c eqn:Ec.
    + reflexivity.
    + reflexivity.
  - destruct c eqn:Ec.
    + reflexivity.
    + reflexivity.
Qed.
```

`reflexivity` 호출의 각 쌍은 바로 위의 `destruct` `c` 줄을 실행한 뒤 만들어진 하위 목표들에 대응합니다.

`-`와 `+` 말고도 `×`(별표)나, 글머리 기호를 반복한 것(예를 들어 `--`나 `***`)을 글머리 기호로 쓸 수 있습니다. 글머리 기호 대신 하위 증명을 중괄호로 감쌀 수도 있습니다.

```coq (links := 58)
Theorem andb_commutative' : ∀ b c, andb b c = andb c b.
Proof.
  intros b c. destruct b eqn:Eb.
  { destruct c eqn:Ec.
    { reflexivity. }
    { reflexivity. } }
  { destruct c eqn:Ec.
    { reflexivity. }
    { reflexivity. } }
Qed.
```

중괄호는 증명의 시작과 끝을 모두 표시하므로, 이 예에서 보듯이 여러 수준의 하위 목표에 쓸 수 있습니다. 게다가 중괄호를 쓰면 같은 모양의 글머리 기호를 증명의 여러 수준에서 다시 쓸 수 있습니다.

중괄호를 쓸지, 글머리 기호를 쓸지, 아니면 둘을 섞어 쓸지는 순전히 취향 문제입니다.

```coq (links := 59)
Theorem andb3_exchange :
  ∀ b c d, andb (andb b c) d = andb (andb b d) c.
Proof.
  intros b c d. destruct b eqn:Eb.
  - destruct c eqn:Ec.
    { destruct d eqn:Ed.
      - reflexivity.
      - reflexivity. }
    { destruct d eqn:Ed.
      - reflexivity.
      - reflexivity. }
  - destruct c eqn:Ec.
    { destruct d eqn:Ed.
      - reflexivity.
      - reflexivity. }
    { destruct d eqn:Ed.
      - reflexivity.
      - reflexivity. }
Qed.
```

## 연습문제: 별 2개, 표준 (andb\_true\_elim2)
%%%
tag := "Basics-lab42"
number := false
%%%

다음 주장을 증명하세요. `destruct`를 쓸 때는 경우(와 하위 경우)를 글머리 기호로 표시하세요.

힌트 1: 지금까지는 목표를 단순화하는 데만 `simpl`을 썼습니다. 가설을 단순화하는 데 쓸 수도 있습니다. `H`가 가설일 때 `simpl` `in` `H`를 쓰면 그 가설을 단순화합니다. 이 연습문제에서 유용할 것입니다.

힌트 2: 결국에는 위의 정리들에서처럼 두 불리언을 모두 destruct해야 합니다. 두 번째 불리언을 destruct하기 전에 가설을 단순화하는 편이 좋습니다.

힌트 3: 가설에서 모순에 이르면, 그 모순을 써서 어떻게 `rewrite`할지에 집중하세요.

```coq (links := 60)
Theorem andb_true_elim2 : ∀ b c : bool,
  andb b c = true → c = true.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

이 장을 마치기 전에 마지막으로 편리한 기능 하나를 소개하겠습니다. 이미 눈치챘겠지만, 많은 증명은 변수를 도입하자마자 그 변수에 대해 경우 분석을 합니다.

```coq
intros x y. destruct y as [|y] eqn:E.
```

이 패턴은 워낙 흔해서 Rocq은 이를 위한 줄임 표기를 제공합니다. 변수 이름 대신 도입 패턴을 쓰면 변수를 도입하면서 그 변수에 대해 경우 분석을 할 수 있습니다. 예를 들어 다음은 위의 `plus_1_neq_0` 정리를 더 짧게 증명한 것입니다. (이 줄임 표기의 단점도 하나 눈에 띌 것입니다. 앞에서 `eqn:E` 표기로 얻었던, 각 하위 목표에서 하고 있는 가정을 기록한 등식을 잃게 됩니다.)

```coq (links := 61)
Theorem plus_1_neq_0' : ∀ n : nat,
  (n + 1) =? 0 = false.
Proof.
  intros [|n].
  - reflexivity.
  - reflexivity. Qed.
```

이름이 필요한 생성자 인자가 없다면 그냥 `[]`라고 써서 경우 분석을 할 수 있습니다.

```coq (links := 62)
Theorem andb_commutative'' :
  ∀ b c, andb b c = andb c b.
Proof.
  intros [] [].
  - reflexivity.
  - reflexivity.
  - reflexivity.
  - reflexivity.
Qed.
```

## 연습문제: 별 1개, 표준 (zero\_nbeq\_plus\_1)
%%%
tag := "Basics-lab43"
number := false
%%%

```coq (links := 63)
Theorem zero_nbeq_plus_1 : ∀ n : nat,
  0 =? (n + 1) = false.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 표기법 더 알아보기 (선택 사항)
%%%
tag := "Basics-lab44"
number := false
%%%

(일반적으로 선택 사항으로 표시된 절은, 다른 선택 사항 절을 제외하면, 책의 나머지 부분을 따라가는 데 필요하지 않습니다. 처음 읽을 때는 이런 절을 훑어보기만 하면서, 나중에 참고할 수 있도록 무엇이 있는지만 알아 두어도 좋습니다.)

중위 덧셈과 곱셈에 대한 표기법 정의를 떠올려 봅시다.

```coq (links := 64)
Notation "x + y" := (plus x y)
                       (at level 50, left associativity)
                       : nat_scope.
Notation "x * y" := (mult x y)
                       (at level 40, left associativity)
                       : nat_scope.
```

Rocq의 각 표기 기호에 대해 _우선순위 수준_과 _결합성_을 지정할 수 있습니다. 우선순위 수준 `n`은 `at` `level` `n`이라고 써서 지정하며, Rocq이 복합 식을 파싱하는 데 도움을 줍니다. 결합성 설정은 같은 기호가 여러 번 나오는 식의 모호함을 없애는 데 도움을 줍니다. 예를 들어 위에서 `+`와 `×`에 지정한 매개변수에 따르면 식 `1+2*3*4`는 `(1+((2*3)*4))`를 줄여 쓴 것입니다. Rocq은 0부터 100까지의 우선순위 수준과 _왼쪽_, _오른쪽_, 또는 _없음_ 결합성을 씁니다. 이에 대한 예는 나중에, 예를 들어 {ref "Lists"}[Lists] 장에서 더 보게 될 것입니다.

각 표기 기호는 _표기법 스코프_와도 연결되어 있습니다. Rocq은 문맥에서 어떤 스코프를 뜻하는지 추측하려고 합니다. 그래서 `S` `(O×O)`를 보면 `nat_scope`라고 추측하지만, (뒤의 장에서 보게 될) 쌍 타입 `bool×bool`을 보면 `type_scope`라고 추측합니다. 가끔은 예를 들어 `(x×y)%nat`처럼 써서 Rocq을 도와주어야 할 때가 있고, Rocq이 출력하는 내용에서 표기법이 어떤 스코프에 있는지 나타내기 위해 `%nat`을 쓰기도 합니다.

표기법 스코프는 숫자 표기(`3`, `4`, `5`, `42` 등)에도 적용되므로, 때때로 `0%nat`을 볼 수 있습니다. 이것은 `O`(이 장에서 쓰고 있는 자연수 `0`)를 뜻합니다. 또는 정수 0(표준 라이브러리의 다른 부분에서 옵니다)을 뜻하는 `0%Z`를 볼 수도 있습니다.

전문가의 팁: Rocq의 표기법 메커니즘은 그리 강력하지 않습니다. 너무 많은 것을 기대하지 마세요.

## 고정점과 구조적 재귀 (선택 사항)
%%%
tag := "Basics-lab45"
number := false
%%%

다음은 덧셈 정의를 그대로 옮겨 놓은 것입니다.

```coq (links := 65)
Fixpoint plus' (n : nat) (m : nat) : nat :=
  match n with
  | O ⇒ m
  | S n' ⇒ S (plus' n' m)
  end.
```

Rocq은 이 정의를 검사할 때 `plus'`가 "첫 번째 인자에 대해 감소한다(decreasing on 1st argument)"는 것을 알아챕니다. 이것은 우리가 인자 `n`에 대해 _구조적 재귀_를 수행하고 있다는 뜻, 즉 엄격하게 더 작은 `n` 값에 대해서만 재귀 호출을 한다는 뜻입니다. 따라서 `plus'`에 대한 모든 호출은 결국 종료합니다. Rocq은 _모든_ `Fixpoint` 정의에서 어떤 인자 하나가 "감소"할 것을 요구합니다.

이 요구 사항은 Rocq 설계의 근본적인 특징입니다. 특히 이 요구 사항 덕분에 Rocq에서 정의할 수 있는 모든 함수가 모든 입력에 대해 종료한다는 것이 보장됩니다. 하지만 Rocq의 "감소 분석"이 그리 정교하지 않기 때문에, 때로는 함수를 조금 부자연스러운 방식으로 작성해야 합니다.

### 연습문제: 별 2개, 표준, 선택 (decreasing)
%%%
tag := "Basics-lab46"
number := false
%%%

이것을 구체적으로 느껴 보기 위해, 모든 입력에 대해 _실제로_ 종료하지만 이 제약 때문에 Rocq이 거부하는 (예를 들어 수에 대한 간단한 함수의) 합리적인 `Fixpoint` 정의를 작성하는 방법을 찾아보세요.

(이 선택 연습문제를 숙제의 일부로 제출하기로 했다면, Rocq이 파일 전체를 거부하지 않도록 해답을 반드시 주석 처리해 두세요!)

```coq
(* 여기를 채우세요 *)
☐
```

# 추가 연습문제
%%%
tag := "Basics-lab47"
file := "More-Exercises"
number := false
%%%

## 몸풀기
%%%
tag := "Basics-lab48"
number := false
%%%

### 연습문제: 별 1개, 표준 (identity\_fn\_applied\_twice)
%%%
tag := "Basics-lab49"
number := false
%%%

지금까지 배운 택틱을 써서 불리언 함수에 관한 다음 정리를 증명하세요.

```coq (links := 66)
Theorem identity_fn_applied_twice :
  ∀ (f : bool → bool),
  (∀ (x : bool), f x = x) →
  ∀ (b : bool), f (f b) = b.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 1개, 표준 (negation\_fn\_applied\_twice)
%%%
tag := "Basics-lab50"
number := false
%%%

이번에는 앞의 정리와 비슷하지만 가설이 함수 `f`가 `f` `x` `=` `negb` `x`라는 성질을 가진다고 말하는 정리 `negation_fn_applied_twice`를 진술하고 증명하세요.

```coq (links := 67)
(* 여기를 채우세요 *)

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_negation_fn_applied_twice : option (nat×string) := None.
```

(마지막 정의는 자동 채점기가 사용합니다.) ☐

### 연습문제: 별 3개, 표준, 선택 (andb\_eq\_orb)
%%%
tag := "Basics-lab51"
number := false
%%%

다음 정리를 증명하세요. (힌트: 어떻게 접근하느냐에 따라 조금 까다로울 수 있습니다. 아마 `destruct`와 `rewrite`가 둘 다 필요하겠지만, 눈에 보이는 것을 모조리 destruct하는 것은 최선의 방법이 아닙니다.)

```coq (links := 68)
Theorem andb_eq_orb :
  ∀ (b c : bool),
  (andb b c = orb b c) →
  b = c.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 수업 지각 제출 정책의 형식화
%%%
tag := "Basics-lab52"
number := false
%%%

어떤 수업에 지각 일수에 기반한 채점 정책이 있어서, 학생이 숙제를 너무 많이 늦게 제출하면 최종 문자 등급이 낮아진다고 해 봅시다.

이어지는 일련의 문제에서는 지금까지 본 Rocq의 기능을 써서 이 상황을 모델링하고, 이 채점 정책에 관한 간단한 사실 몇 가지를 증명합니다.

```coq (links := 69)
Module LateDays.
```

먼저 성적의 "문자" 부분을 모델링하는 데이터 타입을 도입합니다.

```coq (links := 70)
Inductive letter : Type :=
  | A | B | C | D | F.
```

그다음 수식어를 정의합니다. `Natural` `A`는 그냥 "평범한" `A` 성적입니다.

```coq (links := 71)
Inductive modifier : Type :=
  | Plus | Natural | Minus.
```

그러면 완전한 `grade`는 그저 `letter` 하나와 `modifier` 하나로 이루어집니다.

비형식적으로는 Rocq 값 `Grade` `A` `Minus`를 "A-"로, 마찬가지로 Rocq 값 `Grade` `C` `Natural`을 "C"로 적을 수 있습니다.

```coq (links := 72)
Inductive grade : Type :=
  Grade (l:letter) (m:modifier).
```

한 성적이 다른 성적보다 "더 좋다"는 것을 말할 수 있어야 할 것입니다. 다시 말해 두 성적을 비교하는 방법이 필요합니다. 자연수에서처럼 `bool` 값을 내놓는 함수 `grade_eqb`, `grade_ltb` 등을 정의할 수도 있고, 그렇게 해도 잘 작동합니다. 하지만 아래와 같이 두 값을 비교하는 데 조금 더 많은 정보를 주는 타입을 정의할 수도 있습니다. 이 데이터 타입에는 두 값이 서로 "같은지", "작은지", "큰지"를 나타내는 데 쓸 수 있는 생성자가 세 개 있습니다. (이 정의는 Rocq 표준 라이브러리에도 있습니다.)

```coq (links := 73)
Inductive comparison : Type :=
  | Eq         (* "같음" *)
  | Lt         (* "작음" *)
  | Gt. (* "큼" *)
```

패턴 매칭을 쓰면 두 문자 `l₁`과 `l₂`에 대한 비교 연산을 어렵지 않게 정의할 수 있습니다(아래를 보세요). 이 정의는 `match` 패턴의 두 가지 기능을 씁니다. 첫째, 값들과 그에 대응하는 패턴들을 쉼표 `,`로 구분하면 _두_ 값에 대해 동시에 매칭할 수 있었음을 떠올려 봅시다. 이것은 중첩된 패턴 매칭을 편리하게 줄여 쓴 것일 뿐입니다. 예를 들어 아래 왼쪽의 match 식은 오른쪽에 보인 더 저수준의 "확장된 버전"을 줄여 쓴 것일 뿐입니다.

```coq
match l₁, l₂ with          match l₁ with
| A, A ⇒ Eq               | A ⇒ match l₂ with
| A, _ ⇒ Gt                      | A ⇒ Eq
end                               | _ ⇒ Gt
                                  end
                           end
```

또 다른 줄임 표기로, 패턴에 `|`를 써서 여러 가능성 중 하나에 매칭할 수도 있습니다. 예를 들어 패턴 `C` `,` `(A` `|` `B)`는 `C,` `A`와 `C,` `B`라는 두 경우를 나타냅니다.

```coq (links := 74)
Definition letter_comparison (l₁ l₂ : letter) : comparison :=
  match l₁, l₂ with
  | A, A ⇒ Eq
  | A, _ ⇒ Gt
  | B, A ⇒ Lt
  | B, B ⇒ Eq
  | B, _ ⇒ Gt
  | C, (A | B) ⇒ Lt
  | C, C ⇒ Eq
  | C, _ ⇒ Gt
  | D, (A | B | C) ⇒ Lt
  | D, D ⇒ Eq
  | D, _ ⇒ Gt
  | F, (A | B | C | D) ⇒ Lt
  | F, F ⇒ Eq
  end.
```

몇 가지 예에 적용해 보면서 `letter_comparison` 연산을 테스트할 수 있습니다.

```coq (links := 75)
Compute letter_comparison B A.
```

==> Lt

```coq (links := 76)
Compute letter_comparison D D.
```

==> Eq

```coq (links := 77)
Compute letter_comparison B F.
```

==> Gt

추가로 제대로 작동하는지 점검하기 위해, `letter_comparison` 함수가 문자 `l`을 자기 자신과 비교할 때 정말로 결과 `Eq`를 내놓는다는 것을 증명할 수 있습니다.

### 연습문제: 별 1개, 표준 (letter\_comparison)
%%%
tag := "Basics-lab53"
number := false
%%%

```coq (links := 78)
Theorem letter_comparison_Eq :
  ∀ l, letter_comparison l l = Eq.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

같은 전략을 따라 두 성적 수식어에 대한 비교 연산을 정의할 수 있습니다. 수식어의 순서는 `Plus` `>` `Natural` `>` `Minus`로 간주합니다.

```coq (links := 79)
Definition modifier_comparison (m₁ m₂ : modifier) : comparison :=
  match m₁, m₂ with
  | Plus, Plus ⇒ Eq
  | Plus, _ ⇒ Gt
  | Natural, Plus ⇒ Lt
  | Natural, Natural ⇒ Eq
  | Natural, _ ⇒ Gt
  | Minus, (Plus | Natural) ⇒ Lt
  | Minus, Minus ⇒ Eq
  end.
```

### 연습문제: 별 2개, 표준 (grade\_comparison)
%%%
tag := "Basics-lab54"
number := false
%%%

패턴 매칭을 써서 다음 정의를 완성하세요.

(성적에 대한 이런 순서는 "사전식" 순서라고 부르기도 합니다. 먼저 문자를 비교하고, 문자가 같은 경우에만 수식어를 고려합니다. 즉, `A`의 모든 성적 변형은 `B`의 모든 성적 변형보다 큽니다.)

힌트: `g₁`과 `g₂`에 대해 동시에 매칭하되, 모든 경우를 나열하려고 하지 마세요. 대신 `letter_comparison`을 적절히 호출한 결과에 대해 경우 분석을 하여 가능성이 `3`가지만 남도록 하세요.

```coq (links := 80)
Definition grade_comparison (g₁ g₂ : grade) : comparison
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
```

여러분의 `grade_comparison` 함수를 올바르게 정의하고 나면 다음 "단위 테스트"를 통과해야 합니다.

```coq (links := 81)
Example test_grade_comparison1 :
  (grade_comparison (Grade A Minus) (Grade B Plus)) = Gt.
(* 여기를 채우세요 *) Admitted.

Example test_grade_comparison2 :
  (grade_comparison (Grade A Minus) (Grade A Plus)) = Lt.
(* 여기를 채우세요 *) Admitted.

Example test_grade_comparison3 :
  (grade_comparison (Grade F Plus) (Grade F Plus)) = Eq.
(* 여기를 채우세요 *) Admitted.

Example test_grade_comparison4 :
  (grade_comparison (Grade B Minus) (Grade C Plus)) = Gt.
(* 여기를 채우세요 *) Admitted.
☐
```

이제 성적의 정의와 성적끼리 비교하는 방법이 생겼으니, 지각 감점 함수를 구현해 봅시다.

먼저 성적의 `letter` 부분을 낮춘다는 것이 무슨 뜻인지 정의합니다. `F`는 이미 가능한 가장 낮은 성적이므로 그대로 둡니다.

```coq (links := 82)
Definition lower_letter (l : letter) : letter :=
  match l with
  | A ⇒ B
  | B ⇒ C
  | C ⇒ D
  | D ⇒ F
  | F ⇒ F  (* F보다 낮아질 수는 없다! *)
  end.
```

우리의 형식화는 이미 채점 정책의 몇몇 예외적인 경우를 이해하는 데 도움을 줄 수 있습니다. 예를 들어 `lower_letter` 함수를 쓰면 그 결과가 실제로 더 낮아지리라고 기대할 수 있으며, 다음 정리가 바로 그렇게 주장합니다. 하지만 이 정리는 증명할 수 없습니다! (왜 그런지 보이나요?)

```coq (links := 83)
Theorem lower_letter_lowers: ∀ (l : letter),
  letter_comparison (lower_letter l) l = Lt.
Proof.
  intros l.
  destruct l.
  - simpl. reflexivity.
  - simpl. reflexivity.
  - simpl. reflexivity.
  - simpl. reflexivity.
  - simpl. (* 여기서 막힌다. *)
Abort.
```

물론 문제는 `F`를 낮추는 "경계 경우"와 관련이 있으며, 다음과 같이 확인할 수 있습니다.

```coq (links := 84)
Theorem lower_letter_F_is_F:
  lower_letter F = F.
Proof.
  simpl. reflexivity.
Qed.
```

이 통찰을 바탕으로, 실제로 증명할 수 있는 더 나은 버전의 문자 낮추기 정리를 진술할 수 있습니다. 이 버전에서 `F`에 관한 가설은 `F`가 `l`보다 엄격하게 작다고 말하므로, 위의 문제가 되는 경우를 배제합니다. 다시 말해 `l`이 `F`보다 크기만 하면 `l`은 낮아집니다.

### 연습문제: 별 2개, 표준 (lower\_letter\_lowers)
%%%
tag := "Basics-lab55"
number := false
%%%

다음 정리를 증명하세요.

```coq (links := 85)
Theorem lower_letter_lowers:
  ∀ (l : letter),
    letter_comparison F l = Lt →
    letter_comparison (lower_letter l) l = Lt.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준 (lower\_grade)
%%%
tag := "Basics-lab56"
number := false
%%%

이제 `lower_letter` 정의를 보조 함수로 써서 성적을 한 단계 낮춘다는 것이 무슨 뜻인지 정의할 수 있습니다. 성적 `g`를 한 단계 낮은 성적으로 보내도록 아래 정의를 완성하세요(단, 이미 `Grade` `F` `Minus`라면 바뀌지 않고 그대로 남아야 합니다). 올바르게 구현하고 나면 이어지는 "단위 테스트" 예제들은 자명하게 성립해야 합니다.

힌트: 성질을 증명하기 쉬운 간결한 정의로 만들려면 아마 중첩된 패턴 매칭을 쓰고 싶을 것입니다. 바깥쪽 match는 성적의 구체적인 문자 부분에 대해 매칭하지 말고 수식어만 고려해야 합니다. 모든 경우를 나열하려는 시도는 절대 _하지_ 마세요.

우리의 해답은 전부 합쳐 10줄이 채 되지 않습니다.

```coq (links := 86)
Definition lower_grade (g : grade) : grade
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Example lower_grade_A_Plus :
  lower_grade (Grade A Plus) = (Grade A Natural).
Proof.
(* 여기를 채우세요 *) Admitted.

Example lower_grade_A_Natural :
  lower_grade (Grade A Natural) = (Grade A Minus).
Proof.
(* 여기를 채우세요 *) Admitted.

Example lower_grade_A_Minus :
  lower_grade (Grade A Minus) = (Grade B Plus).
Proof.
(* 여기를 채우세요 *) Admitted.

Example lower_grade_B_Plus :
  lower_grade (Grade B Plus) = (Grade B Natural).
Proof.
(* 여기를 채우세요 *) Admitted.

Example lower_grade_F_Natural :
  lower_grade (Grade F Natural) = (Grade F Minus).
Proof.
(* 여기를 채우세요 *) Admitted.

Example lower_grade_twice :
  lower_grade (lower_grade (Grade B Minus)) = (Grade C Natural).
Proof.
(* 여기를 채우세요 *) Admitted.

Example lower_grade_thrice :
  lower_grade (lower_grade (lower_grade (Grade B Minus))) = (Grade C Minus).
Proof.
(* 여기를 채우세요 *) Admitted.
```

Rocq은 `Example`과 `Theorem`을 구별하지 않습니다. 다음을 `Theorem`으로 진술하는 것은 아래의 증명들에서 이것을 쓸 것이라는 힌트를 주기 위해서일 뿐입니다.

```coq (links := 87)
Theorem lower_grade_F_Minus : lower_grade (Grade F Minus) = (Grade F Minus).
Proof.
(* 여기를 채우세요 *) Admitted.

(* GRADE_THEOREM 0.25: lower_grade_A_Plus *)
(* GRADE_THEOREM 0.25: lower_grade_A_Natural *)
(* GRADE_THEOREM 0.25: lower_grade_A_Minus *)
(* GRADE_THEOREM 0.25: lower_grade_B_Plus *)
(* GRADE_THEOREM 0.25: lower_grade_F_Natural *)
(* GRADE_THEOREM 0.25: lower_grade_twice *)
(* GRADE_THEOREM 0.25: lower_grade_thrice *)
(* GRADE_THEOREM 0.25: lower_grade_F_Minus *)
☐
```

### 연습문제: 별 3개, 표준 (lower\_grade\_lowers)
%%%
tag := "Basics-lab57"
number := false
%%%

성적이 F-보다 높은 상태에서 시작하기만 하면 `lower_grade`가 정말로 성적을 낮춘다는 다음 정리를 증명하세요. 늘 그렇듯이 눈에 보이는 것을 모조리 destruct하는 것은 좋은 생각이 _아닙니다_. `destruct`를 재작성과 함께 신중하게 쓰는 것이 더 나은 전략입니다.

힌트: 여러분의 `grade_comparison` 함수를 제안한 대로 정의했다면, 한 경우에서만 `letter`를 destruct하면 됩니다. `F`인 경우에는 아마 `lower_grade_F_Minus`가 도움이 될 것입니다.

```coq (links := 88)
Theorem lower_grade_lowers :
  ∀ (g : grade),
    grade_comparison (Grade F Minus) g = Lt →
    grade_comparison (lower_grade g) g = Lt.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

성적을 한 단계 낮추는 함수를 구현하고 테스트했으니, 이제 구체적인 지각 일수 정책을 구현할 수 있습니다. 지각 일수 `late_days`가 주어지면 `apply_late_policy` 함수는 처음 성적 `g`로부터 최종 성적을 계산합니다.

이 함수는 다음 정책을 코드로 나타냅니다.

```
      지각 일수       감점
         0 - 8        감점 없음
         9 - 16       성적을 한 단계 낮춤 (A+ => A, A => A-, A- => B+ 등)
        17 - 20       성적을 두 단계 낮춤
          >= 21       성적을 세 단계(문자 등급 하나 전체) 낮춤
```

```coq (links := 89)
Definition apply_late_policy (late_days : nat) (g : grade) : grade :=
  if late_days <? 9 then g
  else if late_days <? 17 then lower_grade g
  else if late_days <? 21 then lower_grade (lower_grade g)
  else lower_grade (lower_grade (lower_grade g)).
```

때로는 증명을 진척시키기 위해 정의를 "펼칠" 수 있어야 유용합니다. 곧 이것을 훨씬 간단하게 자동으로 하는 방법을 보겠지만, 지금은 `apply_late_policy` 같은 정의를 사용한 것이 그 정의의 우변과 같다는 것을 reflexivity만으로 쉽게 증명할 수 있습니다.

이 결과는 `rewrite`를 써서 정의의 내부를 드러낼 수 있게 해 주므로 유용합니다.

```coq (links := 90)
Theorem apply_late_policy_unfold :
  ∀ (late_days : nat) (g : grade),
    (apply_late_policy late_days g)
    =
    (if late_days <? 9 then g  else
       if late_days <? 17 then lower_grade g
       else if late_days <? 21 then lower_grade (lower_grade g)
            else lower_grade (lower_grade (lower_grade g))).
Proof.
  intros. reflexivity.
Qed.
```

이제 이 정책에 관한 성질 몇 가지를 증명해 봅시다.

다음 정리는 학생이 학기 내내 쌓은 지각 일수가 8일을 넘지 않으면 성적에 영향이 없다고 말합니다. 증명은 쉽습니다. `apply_late_policy_unfold`를 쓰고 나면 가설을 써서 재작성할 수 있습니다.

### 연습문제: 별 2개, 표준 (no\_penalty\_for\_mostly\_on\_time)
%%%
tag := "Basics-lab58"
number := false
%%%

```coq (links := 91)
Theorem no_penalty_for_mostly_on_time :
  ∀ (late_days : nat) (g : grade),
    (late_days <? 9 = true) →
    apply_late_policy late_days g = g.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

다음 정리는 학생의 지각 일수가 9일에서 16일 사이이면 최종 성적이 한 단계 낮아진다고 말합니다.

### 연습문제: 별 2개, 표준 (graded\_lowered\_once)
%%%
tag := "Basics-lab59"
number := false
%%%

```coq (links := 92)
Theorem grade_lowered_once :
  ∀ (late_days : nat) (g : grade),
    (late_days <? 9 = false) →
    (late_days <? 17 = true) →
    (apply_late_policy late_days g) = (lower_grade g).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 93)
End LateDays.
```

## 이진수
%%%
tag := "Basics-lab60"
number := false
%%%

### 연습문제: 별 3개, 표준 (binary)
%%%
tag := "Basics-lab61"
number := false
%%%

이진수를 (0과 1을 나타내는) 생성자 `B₀`과 `B₁`이 나열되다가 `Z`로 끝나는 것으로 다루면, 자연수의 일진 표현을 더 효율적인 이진 표현으로 일반화할 수 있습니다. 비교하자면 일진 표현에서 수는 `S` 생성자가 나열되다가 `O`로 끝나는 것입니다.

예를 들면 다음과 같습니다.

```
        십진                    이진                           일진
           0                       Z                              O
           1                    B1 Z                            S O
           2                B0 (B1 Z)                        S (S O)
           3                B1 (B1 Z)                     S (S (S O))
           4            B0 (B0 (B1 Z))                 S (S (S (S O)))
           5            B1 (B0 (B1 Z))              S (S (S (S (S O))))
           6            B0 (B1 (B1 Z))           S (S (S (S (S (S O)))))
           7            B1 (B1 (B1 Z))        S (S (S (S (S (S (S O))))))
           8        B0 (B0 (B0 (B1 Z)))    S (S (S (S (S (S (S (S O)))))))
```

낮은 자리 비트가 왼쪽에, 높은 자리 비트가 오른쪽에 온다는 점에 유의하세요. 이진수를 보통 적는 방식과는 반대입니다. 이렇게 하면 이진수를 다루기가 더 쉬워집니다.

(이해도 확인: `B₀` `Z`는 어떤 일진수를 나타낼까요?)

```coq (links := 94)
Inductive bin : Type :=
  | Z
  | B₀ (n : bin)
  | B₁ (n : bin).
```

아래에 있는 이진수 증가 함수 `incr`와 이진수를 일진수로 변환하는 함수 `bin_to_nat`의 정의를 완성하세요.

```coq (links := 95)
Fixpoint incr (m:bin) : bin
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Fixpoint bin_to_nat (m:bin) : nat
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
```

증가 함수와 이진-일진 변환 함수를 올바르게 정의하고 나면 다음 "단위 테스트"를 통과해야 합니다. 물론 단위 테스트가 함수의 정확성을 완전히 입증하지는 못합니다! 이 생각은 다음 장 끝에서 다시 다루겠습니다.

```coq (links := 96)
Example test_bin_incr1 : (incr (B₁ Z)) = B₀ (B₁ Z).
(* 여기를 채우세요 *) Admitted.

Example test_bin_incr2 : (incr (B₀ (B₁ Z))) = B₁ (B₁ Z).
(* 여기를 채우세요 *) Admitted.

Example test_bin_incr3 : (incr (B₁ (B₁ Z))) = B₀ (B₀ (B₁ Z)).
(* 여기를 채우세요 *) Admitted.

Example test_bin_incr4 : bin_to_nat (B₀ (B₁ Z)) = 2.
(* 여기를 채우세요 *) Admitted.

Example test_bin_incr5 :
        bin_to_nat (incr (B₁ Z)) = 1 + bin_to_nat (B₁ Z).
(* 여기를 채우세요 *) Admitted.

Example test_bin_incr6 :
        bin_to_nat (incr (incr (B₁ Z))) = 2 + bin_to_nat (B₁ Z).
(* 여기를 채우세요 *) Admitted.

Example test_bin_incr7 : bin_to_nat (B₀ (B₀ (B₀ (B₁ Z)))) = 8.
(* 여기를 채우세요 *) Admitted.
☐
```

# 선택 사항: 해답 테스트하기
%%%
tag := "Basics-lab62"
file := "Optional-Testing-Your-Solutions"
number := false
%%%

SF의 각 장에는 필수 연습문제를 풀었는지 검사하는 스크립트가 담긴 테스트 파일이 딸려 있습니다. SF를 수업의 일부로 사용한다면 강의자가 아마 이 테스트 파일을 실행해서 여러분의 해답을 자동 채점할 것입니다. 원한다면 여러분도 이 테스트 파일을 써서 빠뜨린 것이 없는지 확인할 수 있습니다.

중요: 이 단계는 _선택 사항_입니다. 선택이 아닌 연습문제를 모두 풀었고 Rocq이 여러분의 답을 받아들인다면, 그것만으로도 이미 잘 해냈다는 뜻입니다.

이 장의 테스트 파일은 `BasicsTest.v`입니다. 실행하려면 먼저 `Basics.v`를 디스크에 저장했는지 확인하세요. 그다음 `rocq` `compile` `-Q` `.` `LF` `Basics.v`를 실행한 뒤 `rocq` `compile` `-Q` `.` `LF` `BasicsTest.v`를 실행하세요. make가 설치되어 있다면 `make` `BasicsTest.vo`를 실행해도 됩니다. (반드시 `-Q` `.` `LF` 한 줄만 들어 있는 `_CoqProject`라는 파일이 함께 있는 디렉터리에서 실행하세요.)

실수로 연습문제를 지웠거나 이름을 바꿨다면 `make` `BasicsTest.vo`는 빠진 연습문제의 이름을 알려 주는 오류를 내며 실패합니다. 그렇지 않다면 유용한 출력을 잔뜩 얻게 됩니다.

* 첫째로 `Basics.v` 자체가 만들어 내는 출력이 모두 나옵니다.

* 둘째로 각 필수 연습문제마다 배점(별의 개수, 또는 연습문제가 여러 부분으로 나뉘어 있다면 그 일부), 타입이 올바른지(ok), 그리고 그 해답이 어떤 가정에 의존하는지를 알려 주는 보고가 나옵니다.

  _타입_이 `ok`가 아니라면 엉뚱한 것을 증명했다는 뜻입니다. 십중팔구 증명하는 도중에 실수로 정리의 진술을 바꾼 것입니다. 이 경우 자동 채점기는 점수를 전혀 주지 않으니 반드시 정리를 바로잡으세요.

  _가정_은 여러분의 해답이 의존하는, 증명되지 않은 정리들입니다. "Closed under the global context"는 "없음"을 멋지게 표현한 말로, 연습문제를 풀었다는 뜻입니다. (만세!) 반면 공리 목록이 나온다면 연습문제를 완전히 풀지 못했다는 뜻입니다. (하지만 아래의 "Allowed Axioms"에 관한 설명을 보세요.) 연습문제 이름 자체가 목록에 있다면 그 연습문제를 풀지 않았다는 뜻으로, 아마 `Admitted`로 남겨 두었을 것입니다.

* 셋째로 과제의 표준 버전과 고급 버전에서 받을 수 있는 최대 점수가 나옵니다. 이 점수는 선택이 아닌 연습문제의 별 개수를 바탕으로 합니다. (이 파일에는 고급 연습문제가 없습니다.)

* 넷째로 "Allowed Axioms"(허용된 공리) 목록이 나옵니다. 이것은 Rocq 논리의 기본 공리 외에 여러분의 해답이 의존해도 되는, 증명되지 않은 정리들입니다. 이 장에서는 아마 `functional_extensionality`에 관한 내용을 보게 될 텐데, 그것이 무슨 뜻인지는 뒤의 장에서 다루겠습니다.

* 마지막으로 각 연습문제를 풀었는지에 대한 요약이 나옵니다. 이 요약에는 타입이 ok인지(즉, 실수로 정리의 진술을 바꾸지 않았는지)라는 중요한 정보가 들어 있지 않다는 점에 유의하세요. 그 정보는 위쪽에서 확인해야 합니다.

수동으로 채점하는 연습문제도 출력에 나타납니다. 하지만 사람이 채점해야 하므로 테스트 스크립트는 이런 연습문제에 대해 많은 것을 알려 주지 못합니다.

```coq
(* 2026-08-24 09:55 *)
```

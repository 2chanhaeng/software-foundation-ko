import VersoManual
import SFVerso
import SLF.Basic.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Basic: 분리 논리의 기초 증명" =>
%%%
tag := "Basic"
file := "Basic"
number := false
%%%

```coq (links := 1)
Set Implicit Arguments.
From SLF Require Import LibSepReference.
Import ProgramSyntax DemoPrograms.

Implicit Types n m : int.
Implicit Types p q : loc.
```

# 첫맛 보기
%%%
tag := "Basic-lab13"
file := "A-First-Taste"
number := false
%%%

이 장에서는 분리 논리의 기본 기능을 예제를 통해 개괄합니다. 예제 프로그램의 명세와 검증에는 분리 논리 프레임워크를 사용하는데, 이 프레임워크를 만드는 방법은 이 과정 전체에 걸쳐 설명합니다.

## 프로그램 파싱
%%%
tag := "Basic-lab14"
number := false
%%%

우리가 다룰 프로그램은 Rocq 안에서 작성하며, OCaml 코드와 거의 비슷하게 읽히는 코드를 쓸 수 있게 해 주는 "사용자 정의 문법"을 사용합니다. 예를 들어, 정수를 저장하는 가변 셀의 내용을 1 증가시키는 함수 `incr`를 생각해 봅시다. OCaml 구문으로는 이 함수를 다음과 같이 정의할 수 있습니다.

```ocaml
let incr =
  fun p →
    let n = !p in
    let m = n + 1 in
    p := m
```

Rocq에서는 이에 대응하는 프로그램을 아래와 같이 기술합니다. 여기서 정의하는 함수의 이름은 `incr`이고, 타입은 `val`입니다. 이 타입은 프레임워크가 정의합니다. 모든 변수 이름 앞에 따옴표 기호가 붙어 있음을 눈여겨보세요. 이렇게 표기하면 프로그램 변수와 Rocq 상수가 서로 충돌하지 않습니다.

```coq (links := 2)
Definition incr : val :=
  <{ fun 'p ⇒
       let 'n = !'p in
       let 'm = 'n + 1 in
       'p := 'm }>.
```

이 사용자 정의 구문으로 프로그램을 작성하는 법을 배울 필요는 없습니다. 이 과정에서 다루는 모든 프로그램의 소스 코드가 제공되기 때문입니다.

프레임워크의 구현과 프로그램에 대한 추론을 단순하게 하기 위해, 이 과정 전체에서 프로그램이 "A-정규형(A-normal form)"으로 작성되어 있다고 가정합니다. 즉, 모든 중간 식에는 let 바인딩으로 이름을 붙여야 합니다.

## 증가 함수의 명세
%%%
tag := "Basic-lab15"
number := false
%%%

`incr` `p`의 명세는 "분리 논리 삼중쌍", 즉 `triple` `t` `H` `Q` 꼴의 술어로 표현합니다. 여기서 항 `t`는 함수 `incr`를 인자 `p`에 적용한 것에 해당합니다. 프로그램을 파싱하는 사용자 정의 구문을 쓰면 이 적용을 `<{` `incr` `p` `}>` 꼴로 적을 수 있습니다.

구성 요소 `H`와 `Q`는 각각 사전 조건과 사후 조건에 해당하며, 이에 대해서는 바로 다음에 설명합니다. 읽기 쉽도록 사전 조건과 사후 조건을 각각 별도의 줄에 쓰는 관례를 따릅니다.

```coq (links := 3)
Lemma triple_incr : ∀ (p:loc) (n:int),
  triple <{ incr p }>
    (p ~~> n)
    (fun _ ⇒ (p ~~> (n+1))).
```

위 명세에서 `p`는 "위치", 즉 증가 함수에 인자로 주어진 참조 셀의 메모리 주소를 나타냅니다. 프레임워크에서 위치의 타입은 `loc`입니다.

사전 조건은 `p` `~~>` `n`이라고 씁니다. 이 분리 논리 술어는 위치 `p`의 내용이 값 `n`인 메모리 상태를 기술합니다. 지금 예제에서 `n`은 정수 값을 나타냅니다.

연산 `incr` `p`의 동작은 위치 `p`에 있는 셀의 내용을 1 증가시켜, 그 내용을 `n+1`로 갱신하는 방식으로 메모리 상태를 갱신하는 것입니다. 따라서 증가 연산을 수행한 뒤의 메모리 상태는 술어 `p` `~~>` `(n+1)`로 기술됩니다.

`incr` `p`가 반환하는 결과 값은 유닛 값으로, 아무런 유용한 정보도 담고 있지 않습니다. `incr`의 명세에서 사후 조건은 `fun` `_` `⇒` `...` 꼴인데, 이는 유닛 결과 값에 이름을 붙일 필요가 없음을 나타냅니다.

명세의 일반적인 모양은 다음과 같은 틀을 따릅니다.

* 함수의 인자에 대한 양화. 여기서는 변수 `p`입니다.

* 입력 상태를 기술하는 데 쓰이는 "유령 변수(ghost variable)"에 대한 양화. 여기서는 변수 `n`입니다.

* 술어 `triple`을 함수 적용 `incr` `p`에 적용한 것. 여기서 이 함수 적용은 삼중쌍이 명세하는 대상인 항입니다.

* 입력 상태를 기술하는 사전 조건. 여기서는 술어 `p` `~~>` `n`입니다.

* 출력 값과 출력 상태를 함께 기술하는 사후 조건. 일반적인 모양은 `fun` `r` `⇒` `H'`이며, 여기서 `r`은 결과에 붙인 이름이고 `H'`은 최종 상태를 기술합니다. 이 예에서 `r`은 그냥 밑줄 기호이고, 최종 상태는 `p` `~~>` `(n+1)`로 기술됩니다.

`p` `~~>` `(n+1)`이라고 쓸 때 `n+1`을 괄호로 감싸야 한다는 점에 유의하세요. 그렇지 않으면 `p` `~~>` `n+1`이 `(p` `~~>` `n)` `+` `1`로 파싱되기 때문입니다.

## 증가 함수의 검증
%%%
tag := "Basic-lab16"
number := false
%%%

다음 단계는 함수 `incr`의 동작을 명세하는 명세 보조정리 `triple_incr`를 증명하는 것입니다. 증명에는 프레임워크가 제공하는 택틱들을 사용하는데, 이름이 모두 글자 "x"로 시작하기 때문에 이들을 통틀어 "x-택틱"이라고 부릅니다. 이 택틱에는 증명을 시작하는 `xwp`, 함수 호출에 대해 추론하는 `xapp`, 그리고 상태에 대한 한 기술이 다른 기술을 함축함을 증명하는 `xsimpl` 등이 있습니다.

```coq
Proof.
```

`xwp`로 검증 증명을 시작합니다.

```coq
  xwp.
```

증명 의무(proof obligation)는 `PRE` `H` `CODE` `F` `POST` `Q` 꼴의 사용자 정의 표기법으로 표시됩니다. `CODE` 부분에서 `incr`의 본문을 어느 정도 알아볼 수 있을 것입니다. 실제로 역따옴표를 무시하고 `v`를 `n`으로, `v₀`을 `m`으로 알파 이름 바꾸기를 하면, `CODE` 부분은 다음과 같이 읽힙니다.

```coq
<[ Let n := App val_get p in
   Let m := App val_add n 1 in
   App val_set p ) ]>
```

이는 원래의 소스 코드와 꽤 비슷하지만, 특별한 구문으로 표시되어 있습니다. 이 구문의 의미는 {ref "WPgen"}[WPgen] 장에서 설명합니다.

증명의 나머지 부분은 본질적으로 코드를 기호 실행하는 것입니다. 각 단계에서 증명 의무 전체를 읽으려 하지 말고, `PRE` 부분이 기술하는 현재 상태(여기서는 `p` `~~>` `n`)와, 다음에 추론할 연산에 해당하는 `CODE` 부분의 첫 줄만 보면 됩니다. 여기에 등장하는 각 연산은 모두 택틱 `xapp`으로 처리합니다.

먼저, `p`를 읽는 연산 `!p`에 대해 추론합니다. 이 읽기 연산은 값 `n`을 반환합니다.

```coq
  xapp.
```

두 번째로, 덧셈 연산 `n+1`에 대해 추론합니다.

```coq
  xapp.
```

세 번째로, 갱신 연산 `p` `:=` `n+1`에 대해 추론하며, 그 결과 상태가 `p` `~~>` `(n+1)`로 갱신됩니다.

```coq
  xapp.
```

이 단계에서 증명 의무는 `H₁` `==>` `H₂` 꼴이 됩니다. 이는 최종 상태가 사후 조건에서 주장하는 것과 일치하는지 확인하라는 뜻입니다. 이 증명 의무는 택틱 `xsimpl`로 해소합니다.

```coq
  xsimpl.
Qed.
```

이로써 증가 함수에 대한 형식적 명세를 확립하는 보조정리 `triple_incr`의 검증이 끝났습니다. 다른 함수로 넘어가기 전에, 아래의 명령을 사용해 보조정리 `triple_incr`를 `triple`이라는 힌트 데이터베이스에 추가합니다. 나중에 `incr`에 대한 호출이 들어 있는 함수를 검증할 때, `xapp` 택틱이 보조정리 `triple_incr`를 자동으로 호출할 수 있게 됩니다.

```coq
#[global] Hint Resolve triple_incr : triple.
```

명세에서 구문상의 잡음을 최소화하기 위해, Rocq의 강제 변환 메커니즘이 제공하는 고급 기능을 활용합니다. 구체적으로, 명세를 `triple` `<{` `incr` `p` `}>` `...` 꼴로 쓰는 대신 `triple` `(incr` `p)` `...` 꼴로, 즉 괄호만 써서 적습니다. {ref "Rules"}[Rules] 장에서 더 자세히 설명할 강제 변환 메커니즘 덕분에, Rocq는 "프로그램 값" `incr`가 인자 `p`에 적용된 것을 보면 이를 자동으로 `incr`를 `p`에 대해 부르는 "프로그램 함수 호출"로 해석합니다. 따라서 증가 함수의 명세는 다음과 같이 쓸 수 있습니다.

```coq (links := 4)
Lemma triple_incr' : ∀ (p:loc) (n:int),
  triple (incr p)
    (p ~~> n)
    (fun _ ⇒ (p ~~> (n+1))).
Proof.
  (* 여기서 강제 변환을 보려면 Set Printing Coercions를 사용하세요. *)
  xwp. xapp. xapp. xapp. xsimpl.
Qed.
```

암묵적인 강제 변환이 있으면 때때로 조금 헷갈릴 수도 있지만, 강제 변환 덕분에 명세가 훨씬 더 읽기 쉬워지므로 이를 활용하지 않는 것은 아까운 일입니다.

독자 여러분은 `PRE` `H` `CODE` `F` `POST` `Q` 표기법이 무엇을 뜻하는지, 그리고 x-택틱이 무슨 일을 하는지 궁금할 것입니다. 모든 것은 과정을 진행하면서 설명할 것입니다. 이 장과 다음 장에서는 그런 설명을 미루고, 분리 논리의 기능을 둘러보며 x-택틱을 사용해 프로그램을 검증하는 방법을 보여 주는 데 집중합니다.

## 반환값이 있는 함수
%%%
tag := "Basic-lab17"
number := false
%%%

두 번째 예제로, 간단한 산술 계산을 수행하는 함수를 명세해 봅시다. 아래에 코드가 나와 있는 이 함수는 (`Z`에 속하는) 정수 인자 `n`을 받습니다. 이 함수는 `a`를 `n+1`로 평가하고, 이어서 `b`를 `n-1`로 평가한 뒤, 마지막으로 합 `a+b`를 반환합니다. 따라서 이 함수는 언제나 `2*n`을 반환합니다.

```coq (links := 5)
Definition example_let : val :=
  <{ fun 'n ⇒
      let 'a = 'n + 1 in
      let 'b = 'n - 1 in
      'a + 'b }>.
```

명세는 `triple` `(example_let` `n)` `H` `(fun` `r` `⇒` `H')` 꼴이며, 여기서 `val` 타입인 `r`은 출력 값을 나타냅니다.

사전 조건 `H`는 입력 상태에 대해 가정해야 하는 것을 기술합니다. 이 함수의 경우에는 아무것도 가정할 필요가 없으므로, 빈 사전 조건을 나타내는 `\[]`를 씁니다. 함수 `example_let`을 호출하기 전에 프로그램이 데이터를 할당해 두었을 수도 있지만, 이 함수는 그렇게 미리 할당된 데이터에 어떤 식으로도 간섭하지 않습니다.

사후 조건은 함수가 만들어 내는 것을 기술합니다. 더 정확히 말하면, 사후 조건은 함수가 반환하는 출력과, 함수가 할당하거나 접근하거나 갱신한 메모리상의 데이터를 함께 명세합니다. 함수 `example_let`은 메모리와 상호작용하지 않으므로, 사후 조건을 빈 술어 `\[]`로 기술할 수도 있을 것입니다.

하지만 사후 조건으로 그냥 `fun` `(r:val)` `⇒` `\[]`이라고 쓰면, `example_let` 호출이 만들어 내는 출력 값 `r`에 대해서는 아무것도 말하지 않은 셈이 됩니다. 그 대신 우리는 결과 `r`이 `2*n`과 같다고 명세하고 싶습니다. 이를 위해 사후 조건 `fun` `r` `⇒` `\[r` `=` `2*n]`을 씁니다. 여기서는 `Prop` 타입의 "순수 사실"을 사전 조건과 사후 조건 안에 끼워 넣을 수 있게 해 주는 술어 형식 `\[P]`를 사용합니다.

등식 `r` `=` `2*n`은 실제로는 `r` `=` `val_int` `(2*n)`으로 해석됩니다. 여기서 `val_int`는 정수 값 `2*n`을 프로그래밍 언어에서 그에 대응하는 `val` 타입의 정수 값으로 옮겨 주는 강제 변환입니다. 강제 변환이 무엇인지 모른다면 앞 문장은 그냥 무시해도 됩니다.

```coq (links := 6)
Lemma triple_example_let : ∀ (n:int),
  triple (example_let n)
    \[]
    (fun r ⇒ \[r = 2*n]).
```

증명 스크립트는 앞의 것과 꽤 비슷합니다. `xwp`로 증명을 시작하고, `xapp`으로 기호 실행을 수행하며, `xsimpl`로 함축을 단순화합니다. 마지막으로, 계산된 식 `(n` `+` `1)` `+` `(n` `-` `1)`이 명세된 결과, 즉 `2*n`과 같은지 확인해야 합니다. 이 등식을 증명하기 위해 TLC 라이브러리가 제공하는 택틱 `math`를 호출합니다. 서문에서 이 과정이 향상된 정의와 택틱을 위해 TLC를 활용한다고 했던 것을 떠올려 봅시다. (기술적으로 말하면 `math`는 Rocq의 표준 택틱 `lia`를 감싼 것입니다. TLC는 산술 부등식에 대해 Rocq의 표준 라이브러리와 다른 정의를 사용하기 때문에 이렇게 감싸는 것이 필요합니다.)

```coq
Proof.
  xwp. xapp. xapp. xapp. xsimpl. math.
Qed.
```

### 연습문제: 별 1개, 표준, 특히 유용 (triple\_quadruple)
%%%
tag := "Basic-lab18"
number := false
%%%

정수 `n`을 받아 그 네 배, 즉 값 `4*n`을 반환하는 함수 `quadruple`을 생각해 봅시다.

```coq (links := 7)
Definition quadruple : val :=
  <{ fun 'n ⇒
       let 'm = 'n + 'n in
       'm + 'm }>.
```

함수 `quadruple`이 `4*n`을 반환한다는 것을 표현하도록 이 함수를 명세하고 검증하세요. 앞의 증명의 모양을 따르면 됩니다.

```coq
(* 여기를 채우세요 *)
☐
```

### 연습문제: 별 2개, 표준, 특히 유용 (triple\_inplace\_double)
%%%
tag := "Basic-lab19"
number := false
%%%

정수에 대한 참조를 받아 그 내용을 읽은 뒤, 내용을 원래 값의 두 배로 갱신하는 함수 `inplace_double`을 생각해 봅시다.

```coq (links := 8)
Definition inplace_double : val :=
  <{ fun 'p ⇒
       let 'n = !'p in
       let 'm = 'n + 'n in
       'p := 'm }>.
```

첫 번째 예제인 `triple_incr`의 모양을 따라 함수 `inplace_double`을 명세하고 검증하세요.

```coq
(* 여기를 채우세요 *)
☐
```

지금부터는 증명을 시작할 때 그냥 `Proof`라고 쓰는 대신 `Proof` `using` 명령을 사용합니다. `Proof` `using.`이라고 쓰면, 보조정리의 증명이 보조정리의 진술을 타입 검사하는 데 관여하는 섹션 변수 외에는 다른 섹션 변수에 의존하지 않는다는 것을 Rocq에게 알려 줍니다. `Proof` `using.`이 있으면 `-vos` 플래그가 주어졌을 때 Rocq가 증명을 병렬로 컴파일할 수 있습니다. 더 자세한 내용은 다음 문서의 "Need for Proof using" 절을 참고하세요. [https://rocq-prover.org/doc/V9.1.0/refman/practical-tools/coq-commands.html](https://rocq-prover.org/doc/V9.1.0/refman/practical-tools/coq-commands.html)

# 분리 논리 연산자
%%%
tag := "Basic-lab20"
file := "Separation-Logic-Operators"
number := false
%%%

## 두 참조의 증가
%%%
tag := "Basic-lab21"
number := false
%%%

두 참조 셀의 주소를 받아 둘 다 1씩 증가시키는 다음 함수를 생각해 봅시다.

```coq (links := 9)
Definition incr_two : val :=
  <{ fun 'p 'q ⇒
       incr 'p;
       incr 'q }>.
```

이 함수의 명세는 `triple` `(incr_two` `p` `q)` `H` `(fun` `_` `⇒` `H')` 꼴이며, 여기서도 밑줄 기호는 유닛 결과 값을 나타냅니다.

사전 조건은 두 참조 셀 `p` `~~>` `n`과 `q` `~~>` `m`을 기술합니다. 두 셀이 서로 다르다는 것을 단언하기 위해, 두 셀의 기술을 연산자 `\*`로 분리합니다. 따라서 사전 조건은 `(p` `~~>` `n)` `\*` `(q` `~~>` `m)`, 또는 간단히 `p` `~~>` `n` `\*` `q` `~~>` `m`입니다. 연산자 `\*`를 분리 논리의 "분리 논리곱(separating conjunction)"이라고 부릅니다. "스타" 연산자라고도 합니다.

사후 조건도 비슷한 방식으로 최종 상태를 `p` `~~>` `(n+1)` `\*` `q` `~~>` `(m+1)`로 기술합니다. 이 술어는 두 참조의 내용이 모두 1만큼 증가했다는 사실을 반영합니다.

따라서 `incr_two`의 명세 삼중쌍은 다음과 같습니다.

```coq (links := 10)
Lemma triple_incr_two : ∀ (p q:loc) (n m:int),
  triple (incr_two p q)
    (p ~~> n \* q ~~> m)
    (fun _ ⇒ p ~~> (n+1) \* q ~~> (m+1)).
Proof using.
  xwp. xapp. xapp. xsimpl.
Qed.
```

함수 `incr_two`는 이 장의 뒷부분에서 사용할 것이므로, 명세 `triple_incr_two`를 `triple` 데이터베이스에 등록해 둡니다.

```coq
#[global] Hint Resolve triple_incr_two : triple.
```

`p` `~~>` `n`, `\[]`, `H₁` `\*` `H₂` 같은 분리 논리 식은 "힙", 즉 메모리 상태에 대한 술어에 해당하므로 "힙 술어"라고 부릅니다.

## 별칭 인자
%%%
tag := "Basic-lab22"
number := false
%%%

명세 `triple_incr_two`는 주어진 두 인자가 서로 다른 참조 셀에 해당할 때_만_ 함수 `incr_two` 호출의 동작을 기술합니다. `incr_two` `p` `p` 꼴의 호출에 대해서는 아무것도 말하지 않습니다. 실제로 분리 논리에서는 `p` `~~>` `n`으로 기술된 상태를 `p` `~~>` `n` `\*` `p` `~~>` `n`으로 기술된 상태와 맞출 수 없습니다. 스타 연산자는 피연산자들이 서로소인 상태 조각에 해당할 것을 요구하기 때문입니다.

그런데도 `triple_incr_two`를 이용해 `incr_two` `p` `p` 꼴의 호출, 즉 인자가 서로 별칭(aliased)인 호출에 대해 추론하려 하면 어떻게 될까요? 실제로 그런 호출을 실행하는 연산 `aliased_call` `p`를 살펴보며 알아봅시다.

```coq (links := 11)
Definition aliased_call : val :=
  <{ fun 'p ⇒
       incr_two 'p 'p }>.
```

`aliased_call` `p`를 호출하면 `p`의 내용이 `2`만큼 증가합니다. 이 성질은 다음과 같이 명세할 수 있습니다.

```coq (links := 12)
Lemma triple_aliased_call : ∀ (p:loc) (n:int),
  triple (aliased_call p)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n+2)).
```

증명을 시도하면 막히게 됩니다. 택틱 `xapp`은 `\[]` `==>` `(p` `~~>` `?m)` `\*` `_` 꼴의 증명 의무를 내놓는 것으로 실패를 알립니다. 이 증명 의무는 빈 힙 술어 상태로부터, 어떤 정수 내용 `?m`을 담고 위치 `p`에 있는 참조를 기술하는 힙 술어 `p` `~~>` `?m`을 추출할 수 있음을 보이라고 요구합니다.

```coq
Proof using.
  xwp. xapp.
Abort.
```

한편으로, `q` `=` `p`일 때 명세 `triple_incr_two`의 사전 조건은 `p` `~~>` `?n` `\*` `p` `~~>` `?m`을 제공할 것을 요구합니다. 다른 한편으로, 현재 상태는 `p` `~~>` `n`으로 기술됩니다. 이 둘을 맞추려 할 때, 내부 단순화 택틱 `xsimpl`은 두 식에서 `p` `~~>` `n`을 하나씩 소거할 수는 있지만, 그러고 나면 빈 힙 술어 `\[]`를 `(p` `~~>` `?m)`과 맞추는 일이 남습니다. 여기서 문제는 명세 `triple_incr_two`가 "별칭이 아닌" 참조의 경우에 특화되어 있다는 점입니다.

한 가지 방법은 별칭 인자의 경우를 다루는 함수 `incr_two`의 대안 명세를 진술하고 증명하는 것입니다. 이 대안 명세의 사전 조건은 참조 하나, `p` `~~>` `n`만을 언급합니다. 사후 조건은 그 참조의 내용이 2만큼 증가했다고 단언합니다. 이 대안 명세는 다음과 같이 진술하고 증명합니다.

```coq (links := 13)
Lemma triple_incr_two_aliased : ∀ (p:loc) (n:int),
  triple (incr_two p p)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n+2)).
Proof using.
  xwp. xapp. xapp. xsimpl. math.
Qed.
```

`incr_two`의 대안 명세를 활용하면 함수 `aliased_call`의 명세를 증명할 수 있습니다. 택틱 `xapp`이 `incr_two`에 대해 등록된 보조정리 `triple_incr_two`가 아니라 보조정리 `triple_incr_two_aliased`를 호출해야 한다는 것을 알려 주기 위해, `xapp` `triple_incr_two_aliased`라고 써서 그 보조정리를 `xapp`에 명시적 인자로 넘겨줍니다.

```coq (links := 14)
Lemma triple_aliased_call : ∀ (p:loc) (n:int),
  triple (aliased_call p)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n+2)).
Proof using.
  xwp. xapp triple_incr_two_aliased. xsimpl.
Qed.
```

한 걸음 물러서서 보면, 인자가 별칭인지 아닌지에 따라 같은 함수에 대해 서로 다른 명세가 두 개나 필요하다는 것이 다소 실망스러울 수도 있습니다. 분리 논리에는 하나의 명세로 두 경우를 모두 다룰 수 있게 해 주는 고급 기능들이 있습니다. 하지만 이렇게 간단한 함수라면 두 명세를 따로 진술하고 증명하는 것이 가장 쉽습니다.

## 참조 두 개를 받아 하나만 증가시키는 함수
%%%
tag := "Basic-lab23"
number := false
%%%

두 참조 셀의 주소를 받아 첫 번째 것만 1 증가시키는 다음 함수를 생각해 봅시다. 이 함수에서 흥미로운 점은 바로 두 번째 인자로는 아무것도 하지 않는다는 사실입니다.

```coq (links := 15)
Definition incr_first : val :=
  <{ fun 'p 'q ⇒
       incr 'p }>.
```

이 함수는 입력 상태를 `p` `~~>` `n` `\*` `q` `~~>` `m`으로, 출력 상태를 `p` `~~>` `(n+1)` `\*` `q` `~~>` `m`으로 기술하여 명세할 수 있습니다. 형식적으로는 다음과 같습니다.

```coq (links := 16)
Lemma triple_incr_first : ∀ (p q:loc) (n m:int),
  triple (incr_first p q)
    (p ~~> n \* q ~~> m)
    (fun _ ⇒ p ~~> (n+1) \* q ~~> m).
Proof using.
  xwp. xapp. xsimpl.
Qed.
```

두 번째 참조는 함수 실행에서 아무런 역할도 하지 않습니다. 따라서 첫 번째 참조만 언급하는 명세를 생각해도 똑같이 좋을 것입니다.

```coq (links := 17)
Lemma triple_incr_first' : ∀ (p q:loc) (n:int),
  triple (incr_first p q)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n+1)).
Proof using.
  xwp. xapp. xsimpl.
Qed.
```

흥미롭게도, 두 참조를 모두 언급하는 명세 `triple_incr_first`는 첫 번째 참조만 언급하는 명세 `triple_incr_first'`로부터 유도할 수 있습니다. 이 함의를 증명하려면 택틱 `xapp`을 인자 `triple_incr_first'`과 함께 호출하기만 하면 됩니다.

```coq (links := 18)
Lemma triple_incr_first_derived : ∀ (p q:loc) (n m:int),
  triple (incr_first p q)
    (p ~~> n \* q ~~> m)
    (fun _ ⇒ p ~~> (n+1) \* q ~~> m).
Proof using.
  intros. xapp triple_incr_first'. xsimpl.
Qed.
```

더 일반적으로, 분리 논리에서는 어떤 명세 삼중쌍이 성립하면, 사전 조건과 사후 조건 양쪽에 같은 힙 술어를 덧붙여도 그 삼중쌍은 여전히 타당합니다. 이것이 "프레임(frame)" 원리로, 이 과정의 뒷부분에서 다시 다룰 핵심적인 모듈성 기능입니다.

## 한 참조에서 다른 참조로의 이전
%%%
tag := "Basic-lab24"
number := false
%%%

아래에 코드가 나와 있는 `transfer` 함수를 생각해 봅시다. 이 과정에서 사용하는 프레임워크의 구현을 단순하게 하기 위해, 모든 중간 결과에 이름을 붙이는 A-정규형으로 코드를 작성해야 한다는 것을 떠올려 봅시다.

```coq (links := 19)
Definition transfer : val :=
  <{ fun 'p 'q ⇒
       let 'n = !'p in
       let 'm = !'q in
       let 's = 'n + 'm in
       'p := 's;
       'q := 0 }>.
```

### 연습문제: 별 1개, 표준, 특히 유용 (triple\_transfer)
%%%
tag := "Basic-lab25"
number := false
%%%

`p`와 `q`가 서로 다른 두 참조를 나타내는 경우에 `transfer` `p` `q`의 동작을 명세하는 `triple_transfer`라는 보조정리를 진술하고 증명하세요.

```coq
(* 여기를 채우세요 *)
☐
```

### 연습문제: 별 1개, 표준, 특히 유용 (triple\_transfer\_aliased)
%%%
tag := "Basic-lab26"
number := false
%%%

`transfer`를 같은 인자에 두 번 적용했을 때의 동작을 명세하는 `triple_transfer_aliased`라는 보조정리를 진술하고 증명하세요. 이 보조정리는 `triple` `(transfer` `p` `p)` `_` `_` 꼴이어야 합니다.

```coq
(* 여기를 채우세요 *)
☐
```

## 할당의 명세
%%%
tag := "Basic-lab27"
number := false
%%%

내용이 `v`인 메모리 셀을 할당하는 연산 `ref` `v`를 생각해 봅시다. 이 연산을 삼중쌍으로 어떻게 명세할 수 있을까요? 할당은 빈 상태에서도 실행될 수 있으므로, 이 삼중쌍의 사전 조건은 `\[]`로 쓰는 빈 힙 술어여야 합니다. 사후 조건은 출력 값이 어떤 포인터 `p`이고, 최종 상태가 `p` `~~>` `v`로 기술된다는 것을 단언해야 합니다.

사후 조건을 `fun` `p` `⇒` `p` `~~>` `v`로 쓰고 싶은 유혹이 들 것입니다. 하지만 그렇게 하면 삼중쌍의 타입이 잘못됩니다. 삼중쌍의 사후 조건은 값, 즉 프레임워크에서 `val` 타입인 것들에 대한 술어여야 하는데, 여기서 `p`는 `loc` 타입의 주소이기 때문입니다. 따라서 사후 조건을 `fun` `(r:val)` `⇒` `H'` 꼴로 쓰고(여기서 `r`은 결과 값을 나타냅니다), 어떻게든 `r`이 위치 `p`에 대응하는 값이라는 것을 단언해야 합니다. 이 값은 `val_loc` `p`라고 쓰는데, 여기서 `val_loc`은 위치를 프로그램 값의 문법 안으로 넣어 주는 생성자를 나타냅니다.

변수 `p`를 형식적으로 양화하기 위해, `\∃`로 쓰는 힙 술어용 존재 양화사를 사용합니다. 따라서 `ref` `v`의 올바른 사후 조건은 `fun` `r` `⇒` `\∃` `(p:loc),` `\[r` `=` `val_loc` `p]` `\*` `(p` `~~>` `v)`입니다. `ref`의 명세 전체 진술은 아래와 같습니다. 이 명세는 `Lemma`가 아니라 `Parameter`로 도입하는데, 이 기본 연산의 명세에 대한 증명은 {ref "Rules"}[Rules] 장으로 미루기 때문입니다.

```coq (links := 20)
Parameter triple_ref : ∀ (v:val),
  triple <{ ref v }>
    \[]
    (fun r ⇒ \∃ p, \[r = val_loc p] \* p ~~> v).
```

함수가 포인터를 반환할 때마다 `fun` `r` `⇒` `\∃` `p,` `\[r` `=` `val_loc` `p]` `\*` `H)`라는 패턴이 나타납니다. 자주 나오는 이 패턴을 간결하게 쓰기 위해 `funloc` `p` `⇒` `H`라는 전용 표기법을 도입합니다.

```coq (links := 21)
Notation "'funloc' p '=>' H" :=
  (fun (r:val) ⇒ \∃ p, \[r = val_loc p] \* H)
  (at level 200, p name, format "'funloc'  p  '=>'  H").
```

이 표기법을 사용하면 명세 `triple_ref`를 더 간결하게 다시 쓸 수 있습니다.

```coq (links := 22)
Parameter triple_ref' : ∀ (v:val),
  triple <{ ref v }>
    \[]
    (funloc p ⇒ p ~~> v).
```

이 과정에서 설명하는 것과 비슷한 기법을 활용하는 CFML 도구는 타입클래스를 이용해 `funloc` 표기법을 모든 반환 타입으로 일반화합니다. 여기서는 타입클래스에 따르는 기술적인 어려움을 피하기 위해 일반적인 표현 방식을 택하지 않고, 반환 타입이 위치인 경우에 특화된 `funloc` 표기법을 활용합니다. 다른 타입에 대해서는 결과 값을 명시적으로 양화하면 됩니다.

## 더 큰 내용을 담은 참조의 할당
%%%
tag := "Basic-lab28"
number := false
%%%

내용이 `n`인 메모리 셀의 주소 `p`를 인자로 받아, 내용이 `n+1`인 새 메모리 셀을 할당하고, 그 새 셀의 주소를 반환하는 함수 `ref_greater`를 생각해 봅시다.

```coq (links := 23)
Definition ref_greater : val :=
  <{ fun 'p ⇒
       let 'n = !'p in
       let 'm = 'n + 1 in
       ref 'm }>.
```

`ref_greater`의 사전 조건은 셀 `p` `~~>` `n`이 존재한다고 단언합니다. 사후 조건은 두 셀 `p` `~~>` `n`과 `q` `~~>` `(n+1)`이 존재한다고 단언하며, 여기서 `q`는 함수가 반환한 위치를 나타냅니다. 따라서 사후 조건은 `funloc` `q` `⇒` `p` `~~>` `n` `\*` `q` `~~>` `(n+1)`이라고 쓰며, 이는 `fun` `(r:val)` `⇒` `\∃` `q,` `\[r` `=` `val_loc` `q]` `\*` `p` `~~>` `n` `\*` `q` `~~>` `(n+1)`의 약칭입니다. 아래 증명에서 연산 `ref`가 `val_ref`로 표시된다는 점을 눈여겨보세요. 내부 추상 구문 트리에서 이 연산의 이름이 그것이기 때문입니다.

```coq (links := 24)
Lemma triple_ref_greater : ∀ (p:loc) (n:int),
  triple (ref_greater p)
    (p ~~> n)
    (funloc q ⇒ p ~~> n \* q ~~> (n+1)).
Proof using.
  xwp. xapp. xapp. xapp. intros q. xsimpl. auto.
Qed.
```

### 연습문제: 별 2개, 표준, 특히 유용 (triple\_ref\_greater\_abstract)
%%%
tag := "Basic-lab29"
number := false
%%%

새 참조 `q`의 내용을 드러내지 않고, 대신 그 내용이 `p`의 내용보다 크다는 것만 단언하는 사후 조건을 가진 함수 `ref_greater`의 또 다른 명세를 진술하세요. 이를 위해 사후 조건에 `m` `>` `n`을 만족하는, `m`이라는 존재 양화된 변수를 도입하세요. `triple_ref_greater_abstract`라고 부를 이 새 명세는 `triple_incr_first_derived`에서 사용한 증명 패턴을 따라 `triple_ref_greater`로부터 유도해야 합니다.

힌트: 표기법 `\[P]`는 Rocq 명제를 분리 논리 술어의 언어 안으로 넣어 준다는 것을 기억하세요.

```coq
(* 여기를 채우세요 *)
☐
```

## 할당에 대한 프레임 규칙의 위력
%%%
tag := "Basic-lab30"
number := false
%%%

위치 `p`에서 수행되는, 내용이 `v`인 메모리 셀의 할당 동작을 기술하는 명세 `triple_ref'`을 떠올려 봅시다.

```coq
Parameter triple_ref' : ∀ (v:val),
  triple <{ ref v }>
    \[]
    (funloc p ⇒ p ~~> v).
```

서문에서 소개한 프레임 규칙에 따르면, 위 명세는 사전 조건과 사후 조건을 어떤 힙 술어로 확장하더라도 여전히 타당합니다. 예를 들어, 사전 조건을 술어 `p'` `~~>` `v'`로 확장한다고 해 봅시다. 그렇게 하면, 위치 `p'`에 할당된 셀을 이미 담고 있는 상태에서 출발하여 위치 `p`에 셀을 할당하는 동작을 기술하는 보조정리를 유도할 수 있습니다.

```coq (links := 25)
Parameter triple_ref_with_frame : ∀ (p':loc) (v':val) (v:val),
  triple <{ ref v }>
    (p' ~~> v')
    (funloc p ⇒ p ~~> v \* p' ~~> v').
```

위 사후 조건에 나타나는 분리 논리곱은 위치 `p`가 `p'`과 서로 다르다는 사실을 포착합니다. 여기서 보듯이, 프레임 규칙은 새로 할당된 데이터 조각이 이전부터 있던 어떤 데이터 조각과도 서로 다르다는 성질을 간접적으로 포착합니다. 이 성질은 당연해 보일 수도 있지만, 분리 논리 이전의 프로그램 검증 연구에서는 이를 포착하기가 쉽지 않았습니다.

## 분리 논리에서의 해제
%%%
tag := "Basic-lab31"
number := false
%%%

가장 단순한 형태의 분리 논리는 할당된 모든 데이터 조각이 결국에는 해제되도록 강제합니다. 그런데 OCaml은 가비지 컬렉터를 갖춘 프로그래밍 언어여서, 프로그램에 명시적인 해제 연산이 들어 있지 않습니다.

따라서 구체적으로 말하면, 참조를 할당하는 OCaml 프로그램을 생각할 때 그 참조가 사후 조건에 기술되어 있지 않으면 증명이 막힙니다. 어떻게 막히는지, 그리고 이에 대해 무엇을 할 수 있는지 살펴봅시다.

먼저 아래 함수를 생각해 봅시다. 이 함수는 정수 `n`의 다음 수를 계산합니다. 이를 위해 참조를 사용하는데, 먼저 `n`을 참조 셀에 저장하고, 그 참조를 1 증가시킨 다음, 마지막으로 참조의 새 내용을 반환합니다.

```coq (links := 26)
Definition succ_using_incr_attempt :=
  <{ fun 'n ⇒
       let 'p = ref 'n in
       incr 'p;
       ! 'p }>.
```

이 함수의 호출은 빈 사전 조건과, 최종 결과가 `n+1`과 같다고 단언하는 사후 조건으로 명세할 수 있습니다. 사후 조건이 함수 내부에서 쓰는 참조를 언급할 이유는 없습니다. 하지만 이 명세를 증명하려 하면 마지막 단계에서 막힙니다.

```coq (links := 27)
Lemma triple_succ_using_incr_attempt : ∀ (n:int),
  triple (succ_using_incr_attempt n)
    \[]
    (fun r ⇒ \[r = n+1]).
Proof using.
  xwp. xapp. intros p. xapp. xapp. xsimpl. { auto. }
Abort.
```

증명할 수 없는 함축 `p` `~~>` `(n+1)` `==>` `\[]`에서 막히는데, 여기서 왼쪽은 참조 하나가 있는 상태를 기술하는 반면 오른쪽은 빈 상태를 기술합니다. 이 문제를 우회하는 방법은 세 가지가 있습니다.

첫 번째 방법은 참조 `p`의 존재를 반영하도록 사후 조건을 확장하는 것입니다. 그러면 증명 가능한 명세를 얻습니다.

```coq (links := 28)
Lemma triple_succ_using_incr_attempt' : ∀ (n:int),
  triple (succ_using_incr_attempt n)
    \[]
    (fun r ⇒ \[r = n+1] \* \∃ p, (p ~~> (n+1))).
Proof using.
  xwp. xapp. intros p. xapp. xapp. xsimpl. { auto. }
Qed.
```

하지만 위 명세는 증명할 수는 있어도 상당히 불만족스럽습니다. 사후 조건 `\∃` `p,` `p` `~~>` `(n+1)`은 함수를 호출하는 쪽에 전혀 쓸모가 없습니다. 더 나쁜 것은, 호출하는 쪽의 힙 술어가 `\∃` `p,` `p` `~~>` `(n+1)`로 오염되는데, 이 술어를 버릴 방법도 없다는 점입니다.

두 번째 해결책은 참조를 해제하는 명시적인 해제 연산 `free` `p`를 포함하도록 코드를 고치는 것입니다. 이 연산은 OCaml에는 존재하지 않지만, 분리 논리가 명시적인 해제에 대한 추론을 어떻게 지원하는지 보여 주기 위해 일단 있다고 가정해 봅시다.

```coq (links := 29)
Definition succ_using_incr :=
  <{ fun 'n ⇒
       let 'p = ref 'n in
       incr 'p;
       let 'x = !'p in
       free 'p;
       'x }>.
```

이 프로그램은 `p`를 언급할 필요 없이 의도한 사후 조건 `fun` `r` `⇒` `\[r` `=` `n+1]`에 대해 올바르다고 증명할 수 있습니다. 아래 증명에서 핵심 단계는 `xapp`에 대한 마지막 호출입니다. 이 호출은 힙 술어 `p` `~~>` `_`를 소비하는 연산 `free` `p`에 대해 추론하기 위한 것입니다. 마지막 증명 단계에서는 반환값에 대해 추론하기 위해 택틱 `xval`을 호출합니다. 사전 조건 `H`와 사후 조건 `Q` 아래에서 값 `v` 하나로 이루어진 코드 조각에 `xval`을 적용하면, 목표가 `H` `==>` `Q` `v`로 바뀝니다. 이는 주어진 반환값에 대해, 현재 상태가 사후 조건이 기술하는 상태와 일치한다는 것을 단언합니다.

```coq (links := 30)
Lemma triple_succ_using_incr : ∀ n,
  triple (succ_using_incr n)
    \[]
    (fun r ⇒ \[r = n+1]).
Proof using.
  xwp. xapp. intros p. xapp. xapp.
  xapp. (* free p 호출에 대한 추론 *)
  xval. (* r이라고 이름 붙인 반환값에 대한 추론. *)
  xsimpl. auto.
Qed.
```

가비지 컬렉션을 다루는 세 번째 해결책은, 증명 중 어느 시점에서든 특정 부류의 힙 술어를 현재 상태에서 자유롭게 폐기할 수 있는 일반화된 버전의 분리 논리를 사용하는 것입니다. 이 변형은 {ref "Affine"}[Affine] 장에서 설명합니다. 당분간은 `free`를 갖춘 언어를 계속 가정하겠습니다.

## 참조 읽기와 해제를 한 번에
%%%
tag := "Basic-lab32"
number := false
%%%

함수 `get_and_free`는 참조 셀의 주소 `p`를 인자로 받습니다. 이 함수는 그 셀의 내용을 읽고, 셀을 해제한 다음, 읽은 내용을 반환합니다.

```coq (links := 31)
Definition get_and_free : val :=
  <{ fun 'p ⇒
      let 'v = ! 'p in
      free 'p;
      'v }>.
```

### 연습문제: 별 2개, 표준, 특히 유용 (triple\_get\_and\_free)
%%%
tag := "Basic-lab33"
number := false
%%%

함수 `get_and_free`가 올바름을 증명하세요.

```coq (links := 32)
Lemma triple_get_and_free : ∀ p v,
  triple (get_and_free p)
    (p ~~> v)
    (fun r ⇒ \[r = v]).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

```coq
#[global] Hint Resolve triple_get_and_free : triple.
```

## 비결정성: 무작위 출력 값의 명세
%%%
tag := "Basic-lab34"
number := false
%%%

양의 정수 `n`이 주어지면, 기본 연산 `val_rand` `n`은 `0` 이상 `n` 미만 범위의 정수를 반환합니다. 이 연산은 다음 삼중쌍으로 명세할 수 있는데, 이 삼중쌍은 출력 값 `r`이 `0` `≤` `m` `<` `n`을 만족하는 정수 `m`이라고 단언합니다.

```coq (links := 33)
Parameter triple_rand : ∀ n,
  n > 0 →
  triple (val_rand n)
    \[]
    (fun r ⇒ \∃ m, \[r = val_int m] \* \[0 ≤ m < n]).
```

주사위 두 개를 던지는 것을 흉내 내어 그 합을 반환하는 함수 `two_dice`를 생각해 봅시다.

```coq (links := 34)
Definition two_dice : val :=
  <{ fun 'u ⇒
      let 'n₁ = val_rand 6 in
      let 'n₂ = val_rand 6 in
      let 's = 'n₁ + 'n₂ in
      's + 2 }>.
```

### 연습문제: 별 2개, 표준, 선택 (triple\_two\_dice)
%%%
tag := "Basic-lab35"
number := false
%%%

함수 `two_dice`가 올바름을 증명하세요. 힌트: `xapp`은 부수 조건 `n` `>` `0`을 자동으로 해소하지 못하므로 `xapp` `triple_rand`를 사용해야 합니다. 산술에 관한 증명 의무는 `math`로 처리하세요.

```coq (links := 35)
Lemma triple_two_dice :
  triple <{ two_dice () }>
    \[]
    (fun r ⇒ \∃ n, \[r = val_int n] \* \[2 ≤ n ≤ 12]).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

# 재귀 함수
%%%
tag := "Basic-lab36"
file := "Recursive-Functions"
number := false
%%%

```coq
(* #####################LeadingDash######## *)
```

## 수학적 팩토리얼 함수의 공리화
%%%
tag := "Basic-lab37"
number := false
%%%

다음 예제는 팩토리얼 함수를 평가하는 프로그램입니다. 이 함수를 명세하기 위해, 수학적 팩토리얼 함수를 Rocq에서 공리화한 `facto`를 생각합니다. 나중에 다른 파일에서 참조할 수 있도록 이 공리화를 모듈 안에 넣어 둡니다.

```coq (links := 36)
Module Facto.

Parameter facto : int → int.
```

`0`과 `1`의 팩토리얼은 `1`이고, `n` `>` `1`일 때 `n`의 팩토리얼은 `n` `*` `facto` `(n-1)`과 같습니다. 음수 인자에 대한 `facto`의 값은 일부러 명세하지 않고 남겨 둔다는 점에 유의하세요.

```coq (links := 37)
Parameter facto_init : ∀ n,
  0 ≤ n ≤ 1 →
  facto n = 1.

Parameter facto_step : ∀ n,
  n ≥ 1 →
  facto n = n * (facto (n-1)).
```

때로는 다음 보조정리가 포착하듯이 `facto` `(n+1)` 꼴의 식의 값을 단순화하는 편이 더 편리합니다.

```coq (links := 38)
Lemma facto_succ : ∀ i,
  i ≥ 0 →
  facto (i + 1) = (i + 1) * facto i.
Proof using.
  introv Hi. rewrite (@facto_step (i+1)). f_equal. f_equal. math. math.
Qed.

End Facto.

Import Facto.
```

## 상태가 없는 부분 재귀 함수
%%%
tag := "Basic-lab38"
number := false
%%%

준비 운동으로, 먼저 가변 상태를 전혀 사용하지 않는 재귀 함수를 살펴봅시다. 프로그램 함수 `factorec`은 인자의 팩토리얼을 계산합니다. 즉, 논리적 함수 `facto`를 구현합니다.

```ocaml
let rec factorec n =
  if n ≤ 1
    then 1
    else n * factorec (n-1)
```

이에 대응하는 A-정규형 코드는 조금 더 장황합니다.

```coq (links := 39)
Definition factorec : val :=
  <{ fix 'f 'n ⇒
       let 'b = 'n ≤ 1 in
       if 'b
         then 1
         else let 'x = 'n - 1 in
              let 'y = 'f 'x in
              'n * 'y }>.
```

`factorec` `n`의 호출은 다음과 같이 명세할 수 있습니다.

* 초기 상태는 비어 있습니다.

* 최종 상태는 비어 있습니다.

* `n` `≥` `0`일 때, 결과 값 `r`은 `r` `=` `facto` `n`을 만족합니다.

`n` `<` `0`인 경우에는 두 가지 선택지가 있습니다.

* 이 경우에 결과가 `1`이라고 명시적으로 명세하거나,

* `n` `≥` `0`을 요구하여 이 가능성을 배제하는 것입니다.

부분 함수의 명세를 보여 주기 위해 두 번째 방법을 따르겠습니다.

제약 `n` `≥` `0`을 표현하는 방법은 두 가지입니다.

* 사전 조건으로 `\[n` `≥` `0]`을 쓰거나,

* 빈 사전 조건, 즉 `\[]`를 쓰고 삼중쌍 앞에 가정 `(n` `≥` `0)` `→` `_`을 두는 것입니다.

두 표현 방식은 형식적으로 동치이지만, 우리는 두 번째 방식을 선호합니다. 이 방식이 명세의 가독성과 증명 스크립트의 간결성을 모두 높여 주는 경향이 있기 때문입니다. 이 방식으로 `factorec`의 명세를 진술하면 다음과 같습니다.

```coq (links := 40)
Lemma triple_factorec : ∀ n,
  n ≥ 0 →
  triple (factorec n)
    \[]
    (fun r ⇒ \[r = facto n]).
```

일반적으로 재귀 함수의 명세는, 명세를 증명하는 동안 "더 작은 입력"에 대해서는 명세가 이미 성립한다고 가정할 수 있게 해 주는 강한 귀납 원리 진술("정초 귀납법(well-founded induction)")을 활용하여 증명합니다. 어떤 입력이 다른 입력보다 작은지를 정의하는 (정초) 순서 관계는 사용자가 지정합니다. 지금 다루는 `factorec` 예제에서는 정초 관계 `downto` `0`을 사용하는데, 여기서 `downto` `0` `m` `n`은 `0` `≤` `m` `<` `n`을 단언합니다.

증명 스크립트를 자세히 따라가 보면서, 귀납법을 어떻게 설정하는지, 재귀 호출에 대해 추론할 때 귀납법을 어떻게 활용하는지, 그리고 재귀 호출이 더 작은 입력에 대해 이루어진다는 것을 어떻게 정당화하는지 살펴봅시다.

```coq
Proof using.
```

재귀 호출에 쓸 귀납 가설을 얻기 위해 `n`에 대한 귀납법으로 증명을 설정합니다. TLC 라이브러리가 제공하는 택틱 `induction_wf`는 정초 귀납법을 설정하는 데 도움을 줍니다. 사용법은 `induction_wf` `IH:` `R` `x`이며, 여기서 `R`은 정초 관계를, `x`는 변수의 이름을, `IH`는 귀납 가설에 붙일 이름을 나타냅니다.

```coq
  intros n. induction_wf IH: (downto 0) n.
```

귀납 가설 `IH`를 살펴봅시다. 다음 단계처럼 `downto`를 펼쳐 보면, 이 가설은 현재 인자 `n`에 대해 `0` `≤` `m` `<` `n`인 모든 `m`에 대해 `factorec`의 명세를 활용할 수 있다고 단언함을 알 수 있습니다.

```coq
  unfold downto in IH. (* 선택 사항 *)
```

이제 대화식 검증 증명을 시작할 수 있습니다.

```coq
  intros Hn. xwp.
```

불리언 조건 `n` `≤` `1`의 평가에 대해 추론합니다.

```coq
  xapp.
```

원래 프로그램에서 `n` `≤` `1`을 평가한 결과는 불리언 값 `isTrue` `(n` `≤` `1)`로 기술되며, 이 값은 `CODE` 부분에서 `Ifval` 뒤에 나타납니다. 연산 `isTrue`는 TLC 라이브러리가 `Prop`에서 `bool`로 가는 변환 함수로 제공하는 것입니다. 이런 변환 함수(고전 논리를 활용합니다)를 사용하면 `xapp` 호출 뒤에 치환을 자동으로 수행하는 과정이 크게 단순해집니다. 다음으로 검사 `n` `≤` `1`에 대해 경우 분석을 수행합니다.

```coq
  xif.
```

그러면 두 가지 경우가 생깁니다. "then" 분기에서는 `n` `≤` `1`을 가정할 수 있습니다.

```coq
  { intros C.
```

여기서 반환값은 `1`입니다.

```coq
    xval. xsimpl.
```

`n` `≤` `1`일 때 `1` `=` `facto` `n`임을 확인합니다.

```coq (links := 41)
    rewrite facto_init. math. math. }
```

"else" 분기에서는 `n` `>` `1`을 가정할 수 있습니다.

```coq
  { intros C.
```

`n-1`의 평가에 대해 추론합니다.

```coq
    xapp.
```

귀납 가설 `IH`를 `n-1`에 대해 암묵적으로 활용하면서 재귀 호출에 대해 추론합니다.

```coq
    xapp.
```

재귀 호출이 실제로 현재 인자보다 더 작은 인자, 즉 `n`보다 작은 음이 아닌 정수에 대해 이루어진다는 것을 정당화합니다.

```coq
    { math. }
```

재귀 호출이 명세가 요구하는 대로 음이 아닌 인자에 대해 이루어진다는 것도 정당화합니다.

```coq
    { math. }
```

곱셈 `n` `*` `facto(n-1)`에 대해 추론합니다.

```coq
    xapp.
```

`n` `*` `facto` `(n-1)`이 `facto` `n`과 일치하는지 확인합니다.

```coq (links := 42)
    xsimpl. rewrite (@facto_step n). math. math. }
Qed.
```

이로써 재귀 함수에 대한 첫 증명을 마쳤습니다. 뒤에서는 팩토리얼 함수의 명령형 구현에 대한 증명을 살펴볼 것입니다.

## 상태가 있는 재귀 함수
%%%
tag := "Basic-lab39"
number := false
%%%

이제 가변 상태를 사용하는 재귀 함수를 다뤄 봅시다. 함수 `repeat_incr` `p` `m`은 `incr` `p` 호출을 `m`번 수행하며, 여기서 `m`은 음이 아니라고 가정합니다.

```ocaml
let rec repeat_incr p m =
  if m > 0 then (
    incr p;
    repeat_incr p (m - 1)
  )
```

프로그램의 구체 구문에서 'else' 분기가 없는 조건문은 `if` `t₁` `then` `t₂` `end`라고 씁니다. 키워드 `end`는 이 구문 뒤에 세미콜론이 오는 경우에 생길 수 있는 모호성을 없애 줍니다.

```coq (links := 43)
Definition repeat_incr : val :=
  <{ fix 'f 'p 'm ⇒
       let 'b = 'm > 0 in
       if 'b then
         incr 'p;
         let 'x = 'm - 1 in
         'f 'p 'x
       end }>.
```

`repeat_incr` `p`의 명세는 초기 상태에 어떤 정수 내용 `n`을 담은 참조 `p`, 즉 `p` `~~>` `n`이 있을 것을 요구합니다. 사후 조건은 결과 상태가 `p` `~~>` `(n+m)`이라고 단언하는데, 이는 참조 `p`를 `m`번 증가시킨 뒤의 결과입니다. 이 사후 조건은 `m` `≥` `0`이라는 가정 아래에서만 타당하다는 점을 눈여겨보세요.

```coq (links := 44)
Lemma triple_repeat_incr : ∀ (m n:int) (p:loc),
  m ≥ 0 →
  triple (repeat_incr p m)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n + m)).
```

### 연습문제: 별 2개, 표준, 특히 유용 (triple\_repeat\_incr)
%%%
tag := "Basic-lab40"
number := false
%%%

`triple_factorec'`의 증명 틀을 따라 함수 `repeat_incr`의 명세를 증명하세요.

힌트: `n`이나 `p`를 도입하지 말고 `intros` `m.` `induction_wf` `IH:` `...`으로 증명을 시작하세요. 그렇지 않으면 얻어지는 귀납 원리가 너무 약해집니다.

```coq
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

앞의 재귀 함수 예제들에서는 언제나 명세에서 첫 번째로 양화된 인자에 대해 귀납법을 수행했습니다. 감소 인자가 첫 번째 인자가 아닐 때는, 귀납 과정에서 바뀔 수 있는 변수들을 목표 안으로 다시 일반화하기 위해 추가적인 조작이 필요합니다. 다음은 그런 상황을 어떻게 다루는지 보여 주는 예입니다.

```coq (links := 45)
Lemma triple_repeat_incr' : ∀ (p:loc) (n m:int),
  m ≥ 0 →
  triple (repeat_incr p m)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n + m)).
Proof using.
```

먼저 모든 변수와 가설을 도입합니다.

```coq
  intros p n m Hm.
```

다음으로, 재귀 과정에서 일정하지 않은 변수와 가설을 TLC 택틱 `gen`을 사용해 일반화합니다. 이 택틱은 Rocq의 택틱 `revert`나 `dependent` `generalize`와 비슷합니다.

```coq
  gen n Hm.
```

그런 다음 귀납법을 설정합니다.

```coq
  induction_wf IH: (downto 0) m. unfold downto in IH.
```

마지막으로, 일반화했던 가설들을 다시 도입합니다.

```coq
  intros.
```

증명의 나머지 부분은 앞에서와 완전히 같습니다.

```coq
Abort.
```

## 잘못된 명세의 증명 시도
%%%
tag := "Basic-lab41"
number := false
%%%

우리는 `repeat_incr` `p` `m`에 대해 가설 `m` `≥` `0`을 포함하는 명세를 확립했습니다. 하지만 이 가설을 빠뜨렸다면 어떻게 될까요? 증명의 어느 단계에서 막히게 될까요? 그 시점에서 어떤 피드백을 받게 될까요?

물론 `m` `<` `0`이면 증명이 막힐 것이라고 예상할 수 있습니다. 실제로 이 경우에는 `repeat_incr` `p` `m` 호출이 즉시 종료하므로 최종 상태는 초기 상태와 마찬가지로 `p` `~~>` `n`이고, 이 최종 상태는 주장한 사후 조건 `p` `~~>` `(n` `+` `m)`과 일치하지 않습니다. 보조정리 `triple_repeat_incr`의 증명이 어떻게 깨지는지 살펴봅시다.

```coq (links := 46)
Lemma triple_repeat_incr_incorrect : ∀ (p:loc) (n m:int),
  triple (repeat_incr p m)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n + m)).
Proof using.
  intros. gen n. induction_wf IH: (downto 0) m. unfold downto in IH.
  intros. xwp. xapp. xif; intros C.
  { (* 'then' 분기에서: m > 0 *)
    xapp. xapp. xapp. { math. } xsimpl. math. }
  { (* 'else' 분기에서: m ≤ 0 *)
    xval.
```

이 시점에서 우리는 현재 상태 `p` `~~>` `n`이 사후 조건 `p` `~~>` `(n` `+` `m)`과 일치함을 정당화하라는 요구를 받는데, 이는 `n` `=` `n` `+` `m`을 증명하는 것과 같습니다.

```coq
    xsimpl.
Abort.
```

명세에 가정 `m` `≥` `0`이 들어 있으면, else 분기에 있다는 것은 `m` `≤` `0`이라는 뜻이고 따라서 `m` `=` `0`이므로 이 등식을 증명할 수 있습니다. 하지만 가정 `m` `≥` `0`이 없으면 `m`의 값은 얼마든지 음수일 수 있습니다. 그 경우 등식 `n` `=` `n` `+` `m`은 증명할 수 없습니다. 사용자 입장에서는 증명 의무 `(m` `≤` `0)` `→` `(n` `=` `n` `+` `m)`이, 코드나 명세 둘 중 하나가 `m` `<` `0`인 경우를 제대로 다루지 못하고 있다는 아주 강력한 힌트가 됩니다.

이것으로 잘못된 명세를 증명하려는 시도의 예를 마칩니다.

`repeat_incr`에는 `m`을 제약하지 않는 타당한 명세도 있습니다. 이 명세는 `m`의 값에 관계없이 상태가 `p` `~~>` `n`에서 `p` `~~>` `(n` `+` `max` `0` `m)`으로 변한다고 명세합니다. 이에 대응하는 증명 스크립트는 함수 `max`의 두 가지 특징적인 성질을 활용합니다.

```coq (links := 47)
Lemma max_l : ∀ n m,
  n ≥ m →
  max n m = n.
Proof using. intros. unfold max. case_if; math. Qed.

Lemma max_r : ∀ n m,
  n ≤ m →
  max n m = m.
Proof using. intros. unfold max. case_if; math. Qed.
```

다음은 함수 `repeat_incr`에 대한 가장 일반적인 명세입니다.

### 연습문제: 별 2개, 표준, 선택 (triple\_repeat\_incr')
%%%
tag := "Basic-lab42"
number := false
%%%

`m` `<` `0`인 경우까지 포괄하는, 함수 `repeat_incr`의 일반적인 명세를 증명하세요.

```coq (links := 48)
Lemma triple_repeat_incr' : ∀ (p:loc) (n m:int),
  triple (repeat_incr p m)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n + max 0 m)).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

## 참조 두 개를 사용하는 재귀 함수
%%%
tag := "Basic-lab43"
number := false
%%%

`q`의 내용이 양수인 동안 참조 `p`를 반복해서 1 증가시키고 참조 `q`를 1 감소시키는 함수 `step_transfer` `p` `q`를 생각해 봅시다.

```ocaml
let rec step_transfer p q =
  if !q > 0 then (
    incr p;
    decr q;
    step_transfer p q
  )
```

```coq (links := 49)
Definition step_transfer :=
  <{ fix 'f 'p 'q ⇒
       let 'm = !'q in
       let 'b = 'm > 0 in
       if 'b then
         incr 'p;
         decr 'q;
         'f 'p 'q
       end }>.
```

`step_transfer`의 명세는 앞에서 소개한 함수 `transfer`의 명세와 본질적으로 같으며, 유일한 차이는 이제 `q`의 내용이 음이 아니라고 가정한다는 점입니다.

```coq (links := 50)
Lemma triple_step_transfer : ∀ p q n m,
  m ≥ 0 →
  triple (step_transfer p q)
    (p ~~> n \* q ~~> m)
    (fun _ ⇒ p ~~> (n + m) \* q ~~> 0).
```

### 연습문제: 별 2개, 표준, 특히 유용 (triple\_step\_transfer)
%%%
tag := "Basic-lab44"
number := false
%%%

함수 `step_transfer`를 검증하세요. 힌트: 귀납법을 설정할 때는 `triple_repeat_incr'`의 패턴을 따르세요.

```coq
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

## 상태를 사용한 팩토리얼 계산
%%%
tag := "Basic-lab45"
number := false
%%%

이 장을 마무리하며, 가변 상태를 사용해 팩토리얼을 계산하는 함수를 생각해 봅시다.

표준적인 OCaml 구현은 다음과 같을 것입니다.

```ocaml
let factoimp n =
  let r = ref 1 in
  for i = 1 to n do
    r := !r * (i+1);
  done;
  !r
```

지금 단계에서 for 루프를 다루는 방법을 설명하기보다는, 보조 재귀 함수를 사용해 루프를 표현해 봅시다.

보조 함수 `factoimp_aux` `r` `i` `n`은 위의 for 루프가 하는 연산을 루프 인덱스 `i`에서 시작하여 `n`에 도달할 때까지 수행합니다. 주 함수 `factoimp` `n`은 `r`이라는 새 참조 셀 안에서 `n`의 팩토리얼을 계산합니다. 그런 다음 `r`의 내용을 반환합니다.

```ocaml
let rec factoimp_aux r i n =
  if i < n then (
    r := !r * (i+1);
    factoimp_aux r (i+1) n
  )

let factoimp n =
  let r = ref 1 in
  factoimp_aux r 1 n;
  !r
```

```coq (links := 51)
Definition factoimp_aux : val :=
  <{ fix 'f 'r 'i 'n ⇒
       let 'b = 'i < 'n in
       if 'b then
         let 'j = 'i + 1 in
         let 's = !'r in
         let 'p = 's * 'j in
         'r := 'p;
         'f 'r 'j 'n
       end }>.

Definition factoimp : val :=
  <{ fun 'n ⇒
       let 'r = ref 1 in
       factoimp_aux 'r 1 'n;
       let 'm = !'r in
       free 'r;
       'm }>.
```

### 연습문제: 별 3개, 표준, 특히 유용 (triple\_factoimp\_aux)
%%%
tag := "Basic-lab46"
number := false
%%%

함수 `triple_factoimp_aux`를 검증하세요. 힌트: 귀납법 설정은 주어져 있습니다. 증명에서 `facto_succ`을 사용하세요.

```coq (links := 52)
Lemma triple_factoimp_aux : ∀ (r:loc) (i n:int),
  0 ≤ i ≤ n →
  triple (factoimp_aux r i n)
    (r ~~> facto i)
    (fun _ ⇒ r ~~> facto n).
Proof using.
  introv. induction_wf IH: (upto n) i. introv Hn.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 3개, 표준, 특히 유용 (triple\_factoimp)
%%%
tag := "Basic-lab47"
number := false
%%%

이제 함수 `factoimp`를 검증하세요. 힌트: 보조 함수 `factoimp_aux` 호출에 대해 추론하려면 `xapp` `triple_factoimp_aux`를 사용하세요. `facto_init`을 사용하세요. 간단하게 하기 위해 `n` `≥` `0` 대신 `n` `≥` `1`을 가정합니다. 뒤에 나오는 선택 사항 절에서 `n` `=` `0`인 경우까지 다루도록 증명을 일반화하는 방법을 설명합니다.

```coq (links := 53)
Lemma triple_factoimp : ∀ n,
  n ≥ 1 →
  triple (factoimp n)
    \[]
    (fun r ⇒ \[r = facto n]).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

# 요약
%%%
tag := "Basic-lab48"
file := "Summary"
number := false
%%%

이 장에서는 다음 개념들을 소개했습니다.

* 분리 논리에서 메모리 상태를 기술하는 데 쓰이는 "힙 술어".

* 항 `t`, 사전 조건 `H`, 사후 조건 `Q`를 서로 관련짓는, `triple` `t` `H` `Q` 꼴의 "명세 삼중쌍".

* `PRE` `H` `CODE` `F` `POST` `Q` 꼴의 "검증 삼중쌍"은 프레임워크가 만들어 내는 특정한 형태의 삼중쌍입니다.

* 한 사전 조건이나 사후 조건이 다른 것보다 약하다고 단언하는, `H` `==>` `H'` 또는 `Q` `===>` `Q'` 꼴의 "함축".

* 이런 증명 의무를 해소하는 데 특화된, "x-택틱"이라고 부르는 사용자 정의 증명 택틱.

이 입문 장에서는 메모리 상태를 기술하기 위한 몇 가지 구체적인 힙 술어를 소개했습니다. 다음과 같은 것들이 있습니다.

* 위치 `p`에 있고 내용이 `n`인 메모리 셀을 기술하는 `p` `~~>` `n`,

* 빈 상태를 기술하는 `\[]`,

* 마찬가지로 빈 상태를 기술하면서 명제 `P`가 참이라는 것도 단언하는 `\[P]`,

* 서로소인 두 부분, 즉 `H₁`을 만족하는 부분과 `H₂`를 만족하는 부분으로 이루어진 상태를 기술하는 `H₁` `\*` `H₂`,

* 사후 조건에서 변수를 양화하는 데 쓰이는 `\∃` `x,` `H`.

이 힙 술어들은 모두 메모리 상태에 대한 술어를 기술하는 `hprop` 타입을 가집니다. 메모리 상태의 타입은 `heap`이므로, `hprop`은 `heap→Prop`으로 정의됩니다.

실제 프로그램의 검증은 이름 앞에 붙은 글자 "x"로 알아볼 수 있는 x-택틱을 사용해 수행합니다. 이 택틱에는 다음과 같은 것들이 있습니다.

* 증명을 시작하는 `xwp`,

* 적용에 대해 추론하는 `xapp`,

* 반환값에 대해 추론하는 `xval`,

* 조건문에 대해 추론하는 `xif`,

* 함축(`H` `==>` `H'`와 `Q` `===>` `Q'`)을 단순화하거나 증명하는 `xsimpl`.

증명 스크립트에서는 x-택틱 외에도 Rocq의 표준 택틱과, 유용한 범용 택틱을 여럿 제공하는 TLC 라이브러리의 택틱을 활용합니다. 이 장에서는 다음과 같은 TLC 택틱 몇 가지를 사용했습니다.

* 수학적 목표를 증명하기 위한 `lia`의 변형인 `math`,

* 정초 귀납법에 의한 증명을 설정하는 `induction_wf`,

* 귀납법을 위해 변수를 일반화하는 `gen`.

# 선택 학습 자료
%%%
tag := "Basic-lab49"
file := "Optional-Material"
number := false
%%%

함수 `factoimp` `n`은 `n` `≥` `1`일 때뿐만 아니라 `n` `=` `0`일 때도 `n`의 팩토리얼을 올바르게 계산합니다. 하지만 이 사실을 정당화하는 논증이 아주 간단하지는 않습니다. 단순한 접근법은 `factoimp` `0`이 `1`을 반환한다는 것을 별도로 증명하는 것입니다. 그런 별도의 증명은 다음과 같을 것입니다.

```coq (links := 54)
Lemma triple_factoimp_aux_zero : ∀ (r:loc) (i n:int),
  i = 1 →
  n = 0 →
  triple (factoimp_aux r i n)
    (r ~~> facto i)
    (fun _ ⇒ r ~~> facto n).
Proof using.
  introv. introv Hi Hn.
  xwp. xapp. xif; intros C.
```

`i` `≥` `n`인 경우는 일어날 수 없습니다.

```coq
  { false. math. }
```

`i` `<` `n`인 경우는 `facto` `0` `=` `facto` `1`이므로 성립합니다.

```coq (links := 55)
  { xval. xsimpl. subst.
    rewrite facto_init; [|math].
    rewrite facto_init; [|math]. auto. }
Qed.

Lemma triple_factoimp_zero : ∀ n,
  n = 0 →
  triple (factoimp n)
    \[]
    (fun r ⇒ \[r = facto n]).
Proof using.
  introv Hn. xwp. xapp. intros r.
```

여기서는 `n` `=` `0`인 경우에 특화된 `factoimp_aux`의 명세를 호출합니다.

```coq (links := 56)
  xapp triple_factoimp_aux_zero. { math. } { math. }
  { rewrite* facto_init. { math. } }
  xapp. xapp. xval. xsimpl. auto.
Qed.
```

여기서 우리가 한 일은 코드 전체를 두 번 훑은 것입니다. 한 번은 `n` `≥` `1`인 경우의 정확성을 검증하기 위해, 또 한 번은 `n` `=` `0`인 경우를 위해서였습니다. 같은 코드 조각을 두 번 훑는 것은 일반적으로 좋지 않은 습관입니다. 실제로 그렇게 만든 스크립트에는 상당한 양의 중복이 생깁니다. 다행히 대부분의 상황에서는 코드를 한 번에 검증할 수 있습니다. 지금 예에서는 가능한 두 경우의 논리합, 즉 `i` `=` `1` `∧` `n` `=` `0` 또는 `0` `≤` `i` `≤` `n`을 사전 조건으로 삼기만 하면 됩니다.

## 연습문제: 별 4개, 표준, 특히 유용 (triple\_factoimp\_aux')
%%%
tag := "Basic-lab50"
number := false
%%%

`n` `=` `0`인 경우까지 고려하도록 완화한 사전 조건에 맞게 `triple_factoimp_aux`의 증명을 다듬으세요. 힌트: 경우 분석을 수행하려면 `destruct` `Hn` `as` `[(?&?)|?]`를 사용하세요.

```coq (links := 57)
Lemma triple_factoimp_aux' : ∀ (r:loc) (i n:int),
  (i = 1 ∧ n = 0) ∨ (0 ≤ i ≤ n) →
  triple (factoimp_aux r i n)
    (r ~~> facto i)
    (fun _ ⇒ r ~~> facto n).
Proof using.
  introv. induction_wf IH: (upto n) i. introv Hn.
  (* 여기를 채우세요 *) Admitted.
```

## 연습문제: 별 4개, 표준, 특히 유용 (triple\_factoimp')
%%%
tag := "Basic-lab51"
number := false
%%%

`n` `=` `0`인 경우까지 고려하도록 완화한 사전 조건에 맞게 `triple_factoimp`의 증명을 다듬으세요. 힌트: `n`이 0인지 아닌지에 대해 경우 분석을 하려면 택틱 `destruct` `(classic` `(n` `=` `0))`을 사용하세요. 다만 중복을 피하기 위해 경우 분석은 증명에서 가능한 한 늦게 수행하도록 하세요.

```coq (links := 58)
Lemma triple_factoimp' : ∀ n,
  n ≥ 0 →
  triple (factoimp n)
    \[]
    (fun r ⇒ \[r = facto n]).
Proof using. (* 여기를 채우세요 *) Admitted.
```

# 역사적 배경
%%%
tag := "Basic-lab52"
file := "Historical-Notes"
number := false
%%%

분리 논리의 핵심 아이디어는 John Reynolds가 고안했으며, 부분적으로는 그보다 앞선 {anchorRef "Bib-Burstall-1972"}[\[Burstall 1972\]]의 연구에서 영감을 받았습니다. Reynolds는 1999년 가을에 진행한 강의에서 자신의 아이디어를 발표했습니다. 제안된 규칙들은 건전하지 않은 것으로 밝혀졌지만, {anchorRef "Bib-Ishtiaq-and_O_27_Hearn_2001"}[\[Ishtiaq and O'Hearn 2001\]]이 {anchorRef "Bib-O_27_Hearn-and_Pym_1999"}[\[O'Hearn and Pym 1999\]]의 묶음 함의 논리(logic of bunched implications)와의 강한 연관성을 알아차렸고, 이로부터 건전한 프로그램 논리를 세우는 방법에 대한 아이디어가 나왔습니다. 곧이어 분리 논리에 관한 기념비적인 논문들이 CSL 워크숍 {anchorRef "Bib-O_27_Hearn_2c_-Reynolds_2c__and_Yang_2001"}[\[O'Hearn, Reynolds, and Yang 2001\]]과 LICS 학회 {anchorRef "Bib-Reynolds-2002"}[\[Reynolds 2002\]]에서 발표되었습니다.

이 파일에서 소개한 분리 논리 명세와 x-택틱을 사용한 증명 스크립트는 주로 Arthur Charguéraud가 개발한 CFML 도구(2010-2023)에서 직접 가져와 고친 것입니다. 분리 논리 술어의 표기법은 Ynot 프로젝트 {anchorRef "Bib-Chlipala-et_al_2009"}[\[Chlipala et al 2009\]]에서 도입한 표기법에서 직접 영감을 받았습니다. 참고 문헌은 {ref "Bib"}[Bib] 장을 보세요.

```coq
(* 2026-08-24 10:09 *)
```

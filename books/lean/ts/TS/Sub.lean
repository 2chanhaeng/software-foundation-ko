import SFLMeta

import TS.Stlc

import LF.CustomTactics
import LF.Typeclasses

open Verso.Genre Manual
open SFLMeta

#doc (Manual) "Sub: 서브타이핑" =>
%%%
tag := "Sub"
htmlSplit := .never
file := some "Sub"
%%%

# 개념

:::full
이제 특히 객체 지향 프로그래밍 언어의 핵심 기능인 _서브타이핑(subtyping)_을 살펴봅시다.
:::

## 동기가 되는 예

다음과 같이 정의된 두 레코드 타입을 다루는 프로그램을 작성한다고 해 봅시다.

```display
Person  = {name:String, age:Nat}
Student = {name:String, age:Nat, gpa:Nat}
```

::::full
레코드가 있는 단순 타입 람다 계산법에서 다음 항은

```display
(λ R:Person. (R.age)+1) {name="Pat", age=21, gpa=1}
```
타입을 매길 수 없습니다. 필드가 두 개인 레코드를 원하는 함수를 실제로는 필드 세 개를 제공하는 인자에 적용하는데, `app` 규칙은 적용되는 함수의 정의역 타입이 인자의 타입과 정확히 일치할 것을 요구하기 때문입니다.

하지만 이건 어리석은 일입니다. 함수가 필요로 하는 것보다 _더 나은_ 인자를 넘겨주고 있으니까요! 함수 본문이 레코드 인자 `R`로 할 수 있는 일이라고는 거기서 `age` 필드를 사영해 내는 것뿐입니다. 타입이 그 밖의 어떤 일도 허용하지 않으며, 여분의 `gpa` 필드가 있든 없든 아무런 차이가 없습니다. 그러니 직관적으로 보면 이 함수는 적어도 `age` 필드를 가진 레코드 값이라면 무엇에든 적용할 수 있어야 할 것 같습니다.

더 일반적으로 말하면, 필드가 더 많은 레코드는 그 필드 중 일부만 가진 레코드보다 "어떤 문맥에서든 적어도 그만큼은 좋습니다". 더 긴 레코드 타입에 속하는 값은 무엇이든 더 짧은 레코드 타입을 기대하는 어떤 문맥에서도 _안전하게_ 쓸 수 있다는 뜻입니다. 문맥이 더 짧은 타입의 무언가를 기대하는데 실제로는 더 긴 타입의 무언가를 주더라도 나쁜 일은 일어나지 않습니다(형식적으로 말하면 프로그램이 막히지 않습니다).

여기서 작동하는 원리를 _서브타이핑_이라고 합니다. 타입 `τ`의 값이 기대되는 어떤 문맥에서도 타입 `σ`의 값을 안전하게 쓸 수 있으면 "`σ`는 `τ`의 서브타입이다"라고 하고, `σ <: τ`로 적습니다. 서브타이핑이라는 개념은 레코드뿐 아니라 언어의 모든 타입 생성자, 즉 함수, 쌍 등에 적용됩니다.
::::

::::terse
_Problem_: In the pure STLC with records, the following term is not
typable:

```display
(λR:Person. (R.age)+1) {name="Pat",age=21,gpa=1}
```
This is a shame.
::::

::::terse
_Idea_: Introduce _subtyping_, formalizing the observation that
"some types are better than others."
::::

안전한 대체 원리:
- 타입 `τ`의 값이 기대되는 어떤 문맥에서도 타입 `σ`의 값을 안전하게 쓸 수 있으면 `σ`는 `τ`의 서브타입이며, 이를 `σ <: τ`로 적습니다.

## 서브타이핑과 객체 지향 언어

::::full
서브타이핑은 여러 프로그래밍 언어에서 근본적인 역할을 합니다. 특히 객체 지향 언어와 그 라이브러리를 설계할 때 중심이 됩니다.

Java, C# 등의 _객체_는 레코드로 생각할 수 있습니다. 이 레코드의 필드 중 일부는 함수("메서드")이고 일부는 데이터 값("필드" 또는 "인스턴스 변수")입니다. 객체 `o`의 메서드 `m`을 인자 `a₁..an`에 대해 호출하는 것은 대략 `o`에서 `m` 필드를 사영해 내어 `a₁..an`에 적용하는 것입니다.

객체의 타입을 _클래스_라고 하며, 어떤 언어에서는 _인터페이스_라고 합니다. 클래스는 그 객체가 어떤 메서드와 어떤 데이터 필드를 제공하는지 기술합니다. 클래스와 인터페이스는 _서브클래스_ 관계와 _서브인터페이스_ 관계로 서로 연결됩니다. 서브클래스(또는 서브인터페이스)에 속하는 객체는 슈퍼클래스(또는 슈퍼인터페이스)에 속하는 객체의 메서드와 필드를 모두 제공해야 하며, 거기에 더해 몇 가지를 더 제공할 수도 있습니다.

서브클래스의 객체를 슈퍼클래스의 객체 대신 쓸 수 있다는 사실은 복잡한 라이브러리를 구성할 때 대단히 편리한 유연성을 줍니다. 예를 들어 Java의 Swing 프레임워크 같은 GUI 툴킷은 추상 인터페이스 `Component`를 정의할 수 있는데, 이 인터페이스는 화면에 표시되고 사용자와 상호작용할 수 있는 그래픽 표현을 가진 모든 객체, 예컨대 전형적인 GUI의 버튼, 체크박스, 스크롤바 같은 것들의 공통 필드와 메서드를 한데 모읍니다. 그러면 이 공통 인터페이스에만 의존하는 메서드는 이 객체들 중 어느 것에든 적용할 수 있습니다.

물론 실제 객체 지향 언어에는 이 밖에도 많은 기능이 있습니다. 예를 들어 필드를 갱신할 수 있습니다. 필드와 메서드를 "private"로 선언할 수 있습니다. 클래스는 객체를 생성할 때 쓰이는 _초기화 함수_를 제공할 수 있습니다. 서브클래스의 코드는 _상속_을 통해 슈퍼클래스의 코드와 협력할 수 있습니다. 클래스는 정적 메서드와 정적 필드를 가질 수 있습니다. 기타 등등.

여기서는 단순하게 하기 위해 이런 문제는 전혀 다루지 않겠습니다. 사실 객체나 클래스에 대해서도 더는 이야기하지 않을 것입니다(관심이 있다면 {citet Bib.pierce2002}[]에 많은 논의가 있습니다). 그 대신 서브클래스/서브인터페이스 관계 뒤에 있는 핵심 개념을 STLC라는 단순화된 환경에서 공부하겠습니다.
::::

::::terse
Subtyping plays a fundamental role in OO programming
languages.

Roughly, an _object_ can be thought of as a record of
functions ("methods") and data values ("fields" or "instance
variables").

    - Invoking a method `m` of an object `o` on some arguments
      `a₁..an` consists of projecting out the `m` field of `o` and
      applying it to `a₁..an`.

The type of an object is a _class_ (or an _interface_).

Classes are related by the _subclass_ relation.

    - An object belonging to a subclass must provide all the
      methods and fields of one belonging to a superclass, plus
      possibly some more.

    - Thus a subclass object can be used anywhere a superclass
      object is expected.

    - Very handy for organizing large libraries
::::

::::terse
"Of course, real OO languages have lots of other features...
  - mutable fields
  - "private" and other visibility modifiers
  - method inheritance
  - static components
  - etc., etc.

We'll ignore all these and focus on core mechanisms.
::::

## 포섭 규칙

이 장의 목표는 (기본 확장 몇 가지를 갖춘) 단순 타입 람다 계산법에 서브타이핑을 추가하는 것입니다. 여기에는 두 단계가 있습니다.

  - 타입 사이의 이항 _서브타입 관계_를 정의합니다.

  - 서브타이핑을 고려하도록 타이핑 관계를 확장합니다.

두 번째 단계는 사실 아주 간단합니다. 타이핑 관계에 규칙 하나, 이른바 _포섭 규칙(rule of subsumption)_만 추가하면 됩니다.

```display +centered
Γ ⊢ t₁ ⦂ τ₁
 τ₁ <: τ₂
-----------  (sub)
Γ ⊢ t₁ ⦂ τ₂
```

이 규칙은 직관적으로 말해, 어떤 항에 대해 알고 있는 것 중 일부를 "잊어버려도" 괜찮다는 뜻입니다.

::::full
이를테면 `t₁`이 필드가 두 개인 레코드라는 것(예를 들어 `τ₁ = {x:α→α, y:β→β}`)을 알고 있더라도, 필드 하나만 있는 레코드를 요구하는 함수에 `t₁`을 넘길 수 있도록 필드 하나는 잊어버리기로(`τ₂ = {y:β→β}`) 할 수 있습니다.
::::

## 서브타입 관계

첫 번째 단계, 즉 관계 `σ <: τ`의 정의가 이 장의 핵심입니다. 그 정의의 각 절을 하나씩 살펴봅시다.

### 구조 규칙

먼저 특정 타입 생성자와 무관한 두 가지 "구조 규칙"을 둡니다. 하나는 _추이성_ 규칙으로, 직관적으로 말하면 `σ`가 `υ`보다 더 낫고(더 풍부하고, 더 안전하고) `υ` 역시 `τ`보다 더 나으면 `σ`는 `τ`보다 더 낫다는 뜻입니다...

```display +centered
σ <: υ
υ <: τ
------  (trans)
σ <: τ
```
... 다른 하나는 _반사성_ 규칙입니다. 어떤 타입 `τ`든 분명히 자기 자신만큼은 좋기 때문입니다.
```display +centered
------  (refl)
τ <: τ
```

### 곱

이제 곱 타입부터 시작해 개별 타입 생성자를 하나씩 살펴봅시다. 한 쌍의 각 성분이 다른 쌍의 대응하는 성분의 서브타입이면 그 쌍을 다른 쌍의 서브타입으로 봅니다.

```display +centered
     σ₁ <: τ₁
     σ₂ <: τ₂
------------------  (prod)
σ₁ × σ₂ <: τ₁ × τ₂
```

### 화살표

::::full
화살표에 대한 서브타이핑 규칙은 조금 덜 직관적입니다. 다음 타입을 가진 함수 `F`와 `G`가 있다고 해 봅시다.

```display
F : C → Student
G : (C→Person) → D
```

즉 `F`는 `Student` 타입의 레코드를 내놓는 함수이고, `G`는 인자로 `Person` 타입의 레코드를 내놓는 함수를 기대하는 (고차) 함수입니다. 또 `Student`가 `Person`의 서브타입이라고 합시다. 그러면 둘의 타입이 정확히 맞아떨어지지는 않더라도 적용 `G F`는 안전합니다. `G`가 `F`로 할 수 있는 일은 (`C` 타입의) 어떤 인자에 적용하는 것뿐이기 때문입니다. 그 결과는 실제로는 `Student`이고 `G`는 `Person`을 기대하겠지만, 이는 안전합니다. 그다음 `G`가 할 수 있는 일은 자기가 알고 있는 두 필드(`name`과 `age`)를 사영해 내는 것뿐이고, 이 필드들은 분명히 실제로 있는 필드에 포함되어 있기 때문입니다.

이 예를 보면 화살표 타입에 대한 서브타이핑 규칙은 두 화살표 타입의 결과가 서브타입 관계에 있으면 두 화살표 타입도 서브타입 관계에 있다고 말해야 할 것 같습니다.

```display +centered
     σ₂ <: τ₂
------------------  (arrow_co)
σ₁ → σ₂ <: σ₁ → τ₂
```

이를 일반화해서 두 화살표 타입의 인자도 서브타입 관계에 있을 수 있도록 할 수 있습니다.

```display +centered
     τ₁ <: σ₁
     σ₂ <: τ₂
------------------  (arrow)
σ₁ → σ₂ <: τ₁ → τ₂
```

하지만 인자 타입은 "반대 방향으로" 서브타입이라는 점에 주목하세요. `σ₁→σ₂`가 `τ₁→τ₂`의 서브타입이라고 결론 내리려면 `τ₁`이 `σ₁`의 서브타입이어야 합니다. 이를 두고 화살표 생성자는 첫 번째 인자에 대해 _반변_이고 두 번째 인자에 대해 _공변_이라고 합니다.

이를 보여 주는 예가 있습니다.
```display
F : Person → C
G : (Student → C) → D
```

적용 `G F`는 안전합니다. `G`의 본문이 `F`로 할 수 있는 일은 `Student` 타입의 어떤 인자에 적용하는 것뿐이기 때문입니다. `F`는 (적어도) `Person`의 필드를 가진 레코드를 요구하므로 이는 항상 잘 작동합니다. 따라서 `Student`가 `Person`의 서브타입이므로 `Person → C`는 `Student → C`의 서브타입입니다.

직관은 이렇습니다. 타입이 `σ₁→σ₂`인 함수 `f`가 있으면 `f`가 `σ₁` 타입의 원소를 받아들인다는 것을 압니다. 분명히 `f`는 `σ₁`의 어떤 서브타입 `τ₁`의 원소도 받아들일 것입니다. 또 `f`의 타입을 보면 이 함수가 `σ₂` 타입의 원소를 반환한다는 것도 알 수 있습니다. 이 결과들은 `σ₂`의 어떤 슈퍼타입 `τ₂`에 속하는 것으로 볼 수도 있습니다. 즉 `σ₁→σ₂` 타입의 함수 `f`는 무엇이든 `τ₁→τ₂` 타입을 가진 것으로도 볼 수 있습니다.
::::

::::terse
Suppose we have functions `F` and `G` with these types:

```display
F : C → Student
G : (C→Person) → D
```

Is it safe to allow the application `G F`?

Yes.

So we want:

```display
C→Student  <:  C→Person
```

I.e., arrow is _covariant_ in its right-hand argument.

Now suppose we have:

```display
F : Person → C
G : (Student→C) → D
```

Is it safe to allow the application `G F`?

Again yes.

So we want:

```display
Person → C  <:  Student → C
```

I.e., arrow is _contravariant_ in its left-hand argument.

Putting these together...

```display +centered
     τ₁ <: σ₁
     σ₂ <: τ₂
------------------  (arrow)
σ₁ → σ₂ <: τ₁ → τ₂
```
::::

::::quiz
`σ <: τ`이고 `υ <: δ`라고 합시다. 다음 서브타이핑 단언 중 _거짓_인 것은 무엇일까요?

    (A) `σ×υ <: τ×δ`

    (B) `τ→υ <: σ→υ`

    (C) `(σ→υ) → (σ×δ)  <:  (σ→υ) → (τ×υ)`

    (D) `(τ×υ) → δ  <:  (σ×υ) → δ`

    (E) `σ→υ <: σ→δ`
::::

:::quizSolution
(C). 바깥쪽 화살표에 `arrow` 규칙을 적용하면 남는 것은 `σ×δ <: τ×υ`이고, 이를 `prod` 규칙으로 보이려면 `δ <: υ` 관계가 필요합니다. 이는 주어진 `υ <: δ`와 반대 방향입니다.
:::

::::quiz
이번에도 `σ <: τ`이고 `υ <: δ`라고 합시다. 다음 중 옳지 않은 것은 무엇일까요?

    (A) `(τ→τ)×υ  <: (σ→τ)×δ`

    (B) `τ→υ <: σ→δ`

    (C) `(σ→υ) → (σ→δ)  <:  (τ→υ) → (τ→δ)`

    (D) `(σ→δ) → δ  <:  (τ→υ) → δ`

    (E) `σ → (δ→υ) <: σ → (υ→υ)`
::::

:::quizSolution
(C). 바깥쪽 화살표에 `arrow` 규칙을 적용하면 `σ→δ <: τ→δ`가 필요하고, 여기에 다시 `arrow` 규칙을 적용하면 `τ <: σ`가 필요합니다. 이는 주어진 `σ <: τ`와 반대 방향입니다.
:::

### 레코드

레코드 타입에 대한 서브타이핑은 어떨까요?

기본 직관은 "작은" 레코드 대신 "큰" 레코드를 쓰는 것은 언제나 안전하다는 것입니다. 즉 어떤 레코드 타입에 필드를 더 추가하면 언제나 서브타입이 됩니다. 어떤 코드가 필드 `x`와 `y`를 가진 레코드를 기대한다면, 필드 `x`, `y`, `z`를 가진 레코드를 받아도 전혀 문제가 없습니다. `z` 필드는 그냥 무시될 뿐입니다. 예를 들면 다음과 같습니다.

```display
{name:String, age:Nat, gpa:Nat} <: {name:String, age:Nat}
         {name:String, age:Nat} <: {name:String}
                  {name:String} <: {}
```

이를 레코드의 "너비 서브타이핑(width subtyping)"이라고 합니다.

레코드 타입의 필드 하나의 타입을 그 서브타입으로 바꿔서 레코드 타입의 서브타입을 만들 수도 있습니다. 어떤 코드가 `τ` 타입의 필드 `x`를 가진 레코드를 기대한다면, `σ`가 `τ`의 서브타입이기만 하면 `σ` 타입의 필드 `x`를 가진 레코드로도 만족할 것입니다. 예를 들면 다음과 같습니다.

```display
{x:Student} <: {x:Person}
```

이를 "깊이 서브타이핑(depth subtyping)"이라고 합니다.

마지막으로, 레코드 타입의 필드는 특정 순서로 적혀 있지만 그 순서는 사실 중요하지 않습니다. 예를 들면 다음과 같습니다.

```display
{name:String,age:Nat} <: {age:Nat,name:String}
```
이를 "순열 서브타이핑(permutation subtyping)"이라고 합니다.

이 요구 사항들을 레코드에 대한 서브타이핑 규칙 하나로 다음과 같이 형식화할 _수도_ 있습니다.

```display +centered
         ∀ jₖ in j₁..jₙ,
    ∃ iₚ in i₁..iₘ, such that
        jₖ=iₚ and σₚ <: τₖ
----------------------------------  (rcd)
{i₁:σ₁...iₘ:σₘ} <: {j₁:τ₁...jₙ:τₙ}
```

즉 왼쪽 레코드는 오른쪽 레코드의 필드 레이블을 모두 가져야 하고(더 가질 수도 있습니다), 공통 필드들의 타입은 서브타입 관계에 있어야 합니다.

하지만 이 규칙은 꽤 무겁고 읽기 어려워서 흔히 더 간단한 세 규칙으로 분해합니다. 이 세 규칙을 `trans`로 조합하면 똑같은 효과를 모두 얻을 수 있습니다.

첫째, 레코드 타입의 끝에 필드를 추가하면 서브타입이 됩니다.

```display +centered
              n > m
----------------------------------  (rcdWidth)
{i₁:τ₁...iₙ:τₙ} <: {i₁:τ₁...iₘ:τₘ}
```

`rcdWidth`를 쓰면 필드가 여러 개인 레코드에서 앞쪽 필드는 유지하고 뒤쪽 필드를 버릴 수 있습니다. 예를 들어 `{age:Nat,name:String} <: {age:Nat}`임을 보일 수 있습니다.

둘째, 복합 레코드 타입의 성분 안쪽에도 서브타이핑을 적용할 수 있습니다.

```display +centered
     σ₁ <: τ₁  ...  σₙ <: τₙ
----------------------------------  (rcdDepth)
{i₁:σ₁...iₙ:σₙ} <: {i₁:τ₁...iₙ:τₙ}
```

예를 들어 `rcdDepth`와 `rcdWidth`를 함께 써서 `{y:Student, x:Nat} <: {y:Person}`임을 보일 수 있습니다.

셋째, 서브타이핑은 필드의 순서를 바꿀 수 있습니다. 예를 들어 `{name:String, gpa:Nat, age:Nat} <: Person`이 성립하기를 바라지만, 아직은 이를 완전히 이루지 못했습니다. `rcdDepth`와 `rcdWidth`만으로는 레코드 타입의 _끝_에서만 필드를 버릴 수 있기 때문입니다. 그래서 다음 규칙을 추가합니다.

```display +centered
{i₁:σ₁...iₙ:σₙ}의 필드 순서를 바꾸면 {j₁:τ₁...jₙ:τₙ}
---------------------------------------------------  (rcdPerm)
        {i₁:σ₁...iₙ:σₙ} <: {j₁:τ₁...jₙ:τₙ}
```

본격적인 언어 설계에서는 이 서브타이핑 규칙을 모두 채택하지 않기로 할 수도 있다는 점은 짚어 둘 만합니다. 예를 들어 Java에서는 다음과 같습니다.

- 각 클래스 멤버(필드나 메서드)에는 인덱스 하나를 배정할 수 있으며, 서브클래스에서 멤버가 더 추가될 때마다 새 인덱스를 "오른쪽에" 덧붙입니다(즉 클래스에는 순열이 없습니다).

- 클래스는 여러 인터페이스를 구현할 수 있습니다. 이를 인터페이스의 이른바 "다중 상속"이라고 합니다(즉 인터페이스에는 순열이 허용됩니다).

- 초기 버전의 Java에서는 서브클래스가 슈퍼클래스 메서드의 인자 타입이나 결과 타입을 바꿀 수 없었습니다(즉 보는 관점에 따라 깊이 서브타이핑이 없거나, 화살표 서브타이핑이 없었습니다).

:::::full

::::exercise (rating := 2) (name := "arrow_sub_wrong") (manual := true)

서브타이핑을 잘못 정의해서 화살표 타입의 오른쪽과 왼쪽 모두에서 공변이라고 했다고 해 봅시다.

```display +centered
     σ₁ <: τ₁
     σ₂ <: τ₂
------------------  (arrowWrong)
σ₁ → σ₂ <: τ₁ → τ₂
```

다음 타입을 가진 함수 `F`와 `G`의 구체적인 예를 드세요...

```display
F : Student → Nat
G : (Person → Nat) → Nat
```

... 단, 적용 `G F`가 실행 도중에 막혀야 합니다. (비형식적 구문을 쓰세요. 적용이 막힌다는 것을 형식적으로 증명할 필요는 없습니다.)

:::solution
Answer:
```display
F = λR:Student. R.gpa
G = λF:Person→Nat. F {name="Alex",age=20}
```
:::

:::grade
`GRADE_MANUAL 2: arrow_sub_wrong`
:::

::::
:::::

### ⊤

마지막으로 서브타입 관계에 최대 원소, 즉 다른 모든 타입보다 위에 있고 (타입이 올바른) 모든 값이 속하는 타입을 두면 편리합니다. 이를 위해 새 타입 상수 `⊤`(읽을 때는 "top", 적을 때는 \⊤) 하나를 언어에 추가하고, 서브타입 관계에서 이 타입을 다른 모든 타입 위에 두는 서브타이핑 규칙을 함께 추가합니다.

```display +centered
------  (⊤)
σ <: ⊤
```

`⊤` 타입은 Java와 C#의 `Object` 타입에 해당합니다.

### 요약

요약하면, 서브타이핑이 있는 STLC는 (어떤 기본 타입 집합 위의) 순수 STLC에서 시작해 다음과 같이 만듭니다...

  - 기본 타입 `⊤` 하나를 추가하고,

  - 포섭 규칙을

```display +centered
Γ ⊢ t₁ ⦂ τ₁
 τ₁ <: τ₂
-----------  (sub)
Γ ⊢ t₁ ⦂ τ₂
```
  타이핑 관계에 추가하고,

  - 서브타입 관계를 다음과 같이 정의합니다.

```display +centered
                      σ <: υ
                      υ <: τ
                      ------                         (trans)
                      σ <: τ

                      ------                         (refl)
                      τ <: τ

                      ------                         (⊤)
                      σ <: ⊤

                     σ₁ <: τ₁
                     σ₂ <: τ₂
                ------------------                   (prod)
                σ₁ × σ₂ <: τ₁ × τ₂

                     τ₁ <: σ₁
                     σ₂ <: τ₂
                ------------------                   (arrow)
                σ₁ → σ₂ <: τ₁ → τ₂

                      n > m
        ----------------------------------           (rcdWidth)
        {i₁:τ₁...iₙ:τₙ} <: {i₁:τ₁...iₘ:τₘ}

             σ₁ <: τ₁  ...  σₙ <: τₙ
        ----------------------------------           (rcdDepth)
        {i₁:σ₁...iₙ:σₙ} <: {i₁:τ₁...iₙ:τₙ}

{i₁:σ₁...iₙ:σₙ}의 필드 순서를 바꾸면 {j₁:τ₁...jₙ:τₙ}
---------------------------------------------------  (rcdPerm)
        {i₁:σ₁...iₙ:σₙ} <: {j₁:τ₁...jₙ:τₙ}
```

::::quiz
`σ <: τ`이고 `υ <: δ`라고 합시다. 다음 서브타이핑 단언 중 거짓인 것은 무엇일까요?

  (A) `σ×υ <: ⊤`

  (B) `{i₁:σ,i₂:τ}→υ <: {i₁:σ,i₂:τ,i₃:δ}→υ`

  (C) `(σ→τ) → (⊤ → ⊤)  <:  (σ→τ) → ⊤`

  (D) `(⊤ → ⊤) → δ  <:  ⊤ → δ`

  (E) `σ → {i₁:υ,i₂:δ} <: σ → {i₂:δ,i₁:υ}`
::::

:::quizSolution
(D). `arrow` 규칙을 적용하려면 `⊤ <: ⊤→⊤` 관계가 성립해야 하지만, 왼쪽에 `⊤` 타입이 오는 규칙은 `refl`뿐이고 `⊤→⊤ ≠ ⊤`이므로 이를 유도할 방법이 없습니다.
:::

::::quiz
이것들은 어떨까요?

  (A) `{i₁:⊤} <: ⊤`

  (B) `⊤ → (⊤ → ⊤)  <:  ⊤ → ⊤`

  (C) `{i₁:τ} → {i₁:τ}  <:  {i₁:τ,i₂:σ} → ⊤`

  (D) `{i₁:τ,i₂:δ,i₃:δ} <: {i₁:σ,i₂:υ} × {i₃:δ}`

  (E) `⊤ → {i₁:υ,i₂:δ} <: {i₁:σ} → {i₂:δ,i₁:δ}`
::::

:::quizSolution
(D). 왼쪽은 레코드 타입이고 오른쪽은 곱 타입입니다. 이 두 타입 형성자를 서로 관련짓는 규칙이 없으므로, 필드 타입들이 어떻게 맞아떨어지든 레코드 타입은 결코 곱 타입의 서브타입이 될 수 없습니다.
:::

## 연습문제

:::::full

다음 "사고 연습문제"는 나중에 형식적인 연습문제로 다시 나옵니다.

::::exercise (rating := 1) (name := "subtype_instances_tf_1") (optional := true)

`σ <: τ`이고 `υ <: δ`인 타입 `σ`, `τ`, `υ`, `δ`가 있다고 합시다. 그러면 다음 서브타이핑 단언 중 어느 것이 참일까요? 각각 뒤에 _참_ 또는 _거짓_을 적으세요. (여기서 `A`, `B`, `C`는 `Bool`, `Nat` 등과 같은 기본 타입입니다.)

- `τ→σ <: τ→σ`
:::solution
      Answer: True
:::

- `⊤→υ <: σ→⊤`
:::solution
      Answer: True
:::
- `(C→C) → (A*B)  <:  (C→C) → (⊤*B)`
:::solution
      Answer: True
:::
- `τ→τ→υ <: σ→σ→δ`
:::solution
      Answer: True
:::
- `(τ→τ)→υ <: (σ→σ)→δ`
:::solution
      Answer: False
:::
- `((τ→σ)→τ)→υ <: ((σ→τ)→σ)→δ`
:::solution
      Answer: True
:::
- `σ*δ <: τ*υ`
:::solution
      Answer: False
:::
::::

::::exercise (rating := 2) (name := "subtype_order") (manual := true)
다음 타입들은 공교롭게도 서브타이핑에 대해 전순서를 이룹니다.
  - `⊤`
  - `⊤ → Student`
  - `Student → Person`
  - `Student → ⊤`
  - `Person → Student`

이 타입들을 가장 구체적인 것부터 가장 일반적인 것까지 순서대로 적으세요.

:::solution
Answer: `⊤→Student <: Person→Student <: Student→Person <: Student→⊤ <: ⊤`
:::

`⊤→⊤→Student` 타입은 이 순서에서 어디에 들어갈까요? 즉 `⊤ → (⊤ → Student)`가 위의 다섯 타입 각각과 어떻게 비교되는지 말하세요. 그중 몇몇과는 관계가 없을 수도 있습니다.

:::solution
Answer: It is less than `Student→⊤` (and `⊤`) and unrelated to the others.
:::

:::grade
`GRADE_MANUAL 2: subtype_order`
:::

::::

::::exercise (rating := 1) (name := "subtype_instances_tf_2") (manual := true)
다음 진술 중 어느 것이 참일까요? 각각 뒤에 _참_ 또는 _거짓_을 적으세요. ∀
```display
∀ σ τ,
    σ <: τ  →
    σ→σ   <:  τ→τ
```
:::solution
      Answer: False
:::
```display
∀ σ,
     σ <: υ→υ →
     ∃ τ,
        σ = τ→τ  ∧  τ <: υ
```
:::solution
      Answer: False
:::

```display
∀ σ τ₁ τ₂,
     (σ <: τ₁ → τ₂) →
     ∃ σ₁ σ₂,
        σ = σ₁ → σ₂  ∧  τ₁ <: σ₁  ∧  σ₂ <: τ₂
```

:::solution
      Answer: True
:::

```display
∃ σ, σ <: σ → σ
```
:::solution
      Answer: False
:::

```display
∃ σ, σ→σ <: σ
```

:::solution
      Answer: True
:::

```display
∀ σ τ₁ τ₂,
     σ <: τ₁×τ₂ →
     ∃ σ₁ σ₂,
        σ = σ₁×σ₂  ∧  σ₁ <: τ₁  ∧  σ₂ <: τ₂
```
:::solution
      Answer: True
:::

:::grade
`GRADE_MANUAL 1: subtype_instances_tf_2`
:::
::::

::::exercise (rating := 1) (name := "subtype_concepts_tf") (manual := true)

다음 진술 중 어느 것이 참이고 어느 것이 거짓일까요?
  - 다른 모든 타입의 슈퍼타입인 타입이 존재합니다.
:::solution
      True
:::
  - 다른 모든 타입의 서브타입인 타입이 존재합니다.
:::solution
      False
:::
  - 다른 모든 쌍 타입의 슈퍼타입인 쌍 타입이 존재합니다.
:::solution
      True
:::
  - 다른 모든 쌍 타입의 서브타입인 쌍 타입이 존재합니다.
:::solution
      False
:::
  - 다른 모든 화살표 타입의 슈퍼타입인 화살표 타입이 존재합니다.
:::solution
      False
:::
  - 다른 모든 화살표 타입의 서브타입인 화살표 타입이 존재합니다.
:::solution
      False
:::
  - 서브타입 관계에서 서로 다른 타입들로 이루어진 무한 하강 사슬이 존재합니다. 즉 모든 `σi`가 서로 다르고 각 `σ(i+1)`이 `σi`의 서브타입인 무한한 타입 수열 `σ₀`, `σ₁`, ...이 존재합니다.
:::solution
      True
:::
  - 서브타입 관계에서 서로 다른 타입들로 이루어진 무한 _상승_ 사슬이 존재합니다. 즉 모든 `σi`가 서로 다르고 각 `σ(i+1)`이 `σi`의 슈퍼타입인 무한한 타입 수열 `σ₀`, `σ₁`, ...이 존재합니다.
:::solution
      True
:::

:::grade
`GRADE_MANUAL 1: subtype_concepts_tf`
:::
::::
:::::

:::::full
::::exercise (rating := 2) (name := "proper_subtypes") (manual := true)

다음 진술은 참일까요, 거짓일까요? 답을 간단히 설명하세요. (여기와 아래에서 `A`는 임의의 기본 타입을 나타냅니다.)

```display
∀ τ,
     ¬(τ = Bool ∨ τ = A) →
     ∃ σ,
        σ <: τ  ∧  σ ≠ τ
```

:::solution
Answer: False. `τ = ⊤→Bool` is a counterexample.
:::

:::grade
`GRADE_MANUAL 2: proper_subtypes`
:::
::::

::::exercise (rating := 2) (name := "small_large_1") (manual := true)
- 다음 단언을 참으로 만드는 _가장 작은_ 타입 `τ`("가장 작은"은 서브타입 관계에서)는 무엇일까요? (기본 타입 중에 `Unit`이 있고 이 타입의 상수로 `unit`이 있다고 가정합니다.)

```display
∅ ⊢ (λP:τ×⊤. P.fst) ((λZ:A. Z), unit) ⦂ A→A
```

:::solution
```display
τ = A → A
```
:::

- 같은 단언을 참으로 만드는 _가장 큰_ 타입 `τ`는 무엇일까요?
:::solution
```display
τ = A → A
```
:::

:::grade
`GRADE_MANUAL 2: small_large_1`
:::
::::

::::exercise (rating := 2) (name := "small_large_2") (manual := true)
- 다음 단언을 참으로 만드는 _가장 작은_ 타입 `τ`는 무엇일까요?

```display
∅ ⊢ (λP:(A→A × B→B). P) ((λZ:A. Z), (λZ:B. Z)) ⦂ τ
```

:::solution
```display
τ  =  (A→A × B→B)
```

:::
   - 같은 단언을 참으로 만드는 _가장 큰_ 타입 `τ`는 무엇일까요?
:::solution
```display
τ  =  ⊤
```
:::

:::grade
`GRADE_MANUAL 2: small_large_2`
:::
::::

::::exercise (rating := 2) (name := "small_large_3") (optional := true)
- 다음 단언을 참으로 만드는 _가장 작은_ 타입 `τ`는 무엇일까요?
```display
X:A ⊢ (λP:(A×τ). (P.snd) (P.fst)) (X, λZ:A. Z) ⦂ A
```
:::solution
```display
τ = A→A
```
:::
- 같은 단언을 참으로 만드는 _가장 큰_ 타입 `τ`는 무엇일까요?

:::solution
     The same.

     Here's the reasoning in more detail:

     Clearly, `τ` must have the form `τ₁→τ₂`.

     Now we can read off the following constraints from the program:
     - `A  <:  τ₁`                 (from the application of `P.snd` to `P.fst`)
     - `τ₂  <:  A`                 (from the final result type)
     - `(A × A→A)  <:  (A × τ)`   (from the outer application)

     Inverting the last constraint tells us
```display
A→A  <:  τ₁→τ₂
```
     and hence
```display
τ₁ <: A
A <: τ₂.
```
     So
```display
τ = A→A
```
     is both the largest and the smallest type that makes
     the whole typing statement true.
:::
::::
:::::

::::quiz
다음 단언을 참으로 만드는 _가장 작은_ 타입 `τ`는 무엇일까요?

```display
X:A ⊢ (λP:(A×τ). (P.snd) (P.fst)) (X, λZ:A. Z) ⦂ A
```

   (A) `⊤`

   (B) `A`

   (C) `⊤→⊤`

   (D) `⊤→A`

   (E) `A→A`

   (F) `A→⊤`
::::

:::quizSolution
(E) `A→A`. `τ`는 화살표 타입 `τ₁→τ₂`여야 합니다. 프로그램에서 제약 조건을 읽어 내면 `A <: τ₁`(`P.snd`를 `P.fst`에 적용하는 데서), `τ₂ <: A`(결과 타입에서), 그리고 `A→A <: τ₁→τ₂`(`(A × A→A) <: (A × τ)`를 역전한 뒤 바깥쪽 적용에서)를 얻는데, 이들을 함께 놓고 보면 `τ₁ = A`이고 `τ₂ = A`일 수밖에 없습니다.
:::

::::quiz
다음 단언을 참으로 만드는 _가장 큰_ 타입 `τ`는 무엇일까요?

```display
X:A ⊢ (λP:(A×τ). (P.snd) (P.fst)) (X, λZ:A. Z) ⦂ A
```

   (A) `⊤`

   (B) `A`

   (C) `⊤→⊤`

   (D) `⊤→A`

   (E) `A→A`

   (F) `A→⊤`
::::

:::quizSolution
(E) `A→A`. 앞의 퀴즈에서처럼 제약 조건 때문에 정확히 `τ₁ = A`이고 `τ₂ = A`여야 하므로, `A→A`는 조건을 만족하는 가장 작은 타입이자 가장 큰 타입입니다.
:::

::::quiz

"`Bool` 타입에는 진서브타입(proper subtype)이 없다." (즉 `Bool`보다 작은 타입은 `Bool` 자신뿐입니다.)

(A) 참

(B) 거짓
::::

:::quizSolution
(A) 참. `Bool`은 기본 타입이고, `trans`, `⊤`, `prod`, `arrow`, `rcd` 계열 규칙 중 어느 것으로도 임의의 `σ`에 대해 `σ <: Bool`이라는 결론을 낼 수 없으므로, 적용할 수 있는 규칙은 `refl`뿐입니다.
:::

::::quiz

"`σ`, `τ₁`, `τ₂`가 `σ <: τ₁ → τ₂`인 타입이라고 하자. 그러면 `σ` 자신도 화살표 타입이다. 즉 어떤 `σ₁`과 `σ₂`에 대해 `σ = σ₁ → σ₂`이고, `τ₁` <: `σ₁`이며 `σ₂ <: τ₂`이다."

(A) 참

(B) 거짓

::::

:::quizSolution
(A) 참. 이것은 화살표 서브타이핑에 대한 역전 보조정리로, 이 장의 뒷부분에서 `sub_inversion_arrow`로 증명합니다.
:::

:::::full
::::exercise (rating := 2) (name := "small_large_4") (manual := true)

- 다음 단언을 참으로 만드는 _가장 작은_ 타입 `τ`는 (존재한다면) 무엇일까요?
```display
∃ σ,
  ∅ ⊢ (λP:(A×τ). (P.snd) (P.fst)) ⦂ σ
```
:::solution
     There is no smallest such type — any type of the form `A → σ` for some
     type `σ` will make the assertion true, but there is no smallest one of
     these (there are infinitely many and they are incomparable).
:::
   - 같은 단언을 참으로 만드는 _가장 큰_ 타입 `τ`는 무엇일까요?
:::solution
```display
τ  =  A → ⊤
```
:::

:::grade
`GRADE_MANUAL 2: small_large_4`
:::
::::

::::exercise (rating := 2) (name := "smallest_1") (manual := true)
다음 단언을 참으로 만드는 _가장 작은_ 타입 `τ`는 (존재한다면) 무엇일까요?
```display
∃ σ t,
  ∅ ⊢ (λX:τ. X X) t ⦂ σ
```

:::grade
`GRADE_MANUAL 2: smallest_1`
:::

:::solution
Answer: Any type of the form `τ = ⊤→υ` will make the assertion
true, but there is no smallest one of these: 1⊤→A→A1 and
`⊤→B→B` are both solutions, but they have no common
subtype.
:::
::::

::::exercise (rating := 2) (name := "smallest_2") (manual := true)
다음 단언을 참으로 만드는 _가장 작은_ 타입 `τ`는 무엇일까요?
```display
∅ ⊢ (λX:⊤. X) ((λZ:A. Z), (λZ:B. Z)) ⦂ τ
```

:::grade
`GRADE_MANUAL 2: smallest_2`
:::
:::solution
```display
τ  =  ⊤
```
:::
::::
:::::

:::::full
::::exercise (rating := 3) (name := "count_supertypes") (optional := true)
  레코드 타입 `{x:A, y:C→C}`의 슈퍼타입은 몇 개일까요? 즉 `{x:A, y:C→C} <: τ`를 만족하는 서로 다른 타입 `τ`는 몇 개일까요? (두 타입이 서로의 서브타입이더라도 다르게 적혀 있으면 서로 다른 타입으로 봅니다. 예를 들어 `{x:A,y:B}`와 `{y:B,x:A}`는 서로 다릅니다.)

:::solution
Answer: Nineteen!
```display
{ x:A, y:C→C }             { y:⊤, x:A }
{ x:⊤, y:C→C }             { y:⊤, x:⊤ }
{ x:A, y:C→⊤ }             { x:A }
{ x:⊤, y:C→⊤ }             { x:⊤ }
{ x:A, y:⊤ }               { y:C→C }
{ x:⊤, y:⊤ }               { y:C→⊤ }
{ y:C→C, x:A }             { y:⊤ }
{ y:C→C, x:⊤ }             { }
{ y:C→⊤, x:A }             ⊤
{ y:C→⊤, x:⊤ }
```
:::
::::

::::exercise (rating := 2) (name := "pair_permutation") (manual := true)
곱 타입에 대한 서브타이핑 규칙
```display +centered
     σ₁ <: τ₁
     σ₂ <: τ₂
------------------  (prod)
σ₁ × σ₂ <: τ₁ × τ₂
```
은 직관적으로 레코드에 대한 "깊이" 서브타이핑 규칙에 해당합니다. 이 비유를 확장하면 곱에 대해서도 다음과 같은 "순열" 규칙을
```display +centered
------------------
τ₁ × τ₂ <: τ₂ × τ₁
```
추가하는 것을 생각해 볼 수 있습니다. 이것은 좋은 생각일까요? 그 이유나 그렇지 않은 이유를 간단히 설명하세요.

:::solution
  Answer: No, since it will break preservation: `(tru,unit).1` has
  type `Unit` according to this rule, but reduces to `tru`, which
  does not have type `Unit`.
:::

:::grade
`GRADE_MANUAL 2: pair_permutation`
:::
::::
:::::

# 형식적 정의

```lean
namespace StlcSub

open scoped MyGetElem
```

위에서 논의한 내용을 형식화하는 데 필요한 정의 대부분, 특히 언어의 구문과 연산 의미론은 앞 장에서 본 것과 똑같습니다. 타이핑 관계를 포섭 규칙으로 확장하고 서브타이핑 관계에 대한 새 `inductive` 정의를 추가하기만 하면 됩니다. 먼저 똑같은 부분부터 해 봅시다.

::::full
타입과 항의 구문에는 곱을 포함하지만, 당분간 다른 곳에는 포함하지 않습니다. 아래의 `products` 연습문제에서는 값 관계, 연산 의미론, 서브타이핑 관계, 타이핑 관계의 정의를 확장하고, 진행과 보존의 증명을 확장해서 곱을 완전히 지원하도록 만들어 보라고 할 것입니다.
::::

## 핵심 정의

### 구문

::::full
이 장의 나머지 부분에서는 기본 타입, 불리언, 화살표 타입, `Unit`, `⊤`만 형식화하고, 레코드 타입은 생략하며 곱 타입은 연습문제로 남겨 둡니다. 좀 더 흥미로운 예를 위해 `String`, `Float` 등과 같은 임의의 기본 타입 집합을 추가하겠습니다. (이것들은 예를 위한 것일 뿐이므로 이 기본 타입들에 대한 연산은 굳이 추가하지 않겠지만, 쉽게 추가할 수도 있습니다.)
::::

::::terse
Omitting records, to avoid dealing with "..." stuff.
::::

```lean
inductive Ty : Type where
  | top   : Ty
  | bool  : Ty
  | base  : String → Ty
  | arrow : Ty → Ty → Ty
  | unit  : Ty
  | prod : Ty → Ty → Ty

inductive Tm : Type where
  | var : String → Tm
  | app : Tm → Tm → Tm
  | abs : String → Ty → Tm → Tm
  | tru : Tm
  | fls : Tm
  | ite : Tm → Tm → Tm → Tm
  | unit : Tm
  | pair : Tm → Tm → Tm
  | fst : Tm → Tm
  | snd : Tm → Tm
```

이 언어는 {ref "Stlc"}[Stlc] 장의 공용 `<{ ... }>` 표기법을 사용합니다. 항 자리에 오는 라틴 대문자 식별자는 {name}`Tm` 변수입니다. 타입 자리에서는 `Bool`과 `Unit`이 위에서 따로 정의한 타입을 가리키고, `A`, `Int`, `String`처럼 그 밖의 라틴 대문자 식별자는 {name}`Ty`의 기본 타입을 가리킵니다. 소문자 식별자와 그리스 문자 식별자는 스코프 안에 있는 Lean 변수를 직접 가리키며, 임의의 Lean 식을 쓰려면 `~` 안티쿼테이션(antiquotation)이 필요합니다.

::::details "표기법"
```lean
scoped syntax:50 stlcTy:51 " × " stlcTy:50 : stlcTy
scoped syntax:max " ⊤ " : stlcTy
scoped syntax:50 "if " stlcTm:51 " then " stlcTm:50
  " else " stlcTm:50 : stlcTm
scoped syntax:max " ( " stlcTm:60 " , " stlcTm:60 " ) " : stlcTm

namespace Elab

open StlcCommon
open Lean Meta Elab Term

def language : Language where
  tyType := ``Ty
  tmType := ``Tm
  arrowCtor := ``Ty.arrow
  varCtor := ``Tm.var
  appCtor := ``Tm.app
  absCtor := ``Tm.abs
  -- 나중에 정의함
  subst := `StlcSub.subst
  hasType := `StlcSub.HasType

def subTyHandler : TyElabHandler :=
  fun recur k T => do
    match T with
    | `(stlcTy| ⊤) => do
        return mkConst ``Ty.top
    | `(stlcTy| Bool) => do
        return mkConst ``Ty.bool
    | `(stlcTy| Unit) => do
        return mkConst ``Ty.unit
    | `(stlcTy| $T₁:stlcTy × $T₂:stlcTy) => do
        let T₁ ← recur T₁
        let T₂ ← recur T₂
        return mkApp2 (mkConst ``Ty.prod) T₁ T₂
    | _ => k T

/--
Make unresolved type identifiers "base types".
This must run after `commonTyHandler`
so a Lean variable `τ : Ty` is implicitly antiquoted first.
-/

def baseTyHandler : TyElabHandler :=
  fun _recur k T => do
    match T with
    | `(stlcTy| $id:ident) => do
        match classifyIdent? id with
        | some (.object, name) =>
          return mkApp (mkConst ``Ty.base) (mkStrLit name)
        | _ => k T
    | _ => k T

def tyHandlers : TyElabHandler :=
  subTyHandler.orElse
    ((commonTyHandler language).orElse baseTyHandler)

partial def elabTy : TyElab :=
  tyHandlers elabTy <| unsupportedTy language

def subTmHandler : TmElabHandler :=
  fun recur k Γ free t => do
    match t with
    | `(stlcTm| true) =>
        return (mkConst ``Tm.tru, free)
    | `(stlcTm| false) =>
        return (mkConst ``Tm.fls, free)
    | `(stlcTm| Bool) =>
        throwError "`Bool` is not a valid term."
    | `(stlcTm| Unit) =>
        throwError "`Unit` is not a valid term."
    | `(stlcTm| if $c:stlcTm then $t:stlcTm else $e:stlcTm) => do
        let (c, free) ← recur Γ free c
        let (t, free) ← recur Γ free t
        let (e, free) ← recur Γ free e
        return (mkApp3 (mkConst ``Tm.ite) c t e, free)
    | `(stlcTm| unit) =>
        return (mkConst ``Tm.unit, free)
    | `(stlcTm| ($t₁:stlcTm, $t₂:stlcTm)) => do
        let (t₁, free) ← recur Γ free t₁
        let (t₂, free) ← recur Γ free t₂
        return (mkApp2 (mkConst ``Tm.pair) t₁ t₂, free)
    | `(stlcTm| fst $t:stlcTm) => do
        let (t, free) ← recur Γ free t
        return (mkApp (mkConst ``Tm.fst) t, free)
    | `(stlcTm| snd $t:stlcTm) => do
        let (t, free) ← recur Γ free t
        return (mkApp (mkConst ``Tm.snd) t, free)
    | _ => k Γ free t

def tmHandlers : TmElabHandler :=
  subTmHandler.orElse (commonTmHandler language elabTy)

partial def elabTm : TmElab := tmHandlers elabTm unsupportedTm

def elabCtx : CtxElab :=
  elabCtxCommon language elabTy

@[scoped term_elab StlcCommon.bracket]
def elabBracket : TermElab :=
  fun stx expectedType? => do
    let `(<{ $q:stlcQuoted }>) := stx
      | throwUnsupportedSyntax
    elabQuoted language elabTy elabTm elabCtx q expectedType?

end Elab

open scoped Elab

namespace Delab

open StlcCommon Elab Delab
open Lean PrettyPrinter Delaborator

@[app_unexpander Ty.top]
private def Ty.unexpandTop : Unexpander
  | _ => `(<{ ⊤ }>)

@[app_unexpander Ty.bool]
private def Ty.unexpandBool : Unexpander
  | stx => do
      let Bool := mkObjectIdentFrom stx "Bool"
      let T ← `(stlcTy| $Bool:ident)
      `(<{ $T:stlcTy }>)

@[app_unexpander Ty.unit]
private def Ty.unexpandUnit : Unexpander
  | stx => do
      let Unit := mkObjectIdentFrom stx "Unit"
      let T ← `(stlcTy| $Unit:ident)
      `(<{ $T:stlcTy }>)

@[app_unexpander Ty.arrow]
private def Ty.unexpandArrow : Unexpander := Delab.unexpandArrow

@[app_unexpander Ty.prod]
private def Ty.unexpandProd : Unexpander
  | `($_ $T₁ $T₂) => do
      let T₁' := getTy T₁
      let T₂' := getTy T₂
      `(<{ $T₁':stlcTy × $T₂':stlcTy }>)
  | _ => throw ()

private def reservedTyNames : String → Bool
  | "Bool" | "Unit" => true
  | _ => false

@[app_unexpander Ty.base]
private def Ty.unexpandBase : Unexpander
  | stx@`($_ $s:str) => do
      let name := s.getString
      let id := mkObjectIdentFrom stx name
      match classifyIdent? id, reservedTyNames name with
      | some (.object, _), false =>
          let T ← `(stlcTy| $id:ident)
          `(<{ $T:stlcTy }>)
      | _, _ => throw ()
  | _ => throw ()

private def reservedTmNames : String → Bool
  | "true" | "false" | "Bool"
  | "Unit" | "unit" | "fst"
  | "snd" => true
  | _ => false

@[app_unexpander Tm.var]
private def Tm.unexpandVar : Unexpander :=
  Delab.unexpandVar reservedTmNames ``Tm.var

@[app_delab Tm.var]
private def Tm.delabVar : Delab := Delab.delabVar ``Tm.var

@[app_unexpander Tm.app]
private def Tm.unexpandApp : Unexpander := Delab.unexpandApp

@[app_unexpander Tm.abs]
private def Tm.unexpandAbs : Unexpander := Delab.unexpandAbs

@[app_unexpander Tm.tru]
private def Tm.unexpandTru : Unexpander
  | stx => do
      let tru := mkObjectIdentFrom stx "true"
      let t ← `(stlcTm| $tru:ident)
      `(<{ $t:stlcTm }>)

@[app_unexpander Tm.fls]
private def Tm.unexpandFls : Unexpander
  | stx => do
      let fls := mkObjectIdentFrom stx "false"
      let t ← `(stlcTm| $fls:ident)
      `(<{ $t:stlcTm }>)

@[app_unexpander Tm.ite]
private def Tm.unexpandIte : Unexpander
  | `($_ $c $t $e) => do
      let c' := getTm c
      let t' := getTm t
      let e' := getTm e
      `(<{if $c':stlcTm then $t':stlcTm else $e':stlcTm }>)
  | _ => throw ()

@[app_unexpander Tm.unit]
private def Tm.unexpandUnit : Unexpander
  | stx => do
      let unit := mkObjectIdentFrom stx "unit"
      let t ← `(stlcTm| $unit:ident)
      `(<{ $t:stlcTm }>)

@[app_unexpander Tm.pair]
private def Tm.unexpandPair : Unexpander
  | `($_ $t₁ $t₂) => do
      let t₁' := getTm t₁
      let t₂' := getTm t₂
      `(<{ ($t₁':stlcTm, $t₂':stlcTm) }>)
  | _ => throw ()

@[app_unexpander Tm.fst]
private def Tm.unexpandFst : Unexpander
  | stx@`($_ $t) => do
      let fst := mkObjectIdentFrom stx "fst"
      let t' := getTm t
      `(<{ $fst:ident $t':stlcTm }>)
  | _ => throw ()

@[app_unexpander Tm.snd]
private def Tm.unexpandSnd : Unexpander
  | stx@`($_ $t) => do
      let snd := mkObjectIdentFrom stx "snd"
      let t' := getTm t
      `(<{ $snd:ident $t':stlcTm }>)
  | _ => throw ()

end Delab
```
::::

:::hide
Checks that the extended grammar parses the way it should.

```lean -show
/-- info: <{ λ X : Nat . X }> : Tm -/
#guard_msgs in
#check <{ λ X : Nat. X }>

/-- info: <{ if X then X else X }> : Tm -/
#guard_msgs in
#check <{ if X then X else X }>

/-- info: <{ if Y X then X else X }> : Tm -/
#guard_msgs in
#check <{ if Y X then X else X }>

/-- info: <{ if Y X then X else X }> : Tm -/
#guard_msgs in
#check <{ if (Y X) then X else X }>

/-- info: <{ ( X , Y ) }> : Tm -/
#guard_msgs in
#check <{ (X , Y) }>

/-- info: <{ fst X }> : Tm -/
#guard_msgs in
#check <{ fst X }>

/-- info: <{ fst  ( X , Y ) }> : Tm -/
#guard_msgs in
#check <{ fst (X , Y) }>

/-- info: <{ λ X : Bool . λ Y : ⊤ . if X then true else false }> : Tm -/
#guard_msgs in
#check <{ λ X : Bool . λ Y : ⊤ . if X then true else false }>

/-- info: <{ Unit }> : Ty -/
#guard_msgs in
#check <{ Unit }>

/-- info: <{ A }> : Ty -/
#guard_msgs in
#check (Ty.base "A" : Ty)

/-- info: <{ A → ⊤ }> : Ty -/
#guard_msgs in
#check (<{ A → ⊤ }> : Ty)

/-- info: <{ Unit }> : Ty -/
#guard_msgs in
#check (Ty.unit : Ty)

/-- info: Ty.base "Bool" : Ty -/
#guard_msgs in
#check (Ty.base "Bool" : Ty)

/-- info: <{ Bool }> : Ty -/
#guard_msgs in
#check (Ty.bool: Ty)

```
:::

### 치환

치환의 정의는 순수 STLC와 완전히 똑같습니다.

```lean
def subst (x : String) (s : Tm) (t : Tm) : Tm :=
  match t with
  -- 순수 STLC
  | .var y =>
      if x = y then s else t
  | .abs y τ t₁ =>
      if x = y then t else <{ λ y : τ . [x := s] t₁ }>
  | .app t₁ t₂ =>
      <{ ([x := s] t₁) ([x := s] t₂) }>
  -- 유닛
  | .unit => <{ unit }>
  -- 불리언
  | .tru => <{ true }>
  | .fls => <{ false }>
  | .ite t₁ t₂ t₃ =>
      <{ if [x := s] t₁ then [x := s] t₂ else [x := s] t₃ }>

  -- `products` 연습문제를 풀 때 다음 경우들을 완성하세요
  | .pair t₁ t₂ =>
      solution!(<{ ([x := s] t₁, [x := s] t₂) }>)
  | .fst t =>
      solution!(<{ fst ([x := s] t) }>)
  | .snd t =>
      solution!(<{ snd ([x := s] t) }>)
```

:::details "표기법 구현"
```lean
open Lean PrettyPrinter in
@[app_unexpander subst]
def unexpandSubst : Unexpander := StlcCommon.Delab.unexpandSubst
```
:::

### 축약

`IsValue`와 `Step`의 정의도 마찬가지입니다.

```lean
inductive Tm.IsValue : Tm → Prop where
  | abs (x : String) (τ₂ : Ty) (t₁ : Tm) :
      IsValue <{λ x : τ₂ . t₁}>
  | tru :
      IsValue <{true}>
  | fls :
      IsValue <{false}>
  | unit :
      IsValue <{unit}>

-- `products` 연습문제를 풀 때 규칙을 더 채워 넣으세요
-- SOLUTION
  | pair (v₁ v₂ : Tm) :
      IsValue v₁ →
      IsValue v₂ →
      IsValue <{(v₁, v₂)}>

attribute [StlcSubEval] Tm.IsValue.pair
-- END SOLUTION

attribute [StlcSubEval] Tm.IsValue.abs Tm.IsValue.tru Tm.IsValue.fls
    Tm.IsValue.unit
```

```lean
section
set_option hygiene false in
local notation:40 t:41 " ⟶ " t':41 => Step t t'

inductive Step : Tm → Tm → Prop where
  -- 순수 STLC
  | appAbs (x : String) (τ₂ : Ty) (t₁ v₂ : Tm) :
      v₂.IsValue →
       <{(λ x : τ₂ . t₁) v₂}> ⟶ <{ [x := v₂] t₁ }>
  | app₁ (t₁ t₁' t₂ : Tm) :
      t₁ ⟶ t₁' →
      <{t₁ t₂}> ⟶ <{t₁' t₂}>
  | app₂ (v₁ t₂ t₂' : Tm) :
      v₁.IsValue →
      t₂ ⟶ t₂' →
      <{v₁ t₂}> ⟶ <{v₁ t₂'}>
  -- 불리언
  | ifStep (t₁ t₁' t₂ t₃ : Tm) (h : t₁ ⟶ t₁') :
      <{ if t₁ then t₂ else t₃ }> ⟶ <{ if t₁' then t₂ else t₃ }>
  | ifTrue (t₂ t₃ : Tm) :
      <{ if true then t₂ else t₃ }> ⟶ t₂
  | ifFalse (t₂ t₃ : Tm) :
      <{ if false then t₂ else t₃ }> ⟶ t₃

  -- 나중에 `products` 연습문제를 풀 때 규칙을 더 채워 넣으세요
  -- SOLUTION
  | pair₁  (t₁ t₁' t₂ : Tm) :
      t₁ ⟶ t₁' →
      <{ (t₁, t₂) }> ⟶ <{ (t₁', t₂) }>
  | pair₂ (v₁ t₂ t₂' : Tm) :
      v₁.IsValue →
      t₂ ⟶ t₂' →
      <{ (v₁, t₂) }> ⟶  <{ (v₁, t₂') }>
  | fst₁ (t t' : Tm) :
      t ⟶ t' →
      <{ fst t }> ⟶ <{ fst t' }>
  | fstPair (v₁ v₂ : Tm) :
      v₁.IsValue →
      v₂.IsValue →
      <{ fst (v₁ , v₂) }> ⟶ v₁
  | snd₁ (t t' : Tm) :
      t ⟶ t' →
      <{ snd t }> ⟶ <{ snd t' }>
  | sndPair (v₁ v₂ : Tm) :
      v₁.IsValue →
      v₂.IsValue →
      <{ snd (v₁, v₂) }> ⟶ v₂
  -- END SOLUTION
end

scoped notation:40 t:41 " ⟶ " t':41 => Step t t'
scoped notation:40 t:41 " ⟶* " t':41 => Multi Step t t'

-- 쌍에 대한 생성자를 이 목록에 꼭 추가하세요
attribute [StlcSubEval] Step.appAbs Step.app₁ Step.app₂
    Step.ifStep Step.ifTrue Step.ifFalse
-- SOLUTION
    Step.pair₁ Step.pair₂ Step.fst₁ Step.fstPair
    Step.snd₁ Step.sndPair
-- END SOLUTION
```

## 서브타이핑

::::full
이제 흥미로운 부분입니다. 먼저 서브타이핑 관계를 정의하고 그 관계의 중요한 기술적 성질 몇 가지를 이끌어 내겠습니다.

서브타이핑의 정의는 앞서 동기를 설명하며 대략 그려 본 그대로입니다.
::::

```lean
section
set_option hygiene false in
local notation:40 τ:41 " <: " τ':41 => Subtype τ τ'

inductive Subtype : Ty → Ty → Prop where
  | refl {τ : Ty} :
      τ <: τ
  | trans {σ υ τ: Ty}
      (h₁ : σ <: υ)
      (h₂ : υ <: τ) :
      σ <: τ
  | top {σ : Ty} :
      σ <: <{ ⊤ }>
  | arrow { σ₁ σ₂ τ₁ τ₂ : Ty}
      (h₁ : τ₁ <: σ₁)
      (h₂ : σ₂ <: τ₂) :
      <{ σ₁ → σ₂ }> <: <{ τ₁ → τ₂ }>

-- `products` 연습문제를 풀 때 규칙을 더 채워 넣으세요
-- SOLUTION
  | prod { σ₁ σ₂ τ₁ τ₂ : Ty}
      (h₁ : σ₁ <: τ₁)
      (h₂ : σ₂ <: τ₂) :
      <{ σ₁ × σ₂ }> <: <{ τ₁ × τ₂ }>
-- END SOLUTION
end

scoped notation:40 τ:41 " <: " τ':41 => Subtype τ τ'

attribute [StlcSubTyping] Subtype.refl Subtype.trans Subtype.top
    Subtype.arrow
-- SOLUTION
Subtype.prod
-- END SOLUTION
```

:::autogradedHole Subtype
:::

기본 타입(`Bool`과 `Base`)에 대해서는 특별한 규칙이 필요 없다는 점에 유의하세요. 기본 타입은 자동으로 (`refl`에 의해) 자기 자신의 서브타입이고 (`top`에 의해) `⊤`의 서브타입이며, 우리가 원하는 것은 그것뿐입니다.

:::::full
```lean
namespace Examples

example : <{ C → Bool }> <: <{ C → ⊤ }> := by
  solve_by_elim using StlcSubTyping
```

`Subtype` 규칙들은 "구문 지향적(syntax directed)"이지 않기 때문에(예를 들어 `⊤ <: ⊤` 꼴의 목표가 주어지면 `top` 규칙, `refl` 규칙, `trans` 규칙 중 어느 것이든 적용할 수 있습니다), 여기서는 {tactic}`apply_rules` 대신 {tactic}`solve_by_elim`을 써야 한다는 점에 유의하세요.

:::dev "Daniel Sainati (@dsainati)" PotentialImprovement
Potentially we could introduce the syntax-directed version of the subtyping judgment
here as a fix for this.
:::

::::exercise (rating := 2) (name := "subtyping_judgements") (optional := true)
이 연습문제는 언어에 곱 타입을 추가하는 일(연습문제 `products` 참고)을 적어도 파일의 이 지점까지 끝낸 뒤로 미뤄 두세요.

{ref "MoreStlc"}[MoreStlc] 장의 선택 사항 절 "레코드 인코딩하기"에서 레코드를 쌍으로 인코딩하는 방법을 설명했던 것을 떠올려 봅시다. 이 인코딩을 써서 다음 레코드 타입을 나타내는 쌍 타입을 정의하세요.

```display
Person := { name : String }
Student := { name : String ; gpa : Float }
Employee := { name : String ; ssn : Integer }
```

```lean
def person : Ty := solution!(<{ String × ⊤ }>)
def student : Ty := solution!(<{ String × (⊤ × Float) }>)
def employee : Ty := solution!(<{ String × (Integer × ⊤) }>)
```

이제 서브타입 관계의 정의를 써서 다음을 증명하세요.

```lean
example : student <: person := by
  solution!
    rw [student, person]; solve_by_elim using StlcSubTyping

example : employee <: person := by
  solution!
    rw [employee, person]; solve_by_elim using StlcSubTyping
```
::::

다음 사실들은 대부분 Lean에서 쉽게 증명할 수 있습니다. 연습문제에서 최대한 얻어 가려면 종이 위에서는 어떻게 증명하는지도 꼭 이해하세요!

::::exercise (rating := 1) (name := "subtyping_example_1") (optional := true)

```lean
example : <{ ⊤ → student }> <:  <{ (C → C) → person }> := by
  solution!
    rw [student, person]; solve_by_elim using StlcSubTyping
```
::::

::::exercise (rating := 1) (name := "subtyping_example_2") (optional := true)
```lean
example : <{ ⊤ → person }> <: <{ person → ⊤ }> := by
  solution!
    rw [person]; solve_by_elim using StlcSubTyping
```
::::

```lean
end Examples
```
:::::

## 타이핑

타이핑 관계에서 바뀐 것은 포섭 규칙 `sub`를 추가한 것뿐입니다.

```lean
abbrev Context := PartialMap String Ty
```

```lean
inductive HasType : Context → Tm → Ty → Prop where
  -- 순수 STLC
  | var (Γ : Context) (x : String) (τ₁ : Ty) (h : Γ[x] = some τ₁) :
      <{ Γ ⊢ ~(Tm.var x) ⦂ τ₁ }>
  | abs (Γ : Context) (x : String) (τ₁ τ₂ : Ty) (t₁ : Tm)
      (h : <{ x ↦ τ₂ ; Γ ⊢ t₁ ⦂ τ₁ }>) :
      <{ Γ ⊢ λ x : τ₂ . t₁ ⦂ τ₂ → τ₁ }>
  | app (Γ : Context) (τ₁ τ₂ : Ty) (t₁ t₂ : Tm)
      (h₁ : <{ Γ ⊢ t₁ ⦂ τ₂ → τ₁ }>) (h₂ : <{ Γ ⊢ t₂ ⦂ τ₂ }>) :
      <{ Γ ⊢ t₁ t₂ ⦂ τ₁ }>
  -- 불리언
  | tru (Γ : Context) :
      <{ Γ ⊢ true ⦂ Bool }>
  | fls (Γ : Context) :
      <{ Γ ⊢ false ⦂ Bool }>
  | ite (Γ : Context) (t₁ t₂ t₃ : Tm) (τ : Ty)
      (h₁ : <{ Γ ⊢ t₁ ⦂ Bool }>) (h₂ : <{ Γ ⊢ t₂ ⦂ τ }>)
      (h₃ : <{ Γ ⊢ t₃ ⦂ τ }>) :
      <{ Γ ⊢ if t₁ then t₂ else t₃ ⦂ τ }>
  -- 유닛
  | unit (Γ : Context) :
      <{ Γ ⊢ unit ⦂ Unit }>
  -- 포섭
  | sub (Γ : Context) (t₁ : Tm) (τ₁ τ₂ : Ty)
      (ht : <{ Γ ⊢ t₁ ⦂ τ₁ }>)
      (hs : τ₁ <: τ₂) :
      <{ Γ ⊢ t₁ ⦂ τ₂ }>

  -- 나중에 `products` 연습문제를 풀 때 규칙을 더 채워 넣으세요
  -- SOLUTION
  | pair (Γ : Context) (t₁ t₂ : Tm) (τ₁ τ₂ : Ty)
      (h₁ : <{ Γ ⊢ t₁ ⦂ τ₁ }>)
      (h₂ : <{ Γ ⊢ t₂ ⦂ τ₂ }>) :
      <{ Γ ⊢ (t₁, t₂) ⦂ τ₁ × τ₂ }>
  | fst (Γ : Context) (t : Tm) (τ₁ τ₂ : Ty)
      (h : <{ Γ ⊢ t ⦂ τ₁ × τ₂ }>) :
      <{ Γ ⊢ fst t ⦂ τ₁ }>
  | snd (Γ : Context) (t : Tm) (τ₁ τ₂ : Ty)
      (h : <{ Γ ⊢ t ⦂ τ₁ × τ₂ }>) :
      <{ Γ ⊢ snd t ⦂ τ₂ }>
  -- END SOLUTION

-- 여러분이 추가한 생성자를 여기에 꼭 넣으세요
attribute [StlcSubTyping] HasType.var HasType.abs HasType.app
    HasType.ite HasType.tru HasType.fls HasType.unit
-- SOLUTION
    HasType.pair HasType.fst HasType.snd
-- END SOLUTION
```

:::details "표기법 구현"
```lean
open Lean PrettyPrinter in
@[app_unexpander HasType]
def HasType.unexpand : Unexpander := StlcCommon.Delab.unexpandHasType
```
:::

`StlcSubTyping`이 붙은 생성자 목록에서 `HasType.sub`는 일부러 뺐습니다. 위의 `Subtype` 규칙들과 마찬가지로 `HasType.sub`도 구문 지향적이지 않습니다. 항 `t₁`의 모양과 상관없이 적용되고, 중간 타입 `τ₁`을 지어내도록 요구하기 때문입니다. 그래서 이 규칙을 목록에 넣으면 `apply_rules`의 탐색이 끝없이 맴돌게 됩니다. `apply_rules using StlcSubTyping`은 서브타이핑 규칙을 쓰지 않고 유도를 탐색하므로, 유도에서 이 규칙을 쓰고 싶다면 직접 적용해야 합니다.

:::::full

```lean
namespace Examples
```

다음 연습문제는 언어에 곱 타입을 추가한 뒤에 푸세요. 각 비형식적 타이핑 판단을 Lean의 형식적 진술로 적고 증명하세요.

::::exercise (rating := 1) (name := "typing_example_0") (optional := true)
```display
∅ ⊢ ((λZ:A. Z), (λZ:B. Z)) ⦂ (A→A × B→B)
```

:::solution
```lean
example :
  <{ ∅ ⊢ ((λ Z : A . Z), (λ Z : B . Z)) ⦂ ((A → A) × (B → B)) }> := by
  solution!
    apply_rules using StlcSubTyping
```
:::
::::

::::exercise (rating := 2) (name := "typing_example_1") (optional := true)

```display
∅ ⊢ (λX:(⊤ × B→B). snd X) ((λZ:A. Z), (λZ:B. Z)) ⦂ B→B
```

:::solution
```lean
example :
  <{ ∅ ⊢ (λ X : (⊤ × (B → B)) . snd X)
          ((λ Z : A . Z), (λ Z : B . Z)) ⦂ (B → B) }> := by
  solution!
    apply_rules using StlcSubTyping
    apply HasType.sub
    · apply HasType.abs; apply HasType.var; rfl
    · apply Subtype.top
```
:::
::::

::::exercise (rating := 2) (name := "typing_example_2") (optional := true)
```display
∅ ⊢ (λZ:(C→C)→(⊤ × B→B). snd (Z (λX:C. X))) (λZ:C→C. ((λZ:A. Z), (λZ:B. Z))) ⦂ B→B
```

:::solution
```lean
example :
  <{ ∅ ⊢ (λ Z : (C → C) → (⊤ × B → B) . snd (Z (λ X : C . X)))
          (λ Z : C → C . ((λ Z : A . Z), (λ Z : B . Z)))
          ⦂ (B → B) }> := by
  solution!
    apply_rules using StlcSubTyping
    apply HasType.sub
    · apply HasType.abs; apply HasType.var; rfl
    · apply Subtype.top
```
:::
::::

```lean
end Examples
```
:::::

# 성질

::::full
이 시스템에 대해 확인하고 싶은 근본적인 성질은 늘 그렇듯 진행과 보존입니다. 하지만 그 증명은 조금 더 복잡해집니다.
::::

::::terse
We want the same properties as always: progress + preservation.

- _Statements_ of these theorems don't need to change, compared
  to pure STLC

- But _proofs_ are a bit more involved, to account for the
  additional flexibility in the typing relation
::::

## 서브타이핑에 대한 역전 보조정리

타이핑 관계의 성질을 살펴보기 전에, 서브타입 관계의 결정적인 구조적 성질 두 가지를 먼저 확립해야 합니다.
  - `Bool`의 서브타입은 `Bool`뿐이고,
  - 화살표 타입의 서브타입은 모두 그 자체로 화살표 타입입니다.

:::full
이것들을 _역전 보조정리(inversion lemma)_라고 합니다. 증명에서 `inversion` 택틱과 비슷한 역할을 하기 때문입니다. 어떤 서브타이핑 진술 `σ <: τ`의 유도가 존재한다는 가설과 `σ`나 `τ`(또는 둘 다)의 모양에 대한 제약이 주어지면, 각 역전 보조정리는 이 유도가 어떤 모양이어야 하는지 추론하여 `σ`와 `τ`의 모양, 그리고 그 부분들 사이에 서브타입 관계가 존재하는지에 대해 더 많은 것을 알려 줍니다.
:::

:::terse
Formally:
:::

::::exercise (rating := 2) (name := "sub_inversion_bool") (optional := true) (checkVisibility := false)
```lean
theorem sub_inversion_bool (τ : Ty)
    (h : τ <: <{ Bool }>) : τ = Ty.bool := by
  solution!
    generalize heq : Ty.bool = σ at h
    induction h with (subst_vars; try contradiction)
    | refl => rfl
    | trans h₁ h₂ ih₁ ih₂ =>
        rw [ih₁]; apply ih₂ (by rfl)
        symm; apply ih₂ (by rfl)
```
::::

::::exercise (rating := 3) (name := "sub_inversion_arrow") (checkVisibility := false)
```lean
theorem sub_inversion_arrow {σ τ₁ τ₂ : Ty} (h : σ <: <{ τ₁ → τ₂ }>) :
    ∃ σ₁ σ₂, σ = <{ σ₁ → σ₂ }> ∧ τ₁ <: σ₁ ∧ σ₂ <: τ₂ := by
  solution!
    generalize heq : <{ τ₁ → τ₂ }> = τ at h
    induction h generalizing τ₁ τ₂ with
      (subst_vars; try contradiction)
    | refl =>
        exists τ₁, τ₂; constructor; rfl
        constructor <;> constructor
    | @arrow σ₁ σ₂ _ _ h₁ h₂ ih₁ ih₂ =>
        inversion heq; exists σ₁, σ₂
    | trans h₁ h₂ ih₁ ih₂ =>
        obtain ⟨σ₁, σ₂, _, hs₁, hs₂⟩ := ih₂ (by rfl); clear ih₂; subst_vars
        obtain ⟨σ₁', σ₂', _, hs₁', hs₂'⟩ := ih₁ (by rfl); subst_vars; clear ih₁
        exists σ₁', σ₂'; constructor; rfl; constructor
        · exact Subtype.trans hs₁ hs₁'
        · exact Subtype.trans hs₂' hs₂
```

:::gradeTheorem 3 sub_inversion_arrow
:::

::::

::::full
다른 타입들에 대해서도 _역전 보조정리_가 더 있습니다.
- `Unit`의 서브타입은 `Unit`뿐이고,
- `Base n`의 서브타입은 `Base n`뿐이며,
- `⊤`의 슈퍼타입은 `⊤`뿐입니다.
::::

:::::full
::::exercise (rating := 2) (name := "sub_inversion_unit") (optional := true)
```lean
theorem sub_inversion_unit {τ : Ty}
    (h : τ <: <{ Unit }>) : τ = Ty.unit := by
  solution!
    generalize heq : Ty.unit = σ at h
    induction h with (subst_vars; try contradiction)
    | refl => rfl
    | trans h₁ h₂ ih₁ ih₂ =>
        rw [ih₁]; apply ih₂ (by rfl)
        symm; apply ih₂ (by rfl)
```
::::

::::exercise (rating := 2) (name := "sub_inversion_base") (optional := true)
```lean
theorem sub_inversion_base {τ : Ty} {s : String}
    (h : τ <: Ty.base s) : τ = Ty.base s := by
  solution!
    generalize heq : Ty.base s = σ at h
    induction h with (subst_vars; try contradiction)
    | refl => rfl
    | trans h₁ h₂ ih₁ ih₂ =>
        rw [ih₁]; apply ih₂ (by rfl)
        symm; apply ih₂ (by rfl)
```
::::

::::exercise (rating := 2) (name := "sub_inversion_top") (optional := true)
```lean
theorem sub_inversion_top {τ : Ty}
    (h : Ty.top <: τ) : τ = Ty.top := by
  solution!
    generalize heq : Ty.top = σ at h
    induction h with (subst_vars; try contradiction)
    | refl => rfl
    | top => rfl
    | trans h₁ h₂ ih₁ ih₂ =>
        rw [ih₂]; apply ih₁ (by rfl)
        symm; apply ih₁ (by rfl)
```
::::
:::::

::::full
`products` 연습문제를 풀 때, 곱에 대한 역전 보조정리를 여기에 추가하세요.
```lean
-- SOLUTION
theorem sub_inversion_prod {σ τ₁ τ₂ : Ty} (h : σ <: <{ τ₁ × τ₂ }>) :
    ∃ σ₁ σ₂, σ = <{ σ₁ × σ₂ }> ∧ σ₁ <: τ₁ ∧ σ₂ <: τ₂ := by
  solution!
    generalize heq : <{ τ₁ × τ₂ }> = υ at h
    induction h generalizing τ₁ τ₂ with
      (subst_vars; try contradiction)
    | refl =>
        exists τ₁, τ₂; constructor; rfl
        constructor <;> constructor
    | @prod σ₁ σ₂ _ _ h₁ h₂ ih₁ ih₂ =>
        inversion heq; exists σ₁, σ₂
    | trans h₁ h₂ ih₁ ih₂ =>
        obtain ⟨σ₁, σ₂, _, hs₁, hs₂⟩ := ih₂ (by rfl); clear ih₂; subst_vars
        obtain ⟨σ₁', σ₂', _, hs₁', hs₂'⟩ := ih₁ (by rfl); subst_vars; clear ih₁
        exists σ₁', σ₂'; constructor; rfl; constructor
        · exact Subtype.trans hs₁' hs₁
        · exact Subtype.trans hs₂' hs₂
-- END SOLUTION
```
::::

## 정준형

:::full
진행 정리, 즉 타입이 올바르면서 값이 아닌 항은 언제나 한 단계 진행할 수 있다는 정리의 증명은 크게 바꿀 필요가 없습니다. 작은 부분 하나만 다듬으면 됩니다. 문제의 항이 적용 `t₁ t₂`이고 `t₁`과 `t₂`가 모두 값인 경우를 따질 때, `abs` 축약 규칙을 적용하려면 `t₁`이 람다 추상화의 _꼴_이라는 것을 알아야 합니다. 보통의 STLC에서는 이것이 자명합니다. `t₁`이 함수 타입 `τ₁₁→τ₁₂`를 가진다는 것을 알고 있고, 값에 함수 타입을 부여하는 데 쓸 수 있는 규칙은 `abs` 규칙 하나뿐이며, 이 규칙의 결론 모양 때문에 `t₁`은 추상화일 수밖에 없습니다.

서브타이핑이 있는 STLC에서는 이 추론이 그대로 통하지 않습니다. 값이 함수 타입을 가진다는 것을 보이는 데 쓸 수 있는 규칙이 하나 더 있기 때문입니다. 바로 포섭입니다. 다행히 이 가능성 때문에 크게 달라지는 것은 없습니다. `Γ ⊢ t₁ ⦂ τ₁₁→τ₁₂`를 보이는 데 마지막으로 쓰인 규칙이 포섭이라면, 주어가 똑같이 `t₁`인 어떤 _하위_ 유도가 있으므로, 결국 `abs`를 쓰는 지점에 다다를 때까지 귀납법으로 추론해 내려가면 됩니다.

이 추론을 다음 보조정리로 묶어 둡니다. 이 보조정리는 함수 타입의 가능한 "정준형(canonical forms)", 즉 값을 알려 줍니다.
:::

:::terse
The proof of progress uses facts of the form "every value
belonging to an arrow type is an abstraction."

In the pure STLC, such facts are "immediate from the
definition" (formally, they follow directly by {tactic}`inversion`).

With subtyping, they require real proofs by induction...
:::

::::exercise (rating := 3) (name := "canonical_forms_of_arrow_types") (optional := true) (checkVisibility := false)
```lean
theorem canonical_forms_of_arrow_types {Γ : Context} {t : Tm}
    {τ₁ τ₂ : Ty} (ht : <{ Γ ⊢ t ⦂ τ₁ → τ₂ }>) (hv : t.IsValue) :
    ∃ x σ₁ t₂, t = <{λ x : σ₁ . t₂}> := by
  solution!
    generalize heq : <{ τ₁ → τ₂ }> = τ at ht
    induction ht generalizing τ₁ τ₂ with
      (subst_vars; try contradiction)
    | abs Γ x τ₁ τ₂ t₁ h ih => inversion heq; exists x, τ₂, t₁
    | sub Γ t₁ τ₁ τ₂ ht hs ih =>
        obtain ⟨σ₁, σ₂, _, hs₁, hs₂⟩ := sub_inversion_arrow hs
        subst_vars
        exact ih hv rfl
```
::::

마찬가지로 `Bool` 타입의 정준형은 상수 `tru`와 `fls`입니다.

```lean
theorem canonical_forms_of_bool {Γ : Context} {t : Tm}
    (ht : <{ Γ ⊢ t ⦂ Bool }>) (hv : t.IsValue) :
    t = <{ true }> ∨ t = <{ false }> := by

  generalize heq : Ty.bool = τ at ht
  induction ht with (subst_vars; first | trivial | try lia)
  | sub Γ t₁ τ₁ τ₂ ht hs ih =>
    apply sub_inversion_bool at hs; subst_vars
    apply ih hv
    rfl
```

:::::full
`products` 연습문제를 풀 때, 곱에 대한 정준형 보조정리를 여기에 추가하세요.

```lean
-- SOLUTION
theorem canonical_forms_of_product_types {Γ : Context} {t : Tm} {τ₁ τ₂ : Ty}
  (ht : <{ Γ ⊢ t ⦂ τ₁ × τ₂ }>)
  (hv : t.IsValue) :
  ∃ t₁ t₂, t = <{ (t₁, t₂) }> := by
    generalize heq : <{ τ₁ × τ₂ }> = τ at ht
    induction ht generalizing τ₁ τ₂ with (subst_vars; try contradiction)
    | pair Γ t₁ t₂ τ₁ τ₂ h ih => inversion heq; exists t₁, t₂
    | sub Γ t₁ τ₁ τ₂ ht hs ih =>
        obtain ⟨σ₁, σ₂, _, hs₁, hs₂⟩ := sub_inversion_prod hs; subst_vars
        apply ih hv
        rfl
-- END SOLUTION
```
:::::

## 진행

:::::full
이제 진행 정리의 증명은 순수 STLC에서와 똑같은 방식으로 이루어집니다. 다만 몇 군데에서 정준형 보조정리를 사용합니다...

_정리_ (진행): 임의의 항 `t`와 타입 `τ`에 대해 `∅ ⊢ t ⦂ τ`이면, `t`는 값이거나 어떤 항 `t'`에 대해 `t ⟶ t'`입니다.

_증명_: `∅ ⊢ t ⦂ τ`인 `t`와 `τ`가 주어졌다고 합시다. 타이핑 유도에 대한 귀납법으로 진행합니다.

`abs`, `unit`, `tru`, `fls` 경우는 자명합니다. 추상화, `unit`, `true`, `false`는 이미 값이기 때문입니다. `var` 경우는 빈 문맥에서는 변수에 타입을 매길 수 없으므로 공허하게 성립합니다. 나머지 경우들이 더 흥미롭습니다.

- 타이핑 유도의 마지막 단계에서 규칙 `app`을 썼다면, `t = t₁ t₂`, `τ = τ₂`, `∅ ⊢ t₁ ⦂ τ₁ → τ₂`, `∅ ⊢ t₂ ⦂ τ₁`을 만족하는 항 `t₁`, `t₂`와 타입 `τ₁`, `τ₂`가 있습니다. 게다가 귀납 가설에 따라 `t₁`은 값이거나 한 단계 진행하고, `t₂`도 값이거나 한 단계 진행합니다. 따져 볼 가능성은 세 가지입니다.

  - 첫째, 어떤 항 `t₁'`에 대해 `t₁ ⟶ t₁'`이라고 합시다. 그러면 `app₁'`에 의해 `t₁ t₂ ⟶ t₁' t₂`입니다.

  - 둘째, `t₁`은 값이고 어떤 항 `t₂'`에 대해 `t₂ ⟶ t₂'`이라고 합시다. 그러면 `t₁`이 값이므로 규칙 `app₂`에 의해 `t₁ t₂ ⟶ t₁ t₂'`입니다.

  - 셋째, `t₁`과 `t₂`가 모두 값이라고 합시다. 화살표 타입에 대한 정준형 보조정리에 따라 `t₁`은 어떤 `x`, `σ₁`, `s₂`에 대해 `λ x : σ₁ . s₂` 꼴임을 압니다. 그러면 `t₂`가 값이므로 `appAbs`에 의해 `(λ x : σ₁ . s₂) t₂ ⟶ [x := t₂] s₂`입니다.

- 유도의 마지막 단계에서 규칙 `if`를 썼다면, `∅ ⊢ t₁ ⦂ Bool`, `∅ ⊢ t₂ ⦂ τ`, `∅ ⊢ t₃ ⦂ τ`이면서 `t = if t₁ then t₂ else t₃`인 항 `t₁`, `t₂`, `t₃`가 있습니다. 게다가 귀납 가설에 따라 `t₁`은 값이거나 한 단계 진행합니다.

    - `t₁`이 값이면, 불리언에 대한 정준형 보조정리에 따라 `t₁ = true`이거나 `t₁ = false`입니다. 어느 경우든 `t`는 규칙 `ifTrue`나 `ifFalse`를 써서 한 단계 진행할 수 있습니다.

    - `t₁`이 한 단계 진행할 수 있으면, 규칙 `if`에 의해 `t`도 한 단계 진행할 수 있습니다.

- 유도의 마지막 단계가 `sub`에 의한 것이라면, `τ₁ <: τ₂`이고 `∅ ⊢ t₁ ⦂ τ₁`인 타입 `τ₂`가 있습니다. 원하는 결과는 정확히 타이핑 하위 유도에 대한 귀납 가설입니다.
:::::

형식적으로는 다음과 같습니다.

```lean
theorem progress (t : Tm) (τ : Ty) (h : <{ ∅ ⊢ t ⦂ τ }>) :
    t.IsValue ∨ ∃ t', t ⟶ t' := by
  generalize heq : (∅ : Context) = Γ at h
  induction h with (subst_vars; first
    | contradiction
    -- `t`가 명백히 값인 경우를 처리합니다
    | try (left; constructor; done)
  )
  | app Γ τ₁ τ₂ t₁ t₂ h₁ h₂ ih₁ ih₂ =>
      right; cases ih₁ (by rfl) with
      -- t₁이 값인 경우
      | inl ht₁ =>
        cases ih₂ (by rfl) with
        -- t₂가 값인 경우
        | inl ht₂ =>
          apply canonical_forms_of_arrow_types at h₁
          let ⟨x, σ, v, hv⟩ := h₁ ht₁
          exists <{ [x := t₂] v }>; simp [hv]
          apply_rules using StlcSubEval
        -- t₂가 값이 아닌 경우
        | inr ht₂ =>
          obtain ⟨t₂', ht₂⟩ := ht₂
          exists <{t₁ t₂'}>; apply_rules using StlcSubEval
      -- t₁이 값이 아닌 경우
      | inr ht₁ =>
        obtain ⟨t₁', ht₁⟩ := ht₁
        exists <{t₁' t₂}>; apply_rules using StlcSubEval
  | ite Γ t₁ t₂ t₃ τ h₁ h₂ h₃ ih₁ ih₂ ih₃ =>
    right; cases ih₁ (by rfl) with
    -- t₁이 값인 경우
    | inl ht₁ =>
      apply canonical_forms_of_bool at h₁
      obtain h₁ | h₁ := h₁ ht₁ <;> subst_vars
      · exists t₂; apply_rules using StlcSubEval
      · exists t₃; apply_rules using StlcSubEval
    -- t₁이 값이 아닌 경우
    | inr ht₁ =>
      obtain ⟨t₁', ht₁⟩ := ht₁
      exists <{if t₁' then t₂ else t₃}>; apply_rules using StlcSubEval
  | sub Γ t₁ τ₁ τ₂ ht hs ih => apply ih; rfl
-- 곱에 대한 경우는 나중에 여기에 채우세요
-- SOLUTION
  | pair Γ t₁ t₂ τ₁ τ₂ h₁ h₂ ih₁ ih₂ =>
      cases ih₁ (by rfl) with
      -- t₁이 값인 경우
      | inl ht₁ =>
        cases ih₂ (by rfl) with
        -- t₂가 값인 경우
        | inl ht₂ =>
          left; apply_rules using StlcSubEval
        -- t₂가 값이 아닌 경우
        | inr ht₂ =>
          obtain ⟨t₂', ht₂⟩ := ht₂
          right; exists <{(t₁, t₂')}>; apply_rules using StlcSubEval
      -- t₁이 값이 아닌 경우
      | inr ht₁ =>
        obtain ⟨t₁', ht₁⟩ := ht₁
        right; exists <{(t₁', t₂)}>; apply_rules using StlcSubEval
  | fst Γ t τ₁ τ₂ h ih =>
      right; cases ih (by rfl) with
      -- t₁이 값인 경우
      | inl ht₁ =>
        apply canonical_forms_of_product_types at h
        obtain ⟨v₁, v₂, hv⟩ := h ht₁; rw [hv]; subst_vars; inversion ht₁
        exists v₁; apply_rules using StlcSubEval
      -- t₁이 값이 아닌 경우
      | inr ht₁ =>
        obtain ⟨t₁', ht₁⟩ := ht₁
        exists <{fst t₁'}>; apply_rules using StlcSubEval
  | snd Γ t τ₁ τ₂ h ih =>
      right; cases ih (by rfl) with
      -- t₁이 값인 경우
      | inl ht₁ =>
        apply canonical_forms_of_product_types at h
        obtain ⟨v₁, v₂, hv⟩ := h ht₁; rw [hv]; subst_vars; inversion ht₁
        exists v₂; apply_rules using StlcSubEval
      -- t₁이 값이 아닌 경우
      | inr ht₁ =>
        obtain ⟨t₁', ht₁⟩ := ht₁
        exists <{snd t₁'}>; apply_rules using StlcSubEval
-- END SOLUTION
```

## 타이핑에 대한 역전 보조정리

::::full
서브타이핑이 추가되면 보존 정리의 증명도 조금 더 복잡해집니다. 위의 "서브타이핑에 대한 역전 보조정리"와 마찬가지로, 타이핑 관계에 대한 여러 사실이 순수 STLC에서는 정의로부터 바로 나오지만(형식적으로는 {tactic}`inversion` 택틱으로 바로 얻을 수 있지만), 서브타이핑이 있으면 같은 `HasType` 진술을 유도하는 방법이 여러 가지이므로 제대로 된 증명이 필요하기 때문입니다.

다음 역전 보조정리는 주어가 추상화인 어떤 타이핑 진술 `Γ ⊢ λ x : σ₁ . t₂ ⦂ τ`의 유도가 있다면, 본문 `t₂`에 타입을 부여하는 하위 유도가 반드시 있다는 것을 알려 줍니다.
::::

::::terse
We also need to prove an inversion lemma corresponding to a
structural fact about the typing relation that is "obvious from
the definition" in pure STLC.
::::

::::full
_보조정리_: `Γ ⊢ λ x : σ₁ . t₂ ⦂ τ`이면, `x ↦ σ₁ ;  Γ ⊢ t₂ ⦂ σ₂`이고 `σ₁ → σ₂ <: τ`인 타입 `σ₂`가 있습니다.

  이 보조정리가 "그러면 `τ` 자체가 화살표 타입이다"라고 말하지 _않는다_는 점에 주목하세요. 그렇게 말하고 싶은 유혹이 들지만, 그것은 거짓입니다! (왜일까요?)
::::

::::terse
_Lemma_: If `Γ ⊢ λ x : σ₁ . t₂ ⦂ τ`, then there is a type `σ₂`
  such that `x ↦ σ₁ ;  Γ ⊢ t₂ ⦂ σ₂` and `σ₁ → σ₂ <: τ`.
::::

_증명_: `Γ`, `x`, `σ₁`, `t₂`, `τ`가 위와 같이 주어졌다고 합시다. `Γ ⊢ λ x : σ₁ . t₂ ⦂ τ`의 유도에 대한 귀납법으로 진행합니다. `var`와 `app` 경우는 공허하게 성립합니다. 이 규칙들로는 구문상의 추상화에 타입을 부여할 수 없기 때문입니다.

  - 유도의 마지막 단계에서 `abs`를 썼다면, `τ = σ₁ → τ₁₂`이고 `x ↦ σ₁; Γ ⊢ t₂ ⦂ τ₁₂`인 타입 `τ₁₂`가 있습니다. `σ₂`로 `τ₁₂`를 고르면 필요한 것을 얻습니다. `σ₁ → τ₁₂ <: σ₁ → τ₁₂`는 {tactic}`rfl`로부터 나오기 때문입니다.

  - 유도의 마지막 단계에서 `sub`를 썼다면, `σ <: τ`이고 `Γ ⊢ λx : σ₁. t₂ ⦂ σ`인 타입 `σ`가 있습니다. 타이핑 하위 유도에 대한 귀납 가설에 따르면 `σ₁ → σ₂ <: σ`이고 `x↦σ₁; Γ ⊢ t₂ ⦂ σ₂`인 타입 `σ₂`가 있습니다. 타입 `σ₂`를 고르면 필요한 것을 얻습니다. 그러면 `trans`에 의해 `σ₁ → σ₂ <: τ`가 따라 나오기 때문입니다.

형식적으로는 다음과 같습니다.

```lean
theorem typing_inversion_abs {Γ : Context} {x : String} {σ₁ : Ty}
  {t₂ : Tm} {τ : Ty}
  (h : <{ Γ ⊢ λ x : σ₁ . t₂ ⦂ τ }>) :
    ∃ σ₂, <{ σ₁ → σ₂ }> <: τ ∧ <{ x ↦ σ₁ ; Γ ⊢ t₂ ⦂ σ₂ }> := by

  generalize heq : <{ λ x : σ₁ . t₂ }> = t at h
  induction h with (subst_vars; try contradiction)
  | abs Γ x τ₁ τ₂ t₁ h i =>
      inversion heq; exists τ₁; solve_by_elim using StlcSubTyping
  | sub Γ t₁ τ₁ τ₂ ht hs ih =>
      obtain ⟨σ₂, hs', ht'⟩ := ih (by rfl)
      exists σ₂; solve_by_elim using StlcSubTyping
```

:::terse
Similarly:
:::

:::::full
::::exercise (rating := 3) (name := "typing_inversion_var") (optional := true)
```lean
theorem typing_inversion_var {Γ : Context} {x : String} {τ : Ty}
  (h : <{ Γ ⊢ ~(.var x) ⦂ τ }>) :
  ∃ σ, Γ[x] = some σ ∧ σ <: τ := by

  solution!
    generalize heq : Tm.var x = t at h
    induction h with (subst_vars; try contradiction)
    | var Γ y τ₁ h => inversion heq; solve_by_elim using StlcSubTyping
    | sub Γ t₁ τ₁ τ₂ ht hs ih =>
        obtain ⟨σ₂, hs', ht'⟩ := ih (by rfl)
        exists σ₂; solve_by_elim using StlcSubTyping
```
::::
:::::

:::::full
::::exercise (rating := 3) (name := "typing_inversion_app") (optional := true)
```lean
theorem typing_inversion_app {Γ : Context} {t₁ t₂ : Tm} {τ₂ : Ty}
  (h : <{ Γ ⊢ t₁ t₂ ⦂ τ₂ }>) :
  ∃ τ₁, <{ Γ ⊢ t₁ ⦂ τ₁ → τ₂ }> ∧ <{ Γ ⊢ t₂ ⦂ τ₁ }> := by
  solution!
    generalize heq : <{ t₁ t₂ }> = t at h
    induction h with (subst_vars; try contradiction)
    | app => inversion heq; solve_by_elim using StlcSubTyping
    | sub Γ t₁ τ₁ τ₂ ht hs ih =>
        obtain ⟨σ₂, hs', ht'⟩ := ih (by rfl)
        exists σ₂; constructor <;> try assumption
        apply HasType.sub _ _ _ _ hs'
        solve_by_elim using StlcSubTyping
```
::::
:::::

```lean
theorem typing_inversion_unit (Γ : Context) (τ : Ty)
  (h : <{ Γ ⊢ unit ⦂ τ }>) :
  <{ Unit }> <: τ := by

  generalize heq : Tm.unit = t at h
  induction h with (subst_vars; try contradiction)
  | unit => inversion heq; solve_by_elim using StlcSubTyping
  | sub Γ t₁ τ₁ τ₂ ht hs ih =>
      specialize ih (by rfl)
      solve_by_elim using StlcSubTyping
```

-- 곱 연습문제에 이르면 곱에 대한 보조정리를 여기에 추가하세요

```lean
-- SOLUTION
theorem typing_inversion_pair {Γ : Context} {t₁ t₂ : Tm} {τ : Ty}
  (h : <{ Γ ⊢ (t₁, t₂) ⦂ τ }>) :
  ∃ τ₁ τ₂, <{ τ₁ × τ₂ }> <: τ ∧ <{ Γ ⊢ t₁ ⦂ τ₁ }> ∧
    <{ Γ ⊢ t₂ ⦂ τ₂ }> := by

    generalize heq : <{ (t₁, t₂) }> = t at h
    induction h generalizing t₁ t₂ with (subst_vars; try contradiction)
    | pair Γ t₁ t₂ τ₁ τ₂ h₁ h₂ ih₁ ih₂ =>
        inversion heq; exists τ₁, τ₂
        solve_by_elim using StlcSubTyping
    | sub Γ t₁ τ₁ τ₂ ht hs ih =>
      obtain ⟨σ₁, σ₂, hs', ht₁, ht₂⟩ := ih rfl
      exists σ₁, σ₂; solve_by_elim (maxDepth := 10) using StlcSubTyping

theorem typing_inversion_fst {Γ : Context} {t : Tm} {τ: Ty}
  (h : <{ Γ ⊢ fst t ⦂ τ }>) :
  ∃ τ₁ τ₂,
    τ₁ <: τ ∧ <{ Γ ⊢ t ⦂ τ₁ × τ₂ }> := by

  generalize heq : <{ fst t }> = t' at h
  induction h generalizing t with (subst_vars; try contradiction)
    | fst Γ t τ₁ τ₂ h ih =>
        inversion heq; exists τ₁, τ₂
        solve_by_elim using StlcSubTyping
    | sub Γ t₁ τ₁ τ₂ ht hs ih =>
      obtain ⟨σ₁, σ₂, hs', ht'⟩ := ih (by rfl)
      exists σ₁, σ₂; solve_by_elim using StlcSubTyping

theorem typing_inversion_snd {Γ : Context} {t : Tm} {τ: Ty}
  (h : <{ Γ ⊢ snd t ⦂ τ }>) :
  ∃ τ₁ τ₂,
    τ₂ <: τ ∧ <{ Γ ⊢ t ⦂ τ₁ × τ₂ }> := by

  generalize heq : <{ snd t }> = t' at h
  induction h generalizing t with (subst_vars; try contradiction)
  | snd Γ t τ₁ τ₂ h ih =>
      inversion heq; exists τ₁, τ₂; solve_by_elim using StlcSubTyping
  | sub Γ t₁ τ₁ τ₂ ht hs ih =>
    obtain ⟨σ₁, σ₂, hs', ht'⟩ := ih (by rfl)
    exists σ₁, σ₂; solve_by_elim using StlcSubTyping
-- END SOLUTION
```

타이핑에 대한 역전 보조정리와 화살표 타입 사이의 서브타이핑에 대한 역전 보조정리를 묶어서, 아래에서 실제로 필요한 것을 정확히 알려 주는 유용한 "조합 보조정리"로 만들 수 있습니다.

```lean
theorem abs_arrow {x : String} {t₂ : Tm} {σ₁ τ₁ τ₂ : Ty}
  (h : <{ ∅ ⊢ λ x : σ₁ . t₂ ⦂ τ₁ → τ₂ }> ) :
  τ₁ <: σ₁ ∧ <{ x ↦ σ₁ ; ∅ ⊢ t₂ ⦂ τ₂ }> := by
    obtain ⟨σ₂, hs, ht⟩ := typing_inversion_abs h; clear h
    obtain ⟨_, _, heq, hs₁, hs₂⟩ := sub_inversion_arrow hs; clear hs
    inversion heq; constructor
    · solve_by_elim using StlcSubTyping
    · apply HasType.sub <;> solve_by_elim using StlcSubTyping
```

## 약화

약화 보조정리는 순수 STLC에서와 같은 방식으로 증명합니다. 다만 `sub` 경우는 예외로, `sub` 규칙을 직접 써 주어야 합니다.

```lean
theorem weakening {Γ Γ' : Context} {t : Tm} {τ: Ty}
    (hi : Γ ⊆ Γ')
    (ht : <{ Γ ⊢ t ⦂ τ }>) :
     <{ Γ' ⊢ t ⦂ τ }> := by
  induction ht generalizing Γ' with
    (try apply_rules [PartialMap.update_subset] using StlcSubTyping)
  | sub Γ t₁ τ₁ τ₂ ht hs ih =>
    apply HasType.sub <;> solve_by_elim using StlcSubTyping

theorem weakening_empty {Γ : Context} {t : Tm} {τ: Ty}
    (ht :<{ ∅ ⊢ t ⦂ τ }>) :
    <{ Γ ⊢ t ⦂ τ }> := by
  apply weakening (Γ := ∅)
  · intros x b contra
    contradiction
  · assumption
```

## 치환

:::full
서브타이핑이 관련되어 있으면 대체로 항이 아니라 타이핑 유도에 대한 귀납법으로 증명하는 편이 더 쉽습니다. _치환 보조정리_는 순수 STLC에서처럼 증명하되, 이번에는 타이핑 유도에 대한 귀납법을 씁니다({ref "StlcProp"}[StlcProp] 장의 연습문제 `substitution_preserves_typing_from_typing_ind`를 참고하세요).
:::

:::terse
The _substitution lemma_ is stated exactly as in pure STLC.

The proof is also the same except that here it is easier to use
induction on typing derivations rather than on terms.
:::

```lean
theorem substitution_preserves_typing {Γ : Context} {x : String}
    {τ₁ : Ty} {t v : Tm} {τ : Ty}
    (ht : <{ x ↦ τ₁ ; Γ ⊢ t ⦂ τ }>)
    (hv : <{ ∅ ⊢ v ⦂ τ₁ }>) :
    <{ Γ ⊢ [x := v] t ⦂ τ }> := by

  generalize heq : x →ₚ τ₁ ; Γ = Γ' at ht
  induction ht generalizing x Γ with (
    subst_vars; try rw [subst];
    try (apply_rules using StlcSubTyping; done))
  | var Γ y σ h =>
      by_cases h₁ : x = y
      · subst h₁; simp at h; subst h;
        apply weakening_empty at hv
        simp; assumption
      · rw [PartialMap.update_neq] at h <;> simp_all
        apply_rules using StlcSubTyping
  | abs _ y _ _ _ h ih =>
      by_cases h₁ : x = y
      · simp_all [PartialMap.update_shadow]
        apply_rules using StlcSubTyping
      · simp_all; constructor; apply ih
        rw [PartialMap.update_permute]; lia
  | sub Γ t₁ τ₁ τ₂ ht hs ih =>
      apply HasType.sub <;> solve_by_elim using StlcSubTyping
```

## 보존

이제 보존 정리의 증명은 앞 장들에서와 거의 같은 방식으로 이루어집니다. 적절한 지점에서 치환 보조정리를 쓰고, 위의 역전 보조정리를 써서 타이핑 가정으로부터 구조적인 정보를 뽑아냅니다.

_정리_ (보존): `t`, `t'`이 항이고 `τ`가 타입이며 `∅ ⊢ t ⦂ τ`이고 `t ⟶ t'`이면, `∅ ⊢ t' ⦂ τ`입니다.

_증명_: `∅ ⊢ t ⦂ τ`인 `t`와 `τ`가 주어졌다고 합시다. 이 타이핑 유도의 구조에 대한 귀납법으로 진행합니다. `abs`, `unit`, `tru`, `fls` 경우는 추상화와 상수가 한 단계 진행하지 않으므로 공허하게 성립합니다. `var` 경우도 문맥이 비어 있으므로 공허하게 성립합니다.

  - 유도의 마지막 단계가 `app`에 의한 것이라면, `t = t₁ t₂`, `τ = τ₂`, `∅ ⊢ t₁ ⦂ τ₁ → τ₂`, `∅ ⊢ t₂ ⦂ τ₁`을 만족하는 항 `t₁`, `t₂`와 타입 `τ₁`, `τ₂`가 있습니다.

    단계 관계의 정의에 따르면 `t₁ t₂`가 한 단계 진행하는 방법은 세 가지입니다. `app₁'`과 `app₂` 경우는 타이핑 하위 유도에 대한 귀납 가설과 `app`을 한 번 쓰면 바로 나옵니다.

    이번에는 `t₁ t₂`가 `appAbs`에 의해 한 단계 진행한다고 합시다. 그러면 어떤 타입 `σ`와 항 `t₁₂`에 대해 `t₁ = λ x:σ . t₁₂`이고 `t' = [x:=t₂] t₁₂`입니다.

    보조정리 `abs_arrow`에 의해 `τ₁ <: σ`이고 `x ↦ σ ; ∅ ⊢ t₁₂ ⦂ τ₂`입니다. 그러면 치환 보조정리({name}`substitution_preserves_typing`)에 의해 원하던 대로 `∅ ⊢ [x:=t₂] t₁₂ ⦂ τ₂`가 따라 나옵니다.

  - 유도의 마지막 단계에서 규칙 `if`를 썼다면, `∅ ⊢ t₁ ⦂ Bool`, `∅ ⊢ t₂ ⦂ τ`, `∅ ⊢ t₃ ⦂ τ`이면서 `t = if t₁ then t₂ else t₃`인 항 `t₁`, `t₂`, `t₃`가 있습니다. 게다가 귀납 가설에 따라 `t₁`이 `t₁'`으로 한 단계 진행하면 `∅ ⊢ t₁' : Bool`입니다. `t ⟶ t'`을 보이는 데 어떤 규칙을 썼는지에 따라 따져 볼 경우가 세 가지입니다.

      - 규칙 `if`에 의해 `t ⟶ t'`이면, `t₁ ⟶ t₁'`이고 `t' = if t₁' then t₂ else t₃`입니다. 귀납 가설에 의해 `∅ ⊢ t₁' ⦂ Bool`이므로, `if`에 의해 `∅ ⊢ t' ⦂ τ`입니다.

      - 규칙 `ifTrue`나 `ifFalse`에 의해 `t ⟶ t'`이면, `t' = t₂`이거나 `t' = t₃`이고, `∅ ⊢ t' ⦂ τ`는 가정에서 바로 나옵니다.

  - 유도의 마지막 단계가 `sub`에 의한 것이라면, `σ <: τ`이고 `∅ ⊢ t ⦂ σ`인 타입 `σ`가 있습니다. 결과는 타이핑 하위 유도에 대한 귀납 가설과 `sub`를 한 번 적용하면 바로 나옵니다.

∎

```lean
theorem preservation {t t' : Tm} {τ : Ty}
  (ht : <{ ∅ ⊢ t ⦂ τ }>)
  (hs : t ⟶ t') :
  <{ ∅ ⊢ t' ⦂ τ }> := by

  generalize heq : (∅ : Context) = Γ at ht
  induction ht generalizing t' with (subst_vars; first
    -- `t`가 한 단계 진행하지 않는 목표를 처리합니다
    | inversion hs <;> constructor <;> simp_all; done
    | try (inversion hs; apply_rules using StlcSubTyping; done))
  | app Γ τ₁' τ₂' t₁' t₂ h₁ h₂ ih₁ ih₂ =>
    inversion hs with (try (constructor <;> apply_rules; done))
    | appAbs _ τ₂ t₁ h =>
        obtain ⟨h₁, h₂⟩ := abs_arrow h₁
        apply substitution_preserves_typing (τ₁:=τ₂)
        · assumption
        · apply HasType.sub <;> apply_rules using StlcSubTyping
  | ite Γ t₁ t₂ t₃ τ h₁ h₂ h₃ ih₁ ih₂ ih₃ =>
    inversion hs with
      (try (constructor <;> solve_by_elim using StlcSubEval))
  | sub Γ t₁ τ₁ τ₂ ht hs ih =>
      apply HasType.sub <;> solve_by_elim using StlcSubTyping
-- SOLUTION
  | fst Γ t τ₁ τ₂ h ih  =>
      inversion hs with (try solve_by_elim using StlcSubTyping)
      | fstPair =>
          obtain ⟨σ₁, σ₂, hs', ht₁, ht₂⟩ := typing_inversion_pair h
          obtain ⟨σ₁, σ₂, heq, hs₁, hs₂⟩ := sub_inversion_prod hs'
          inversion heq; apply HasType.sub <;> assumption
  | snd Γ t τ₁ τ₂ h ih  =>
      inversion hs with (try solve_by_elim using StlcSubTyping)
      | sndPair =>
          obtain ⟨σ₁, σ₂, hs', ht₁, ht₂⟩ := typing_inversion_pair h
          obtain ⟨σ₁, σ₂, heq, hs₁, hs₂⟩ := sub_inversion_prod hs'
          inversion heq; apply HasType.sub <;> assumption
  | pair Γ t₁ t₂ τ₁ τ₂ h₁ h₂ ih₁ ih₂ =>
      inversion hs with solve_by_elim using StlcSubTyping
-- END SOLUTION
```

## 곱과 Top을 통한 레코드

:::suppressPreviousHeaderWhenTerse
:::

::::full
서브타이핑이 있는 STLC의 이 형식화에서는 간결함을 위해 레코드 타입을 생략했습니다. 레코드를 좀 더 진지하게 다루고 싶다면 두 가지 선택지가 있습니다.

첫째, 레코드를 핵심 언어의 일부로 다루면서 그에 맞는 구문과 타이핑 규칙, 서브타이핑 규칙을 제대로 적어 줄 수 있습니다.

반면 레코드를 파서에서 설탕을 걷어 내는 유도 형식으로 다룬다면 새 규칙은 필요 없을 것입니다. 곱 타입과 `Unit` 타입의 서브타이핑에 대한 기존 규칙이 이 인코딩을 통해 레코드 서브타이핑에 대한 합리적인 규칙을 만들어 내는지만 확인하면 됩니다. 이를 위해서는 앞서 설명한 인코딩을 조금만 바꾸면 됩니다. 튜플 인코딩의 기저 경우와 레코드 인코딩의 "상관없음" 자리표시자로 `Unit` 대신 `⊤`을 쓰는 것입니다. 그러면 다음과 같습니다.

```display
{a:Nat, b:Nat} --⟶ {Nat,Nat}       즉 (Nat,(Nat,⊤))
{c:Nat, a:Nat} --⟶ {Nat,⊤,Nat}   즉 (Nat,(⊤,(Nat,⊤)))
```

레코드 값의 인코딩은 전혀 바뀌지 않습니다. 위의 서브타이핑 규칙들이 이 인코딩에서도 타당하다는 것은 쉽게 확인할 수 있습니다(그리고 확인해 보면 배울 점이 많습니다).

:::dev PotentialImprovement
Perhaps it would be good to say something about subtyping
for other constructors, like lists, pairs, etc.  More ambitious
would be to say something about references, arrays, etc.
:::
::::

## 연습문제

:::suppressPreviousHeaderWhenTerse
:::

:::::full
::::exercise (rating := 2) (name := "variations") (manual := true)
이 문제의 각 부분은 Unit과 서브타이핑이 있는 STLC의 정의를 바꾸는 서로 다른 방법을 제시합니다. (이 변경 사항들은 누적되지 않습니다. 각 부분은 원래 언어에서 출발합니다.) 각 부분에서 어떤 성질(진행, 보존, 둘 다, 또는 둘 다 아님)이 거짓이 되는지 나열하세요. 어떤 성질이 거짓이 된다면 반례를 드세요.

- 다음 타이핑 규칙을 추가한다고 해 봅시다.

```display +centered
Γ ⊢ t ⦂ σ₁→σ₂
   σ₁ <: τ₁
   τ₁ <: σ₁
   σ₂ <: τ₂
-------------  (funny₁)
Γ ⊢ t ⦂ τ₁→τ₂
```
:::solution
Answer: NONE
:::

- 다음 축약 규칙을 추가한다고 해 봅시다.
```display +centered
----------------  (funny₂)
unit ⟶ (λX:⊤. X)
```
:::solution
Answer: Preservation fails.  For example, `unit`
has type `Unit` but steps to `(λX:⊤. X)`, which does not have
type `Unit`.
:::

- 다음 서브타이핑 규칙을 추가한다고 해 봅시다.

```display +centered
-----------  (funny₃)
Unit <: ⊤→⊤
```

:::solution
Answer: Progress fails.  For example,
`unit (λX:⊤. X)` is well typed but stuck.
:::

- 다음 서브타이핑 규칙을 추가한다고 해 봅시다.

```display +centered
-----------  (funny₄)
⊤→⊤ <: Unit
```

:::solution
Answer: NONE
:::

- 다음 축약 규칙을 추가한다고 해 봅시다.

```display +centered
-------------------  (funny₅)
(unit t) ⟶ (t unit)
```
:::solution
Answer: NONE
:::

- 같은 축약 규칙과 _함께_ 새 타이핑 규칙을 추가한다고 해 봅시다.

```display +centered
-------------------  (funny₅)
(unit t) ⟶ (t unit)

  --------------     (funny₆)
  ∅ ⊢ unit ⦂ ⊤→⊤
```

:::solution
Answer: Preservation fails. For example,
`unit (λX:A. X)` has type `⊤`, but it steps to `(λX:A. X) unit`,
which is ill typed.
:::

- 화살표 서브타이핑 규칙을 다음과 같이 _바꾼다고_ 해 봅시다.
```display +centered
   σ₁ <: τ₁
   σ₂ <: τ₂
--------------  (arrow')
σ₁→σ₂ <: τ₁→τ₂
```

:::solution
Answer: Preservation fails.  For example,
`(λX:Unit × Unit. fst X) unit` has type `Unit`, but steps to
`fst unit`, which is ill typed. (In order to type
`(λX:Unit × Unit. fst X) unit` we use `sub` twice: once to give
`unit` the type `⊤`, and once to give `λX:Unit × Unit. fst X`
the type `⊤ → Unit` using `arrow'`.)
:::

:::grade
`GRADE_MANUAL 2: variations`
:::
::::
:::::

### 연습문제: 곱 추가하기

:::suppressPreviousHeaderWhenTerse
:::

:::::full
::::exercise (rating := 5) (name := "products") (manual := true)
지금까지 정의한 시스템에 쌍, 사영, 곱 타입을 추가하는 것은 비교적 간단한 일입니다. 위의 정의와 증명을 수정해서 이 확장을 수행하세요.

- 쌍, 첫 번째 사영과 두 번째 사영, 곱 타입에 대한 생성자는 이미 `Ty`와 `Tm`의 정의에 추가되어 있습니다. 치환의 정의도 이미 확장되어 있습니다.

- 주변 정의들도 그에 맞게 확장하세요({ref "MoreStlc"}[MoreStlc] 장을 참고하세요).
- 값 관계
- 연산 의미론
- 타이핑 관계

- 서브타이핑 관계를 다음 규칙으로 확장하세요.
```display +centered
     σ₁ <: τ₁
     σ₂ <: τ₂
------------------  (prod)
σ₁ × σ₂ <: τ₁ × τ₂
```

- 새 구문 요소들을 다룰 수 있도록 진행, 보존, 그리고 이를 뒷받침하는 모든 보조정리의 증명을 확장하세요. (완전히 새로운 보조정리도 몇 개 추가해야 할 것입니다.)

:::instructors
Summary of things to check:

- `step` should have six new rules related to products.

- `subtype` should have the one more rule given above.

- `has_type` should have three more rules for `pair`, `fst`, `snd`.

- `progress` should check. Also look for the
  `canonical_forms_of_product_types` (or whatever the student named it)
  in the proof.

- `preservation` should check. Also look for inversion lemmas for the
  new constructs.
:::

:::solution
The solution can be found in-line earlier in this chapter.
:::

:::grade
`GRADE_MANUAL 2: products_value_step`
:::
:::grade
`GRADE_MANUAL 2: products_subtype_has_type`
:::
:::grade
`GRADE_MANUAL 3: products_progress`
:::
:::grade
`GRADE_MANUAL 3: products_preservation`
:::
::::
:::::

:::dev PotentialImprovement
Another great hard exercise (probably just for the advanced
track) is to get them to figure out how to add sums and case.  Note
that this gets into thinking about joins, if you extend it to the
algorithmic version.
:::

## 형식화된 "사고 연습문제"

:::suppressPreviousHeaderWhenTerse
:::

:::::full

다음은 앞의 "사고 연습문제"를 바탕으로 한 형식적 연습문제입니다.

:::dev "Yipeng Liu (berberman)"
This section needs a bit more polish: `tf` is non-idiomatic here —
we could state each proposition directly and then e.g. write `p₁ ∨ ¬ p₁` directly.
Also consider factoring out the variable definitions and hypotheses with section variables.
:::

```lean
namespace FormalThoughtExercises
open Examples

abbrev tf p := p ∨ ¬p
```

::::exercise (rating := 1) (name := "formal_subtype_instances_tf_1a") (optional := true)
```lean
theorem formal_subtype_instances_tf_1a:
  tf (∀ σ τ υ δ, σ <: τ → υ <: δ → <{ τ → σ }> <: <{ τ → σ }>) := by
  solution!
    left; intro σ τ υ δ h₁ h₂; solve_by_elim using StlcSubTyping
```
::::

::::exercise (rating := 1) (name := "formal_subtype_instances_tf_1b") (optional := true)
```lean
theorem formal_subtype_instances_tf_1b:
  tf (∀ σ τ υ δ, σ <: τ → υ <: δ → <{ ⊤ → υ }> <: <{ σ → ⊤ }>) := by
  solution!
    left; intro σ τ υ δ h₁ h₂; solve_by_elim using StlcSubTyping
```
::::

::::exercise (rating := 1) (name := "formal_subtype_instances_tf_1c") (optional := true)
```lean
theorem formal_subtype_instances_tf_1c:
  tf (∀ σ τ υ δ, σ <: τ → υ <: δ →
         <{ (C → C)→(A × B) }> <: <{ (C → C)→(⊤ × B) }>) := by
  solution!
    left; intro σ τ υ δ h₁ h₂; solve_by_elim using StlcSubTyping
```
::::
:::::

:::::full
::::exercise (rating := 1) (name := "formal_subtype_instances_tf_1d") (optional := true)
```lean
theorem formal_subtype_instances_tf_1d:
  tf (∀ σ τ υ δ, σ <: τ → υ <: δ →
    <{ τ → (τ → υ) }> <: <{ σ → (σ → δ) }>) := by
  solution!
    left; intro σ τ υ δ h₁ h₂; solve_by_elim using StlcSubTyping
```
::::

::::exercise (rating := 1) (name := "formal_subtype_instances_tf_1e") (optional := true)
```lean
theorem formal_subtype_instances_tf_1e:
  tf (∀ σ τ υ δ, σ <: τ → υ <: δ →
    <{ (τ → τ) → υ }> <: <{ (σ → σ)→ δ }>) := by
  solution!
    right; intro contra
    have h : <{ (⊤ → ⊤) → Bool }> <: <{ (Bool → Bool) → ⊤ }> := by
      solve_by_elim using StlcSubTyping
    obtain ⟨_, _, h₁, h₂, _⟩ := sub_inversion_arrow h
    inversion h₁
    obtain ⟨_, _, h₁, h₂, _⟩ := sub_inversion_arrow h₂
    inversion h₁
    apply sub_inversion_bool at h₂; contradiction
```
::::

::::exercise (rating := 1) (name := "formal_subtype_instances_tf_1f") (optional := true)
```lean
theorem formal_subtype_instances_tf_1f:
  tf (∀ σ τ υ δ, σ <: τ → υ <: δ →
    <{ ((τ → σ) → τ)→ υ }> <: <{ ((σ → τ)→ σ) → δ }>) := by
  solution!
    left; intro σ τ υ δ h₁ h₂
    solve_by_elim (maxDepth:=10) using StlcSubTyping
```
::::
:::::

:::::full
::::exercise (rating := 1) (name := "formal_subtype_instances_tf_1g") (optional := true)
```lean
theorem formal_subtype_instances_tf_1g:
  tf (∀ σ τ υ δ, σ <: τ → υ <: δ → <{ σ × δ }> <: <{ τ × υ }>) := by

  solution!
    right; intro contra
    have h : <{ Bool × ⊤ }> <: <{ ⊤ × Bool }> := by
      solve_by_elim using StlcSubTyping
    obtain ⟨_, _, h₁, _, h₃⟩ := sub_inversion_prod h
    inversion h₁; apply sub_inversion_bool at h₃; contradiction
```
::::

::::exercise (rating := 2) (name := "formal_subtype_instances_tf_2a") (optional := true)
```lean
theorem formal_subtype_instances_tf_2a:
  tf (∀ σ τ, σ <: τ →  <{ σ → σ }> <: <{ τ → τ }>) := by

  solution!
    right; intro contra
    have h : <{ Bool→Bool }> <: <{ ⊤→⊤ }> := by
      solve_by_elim using StlcSubTyping
    obtain ⟨_, _, h₁, h₂, h₃⟩ := sub_inversion_arrow h
    inversion h₁; apply sub_inversion_bool at h₂; contradiction
```
::::

::::exercise (rating := 2) (name := "formal_subtype_instances_tf_2b") (optional := true)
```lean
theorem formal_subtype_instances_tf_2b {A : Ty}:
  tf (∀ σ, σ <: <{ A → A }> → ∃ τ, σ = <{ τ → τ }> ∧ τ <: A) := by

  solution!
    right; intros contra
    obtain ⟨τ, h₁, h₂⟩ := contra <{ ⊤→ A }>
      (by solve_by_elim using StlcSubTyping)
    inversion h₁
```
::::
:::::

:::::full
::::exercise (rating := 2) (name := "formal_subtype_instances_tf_2d") (optional := true)
힌트: 증명할 진술을 일반화한 명제를 먼저 세워 두고, (서브타이핑 유도가 아니라) 타입에 대한 귀납법을 쓰세요.

```lean
theorem formal_subtype_instances_tf_2d:
  tf (∃ σ, σ <: <{ σ → σ }>) := by

  solution!
    have h : ∀ σ τ, ¬ σ <: <{ τ → σ }> := by
      intro σ τ contra
      induction σ generalizing τ with (
          obtain ⟨σ₁, σ₁, h₁, h₂, h₃⟩ := sub_inversion_arrow contra
          try contradiction)
      | arrow τ₁ τ₂ ih₁ ih₂ =>
        inversion h₁; apply ih₂; apply h₃
    right; intro contra
    obtain ⟨σ, contra⟩ := contra
    apply h at contra; assumption
```
::::
:::::

:::::full
::::exercise (rating := 2) (name := "formal_subtype_instances_tf_2e") (optional := true)
```lean
theorem formal_subtype_instances_tf_2e:
  tf (∃ σ, <{ σ → σ }> <: σ) := by
  solution!
    left; exists Ty.top; solve_by_elim using StlcSubTyping
```
::::

::::exercise (rating := 2) (name := "formal_subtype_concepts_tfa") (optional := true)
```lean
theorem formal_subtype_concepts_tfa: tf (∃ τ, ∀ σ, σ <: τ) := by
  solution!
    left; exists Ty.top; solve_by_elim using StlcSubTyping
```
::::

::::exercise (rating := 2) (name := "formal_subtype_concepts_tfb") (optional := true)
```lean
theorem formal_subtype_concepts_tfb: tf (∃ τ, ∀ σ, τ <: σ) := by
  solution!
    right; intro contra
    obtain ⟨σ, contra⟩ := contra
    have h : σ = Ty.bool := by
      apply sub_inversion_bool; apply contra
    have h₂ : σ = Ty.unit := by
      apply sub_inversion_unit; apply contra
    subst_vars; contradiction
```
::::
:::::

:::::full
::::exercise (rating := 2) (name := "formal_subtype_concepts_tfc") (optional := true)
```lean
theorem formal_subtype_concepts_tfc:
  tf (∃ τ₁ τ₂, ∀ σ₁ σ₂, <{ σ₁ ×  σ₂ }> <: <{ τ₁ × τ₂ }>) := by
  solution!
    left; exists Ty.top, Ty.top; solve_by_elim using StlcSubTyping
```
::::

::::exercise (rating := 2) (name := "formal_subtype_concepts_tfd") (optional := true)
```lean
theorem formal_subtype_concepts_tfd:
  tf (∃ τ₁ τ₂, ∀ σ₁ σ₂, <{ τ₁ × τ₂ }> <: <{ σ₁ × σ₂ }>) := by
  solution!
    right; intro contra
    obtain ⟨τ₁, τ₂, h⟩ := contra
    obtain ⟨_, _, h₁, h₂, _⟩ :=
      sub_inversion_prod (h <{ Bool }> <{ Bool }>)
    inversion h₁
    obtain ⟨_, _, h₃, h₄, _⟩ :=
      sub_inversion_prod (h <{ Unit }> <{ Unit }>)
    inversion h₃
    apply sub_inversion_bool at h₂; apply sub_inversion_unit at h₄
    subst_vars; contradiction
```
::::

::::exercise (rating := 2) (name := "formal_subtype_concepts_tfe") (optional := true)
```lean
theorem formal_subtype_concepts_tfe:
  tf (∃ τ₁ τ₂, ∀ σ₁ σ₂, <{ σ₁ → σ₂ }> <: <{ τ₁→ τ₂ }>) := by

  solution!
    right; intro contra
    obtain ⟨τ₁, τ₂, h⟩ := contra
    obtain ⟨_, _, h₁, h₂, _⟩ :=
      sub_inversion_arrow (h <{ Bool }> <{ Bool }>)
    inversion h₁
    obtain ⟨_, _, h₃, h₄, _⟩ :=
      sub_inversion_arrow (h <{ Unit }> <{ Unit }>)
    inversion h₃
    apply sub_inversion_bool at h₂; apply sub_inversion_unit at h₄
    subst_vars; contradiction
```
::::
:::::

:::::full
::::exercise (rating := 2) (name := "formal_subtype_concepts_tff") (optional := true)
```lean
theorem formal_subtype_concepts_tff :
  tf (∃ τ₁ τ₂, ∀ σ₁ σ₂, <{ τ₁ → τ₂ }> <: <{ σ₁ → σ₂ }>) := by

  solution!
    right; intro contra
    obtain ⟨τ₁, τ₂, h⟩ := contra
    obtain ⟨_, _, h₁, h₂, h₃⟩ :=
      sub_inversion_arrow (h <{ Bool }> <{ Bool }>)
    inversion h₁
    obtain ⟨_, _, h₄, h₅, h₆⟩ :=
      sub_inversion_arrow (h <{ Unit }> <{ Unit }>)
    inversion h₄
    apply sub_inversion_bool at h₃; apply sub_inversion_unit at h₆
    subst_vars; contradiction
```
::::

::::exercise (rating := 2) (name := "formal_subtype_concepts_tfg") (optional := true)
:::solution
```lean
def inf_desc_chain (n: Nat) : Ty :=
  match n with
    | 0 => <{ ⊤ }>
    | n + 1 => <{ ⊤ → ~(inf_desc_chain n) }>
```
:::

```lean
theorem formal_subtype_concepts_tfg:
  tf (∃ f : Nat → Ty,
         (∀ i j, i ≠ j → f i ≠ f j) ∧
         (∀ i, f (i + 1) <: f i)) := by
  solution!
    left; exists inf_desc_chain; constructor
    · intro i j h; induction i generalizing j with (intro contra)
      | zero =>
          cases j; contradiction
          simp only [inf_desc_chain] at contra; contradiction
      | succ i' ih =>
          cases j with
          | zero => contradiction
          | succ j' =>
              have h' : i' ≠ j' := by lia
              apply ih at h'
              simp only [inf_desc_chain] at contra
              inversion contra; lia
    · intro i; induction i with solve_by_elim using StlcSubTyping
```
::::
:::::

:::::full
::::exercise (rating := 2) (name := "formal_subtype_concepts_tfh") (optional := true)
```lean
theorem formal_subtype_concepts_tfh:
  tf (∃ f : Nat → Ty, (∀ i j, i ≠ j → f i ≠ f j) ∧
    (∀ i, f i <: f (i + 1))) := by
  solution!
    left; exists (fun n => <{ ~(inf_desc_chain n) → ⊤ }>); constructor
    · intro i j h; induction i generalizing j with (intro contra)
      | zero =>
          cases j; contradiction
          simp only [inf_desc_chain] at contra; inversion contra
      | succ i' ih =>
          cases j with
          | zero =>
              simp only [inf_desc_chain] at contra
              inversion contra
          | succ j' =>
              have h' : i' ≠ j' := by lia
              apply ih at h'
              simp only [inf_desc_chain] at contra
              inversion contra; lia
    · intro i; induction i with
      | zero => solve_by_elim using StlcSubTyping
      | succ i' ih =>
        obtain ⟨_, _, h₁, h₂, h₃⟩ := sub_inversion_arrow ih
        inversion h₁; solve_by_elim using StlcSubTyping
```
::::

::::exercise (rating := 3) (name := "formal_proper_subtypes") (optional := true)
```lean
theorem formal_proper_subtypes:
  tf (∀ τ,
         ¬(τ = Ty.bool ∨ (∃ n, τ = Ty.base n) ∨ τ = Ty.unit) →
         ∃ σ, σ <: τ ∧ σ ≠ τ) := by
  solution!
    right; intro contra
    have h : ∃ σ : Ty, σ <: <{ ⊤ → Bool }> ∧ σ ≠ <{ ⊤ → Bool }> := by
      apply contra; intro contra
      obtain h | ⟨_, h⟩ | h := contra <;> contradiction
    obtain ⟨σ, h₁, h₂⟩ := h
    obtain ⟨_, _, h₁, h₂, h₃⟩ := sub_inversion_arrow h₁
    apply sub_inversion_bool at h₃
    apply sub_inversion_top at h₂
    subst_vars; apply h₂; rfl
```
::::
:::::

:::::full
```lean
end FormalThoughtExercises
```
:::::

```lean
end StlcSub
```

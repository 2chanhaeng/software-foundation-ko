import VersoManual
import SFVerso
import PLF.Sub.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Sub: 서브타이핑" =>
%%%
tag := "Sub"
file := "Sub"
number := false
%%%

```coq (links := 1)
Set Warnings "-notation-overridden,-parsing,-deprecated-hint-without-locality".
From Stdlib Require Import Strings.String.
From PLF Require Import Maps.
From PLF Require Import Types.
From PLF Require Import Smallstep.
Set Default Goal Selector "!".
```

# 개념
%%%
tag := "Sub-lab304"
file := "Concepts"
number := false
%%%

이제 특히 객체 지향 프로그래밍 언어의 핵심 기능인 _서브타이핑(subtyping)_을 살펴봅시다.

## 동기가 되는 예
%%%
tag := "Sub-lab305"
number := false
%%%

다음과 같이 정의된 두 레코드 타입을 다루는 프로그램을 작성한다고 해 봅시다.

```
      Person  = {name:String, age:Nat}
      Student = {name:String, age:Nat, gpa:Nat}
```

레코드가 있는 단순 타입 람다 계산법에서 다음 항은

```
      (\r:Person, (r.age)+1) {name="Pat",age=21,gpa=1}
```

타입을 매길 수 없습니다. 필드가 두 개인 레코드를 원하는 함수를 실제로는 필드 세 개를 제공하는 인자에 적용하는데, `T_App` 규칙은 적용되는 함수의 정의역 타입이 인자의 타입과 정확히 일치할 것을 요구하기 때문입니다.

하지만 이건 어리석은 일입니다. 함수가 필요로 하는 것보다 _더 나은_ 인자를 넘겨주고 있으니까요! 함수 본문이 레코드 인자 `r`로 할 수 있는 일이라고는 거기서 `age` 필드를 사영해 내는 것뿐입니다. 타입이 그 밖의 어떤 일도 허용하지 않으며, 여분의 `gpa` 필드가 있든 없든 아무런 차이가 없습니다. 그러니 직관적으로 보면 이 함수는 적어도 `age` 필드를 가진 레코드 값이라면 무엇에든 적용할 수 있어야 할 것 같습니다.

더 일반적으로 말하면, 필드가 더 많은 레코드는 그 필드 중 일부만 가진 레코드보다 "어떤 문맥에서든 적어도 그만큼은 좋습니다". 더 긴 레코드 타입에 속하는 값은 무엇이든 더 짧은 레코드 타입을 기대하는 어떤 문맥에서도 _안전하게_ 쓸 수 있다는 뜻입니다. 문맥이 더 짧은 타입의 무언가를 기대하는데 실제로는 더 긴 타입의 무언가를 주더라도 나쁜 일은 일어나지 않습니다(형식적으로 말하면 프로그램이 막히지 않습니다).

여기서 작동하는 원리를 _서브타이핑_이라고 합니다. 타입 `T`의 값이 기대되는 어떤 문맥에서도 타입 `S`의 값을 안전하게 쓸 수 있으면 "`S`는 `T`의 서브타입이다"라고 하고, `S` `<:` `T`로 적습니다. 서브타이핑이라는 개념은 레코드뿐 아니라 언어의 모든 타입 생성자, 즉 함수, 쌍 등에 적용됩니다.

안전한 대체 원리:

* 타입 `T`의 값이 기대되는 어떤 문맥에서도 타입 `S`의 값을 안전하게 쓸 수 있으면 `S`는 `T`의 서브타입이며, 이를 `S` `<:` `T`로 적습니다.

## 서브타이핑과 객체 지향 언어
%%%
tag := "Sub-lab306"
number := false
%%%

서브타이핑은 여러 프로그래밍 언어에서 근본적인 역할을 합니다. 특히 객체 지향 언어와 그 라이브러리를 설계할 때 중심이 됩니다.

Java, C`#` 등의 _객체_는 레코드로 생각할 수 있습니다. 이 레코드의 필드 중 일부는 함수("메서드")이고 일부는 데이터 값("필드" 또는 "인스턴스 변수")입니다. 객체 `o`의 메서드 `m`을 인자 `a₁..an`에 대해 호출하는 것은 대략 `o`에서 `m` 필드를 사영해 내어 `a₁..an`에 적용하는 것입니다.

객체의 타입을 _클래스_라고 하며, 어떤 언어에서는 _인터페이스_라고 합니다. 클래스는 그 객체가 어떤 메서드와 어떤 데이터 필드를 제공하는지 기술합니다. 클래스와 인터페이스는 _서브클래스_ 관계와 _서브인터페이스_ 관계로 서로 연결됩니다. 서브클래스(또는 서브인터페이스)에 속하는 객체는 슈퍼클래스(또는 슈퍼인터페이스)에 속하는 객체의 메서드와 필드를 모두 제공해야 하며, 거기에 더해 몇 가지를 더 제공할 수도 있습니다.

서브클래스의 객체를 슈퍼클래스의 객체 대신 쓸 수 있다는 사실은 복잡한 라이브러리를 구성할 때 대단히 편리한 유연성을 줍니다. 예를 들어 Java의 Swing 프레임워크 같은 GUI 툴킷은 추상 인터페이스 `Component`를 정의할 수 있는데, 이 인터페이스는 화면에 표시되고 사용자와 상호작용할 수 있는 그래픽 표현을 가진 모든 객체, 예컨대 전형적인 GUI의 버튼, 체크박스, 스크롤바 같은 것들의 공통 필드와 메서드를 한데 모읍니다. 그러면 이 공통 인터페이스에만 의존하는 메서드는 이 객체들 중 어느 것에든 적용할 수 있습니다.

물론 실제 객체 지향 언어에는 이 밖에도 많은 기능이 있습니다. 예를 들어 필드를 갱신할 수 있습니다. 필드와 메서드를 "private"로 선언할 수 있습니다. 클래스는 객체를 생성할 때 쓰이는 _초기화 함수_를 제공할 수 있습니다. 서브클래스의 코드는 _상속_을 통해 슈퍼클래스의 코드와 협력할 수 있습니다. 클래스는 정적 메서드와 정적 필드를 가질 수 있습니다. 기타 등등.

여기서는 단순하게 하기 위해 이런 문제는 전혀 다루지 않겠습니다. 사실 객체나 클래스에 대해서도 더는 이야기하지 않을 것입니다(관심이 있다면 {anchorRef "Bib-Pierce-2002"}[\[Pierce 2002\]]에 많은 논의가 있습니다). 그 대신 서브클래스/서브인터페이스 관계 뒤에 있는 핵심 개념을 STLC라는 단순화된 환경에서 공부하겠습니다.

## 포섭 규칙
%%%
tag := "Sub-lab307"
number := false
%%%

이 장의 목표는 (`MoreStlc`의 기본 확장 몇 가지를 갖춘) 단순 타입 람다 계산법에 서브타이핑을 추가하는 것입니다. 여기에는 두 단계가 있습니다.

* 타입 사이의 이항 _서브타입 관계_를 정의합니다.

* 서브타이핑을 고려하도록 타이핑 관계를 확장합니다.

두 번째 단계는 사실 아주 간단합니다. 타이핑 관계에 규칙 하나, 이른바 _포섭 규칙(rule of subsumption)_만 추가하면 됩니다.

```
Gamma |-- t₁ ∈ T₁     T₁ <: T₂
------------------------------  (T_Sub)
      Gamma |-- t₁ ∈ T₂
```

이 규칙은 직관적으로 말해, 어떤 항에 대해 알고 있는 것 중 일부를 "잊어버려도" 괜찮다는 뜻입니다.

예를 들어 `t₁`이 필드가 두 개인 레코드라는 것(예를 들어 `T₁` `=` `{x:A→A,` `y:B→B}`)을 알고 있더라도, 필드 하나만 있는 레코드를 요구하는 함수에 `t₁`을 넘길 수 있도록 필드 하나는 잊어버리기로(`T₂` `=` `{y:B→B}`) 할 수 있습니다.

## 서브타입 관계
%%%
tag := "Sub-lab308"
number := false
%%%

첫 번째 단계, 즉 관계 `S` `<:` `T`의 정의가 이 장의 핵심입니다. 그 정의의 각 절을 하나씩 살펴봅시다.

### 구조 규칙
%%%
tag := "Sub-lab309"
number := false
%%%

먼저 특정 타입 생성자와 무관한 두 가지 "구조 규칙"을 둡니다. 하나는 _추이성_ 규칙으로, 직관적으로 말하면 `S`가 `U`보다 더 낫고(더 풍부하고, 더 안전하고) `U`가 `T`보다 더 나으면 `S`는 `T`보다 더 낫다는 뜻입니다...

```
S <: U    U <: T
----------------  (S_Trans)
     S <: T
```

... 다른 하나는 _반사성_ 규칙입니다. 어떤 타입 `T`든 분명히 자기 자신만큼은 좋기 때문입니다.

```
------  (S_Refl)
T <: T
```

### 곱
%%%
tag := "Sub-lab310"
number := false
%%%

이제 곱 타입부터 시작해 개별 타입 생성자를 하나씩 살펴봅시다. 한 쌍의 각 성분이 다른 쌍의 대응하는 성분의 서브타입이면 그 쌍을 다른 쌍의 서브타입으로 봅니다.

```
S₁ <: T₁    S₂ <: T₂
--------------------  (S_Prod)
 S₁ * S₂ <: T₁ * T₂
```

### 화살표
%%%
tag := "Sub-lab311"
number := false
%%%

화살표에 대한 서브타이핑 규칙은 조금 덜 직관적입니다. 다음 타입을 가진 함수 `f`와 `g`가 있다고 해 봅시다.

```coq (links := 2)
f : C → Student
g : (C→Person) → D
```

즉 `f`는 `Student` 타입의 레코드를 내놓는 함수이고, `g`는 인자로 `Person` 타입의 레코드를 내놓는 함수를 기대하는 (고차) 함수입니다. 또 `Student`가 `Person`의 서브타입이라고 합시다. 그러면 둘의 타입이 정확히 맞아떨어지지는 않더라도 적용 `g` `f`는 안전합니다. `g`가 `f`로 할 수 있는 일은 (`C` 타입의) 어떤 인자에 적용하는 것뿐이기 때문입니다. 그 결과는 실제로는 `Student`이고 `g`는 `Person`을 기대하겠지만, 이는 안전합니다. 그다음 `g`가 할 수 있는 일은 자기가 알고 있는 두 필드(`name`과 `age`)를 사영해 내는 것뿐이고, 이 필드들은 분명히 실제로 있는 필드에 포함되어 있기 때문입니다.

이 예를 보면 화살표 타입에 대한 서브타이핑 규칙은 두 화살표 타입의 결과가 서브타입 관계에 있으면 두 화살표 타입도 서브타입 관계에 있다고 말해야 할 것 같습니다.

```
      S₂ <: T₂
--------------------  (S_Arrow_Co)
S₁ -> S₂ <: S₁ -> T₂
```

이를 일반화해서 두 화살표 타입의 인자도 서브타입 관계에 있을 수 있도록 할 수 있습니다.

```
T₁ <: S₁    S₂ <: T₂
--------------------  (S_Arrow)
S₁ -> S₂ <: T₁ -> T₂
```

하지만 인자 타입은 "반대 방향으로" 서브타입이라는 점에 주목하세요. `S₁→S₂`가 `T₁→T₂`의 서브타입이라고 결론 내리려면 `T₁`이 `S₁`의 서브타입이어야 합니다. 이를 두고 화살표 생성자는 첫 번째 인자에 대해 _반변_이고 두 번째 인자에 대해 _공변_이라고 합니다.

이를 보여 주는 예가 있습니다.

```coq (links := 3)
f : Person → C
g : (Student → C) → D
```

적용 `g` `f`는 안전합니다. `g`의 본문이 `f`로 할 수 있는 일은 `Student` 타입의 어떤 인자에 적용하는 것뿐이기 때문입니다. `f`는 (적어도) `Person`의 필드를 가진 레코드를 요구하므로 이는 항상 잘 작동합니다. 따라서 `Student`가 `Person`의 서브타입이므로 `Person` `→` `C`는 `Student` `→` `C`의 서브타입입니다.

직관은 이렇습니다. 타입이 `S₁→S₂`인 함수 `f`가 있으면 `f`가 `S₁` 타입의 원소를 받아들인다는 것을 압니다. 분명히 `f`는 `S₁`의 어떤 서브타입 `T₁`의 원소도 받아들일 것입니다. 또 `f`의 타입을 보면 이 함수가 `S₂` 타입의 원소를 반환한다는 것도 알 수 있습니다. 이 결과들은 `S₂`의 어떤 슈퍼타입 `T₂`에 속하는 것으로 볼 수도 있습니다. 즉 `S₁→S₂` 타입의 함수 `f`는 무엇이든 `T₁→T₂` 타입을 가진 것으로도 볼 수 있습니다.

### 레코드
%%%
tag := "Sub-lab312"
number := false
%%%

레코드 타입에 대한 서브타이핑은 어떨까요?

기본 직관은 "작은" 레코드 대신 "큰" 레코드를 쓰는 것은 언제나 안전하다는 것입니다. 즉 어떤 레코드 타입에 필드를 더 추가하면 언제나 서브타입이 됩니다. 어떤 코드가 필드 `x`와 `y`를 가진 레코드를 기대한다면, 필드 `x`, `y`, `z`를 가진 레코드를 받아도 전혀 문제가 없습니다. `z` 필드는 그냥 무시될 뿐입니다. 예를 들면 다음과 같습니다.

```coq (links := 4)
{name:String, age:Nat, gpa:Nat} <: {name:String, age:Nat}
{name:String, age:Nat} <: {name:String}
{name:String} <: {}
```

이를 레코드의 "너비 서브타이핑(width subtyping)"이라고 합니다.

레코드 타입의 필드 하나의 타입을 그 서브타입으로 바꿔서 레코드 타입의 서브타입을 만들 수도 있습니다. 어떤 코드가 `T` 타입의 필드 `x`를 가진 레코드를 기대한다면, `S`가 `T`의 서브타입이기만 하면 `S` 타입의 필드 `x`를 가진 레코드로도 만족할 것입니다. 예를 들면 다음과 같습니다.

```coq (links := 5)
{x:Student} <: {x:Person}
```

이를 "깊이 서브타이핑(depth subtyping)"이라고 합니다.

마지막으로, 레코드 타입의 필드는 특정 순서로 적혀 있지만 그 순서는 사실 중요하지 않습니다. 예를 들면 다음과 같습니다.

```coq (links := 6)
{name:String,age:Nat} <: {age:Nat,name:String}
```

이를 "순열 서브타이핑(permutation subtyping)"이라고 합니다.

이 요구 사항들을 레코드에 대한 서브타이핑 규칙 하나로 다음과 같이 형식화_할 수도_ 있습니다.

```
       forall jk in j₁..jn,
  exists ip in i₁..im, such that
        jk=ip and Sp <: Tk
----------------------------------  (S_Rcd)
{i₁:S₁...im:Sm} <: {j₁:T₁...jn:Tn}
```

즉 왼쪽 레코드는 오른쪽 레코드의 필드 레이블을 모두 가져야 하고(더 가질 수도 있습니다), 공통 필드들의 타입은 서브타입 관계에 있어야 합니다.

하지만 이 규칙은 꽤 무겁고 읽기 어려워서 흔히 더 간단한 세 규칙으로 분해합니다. 이 세 규칙을 `S_Trans`로 조합하면 똑같은 효과를 모두 얻을 수 있습니다.

첫째, 레코드 타입의 끝에 필드를 추가하면 서브타입이 됩니다.

```
              n > m
----------------------------------  (S_RcdWidth)
{i₁:T₁...in:Tn} <: {i₁:T₁...im:Tm}
```

`S_RcdWidth`를 쓰면 필드가 여러 개인 레코드에서 앞쪽 필드는 유지하고 뒤쪽 필드를 버릴 수 있습니다. 예를 들어 `{age:Nat,name:String}` `<:` `{age:Nat}`임을 보일 수 있습니다.

둘째, 복합 레코드 타입의 성분 안쪽에도 서브타이핑을 적용할 수 있습니다.

```
      S₁ <: T₁ ... Sn <: Tn
----------------------------------  (S_RcdDepth)
{i₁:S₁...in:Sn} <: {i₁:T₁...in:Tn}
```

예를 들어 `S_RcdDepth`와 `S_RcdWidth`를 함께 써서 `{y:Student,` `x:Nat}` `<:` `{y:Person}`임을 보일 수 있습니다.

셋째, 서브타이핑은 필드의 순서를 바꿀 수 있습니다. 예를 들어 `{name:String,` `gpa:Nat,` `age:Nat}` `<:` `Person`이 성립하기를 바라지만, 아직은 이를 완전히 이루지 못했습니다. `S_RcdDepth`와 `S_RcdWidth`만으로는 레코드 타입의 _끝_에서만 필드를 버릴 수 있기 때문입니다. 그래서 다음 규칙을 추가합니다.

```
{i₁:S₁...in:Sn} is a permutation of {j₁:T₁...jn:Tn}
---------------------------------------------------  (S_RcdPerm)
        {i₁:S₁...in:Sn} <: {j₁:T₁...jn:Tn}
```

본격적인 언어 설계에서는 이 서브타이핑 규칙을 모두 채택하지 않기로 할 수도 있다는 점은 짚어 둘 만합니다. 예를 들어 Java에서는 다음과 같습니다.

* 각 클래스 멤버(필드나 메서드)에는 인덱스 하나를 배정할 수 있으며, 서브클래스에서 멤버가 더 추가될 때마다 새 인덱스를 "오른쪽에" 덧붙입니다(즉 클래스에는 순열이 없습니다).

* 클래스는 여러 인터페이스를 구현할 수 있습니다. 이를 인터페이스의 이른바 "다중 상속"이라고 합니다(즉 인터페이스에는 순열이 허용됩니다).

* 초기 버전의 Java에서는 서브클래스가 슈퍼클래스 메서드의 인자 타입이나 결과 타입을 바꿀 수 없었습니다(즉 보는 관점에 따라 깊이 서브타이핑이 없거나, 화살표 서브타이핑이 없었습니다).

#### 연습문제: 별 2개, 표준, 특히 유용 (arrow\_sub\_wrong)
%%%
tag := "Sub-lab313"
number := false
%%%

서브타이핑을 잘못 정의해서 화살표 타입의 오른쪽과 왼쪽 모두에서 공변이라고 했다고 해 봅시다.

```
S₁ <: T₁    S₂ <: T₂
--------------------  (S_Arrow_wrong)
S₁ -> S₂ <: T₁ -> T₂
```

다음 타입을 가진 함수 `f`와 `g`의 구체적인 예를 드세요...

```coq (links := 7)
f : Student → Nat
g : (Person → Nat) → Nat
```

... 단, 적용 `g` `f`가 실행 도중에 막혀야 합니다. (비형식적 구문을 쓰세요. 적용이 막힌다는 것을 형식적으로 증명할 필요는 없습니다.)

```coq (links := 8)
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_arrow_sub_wrong : option (nat×string) := None.
☐
```

### Top
%%%
tag := "Sub-lab314"
number := false
%%%

마지막으로 서브타입 관계에 최대 원소, 즉 다른 모든 타입보다 위에 있고 (타입이 올바른) 모든 값이 속하는 타입을 두면 편리합니다. 이를 위해 `Top`이라는 새 타입 상수 하나를 언어에 추가하고, 서브타입 관계에서 이 타입을 다른 모든 타입 위에 두는 서브타이핑 규칙을 함께 추가합니다.

```
--------  (S_Top)
S <: Top
```

`Top` 타입은 Java와 C#의 `Object` 타입에 해당합니다.

### 요약
%%%
tag := "Sub-lab315"
number := false
%%%

요약하면, 서브타이핑이 있는 STLC는 (어떤 기본 타입 집합 위의) 순수 STLC에서 시작해 다음과 같이 만듭니다...

* 기본 타입 `Top`을 추가하고,

* 포섭 규칙을

  ```
  Gamma |-- t₁ ∈ T₁     T₁ <: T₂
  ------------------------------  (T_Sub)
        Gamma |-- t₁ ∈ T₂
  ```

  타이핑 관계에 추가하고,

* 서브타입 관계를 다음과 같이 정의합니다.

  ```
  S <: U    U <: T
  ----------------  (S_Trans)
       S <: T
  ```

  ```
  ------  (S_Refl)
  T <: T
  ```

  ```
  --------  (S_Top)
  S <: Top
  ```

  ```
  S₁ <: T₁    S₂ <: T₂
  --------------------  (S_Prod)
   S₁ * S₂ <: T₁ * T₂
  ```

  ```
  T₁ <: S₁    S₂ <: T₂
  --------------------  (S_Arrow)
  S₁ -> S₂ <: T₁ -> T₂
  ```

  ```
                n > m
  ----------------------------------  (S_RcdWidth)
  {i₁:T₁...in:Tn} <: {i₁:T₁...im:Tm}
  ```

  ```
        S₁ <: T₁ ... Sn <: Tn
  ----------------------------------  (S_RcdDepth)
  {i₁:S₁...in:Sn} <: {i₁:T₁...in:Tn}
  ```

  ```
  {i₁:S₁...in:Sn} is a permutation of {j₁:T₁...jn:Tn}
  ---------------------------------------------------  (S_RcdPerm)
          {i₁:S₁...in:Sn} <: {j₁:T₁...jn:Tn}
  ```

## 연습문제
%%%
tag := "Sub-lab316"
number := false
%%%

다음 "사고 연습문제"는 나중에 형식적인 연습문제로 다시 나옵니다.

### 연습문제: 별 1개, 표준, 선택 (subtype\_instances\_tf\_1)
%%%
tag := "Sub-lab317"
number := false
%%%

`S` `<:` `T`이고 `U` `<:` `V`인 타입 `S`, `T`, `U`, `V`가 있다고 합시다. 그러면 다음 서브타이핑 단언 중 어느 것이 참일까요? 각각 뒤에 _참_ 또는 _거짓_을 적으세요. (여기서 `A`, `B`, `C`는 `Bool`, `Nat` 등과 같은 기본 타입입니다.)

* `T→S` `<:` `T→S`

* `Top→U` `<:` `S→Top`

* `(C→C)` `→` `(A×B)` `<:` `(C→C)` `→` `(Top×B)`

* `T→T→U` `<:` `S→S→V`

* `(T→T)->U` `<:` `(S→S)->V`

* `((T→S)->T)->U` `<:` `((S→T)->S)->V`

* `S×V` `<:` `T×U`

☐

### 연습문제: 별 2개, 표준 (subtype\_order)
%%%
tag := "Sub-lab318"
number := false
%%%

다음 타입들은 공교롭게도 서브타이핑에 대해 전순서를 이룹니다.

* `Top`

* `Top` `→` `Student`

* `Student` `→` `Person`

* `Student` `→` `Top`

* `Person` `→` `Student`

이 타입들을 가장 구체적인 것부터 가장 일반적인 것까지 순서대로 적으세요.

`Top→Top→Student` 타입은 이 순서에서 어디에 들어갈까요? 즉 `Top` `→` `(Top` `→` `Student)`가 위의 다섯 타입 각각과 어떻게 비교되는지 말하세요. 그중 몇몇과는 관계가 없을 수도 있습니다.

```coq (links := 9)
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_subtype_order : option (nat×string) := None.
☐
```

### 연습문제: 별 1개, 표준 (subtype\_instances\_tf\_2)
%%%
tag := "Sub-lab319"
number := false
%%%

다음 진술 중 어느 것이 참일까요? 각각 뒤에 _참_ 또는 _거짓_을 적으세요.

```coq (links := 10)
∀ S T,
    S <: T  →
    S→S   <:  T→T

∀ S,
     S <: A→A →
     ∃ T,
        S = T→T  ∧  T <: A

∀ S T₁ T₂,
     (S <: T₁ → T₂) →
     ∃ S₁ S₂,
        S = S₁ → S₂  ∧  T₁ <: S₁  ∧  S₂ <: T₂

∃ S,
     S <: S→S

∃ S,
     S→S <: S

∀ S T₁ T₂,
     S <: T₁×T₂ →
     ∃ S₁ S₂,
        S = S₁×S₂  ∧  S₁ <: T₁  ∧  S₂ <: T₂
```

```coq (links := 11)
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_subtype_instances_tf_2 : option (nat×string) := None.
☐
```

### 연습문제: 별 1개, 표준 (subtype\_concepts\_tf)
%%%
tag := "Sub-lab320"
number := false
%%%

다음 진술 중 어느 것이 참이고 어느 것이 거짓일까요?

* 다른 모든 타입의 슈퍼타입인 타입이 존재합니다.

* 다른 모든 타입의 서브타입인 타입이 존재합니다.

* 다른 모든 쌍 타입의 슈퍼타입인 쌍 타입이 존재합니다.

* 다른 모든 쌍 타입의 서브타입인 쌍 타입이 존재합니다.

* 다른 모든 화살표 타입의 슈퍼타입인 화살표 타입이 존재합니다.

* 다른 모든 화살표 타입의 서브타입인 화살표 타입이 존재합니다.

* 서브타입 관계에서 서로 다른 타입들로 이루어진 무한 하강 사슬이 존재합니다. 즉 모든 `Si`가 서로 다르고 각 `S(i+1)`이 `Si`의 서브타입인 무한한 타입 수열 `S₀`, `S₁`, ...이 존재합니다.

* 서브타입 관계에서 서로 다른 타입들로 이루어진 무한 _상승_ 사슬이 존재합니다. 즉 모든 `Si`가 서로 다르고 각 `S(i+1)`이 `Si`의 슈퍼타입인 무한한 타입 수열 `S₀`, `S₁`, ...이 존재합니다.

```coq (links := 12)
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_subtype_concepts_tf : option (nat×string) := None.
☐
```

### 연습문제: 별 2개, 표준 (proper\_subtypes)
%%%
tag := "Sub-lab321"
number := false
%%%

다음 진술은 참일까요, 거짓일까요? 답을 간단히 설명하세요. (여기서 `Base` `n`은 기본 타입을 나타내며, `n`은 그 기본 타입의 이름을 나타내는 문자열입니다. 아래의 구문 절을 참고하세요.)

```coq (links := 13)
∀ T,
     ~(T = Bool ∨ ∃ n, T = Base n) →
     ∃ S,
        S <: T  ∧  S ≠ T
```

```coq (links := 14)
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_proper_subtypes : option (nat×string) := None.
☐
```

### 연습문제: 별 2개, 표준 (small\_large\_1)
%%%
tag := "Sub-lab322"
number := false
%%%

* 다음 단언을 참으로 만드는 _가장 작은_ 타입 `T`("가장 작은"은 서브타입 관계에서)는 무엇일까요? (기본 타입 중에 `Unit`이 있고 이 타입의 상수로 `unit`이 있다고 가정합니다.)

  ```coq (links := 15)
  empty |-- (\p:T×Top, p.fst) ((\z:A,z), unit) \in A→A
  ```

* 같은 단언을 참으로 만드는 _가장 큰_ 타입 `T`는 무엇일까요?

```coq (links := 16)
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_small_large_1 : option (nat×string) := None.
☐
```

### 연습문제: 별 2개, 표준 (small\_large\_2)
%%%
tag := "Sub-lab323"
number := false
%%%

* 다음 단언을 참으로 만드는 _가장 작은_ 타입 `T`는 무엇일까요?

  ```coq (links := 17)
  empty |-- (\p:(A→A × B→B), p) ((\z:A,z), (\z:B,z)) \in T
  ```

* 같은 단언을 참으로 만드는 _가장 큰_ 타입 `T`는 무엇일까요?

```coq (links := 18)
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_small_large_2 : option (nat×string) := None.
☐
```

### 연습문제: 별 2개, 표준, 선택 (small\_large\_3)
%%%
tag := "Sub-lab324"
number := false
%%%

* 다음 단언을 참으로 만드는 _가장 작은_ 타입 `T`는 무엇일까요?

  ```coq (links := 19)
  a:A |-- (\p:(A×T), (p.snd) (p.fst)) (a, \z:A,z) \in A
  ```

* 같은 단언을 참으로 만드는 _가장 큰_ 타입 `T`는 무엇일까요?

☐

### 연습문제: 별 2개, 표준 (small\_large\_4)
%%%
tag := "Sub-lab325"
number := false
%%%

* 다음 단언을 참으로 만드는 _가장 작은_ 타입 `T`는 (존재한다면) 무엇일까요?

  ```coq (links := 20)
  ∃ S,
    empty |-- (\p:(A×T), (p.snd) (p.fst)) \in S
  ```

* 같은 단언을 참으로 만드는 _가장 큰_ 타입 `T`는 무엇일까요?

```coq (links := 21)
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_small_large_4 : option (nat×string) := None.
☐
```

### 연습문제: 별 2개, 표준 (smallest\_1)
%%%
tag := "Sub-lab326"
number := false
%%%

다음 단언을 참으로 만드는 _가장 작은_ 타입 `T`는 (존재한다면) 무엇일까요?

```coq (links := 22)
∃ S t,
  empty |-- (\x:T, x x) t \in S
```

```coq (links := 23)
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_smallest_1 : option (nat×string) := None.
☐
```

### 연습문제: 별 2개, 표준 (smallest\_2)
%%%
tag := "Sub-lab327"
number := false
%%%

다음 단언을 참으로 만드는 _가장 작은_ 타입 `T`는 무엇일까요?

```coq (links := 24)
empty |-- (\x:Top, x) ((\z:A,z) , (\z:B,z)) \in T
```

```coq (links := 25)
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_smallest_2 : option (nat×string) := None.
☐
```

### 연습문제: 별 3개, 표준, 선택 (count\_supertypes)
%%%
tag := "Sub-lab328"
number := false
%%%

레코드 타입 `{x:A,` `y:C→C}`의 슈퍼타입은 몇 개일까요? 즉 `{x:A,` `y:C→C}` `<:` `T`를 만족하는 서로 다른 타입 `T`는 몇 개일까요? (두 타입이 서로의 서브타입이더라도 다르게 적혀 있으면 서로 다른 타입으로 봅니다. 예를 들어 `{x:A,y:B}`와 `{y:B,x:A}`는 서로 다릅니다.)

☐

### 연습문제: 별 2개, 표준 (pair\_permutation)
%%%
tag := "Sub-lab329"
number := false
%%%

곱 타입에 대한 서브타이핑 규칙

```
S₁ <: T₁    S₂ <: T₂
--------------------  (S_Prod)
   S₁*S₂ <: T₁*T₂
```

은 직관적으로 레코드에 대한 "깊이" 서브타이핑 규칙에 해당합니다. 이 비유를 확장하면 곱에 대해서도 다음과 같은 "순열" 규칙을

```
--------------
T₁*T₂ <: T₂*T₁
```

추가하는 것을 생각해 볼 수 있습니다. 이것은 좋은 생각일까요? 그 이유나 그렇지 않은 이유를 간단히 설명하세요.

```coq (links := 26)
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_pair_permutation : option (nat×string) := None.
☐
```

# 형식적 정의
%%%
tag := "Sub-lab330"
file := "Formal-Definitions"
number := false
%%%

```coq (links := 27)
Module STLCSub.
```

위에서 논의한 내용을 형식화하는 데 필요한 정의 대부분, 특히 언어의 구문과 연산 의미론은 앞 장에서 본 것과 똑같습니다. 타이핑 관계를 포섭 규칙으로 확장하고 서브타이핑 관계에 대한 새 `Inductive` 정의를 추가하기만 하면 됩니다. 먼저 똑같은 부분부터 처리합시다.

타입과 항의 구문에는 곱을 포함하지만, 당분간 다른 곳에는 포함하지 않습니다. 아래의 `products` 연습문제에서는 값 관계, 연산 의미론, 서브타이핑 관계, 타이핑 관계의 정의를 확장하고, 진행과 보존의 증명을 확장해서 곱을 완전히 지원하도록 만들어 보라고 할 것입니다.

## 핵심 정의
%%%
tag := "Sub-lab331"
number := false
%%%

### 구문
%%%
tag := "Sub-lab332"
number := false
%%%

이 장의 나머지 부분에서는 기본 타입, 불리언, 화살표 타입, `Unit`, `Top`만 형식화하고, 레코드 타입은 생략하며 곱 타입은 연습문제로 남겨 둡니다. 좀 더 흥미로운 예를 위해 `String`, `Float` 등과 같은 임의의 기본 타입 집합을 추가하겠습니다. (이것들은 예를 위한 것일 뿐이므로 이 기본 타입들에 대한 연산은 굳이 추가하지 않겠지만, 쉽게 추가할 수도 있습니다.)

```coq (links := 28)
Inductive ty : Type :=
  | Ty_Top   : ty
  | Ty_Bool  : ty
  | Ty_Base  : string → ty
  | Ty_Arrow : ty → ty → ty
  | Ty_Unit  : ty
  | Ty_Prod : ty → ty → ty
.

Inductive tm : Type :=
  | tm_var : string → tm
  | tm_app : tm → tm → tm
  | tm_abs : string → ty → tm → tm
  | tm_true : tm
  | tm_false : tm
  | tm_if : tm → tm → tm → tm
  | tm_unit : tm
  | tm_pair : tm → tm → tm
  | tm_fst : tm → tm
  | tm_snd : tm → tm
.

Declare Custom Entry stlc_ty.
Declare Custom Entry stlc_tm.
Declare Scope stlc_scope.
Open Scope stlc_scope.

Notation "x" := x (in custom stlc_ty at level 0, x global) : stlc_scope.

Notation "<{{ x }}>" := x (x custom stlc_ty).

Notation "( t )" := t (in custom stlc_ty at level 0, t custom stlc_ty) : stlc_scope.
Notation "S -> T" := (Ty_Arrow S T) (in custom stlc_ty at level 99, right associativity) : stlc_scope.

Notation "$( t )" := t (in custom stlc_ty at level 0, t constr) : stlc_scope.

Notation "$( x )" := x (in custom stlc_tm at level 0, x constr, only parsing) : stlc_scope.
Notation "x" := x (in custom stlc_tm at level 0, x constr at level 0) : stlc_scope.
Notation "<{ e }>" := e (e custom stlc_tm at level 200) : stlc_scope.
Notation "( x )" := x (in custom stlc_tm at level 0, x custom stlc_tm) : stlc_scope.

Notation "x y" := (tm_app x y) (in custom stlc_tm at level 10, left associativity) : stlc_scope.
Notation "\ x : t , y" :=
  (tm_abs x t y) (in custom stlc_tm at level 200, x global,
                     t custom stlc_ty,
                     y custom stlc_tm at level 200,
                     left associativity).
Coercion tm_var : string >-> tm.
Arguments tm_var _%_string.

Notation "'Bool'" := Ty_Bool (in custom stlc_ty at level 0) : stlc_scope.
Notation "'if' x 'then' y 'else' z" :=
  (tm_if x y z) (in custom stlc_tm at level 200,
                    x custom stlc_tm,
                    y custom stlc_tm,
                    z custom stlc_tm at level 200,
                    left associativity).
Notation "'true'"  := true (at level 1).
Notation "'true'"  := tm_true (in custom stlc_tm at level 0).
Notation "'false'"  := false (at level 1).
Notation "'false'"  := tm_false (in custom stlc_tm at level 0).

Notation "'Base' x" := (Ty_Base x) (in custom stlc_ty at level 0, x constr at level 0) : stlc_scope.

Notation "'Unit'" :=
  (Ty_Unit) (in custom stlc_ty at level 0) : stlc_scope.
Notation "'unit'" := tm_unit (in custom stlc_tm at level 0) : stlc_scope.

Notation "X * Y" :=
  (Ty_Prod X Y) (in custom stlc_ty at level 2, X custom stlc_ty, Y custom stlc_ty at level 0).

Notation "( x ',' y )" := (tm_pair x y) (in custom stlc_tm at level 0,
                                                x custom stlc_tm,
                                                y custom stlc_tm) : stlc_scope.
Notation "t '.fst'" := (tm_fst t) (in custom stlc_tm at level 1) : stlc_scope.
Notation "t '.snd'" := (tm_snd t) (in custom stlc_tm at level 1) : stlc_scope.

Notation "'Top'" := (Ty_Top) (in custom stlc_ty at level 0) : stlc_scope.
```

### 치환
%%%
tag := "Sub-lab333"
number := false
%%%

치환의 정의는 순수 STLC와 완전히 똑같습니다.

```coq (links := 29)
Reserved Notation "'[' x ':=' s ']' t" (in custom stlc_tm at level 5, x global, s custom stlc_tm,
      t custom stlc_tm at next level, right associativity).

Fixpoint subst (x : string) (s : tm) (t : tm) : tm :=
  match t with
  | tm_var y ⇒
      if String.eqb x y then s else t
  | <{\y:T, t₁}> ⇒
      if String.eqb x y then t else <{\y:T, [x:=s] t₁}>
  | <{t₁ t₂}> ⇒
      <{([x:=s] t₁) ([x:=s] t₂)}>
  | <{true}> ⇒
      <{true}>
  | <{false}> ⇒
      <{false}>
  | <{if t₁ then t₂ else t₃}> ⇒
      <{if ([x:=s] t₁) then ([x:=s] t₂) else ([x:=s] t₃)}>
  | <{unit}> ⇒
      <{unit}>
  | <{ (t₁, t₂) }> ⇒
      <{( [x:=s] t₁, [x:=s] t₂ )}>
  | <{t₀.fst}> ⇒
      <{ ([x:=s] t₀).fst}>
  | <{t₀.snd}> ⇒
      <{ ([x:=s] t₀).snd}>
  end
where "'[' x ':=' s ']' t" := (subst x s t) (in custom stlc_tm) : stlc_scope.
```

### 축약
%%%
tag := "Sub-lab334"
number := false
%%%

`value`와 `step`의 정의도 마찬가지입니다.

```coq (links := 30)
Inductive value : tm → Prop :=
  | v_abs : ∀ x T₂ t₁,
      value <{\x:T₂, t₁}>
  | v_true :
      value <{true}>
  | v_false :
      value <{false}>
  | v_unit :
      value <{unit}>
.

Hint Constructors value : core.

Reserved Notation "t '-->' t'" (at level 40).

Inductive step : tm → tm → Prop :=
  | ST_AppAbs : ∀ x T₂ t₁ v₂,
         value v₂ →
         <{(\x:T₂, t₁) v₂}> --> <{ [x:=v₂]t₁ }>
  | ST_App1 : ∀ t₁ t₁' t₂,
         t₁ --> t₁' →
         <{t₁ t₂}> --> <{t₁' t₂}>
  | ST_App2 : ∀ v₁ t₂ t₂',
         value v₁ →
         t₂ --> t₂' →
         <{v₁ t₂}> --> <{v₁  t₂'}>
  | ST_IfTrue : ∀ t₁ t₂,
      <{if true then t₁ else t₂}> --> t₁
  | ST_IfFalse : ∀ t₁ t₂,
      <{if false then t₁ else t₂}> --> t₂
  | ST_If : ∀ t₁ t₁' t₂ t₃,
      t₁ --> t₁' →
      <{if t₁ then t₂ else t₃}> --> <{if t₁' then t₂ else t₃}>
where "t '-->' t'" := (step t t').

Hint Constructors step : core.
```

## 서브타이핑
%%%
tag := "Sub-lab335"
number := false
%%%

이제 흥미로운 부분입니다. 먼저 서브타이핑 관계를 정의하고 그 관계의 중요한 기술적 성질 몇 가지를 이끌어 내겠습니다.

서브타이핑의 정의는 앞서 동기를 설명하며 대략 그려 본 그대로입니다.

```coq (links := 31)
Reserved Notation "T '<:' U" (at level 40).

Inductive subtype : ty → ty → Prop :=
  | S_Refl : ∀ T,
      T <: T
  | S_Trans : ∀ S U T,
      S <: U →
      U <: T →
      S <: T
  | S_Top : ∀ S,
      S <: <{{ Top }}>
  | S_Arrow : ∀ S₁ S₂ T₁ T₂,
      T₁ <: S₁ →
      S₂ <: T₂ →
      <{{ S₁→S₂ }}> <: <{{ T₁→T₂ }}>
where "T '<:' U" := (subtype T U).
```

기본 타입(`Bool`과 `Base`)에 대해서는 특별한 규칙이 필요 없다는 점에 유의하세요. 기본 타입은 자동으로 (`S_Refl`에 의해) 자기 자신의 서브타입이고 (`S_Top`에 의해) `Top`의 서브타입이며, 우리가 원하는 것은 그것뿐입니다.

```coq (links := 32)
Hint Constructors subtype : core.

Module Examples.

Open Scope string_scope.
Notation x := "x".
Notation y := "y".
Notation z := "z".

Notation A := <{{ Base "A" }}>.
Notation B := <{{ Base "B" }}>.
Notation C := <{{ Base "C" }}>.

Notation String := <{{ Base "String" }}>.
Notation Float := <{{ Base "Float" }}>.
Notation Integer := <{{ Base "Integer" }}>.

Example subtyping_example_0 :
  <{{ C→Bool }}> <: <{{ C→Top }}>.
Proof. auto. Qed.
```

### 연습문제: 별 2개, 표준, 선택 (subtyping\_judgements)
%%%
tag := "Sub-lab336"
number := false
%%%

(언어에 곱 타입을 추가하는 일을 적어도 파일의 이 지점까지 끝내기 전까지는 이 연습문제를 `Admitted`로 남겨 두세요. 연습문제 `products`를 참고하세요.)

{ref "MoreStlc"}[MoreStlc] 장의 선택 사항 절 "레코드 인코딩"에서 레코드를 쌍으로 인코딩하는 방법을 설명했던 것을 떠올려 봅시다. 이 인코딩을 써서 다음 레코드 타입을 나타내는 쌍 타입을 정의하세요.

```coq (links := 33)
Person := { name : String }
Student := { name : String ; gpa : Float }
Employee := { name : String ; ssn : Integer }
```

```coq (links := 34)
Definition Person : ty
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
Definition Student : ty
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
Definition Employee : ty
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
```

이제 서브타입 관계의 정의를 써서 다음을 증명하세요.

```coq (links := 35)
Example sub_student_person :
  Student <: Person.
Proof.
(* 여기를 채우세요 *) Admitted.

Example sub_employee_person :
  Employee <: Person.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

다음 사실들은 대부분 Rocq에서 쉽게 증명할 수 있습니다. 연습문제에서 최대한 얻어 가려면 종이 위에서는 어떻게 증명하는지도 꼭 이해하세요!

### 연습문제: 별 1개, 표준, 선택 (subtyping\_example\_1)
%%%
tag := "Sub-lab337"
number := false
%%%

```coq (links := 36)
Example subtyping_example_1 :
  <{{ Top→Student }}> <:  <{{ (C→C)→Person }}>.
Proof with eauto.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 1개, 표준, 선택 (subtyping\_example\_2)
%%%
tag := "Sub-lab338"
number := false
%%%

```coq (links := 37)
Example subtyping_example_2 :
  <{{ Top→Person }}> <: <{{ Person→Top }}>.
Proof with eauto.
  (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 38)
End Examples.
```

## 타이핑
%%%
tag := "Sub-lab339"
number := false
%%%

타이핑 관계에서 바뀐 것은 포섭 규칙 `T_Sub`를 추가한 것뿐입니다.

```coq (links := 39)
Definition context := partial_map ty.


Inductive has_type : context → tm → ty → Prop :=
  (* 순수 STLC, 이전과 같음: *)
  | T_Var : ∀ Gamma x T₁,
      Gamma x = Some T₁ →
      <{ Gamma |-- x \in T₁ }>
  | T_Abs : ∀ Gamma x T₁ T₂ t₁,
      <{ x ⊢> T₂ ; Gamma |-- t₁ \in T₁ }> →
      <{ Gamma |-- \x:T₂, t₁ \in T₂ → T₁ }>
  | T_App : ∀ T₁ T₂ Gamma t₁ t₂,
      <{ Gamma |-- t₁ \in T₂ → T₁ }> →
      <{ Gamma |-- t₂ \in T₂ }> →
      <{ Gamma |-- t₁ t₂ \in T₁ }>
  | T_True : ∀ Gamma,
       <{ Gamma |-- true \in Bool }>
  | T_False : ∀ Gamma,
       <{ Gamma |-- false \in Bool }>
  | T_If : ∀ t₁ t₂ t₃ T₁ Gamma,
       <{ Gamma |-- t₁ \in Bool }> →
       <{ Gamma |-- t₂ \in T₁ }> →
       <{ Gamma |-- t₃ \in T₁ }> →
       <{ Gamma |-- if t₁ then t₂ else t₃ \in T₁ }>
  | T_Unit : ∀ Gamma,
      <{ Gamma |-- unit \in Unit }>
  (* 새로운 포섭 규칙: *)
  | T_Sub : ∀ Gamma t₁ T₁ T₂,
      <{ Gamma |-- t₁ \in T₁ }> →
      T₁ <: T₂ →
      <{ Gamma |-- t₁ \in T₂ }>

where "<{ Gamma '|--' t '∈' T }>" := (has_type Gamma t T) : stlc_scope.

Hint Constructors has_type : core.

Module Examples2.
Import Examples.
```

다음 연습문제는 언어에 곱 타입을 추가한 뒤에 푸세요. 각 비형식적 타이핑 판단을 Rocq의 형식적 진술로 적고 증명하세요.

### 연습문제: 별 1개, 표준, 선택 (typing\_example\_0)
%%%
tag := "Sub-lab340"
number := false
%%%

```coq
(* empty |-- ((\z:A,z), (\z:B,z)) ∈ (A->A * B->B) *)
(* 여기를 채우세요 *)
☐
```

### 연습문제: 별 2개, 표준, 선택 (typing\_example\_1)
%%%
tag := "Sub-lab341"
number := false
%%%

```coq
(* empty |-- (\x:(Top * B->B), x.snd) ((\z:A,z), (\z:B,z))
         ∈ B->B *)
(* 여기를 채우세요 *)
☐
```

### 연습문제: 별 2개, 표준, 선택 (typing\_example\_2)
%%%
tag := "Sub-lab342"
number := false
%%%

```coq
(* empty |-- (\z:(C->C)->(Top * B->B), (z (\x:C,x)).snd)
              (\z:C->C, ((\z:A,z), (\z:B,z)))
         ∈ B->B *)
(* 여기를 채우세요 *)
☐
```

```coq (links := 40)
End Examples2.
```

# 성질
%%%
tag := "Sub-lab343"
file := "Properties"
number := false
%%%

이 시스템에 대해 확인하고 싶은 근본적인 성질은 늘 그렇듯 진행과 보존입니다. 참조를 추가한 STLC 확장({ref "References"}[References] 장)과 달리, 서브타이핑을 고려하기 위해 이 성질들의 _진술_을 바꿀 필요는 없습니다. 하지만 증명은 조금 더 복잡해집니다.

## 서브타이핑에 대한 역전 보조정리
%%%
tag := "Sub-lab344"
number := false
%%%

타이핑 관계의 성질을 살펴보기 전에, 서브타입 관계의 결정적인 구조적 성질 두 가지를 먼저 확립해야 합니다.

* `Bool`의 서브타입은 `Bool`뿐이고,

* 화살표 타입의 서브타입은 모두 그 자체로 화살표 타입입니다.

이것들을 _역전 보조정리(inversion lemma)_라고 합니다. 증명에서 내장 택틱 `inversion`과 비슷한 역할을 하기 때문입니다. 어떤 서브타이핑 진술 `S` `<:` `T`의 유도가 존재한다는 가설과 `S`나 `T`(또는 둘 다)의 모양에 대한 제약이 주어지면, 각 역전 보조정리는 이 유도가 어떤 모양이어야 하는지 추론하여 `S`와 `T`의 모양, 그리고 그 부분들 사이에 서브타입 관계가 존재하는지에 대해 더 많은 것을 알려 줍니다.

### 연습문제: 별 2개, 표준, 선택 (sub\_inversion\_Bool)
%%%
tag := "Sub-lab345"
number := false
%%%

```coq (links := 41)
Lemma sub_inversion_Bool : ∀ U,
     U <: <{{ Bool }}> →
     U = <{{ Bool }}>.
Proof with auto.
  intros U Hs.
  remember <{{ Bool }}> as V.
  (* 여기를 채우세요 *) Admitted.
```

☐

### 연습문제: 별 3개, 표준 (sub\_inversion\_arrow)
%%%
tag := "Sub-lab346"
number := false
%%%

```coq (links := 42)
Lemma sub_inversion_arrow : ∀ U V₁ V₂,
     U <: <{{ V₁→V₂ }}> →
     ∃ U₁ U₂,
     U = <{{ U₁→U₂ }}> ∧ V₁ <: U₁ ∧ U₂ <: V₂.
Proof with eauto.
  intros U V₁ V₂ Hs.
  remember <{{ V₁→V₂ }}> as V.
  generalize dependent V₂. generalize dependent V₁.
  (* 여기를 채우세요 *) Admitted.
```

☐

다른 타입들에 대해서도 _역전 보조정리_가 더 있습니다.

* `Unit`의 서브타입은 `Unit`뿐이고,

* `Base` `n`의 서브타입은 `Base` `n`뿐이며,

* `Top`의 슈퍼타입은 `Top`뿐입니다.

### 연습문제: 별 2개, 표준, 선택 (sub\_inversion\_Unit)
%%%
tag := "Sub-lab347"
number := false
%%%

```coq (links := 43)
Lemma sub_inversion_Unit : ∀ U,
     U <: <{{ Unit }}> →
     U = <{{ Unit }}>.
Proof with auto.
  intros U Hs.
  remember <{{ Unit }}> as V.
  (* 여기를 채우세요 *) Admitted.
```

☐

### 연습문제: 별 2개, 표준, 선택 (sub\_inversion\_Base)
%%%
tag := "Sub-lab348"
number := false
%%%

```coq (links := 44)
Lemma sub_inversion_Base : ∀ U s,
     U <: <{{ Base s }}> →
     U = <{{ Base s }}>.
Proof with auto.
  intros U s Hs.
  remember <{{ Base s }}> as V.
  (* 여기를 채우세요 *) Admitted.
```

☐

### 연습문제: 별 2개, 표준, 선택 (sub\_inversion\_Top)
%%%
tag := "Sub-lab349"
number := false
%%%

```coq (links := 45)
Lemma sub_inversion_Top : ∀ U,
     <{{ Top }}> <: U →
     U = <{{ Top }}>.
Proof with auto.
  intros U Hs.
  remember <{{ Top }}> as V.
  (* 여기를 채우세요 *) Admitted.
```

☐

## 정준형
%%%
tag := "Sub-lab350"
number := false
%%%

진행 정리, 즉 타입이 올바르면서 값이 아닌 항은 언제나 한 단계 진행할 수 있다는 정리의 증명은 크게 바꿀 필요가 없습니다. 작은 부분 하나만 다듬으면 됩니다. 문제의 항이 적용 `t₁` `t₂`이고 `t₁`과 `t₂`가 모두 값인 경우를 따질 때, `ST_AppAbs` 축약 규칙을 적용하려면 `t₁`이 람다 추상화의 _꼴_이라는 것을 알아야 합니다. 보통의 STLC에서는 이것이 자명합니다. `t₁`이 함수 타입 `T₁₁→T₁₂`를 가진다는 것을 알고 있고, 값에 함수 타입을 부여하는 데 쓸 수 있는 규칙은 `T_Abs` 하나뿐이며, 이 규칙의 결론 모양 때문에 `t₁`은 추상화일 수밖에 없습니다.

서브타이핑이 있는 STLC에서는 이 추론이 그대로 통하지 않습니다. 값이 함수 타입을 가진다는 것을 보이는 데 쓸 수 있는 규칙이 하나 더 있기 때문입니다. 바로 포섭입니다. 다행히 이 가능성 때문에 크게 달라지는 것은 없습니다. `Gamma` `|--` `t₁` ∈ `T₁₁→T₁₂`를 보이는 데 마지막으로 쓰인 규칙이 포섭이라면, 주어가 마찬가지로 `t₁`인 어떤 _하위_ 유도가 있으므로 마침내 `T_Abs`를 쓰는 곳에 바닥까지 닿을 때까지 귀납법으로 추론할 수 있습니다.

이 추론을 다음 보조정리로 묶어 둡니다. 이 보조정리는 함수 타입의 가능한 "정준형(canonical forms)", 즉 값을 알려 줍니다.

### 연습문제: 별 3개, 표준, 선택 (canonical\_forms\_of\_arrow\_types)
%%%
tag := "Sub-lab351"
number := false
%%%

```coq (links := 46)
Lemma canonical_forms_of_arrow_types : ∀ Gamma s T₁ T₂,
  <{ Gamma |-- s \in T₁→T₂ }> →
  value s →
  ∃ x S₁ s₂,
     s = <{\x:S₁,s₂}>.
Proof with eauto.
  (* 여기를 채우세요 *) Admitted.
```

☐

마찬가지로 `Bool` 타입의 정준형은 상수 `tm_true`와 `tm_false`입니다.

```coq (links := 47)
Lemma canonical_forms_of_Bool : ∀ Gamma s,
  <{ Gamma |-- s \in Bool }> →
  value s →
  s = tm_true ∨ s = tm_false.
Proof with eauto.
  intros Gamma s Hty Hv.
  remember <{{ Bool }}> as T.
  induction Hty; try solve_by_invert...
  - (* T_Sub *)
    subst. apply sub_inversion_Bool in H. subst...
Qed.
```

## 진행
%%%
tag := "Sub-lab352"
number := false
%%%

이제 진행의 증명은 순수 STLC의 증명과 똑같이 진행됩니다. 다만 몇 군데에서 정준형 보조정리를 사용합니다... _정리_ (진행): 임의의 항 `t`과 타입 `T`에 대해 `empty` `|--` `t` ∈ `T`이면, `t`는 값이거나 어떤 항 `t'`에 대해 `t` `-->` `t'`입니다.

_증명_: `empty` `|--` `t` ∈ `T`인 `t`과 `T`가 주어졌다고 합시다. 타이핑 유도에 대한 귀납법으로 진행합니다.

`T_Abs`, `T_Unit`, `T_True`, `T_False` 경우는 자명합니다. 추상화, `unit`, `true`, `false`는 이미 값이기 때문입니다. `T_Var` 경우는 빈 문맥에서는 변수에 타입을 매길 수 없으므로 공허하게 성립합니다. 나머지 경우들이 더 흥미롭습니다.

* 타이핑 유도의 마지막 단계에서 규칙 `T_App`을 썼다면, `t` `=` `t₁` `t₂`, `T` `=` `T₂`, `empty` `|--` `t₁` ∈ `T₁` `→` `T₂`, `empty` `|--` `t₂` ∈ `T₁`을 만족하는 항 `t₁` `t₂`와 타입 `T₁`, `T₂`가 있습니다. 게다가 귀납 가설에 따라 `t₁`은 값이거나 한 단계 진행하고, `t₂`도 값이거나 한 단계 진행합니다. 따져 볼 가능성은 세 가지입니다.

  * 첫째, 어떤 항 `t₁'`에 대해 `t₁` `-->` `t₁'`이라고 합시다. 그러면 `ST_App1`에 의해 `t₁` `t₂` `-->` `t₁'` `t₂`입니다.

  * 둘째, `t₁`은 값이고 어떤 항 `t₂'`에 대해 `t₂` `-->` `t₂'`이라고 합시다. 그러면 `t₁`이 값이므로 규칙 `ST_App2`에 의해 `t₁` `t₂` `-->` `t₁` `t₂'`입니다.

  * 셋째, `t₁`과 `t₂`가 모두 값이라고 합시다. 화살표 타입에 대한 정준형 보조정리에 따라 `t₁`은 어떤 `x`, `S₁`, `s₂`에 대해 `\x:S₁,s₂` 꼴임을 압니다. 그러면 `t₂`가 값이므로 `ST_AppAbs`에 의해 `(\x:S₁,s₂)` `t₂` `-->` `[x:=t₂]s₂`입니다.

* 유도의 마지막 단계에서 규칙 `T_If`를 썼다면, `empty` `|--` `t₁` ∈ `Bool`, `empty` `|--` `t₂` ∈ `T`, `empty` `|--` `t₃` ∈ `T`이면서 `t` `=` `if` `t₁` `then` `t₂` `else` `t₃`인 항 `t₁`, `t₂`, `t₃`가 있습니다. 게다가 귀납 가설에 따라 `t₁`은 값이거나 한 단계 진행합니다.

  * `t₁`이 값이면, 불리언에 대한 정준형 보조정리에 따라 `t₁` `=` `true`이거나 `t₁` `=` `false`입니다. 어느 경우든 `t`는 규칙 `ST_IfTrue`나 `ST_IfFalse`를 써서 한 단계 진행할 수 있습니다.

  * `t₁`이 한 단계 진행할 수 있으면, 규칙 `ST_If`에 의해 `t`도 한 단계 진행할 수 있습니다.

* 유도의 마지막 단계가 `T_Sub`에 의한 것이라면, `T₁` `<:` `T₂`이고 `empty` `|--` `t₁` ∈ `T₁`인 타입 `T₂`가 있습니다. 원하는 결과는 정확히 타이핑 하위 유도에 대한 귀납 가설입니다.

형식적으로는 다음과 같습니다.

```coq (links := 48)
Theorem progress : ∀ t T,
     <{ empty |-- t \in T }> →
     value t ∨ ∃ t', t --> t'.
Proof with eauto.
  intros t T Ht.
  remember empty as Gamma.
  induction Ht; subst Gamma; auto.
  - (* T_Var *)
    discriminate.
  - (* T_App *)
    right.
    destruct IHHt1; subst...
    + (* t1이 값인 경우 *)
      destruct IHHt2; subst...
      × (* t2가 값인 경우 *)
        eapply canonical_forms_of_arrow_types in Ht₁; [|assumption].
        destruct Ht₁ as [x [S₁ [s₂ H₁]]]. subst.
        ∃ (<{ [x:=t₂]s₂ }>)...
      × (* t2가 한 단계 진행하는 경우 *)
        destruct H₀ as [t₂' Hstp]. ∃ <{ t₁ t₂' }>...
    + (* t1이 한 단계 진행하는 경우 *)
      destruct H as [t₁' Hstp]. ∃ <{ t₁' t₂ }>...
  - (* T_If *)
    right.
    destruct IHHt1.
    + (* t1이 값인 경우 *) eauto.
    + apply canonical_forms_of_Bool in Ht₁; [|assumption].
      destruct Ht₁; subst...
    + destruct H. rename x into t₁'. eauto.
Qed.
```

## 타이핑에 대한 역전 보조정리
%%%
tag := "Sub-lab353"
number := false
%%%

서브타이핑이 추가되면 보존 정리의 증명도 조금 더 복잡해집니다. 위의 "서브타이핑에 대한 역전 보조정리"와 마찬가지로, 타이핑 관계에 대한 여러 사실이 순수 STLC에서는 정의로부터 바로 나오지만(형식적으로는 `inversion` 택틱으로 바로 얻을 수 있지만), 서브타이핑이 있으면 같은 `has_type` 진술을 유도하는 방법이 여러 가지이므로 제대로 된 증명이 필요하기 때문입니다.

다음 역전 보조정리는 주어가 추상화인 어떤 타이핑 진술 `Gamma` `|--` `\x:S₁,t₂` ∈ `T`의 유도가 있다면, 본문 `t₂`에 타입을 부여하는 하위 유도가 반드시 있다는 것을 알려 줍니다.

_보조정리_: `Gamma` `|--` `\x:S₁,t₂` ∈ `T`이면, `x⊢>S₁;` `Gamma` `|--` `t₂` ∈ `S₂`이고 `S₁` `→` `S₂` `<:` `T`인 타입 `S₂`가 있습니다.

이 보조정리가 "그러면 `T` 자체가 화살표 타입이다"라고 말하지 _않는다_는 점에 주목하세요. 그렇게 말하고 싶은 유혹이 들지만, 그것은 거짓입니다! (왜일까요?)

_증명_: `Gamma`, `x`, `S₁`, `t₂`, `T`가 위와 같이 주어졌다고 합시다. `Gamma` `|--` `\x:S₁,t₂` ∈ `T`의 유도에 대한 귀납법으로 진행합니다. `T_Var`와 `T_App` 경우는 공허하게 성립합니다. 이 규칙들로는 구문상의 추상화에 타입을 부여할 수 없기 때문입니다.

* 유도의 마지막 단계에서 `T_Abs`를 썼다면, `T` `=` `S₁` `→` `T₁₂`이고 `x:S₁;` `Gamma` `|--` `t₂` ∈ `T₁₂`인 타입 `T₁₂`가 있습니다. `S₂`로 `T₁₂`를 고르면 필요한 것을 얻습니다. `S₁` `→` `T₁₂` `<:` `S₁` `→` `T₁₂`는 `S_Refl`로부터 나오기 때문입니다.

- 유도의 마지막 단계에서 `T_Sub`를 썼다면, `S` `<:` `T`이고 `Gamma` `|--` `\x:S₁,t₂` ∈ `S`인 타입 `S`가 있습니다. 타이핑 하위 유도에 대한 귀납 가설에 따르면 `S₁` `→` `S₂` `<:` `S`이고 `x:S₁;` `Gamma` `|--` `t₂` ∈ `S₂`인 타입 `S₂`가 있습니다. 타입 `S₂`를 고르면 필요한 것을 얻습니다. 그러면 `S_Trans`에 의해 `S₁` `→` `S₂` `<:` `T`가 따라 나오기 때문입니다.

형식적으로는 다음과 같습니다.

```coq (links := 49)
Lemma typing_inversion_abs : ∀ Gamma x S₁ t₂ T,
     <{ Gamma |-- \x:S₁,t₂ \in T }> →
     ∃ S₂,
       <{{ S₁→S₂ }}> <: T
       ∧ <{ x ⊢> S₁ ; Gamma |-- t₂ \in S₂ }>.
Proof with eauto.
  intros Gamma x S₁ t₂ T H.
  remember <{\x:S₁,t₂}> as t.
  induction H;
    inversion Heqt; subst; intros; try solve_by_invert.
  - (* T_Abs *)
    ∃ T₁...
  - (* T_Sub *)
    destruct IHhas_type as [S₂ [Hsub Hty]]...
  Qed.
```

### 연습문제: 별 3개, 표준, 선택 (typing\_inversion\_var)
%%%
tag := "Sub-lab354"
number := false
%%%

```coq (links := 50)
Lemma typing_inversion_var : ∀ Gamma (x:string) T,
  <{ Gamma |-- x \in T }> →
  ∃ S,
    Gamma x = Some S ∧ S <: T.
Proof with eauto.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 3개, 표준, 선택 (typing\_inversion\_app)
%%%
tag := "Sub-lab355"
number := false
%%%

```coq (links := 51)
Lemma typing_inversion_app : ∀ Gamma t₁ t₂ T₂,
  <{ Gamma |-- t₁ t₂ \in T₂ }> →
  ∃ T₁,
    <{ Gamma |-- t₁ \in T₁→T₂ }> ∧
    <{ Gamma |-- t₂ \in T₁ }>.
Proof with eauto.
  (* 여기를 채우세요 *) Admitted.
☐
Lemma typing_inversion_unit : ∀ Gamma T,
  <{ Gamma |-- unit \in T }> →
  <{{ Unit }}> <: T.
Proof with eauto.
  intros Gamma T Htyp. remember <{ unit }> as tu.
  induction Htyp;
    inversion Heqtu; subst; intros...
Qed.
```

타이핑에 대한 역전 보조정리와 화살표 타입 사이의 서브타이핑에 대한 역전 보조정리를 묶어서, 아래에서 실제로 필요한 것을 정확히 알려 주는 유용한 "조합 보조정리"로 만들 수 있습니다.

```coq (links := 52)
Lemma abs_arrow : ∀ x S₁ s₂ T₁ T₂,
  <{ empty |-- \x:S₁,s₂ \in T₁→T₂ }> →
  T₁ <: S₁
  ∧ <{ x ⊢> S₁ |-- s₂ \in T₂ }>.
Proof with eauto.
  intros x S₁ s₂ T₁ T₂ Hty.
  apply typing_inversion_abs in Hty.
  destruct Hty as [S₂ [Hsub Hty1]].
  apply sub_inversion_arrow in Hsub.
  destruct Hsub as [U₁ [U₂ [Heq [Hsub1 Hsub2]]]].
  injection Heq as Heq; subst... Qed.
```

## 약화
%%%
tag := "Sub-lab356"
number := false
%%%

약화 보조정리는 순수 STLC에서와 같은 방식으로 증명합니다.

```coq (links := 53)
Lemma weakening : ∀ Gamma Gamma' t T,
     includedin Gamma Gamma' →
     <{ Gamma  |-- t \in T }> →
     <{ Gamma' |-- t \in T }>.
Proof.
  intros Gamma Gamma' t T H Ht.
  generalize dependent Gamma'.
  induction Ht; eauto using includedin_update.
Qed.

Corollary weakening_empty : ∀ Gamma t T,
     <{ empty |-- t \in T }> →
     <{ Gamma |-- t \in T }>.
Proof.
  intros Gamma t T.
  eapply weakening.
  discriminate.
Qed.
```

## 치환
%%%
tag := "Sub-lab357"
number := false
%%%

서브타이핑이 관련되어 있으면 대체로 항이 아니라 타이핑 유도에 대한 귀납법으로 증명하는 편이 더 쉽습니다. _치환 보조정리_는 순수 STLC에서처럼 증명하되, 이번에는 타이핑 유도에 대한 귀납법을 씁니다(StlcProp.v의 연습문제 substitution\_preserves\_typing\_from\_typing\_ind를 참고하세요).

```coq (links := 54)
Lemma substitution_preserves_typing : ∀ Gamma x U t v T,
   <{ x ⊢> U ; Gamma |-- t \in T }> →
   <{ empty |-- v \in U }>  →
   <{ Gamma |-- [x:=v]t \in T }>.
Proof.
  intros Gamma x U t v T Ht Hv.
  remember (x ⊢> U; Gamma) as Gamma'.
  generalize dependent Gamma.
  induction Ht; intros Gamma' G; simpl; eauto.
 (* 여기를 채우세요 *) Admitted.
```

## 보존
%%%
tag := "Sub-lab358"
number := false
%%%

이제 보존의 증명은 앞 장들에서와 거의 같은 방식으로 진행됩니다. 적절한 지점에서 치환 보조정리를 쓰고, 위의 역전 보조정리를 써서 타이핑 가정으로부터 구조적인 정보를 뽑아냅니다.

_정리_ (보존): `t`, `t'`이 항이고 `T`가 타입이며 `empty` `|--` `t` ∈ `T`이고 `t` `-->` `t'`이면, `empty` `|--` `t'` ∈ `T`입니다.

_증명_: `empty` `|--` `t` ∈ `T`인 `t`과 `T`가 주어졌다고 합시다. 이 타이핑 유도의 구조에 대한 귀납법으로 진행합니다. `T_Abs`, `T_Unit`, `T_True`, `T_False` 경우는 추상화와 상수가 한 단계 진행하지 않으므로 공허하게 성립합니다. `T_Var` 경우도 문맥이 비어 있으므로 공허하게 성립합니다.

* 유도의 마지막 단계가 `T_App`에 의한 것이라면, `t` `=` `t₁` `t₂`, `T` `=` `T₂`, `empty` `|--` `t₁` ∈ `T₁` `→` `T₂`, `empty` `|--` `t₂` ∈ `T₁`을 만족하는 항 `t₁`, `t₂`와 타입 `T₁`, `T₂`가 있습니다.

  단계 관계의 정의에 따르면 `t₁` `t₂`가 한 단계 진행하는 방법은 세 가지입니다. `ST_App1`과 `ST_App2` 경우는 타이핑 하위 유도에 대한 귀납 가설과 `T_App`을 한 번 쓰면 바로 나옵니다.

  이번에는 `t₁` `t₂`가 `ST_AppAbs`에 의해 한 단계 진행한다고 합시다. 그러면 어떤 타입 `S`와 항 `t₁₂`에 대해 `t₁` `=` `\x:S,t₁₂`이고 `t'` `=` `[x:=t₂]t₁₂`입니다.

  보조정리 `abs_arrow`에 의해 `T₁` `<:` `S`이고 `x:S₁` `|--` `s₂` ∈ `T₂`입니다. 그러면 치환 보조정리(`substitution_preserves_typing`)에 의해 원하던 대로 `empty` `|--` `[x:=t₂]` `t₁₂` ∈ `T₂`가 따라 나옵니다.

* 유도의 마지막 단계에서 규칙 `T_If`를 썼다면, `empty` `|--` `t₁` ∈ `Bool`, `empty` `|--` `t₂` ∈ `T`, `empty` `|--` `t₃` ∈ `T`이면서 `t` `=` `if` `t₁` `then` `t₂` `else` `t₃`인 항 `t₁`, `t₂`, `t₃`가 있습니다. 게다가 귀납 가설에 따라 `t₁`이 `t₁'`으로 한 단계 진행하면 `empty` `|--` `t₁'` `:` `Bool`입니다. `t` `-->` `t'`을 보이는 데 어떤 규칙을 썼는지에 따라 따져 볼 경우가 세 가지입니다.

  * 규칙 `ST_If`에 의해 `t` `-->` `t'`이면, `t₁` `-->` `t₁'`이고 `t'` `=` `if` `t₁'` `then` `t₂` `else` `t₃`입니다. 귀납 가설에 의해 `empty` `|--` `t₁'` ∈ `Bool`이므로, `T_If`에 의해 `empty` `|--` `t'` ∈ `T`입니다.

  * 규칙 `ST_IfTrue`나 `ST_IfFalse`에 의해 `t` `-->` `t'`이면, `t'` `=` `t₂`이거나 `t'` `=` `t₃`이고, `empty` `|--` `t'` ∈ `T`는 가정에서 바로 나옵니다.

* 유도의 마지막 단계가 `T_Sub`에 의한 것이라면, `S` `<:` `T`이고 `empty` `|--` `t` ∈ `S`인 타입 `S`가 있습니다. 결과는 타이핑 하위 유도에 대한 귀납 가설과 `T_Sub`를 한 번 적용하면 바로 나옵니다. ☐

```coq (links := 55)
Theorem preservation : ∀ t t' T,
     <{ empty |-- t \in T }> →
     t --> t'  →
     <{ empty |-- t' \in T }>.
Proof with eauto.
  intros t t' T HT. generalize dependent t'.
  remember empty as Gamma.
  induction HT;
       intros t' HE; subst;
       try solve [inversion HE; subst; eauto].
  - (* T_App *)
    inversion HE; subst...
    (* 대부분의 경우는 귀납법으로 바로 나오며,
       eauto가 처리해 줍니다 *)
    + (* ST_AppAbs *)
      destruct (abs_arrow _ _ _ _ _ HT₁) as [HA₁ HA₂].
      apply substitution_preserves_typing with T₀...
Qed.
```

## 곱과 Top을 통한 레코드
%%%
tag := "Sub-lab359"
number := false
%%%

서브타이핑이 있는 STLC의 이 형식화에서는 간결함을 위해 레코드 타입을 생략했습니다. 레코드를 좀 더 진지하게 다루고 싶다면 두 가지 선택지가 있습니다.

첫째, 레코드를 핵심 언어의 일부로 다루고 그에 맞는 구문, 타이핑 규칙, 서브타이핑 규칙을 제대로 적는 것입니다. `RecordSub` 장에서 이 확장이 어떻게 이루어지는지 보여 줍니다.

반면 레코드를 파서에서 설탕을 걷어 내는 파생 형식으로 다룬다면 새 규칙은 필요 없을 것입니다. 곱 타입과 `Unit` 타입의 서브타이핑에 대한 기존 규칙이 이 인코딩을 통해 레코드 서브타이핑에 대한 합리적인 규칙을 만들어 내는지만 확인하면 됩니다. 이를 위해서는 앞서 설명한 인코딩을 조금만 바꾸면 됩니다. 튜플 인코딩의 기저 경우와 레코드 인코딩의 "상관없음" 자리표시자로 `Unit` 대신 `Top`을 쓰는 것입니다. 그러면 다음과 같습니다.

```
    {a:Nat, b:Nat} ----> {Nat,Nat}       즉 (Nat,(Nat,Top))
    {c:Nat, a:Nat} ----> {Nat,Top,Nat}   즉 (Nat,(Top,(Nat,Top)))
```

레코드 값의 인코딩은 전혀 바뀌지 않습니다. 위의 서브타이핑 규칙들이 이 인코딩에서도 타당하다는 것은 쉽게 확인할 수 있습니다(그리고 확인해 보면 배울 점이 많습니다).

## 연습문제
%%%
tag := "Sub-lab360"
number := false
%%%

### 연습문제: 별 2개, 표준 (variations)
%%%
tag := "Sub-lab361"
number := false
%%%

이 문제의 각 부분은 Unit과 서브타이핑이 있는 STLC의 정의를 바꾸는 서로 다른 방법을 제시합니다. (이 변경 사항들은 누적되지 않습니다. 각 부분은 원래 언어에서 출발합니다.) 각 부분에서 어떤 성질(진행, 보존, 둘 다, 또는 둘 다 아님)이 거짓이 되는지 나열하세요. 어떤 성질이 거짓이 된다면 반례를 드세요.

* 다음 타이핑 규칙을 추가한다고 해 봅시다.

  ```
        <{ Gamma |-- t ∈ S₁->S₂
  S₁ <: T₁     T₁ <: S₁      S₂ <: T₂
  -----------------------------------  (T_Funny1)
        <{ Gamma |-- t ∈ T₁->T₂
  ```

* 다음 축약 규칙을 추가한다고 해 봅시다.

  ```
  --------------------  (ST_Funny2)
  unit --> (\x:Top. x)
  ```

* 다음 서브타이핑 규칙을 추가한다고 해 봅시다.

  ```
  ----------------  (S_Funny3)
  Unit <: Top->Top
  ```

* 다음 서브타이핑 규칙을 추가한다고 해 봅시다.

  ```
  ----------------  (S_Funny4)
  Top->Top <: Unit
  ```

* 다음 축약 규칙을 추가한다고 해 봅시다.

  ```
  ---------------------  (ST_Funny5)
  (unit t) --> (t unit)
  ```

* 같은 축약 규칙_과 함께_ 새 타이핑 규칙을 추가한다고 해 봅시다.

  ```
  ---------------------  (ST_Funny5)
  (unit t) --> (t unit)
  ```

  ```
  -------------------------  (T_Funny6)
  empty |-- unit ∈ Top->Top
  ```

* 화살표 서브타이핑 규칙을 다음과 같이 _바꾼다고_ 해 봅시다.

  ```
  S₁ <: T₁   S₂ <: T₂
  -------------------  (S_Arrow')
   S₁->S₂ <: T₁->T₂
  ```

```coq (links := 56)
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_variations : option (nat×string) := None.
☐
```

# 연습문제: 곱 추가하기
%%%
tag := "Sub-lab362"
file := "Exercise-Adding-Products"
number := false
%%%

## 연습문제: 별 5개, 표준 (products)
%%%
tag := "Sub-lab363"
number := false
%%%

지금까지 정의한 시스템에 쌍, 사영, 곱 타입을 추가하는 것은 비교적 간단한 일입니다. 위의 정의와 증명을 수정해서 이 확장을 수행하세요.

* 쌍, 첫 번째 사영과 두 번째 사영, 곱 타입에 대한 생성자는 이미 `ty`와 `tm`의 정의에 추가되어 있습니다. 치환의 정의도 이미 확장되어 있습니다.

* 주변 정의들도 그에 맞게 확장하세요({ref "MoreStlc"}[MoreSTLC] 장을 참고하세요).

  * 값 관계

  * 연산 의미론

  * 타이핑 관계

* 서브타이핑 관계를 다음 규칙으로 확장하세요.

  ```
  S₁ <: T₁    S₂ <: T₂
  --------------------  (S_Prod)
   S₁ * S₂ <: T₁ * T₂
  ```

* 새 구문 요소들을 다룰 수 있도록 진행, 보존, 그리고 이를 뒷받침하는 모든 보조정리의 증명을 확장하세요. (완전히 새로운 보조정리도 몇 개 추가해야 할 것입니다.)

```coq (links := 57)
(* 여기를 채우세요 *)

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_products_value_step : option (nat×string) := None.
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_products_subtype_has_type : option (nat×string) := None.
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_products_progress : option (nat×string) := None.
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_products_preservation : option (nat×string) := None.
☐
```

## 형식화된 "사고 연습문제"
%%%
tag := "Sub-lab364"
number := false
%%%

다음은 앞의 "사고 연습문제"를 바탕으로 한 형식적 연습문제입니다.

```coq (links := 58)
Module FormalThoughtExercises.
Import Examples.
Notation p := "p".
Notation a := "a".

Definition TF P := P ∨ ¬P.
```

### 연습문제: 별 1개, 표준, 선택 (formal\_subtype\_instances\_tf\_1a)
%%%
tag := "Sub-lab365"
number := false
%%%

```coq (links := 59)
Theorem formal_subtype_instances_tf_1a:
  TF (∀ S T U V, S <: T → U <: V →
         <{{ T→S }}> <: <{{ T→S }}>).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 1개, 표준, 선택 (formal\_subtype\_instances\_tf\_1b)
%%%
tag := "Sub-lab366"
number := false
%%%

```coq (links := 60)
Theorem formal_subtype_instances_tf_1b:
  TF (∀ S T U V, S <: T → U <: V →
         <{{ Top→U }}> <: <{{ S→Top }}>).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 1개, 표준, 선택 (formal\_subtype\_instances\_tf\_1c)
%%%
tag := "Sub-lab367"
number := false
%%%

```coq (links := 61)
Theorem formal_subtype_instances_tf_1c:
  TF (∀ S T U V, S <: T → U <: V →
         <{{ (C→C)→(A×B) }}> <: <{{ (C→C)→(Top×B) }}>).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 1개, 표준, 선택 (formal\_subtype\_instances\_tf\_1d)
%%%
tag := "Sub-lab368"
number := false
%%%

```coq (links := 62)
Theorem formal_subtype_instances_tf_1d:
  TF (∀ S T U V, S <: T → U <: V →
         <{{ T→(T→U) }}> <: <{{ S→(S→V) }}>).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 1개, 표준, 선택 (formal\_subtype\_instances\_tf\_1e)
%%%
tag := "Sub-lab369"
number := false
%%%

```coq (links := 63)
Theorem formal_subtype_instances_tf_1e:
  TF (∀ S T U V, S <: T → U <: V →
         <{{ (T→T)→U }}> <: <{{ (S→S)→V }}>).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 1개, 표준, 선택 (formal\_subtype\_instances\_tf\_1f)
%%%
tag := "Sub-lab370"
number := false
%%%

```coq (links := 64)
Theorem formal_subtype_instances_tf_1f:
  TF (∀ S T U V, S <: T → U <: V →
         <{{ ((T→S)→T)→U }}> <: <{{ ((S→T)→S)→V }}>).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 1개, 표준, 선택 (formal\_subtype\_instances\_tf\_1g)
%%%
tag := "Sub-lab371"
number := false
%%%

```coq (links := 65)
Theorem formal_subtype_instances_tf_1g:
  TF (∀ S T U V, S <: T → U <: V →
         <{{ S×V }}> <: <{{ T×U }}>).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준, 선택 (formal\_subtype\_instances\_tf\_2a)
%%%
tag := "Sub-lab372"
number := false
%%%

```coq (links := 66)
Theorem formal_subtype_instances_tf_2a:
  TF (∀ S T,
         S <: T →
         <{{ S→S }}> <: <{{ T→T }}>).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준, 선택 (formal\_subtype\_instances\_tf\_2b)
%%%
tag := "Sub-lab373"
number := false
%%%

```coq (links := 67)
Theorem formal_subtype_instances_tf_2b:
  TF (∀ S,
         S <: <{{ A→A }}> →
         ∃ T,
           S = <{{ T→T }}> ∧ T <: A).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준, 선택 (formal\_subtype\_instances\_tf\_2d)
%%%
tag := "Sub-lab374"
number := false
%%%

힌트: 증명할 진술을 일반화한 것을 assert로 세우고, (서브타이핑 유도가 아니라) 타입에 대한 귀납법을 쓰세요.

```coq (links := 68)
Theorem formal_subtype_instances_tf_2d:
  TF (∃ S,
         S <: <{{ S→S }}>).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준, 선택 (formal\_subtype\_instances\_tf\_2e)
%%%
tag := "Sub-lab375"
number := false
%%%

```coq (links := 69)
Theorem formal_subtype_instances_tf_2e:
  TF (∃ S,
         <{{ S→S }}> <: S).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준, 선택 (formal\_subtype\_concepts\_tfa)
%%%
tag := "Sub-lab376"
number := false
%%%

```coq (links := 70)
Theorem formal_subtype_concepts_tfa:
  TF (∃ T, ∀ S, S <: T).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준, 선택 (formal\_subtype\_concepts\_tfb)
%%%
tag := "Sub-lab377"
number := false
%%%

```coq (links := 71)
Theorem formal_subtype_concepts_tfb:
  TF (∃ T, ∀ S, T <: S).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준, 선택 (formal\_subtype\_concepts\_tfc)
%%%
tag := "Sub-lab378"
number := false
%%%

```coq (links := 72)
Theorem formal_subtype_concepts_tfc:
  TF (∃ T₁ T₂, ∀ S₁ S₂, <{{ S₁×S₂ }}> <: <{{ T₁×T₂ }}>).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준, 선택 (formal\_subtype\_concepts\_tfd)
%%%
tag := "Sub-lab379"
number := false
%%%

```coq (links := 73)
Theorem formal_subtype_concepts_tfd:
  TF (∃ T₁ T₂, ∀ S₁ S₂, <{{ T₁×T₂ }}> <: <{{ S₁×S₂ }}>).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준, 선택 (formal\_subtype\_concepts\_tfe)
%%%
tag := "Sub-lab380"
number := false
%%%

```coq (links := 74)
Theorem formal_subtype_concepts_tfe:
  TF (∃ T₁ T₂, ∀ S₁ S₂, <{{ S₁→S₂ }}> <: <{{ T₁→T₂ }}>).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준, 선택 (formal\_subtype\_concepts\_tff)
%%%
tag := "Sub-lab381"
number := false
%%%

```coq (links := 75)
Theorem formal_subtype_concepts_tff:
  TF (∃ T₁ T₂, ∀ S₁ S₂, <{{ T₁→T₂ }}> <: <{{ S₁→S₂ }}>).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준, 선택 (formal\_subtype\_concepts\_tfg)
%%%
tag := "Sub-lab382"
number := false
%%%

```coq (links := 76)
Theorem formal_subtype_concepts_tfg:
  TF (∃ f : nat → ty,
         (∀ i j, i ≠ j → f i ≠ f j) ∧
         (∀ i, f (S i) <: f i)).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준, 선택 (formal\_subtype\_concepts\_tfh)
%%%
tag := "Sub-lab383"
number := false
%%%

```coq (links := 77)
Theorem formal_subtype_concepts_tfh:
  TF (∃ f : nat → ty,
         (∀ i j, i ≠ j → f i ≠ f j) ∧
         (∀ i, f i <: f (S i))).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 3개, 표준, 선택 (formal\_proper\_subtypes)
%%%
tag := "Sub-lab384"
number := false
%%%

```coq (links := 78)
Theorem formal_proper_subtypes:
  TF (∀ T,
         ~(T = <{{ Bool }}> ∨ (∃ n, T = <{{ Base n }}>) ∨ T = <{{ Unit }}>) →
         ∃ S,
           S <: T ∧ S ≠ T).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 79)
End FormalThoughtExercises.

End STLCSub.

(* 2026-08-24 09:57 *)
```

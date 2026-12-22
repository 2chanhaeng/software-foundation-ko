import SFLMeta

set_option autoImplicit false

open Verso.Genre Manual
open SFLMeta

open InlineLean hiding lean

#doc (Manual) "Typeclasses: 타입클래스" =>
%%%
htmlSplit := .never
file := "Typeclasses"
tag := "Typeclasses"
%%%

:::dev "Mike Hicks (mwhicks1)" PotentialImprovement
Big TODO: Need to make a :::terse version of this lecture. My experience so
far was that "Why We Need Typeclasses", "Defining Your Own Typeclasses", "Using Typeclasses",
"Proof-Carrying Typeclasses" were mostly all useful to present, as is.
We can go much faster through TotalMaps, briefly mentioning a property that uses `ext`.
Then for PartialMaps you can just say it's an Option value type, and then skip past the
rest. Finally, the Decidable section is pretty good as is, with the code examples,
with a little textual glue.
:::

:::dev "Mike Hicks (mwhicks1)" PotentialImprovement
It would be convenient to declare the variables below so that inline prose
throughout this chapter can use `α`, `β`, `defaultValue`, `n`, and `m` without
repeating their type annotations, but the same problem described in the
{ref "Logic"}[Logic] chapter applies: an unused `variable` is silently added
to the local context in basically every proof from here on, even when the
theorem never mentions it. Until we have a way to declare variables visible
only for inline prose (rather than for every `lean` block), we leave this
commented out:

```
-- variable (α β : Type) (defaultValue : α) (n m : Nat)
```
:::

{ref "Poly"}[Poly] 장에서는 타입 변수를 아무 제약 없이 선언하는 *매개변수 다형성*을 소개했습니다.

덕분에 `List α` 같은 타입을 다루면서 {name}`List.reverse`, {name}`List.length` 같은 함수와 {name}`List.length_reverse` 같은 증명을 작성할 수 있었습니다. 이들은 리스트의 구조만 이용할 뿐, 특정한 `a : α`를 들여다보는 일은 결코 없습니다.

하지만 때로는 자유를 조금 줄이고 싶을 때가 있습니다. `α`를 완전히 일반적인 채로 두는 대신, 그 동작을 부분적으로 정해 두고 싶은 것입니다. Lean에서는 *타입클래스*(typeclass)라는 일종의 "애드혹 다형성(ad hoc polymorphism)"으로 이를 해결합니다. 이 개념은 Haskell에서 비롯되었으며, Rust의 트레이트(trait)처럼 여러분이 다른 언어에서 접해 보았을 기능과 비슷합니다.

# 타입클래스가 필요한 이유

자연수가 리스트에 들어 있는지 검사하는 다음 함수를 생각해 봅시다.

```lean
def List.elemNat (n : Nat) (ms : List Nat) : Bool :=
  match ms with
  | [] => false
  | m :: ms' => bif n == m then true else elemNat n ms'

theorem List.elem_nat_nil (n : Nat) : [].elemNat n = false := by rfl

theorem List.elem_nat_cons (n m : Nat) (ms : List Nat) :
    (m :: ms).elemNat n = bif n == m then true else elemNat n ms := by rfl
```

```lean
#eval [0, 1].elemNat 0
#eval [0, 1].elemNat 1
#eval [0, 1].elemNat 2
```

이 함수를 {name}`Nat`뿐 아니라 _어떤_ 원소 타입의 리스트에도 쓸 수 있게 하려면 어떻게 해야 할까요? 매개변수 다형성을 생각하면 {name}`Nat`을 타입 변수 `α`로 바꾸기만 하면 될 것 같지만, 그렇게 하면 알쏭달쏭한 오류가 납니다.

```lean -keep +error (name := elem_poly_error)
def List.elemPoly {α : Type} (x : α) (ys : List α) : Bool :=
  match ys with
  | [] => false
  | y :: ys' => bif x == y then true else elemPoly x ys'
```

```leanOutput elem_poly_error
failed to synthesize instance of type class
  BEq α

Hint: Type class instance resolution failures can be inspected with the `set_option trace.Meta.synthInstance true` command.
```

Lean은 타입 `α`의 값에서 `==`가 어떻게 동작해야 하는지를 타입클래스를 써서 알아내려 하고 있습니다. 정확히 왜 그런지는 곧 살펴보겠습니다. 우선은 이 문제를 비켜 가는 방법을 하나 써 봅시다. 사용할 동등성 검사를 호출하는 쪽에서 넘겨주게 하는 것입니다.

```lean
def List.elemPolyEq {α : Type} (eq : α → α → Bool) (x : α) (ys : List α) : Bool :=
  match ys with
  | [] => false
  | y :: ys' => bif eq x y then true else elemPolyEq eq x ys'

#eval [0, 1].elemPolyEq Nat.beq 0
```

이렇게 하면 동작은 하지만 번거롭습니다. 호출하는 쪽마다 알맞은 동등성 함수가 무엇인지 알아야 하고, 잊지 않고 그것을 넘겨주어야 합니다.

타입클래스는 이 일을 자동으로 해 줍니다. 프로그래머가 함수를 명시적으로 넘기는 대신, Lean이 함수를 스스로 찾아서 제공합니다. Lean이 찾아야 할 대상은 필요한 함수를 필드로 갖는 `class`를 선언해서 지정합니다. `class`는 Java의 인터페이스나 Rust의 트레이트와 비슷합니다. 그 클래스의 구체적인 구현을 _인스턴스_라고 하며, 각 타입은 한 클래스에 대해 자기만의 인스턴스를 가질 수 있습니다. 이런 인스턴스를 사용할 함수에서는, 인스턴스의 함수가 적용될 다형적 변수에 _인스턴스 암묵적 인자_(instance implicit)를 두어 클래스 이름을 지정합니다. 그러면 Lean은 함수 안에서는 그 클래스에 기대고, 함수가 호출될 때 알맞은 인스턴스를 찾아 채워 넣습니다.

`List.elemPoly`에 적용하면 다음과 같습니다.

```lean
def List.elemPoly {α : Type} [BEq α] (x : α) (ys : List α) : Bool :=
  match ys with
  | [] => false
  | y :: ys' => bif x == y then true else elemPoly x ys'

theorem List.elemPoly_nil {α : Type} [BEq α] (x : α) : [].elemPoly x = false := by rfl

theorem List.elemPoly_cons {α : Type} [BEq α] (x y : α) (ys : List α) :
    (y :: ys).elemPoly x = bif x == y then true else elemPoly x ys := by rfl

#eval [0, 1].elemPoly 0
```
{name}`List.elemPolyEq`와 {name}`List.elemPoly`를 비교해 보면 세 가지가 다릅니다. 첫째, {name}`List.elemPolyEq`는 _명시적_ 매개변수 `eq`를 받는 반면, {name}`List.elemPoly`는 인스턴스 암묵적 인자 `[BEq α]`를 지정합니다. 이 인스턴스 암묵적 인자는 호출하는 곳에서 실제로 쓰이는 타입 `α`에 대한 {name}`BEq` 인스턴스가 제공되어야 함을 나타냅니다. 둘째, {name}`List.elemPolyEq`는 동등성을 검사할 때 매개변수 `eq`를 호출하지만, {name}`List.elemPoly`는 그 대신 `==` 연산자를 씁니다. {ref "Lists"}[Lists] 장에서 이 연산자를 처음 쓸 때 언급했듯이, {name}`Nat`에 대한 `==` 연산자는 {name}`BEq` 타입클래스에서 옵니다. 마지막으로, {lean}`[0, 1].elemPolyEq Nat.beq 0`은 동등성 함수 {name}`Nat.beq`를 명시적으로 넘기지만, {lean}`[0, 1].elemPoly 0`에서는 Lean이 {name}`List`의 원소 타입 {name}`Nat`을 바탕으로 그것을 자동으로 채워 넣습니다. (여기서 Lean이 {name}`Nat.beq` 자체를 채워 넣는다고 생각하기 쉽지만, 그렇지 않습니다. Lean이 정확히 어떤 `BEq` 인스턴스를 찾는지, 그리고 왜 그런지는 이 장 뒷부분의 "명제 결정하기"에서 살펴보겠습니다.)

인스턴스 암묵적 인자가 없던 앞의 {name}`List.elemPoly`로 돌아가 보면, 이제 그 오류 메시지를 이해할 수 있습니다. `α`가 완전히 일반적이었으므로 본문의 `==`는 _모든_ 타입 `α`에서 동작해야 했는데, 그런 일을 해낼 수 있는 {name}`BEq` 인스턴스는 하나도 없습니다. 그래서 Lean의 탐색이 실패한 것입니다.

이제 지금까지 본 것을 자세히 파고들 차례입니다. 애초에 타입클래스를 어떻게 정의하는지부터 시작해서, `[BEq α]`가 정확히 어떻게 채워지는지를 아래에서 살펴보겠습니다.

# 타입클래스 직접 정의하기

{name}`BEq`는 Lean의 표준 라이브러리에 들어 있습니다. 위에서 `==`가 자동으로 해소되게 해 준 메커니즘, 즉 클래스, 인스턴스, 합성을 살펴보기 위해 타입클래스를 직접 정의해 봅시다.

리스트의 첫 원소를 반환하되, 리스트가 비어 있으면 주어진 값을 기본값으로 돌려주는 함수가 필요하다고 해 봅시다. 앞의 {name}`List.elemPolyEq`처럼 기본값을 명시적 매개변수로 받는 버전은 다음과 같습니다.

```lean
def List.headOrEx {α : Type} (defaultValue : α) (xs : List α) : α :=
  match xs with
  | [] => defaultValue
  | x :: _ => x

#eval [1, 2, 3].headOrEx 0
#eval ([] : List Nat).headOrEx 0
```

이렇게 해도 동작은 하지만 역시 번거롭습니다. {name}`Nat`이면 {lean}`0`처럼 리스트에 든 것들의 타입만 보고도 뻔히 고를 수 있는 값이 있는데도, 호출하는 쪽에서 매번 기본값으로 쓸 `α`의 원소를 넘겨주어야 합니다.

Lean이 `defaultValue`를 자동으로 채워 넣게 하려면 두 가지가 필요합니다. 하나는 이 매개변수를 호출하는 쪽이 늘 명시적으로 넘겨주는 것이 아니라 "탐색할 수 있는" 것으로 표시하는 일입니다. 다른 하나는 Lean에게 _무엇을_ 찾아야 하는지에 대한 정보를 주는 일입니다.

두 번째 문제부터 생각해 봅시다. 이 정보를 주는 방법은 우리가 찾는 데이터, 즉 타입의 *기본값*에 _이름을 붙이는_ 것입니다. 특히 `structure`({ref "Lists"}[Lists] 장)는 이런 정보에 이름을 붙이기에 좋은 수단입니다. 구조체는 여러 개의 데이터를 하나로 묶을 수도 있어서 나중에 요긴하게 쓰이지만, 여기서는 필드 하나만 있으면 됩니다.

첫 번째 문제를 해결하려면 바로 이 구조체를 Lean이 자동으로 찾아야 하는 것으로 표시해야 합니다. `structure` 타입의 인자라고 해서 모두 자동으로 찾아야 하는 것은 아니기 때문입니다.

원하는 것을 두 단계에 걸쳐 만들어 봅시다. 먼저 평범한 `structure`로 이름을 붙이고, 그다음 이를 `class`로 격상해 표시합니다. 구조체는 다음과 같습니다. 아래의 클래스 버전에서 `DefaultValue`라는 이름을 다시 쓸 수 있도록 이 구조체는 별도의 네임스페이스에 넣어 둡니다.

```lean
namespace DefaultValueScratch

structure DefaultValue (α : Type) where
  value : α
```

{lean}`DefaultValue Nat` 타입의 값은 그 타입의 기본값 노릇을 할 특정한 {name}`Nat` 하나를 골라 줍니다. 이 값은 여느 구조체와 같은 방식으로, `value` 필드에 {name}`Nat` 값을 넣어서 만듭니다.

```lean
def natDefault : DefaultValue Nat where
  value := 0
```

데이터에 이렇게 이름을 붙이기만 해도 원하는 것에 한 걸음 다가설 수 있습니다. {name}`List.headOrEx`를 날것의 `α` 대신 `DefaultValue α` 인자를 받도록 고치면, 호출하는 쪽은 {name}`Nat` 값을 그대로 넘기는 대신 {name}`natDefault` 같은 값을 넘기게 됩니다.

```lean
def List.headOrEx {α : Type} (defaultValue : DefaultValue α) (xs : List α) : α :=
  match xs with
  | [] => defaultValue.value
  | x :: _ => x

end DefaultValueScratch
```

호출하는 쪽에서 먼저 `DefaultValue` 값을 만들어야 하므로 전보다 장황해졌지만, 모양새는 제대로 갖췄습니다. 이제 남은 일은 Lean이 이 인자를 스스로 제공할 수 있도록 `DefaultValue`를 탐색 대상으로 표시하는 것뿐입니다. 어떻게 하면 될까요? `DefaultValue`가 Lean이 자동으로 찾아야 하는 종류의 구조체라고 알려 주어야 합니다. 그러려면 `structure` 자리에 `class`라고 쓰면 됩니다.

```lean
class DefaultValue (α : Type) where
  value : α
```

그러면 이 타입의 값도 조금 다르게 제공합니다. `def` 대신 `instance`를 씁니다.

```lean
instance instDefaultValueNat : DefaultValue Nat where
  value := 0
```

이제 Lean은 _타입클래스 합성_(typeclass synthesis) 또는 _타입클래스 추론_(typeclass inference)이라는 과정을 거쳐 이 인스턴스를 스스로 찾을 수 있습니다. 앞에서 {lean}`BEq Nat`을 찾아낸 바로 그 과정입니다. 따라서 앞에서 {name}`List.elemPolyEq`를 {name}`List.elemPoly`로 고쳐 쓴 것과 같은 방식으로, 명시적 매개변수 `defaultValue`를 인스턴스 암묵적 인자로 바꾸어 {name}`List.headOrEx`를 다시 쓸 수 있습니다.

```lean
def List.headOr {α : Type} [DefaultValue α] (xs : List α) : α :=
  match xs with
  | [] => DefaultValue.value
  | x :: _ => x

#eval [1, 2, 3].headOr
#eval ([] : List Nat).headOr
```

```lean
example : DefaultValue.value = (0 : Nat) := by rfl
```

여기서 인스턴스를 지정하지 않고 {name}`DefaultValue.value`만 썼다는 점에 유의하세요. 이 식은 `DefaultValue.value`를 {name}`Nat` 값 {lean}`0`과 같다고 놓으므로, Lean은 {lean}`DefaultValue Nat`에 대한 인스턴스인 {name}`instDefaultValueNat`을 고릅니다. {name}`DefaultValue.value`가 {lean}`0`과 같다는 것을 증명할 수 있다는 사실에서 이를 알 수 있습니다.

두 번째 인스턴스로, 정수 `... -2, -1, 0, 1, 2, ...`의 타입인 {name}`Int`에 대한 인스턴스를 선언해 봅시다.

```lean
instance instDefaultValueInt : DefaultValue Int where
  value := -1
```

인스턴스 선언에 매개변수를 주면, 기본값이 `none`인 `Option α`처럼 다형적인 타입에 대한 인스턴스도 만들 수 있습니다.

```lean
instance instDefaultValueOption {α : Type} : DefaultValue (Option α) where
  value := none
```

이제 Lean은 이 모든 타입에 대한 인스턴스를 추론할 수 있으며, {name}`List.headOr` 안에서도 마찬가지입니다.

```lean
example : DefaultValue.value = (0 : Nat) := by rfl
example : DefaultValue.value = (-1 : Int) := by rfl
example : DefaultValue.value = (none : Option Bool) := by rfl
example : DefaultValue.value = (none : Option (List Nat)) := by rfl
example : ([] : List Nat).headOr = 0 := by rfl
example : ([] : List Int).headOr = -1 := by rfl
example : ([] : List (Option Bool)).headOr = none := by rfl
example : ([] : List (Option Bool)).headOr = none := by rfl
```

합성이 추론해 주는 인스턴스는 우리가 명시적으로 지정할 수도 있습니다.

```lean
example : instDefaultValueNat.value = (0 : Nat) := by rfl
example : instDefaultValueInt.value = (-1 : Int) := by rfl
example : instDefaultValueOption.value = (none : Option Nat) := by rfl
```

`pp.all` 옵션을 켜면 Lean이 어떤 인스턴스를 골랐는지 볼 수 있습니다.

```lean (name := ppAllNat)
set_option pp.all true in
#check (DefaultValue.value : Nat)
```

```leanOutput ppAllNat
@DefaultValue.value Nat instDefaultValueNat : Nat
```

```lean (name := ppAllInt)
set_option pp.all true in
#check (DefaultValue.value : Int)
```

```leanOutput ppAllInt
@DefaultValue.value Int instDefaultValueInt : Int
```

이를 보면 Lean이 고른 인스턴스가 {name}`instDefaultValueNat`과 {name}`instDefaultValueInt`임을 알 수 있습니다. `#synth` 명령은 같은 탐색을 직접 실행합니다.

```lean (name := synthDefaultValue)
#synth DefaultValue Nat
```

```leanOutput synthDefaultValue
instDefaultValueNat
```

{name}`DefaultValue`처럼 (아래에서 보게 될 증명만이 아니라) 위의 {lean}`0` 같은 항, 즉 데이터를 담는 타입클래스는 타입마다 인스턴스가 기껏해야 하나만 있으리라고 기대하므로, 이 탐색의 답은 하나로 정해집니다.

{name}`DefaultValue`에 해당하는 표준 라이브러리의 클래스인 {name}`Inhabited`는 이 장 뒷부분에서 일반적인 타입에 대한 기본값이 필요한 맵을 정의할 때 활용하겠습니다. 하지만 그 전에 먼저 {name}`List.elemPoly`로 돌아가서, 그 `[BEq α]` 인자가 실제로 어떻게 해소되는지 살펴봅시다.

# 타입클래스 사용하기

표기법 표시를 끈 채로, {name}`List.elemNat`에서 `==`가 무엇을 뜻했는지 확인해 봅시다.

```lean (name := ppBeq)
set_option pp.notation false in
#check 1 == 2
```

```leanOutput ppBeq
BEq.beq 1 2 : Bool
```

알고 보니 `==`는 {name}`Nat.beq`가 아니라 {name}`BEq.beq`의 표기법이었습니다. 이는 우리가 방금 정의하는 법을 배운 바로 그런 타입클래스에 속한 필드입니다.

```recall
  class BEq (α : Type) where
    beq : α → α → Bool
```

`x == y`라고 쓰면 Lean은 앞에서 {name}`DefaultValue` 인스턴스를 찾았을 때와 같은 방식으로 `x`와 `y`의 타입에 대한 {name}`BEq`의 _인스턴스_를 찾습니다. `Nat`에 대한 그런 인스턴스는 예를 들어 다음과 같이 정의할 수 있습니다.

```lean
instance (priority := low) instNatbeq : BEq Nat where
  beq := Nat.beq
```

이 인스턴스에는 낮은 우선순위를 주어 표준 라이브러리에 있는 `BEq Nat` 인스턴스를 덮어쓰지 않게 했습니다. 이 장 뒷부분에서 보겠지만, 표준 라이브러리의 인스턴스는 사실 {name}`Nat.beq`에서 곧바로 나온 것이 아니라 `Nat`의 결정 가능한 동등성에서 유도된 것입니다. 여기서 이 인스턴스를 선언한 것은, 앞에서 {name}`instDefaultValueNat`으로 손수 작성한 `DefaultValue` 인스턴스의 모습을 보여 주었듯이, 손수 작성한 `BEq` 인스턴스가 어떻게 생겼는지 보여 주려는 것일 뿐입니다.

특정 인스턴스를 쓰고 싶다면 `@` 기호로 인스턴스 인자를 명시적 인자로 바꾸어 직접 넘겨줄 수 있습니다. 여기서는 우리가 만든 {name}`instNatbeq` 인스턴스를 콕 집어 넘겨줍니다.

```lean (name := evalInstNatbeq)
#eval @List.elemPoly Nat instNatbeq 1 [1,2,3]
```

```leanOutput evalInstNatbeq
true
```

::::exercise (rating := 1) (name := "List.elem_poly_eq_elem_nat")
{name}`List.elemPoly`를 자연수에 특수화하면 {name}`List.elemNat`과 일치함을 증명하세요.

```lean
theorem List.elemPoly_eq_elemNat (ms : List Nat) (n : Nat) : ms.elemPoly n = ms.elemNat n := by
  solution!(
  induction ms with
  | nil => rfl
  | cons hd tl ih =>
    rw [List.elemPoly_cons, List.elem_nat_cons, ih])
```
:::gradeTheorem 1 List.elemPoly_eq_elemNat
:::
::::

# 증명을 담는 타입클래스

위의 예제들은 인스턴스가 담을 수 있는 데이터에 아무 조건도 강제하지 않습니다. 타입만 맞으면 어떤 값이든 괜찮습니다. 하지만 데이터에 제약을 강제하는 것이 유용할 때도 있습니다. 예를 들어 어떤 타입에 원소가 하나만이 아니라 두 개 있다는 것을 명세하고 싶다고 해 봅시다. 첫 번째 시도는 다음과 같습니다.

```lean -keep
class HasTwoIncomplete (α : Type) where
  one : α
  two : α
```

아쉽게도 이 명세는 `one`과 `two`가 같은 항을 가리키는 것을 허용하므로 정확하지 않습니다. 다행히 Lean의 타입클래스는 데이터와 함께 증명도 담을 수 있으므로, 다음과 같이 써서 `one`과 `two`가 서로 다르도록 강제할 수 있습니다.

```lean
class HasTwo (α : Type) where
  one : α
  two : α
  one_neq_two : one ≠ two
```

인스턴스를 선언하는 방법은 앞에서와 거의 같지만, 이제는 {name}`HasTwo.one_neq_two` 필드에 증명이 필요하다는 점이 다릅니다.

```lean
instance : HasTwo Nat where
  one := 1
  two := 2
  one_neq_two := by lia
```

타입클래스(또는 트레이트)를 지원하는 대부분의 언어에서는 `one_neq_two` 같은 법칙을 형식적으로 강제할 수 없습니다. 그래서 필요한 불변식이 만족되는지를 작성자가 비형식적으로 확인해야 하고, 이는 버그로 이어질 수 있습니다.

::::exercise (rating := 1) (name := "HasThree") (manual := true)
{name}`DefaultValue`와 {name}`HasTwo`의 방식을 따라, 서로 다른 원소를 적어도 세 개 가진 타입을 명세하는 클래스 `HasThree`를 정의하고, {name}`Nat`에 대한 그 클래스의 인스턴스를 만드세요.

```lean
class HasThree (α : Type) where
  one : α
  two : α
  three : α
  one_neq_two : one ≠ two
  -- SOLUTION
  one_neq_three : one ≠ three
  two_neq_three : two ≠ three
  -- END SOLUTION

instance : HasThree Nat where
  one := 1
  two := 2
  three := 3
  one_neq_two := solution!(by intro contra; contradiction)
  -- SOLUTION
  one_neq_three := solution!(by lia)
  two_neq_three := solution!(by lia)
  -- END SOLUTION
```

:::grade
```
GRADE_MANUAL 1: HasThree
```
:::
::::

```lean
namespace Algebra
```

이 기능은 매우 강력해서, Lean에서는 연산자와 그 연산자들이 어떻게 상호작용하는지에 대한 법칙을 함께 담는 수학적 구조를 정의하는 데 폭넓게 쓰입니다. 간단한 예로, 타입클래스를 써서 _모노이드_(monoid)를 정의해 봅시다. 모노이드는 다음 네 가지로 이루어진 간단한 대수적 구조입니다.

* 타입 `α`로 나타내는 바탕 데이터 집합,
* `α` 타입의 두 원소를 하나로 합치는 연산자(`⊗`로 쓰고, 입력할 때는 `\otimes`라고 칩니다),
* "항등원"이라고 부르는, `α` 타입의 특정한 원소 `id`, 그리고
* `⊗` 연산과 `id`가 어떻게 상호작용하는지에 대한 몇 가지 법칙. 구체적으로는 다음과 같습니다.
    * `∀ x, id ⊗ x = x = x ⊗ id`, 그리고
    * `∀ x y z, x ⊗ (y ⊗ z) = (x ⊗ y) ⊗ z` (즉, `⊗` 연산이 결합 법칙을 만족한다는 것)

이 요구 사항들을 타입클래스 형태로 표현할 수 있습니다.

```lean
-- 먼저 연산자 ⊗를 위한 표기법 타입클래스를 정의합니다
class OpSet (α : Type) where
  op : α → α → α

infixr:70 " ⊗ " => OpSet.op

class Monoid (α : Type) extends (OpSet α) where
  id : α
  left_id  (x : α)  : id ⊗ x = x
  right_id (x : α)  : x ⊗ id = x
  assoc (x y z : α) : x ⊗ (y ⊗ z) = (x ⊗ y) ⊗ z
```

`extends` 키워드는 {name}`Monoid` 타입클래스가, 연산자를 갖춘 집합과 그 연산자의 표기법을 정의할 뿐인 {name}`OpSet` 타입클래스를 확장한다는 것을 나타냅니다. 객체 지향 언어에서 클래스가 그러하듯, {name}`Monoid` 타입클래스는 {name}`OpSet`의 필드를 "상속"합니다.

예상할 수 있듯이, {name}`Nat` 위의 `+` 연산자는 `0`을 항등원으로 하는 모노이드를 이룹니다. 참고로 {name}`Nat`의 {name}`OpSet` 인스턴스를 따로 정의할 필요는 없습니다. 두 클래스를 모두 구현하는 인스턴스 하나만 정의하면 됩니다.

```lean
instance : Monoid Nat where
  op := Nat.add
  id := 0
  left_id := by lia
  right_id := by lia
  assoc := by lia
```

:::dev "Daniel Sainati @dsainati" PotentialImprovement

Chris notes on GH: we're breaking a rule here about having diamonds on data carrying typeclasses,
something we do explain above. The way this works in Mathlib is that there are additive and
multiplicative variants of the classes, e.g. Monoid versus AddMonoid.

This is an isolated problem for now, not sure if/how we want to talk about this.
:::

::::exercise (rating := 1) (name := "NatMonoidMul") (manual := true)
그런데 `Nat`의 곱셈 _역시_ 모노이드를 이룹니다. 이 모노이드의 항등원은 무엇일까요?

```lean
instance : Monoid Nat where
  op := Nat.mul
  id := solution!(1)
  left_id := solution!(by lia)
  right_id := solution!(by lia)
  assoc := solution!(by lia)
```

:::grade
```
GRADE_MANUAL 1: NatMonoidMul
```
:::
::::

::::exercise (rating := 1) (name := "ListMonoidAppend") (manual := true)
다른 타입 위의 모노이드도 많이 있습니다. 전산학에서 가장 유용한 예로, 어떤 타입의 리스트든 {name}`List.append`를 연산자로 하여 모노이드를 이룹니다.

```lean
instance {α : Type} : Monoid (List α) where
  op := List.append
  id := solution!([])
  left_id := solution!(by simp)
  right_id := solution!(by simp)
  assoc := solution!(by simp)
```

:::grade
```
GRADE_MANUAL 1: ListMonoidAppend
```
:::
::::

{name}`Monoid`의 인스턴스를 정의하는 것 말고도, 타입클래스에 정의된 법칙만을 바탕으로 모노이드 일반에 대한 성질을 증명할 수도 있습니다. 모노이드에 관한 간단한 정리 하나는 모노이드의 항등원이 유일하다는 것입니다. 즉, 같은 집합 위에서 같은 연산자를 갖는 두 모노이드가 있다면, 그 항등원들도 같아야 합니다.

```lean
theorem id_unique {α : Type} {m₁ m₂ : Monoid α} (h : m₁.op = m₂.op) :
  m₁.id = m₂.id := by
    obtain @⟨op₁, id₁, left_id₁, right_id₁, assoc₁⟩ := m₁
    obtain @⟨op₂, id₂, left_id₂, right_id₂, assoc₂⟩ := m₂
    have h' : id₁ = id₂ := by
      -- 이렇게 하면 m₁의 연산자를 쓰는 곳이 생깁니다
      rw [← left_id₁ id₂]
      -- 가설을 써서 m₁의 연산자를 m₂의 연산자로 재작성합니다
      rw [h]
      -- 그다음 m₂의 오른쪽 항등원 법칙을 쓸 수 있습니다
      rw [right_id₂]
    -- 목표 `m₁.id = m₂.id`는 `id₁ = id₂`와 동치입니다
    -- 화면에는 `Monoid.id = Monoid.id`로 표시되기는 하지만 말입니다
    exact h'
```

위 증명에서는 {ref "Logic"}[Logic] 장에서 본 `obtain` 택틱으로 모노이드 인스턴스 `m₁`과 `m₂`를 구조 분해합니다. 이때 튜플 앞에 `@` 기호를 붙이면 {name}`Monoid`를 "평평하게 펼쳐서", {name}`OpSet`의 필드인 `op`와 {name}`Monoid`에만 있는 필드인 `id`, `left_id` 등을 한꺼번에 드러낼 수 있습니다. 위 증명을 한 단계씩 따라가다가 표기법이 헷갈린다면, `set_option pp.all true`나 `set_option pp.explicit true`를 설정해서 Lean이 무슨 일이 일어나는지 더 분명하게 보여 주게 할 수 있다는 것을 기억하세요. 예를 들어 인스턴스 `m₁`과 `m₂`는 `Monoid.id`의 암묵적 인자이므로 목표가 `Monoid.id = Monoid.id`로 표시됩니다. `pp.explicit true`를 설정하면 목표가 `@Eq α (@Monoid.id α m₁) (@Monoid.id α m₂)`로 표시됩니다.

_군_(group)은 _역원_ 연산 `inv`를 갖춘 특별한 모노이드로, 이 연산은 `∀ x, inv x ⊗ x = id = x ⊗ inv x`라는 성질을 만족합니다. {name}`Monoid`의 정의를 확장하여 이 새로운 특징을 담을 수 있습니다.

```lean
class Group (α : Type) extends (Monoid α) where
  inv : α → α
  left_inv  (x : α) : inv x ⊗ x = id
  right_inv (x : α) : x ⊗ inv x = id
```

그런데 앞에서 설명한 모노이드들은 군이 아닙니다. 예를 들어 자연수에는 `∀ x, x + inv x = 0 = inv x + x`를 만족하는 역원 연산이 없습니다. 하지만 정수에서는 덧셈이 군을 이룹니다.

::::exercise (rating := 1) (name := "IntGroupAdd") (manual := true)
```lean
instance : Group Int where
  op := Int.add
  id := solution!(0)
  inv := solution!(Int.neg)
  left_id := solution!(by lia)
  right_id := solution!(by lia)
  assoc := solution!(by lia)
  left_inv := solution!(by lia)
  right_inv := solution!(by lia)
```

:::grade
```
GRADE_MANUAL 1: IntGroupAdd
```
:::
::::

수학에서 군을 연구하는 분야를 _군론_(group theory)이라고 합니다. 군론의 가장 간단한 결과 몇 가지를 증명해 봅시다.

::::exercise (rating := 1) (name := "InverseUnique")
같은 집합 위에서 같은 연산으로 정의된 두 군은 역원 연산도 같아야 합니다.

```lean
theorem inv_unique {α : Type} {g₁ g₂ : Group α} (h : g₁.op = g₂.op) :
  g₁.inv = g₂.inv := by
    solution!
      ext x
      rw [← g₁.right_id (Group.inv x), ← g₁.right_inv x]
      rw [g₁.assoc, h, g₂.left_inv, g₂.left_id]
```
:::gradeTheorem 1 inv_unique
:::
::::

:::dev "Daniel Sainati @dsainati1" PotentialImprovement
Taking suggestions for additional simple group theory theorems to prove here.
:::

::::exercise (rating := 1) (name := "IdentityUnique")
모노이드의 어떤 원소가 항등원 법칙 중 하나만 만족하더라도(여기서는 왼쪽 법칙을 택합니다), 그 원소는 모노이드의 항등원과 같아야 합니다.

```lean
theorem Monoid.id_unique_left {α : Type} [Monoid α] (x : α)
    (hₗ : ∀ y, x ⊗ y = y) : x = id := by
  solution!
    rw [← right_id x]
    exact hₗ id
```

:::gradeTheorem 1 Monoid.id_unique_left
:::
::::

:::dev "@ionathanch" PotentialImprovement
To be honest I did not know how to prove this without the lemma
:::

::::exercise (rating := 2) (name := "InverseInverse")
어떤 원소의 역원의 역원은 자기 자신입니다. 이 사실은 중간 보조정리를 하나 거쳐서 증명합니다.

```lean
theorem inv_inv' {α : Type} {g : Group α} (x y z : α)
    (h₁ : g.inv x = y) (h₂ : g.inv y = z) : x = z := by
  solution!
    calc x
      _ = g.id ⊗ x          := by rw [g.left_id x]
      _ = (g.inv y ⊗ y) ⊗ x := by rw [g.left_inv y]
      _ = g.inv y ⊗ (y ⊗ x) := by rw [g.assoc]
      _ = z ⊗ (y ⊗ x)       := by rw [h₂]
      _ = z ⊗ (g.inv x ⊗ x) := by rw [h₁]
      _ = z ⊗ g.id          := by rw [g.left_inv]
      _ = z                 := by rw [g.right_id]

theorem inv_inv {α : Type} {g : Group α} (x : α) :
  g.inv (g.inv x) = x := by
    solution!
      symm; apply inv_inv' (y := g.inv x) <;> rfl
```

:::gradeTheorem 1 inv_inv' inv_inv
:::
::::

```lean
end Algebra
```

:::dev "Niklas Halonen (xhalo32)" PotentialImprovement
-- # API and Encapsulation

===
This section is still only the outline below; there is no reader-facing prose yet. It is also not
free-standing: the bullets name exactly the vocabulary the Maps section below uses without ever
defining it — `get` as the "public API counterpart" to `inner`, `toTotal` playing the same role
for `PartialMap`, and the recurring pattern of `*_def` lemmas marked "exposes
implementation-specific details ... avoid using outside the X namespace." Revisit alongside
the Maps section to decide whether to write this section now, using `get`/`inner` and
`toTotal`/`inner` as the worked examples, or leave it as a stub.
===

Here, we should tie back the story from early chapters about characterizing lemmas and definition
unfolding. When unfolding a definition directly without characterizing lemmas, the implementation
details are exposed. When downstream code can depend on implementation details of upstream library
code, it makes it more difficult for the upstream library to evolve.

Explain the following items:
- What is API and how does it relate to typeclasses
- What is encapsulation: public and private API
  - Function definitions and one-field structures are encapsulation boundaries
  - Definitions and structures are usually private, characterizing lemmas are public
  - Constructors of inductives are public
  - Mention `public`, `private` keywords and that we don't use them on the course?
  - One can mostly ignore proof terms due to proof irrelevance

Here is an example where the proof term is blocking a rewrite.
The solution is to simplify it away.

```lean +error
-- set_option pp.proofs true in
example {n m : Nat} {a : Fin n} {b : Fin m} (h₁ : n = m) (h₂ : a.val = b.val) :
    a = ⟨b.val, h₁ ▸ b.isLt⟩ := by
  -- ext
  -- dsimp only
  rw [← h₂]
```
:::

# 맵

_맵_(또는 "사전")은 일반적인 프로그래밍에서도, 프로그래밍 언어 이론에서도 어디에나 등장하는 자료 구조입니다. 이후의 권들에서도 여러 곳에서 맵이 필요하게 됩니다.

맵은 또한 이 장에서 다룬 개념들이 현실적인 예제 하나 안에서 한데 모이는 곳이기도 합니다. 오버로딩된 표기법, 타입클래스가 제공하는 기본값, 그리고 자료 구조가 우리가 기대하는 대로 동작함을 보장하는, 증명을 담은 인스턴스가 바로 그것입니다.

여기서는 맵을 두 종류로 정의합니다. 하나는 조회하려는 키가 없을 때 돌려줄 "기본" 원소를 포함하는 _전체 맵_(total map)이고, 다른 하나는 그 대신 성공이나 실패를 나타내는 옵션을 반환하는 _부분 맵_(partial map)입니다. 부분 맵은 전체 맵을 이용해 정의하며, 기본 원소로는 {name}`none`을 씁니다.

## 전체 맵

{ref "Lists"}[Lists] 장에서는 키-값 쌍의 리스트를 바탕으로, 조회 함수 `find`를 갖춘 부분 맵 추상화 `PartialMap`을 소개했습니다. 여기서는 그 대신 함수를 사용하는 맵 추상화를 제시합니다. 이 표현 방식의 장점은 {ref "Logic"}[Logic] 장에서 함수에 대해 보았던 것처럼 맵을 좀 더 _외연적인_ 관점에서 바라볼 수 있다는 것입니다. 모든 질의에 똑같이 응답하는 두 맵은 정확히 같은 함수로 표현됩니다. 덕분에 맵을 사용하는 증명이 단순해지는데, 정확히 어떻게 단순해지는지는 아래에서 서로 다른 갱신들 사이의 관계를 따지기 시작하면 보게 됩니다. 맵을 나타내는 이 함수는 `TotalMap`이라는 `structure` 안에 캡슐화합니다. 직관적으로 말해, 전체 맵은 `α` 타입의 키에서 `β` 타입의 값으로 가는 함수 `inner` 하나를 담고 있을 뿐입니다.

```lean
structure TotalMap (α : Type) (β : Type) where
  inner : α → β
```

"빈" {name}`TotalMap`은 모든 `α`를 같은 (기본) `β`로 보내는 맵입니다. 이 개념은 {name}`Inhabited` 타입클래스로 나타내는데, 이 타입클래스는 앞에서 만든 {name}`DefaultValue` 클래스의 표준 라이브러리 버전입니다. 함수 `TotalMap.empty`는 주어진 기본 원소를 갖는 빈 전체 맵을 내놓습니다.

```lean
namespace TotalMap

def empty {α β : Type} [Inhabited β] : TotalMap α β where
  inner := fun _ => default
```

앞에서 {name}`BEq`/{name}`DefaultValue` 인스턴스를 선언해 `==` 연산자와 {name}`DefaultValue.value`를 우리 타입에 연결했던 것처럼, 표준 라이브러리의 {name}`EmptyCollection` 타입클래스의 인스턴스를 선언하면 `∅` 기호를 이 빈 맵과 연결할 수 있습니다.

```lean
instance {α β : Type} [Inhabited β] : EmptyCollection (TotalMap α β) where
  emptyCollection := TotalMap.empty

theorem empty_def {α β : Type} [Inhabited β] :
    (∅ : TotalMap α β) = { inner := fun _ => default } := by rfl
```

예를 들어, 다음은 `Nat` 키를 `Nat` 값으로 보내는 빈 맵입니다.

```lean
def emptyNatMap : TotalMap Nat Nat := ∅
```

### 원소 가져오기

:::instructors
Note that `MyGetElem` has nothing to do with the encapsulation (`inner` vs `get`).
It's simply notation that expands to the public API (`get`).
:::

{name}`TotalMap`은 내부적으로는 함수로 구현되어 있지만, 이 사실을 공개 인터페이스에 드러내고 싶지는 않습니다. 그래서 클라이언트가 {name}`TotalMap`의 `inner` 함수를 직접 호출하기를 기대하는 대신, 맵에 질의하는 전용 함수를 정의합니다. 키에 연관된 값을 가져오는 이 함수 `get`은 {ref "Lists"}[Lists] 장의 리스트 기반 맵에서 `find`가 하던 역할을 맡습니다.

```lean
def get {α β : Type} (m : TotalMap α β) (a : α) := m.inner a

theorem get_def {α β : Type} {m : TotalMap α β} {a : α} :
  m.get a = m.inner a := by rfl

example : emptyNatMap.get 2 = 0 := by rfl
```

함수 {name}`get`은 {name}`TotalMap`의 구현 세부 사항인 {name}`inner`에 대응하는 공개 API입니다. {name}`get_def`는 추상화 너머를 "엿보는" 보조정리이므로 되도록 아껴 써야 하고, `TotalMap` 네임스페이스 안에서만 써야 합니다.

다음은 API 보조정리 {name}`empty_def`와 {name}`get_def`를 사용하는 예입니다.

```lean
example {n : Nat} : emptyNatMap.get n = 0 := by
  rewrite [get_def, emptyNatMap, empty_def, Nat.default_eq_zero]
  rfl
```

위 예에서는 흥미로운 점을 하나 짚어 보려고 평소에 쓰던 {tactic}`rw` 대신 {tactic}`rewrite`와 {tactic}`rfl`을 사용했습니다. 이 증명에서 재작성을 마치고 나면 `{ inner := fun x => 0 }.inner n = 0` 꼴의 목표가 남는데, 이 목표는 `rfl`로 해결할 수 있습니다. `{ inner := x }` 꼴의 구조체에 사영 `.inner`를 적용한 것은 `x`와 정의상 같기 때문입니다.

원소를 더 편리하게 가져올 수 있도록, {lean}`emptyNatMap.get 2` 대신 `emptyNatMap[2]`라고 쓸 수 있게 해 주는 표기법을 정의해 봅시다. {name}`get`에 직접 표기법을 붙일 수도 있지만(아래에서 `update`에는 바로 그렇게 합니다), 여기서는 그 대신 "원소 가져오기"를 별도의 타입클래스 `MyGetElem`으로 만들고 거기에 표기법을 붙이겠습니다. 이렇게 하면 `TotalMap`뿐 아니라 `MyGetElem` 인스턴스가 있는 어떤 타입에서든 `m[a]`가 `MyGetElem.getElem m a`로 해석됩니다.

같은 표기법이 여러 타입에 두루 쓸모 있을 때, 타입클래스로 표기법을 정의하는 것은 Lean에서 흔한 방식입니다. 이 방식은 이미 `==`에서 본 적이 있습니다. `x == y`는 {name}`BEq.beq`를 나타내는 표기법으로, `x`와 `y`의 타입이 무엇이든 인스턴스 탐색을 통해 해석됩니다. 바로 위에서도 {name}`EmptyCollection`의 오버로딩된 표기법을 보았는데, 거기서 `∅` 기호는 {name}`EmptyCollection.emptyCollection`을 나타내는 표기법이었습니다. 표준 라이브러리의 {name}`GetElem` 타입클래스에는 {name}`Array`, {name}`List`, {name}`Vector` 등 많은 인스턴스가 있는데, 우리의 타입클래스 `MyGetElem`은 이 타입클래스를 단순화한 버전입니다. 표기법을 타입클래스로 정의하는 방식을 보여 주려고 직접 만들어 보는 것입니다.

```lean
end TotalMap
```

`MyGetElem` 타입클래스는 타입 매개변수 세 개를 받습니다. 컬렉션의 구현 타입, 키의 타입, 값의 타입입니다.

```lean
class MyGetElem (coll : Type) (idx : Type) (elem : outParam Type) where
  getElem (xs : coll) (i : idx) : elem
```

(`outParam` 한정자는 신경 쓰지 않아도 됩니다. 타입클래스 추론을 돕도록 Lean에게 주는 힌트입니다.)

우리의 {name}`TotalMap`에 알맞은 {name}`MyGetElem` 인스턴스는 다음과 같습니다.

```lean
instance {α β : Type} : MyGetElem (TotalMap α β) α β where
  getElem m a := m.get a
```

이제 대괄호 구문을 {name}`MyGetElem.getElem`과 연결할 수 있습니다. 지금까지 사용자 정의 표기법에 써 온 `infixl`/`infixr`/`scoped macro` 형태 대신, 더 일반적인 `notation`/`macro_rules` 형태를 사용하겠습니다.

::::details "표기법 구현: `MyGetElem` 대괄호"
사용자 정의 표기법은 전에도 만든 적이 있습니다. 리스트를 위한 `::` 표기법과 `[...]` 표기법({ref "Lists"}[Lists] 장에서 만들었고, `[...]` 표기법으로 된 리스트를 다시 그 표기법으로 출력하기 위한 `app_unexpander`도 함께 정의했습니다), 그리고 산술을 위한 `+`/`*`/`==` 표기법이 그렇습니다. 하지만 그때는 늘 `infixl`/`infixr`나 `scoped macro`를 썼고, `m[a]` 구문이 동작하도록 더 일반적인 `notation`/`macro_rules` 형태를 꺼내 드는 것은 이번이 처음입니다. 이 메커니즘에 대한 자세한 내용은 [Metaprogramming in Lean 4](https://leanprover-community.github.io/lean4-metaprogramming-book/)의 5장과 6장에 나와 있습니다.

```lean
namespace MyGetElem

scoped macro_rules | `($xs[$i]) => ``(getElem $xs $i)

@[app_unexpander getElem]
def unexpandGetElem : Lean.PrettyPrinter.Unexpander
  | `($_ $xs $i) => `($xs[$i])
  | _ => throw ()
end MyGetElem

open scoped MyGetElem
```

표준 라이브러리가 이미 {name}`GetElem`을 위해 `x[i]` 구문을 선언해 두었으므로, 앞에서 했던 것처럼 `notation`을 정의할 필요 없이 `macro_rules`만 정의하면 됩니다. 이 규칙을 스코프 안으로 한정한 것은 기본 {name}`GetElem`을 모든 곳에서 덮어쓰지 않고 `open scoped MyGetElem`이 적용되어 있을 때만 덮어쓰기 위해서입니다.
::::

{name}`TotalMap`에 대한 {name}`MyGetElem` 인스턴스를 제공했으므로, 이제 `m[a]` 표기법으로 맵 `m`의 원소에 접근할 수 있습니다.

```lean
namespace TotalMap

theorem getElem_def {α β : Type} (m : TotalMap α β) (a : α) :
  m[a] = m.get a := by rfl

example : emptyNatMap[1] = default := by rfl

example {n : Nat} : emptyNatMap[n] = 0 := by
  rw [getElem_def, get_def, emptyNatMap]
  rw [empty_def, Nat.default_eq_zero]
```

{name}`TotalMap`의 공개 API에서는 `m.get a` 대신 `m[a]` 표기법을 쓰고 싶으므로, {name}`getElem_def`의 반대 방향을 {tactic}`simp` 보조정리로 제공합니다. 즉 `m[a]` 표기법이 {name}`TotalMap` API의 {tactic}`simp` 정규형입니다.

```lean
@[simp]
theorem get_eq_getElem {α β : Type} (m : TotalMap α β) (a : α) :
  m.get a = m[a] := by rfl

example {n : Nat} : emptyNatMap.get n = emptyNatMap[n] := by
  simp
```

이렇게 설계하면 구체적인 예제(어차피 보통은 {tactic}`rfl`로 풀립니다) 밖에서 {name}`getElem_def`를 써야 할 일이 최소한으로 줄어듭니다.

### 원소 갱신하기

이제 `update` 함수로 넘어갑시다. 이 함수는 맵 `m`, 키 `a`, 값 `b`를 받아서, `a`는 `b`로 보내고 나머지 키는 모두 `m`이 보내던 곳으로 보내는 새 맵을 반환합니다. 기존 맵 함수를 새 맵 함수로 감싸는 방식으로 구현합니다.

```lean
def update {α β : Type} (m : TotalMap α β) [BEq α] (a : α) (b : β) :
  TotalMap α β where
    inner := fun a' => bif a == a' then b else m[a']
```

예를 들어, `"foo"`와 `"bar"`는 {name}`true`로 보내고 나머지 키는 모두 {name}`false`로 보내는, {name}`String`에서 {name}`Bool`로 가는 맵을 다음과 같이 만들 수 있습니다.

```lean
def exampleMap :=
  (∅ : TotalMap String Bool)
    |>.update "foo" true
    |>.update "bar" true
```

여기서 `|>`는 Lean의 *파이프* 표기법입니다. `x |>.f y`는 `x.f y`를 뜻하며, 이 표기법을 쓰면 괄호를 겹겹이 쓰지 않고도 일련의 함수 호출이나 메서드 호출을 왼쪽에서 오른쪽으로 이어 쓸 수 있습니다.
:::dev "Benjamin Pierce (bcpierce00)" PotentialImprovement
Should we introduce this notation earlier?  (Are there good places to use it earlier?)
:::

맵 갱신을 위한 표기법도 도입합니다. 이번에는 {name}`MyGetElem` 때처럼 타입클래스와 그 전용 `notation`/`macro_rules` 장치를 거치지 않고, {name}`TotalMap.update`를 직접 가리키는 `notation`을 작성합니다. 인덱싱과 달리 {name}`update`는 여러 컨테이너 타입에 걸쳐 범용으로 동작할 필요가 없으므로(여기서 본뜰 만한, {name}`GetElem` 같은 표준 라이브러리 연산이 없습니다), 더 단순하고 직접적인 방법으로 충분합니다.

```lean
notation a:55 " →ₜ " b:55 " ; " m:55 => TotalMap.update m a b

theorem update_apply {α β : Type} [BEq α] (m : TotalMap α β)
  (a a' : α) (b : β) : (a →ₜ b ; m)[a'] =
  bif a == a' then b else m[a'] := by rfl
```

빈 맵을 갱신하려는 경우에는 표기법에서 맵을 생략할 수 있습니다.

```lean
notation a:55 " →ₜ " b:55 => TotalMap.update ∅ a b
```

이제 위의 `exampleMap`을 다음과 같이 정의할 수 있습니다.

```lean
def exampleMap' : TotalMap String Bool := "bar" →ₜ true ; "foo" →ₜ true ; ∅
def exampleMap'' : TotalMap String Bool := "bar" →ₜ true ; "foo" →ₜ true
```

```lean
example : exampleMap = exampleMap' := by rfl
example : exampleMap' = exampleMap'' := by rfl

example : exampleMap'["bar"] = true := by rfl
example : exampleMap'["foo"] = true := by rfl
example : exampleMap'["quux"] = false := by rfl
```

재작성을 이용해 갱신된 맵을 다루는 예도 몇 가지 살펴봅시다.

```lean
example : exampleMap'["bar"] = true := by
  rw [exampleMap', update_apply, BEq.rfl, Bool.cond_true]

example : exampleMap'["foo"] = true := by
  have h : ("bar" == "foo") = false := by simp
  rw [exampleMap', update_apply, h, Bool.cond_false]
  rw [update_apply, BEq.rfl, Bool.cond_true]

example : exampleMap'["quux"] = false := by
  have h₁ : ("bar" == "quux") = false := by simp
  have h₂ : ("foo" == "quux") = false := by rfl
  rw [exampleMap', update_apply, h₁, Bool.cond_false]
  rw [update_apply, h₂, Bool.cond_false]
  rw [empty_def, getElem_def, get_def, Bool.default_bool]
```

위의 `have ... = false by simp`/`by rfl`이 모두 통과하는 것은 `String`의 {name}`BEq` 인스턴스가 결국 그 {name}`DecidableEq` 인스턴스로부터 만들어지기 때문입니다. 이 메커니즘은 아래 "명제 결정하기"에서 자세히 설명합니다(거기서는 {name}`Nat`을 예로 들어 풀어 보지만, 이 관계는 일반적으로 성립합니다).

## 전체 맵에 대한 추론

이후의 권들에서 맵을 사용할 때는 맵이 어떻게 동작하는지에 관한 기본 성질이 여럿 필요합니다. 그중 몇몇은 우리 맵이 `α` 타입의 키를 비교하는 데 쓰는 {name}`BEq`에 의존합니다.

```recall
  class ReflBEq (α : Type) [BEq α] : Prop where
    rfl {a : α} : (a == a) = true
```

```recall
  class LawfulBEq (α : Type) [BEq α] : Prop extends ReflBEq α where
    eq_of_beq : {a b : α} → (a == b) = true → a = b
```

이 클래스들은 {name}`BEq`를 강화한 것으로, `==`가 반사적이며 명제적 동등성 `=`와 일치한다는 것을 명시합니다. 두 성질 모두 저절로 성립하지는 않습니다. {name}`BEq`의 유일한 의무는 아무 증명 없이 _어떤_ `Bool` 값을 반환하는 것뿐이므로, 임의의 `BEq` 인스턴스는 `=`와 맞든 안 맞든 무엇이든 계산할 수 있습니다. 아래에서는 두 사실이 모두 필요합니다. 반사성은 방금 갱신한 키를 조회하면 새 값이 나온다는 것을 보이는 데 필요하고, `=`와의 일치는 키 하나를 갱신해도 _다른_ 모든 키의 조회 결과는 바뀌지 않는다는 것을 보이는 데 필요합니다. `BEq`와 증명 가능한 동등성 사이의 이 차이는 아래 "명제 결정하기"에서 다시 다룹니다.

아래 연습문제를 풀지 않더라도 보조정리의 진술만큼은 확실히 이해해 두세요! 증명 중 일부에는 {ref "Logic"}[Logic] 장에서 다룬 외연성 택틱 {tactic}`ext`가 필요합니다.

첫 번째 성질은 빈 맵이 모든 키에 대해 기본 원소를 반환한다는 것입니다.

```lean
@[simp]
theorem getElem_empty {α β : Type} [BEq α] [Inhabited β] (a : α) :
  (∅ : TotalMap α β)[a] = default := by
    rw [empty_def, getElem_def, get_def]
```

다음으로, 맵 `m`의 키 `a`를 새 값 `b`로 갱신한 뒤 {name}`update`의 결과로 얻은 맵에서 `a`를 조회하면 `b`를 돌려받습니다.

```lean
@[simp]
theorem update_eq {α β : Type} [BEq α] [ReflBEq α] (m : TotalMap α β)
  (a : α) (b : β) : (a →ₜ b ; m)[a] = b := by
    rw [update_apply, BEq.rfl, Bool.cond_true]
```

반면에 맵 `m`의 키 `a₁`을 갱신한 뒤 그 결과 맵에서 _다른_ 키 `a₂`를 조회하면, `m`에서 조회했을 때와 같은 결과를 얻습니다.

::::exercise (rating := 2) (name := "update_neq")
```lean
@[simp]
theorem update_neq {α β : Type} [BEq α] [LawfulBEq α]
  {m : TotalMap α β} {a₁ a₂ : α} (h : a₁ ≠ a₂) (b : β) :
  (a₁ →ₜ b ; m)[a₂] = m[a₂] := by
  solution!
    rw [update_apply, beq_false_of_ne h, Bool.cond_false]
```
:::gradeTheorem 2 update_neq
:::
::::

남은 두 사실은 _맵 사이의_ 등식이므로, 먼저 두 맵이 언제 같은지를 정해 두어야 합니다. 전체 맵은 함수로 구현되어 있으므로, 이는 사실상 {ref "Logic"}[Logic] 장에서 본 함수 외연성 원리({name}`funext`)입니다. 즉 두 맵은 모든 키에서 값이 일치할 때 같습니다. 이 원리를 맵에 대해 한 번 기록해 두고 `@[ext]` 태그를 붙여 두면, 아래 증명들에서 {tactic}`ext` 택틱이 목표 `m₁ = m₂`를 키마다 성립해야 하는 점별(pointwise) 목표로 바꿔 줍니다.

{name}`TotalMap`이 구조체라는 점 때문에 일이 조금 복잡해집니다. 그 생성자 {name}`mk`의 단사성을 이용해야 하는데, Lean은 이를 {name}`mk.injEq`라는 이름으로 자동으로 제공합니다. 이를 이용하면 `m₁.inner = m₂.inner`로부터 `m₁ = m₂`를 증명할 수 있고, 그 반대도 마찬가지입니다.

```lean
@[ext]
theorem ext {α β : Type} {m₁ m₂ : TotalMap α β}
  (h : ∀ a : α, m₁[a] = m₂[a]) : m₁ = m₂ := by
    rw [TotalMap.mk.injEq]
    ext a; specialize h a
    rw [getElem_def, get_def, getElem_def, get_def] at h
    exact h
```

이 증명은 결국 {name}`mk.injEq`로 {name}`TotalMap` 래퍼를 벗겨 내어, 목표를 그 안에 있는 `.inner` 함수들 사이의 등식으로 바꾸는 것입니다. 그다음 안쪽의 {tactic}`ext` 호출이 {name}`funext`를 불러 증명을 마무리합니다. 이것은 _모든_ 함수 타입에 대한 표준 라이브러리의 외연성 원리로서 이미 단번에 증명되어 있으므로, {name}`TotalMap`에 특화해서 새로 증명해야 할 것은 아무것도 남지 않습니다. 이것이 맵을 함수로 표현했을 때 얻는, 증명이 단순해진다는 이득입니다.

:::dev "Mike Hicks (mwhicks1)" PotentialImprovement
Claude suggested the following, but I'm not sure I buy it, so leaving it out:

A hand-rolled representation doesn't get this for free. Consider the {ref "Lists"}[Lists] chapter's
list-based `PartialMap`: updating the same key to the same value twice, `update (update empty x 1) x
1`, agrees with a single `update empty x 1` at every key, but the two are _not_ equal as `PartialMap`
values — the shadowed entry is a genuinely different (longer) term, so the obvious extensionality
statement is simply false for that type, not just hard to prove. Getting an analogous `@[ext]`
principle for such a representation would mean changing the type itself — quotienting it by "same
`find` behavior" — not just writing one more lemma.

It's an attempted answer to a prior question from Niklas (xhalo32) about why the functional
approach is better. Not sure!
:::

이 외연성 원리를 보여 주는 예를 하나 살펴봅시다.

```lean
example : "bar" →ₜ true ; "foo" →ₜ true = "foo" →ₜ true ; "bar" →ₜ true := by
  ext a
  by_cases h : "bar" = a
  · subst h
    have h' : "foo" ≠ "bar" := by simp
    rw [update_eq, update_neq h', update_eq]
  · simp only [update_apply]
    rw [beq_false_of_ne h]
    simp
```

키 `a₁`과 `a₂`가 주어졌을 때, 택틱 {tactic}`by_cases` `h : a₁ = a₂`는 증명을 두 키가 같은 경우와 같지 않은 경우로 나눕니다. 같은 경우에는 `subst h`로 한쪽을 다른 쪽으로 바꿔 쓸 수 있고, 같지 않은 경우는 바로 {name}`update_neq`가 요구하는 조건입니다. 이 택틱을 이용해 다음 정리를 증명하세요. 이 정리는 키 `a`에 그 키가 `m`에서 이미 가지고 있던 값과 같은 값을 주도록 맵을 갱신하면, 그 결과가 `m`과 같다는 것을 말합니다.

::::exercise (rating := 2) (name := "update_same")
```lean
@[simp]
theorem update_same {α β : Type} [BEq α] [LawfulBEq α] (m : TotalMap α β)
  (a : α) : (a →ₜ m[a] ; m) = m := by
    solution!
      ext a'
      by_cases h : a = a'
      · subst h
        simp
      · simp [update_neq h]
```
:::gradeTheorem 2 update_same
:::
::::

비슷하게, 맵 `m`의 키 `a`를 값 `b₁`으로 갱신한 다음 같은 키 `a`를 다른 값 `b₂`로 다시 갱신하면, 그 결과 맵은 `m`에 두 번째 {name}`update`만 수행해서 얻은 더 단순한 맵과 똑같이 동작합니다(어떤 키에 적용해도 같은 결과를 냅니다).

::::exercise (rating := 2) (name := "update_shadow") (optional := true)
```lean
@[simp]
theorem update_shadow {α β : Type} [BEq α] [LawfulBEq α] (m : TotalMap α β)
  (a : α) (b₁ b₂ : β) : (a →ₜ b₂ ; a →ₜ b₁ ; m) = (a →ₜ b₂ ; m) := by
  solution!
    ext a'
    by_cases h : a = a'
    · subst h
      simp
    · simp [update_neq h]
```
::::

이제 {name}`update` 함수의 마지막 성질 하나를 증명하세요. 맵 `m`을 서로 다른 두 키에서 갱신할 때는 어떤 순서로 갱신하든 상관없다는 성질입니다.

::::exercise (rating := 3) (name := "update_permute")
```lean
theorem update_permute {α β : Type} [BEq α] [LawfulBEq α]
  {m : TotalMap α β} {a₁ a₂ : α} {b₁ b₂ : β} (h : a₁ ≠ a₂) :
  (a₁ →ₜ b₁ ; a₂ →ₜ b₂ ; m) = (a₂ →ₜ b₂ ; a₁ →ₜ b₁ ; m) := by
  solution!
    ext a
    by_cases h₁ : a₁ = a
    · subst h₁
      rw [update_eq, update_neq h.symm, update_eq]
    · rw [update_neq h₁]
      by_cases h₂ : a₂ = a
      · subst h₂
        rw [update_eq, update_eq]
      · rw [update_neq h₂, update_neq h₂, update_neq h₁]
```

:::gradeTheorem 3 update_permute
:::
::::

```lean
end TotalMap
```

## 구체적인 맵을 위한 표기법

구체적인 맵을 `{ "bar" ↦ true, "foo" ↦ true }`처럼 좀 더 자연스러운 표기법으로 쓸 수 있다면 좋지 않을까요? 이를 위해 키와 값으로 이루어진 간단한 구조체와, 그 구조체를 위한 `↦` 표기법을 정의합니다.

```lean
@[ext]
structure KVPair (K : Type) (V : Type) where
  key : K
  value : V

namespace KVPair
scoped notation k " ↦ " v => KVPair.mk k v
end KVPair

open scoped KVPair
```

다음으로 `Insert`와 `Singleton`의 인스턴스를 선언해 `TotalMap`에서도 이 표기법을 쓸 수 있게 합니다. 이 둘은 `List`, `Finset` 등 표준 라이브러리의 컨테이너들이 이미 지원하는 `{x, y, ...}`와 `{x}` 컬렉션 리터럴 표기법의 바탕이 되는 표준 라이브러리 타입클래스입니다.

```lean
namespace TotalMap

instance {α β : Type} [BEq α] : Insert (KVPair α β) (TotalMap α β) where
  insert kv m := kv.key →ₜ kv.value ; m

instance {α β : Type} [BEq α] [Inhabited β] : Singleton (KVPair α β) (TotalMap α β) where
  singleton kv := insert kv ∅

instance {α β : Type} [BEq α] [Inhabited β] : LawfulSingleton (KVPair α β) (TotalMap α β) where
  insert_empty_eq _ := by rfl

end TotalMap
```

새 표기법을 사용하는 예를 몇 가지 들어 보겠습니다.

```lean
example : ({ "bar" ↦ true, "foo" ↦ true }) = "bar" →ₜ true ; "foo" →ₜ true := by rfl

example : ({ "foo" ↦ true } : TotalMap String Bool)["foo"] = true := by rfl

example : ({ 1 ↦ 2, 1 ↦ 3 } : TotalMap Nat Nat)[1] = 2 := by rfl
```

맵의 타입을 명시해야 하는 까닭은, 타입 힌트가 없으면 Lean이 `{ "foo" ↦ true }`가 어떤 타입의 컬렉션인지 알지 못하기 때문입니다. `#check`로 확인해 보면 알 수 있습니다.

```lean (name := foo)
#check { "foo" ↦ true }
```

```leanOutput foo
{"foo" ↦ true} : ?m.4
```

타입 자리에 `?m.4`가 보이는데, 이는 Lean이 타입을 추론하지 못했다는 뜻입니다. 추론할 수 없는 타입에는 {name}`MyGetElem` 같은 타입클래스의 인스턴스가 하나도 없으므로, 다음 예에서는 타입클래스 해소 과정이 막혀 버립니다.

```lean -keep +error
example : ({ "foo" ↦ true })["foo"] = true := by rfl
```

## 부분 맵

마지막으로, 전체 맵 위에 _부분 맵_을 정의합니다. 원소 타입이 `β`인 부분 맵은 그저 원소 타입이 `Option β`이고 기본 원소가 {name}`none`인 전체 맵입니다.

```lean
structure PartialMap (α : Type) (β : Type) where
  inner : TotalMap α (Option β)

instance {α β : Type} : EmptyCollection (PartialMap α β) where
  emptyCollection := { inner := ∅ }
```

{name}`TotalMap` 때와 달리, 이 {name}`EmptyCollection` 정의에서는 `β`에 {name}`Inhabited` 인스턴스가 필요하지 않다는 점에 유의하세요. `Option β`에 자체 {name}`Inhabited` 인스턴스가 있기 때문입니다. {lean}`none`은 모든 {name}`Option` 타입의 값입니다.

이제 {name}`PartialMap`의 연산들을 정의해 봅시다. `PartialMap.toTotal`을 거쳐 {name}`TotalMap`의 연산들을 이용해 정의하겠습니다.

```lean
namespace PartialMap

def toTotal {α β : Type} (m : PartialMap α β) : TotalMap α (Option β) := m.inner

theorem toTotal_def {α β : Type} (m : PartialMap α β) : m.toTotal = m.inner := by rfl
```

{name}`toTotal_def`는 `PartialMap`의 구현 세부 사항을 드러낸다는 점에 유의하세요. 따라서 `PartialMap` 네임스페이스 밖에서는 이 보조정리를 쓰지 않는 것이 좋습니다. 이제 `getElem` 연산을 정의할 수 있습니다.

```lean
instance {α β : Type} : MyGetElem (PartialMap α β) α (Option β) where
  getElem m a := m.toTotal[a]

theorem getElem_def {α β : Type} (m : PartialMap α β) (a : α) : m[a] = m.toTotal[a] := by rfl
```

몇 가지 예를 보겠습니다.

```lean
def emptyNatMap : PartialMap Nat Nat where
  inner := ∅

example : emptyNatMap[1] = default := by rfl

example {n : Nat} : emptyNatMap[n] = none := by
  rw [getElem_def, toTotal_def, emptyNatMap]
  dsimp only
  rw [TotalMap.getElem_def, TotalMap.get_def]
  rw [TotalMap.empty_def, Option.default_eq_none]
```

이번에도 공개 API에서는 (`m.toTotal[a]` 대신) `m[a]` 표기법을 쓰고 싶으므로, {name}`getElem_def`의 반대 방향을 {tactic}`simp` 보조정리로 제공해 {tactic}`simp` 정규형이 `m[a]`임을 지정합니다.

```lean
@[simp]
theorem toTotal_eq_getElem {α β : Type} (m : PartialMap α β) (a : α) :
    m.toTotal[a] = m[a] := by rfl
```

이제 `update` 연산으로 넘어갑시다. 부분 맵의 어떤 키를 갱신한다는 것은 그 자리에 {name}`some` 값을 저장한다는 뜻입니다. 그래서 `a →ₜ some b ; m.toTotal`을 꺾쇠괄호로 감싸서, 즉 익명 생성자 구문을 사용해서 새 부분 맵을 만듭니다. 이는 `{ inner := a →ₜ some b ; m.toTotal }`이라고 쓰는 것과 같습니다. 또한 전체 맵 때와 비슷한 표기법도 도입합니다.

```lean
def update {α β : Type} [BEq α] (m : PartialMap α β) (a : α) (b : β) : PartialMap α β :=
  ⟨a →ₜ some b ; m.toTotal⟩

notation a:55 " →ₚ " b:55 " ; " m:55 => PartialMap.update m a b

notation a:55 " →ₚ " b:55 => PartialMap.update ∅ a b

def examplePmap : PartialMap String Bool := "Church" →ₚ true ; "Turing" →ₚ false
```

이제 {name}`toTotal`에 관한 몇 가지 기본 성질을 제시할 수 있습니다.

```lean
@[simp]
theorem toTotal_empty {α β : Type} : (∅ : PartialMap α β).toTotal =
  (∅ : TotalMap α (Option β)) := by rfl

@[simp]
theorem toTotal_update {α β : Type} [BEq α] (m : PartialMap α β)
  (a : α) (b : β) : (a →ₚ b ; m).toTotal = a →ₜ some b ; m.toTotal := by rfl
```

예를 들어, 구체적인 맵에 대해 이 성질들을 다음과 같이 사용할 수 있습니다.

```lean
example : (2 →ₚ 3)[2] = some 3 := by
  rw [getElem_def, toTotal_update, toTotal_empty, TotalMap.update_eq]
```

위 증명의 재작성들은 모두 계산을 한 단계씩 수행할 뿐이므로, 이 등식은 정의에 의해서도({tactic}`rfl`) 성립합니다.

```lean
example : (2 →ₚ 3)[2] = some 3 := by rfl
```

다음으로, 전체 맵에 관한 기본 보조정리들을 모두 부분 맵으로 옮겨 옵니다. 그러려면 먼저 부분 맵에 대한 외연성 보조정리를 증명해야 합니다. 외연성을 증명할 때는 {name}`mk.injEq`를 써서 {name}`PartialMap`의 생성자 {name}`mk`의 단사성을 활용합니다.

```lean
theorem toTotal_eq_iff {α β : Type} (m₁ m₂ : PartialMap α β) :
  m₁.toTotal = m₂.toTotal ↔ m₁ = m₂ := by
    rw [mk.injEq]
    rfl

@[ext]
theorem ext {α β : Type} {m₁ m₂ : PartialMap α β}
  (h : ∀ a : α, m₁[a] = m₂[a]) : m₁ = m₂ := by
    rw [← toTotal_eq_iff]
    exact TotalMap.ext h
```

이제 {name}`TotalMap`의 보조정리들을 옮겨 와 봅시다.

```lean
@[simp]
theorem getElem_empty {α β : Type} [BEq α] (a : α) :
  (∅ : PartialMap α β)[a] = none := by
    rw [getElem_def, toTotal_empty, TotalMap.getElem_empty, Option.default_eq_none]

@[simp]
theorem update_eq {α β : Type} [BEq α] [ReflBEq α]
  (m : PartialMap α β) (a : α) (b : β) : (a →ₚ b ; m)[a] = some b := by
    rw [getElem_def, toTotal_update, TotalMap.update_eq]

@[simp]
theorem update_neq {α β : Type} [BEq α] [LawfulBEq α]
  {m : PartialMap α β} {a₁ a₂ : α} (h : a₁ ≠ a₂) (b : β) :
  (a₁ →ₚ b ; m)[a₂] = m[a₂] := by
    simp only [getElem_def, toTotal_update]
    rw [TotalMap.update_neq h]

theorem update_shadow {α β : Type} [BEq α] [LawfulBEq α]
  (m : PartialMap α β) (a : α) (b₁ b₂ : β) :
  (a →ₚ b₂ ; a →ₚ b₁ ; m) = (a →ₚ b₂ ; m) := by
    apply ext
    intro x
    simp only [getElem_def, toTotal_update]
    rw [TotalMap.update_shadow]

theorem update_same {α β : Type} [BEq α] [LawfulBEq α] {m : PartialMap α β}
  {a : α} {b : β} (h : m[a] = some b) : (a →ₚ b ; m) = m := by
    apply ext
    intro x
    simp only [getElem_def, toTotal_update]
    rw [← h, getElem_def, TotalMap.update_same]

theorem update_permute {α β : Type} [BEq α] [LawfulBEq α]
  {m : PartialMap α β} {a₁ a₂ : α} {b₁ b₂ : β} (h : a₁ ≠ a₂) :
  (a₁ →ₚ b₁ ; a₂ →ₚ b₂ ; m) = (a₂ →ₚ b₂ ; a₁ →ₚ b₁ ; m) := by
    apply ext
    intro x
    simp only [getElem_def, toTotal_update]
    rw [TotalMap.update_permute h]

example : (2 →ₚ 3)[2] = some 3 := by
  simp

example : examplePmap["Post"] = none := by
  rw [examplePmap]
  simp
```

부분 맵에도 `{}` 표기법을 추가해 봅시다.

```lean
instance {α β : Type} [BEq α] : Insert (KVPair α β) (PartialMap α β) where
  insert kv m := kv.key →ₚ kv.value ; m

instance {α β : Type} [BEq α] : Singleton (KVPair α β) (PartialMap α β) where
  singleton kv := insert kv ∅

instance {α β : Type} [BEq α] : LawfulSingleton (KVPair α β) (PartialMap α β) where
  insert_empty_eq _ := by rfl

example : { 1 ↦ 2, 2 ↦ 3 } = 1 →ₚ 2 ; 2 →ₚ 3 := by rfl
```

마지막으로 하나 더 있습니다. 부분 맵에 대해서는 맵 포함 관계(map inclusion)라는 개념을 도입해 두면 편리합니다. 이는 한 맵의 모든 항목이 다른 맵에도 들어 있다는 것을 말합니다. Lean에는 이를 위한 표기법 `m₁ ⊆ m₂`가 이미 있으며, {name}`HasSubset` 인스턴스를 제공하면 이 표기법을 쓸 수 있습니다.

```lean
def Subset {α β : Type} (m₁ m₂ : PartialMap α β) : Prop :=
  ∀ {a : α} {b : β}, m₁[a] = some b → m₂[a] = some b

instance {α β : Type} : HasSubset (PartialMap α β) where
  Subset := PartialMap.Subset

theorem subset_def {α β : Type} (m₁ m₂ : PartialMap α β) :
    m₁ ⊆ m₂ ↔ (∀ {a : α} {b : β}, m₁[a] = some b → m₂[a] = some b) := by rfl
```

그러면 맵 갱신이 맵 포함 관계를 보존한다는 것, 즉 다음을 보일 수 있습니다.

```lean
theorem update_subset {α β : Type} [BEq α] [LawfulBEq α] (m₁ m₂ : PartialMap α β) (a : α) (b : β)
    (h : m₁ ⊆ m₂) : (a →ₚ b ; m₁) ⊆ (a →ₚ b ; m₂) := by
  rw [subset_def] at h ⊢
  intro a' b' hb
  by_cases ha : a = a'
  · subst ha
    rw [update_eq] at hb ⊢
    exact hb
  · rw [update_neq ha] at hb ⊢
    exact h hb

end PartialMap
```

이 성질은 변수 바인딩이 있는 언어에 대해 추론할 때 꽤 유용합니다. 예를 들어 _Type Systems_에서 보게 될 단순 타입 람다 계산법에서는 주어진 스코프에서 어떤 프로그램 변수가 정의되어 있는지 추적하는 데 맵을 사용합니다.

# 명제 결정하기

{ref "Logic"}[Logic] 장의 "결정 가능한 성질 다루기" 절에서는 주장을 ({name}`Bool` 타입의) 불리언으로 진술할 때와 ({lean}`Prop` 타입의) 명제로 진술할 때 각각 무엇을 얻고 무엇을 잃는지 살펴보았습니다. 여기서는 이 장 첫머리에서 풀지 않고 남겨 둔 매듭을 짓고, 그 과정에서 _결정 가능성_ 자체를 타입클래스로 형식화합니다.

## {name}`Decidable`과 동등성

"타입클래스가 필요한 이유"에서 {name}`Nat.beq`를 명시적으로 넘겨받는 `[0, 1].elemPolyEq Nat.beq 0`과 달리, `[0, 1].elemPoly 0`의 `==` 자리는 Lean이 자동으로 채워 넣었음을 떠올려 봅시다. Lean이 필요한 {name}`BEq` 인스턴스로 바로 그 {name}`Nat.beq` 함수를 채워 넣는다고 짐작하기 쉽지만, 사실은 그렇지 않습니다. Lean에게 인스턴스를 직접 합성해 보라고 하면 이를 확인할 수 있습니다:

```lean (name := synthBEqNat)
#synth BEq Nat
```

```leanOutput synthBEqNat
instBEqOfDecidableEq
```

이것은 무엇일까요? {name}`BEq`의 유일한 필드가 `beq : α → α → Bool`임을 떠올려 봅시다. {name}`instBEqOfDecidableEq`는 `beq a b := decide (a = b)`로 정해서 `BEq α` 인스턴스를 만듭니다. 그러면 {name}`decide`는 무엇일까요? 살펴봅시다:
```lean (name := decide_type)
#check @decide
```

```leanOutput decide_type
decide : (p : Prop) → [h : Decidable p] → Bool
```
{name}`decide`는 (`a = b` 같은) 명제와 그 명제가 결정 가능하다는 증명(즉, `Decidable (a = b)`)을 받아서, 그 명제의 참 또는 거짓에 해당하는 `Bool`을 반환한다는 것을 알 수 있습니다. 명제가 {name}`Decidable`이라는 것은 무슨 뜻일까요? 정의는 다음과 같습니다:

```recall
class inductive Decidable (p : Prop) where
  /-- Proves that `p` is decidable by supplying a proof of `¬ p` -/
  | isFalse (h : Not p) : Decidable p
  /-- Proves that `p` is decidable by supplying a proof of `p` -/
  | isTrue (h : p) : Decidable p
```

다시 말해 `Decidable p`는 하나의 명제 `p`가 참인지 거짓인지를 계산으로 판가름할 수 있음을 나타냅니다. (다만 "계산으로"에는 단서가 붙습니다. 나중에 고전 공리를 쓰면 계산되지 않는 `Decidable p` 인스턴스를 만들어 낼 수 있음을 보고, 그것이 무슨 뜻인지 설명하겠습니다.) 이 장 앞부분에서 본 {name}`HasTwo`의 `one_neq_two` 필드처럼 {name}`Decidable.isTrue`/{name}`Decidable.isFalse`도 증명을 담고 있습니다. 둘 다 어느 쪽 경우가 성립하는지와 함께 그 증명(`p`의 증명 또는 `¬p`의 증명)을 하나로 묶어 담습니다. {name}`instBEqOfDecidableEq`가 참조하는 `DecidableEq α`는 `∀ a b : α, Decidable (a = b)`를 뜻합니다. 즉, `α`의 모든 동등성 명제 `a = b`마다 이렇게 증명을 담은 값이 하나씩 있다는 것을 줄여 쓴 것입니다.

`decide (a = b)`는 `a = b`가 성립하는지를 실제로 계산하므로, 이런 식으로 `DecidableEq`에서 `BEq`를 유도하면 그 결과가 {name}`LawfulBEq`라는 것도 보장됩니다. 즉, 이렇게 만들어진 `beq`는 반드시 `=`에 부합합니다. 하지만 이 보장은 _이_ 인스턴스에 대한 사실일 뿐, {name}`BEq`가 모든 인스턴스에 요구하는 것은 아닙니다. 맵 절에서 짚었듯이 `beq`의 유일한 의무는 _어떤_ `Bool`이든 반환하는 것이고, 증명은 따라붙지 않습니다. 증명을 담는 것이 존재 이유의 전부인 `Decidable`의 생성자들과는 다릅니다. 따라서 {name}`List.elemPoly`의 `[BEq α]` 제약은 순전히 계산만으로 원소 포함 여부를 검사하는 데 충분한 가장 약한 가정입니다. 이 제약은 호출하는 쪽에 결정 가능한 동등성은 물론이고 `=`에 부합하는 비교조차 전혀 요구하지 않습니다.

:::dev "Mike Hicks (mwhicks1)" PotentialImprovement
Worth a sentence on the limits of `DecidableEq` inference: can a synthesized instance ever be
slower than a handwritten `beq`, and are there types for which Lean can't synthesize one at all?
:::

이 장 앞부분에서 손으로 작성한 `BEq Nat` 인스턴스, 즉 {name}`Nat.beq`로 직접 만든 낮은 우선순위의 인스턴스가 단지 군더더기일 뿐 아니라 더 나쁜 선택인 이유도 여기에 있습니다. `Nat.beq`가 실제로 `=`에 부합하기는 하지만, 그 사실을 Lean에게 자동으로 알려 주는 것은 아무것도 없습니다. 손으로 작성한 그 인스턴스가 {name}`LawfulBEq`임을 증명하려면 `Nat.beq`의 재귀적 정의에 대해 따로 귀납법을 써야 합니다. `DecidableEq Nat`에서 `BEq Nat`을 유도하면 그런 수고를 완전히 피할 수 있습니다. 앞에서 보았듯이 둘이 일치한다는 증명을 `Decidable` 인스턴스가 이미 담고 있기 때문입니다. 표준 라이브러리가 이 방식을 선호하는 것도 바로 이 때문입니다.

{name}`Decidable` 인스턴스가 있으면 명제의 참/거짓에 따른 계산, 즉 분기도 할 수 있습니다. `p`가 {lean}`Prop`이고 `a`와 `b`가 어떤 타입 `α`의 식일 때 `if p then a else b`라고 쓸 수 있습니다. 예를 들어 다음과 같이 쓸 수 있습니다.

```lean (name := if_eval_output)
#eval if 2 = 3 then "wrong" else "ok"
```

```leanOutput if_eval_output
"ok"
```

여기서 Lean은 명제 {lean}`2 = 3`에 대한 {name}`Decidable` 인스턴스를 합성합니다. `if`(내부적으로는 {name}`ite`)는 이 인스턴스로 경우를 나누어, {lean}`isTrue` 경우이면 `then` 분기의 결과를, {lean}`isFalse` 경우이면 `else` 분기의 결과를 반환합니다. 분기의 기준이 된 이 명제에 대한 인스턴스를 Lean에게 합성해 보라고 하면 어느 인스턴스가 쓰이는지 알 수 있습니다:

```lean (name := synthNatEq)
#synth Decidable (2 = 3)
```

```leanOutput synthNatEq
instDecidableEqNat 2 3
```

이것은 무엇일까요? 살펴봅시다.

```lean (name := instDecidableEqNat_print)
#print instDecidableEqNat
```

```leanOutput instDecidableEqNat_print
@[instance_reducible] def instDecidableEqNat : DecidableEq Nat :=
Nat.decEq
```

한 겹 더 들어가 보면 ...

```lean (name := decidable_eq_nat_print)
#print Nat.decEq
```

```leanOutput decidable_eq_nat_print
@[reducible] protected def Nat.decEq : (n m : Nat) → Decidable (n = m) :=
fun n m =>
  match h : n.beq m with
  | true => isTrue ⋯
  | false => isFalse ⋯
```

결국 {name}`Nat.beq`로 돌아왔습니다! 이 함수가 결과를 {name}`Bool`로 계산하면, {name}`Nat.decEq`는 그 계산 결과에 대한 증명을 {name}`Decidable` 인스턴스에 담아 반환합니다. 앞에서 합성된 {name}`Decidable` 인스턴스는 특정한 등식에 대한 것이었지만, 그것은 {lean}`instDecidableEqNat`을 특정한 {name}`Nat` 한 쌍에 적용한 것일 뿐이었습니다. 따라서 일반적인 경우에도 {lean}`instDecidableEqNat`이 쓰입니다.

```lean
def nat_eq (m n : Nat) : Bool := if m = n then true else false
```

하지만 이 함수를 조금만 일반화하면 실패합니다.

```lean -keep +error (name := generalEqError)
def eq {α : Type} (x y : α) : Bool := if x = y then true else false
```

```leanOutput generalEqError
failed to synthesize instance of type class
  Decidable (x = y)

Hint: Type class instance resolution failures can be inspected with the `set_option trace.Meta.synthInstance true` command.
```

Lean은 임의의 타입에 대해서는 결정 가능한 동등성 인스턴스를 합성할 수 없으므로, 이 장 첫머리에서 {name}`List.elemPoly`를 정의할 때 보았던 것과 같은 종류의 오류를 냅니다. 해결책도 똑같습니다. 인스턴스 암묵적 인자를 추가하면 됩니다.

```lean
def eq_dec {α : Type} [DecidableEq α] (x y : α) : Bool :=
  if x = y then true else false
```

Lean은 {name}`Decidable`인 명제의 증명을 위해 {tactic}`decide` 택틱이라는 형태로 약간의 자동화를 제공합니다. 앞에서 본 {name}`decide` _함수_와 혼동하지 마세요. 함수는 `Decidable` 인스턴스로부터 `Bool`을 계산할 뿐이지만, 택틱은 `decide p`가 `true`로 축약됨을 계산으로 확인한 뒤 둘 사이의 연결(아래에서 정확히 설명합니다)을 이용해 목표 `p`를 곧바로 해결합니다:

```lean
example : 3 = 3 := by decide
example : 2 ≠ 3 := by decide
```

{tactic}`decide` 택틱은 `Decidable` 인스턴스 밑에 깔린 불리언과 그 인스턴스가 결정하는 명제를 서로 잇는 두 보조정리에 기대고 있습니다. {name}`decide_eq_true_iff`는 `decide p = true ↔ p`라는 보조정리이고, {name}`decide_eq_false_iff_not`은 `decide p = false ↔ ¬p`라는 보조정리입니다. `decide`는 목표 `p`를 `decide p`가 `true`로 평가되는지 계산하는 문제로 바꾼 다음, 이 둘 중 첫 번째를 적용합니다.

## 동등성 너머의 {name}`Decidable`

{name}`instDecidableEqNat`은 Lean의 코어 라이브러리가 대신 유도해 주기 때문에 자동으로 동작합니다. 하지만 {tactic}`decide`로 풀고 싶은 명제마다 미리 만들어진 인스턴스가 딸려 있는 것은 아닙니다. 때로는 인스턴스를 직접 만들어야 합니다. 그것이 어떤 모습인지 보기 위해 {ref "Logic"}[Logic] 장의 "짝수" 예제를 다시 살펴봅시다. 그 장에서는 이 성질을 `Nat.even`({name}`Bool` 계산)과 `Nat.Even`({lean}`Prop`) 두 가지로 진술하고, `Nat.even_bool_prop`을 통해 _리플렉션_으로 둘을 연결했습니다. 그 장을 import하지 않아도 되도록, 관련된 부분을 별도의 네임스페이스에 (`Nat.` 접두사를 빼고) 여기 다시 적습니다:

```lean
namespace Reflection
```

```lean
def even (n : Nat) :=
  match n with
  | 0     => true
  | 1     => false
  | n + 2 => even n

theorem even_zero : even 0 = true := by rfl

theorem even_succ (n : Nat) :
    even (n + 1) = !(even n) := by
  induction n with
  | zero =>
    rfl
  | succ n' ih =>
    rw [even, ih, Bool.not_not]

def double (n : Nat) : Nat :=
  match n with
  | 0    => 0
  | n' + 1 => double n' + 2

theorem double_zero : double 0 = 0 := by rfl

theorem double_succ (n : Nat) : double (n + 1) = double n + 2 := by rfl

def Even x := ∃ n : Nat, x = double n

theorem even_double (k : Nat) : even (double k) = true := by
  induction k with
  | zero =>
    rw [double_zero, even_zero]
  | succ n ih =>
    rw [double_succ, even_succ, even_succ, Bool.not_not]
    exact ih

theorem even_double_exists (n : Nat) :
    ∃ (k : Nat), n = bif even n then double k else double k + 1 := by
  induction n with
  | zero =>
    exists 0
  | succ n ih =>
    obtain ⟨k, ih⟩ := ih
    rewrite [even_succ]
    by_cases h : even n
    · exists k
      rw [h] at ih ⊢
      subst ih
      rfl
    · exists k + 1
      rw [Bool.not_eq_true] at h
      rw [h] at ih ⊢
      subst ih
      rw [Bool.cond_false, Bool.not_false, Bool.cond_true]
      rfl

theorem even_iff_Even {n : Nat} : even n = true ↔ Even n where
  mp h := by
    have ⟨k, hk⟩ := even_double_exists n
    rw [h, Bool.cond_true] at hk
    subst hk
    exists k
  mpr h := by
    obtain ⟨k, hk⟩ := h
    subst hk
    exact even_double k
```

{name}`even_iff_Even`({ref "Logic"}[Logic]의 `Nat.even_bool_prop`을 여기로 옮겨 온 것)이 바로 우리에게 필요한, 필요충분조건 꼴의 리플렉션 보조정리입니다. 표준 라이브러리의 {name}`decidable_of_decidable_of_iff`는 임의의 `p ↔ q`를 따라 `Decidable` 인스턴스를 옮겨 줍니다. 즉, `Decidable p`로부터 `Decidable q`를 얻어 냅니다. 이것을 여기에 적용하기만 하면 `Decidable (Even n)` 인스턴스를 직접 만들 수 있습니다:

```lean
instance (n : Nat) : Decidable (Even n) :=
  decidable_of_decidable_of_iff even_iff_Even
```

이 함수의 타입을 보면 무엇을 받아서 무엇을 만들어 내는지 정확히 알 수 있습니다:

```lean (name := checkDdi)
#check @decidable_of_decidable_of_iff
```

```leanOutput checkDdi
@decidable_of_decidable_of_iff : {p q : Prop} → [Decidable p] → (p ↔ q) → Decidable q
```

`Decidable p` 인스턴스와 증명 `p ↔ q`가 주어지면 `Decidable q`를 만들어 냅니다. 여기서 `p`는 `even n = true`이고({name}`Bool`의 동등성은 언제나 결정 가능하므로 이미 결정 가능합니다), `q`는 `Even n`이며, 둘을 잇는 `p ↔ q`는 {name}`even_iff_Even`이 제공합니다. 내부적으로는 (주어진 `Decidable p` 인스턴스를 써서) `p`가 성립하는지 확인하고, 필요충분조건을 이용해 그렇게 얻은 `p` 또는 `¬p`의 증명을 `q` 또는 `¬q`의 증명으로 바꾼 다음, 그것을 {name}`Decidable.isTrue`/{name}`Decidable.isFalse`로 묶어 담습니다.

이제 {tactic}`decide` 택틱을 써서 이런 증명을 계산으로 끝낼 수 있고, `if` 식에서 `Even`을 쓸 수도 있습니다.

```lean
#check if Even 2 then "is even" else "is odd"
def odd (n : Nat) : Bool :=
  if Even n then false else true
example : Even 2 := by decide
example : Even 4 := by decide
example : Even 6 := by decide
example : Even 100 := by decide
example : ¬ Even 101 := by decide
example : ∀ n < 10, Even (2 * n) := by decide
example : ∀ n < 10, Even (2 * n) ∧ ¬ Even (2 * n + 1) := by decide
```

::::dev "Mike Hicks (mwhicks1)" PotentialImprovement

The following seems useful but I don't know where to put it.

The standard library's {name}`decidable_of_bool` builds a `Decidable p` the same general way, but
starting from a {name}`Bool` `b` and a proof `b = true ↔ p`, rather than from an existing
`Decidable` instance: it case-splits on `b` and packages the result with the
{name}`Decidable.isTrue`/{name}`Decidable.isFalse` constructors from the `recall` block above. We
can write that same case split by hand:

```lean
example {p : Prop} (b : Bool) (h : b = true ↔ p) : Decidable p := by
  by_cases hb : b
  · apply isTrue
    simp [← h, hb]
  · apply isFalse
    simp [← h, hb]
```
::::

## {name}`Decidable`과 고전 논리

{name}`instDecidableEqNat`이나 `Even`을 위해 우리가 만든 인스턴스 같은 계산 가능한 인스턴스는 이야기의 절반일 뿐입니다. Lean은 순수 수학처럼 계산 가능성에는 관심이 없는 분야에서도 자주 쓰입니다. {ref "Logic"}[Logic] 장의 "고전 논리 대 구성적 논리" 절에서 이미 `Classical.choice` 덕분에 Lean이 {name}`Classical.em`을 통해 _임의의_ 명제 `p`에 대해 `p ∨ ¬ p`를 증명할 수 있음을 보았습니다. 이는 일반적으로 어떤 계산 가능한 절차로도 할 수 없는 일입니다. 같은 공리를 쓰면 Lean은 임의의 `p`에 대해 `Decidable p` 인스턴스를 만들어 낼 수 있고, 덕분에 우리는 어떤 결정 절차로도 실제로 계산할 수 없는, 임의의 동등성을 판정하는 함수를 작성할 수 있습니다:

```lean -keep (name := eqNoncompPrint)
open scoped Classical in
noncomputable def eq {α : Type} (x y : α) := if x = y then true else false

set_option pp.all true in
#print eq
```

```leanOutput eqNoncompPrint
def Reflection.eq : {α : Type} → (x y : α) → Bool :=
fun {α : Type} (x y : α) => @ite.{1} Bool (@Eq.{1} α x y) (Classical.propDecidable (@Eq.{1} α x y)) Bool.true Bool.false
```

하지만 여기서는 `noncomputable` 키워드와 `Classical` 네임스페이스를 써서 계산에는 관심이 _없다는_ 것을 Lean에게 알렸습니다. 그러면 내부적으로는 타입클래스 합성이 스코프가 한정된(scoped) 인스턴스 {name}`Classical.propDecidable`을 찾을 수 있게 됩니다. 이 인스턴스는 선택 공리를 이용해 모든 명제가 _고전적으로_ 결정 가능하다는 증명을 제공합니다. 이런 정의는 증명에 쓰기에는 알맞지만, {tactic}`decide` 택틱이나 `#eval` 명령 같은 Lean의 계산 기능과 함께 쓸 수는 없습니다.

이를 구체적으로 확인하기 위해 맵 절의 {name}`TotalMap.update_same` 연습문제를 생각해 봅시다. 이 연습문제는 `[BEq α] [LawfulBEq α]`로만 제약된 완전히 일반적인 `α`에 대해, 맵에 이미 저장되어 있는 값으로 맵을 갱신해도 아무것도 바뀌지 않음을 증명합니다. 증명에서 {tactic}`by_cases` `h : a = a'`로 경우를 나눈 다음 `#print axioms update_same`을 실행하면 목록에 `Classical.choice`가 보일 것입니다. 하지만 `[BEq α]`, `[LawfulBEq α]`와 함께 `[DecidableEq α]`도 요구하면 동등성에 대한 진짜 결정 절차를 스코프 안으로 들여오게 되고, {tactic}`by_cases`는 배중률에 기대는 대신 그 결정 절차로 직접 경우를 나눕니다. 직접 해 보세요!

:::dev PotentialImprovement
This section could use a handful (5-6) of further worked exercises connecting `Decidable` and
`decide` to concrete reasoning tasks — starting with simple `Nat` properties and then moving to
richer examples in the style of the IndProp chapter's `reflect`/`reflect_iff` idiom, which relates
a `Bool` directly to a `Prop` (unlike `Decidable`, which only carries the proposition, not the
original boolean).
:::

```lean
end Reflection
```

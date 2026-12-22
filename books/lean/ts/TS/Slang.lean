import SFLMeta

open Verso.Genre Manual
open SFLMeta

#doc (Manual) "Slang: 산술식과 불리언 식" =>
%%%
tag := "Slang"
htmlSplit := .never
file := some "Slang"
%%%

::::full
*Logical Foundations*(LF)에서는 Lean으로 정리를 증명하고 함수형 프로그램을 작성하는 기본기를 익혔습니다. 이제부터는 방향을 바꾸어, Lean을 사용해 프로그램과 프로그래밍 언어의 성질에 대해 추론해 봅니다. 먼저 *Slang*(_simple language_, 즉 간단한 언어)이라고 부르는 언어부터 살펴봅시다. Slang은 단순하지만, 이 언어를 통해 프로그래밍 언어의 _구문_과 _의미론_을 명세하는 데 필요한 핵심 개념을 소개하고 그 개념이 Lean에서 어떻게 구현되는지 보일 수 있습니다.

(이 장은 *Type Systems*(TS)와 *Hoare Logic*(HL) 두 권에 한 글자도 다르지 않게 똑같이 실려 있습니다. 다른 권에서 이미 이 장을 공부했다면 안심하고 이 권의 다음 장으로 건너뛰어도 됩니다.)
::::

# 산술식과 불리언 식

:::instructors
At this point, I usually take some of the lecture time to
give a high-level picture of the structure of an interpreter, the
processes of lexing and parsing, the notion of ASTs, etc.  Might be
nice to work some of those ideas into the notes. - BCP
:::

::::full
Slang은 _산술식과 불리언 식_으로 이루어진 간단한 핵심 언어로, 간단한 계산과 논리 술어를 표현하기에 충분합니다.
::::

## 구문

```lean
namespace Slang
```

::::full
다음 두 정의는 산술식과 불리언 식의 _추상 구문_을 명세합니다.
::::

:::terse
Abstract syntax trees for arithmetic and boolean expressions:
:::

```lean
inductive Aexp where
  | num (n : Nat)
  | plus (a₁ a₂ : Aexp)
  | minus (a₁ a₂ : Aexp)
  | mult (a₁ a₂ : Aexp)

inductive Bexp where
  | bool (b : Bool)
  | eq (a₁ a₂ : Aexp)
  | neq (a₁ a₂ : Aexp)
  | le (a₁ a₂ : Aexp)
  | gt (a₁ a₂ : Aexp)
  | not (b : Bexp)
  | and (b₁ b₂ : Bexp)
```

::::full
이 장에서는 프로그래머가 실제로 작성하는 _구체 구문_을 이러한 추상 구문 트리로 옮기는 과정, 예를 들어 문자열 {lean}`"1 + 2 * 3"`을 `.plus (.num 1) (.mult (.num 2) (.num 3))`이라는 AST로 옮기는 과정은 다루지 않습니다.

비교를 위해, 같은 추상 구문을 정의하는 전통적인 BNF(Backus-Naur Form) 문법을 보이면 다음과 같습니다.

```bnf
a ::= nat
    | a "+" a
    | a "−" a
    | a "*" a ;
b ::= bool
    | a "=" a
    | a "≠" a
    | a "≤" a
    | a ">" a
    | "¬" b
    | b "∧" b ;
```

위의 Lean 버전과 비교하면...

  - BNF는 더 비형식적입니다. 예를 들어 BNF는 식의 표면 구문에 대해 몇 가지 힌트를 주지만(덧셈 연산을 중위 연산자 `+`로 쓴다는 사실 등), 어휘 분석과 구문 분석의 다른 측면(`+`, `-`, `*` 사이의 상대적 우선순위, 하위 식을 묶을 때 괄호를 쓰는 방식 등)은 정하지 않은 채로 둡니다. 이 서술을 (예를 들어 컴파일러를 구현하기 위해) 형식적 정의로 바꾸려면 추가 정보, 그리고 사람의 지능이 얼마간 필요합니다. Lean 버전은 이런 정보를 모두 일관되게 생략하고 오직 추상 구문에만 집중합니다.

  - 반대로 BNF 버전은 더 가볍고 읽기 쉽습니다. 비형식적이기 때문에 유연한데, 칠판 앞에서 토론할 때처럼 모든 세부 사항을 정확히 못박기보다 전반적인 아이디어를 전달하는 것이 더 중요한 상황에서는 이것이 큰 장점입니다.

    실제로 BNF와 비슷한 표기법은 수십 가지가 있고, 사람들은 그 사이를 자유롭게 오갑니다. 보통은 어떤 종류의 BNF를 쓰는지 굳이 밝히지도 않는데, 그럴 필요가 없기 때문입니다. 대략적인 비형식적 이해만 있으면 충분합니다.

두 종류의 표기법 모두에 익숙해지는 것이 좋습니다. 비형식적인 표기법은 사람 사이의 소통에, 형식적인 표기법은 구현과 증명을 수행하는 데 쓰입니다.
::::

## 의미론: 평가

프로그래밍 언어의 _의미론_은 그 언어로 작성한 프로그램에 의미를 부여합니다. Slang에서 각 산술식의 의미는 그 식을 _평가_해서 나오는 수입니다. 평가는 간단한 재귀 함수, 즉 인터프리터로 명세할 수 있습니다.

```lean
namespace Aexp
def eval (a : Aexp) : Nat :=
  match a with
  | num   n     =>  n
  | plus  a₁ a₂ =>  a₁.eval + a₂.eval
  | minus a₁ a₂ =>  a₁.eval - a₂.eval
  | mult  a₁ a₂ =>  a₁.eval * a₂.eval

@[simp] theorem eval_num (n : Nat) : (num n).eval = n := by rfl
@[simp] theorem eval_plus (a₁ a₂ : Aexp) :
    (plus a₁ a₂).eval = a₁.eval + a₂.eval := by rfl
@[simp] theorem eval_minus (a₁ a₂ : Aexp) :
    (minus a₁ a₂).eval = a₁.eval - a₂.eval := by rfl
@[simp] theorem eval_mult (a₁ a₂ : Aexp) :
    (mult a₁ a₂).eval = a₁.eval * a₂.eval := by rfl

example : eval (.plus (.num 2) (.num 2)) = 4 := by rfl
end Aexp
```

마찬가지로 불리언 식의 의미는 그 식을 평가해서 나오는 불리언입니다.

```lean
namespace Bexp
def eval (b : Bexp) : Bool :=
  match b with
  | bool b     =>  b
  | eq   a₁ a₂ =>  a₁.eval == a₂.eval
  | neq  a₁ a₂ =>  a₁.eval != a₂.eval
  | le   a₁ a₂ =>  a₁.eval ≤ a₂.eval
  | gt   a₁ a₂ =>  a₁.eval > a₂.eval
  | not  b₁    =>  !eval b₁
  | and  b₁ b₂ =>  eval b₁ && eval b₂

@[simp] theorem eval_bool (b : Bool) : (bool b).eval = b := by rfl
@[simp] theorem eval_eq (a₁ a₂ : Aexp) :
    (eq a₁ a₂).eval = (a₁.eval == a₂.eval) := by rfl
@[simp] theorem eval_neq (a₁ a₂ : Aexp) :
    (neq a₁ a₂).eval = (a₁.eval != a₂.eval) := by rfl
@[simp] theorem eval_le (a₁ a₂ : Aexp) :
    (le a₁ a₂).eval = (a₁.eval ≤ a₂.eval : Bool) := by rfl
@[simp] theorem eval_gt (a₁ a₂ : Aexp) :
    (gt a₁ a₂).eval = (a₁.eval > a₂.eval : Bool) := by rfl
@[simp] theorem eval_not (b : Bexp) : (not b).eval = !b.eval := by rfl
@[simp] theorem eval_and (b₁ b₂ : Bexp) :
    (and b₁ b₂).eval = (b₁.eval && b₂.eval) := by rfl
end Bexp
```

눈여겨볼 점이 있습니다. `≤`와 `>`는 {lean}`Prop` 값을 갖습니다. 즉 `a₁.eval ≤ a₂.eval`은 명제입니다. 그런데 {name}`Bexp.eval`은 {name}`Bool`을 반환하므로, Lean은 {name}`decide` 강제 변환을 암묵적으로 끼워 넣습니다. {name}`Bexp.eval_le`와 {name}`Bexp.eval_gt` 위에 마우스 포인터를 올려 보면 {name}`decide`를 호출하는 것을 확인할 수 있습니다.

::::quiz
다음 식을 평가하면 무엇이 나올까요?

```
Aexp.eval (.plus (.num 3) (.minus (.num 4) (.num 1)))
```

(A) true    (B) false    (C) 0    (D) 3    (E) 6
::::

:::quizSolution
(E) 6
:::

기술적인 사항을 하나 짚어 두겠습니다. 우리는 Slang의 의미론을 이른바 "큰 걸음" 스타일로 명세하고 있습니다. 각 `eval` 함수는 식(입력)을 "큰 걸음" 한 번에 그 의미(출력, 즉 수나 불리언)로 옮깁니다.
::::full
이는 한 번의 평가를 더 작은 여러 단계로 쪼개는 "작은 걸음" 스타일과 대조됩니다. 작은 걸음 스타일은 Type Systems 권에서 소개하며, Hoare Logic 권에서는 처음부터 끝까지 큰 걸음 스타일을 사용합니다.
::::

## 최적화

::::full
이제 이 정의들로 쓸모 있는 일을 해 볼 수 있습니다. 산술식을 받아 살짝 단순화하는 함수를 정의한다고 해 봅시다. 이 함수는 `0 + e`(즉 `.plus (.num 0) e`)가 나타나는 곳을 모두 그냥 `e`로 바꿉니다.
::::

```lean
namespace Aexp

def optimize0plus (a : Aexp) : Aexp :=
  match a with
  | num   n          => num n
  | plus  (num 0) e₂ => optimize0plus e₂
  | plus  e₁      e₂ => plus  (optimize0plus e₁) (optimize0plus e₂)
  | minus e₁      e₂ => minus (optimize0plus e₁) (optimize0plus e₂)
  | mult  e₁      e₂ => mult  (optimize0plus e₁) (optimize0plus e₂)
```

::::full
이 최적화가 올바르게 동작한다는 확신을 얻으려면 몇 가지 예제로 테스트해 보고 출력이 괜찮아 보이는지 확인할 수 있습니다.
::::

```lean
example :
    Aexp.optimize0plus (.plus (.num 2)
                               (.plus (.num 0)
                                      (.plus (.num 0) (.num 1))))
      = .plus (.num 2) (.num 1) := by rfl
```

::::full
하지만 최적화가 올바르다는 것, 즉 최적화된 식을 평가하면 _언제나_ 원래 식과 같은 결과가 나온다는 것을 확실히 하고 싶다면 증명해야 합니다!

다음은 `a`에 대한 귀납법으로 한 첫 번째 증명인데, 일부러 하나하나 명시적으로 적었습니다. 흥미로운 경우는 {name}`Aexp.plus`입니다. {name}`Aexp.optimize0plus`는 `plus (num 0) e`를 특별하게 다루므로, 증명을 함수 자체의 분기에 맞추기 위해 왼쪽 피연산자 `a₁`에 대해 경우를 나누고, 그것이 수 리터럴이면 그 수가 `0`인지에 대해서도 경우를 나눕니다. 생성자가 드러나고 나면 각 경우는 사실상 같은 주문으로 해결됩니다. {name}`Aexp.optimize0plus`를 펼치고, {name}`Aexp.eval`을 특성화 보조정리로 재작성한 다음, 귀납 가설로 마무리하는 것입니다. 그 때문에 증명이 얼마나 반복적이 되었는지 눈여겨보세요.
::::

```lean
theorem optimize0plus_sound (a : Aexp) :
    a.optimize0plus.eval = a.eval := by
  induction a with
  | num n => rfl
  | plus a₁ a₂ ih₁ ih₂ =>
    cases a₁ with
    | num n =>
      cases n with
      | zero =>
        simp only [optimize0plus, eval_plus, eval_num, Nat.zero_add]
        exact ih₂
      | succ n =>
        simp only [optimize0plus, eval_plus, eval_num]
        rw [ih₂]
    | plus b₁ b₂ =>
      simp only [optimize0plus, eval_plus] at ih₁ ⊢
      rw [ih₁, ih₂]
    | minus b₁ b₂ =>
      simp only [optimize0plus, eval_plus] at ih₁ ⊢
      rw [ih₁, ih₂]
    | mult b₁ b₂ =>
      simp only [optimize0plus, eval_plus] at ih₁ ⊢
      rw [ih₁, ih₂]
  | minus a₁ a₂ ih₁ ih₂ =>
    simp only [optimize0plus, eval_minus]
    rw [ih₁, ih₂]
  | mult a₁ a₂ ih₁ ih₂ =>
    simp only [optimize0plus, eval_mult]
    rw [ih₁, ih₂]
```

::::full
훨씬 더 잘할 수 있습니다. 앞에서 손으로 수행한 경우 분석, 즉 `plus (num 0) e` 분기에 도달하려고 `plus`를 한 꺼풀씩 벗겨 낸 작업은 {name}`Aexp.optimize0plus` 자신이 수행하는 경우 분석과 정확히 같습니다.
::::

{tactic}`fun_induction` 택틱은 함수 *자신의* 재귀 구조를 따라 귀납법을 수행합니다. `fun_induction Aexp.optimize0plus a`는 `optimize0plus`의 분기마다(특별한 `plus (num 0) e` 분기까지 포함해서) 목표를 하나씩 만들어 주므로, 중첩된 {tactic}`cases`가 사라집니다.

::::full
{name}`Aexp.optimize0plus`처럼 복잡한 함수에 `fun_induction`을 적용하기 전에, 더 간단한 함수에서 어떻게 동작하는지 먼저 살펴봅시다. `Nat.even`과 `Nat.odd`의 정의를 떠올려 봅시다.
::::

```lean
def Nat.even (n : Nat) :=
  match n with
  | 0 => true
  | 1 => false
  | n' + 2 => even n'

def Nat.odd (n : Nat) := Nat.even (n + 1)
```
::::full
보통 `n`에 대해 귀납법을 수행하면 자연수의 귀납적 정의에 있는 경우마다 하나씩, `0`과 `n' + 1`의 두 경우가 나옵니다. 하지만 {name}`Nat.even`에 대한 함수 귀납법은 그 정의의 각 경우에 대응하는 `0`, `1`, `n' + 2`의 세 경우를 만들어 냅니다.
::::
```lean
example (n : Nat) (h : Nat.even n = true) : Nat.odd n = false := by
  workinclass!
    fun_induction Nat.even n
    . rfl
    . contradiction
    . simp [Nat.odd, Nat.even] at *
      lia
```

::::full
이제 {name}`Aexp.optimize0plus`에 {tactic}`fun_induction`을 써 봅시다. 이렇게 하면 모든 목표가 같은 모양이 되므로, {tactic}`<;>` 조합자와 택틱 하나, 즉 {tactic}`simp_all`만으로 모든 목표를 일률적으로 공략할 수 있습니다. 이 택틱은 `@[simp]` 특성화 보조정리로 {name}`Aexp.eval`을 재작성하고, 지역 문맥에서 자동으로 찾아낸 귀납 가설을 사용해 각 목표를 닫습니다. 증명 전체가 두 줄로 줄어듭니다.
::::

::::terse
We can use {tactic}`fun_induction` to achieve a much shorter proof.
::::

```lean
theorem optimize0plus_sound' (a : Aexp) :
    a.optimize0plus.eval = a.eval := by
  fun_induction Aexp.optimize0plus a <;> simp_all

end Aexp
```

::::::full
:::::exercise (rating := 3) (name := "optimize0plus_sound")
{name}`Aexp.optimize0plus` 변환은 {name}`Aexp`의 값을 바꾸지 않으므로, {name}`Bexp` 안에 나타나는 모든 {name}`Aexp`에 이 변환을 적용해도 {name}`Bexp`의 값은 바뀌지 않아야 합니다. {name}`Bexp`에 대해 이 변환을 수행하는 함수를 작성하고 그 함수가 건전함을 증명하세요. 방금 살펴본 조합자들을 활용해 증명을 최대한 짧고 우아하게 만들어 보세요.

```lean
def Bexp.optimize0plus (b : Bexp) : Bexp := solution!(
  match b with
  | bool b    =>  bool b
  | eq a₁ a₂  =>  eq a₁.optimize0plus a₂.optimize0plus
  | neq a₁ a₂ =>  neq a₁.optimize0plus a₂.optimize0plus
  | le a₁ a₂  =>  le a₁.optimize0plus a₂.optimize0plus
  | gt a₁ a₂  =>  gt a₁.optimize0plus a₂.optimize0plus
  | not b₁    =>  not (optimize0plus b₁)
  | and b₁ b₂ =>  and (optimize0plus b₁) (optimize0plus b₂))

theorem Bexp.optimize0plus_test1 :
    Bexp.optimize0plus
        (.not (.gt (.plus (.num 0) (.num 4)) (.num 8)))
      = (.not (.gt (.num 4) (.num 8))) := solution!(by rfl)
```

:::autogradedHole Bexp.optimize0plus
:::

:::gradeTheorem "0.5" Bexp.optimize0plus_test1
:::

```lean
theorem Bexp.optimize0plus_test2 :
    Bexp.optimize0plus
        (.and (.le (.plus (.num 0) (.num 4)) (.num 5)) (.bool true))
      = (.and (.le (.num 4) (.num 5)) (.bool true)) :=
    solution!(by rfl)
```

:::gradeTheorem "0.5" Bexp.optimize0plus_test2
:::

```lean
theorem Bexp.optimize0plus_sound (b : Bexp) :
    b.optimize0plus.eval = b.eval := by
  solution!
    fun_induction Bexp.optimize0plus b <;>
      simp_all [Aexp.optimize0plus_sound]
```

:::gradeTheorem 2 Bexp.optimize0plus_sound
:::
:::::

::::::

::::::full
:::::exercise (rating := 4) (name := "optimize") (optional := true)
{name}`Aexp.optimize0plus`가 구현하는 최적화는 산술식과 불리언 식에 적용할 수 있는 수많은 최적화 가운데 하나일 뿐입니다. 더 정교한 최적화기를 작성하고 그것이 올바름을 증명하세요. (작게 시작하는 것이 가장 쉬울 것입니다. 간단한 최적화 하나와 그 정확성 증명만 추가한 다음, 조금씩 더 흥미로운 것으로 키워 나가세요.)
:::::

::::::

# 관계로서의 평가

::::full
지금까지 {name}`Aexp.eval`과 {name}`Bexp.eval`을 재귀로 정의한 함수로 제시했습니다. 평가를 바라보는 또 다른 방법, 흔히 더 유연한 방법은 평가를 식과 그 값 사이의 _관계_로 보는 것입니다. 이 관점에서는 다음과 같은 귀납적 정의가 나옵니다.
::::

```lean
inductive Aexp.EvalR : Aexp → Nat → Prop where
  | num (n : Nat) : EvalR (.num n) n
  | plus {a₁ a₂ : Aexp} {n₁ n₂ : Nat}
      (h₁ : EvalR a₁ n₁) (h₂ : EvalR a₂ n₂) :
      EvalR (.plus a₁ a₂) (n₁ + n₂)
  | minus {a₁ a₂ : Aexp} {n₁ n₂ : Nat}
      (h₁ : EvalR a₁ n₁) (h₂ : EvalR a₂ n₂) :
      EvalR (.minus a₁ a₂) (n₁ - n₂)
  | mult {a₁ a₂ : Aexp} {n₁ n₂ : Nat}
      (h₁ : EvalR a₁ n₁) (h₂ : EvalR a₂ n₂) :
      EvalR (.mult a₁ a₂) (n₁ * n₂)
```

이 정의의 스타일에 대해 한 가지 덧붙이겠습니다. 이 관계를 *위치 기반* 가설, 즉 전제에 이름을 붙이지 않은 가설로 제시할 수도 있었습니다.

```lean
namespace ArithUnnamed

inductive Aexp.EvalR : Aexp → Nat → Prop where
  | num (n : Nat) : EvalR (.num n) n
  | plus {a₁ a₂ : Aexp} {n₁ n₂ : Nat} :
      EvalR a₁ n₁ → EvalR a₂ n₂ → EvalR (.plus a₁ a₂) (n₁ + n₂)
  | minus {a₁ a₂ : Aexp} {n₁ n₂ : Nat} :
      EvalR a₁ n₁ → EvalR a₂ n₂ → EvalR (.minus a₁ a₂) (n₁ - n₂)
  | mult {a₁ a₂ : Aexp} {n₁ n₂ : Nat} :
      EvalR a₁ n₁ → EvalR a₂ n₂ → EvalR (.mult a₁ a₂) (n₁ * n₂)

end ArithUnnamed
```

::::full
위의 버전은 규칙을 조금 더 읽기 쉽게 해 주지만, 이 관계가 관련된 증명에서 가설에 붙는 이름을 통제하기가 더 어렵습니다. 그래서 우리는 이름을 붙이는 스타일을 택합니다.
::::

{name}`Aexp.EvalR`에 대한 중위 표기법이 있으면 편리할 것입니다. 산술식 `e`가 값 `n`으로 평가된다는 뜻으로 `e ⇓ n`이라고 쓰겠습니다. `⇓` 기호는 `\Downarrow`라고 쳐서 입력합니다.

```lean
namespace Aexp
scoped notation:55 e:56 " ⇓ " n:56 => EvalR e n
```

::::full
`notation`은 귀납 타입 정의 바로 뒤에 선언합니다. `scoped` 키워드를 쓰면 표기법의 스코프를 `Aexp` 네임스페이스로 한정할 수 있으므로, 나중에 다른 평가 관계에 쓸 다른 표기법과 충돌하지 않습니다.
::::

## 추론 규칙 표기법

::::full
비형식적으로 논의할 때는 {name}`Aexp.EvalR`이나 그와 비슷한 관계의 규칙을 더 읽기 쉬운 그림 형태인 _추론 규칙_으로 쓰는 것이 편리합니다. 추론 규칙에서는 선 위에 있는 전제들이 선 아래에 있는 결론을 정당화합니다. 예를 들어 생성자 `plus`는 다음과 같이 추론 규칙으로 쓸 수 있습니다.

```display +centered
      a₁ ⇓ n₁
      a₂ ⇓ n₂
--------------------   (plus)
plus a₁ a₂ ⇓ n₁ + n₂
```

이 규칙과, 가설에 이름을 붙이지 않은 버전의 귀납 타입 정의가 구조적으로 대응한다는 점에 주목하세요.

```display
| plus (a₁ a₂ : Aexp) (n₁ n₂ : Nat) :
    EvalR a₁ n₁ →
    EvalR a₂ n₂ →
    EvalR (.plus a₁ a₂) (n₁ + n₂)
```

형식적으로 보면 추론 규칙에는 심오한 것이 전혀 없습니다. 추론 규칙은 함의를 비형식적으로 적는 표기법일 뿐입니다. 오른쪽의 규칙 이름은 생성자 이름으로 읽고, 선 위의 전제들 사이의 줄바꿈 하나하나(그리고 선 자체)는 `→`로 읽으면 됩니다. 규칙에 등장하는 모든 변수(`a₁`, `n₁` 등)는 맨 앞의 전칭 양화사에 암묵적으로 속박되어 있습니다. (이런 변수는 우리가 정의하는 언어의 변수와 구별하기 위해 흔히 _메타변수_라고 부릅니다. 지금은 우리의 산술식에 변수가 없지만, 곧 추가할 것입니다.) 규칙 전체는 하나의 귀납적 선언으로 암묵적으로 감싸여 있는 것으로 이해합니다. 비형식적인 글에서는 이를 "{name}`Aexp.EvalR`을 다음 규칙들에 대해 닫혀 있는 가장 작은 관계라고 하자..."와 같은 식으로 나타내기도 합니다.

정리하면 이렇습니다.
::::
추론 규칙 한 묶음은 하나의 귀납적 정의에 대응합니다. 각 규칙의 이름은 생성자 이름에 대응하고, 선 위에는 전제가, 선 아래에는 결론이 옵니다. `a₁`이나 `n₁` 같은 메타변수는 암묵적으로 전칭 양화됩니다. 규칙 전체는 `⇓`를 이 규칙들에 대해 닫혀 있는 가장 작은 관계로 정의합니다.

```display +centered
      ───────── (num)
      num n ⇓ n

       a₁ ⇓ n₁
       a₂ ⇓ n₂
──────────────────── (plus)
plus a₁ a₂ ⇓ n₁ + n₂

       a₁ ⇓ n₁
       a₂ ⇓ n₂
───────────────────── (minus)
minus a₁ a₂ ⇓ n₁ - n₂

       a₁ ⇓ n₁
       a₂ ⇓ n₂
 ──────────────────── (mult)
 mult a₁ a₂ ⇓ n₁ * n₂
```

:::dev "Benjamin Pierce (bcpierce00)" PotentialImprovement
The first two quizzes here seem kind of boring.
:::

::::quiz
다음을 증명하려면 어떤 규칙이 필요할까요?

```
.mult (.plus (.num 3) (.num 1)) (.num 0) ⇓ 0
```

(A) `num`과 `plus`
(B) `num`만
(C) `num`과 `mult`
(D) `mult`와 `plus`
(E) `num`, `mult`, `plus`
::::

:::quizSolution
(E) `num`, `mult`, `plus`
:::

::::hide
-- QUIZ
/-
  Which rules are needed to prove the following?

  ```
  .minus (.num 3) (.minus (.num 2) (.num 1)) ⇓ 2
  ```

  (A) `num` and `plus`
  (B) `num` only
  (C) `num` and `minus`
  (D) `minus` and `plus`
  (E) `num`, `minus`, and `plus`
-/
-- /QUIZ
::::

:::dev "Michael Hicks (mwhicks1)" BeforeNextRelease
Not sure if we need ⇓b, or whether we can define
⇓ overloaded. Don't understand Lean notation yet!
:::
:::dev "Chris Henson (chenson₂018)" BeforeNextRelease
About `Bexp.eval` below: We should discuss a way to recall definitions without
having to write them out manually like this. I think a simple `#print` may work as an
alternative, assuming there are no namespace issues.
:::

::::::full
:::::exercise (rating := 1) (name := "beval_rules") (manual := true) (optional := true)
{name}`Bexp.eval` 함수의 정의를 다시 보입니다.

```display
def Bexp.eval (b : Bexp) : Bool :=
  match b with
  | bool b     => b
  | eq   a₁ a₂ => a₁.eval == a₂.eval
  | neq  a₁ a₂ => a₁.eval != a₂.eval
  | le   a₁ a₂ => a₁.eval ≤ a₂.eval
  | gt   a₁ a₂ => a₁.eval > a₂.eval
  | not  b₁    => !eval b₁
  | and  b₁ b₂ => eval b₁ && eval b₂
```

이에 대응하는, 관계로서의 불리언 평가 정의를 추론 규칙 표기법으로 써 보세요.

::::solution
Answer (`⇓` is defined below):
```display +centered
──────────── (bool)
bool bv ⇓ bv

       a₁ ⇓ n₁
       a₂ ⇓ n₂
───────────────────── (eq)
eq a₁ a₂ ⇓ (n₁ == n₂)

      a₁ ⇓ n₁
      a₂ ⇓ n₂
──────────────────── (neq)
neq a₁ a₂ ⇓ n₁ != n₂

         a₁ ⇓ n₁
         a₂ ⇓ n₂
────────────────────────── (le)
le a₁ a₂ ⇓ (Nat.ble n₁ n₂)

          a₁ ⇓ n₁
          a₂ ⇓ n₂
─────────────────────────── (gt)
gt a₁ a₂ ⇓ !(Nat.ble n₁ n₂)

  b ⇓ bv
─────────── (not)
not b ⇓ !bv

       b₁ ⇓ bv₁
       b₂ ⇓ bv₂
────────────────────── (and)
and b₁ b₂ ⇓ bv₁ && bv₂
```
::::

:::grade
```
GRADE_MANUAL 1: beval_rules
```
:::
:::::

::::::

## 두 정의의 동치

평가의 관계적 정의와 함수적 정의가 일치한다는 것은 어렵지 않게 증명할 수 있습니다.

```lean
theorem evalR_iff_eval (a : Aexp) (n : Nat) :
    a ⇓ n ↔ a.eval = n := by
  constructor
  · intro h
    induction h with
    | num n => rfl
    | plus h₁ h₂ ih₁ ih₂ => simp only [eval_plus]; rw [ih₁, ih₂]
    | minus h₁ h₂ ih₁ ih₂ => simp only [eval_minus]; rw [ih₁, ih₂]
    | mult h₁ h₂ ih₁ ih₂ => simp only [eval_mult]; rw [ih₁, ih₂]
  · intro h
    subst h
    induction a with
    | num n => exact .num n
    | plus a₁ a₂ ih₁ ih₂ => exact .plus ih₁ ih₂
    | minus a₁ a₂ ih₁ ih₂ => exact .minus ih₁ ih₂
    | mult a₁ a₂ ih₁ ih₂ => exact .mult ih₁ ih₂
```

앞 절에서 했던 것처럼 자동화를 더 활용하면 증명을 꽤 많이 줄일 수 있습니다.

```lean
theorem evalR_iff_eval' (a : Aexp) (n : Nat) :
    a ⇓ n ↔ a.eval = n := by
  workinclass!
    constructor <;> intro h
    · induction h <;> simp_all
    · subst h
      induction a <;> constructor <;> assumption

end Aexp
```

::::::full
```lean
namespace Bexp
open scoped Aexp -- Aexp.EvalR에 쓰는 ⇓ 표기법을 엽니다
```

:::::exercise (rating := 3) (name := "bevalR")
{name}`Aexp.EvalR`과 같은 스타일로 관계 `Bexp.EvalR`을 작성하고, 그것이 {name}`Bexp.eval`과 동치임을 증명하세요.

```lean
inductive EvalR : Bexp → Bool → Prop where
  -- SOLUTION
  | bool (b : Bool) : EvalR (.bool b) b
  | eq {a₁ a₂ : Aexp} {n₁ n₂ : Nat} (h₁ : a₁ ⇓ n₁) (h₂ : a₂ ⇓ n₂) :
      EvalR (.eq a₁ a₂) (n₁ == n₂)
  | neq {a₁ a₂ : Aexp} {n₁ n₂ : Nat} (h₁ : a₁ ⇓ n₁) (h₂ : a₂ ⇓ n₂) :
      EvalR (.neq a₁ a₂) (n₁ != n₂)
  | le {a₁ a₂ : Aexp} {n₁ n₂ : Nat} (h₁ : a₁ ⇓ n₁) (h₂ : a₂ ⇓ n₂) :
      EvalR (.le a₁ a₂) (n₁ ≤ n₂)
  | gt {a₁ a₂ : Aexp} {n₁ n₂ : Nat} (h₁ : a₁ ⇓ n₁) (h₂ : a₂ ⇓ n₂) :
      EvalR (.gt a₁ a₂) (n₁ > n₂)
  | not {b : Bexp} {bv : Bool} (h : EvalR b bv) : EvalR (.not b) (!bv)
  | and {b₁ b₂ : Bexp} {bv₁ bv₂ : Bool}
      (h₁ : EvalR b₁ bv₁) (h₂ : EvalR b₂ bv₂) :
      EvalR (.and b₁ b₂) (bv₁ && bv₂)
  -- END SOLUTION

scoped notation:55 e:56 " ⇓ " b:56 => EvalR e b
```

:::autogradedHole Bexp.EvalR
:::

```lean
theorem evalR_iff_eval (b : Bexp) (bv : Bool) :
    b ⇓ bv ↔ b.eval = bv := by
  solution!
    constructor <;> intro h
    · induction h <;> simp_all [Aexp.evalR_iff_eval]
    · subst h
      induction b <;> constructor <;> simp_all [Aexp.evalR_iff_eval]
```

:::gradeTheorem 3 evalR_iff_eval
:::
:::::

```lean
end Bexp
```
::::::

```lean
end Slang
```

## 함수적 정의와 관계적 정의

::::full
산술식과 불리언 식의 평가를 정의할 때 함수적 정의를 쓸지 관계적 정의를 쓸지는 주로 취향의 문제입니다. 하지만 관계적 정의가 함수적 정의보다 훨씬 잘 맞는 상황도 있습니다.
::::

:::terse
Sometimes relational definitions are the only reasonable option...
:::

```lean
namespace Slang.AevalRDivision
```

예를 들어 산술 연산에 나눗셈을 추가하고 싶다고 해 봅시다.

```lean
inductive Aexp where
  | num (n : Nat)
  | plus (a₁ a₂ : Aexp)
  | minus (a₁ a₂ : Aexp)
  | mult (a₁ a₂ : Aexp)
  | div (a₁ a₂ : Aexp)             -- NEW
```

나눗셈은 _부분_ 연산이므로, 이 새 연산을 처리하도록 `Aexp.eval`의 정의를 확장하기는 간단하지 않을 것입니다. 즉, `.div (.num 5) (.num 0)`의 결과로는 무엇을 반환해야 할까요? 한 가지 방법은 `Aexp.eval`의 정의를 옵션을 반환하도록 끌어올리는 것입니다.

```lean
namespace Aexp

def eval (a : Aexp) : Option Nat :=
  match a with
  | num   n     =>  some n
  | plus  a₁ a₂ =>  match a₁.eval, a₂.eval with
                    | some n₁, some n₂ => some (n₁ + n₂)
                    | _, _ => none
  | minus a₁ a₂ =>  match a₁.eval, a₂.eval with
                    | some n₁, some n₂ => some (n₁ - n₂)
                    | _, _ => none
  | mult  a₁ a₂ =>  match a₁.eval, a₂.eval with
                    | some n₁, some n₂ => some (n₁ * n₂)
                    | _, _ => none
  | div   a₁ a₂ =>  match a₁.eval, a₂.eval with
                    | _, some 0 => none
                    | some n₁, some n₂ =>
                      if n₂ ∣ n₁ then some (n₁ / n₂) else none
                    | _, _ => none
end Aexp
```

:::hide
Here are some tests to demonstrate that this matches the relational definition.
```lean
/-- info: some 3 -/
#guard_msgs in
#eval Aexp.eval (.div (.num 6) (.num 2))
/-- info: none -/
#guard_msgs in
#eval Aexp.eval (.div (.num 6) (.num 4))
/-- info: none -/
#guard_msgs in
#eval Aexp.eval (.div (.num 6) (.num 0))
/-- info: none -/
#guard_msgs in
#eval Aexp.eval (.div (.num 0) (.num 0))
/-- info: some 0 -/
#guard_msgs in
#eval Aexp.eval (.div (.num 0) (.num 1))
```
:::

이 정의는 앞의 버전보다 훨씬 장황합니다.
::::full
이런 부담을 줄여 주는 도구, 즉 모나드가 있지만 Software Foundations in Lean에서는 다루지 않습니다. 궁금한 독자는 [Functional Programming in Lean](https://lean-lang.org/functional_programming_in_lean/Monads/)에서 더 자세히 알아볼 수 있습니다.
::::
반면에 관계적 정의에서는 부분성이 전혀 문제가 되지 않습니다.

```lean
inductive Aexp.EvalR : Aexp → Nat → Prop where
  | num (n : Nat) : EvalR (.num n) n
  | plus (a₁ a₂ : Aexp) (n₁ n₂ : Nat)
      (h₁ : EvalR a₁ n₁) (h₂ : EvalR a₂ n₂) :
      EvalR (.plus a₁ a₂) (n₁ + n₂)
  | minus (a₁ a₂ : Aexp) (n₁ n₂ : Nat)
      (h₁ : EvalR a₁ n₁) (h₂ : EvalR a₂ n₂) :
      EvalR (.minus a₁ a₂) (n₁ - n₂)
  | mult (a₁ a₂ : Aexp) (n₁ n₂ : Nat)
      (h₁ : EvalR a₁ n₁) (h₂ : EvalR a₂ n₂) :
      EvalR (.mult a₁ a₂) (n₁ * n₂)
  | div (a₁ a₂ : Aexp) (n₁ n₂ n₃ : Nat)             -- NEW
      (h₁ : EvalR a₁ n₁) (h₂ : EvalR a₂ n₂)
      (hpos : n₂ > 0) (hdiv : n₂ * n₃ = n₁) :
      EvalR (.div a₁ a₂) n₃
```

이 관계가 출력을 정해 주지 않는 입력(제수가 0인 입력)이 있다는 점에 유의하세요.

```lean
end Slang.AevalRDivision

namespace Slang.AevalRExtended
```

:::terse
Another example: a _nondeterministic_ number generator:
:::

::::full
또 다른 예로, 산술 연산에 평가하면 아무 수나 낼 수 있는 비결정적 수 생성기 `any`를 추가하고 싶다고 해 봅시다. (이것은 모든 수 가운데 하나를 _확률적으로_ 고르는 것과는 다릅니다. 우리는 어떤 결과가 _가능한지_만 말할 뿐입니다.)
::::

```lean
inductive Aexp where
  | any                            -- NEW
  | num (n : Nat)
  | plus (a₁ a₂ : Aexp)
  | minus (a₁ a₂ : Aexp)
  | mult (a₁ a₂ : Aexp)
```

::::full
이번에도 `Aexp.eval`을 확장하기는 까다로울 것입니다. 이제 평가는 식에서 수로 가는 결정적 함수가 _아니기_ 때문입니다. 하지만 관계를 확장하는 데에는 아무 문제가 없습니다.
::::

:::terse
What should `Aexp.eval` do with nondeterminism??
:::

```lean
inductive Aexp.EvalR : Aexp → Nat → Prop where
  | any (n : Nat) : EvalR .any n                   -- NEW
  | num (n : Nat) : EvalR (.num n) n
  | plus (a₁ a₂ : Aexp) (n₁ n₂ : Nat)
      (h₁ : EvalR a₁ n₁) (h₂ : EvalR a₂ n₂) :
      EvalR (.plus a₁ a₂) (n₁ + n₂)
  | minus (a₁ a₂ : Aexp) (n₁ n₂ : Nat)
      (h₁ : EvalR a₁ n₁) (h₂ : EvalR a₂ n₂) :
      EvalR (.minus a₁ a₂) (n₁ - n₂)
  | mult (a₁ a₂ : Aexp) (n₁ n₂ : Nat)
      (h₁ : EvalR a₁ n₁) (h₂ : EvalR a₂ n₂) :
      EvalR (.mult a₁ a₂) (n₁ * n₂)

end Slang.AevalRExtended
```

::::full
이쯤 되면 이런 궁금증이 들 수도 있습니다. 기본적으로는 어느 스타일을 써야 할까?

정의하려는 대상을 함수로 표현하기 쉽지 않은 경우에는 관계적 정의가 더 간단할 때가 많습니다. 두 스타일이 모두 가능할 때에도 관계적 정의는 더 우아하고 이해하기 쉬울 수 있으며, Lean이 관계적 정의로부터 쓸모 있는 역전 원리와 귀납 원리를 만들어 줍니다. 반면에 함수적 정의는 자동으로 결정적이고 전함수이며(관계라면 이런 성질이 필요할 때 _증명_해야 합니다), 증명 도중에 Lean의 계산 메커니즘을 활용해 단순화할 수 있습니다.

대규모 개발에서는 하나의 정의를 _두 스타일 모두_로 제시하고 둘이 일치한다는 보조정리를 함께 두어, 이후의 증명에서 필요에 따라 한 관점에서 다른 관점으로 자유롭게 넘나들 수 있게 하는 경우가 흔합니다. 위에서 {name}`Slang.Aexp.evalR_iff_eval`과 {name}`Slang.Bexp.evalR_iff_eval`로 한 일이 바로 이것입니다.
::::

:::terse
Functional: computation. Relational: expressive. Best: both, proved equivalent.
:::

::::dev "Mike Hicks (mwhicks1)" PotentialImprovement
Should we relate these two definitions using the {name}`Decidable`
type class, to be able to use the computational one more easily in
proofs?
::::

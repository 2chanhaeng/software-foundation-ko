-- Initial chapter port prepared with GPT assistance and manually
-- reviewed against the Rocq source.

import SFLMeta
import HL.Hoare

open Verso.Genre Manual
open SFLMeta

#doc (Manual) "Hoare2: 호어 논리, 2부" =>
%%%
tag := "Hoare2"
htmlSplit := .never
file := some "Hoare2"
%%%

```lean -show
open scoped Com MyGetElem Assertion HasTriple HasEval
```

:::dev BeforeNextRelease
BCP 23,25: There are a lot of questions about the flow of this
material.  Needs a deep look.  In particular:
  - One feels that it takes a rather circuitous route to get to
    formal decorated programs -- there might be a way to just go
    straight there.
    More importantly, it isn't very clear to me that the
    version of decorated programs that we wound up with is really
    the right one -- why spend all this time writing annotations
    that we then say are unnecessary?  Seems like we could define
    decorated programs with a lighter annotation burden (as in the
    exercise at the end) and just add optional annotations when we
    want to, to make particular examples clearer.
  - The rigidity of the Hoare rules as stated in the last chapter
    is also annoying here at many points.  Building the rules of
    consequence into all the other rules might make a lot of things
    smoother.  Would be a big change (also to Hoare.v), but definitely
    worth a try.

 And related...
:::

:::dev "Michael Clarkson (clarksmr)" BeforeNextRelease (year := 2020)
Here are a bunch of improvements I wanted to make but
didn't have time to get to.  Maybe next time if no one else gets to
them first.

- 1. Weakest preconditions show up in this chapter as completely
     optional, then are revisited (and required) in HoareAsLogic.
     Consider moving the entire treatment to that chapter.  (BCP
     23: Yes, we should do that!)
- 2. It seems a shame that the SparseAnnotations section is not
     visible in the full version, but only in a solution.  It's
     fantastic!  It would be great to show it off.  (BCP 25: Yes!
     Indeed, perhaps it should even replace the current treatment!)
:::

:::dev PotentialImprovement
The vertical spacing of displays in HTML is particularly
bad in this chapter, especially displays within bulleted lists!

FOLD some more proofs

add some "why doesn't this invariant work?" exercises to the
invariant finding / decorated programs section; we could give them
many different wrong invariants for a program and ask them which of
the 3 conditions breaks for each of them

There are some more exercises in John Reynolds's books
(especially the old one).  One good one is fast exponentiation.

Maybe make an advanced exercise/example out of the GCD
decorated program at the end of this file (BCP: good idea but low
priority -- we have a lot of exercises)

-- we don't explain very well how to specify programs
   -- e.g., it might be worth adding an exercise in which they have
      to add a Rocq function / relation implementing / specifying
      the behavior of a given a piece of Imp code
   -- after this is properly explained we could hide (some of) the
      specifications that are now given to them in exercises, and
      ask them to find them out
   -- BCP 20: This would be great
:::

:::dev
HIDE: Some useful theorems about Imp are not being redefined for
the modified versions of Imp. We should either re-prove them or add
hints (or exercises!) about this.  BCP 20: Which ones???
:::

:::dev PotentialImprovement
Use informal mathematical notations everywhere we can!

```
Here's a very nice problem that Arthur proposed but that we
haven't found the time to write out in detail.

      {{ X = n ∧ n > 1 }}
    p := 1;
    D := 2;
    while D < X AND p = 1 do
      Y := X;
      while Y >= D do
        Y := Y - D
      end;
      {{ exists q, X = q * D + Y }}
      if Y = 0 then
        p := 0
      else
        skip
      end;
      D := D + 1
    end
      {{ I ∧ (D >= X ∨ p ≠ 1) }} ↠
      {{ p = 1 -> (∀ d, (exists q, n = d * q) -> d = 1 ∨ d = n) }}

    I = (p = 1 -> (∀ d, d ≤ D -> (exists q, X = d * q) -> d = 1 ∨ d = n))
       ∧ X = n ∧ n > 1
```

```
A possible (harder, perhaps advanced or optional)
exercise -- nice because it has nested loops...

   {{ Y = n }}
   Z := 0;
   {{ I }}
   while Y > 0 do
     {{ I ∧ Y>0 }}
     X := Y;
     while X > 0 do
       Z := Z + 1;
       X := X - 1
     end;
     Y := Y - 1
     {{ I }}
   end
   {{ I ∧ ~(Y > 0) }}
   {{ Z = n*(n-1)/2 }}

   where I = Z + Y*(Y+1)/2 = n*(n+1)/2
```
:::

::::full
{ref "Hoare"}[Hoare] 장에서는 호어 논리의 증명 규칙을 정의하고 그 규칙들이 건전함을 증명했습니다. 이 장에서는 그 규칙들을 실제로 활용합니다. _장식된 프로그램_이라고 부르는 비형식적인 증명 스케치를 형식화하여 Imp 프로그램을 검증하는 것입니다.

이런 증명에는 _명세_, 즉 프로그램이 무엇을 해야 하는지를 설명하는 사전 조건과 사후 조건이 필요합니다. 명세를 직접 적어 보며 감을 익혀 봅시다.
::::

::::terse
In this chapter, we put Hoare Logic's rules to work, verifying Imp
programs via formal _decorated programs_.
::::

::::quiz
:::instructors
Pretty trivial, but still not without interest
:::

다음 프로그램에 대한 호어 삼중쌍 명세를 적어 보세요.

```display +centered
X := 2;
Y := X + X
```

:::quizSolution
```display +centered
{{True}} c {{X = 2 ∧ Y = 4}}
```
:::
::::

::::quiz
:::instructors
More interesting, esp. because it offers a good
opportunity to talk about parameters (m).
:::

다음 프로그램에 대한 (쓸모 있는) 명세를 적어 보세요.

```display +centered
X := X + 1;
Y := X + 1
```

:::quizSolution
```display +centered
∀ m, {{ X=m }} c {{ X = m+1 ∧ Y = m+2 }}
```
이 명세는 `{{ True }} c {{ Y > X }}`보다 더 흥미롭습니다.
:::
::::

::::quiz

다음 프로그램에 대한 (쓸모 있는) 명세를 적어 보세요.

```display +centered
if X ≤ Y then
  skip
else
  Z := X;
  X := Y;
  Y := Z
end
```

:::quizSolution
가장 먼저 떠오르는 명세는 `{{True}} c {{X≤Y}}`이지만, 이 명세는 최종 값이 초깃값 그대로이거나 서로 맞바뀐 값이라는 사실을 놓칩니다. 그러니 매개변수를 쓰는 명세가 더 나아 보입니다. 사후 조건에서 `Z`에 대해서도 무언가를 말해야 하는지 하는 문제도 있습니다.
:::

::::

::::quiz
:::instructors
Parameters can also appear within programs.
:::

다음 프로그램에 대한 (쓸모 있는) 명세를 적어 보세요.

```display +centered
X := m;
Y := X + X
```

:::quizSolution
```display +centered
{{True}} c {{X = m ∧ Y = 2 * m}}
```
:::
::::

::::quiz
다음 프로그램에 대한 (쓸모 있는) 명세를 적어 보세요.

```display +centered
X := m;
Z := 0;
while X ≠ 0 do
  X := X - 2;
  Z := Z + 1
end
```

:::quizSolution
```display +centered
{{True}} c {{X = 0 ∧ Z = (m + 1) / 2}}
```

여기서 `/`는 자연수 나눗셈입니다. 루프는 한 바퀴 돌 때마다 `X`에서 2를 빼므로, `m`이 짝수이든 홀수이든 `⌈m / 2⌉`번 실행됩니다. 홀수일 때는 마지막에 남은 `1`이 음수가 되는 대신 `0`이 되는데, 뺄셈의 결과가 0 아래로 내려가지 않고 0에서 잘리기 때문입니다.
:::
::::

# 장식된 프로그램

:::dev PotentialImprovement
Explain this better?...
:::

호어 논리의 아름다움은 _구문 지향적(syntax directed)_이라는 데 있습니다. 즉, 증명의 구조가 프로그램의 구조를 정확히 따라갑니다.

프로그램의 각 명령에 적절한 단언을 붙여 프로그램을 "장식"하면, 저수준의 계산 세부 사항은 생략한 채 호어 논리 증명의 핵심 아이디어를 기록할 수 있습니다.

이렇게 만든 _장식된 프로그램_은 자기 자신이 올바르다는 논증을 그 안에 담고 있습니다.

:::slidebreak
:::

예를 들어 다음 프로그램을 생각해 봅시다.

```display
X := m;
Z := p;
while X ≠ 0 do
  Z := Z - 1;
  X := X - 1
end
```

:::slidebreak
:::

이 프로그램에 대한 명세 하나를 호어 삼중쌍 형태로 적어 보면 다음과 같습니다.

```display
{{ True }}
X := m;
Z := p;
while X ≠ 0 do
  Z := Z - 1;
  X := X - 1
end
{{ Z = p - m }}
```

::::full
(_매개변수_ `m`과 `p`에 유의하세요. 이들은 고정되어 있지만 임의인 수를 나타냅니다. 형식적으로는 그저 `Nat` 타입의 Lean 변수입니다.)
::::

:::slidebreak
:::

다음은 이 명세의 증명을 담고 있는, 이 프로그램의 장식된 버전입니다.

```display
{{ True }} ↠
{{ m = m }}
  X := m
                     {{ X = m }} ↠
                     {{ X = m ∧ p = p }};
  Z := p;
                     {{ X = m ∧ Z = p }} ↠
                     {{ Z - X = p - m }}
  while X ≠ 0 do
                     {{ Z - X = p - m ∧ X ≠ 0 }} ↠
                     {{ (Z - 1) - (X - 1) = p - m }}
    Z := Z - 1
                     {{ Z - (X - 1) = p - m }};
    X := X - 1
                     {{ Z - X = p - m }}
  end
{{ Z - X = p - m ∧ ¬ (X ≠ 0) }} ↠
{{ Z = p - m }}
```

구체적으로 말하면, 장식된 프로그램은 프로그램 텍스트 사이사이에 단언(때로는 ↠로 구분된 여러 개의 단언)을 끼워 넣은 것입니다.

:::slidebreak
:::

장식된 프로그램은 호어 논리 증명을 간결하게 표현한 것으로 볼 수 있습니다. 각 명령을 둘러싼 단언들은 프로그램의 그 부분에 대해 호어 논리 규칙 중 하나를 써서 증명해야 할 호어 삼중쌍을 지정하고, 프로그램 자체의 구조는 이 개별 단계들을 어떻게 조립해 프로그램 전체에 대한 증명을 만드는지 보여 줍니다.

::::full
우리의 목표는 이런 장식된 프로그램을 "거의 자동으로" 검증하는 것입니다. 하지만 무언가를 검증하려면 먼저 주어진 명세에 대한 증명을 _찾을_ 수 있어야 하고, 그러려면 알맞은 단언을 찾아내야 합니다. 이 일은 루프 불변식을 찾는 것만 빼면 거의 기계적으로 할 수 있습니다. 이 절의 나머지 부분에서는 루프가 없거나 루프 불변식이 단순한 짧은 프로그램 몇 개를 가지고 장식을 만드는 방법을 자세히 설명합니다. 더 흥미로운 루프 불변식을 찾는 문제는 이 장의 뒷부분에서 다시 다룹니다.
::::

## 예제: 교환

임시 변수에 대입하는 대신 덧셈과 뺄셈을 이용해 두 변수의 값을 맞바꾸는 다음 프로그램을 생각해 봅시다.

```display
X := X + Y;
Y := X - Y;
X := X - Y
```

이 프로그램이 올바르다는 것, 즉 정말로 `X`와 `Y`를 맞바꾼다는 것을 다음과 같이 장식의 형태로 증명할 수 있습니다.

::::terse
WORK IN CLASS
::::

::::full
```display
(1)    {{ X = m ∧ Y = n }} ↠
(2)    {{ (X + Y) - ((X + Y) - Y) = n ∧ (X + Y) - Y = m }}
         X := X + Y
(3)                     {{ X - (X - Y) = n ∧ X - Y = m }};
         Y := X - Y
(4)                     {{ X - Y = n ∧ Y = m }};
         X := X - Y
(5)    {{ X = n ∧ Y = m }}
```

장식은 다음과 같이 만들 수 있습니다.

  - 장식되지 않은 프로그램(번호가 없는 줄들)에서 시작합니다.

  - 명세, 즉 바깥쪽 사전 조건 (1)과 사후 조건 (5)를 추가합니다. 사전 조건에서는 매개변수 `m`과 `n`을 사용해 변수 `X`와 `Y`의 초깃값을 기억해 두고, 사후 조건 (5)에서 이를 참조할 수 있게 합니다.

  - (5)에서 출발해 (2)에 이를 때까지 기계적으로 거꾸로 진행합니다. 각 단계에서는 대입의 사후 조건에서 대입되는 변수를 대입의 우변으로 치환하여 그 대입의 사전 조건을 얻습니다. 예를 들어 (5)에서 `X`를 `X - Y`로 치환하여 (4)를 얻고, (4)에서 `Y`를 `X - Y`로 치환하여 (3)을 얻습니다.

  - 마지막으로, 고등학교 수준의 대수를 조금 써서 (1)이 논리적으로 (2)를 함의함을, 즉 (1)에서 (2)로 넘어가는 단계가 귀결 규칙을 타당하게 사용한 것임을 검증합니다.
::::

:::dev
HIDE: BCP 21: This side comment seems too technical:
- (Note that we are working with natural numbers rather than
  fixed-width machine integers, so we don't need to worry about
  the possibility of arithmetic overflow anywhere in this
  argument.  This makes life quite a bit simpler!)

HIDE: A quick / optional exercise using just assignment here
would be good.
:::

## 예제: 단순한 조건문

:::dev PotentialImprovement
This is not such an interesting example...
:::

::::terse
Here's a simple program using conditionals, along
with a possible specification:

```display
{{ True }}
  if X ≤ Y then
    Z := Y - X
  else
    Z := X - Y
  end
{{ Z + X = Y ∨ Z + Y = X }}
```

Let's turn it into a decorated program...
::::

::::terse
WORK IN CLASS
::::

::::full
다음은 조건문을 사용하는 간단한 장식된 프로그램입니다.

```display
(1)   {{ True }}
        if X ≤ Y then
(2)                    {{ True ∧ X ≤ Y }} ↠
(3)                    {{ (Y - X) + X = Y ∨ (Y - X) + Y = X }}
          Z := Y - X
(4)                    {{ Z + X = Y ∨ Z + Y = X }}
        else
(5)                    {{ True ∧ ¬(X ≤ Y) }} ↠
(6)                    {{ (X - Y) + X = Y ∨ (X - Y) + Y = X }}
          Z := X - Y
(7)                    {{ Z + X = Y ∨ Z + Y = X }}
        end
(8)   {{ Z + X = Y ∨ Z + Y = X }}
```

이 장식은 다음과 같이 만들 수 있습니다.

  - 바깥쪽 사전 조건 (1)과 사후 조건 (8)에서 시작합니다.

  - `hoare_if` 규칙이 정한 형식에 따라 사후 조건 (8)을 (4)와 (7)에 복사합니다. 사전 조건 (1)과 조건문의 조건식을 논리곱으로 묶어 (2)를 얻습니다. (1)과 조건문의 조건식의 부정을 논리곱으로 묶어 (5)를 얻습니다.

  - 대입 규칙을 사용해 (3)을 얻기 위해 (4)에서 `Z`를 `Y - X`로 치환합니다. (6)을 얻으려면 (7)에서 `Z`를 `X - Y`로 치환합니다.

  - 마지막으로 (2)가 (3)을 함의하고 (5)가 (6)을 함의함을 검증합니다. 두 함의 모두 조건식에서 얻은 `X`와 `Y`의 대소 관계에 결정적으로 의존합니다. 예를 들어 `X ≤ Y`임을 알면, `Y`에서 `X`를 뺀 뒤 다시 `X`를 더했을 때 (3)의 첫 번째 논리합 항이 요구하는 대로 `Y`가 나온다는 것이 보장됩니다. 마찬가지로 `¬ (X ≤ Y)`임을 알면, `X`에서 `Y`를 뺀 뒤 다시 `Y`를 더했을 때 (6)의 두 번째 논리합 항이 요구하는 대로 `X`가 나온다는 것이 보장됩니다. 임의의 자연수 `n`과 `m`에 대해 `n - m + m = n`이 성립하지는 _않는다는_ 점에 유의하세요(예를 들어 \[3 - 5 + 5 = 5\]입니다).
::::

::::::full
:::::exercise (rating := 2) (name := "if_minus_plus_reloaded") (optional := true) (manual := true)
참고: 이 연습문제는 선택으로 표시되어 있지만, 아래에 나오는 (선택이 아닌) `if_minus_plus_correct` 연습문제를 위한 아주 좋은 준비 운동입니다!

다음 프로그램에 타당한 장식을 채워 넣으세요.

```display
{{ True }}
  if X ≤ Y then
            {{                         }} ↠
            {{                         }}
    Z := Y - X
            {{                         }}
  else
            {{                         }} ↠
            {{                         }}
    Y := X + Z
            {{                         }}
  end
{{ Y = X + Z }}
```

`↠`를 사용한 각 부분이 왜 타당한지 간단히 설명하세요.

:::solution
```display
{{ True }}
  if X ≤ Y then
       {{ True ∧ X ≤ Y }} ↠
       {{ Y = X + (Y - X) }}
    Z := Y - X
       {{ Y = X + Z }}
  else
       {{ True ∧ ¬(X ≤ Y) }} ↠
       {{ X + Z = X + Z }}
    Y := X + Z
       {{ Y = X + Z }}
  end
{{ Y = X + Z }}
```

The second use of consequence is trivial, while the first
crucially depends on the `X ≤ Y` condition, which ensures that
subtracting `X` from `Y` and then adding back `X` produces `Y`.
:::
:::::

::::::

## 예제: 0으로 줄이기

::::terse
Here is a very simple `while` loop with a simple
specification:

```display
{{ True }}
  while (X ≠ 0) do
    X := X - 1
  end
{{ X = 0 }}
```
::::

::::terse
WORK IN CLASS
::::

::::full
다음은 너무 단순해서 `True`만으로도 루프 불변식이 되는 `while` 루프입니다.

```display
(1)    {{ True }}
         while X ≠ 0 do
(2)                  {{ True ∧ X ≠ 0 }} ↠
(3)                  {{ True }}
           X := X - 1
(4)                  {{ True }}
         end
(5)    {{ True ∧ ¬(X ≠ 0) }} ↠
(6)    {{ X = 0 }}
```

장식은 다음과 같이 만들 수 있습니다.

 - 바깥쪽 사전 조건 (1)과 사후 조건 (6)에서 시작합니다.

 - `hoare_while` 규칙이 정한 형식에 따라 (1)을 (4)에 복사합니다. (1)과 루프 조건을 논리곱으로 묶어 (2)를 얻습니다. 또 (1)과 루프 조건의 부정을 논리곱으로 묶어 (5)를 얻습니다.

 - 최종 사후 조건 (6)이 (5)와 구문적으로 일치하지 않으므로 둘 사이에 함의를 추가합니다.

 - 단언 (4)에 대입 규칙을 적용해 자명한 치환을 하면 단언 (3)을 얻습니다.

 - (2)와 (3) 사이에 함의를 추가합니다.

마지막으로 두 함의가 실제로 성립하는지 확인합니다. 둘 다 자명합니다.
::::

## 예제: 나눗셈

:::instructors
```
Adapted from final 2012 (original exercise by
Loris). This is a good example to show before going into more
advanced discussions about _finding_ loop invariants. As a
consequence I've adapted this to keep the loop invariant as simple
and as close to the final postcondition as possible.
```
:::

루프에 대한 단순한 추론의 예를 하나 더 해 봅시다.

다음 Imp 프로그램은 매개변수 `m`과 `n`의 정수 몫과 나머지를 계산합니다.

```display
X := m;
Y := 0;
while n ≤ X do
  X := X - n;
  Y := Y + 1
end;
```

`m`과 `n`을 구체적인 수로 바꾸고 프로그램을 실행하면, 변수 `X`에는 `m`을 `n`으로 나눈 나머지가, `Y`에는 몫이 담긴 채로 종료합니다.

:::slidebreak
:::

::::terse
Here's a possible specification:

```display
{{ True }}
  X := m;
  Y := 0;
  while n ≤ X do
    X := X - n;
    Y := Y + 1
  end
{{ n * Y + X = m ∧ X < n }}
```
::::

::::terse
WORK IN CLASS
::::

::::full
이 프로그램에 명세를 주려면, `m`을 `n`으로 나누면 `n * Y + X = m ∧ X < n`을 만족하는 나머지 `X`와 몫 `Y`가 나온다는 사실을 떠올려야 합니다.

다행히도 이 프로그램에서는 루프 불변식을 아주 깊이 고민할 필요가 없습니다. 루프 불변식은 그저 첫 번째 논리곱 항인 `n * Y + X = m`이고, 이를 사용해 프로그램을 장식할 수 있습니다.

```display
 (1)  {{ True }} ↠
 (2)  {{ n * 0 + m = m }}
        X := m;
 (3)                     {{ n * 0 + X = m }}
        Y := 0;
 (4)                     {{ n * Y + X = m }}
        while n ≤ X do
 (5)                     {{ n * Y + X = m ∧ n ≤ X }} ↠
 (6)                     {{ n * (Y + 1) + (X - n) = m }}
          X := X - n;
 (7)                     {{ n * (Y + 1) + X = m }}
          Y := Y + 1
 (8)                     {{ n * Y + X = m }}
        end
 (9)  {{ n * Y + X = m ∧ ¬ (n ≤ X) }} ↠
(10)  {{ n * Y + X = m ∧ X < n }}
```

단언 (4), (5), (8), (9)는 루프 불변식과 루프 조건으로부터 기계적으로 유도됩니다. 단언 (8), (7), (6)은 (8)에서 (6)으로 거꾸로 가면서 대입 규칙을 사용해 유도됩니다. 단언 (4), (3), (2) 역시 대입 규칙을 거꾸로 적용한 결과입니다.

프로그램을 장식했으니 이제 귀결 규칙을 올바르게 사용했는지, 즉 (1)이 (2)를 함의하고, (5)가 (6)을 함의하며, (9)가 (10)을 함의하는지만 확인하면 됩니다. 실제로 그렇습니다.
  - (1) ↠ (2): 대수적으로 자명합니다.
  - (5) ↠ (6): `n ≤ X`이므로 (6)의 뺄셈이 0으로 잘리지 않는다는 것이 보장됩니다. 따라서 (6)을 `n * Y + n + X - n`으로 고쳐 쓰고 `n`들을 소거할 수 있으며, 그 결과는 (5)의 왼쪽 논리곱 항이 됩니다.
  - (9) ↠ (10): `¬ (n ≤ X)`이면 `X < n`입니다. 고등학교 대수로 바로 알 수 있습니다.
이로써 타당한 장식된 프로그램을 얻었습니다.
::::

## 장식된 프로그램에서 형식적 증명으로

장식된 프로그램 형태의 비형식적 증명이 있으면, 호어 논리 규칙에 대응하는 Lean 정리들을 사용해 거기서 형식적 증명을 읽어 내는 것은 "원리적으로는 쉽습니다". 하지만 이런 증명은 다소 길고 번거로울 수 있습니다.

::::full
이 증명의 어디에서도 `ValidHoareTriple`의 정의를 펼치지 _않는다는_ 점에 유의하세요. 지금 우리가 하고 있는 게임의 요점은 호어 규칙들을 프로그램에 대해 추론하기 위한 자기 완결적인 논리로 사용하는 것입니다.
::::

:::slidebreak
:::

예를 들어...

```lean
def reduceToZero : Com :=
  imp {
    while (X ≠ 0) {
      X := X - 1
    }
  }
```

:::slidebreak
:::

```lean
theorem reduce_to_zero_correct' :
    {{ True }} reduceToZero {{ X = 0 }} := by
  -- 먼저 사후 조건을 while 규칙이 기대하는
  -- 형태로 바꿉니다.
  apply hoare_consequence_post
  -- `while` 루프가 끝난 뒤에는 루프 조건이
  -- 성립하지 않는다는 사실을 이용합니다.
  · apply hoare_while
    -- 자명한 사후 조건: `True`만 증명하면 됩니다
    · apply hoare_post_true; simp
    -- `X ≠ 0`이 성립할 수 없다는 사전 조건이 바로
    -- `X = 0`을 증명하는 데 필요한 것입니다.
  · simp
    intros _ h; assumption
```

:::slidebreak
:::

::::full
{ref "Hoare"}[Hoare] 장에서 우리는 단언이 관련된 증명을 자동화하기 위해 `assertion_auto`라는 이름의 택틱들을 도입했습니다.

다음 선언은 이 장의 나머지 부분에서 단언을 증명할 때 도움이 될 좀 더 정교한 택틱을 도입합니다. 세부 사항을 이해할 필요는 없지만 간단히 말하면, 이 택틱은 쓸 수 있는 가설들을 도입하고, 단언과 맵과 산술식을 단순화한 다음, 선형 산술 목표를 `lia`에게 풀게 합니다. `verify_assertion`이 할 일을 마친 뒤 남는 것은 증명의 "흥미로운 부분"뿐이어야 합니다(운이 좋다면 아무것도 남지 않을 수도 있습니다!).
::::

::::terse
A little more tactic fanciness for
helping deal with the boring parts of the process of proving
assertions:
::::

:::dev PotentialImprovement
Explain any other bits of it?
:::

```lean
macro "verify_assertion" : tactic =>
  `(tactic| assertion_auto)
```

:::slidebreak
:::

이 택틱을 쓰면 `reduce_to_zero`를 꽤 쉽게 검증할 수 있습니다.

```lean
theorem reduce_to_zero_correct''' :
    {{ True }} reduceToZero {{ X = 0 }} := by
  apply hoare_consequence_post
  apply hoare_while
  all_goals verify_assertion
```

:::slidebreak
:::

이 예제는 장식된 프로그램에서 형식적 증명의 주요 요소를 읽어 내는 것이 개념적으로 간단하다는 것을 보여 줍니다. 실제로 이 과정은 너무나 간단해서 자동화할 수도 있는데, 이는 다음에 살펴보겠습니다.

# 형식적인 장식된 프로그램

:::dev PotentialImprovement
Now that this section has become standard material, the
writing could be improved :-)
:::

::::full
장식된 프로그램에 대한 우리의 비형식적 관례는 호어 삼중쌍을 "보여 주는" 한 가지 방법이라고 할 수 있습니다. 여기서는 명령 사이사이에 단언을 충분히 넣어 두어서, 삼중쌍의 타당성을 확인하는 일이 어떤 단언이 다른 단언을 함의함을 보이는 간단한 논리적·대수적 계산으로 줄어듭니다.

이 절에서는 이런 표현 방식을 완전히 형식적으로 만들 수 있으며, 더 나아가 장식된 프로그램의 타당성 검사를 상당 부분 자동화할 수 있음을 보입니다.
::::

::::terse
With a little more work, we can _formalize_ the definition of
well-formed decorated programs and _automate_ the boring mechanical
steps in proving that the decorations are correct.
::::

## 구문

가장 먼저 할 일은 Imp 명령의 구문을 변형하여, "장식"이라고 부를 단언을 명령 안에 포함하는 구문을 형식화하는 것입니다. 이 새로운 명령을 _장식된 명령_, 또는 `dcom`이라고 부릅니다.

`dcom`의 정의에서 단언을 정확히 어디에 둘지 고르는 일은 조금 미묘합니다. 가장 단순한 방법은 모든 `dcom`에 사전 조건과 사후 조건을 붙이는 것인데, 대략 이런 식입니다...

:::slidebreak
:::

```lean
namespace DComFirstTry

inductive DCom where
  | skip (pre : Assertion)
  | seq (pre : Assertion) (first : DCom)
      (middle : Assertion)
      (second : DCom) (post : Assertion)
  | asgn (x : Ident) (a : Aexp) (post : Assertion)
  | cond (pre : Assertion) (b : Bexp)
      (thenPre : Assertion) (thenBranch : DCom)
      (elsePre : Assertion) (elseBranch : DCom)
      (post : Assertion)
  | whileDo (pre : Assertion) (b : Bexp)
      (bodyPre : Assertion) (body : DCom)
      (bodyPost : Assertion) (post : Assertion)
  | strengthenPre (pre : Assertion) (body : DCom)
  | weakenPost (body : DCom) (post : Assertion)

end DComFirstTry
```

:::slidebreak
:::

하지만 이렇게 하면 같은 단언이 잔뜩 반복되는, _매우_ 장황한 장식된 프로그램이 나옵니다. `skip;skip` 같은 단순한 프로그램조차 이렇게 장식될 것입니다.

```display
{{p}} ({{p}} skip {{p}}) ; ({{p}} skip {{p}}) {{p}}
```

각 `skip` 주위에 사전 조건과 사후 조건이 붙고, 세미콜론에도 똑같은 사전 조건과 사후 조건이 붙습니다!

:::slidebreak
:::

다시 말해, 모든 명령에 사전 조건과 사후 조건을 둘 다 붙이고 싶지는 않습니다. 그러면 두 명령의 순차에 중복된 장식이 생기기 때문입니다. 첫 번째 명령의 사후 조건은 두 번째 명령의 사전 조건과 같을 가능성이 높으니까요.

그 대신, 장식된 명령의 형식적 구문에서는 가능한 한 사전 조건을 생략하고 사후 조건만 포함합니다.

::::full
*건너뛰기* 명령 `skip`은 사후 조건으로만 장식합니다.

```display
skip {{ q }}
```

사전 조건은 다른 누군가가 제공해 줄 것입니다. 다른 구문 형태에도 같은 가정을 적용합니다. 즉, 각 장식된 명령은 자신의 사후 조건을 스스로 지니고 있지만, 사전 조건은 자신이 사용되는 문맥에서 받아 온다고 가정합니다.

*순차* `d₁ ; d₂`에는 추가 장식이 필요 없습니다. 왜 그럴까요? `d₂` 안에 사후 조건이 있을 것이고, 그것이 `d₁;d₂`의 사후 조건 역할도 하기 때문입니다. 마찬가지로 `d₁` 안에도 사후 조건이 있을 것이고, 그것은 `d₂`의 _사전 조건_ 역할도 합니다.

*대입* `X := a`는 사후 조건으로만 장식합니다.

```display
X := a {{ q }}
```

*조건문* `if b then d₁ else d₂`는 문 전체에 대한 사후 조건과 함께 각 분기에 대한 사전 조건으로 장식합니다.

```display
if b then {{ p₁ }} d₁ else {{ p₂ }} d₂ end {{ q }}
```

:::dev "Benjamin Pierce (bcpierce00)" BeforeNextRelease (year := 2025)
Maybe we need a note here about why we don't just
calculate p₁ and p₂ later, once we know the precondition of the
whole loop. Indeed, we could (and perhaps should, as discussed
elsewhere), but we are doing something simpler for the moment.
:::

*루프* `while (b) {d}`는 최종 사후 조건과 함께 본문에 대한 사전 조건으로 장식합니다.

```display
while (b) {{ p }} { d } {{ q }}
```

`d` 안에 포함된 사후 조건이 루프 불변식 역할을 합니다.

*함의* `↠`는 사전 조건에 대한 장식으로 추가할 수도 있고...

```display
↠ {{ p }} d
```

...사후 조건에 대한 장식으로 추가할 수도 있습니다.

```display
d ↠ {{ q }}
```

앞의 것은 문맥이 다른 사전 조건을 제공해 주기를 기다리고, 뒤의 것은 `d`에 이미 포함된 사후 조건에 의존합니다.
::::

이 모두를 합치면 장식된 명령의 형식적 구문이 나옵니다.

```lean
inductive DCom where
  | skip (post : Assertion)
  | seq (first second : DCom)
  | asgn (x : Ident) (a : Aexp) (post : Assertion)
  | cond (b : Bexp)
      (thenPre : Assertion) (thenBranch : DCom)
      (elsePre : Assertion) (elseBranch : DCom)
      (post : Assertion)
  | whileDo (b : Bexp) (bodyPre : Assertion) (body : DCom)
      (post : Assertion)
  | pre (pre : Assertion) (body : DCom)
  | post (body : DCom) (post : Assertion)
```

Lean에서는 장식된 명령의 표기법을 `dcom`이라는 별도의 구문 범주(syntax category)에 두어, 보통의 Imp 명령 구문과 공존할 수 있게 합니다.

::::details "표기법 구현: 장식된 명령"
```lean
declare_syntax_cat dcom

syntax:max "(" dcom ")" : dcom
syntax:max "skip" " {{" term "}}" : dcom
syntax:max ident " := " imp_aexp " {{" term "}}" : dcom
syntax:20 dcom:21 ";" ppDedent(ppLine dcom:20) : dcom
syntax:max "if " "(" imp_bexp ")" ppHardSpace "then" ppLine
  "{{" term "}}" ppLine dcom ppDedent(ppLine "else") ppLine
  "{{" term "}}" ppLine dcom ppDedent(ppLine "end") ppLine
  "{{" term "}}" : dcom
syntax:max "while " "(" imp_bexp ")" ppHardSpace "do" ppLine
  "{{" term "}}" ppLine dcom ppDedent(ppLine "end") ppLine
  "{{" term "}}" : dcom
syntax:5 "↠" " {{" term "}}" ppLine dcom:0 : dcom
syntax:5 dcom:6 ppLine "↠" " {{" term "}}" : dcom

syntax:min "dcom" ppHardSpace "{" ppLine dcom
  ppDedent(ppLine "}") : term

macro_rules
  | `(dcom { $s }) => do
    let stx ← match s with
      | `(dcom| ($body:dcom)) => `(dcom { $body })
      | `(dcom| skip {{ $q }}) => `(DCom.skip ({{ $q }}))
      | `(dcom| $x:ident := $a:imp_aexp {{ $q }}) =>
        `(DCom.asgn $x (aexp { $a }) ({{ $q }}))
      | `(dcom| $d₁:dcom; $d₂:dcom) =>
        `(DCom.seq (dcom { $d₁ }) (dcom { $d₂ }))
      | `(dcom|
          if ($b:imp_bexp) then
            {{ $p₁ }}
            $d₁:dcom
          else
            {{ $p₂ }}
            $d₂:dcom
          end
            {{ $q }}) =>
        `(DCom.cond (bexp { $b })
          ({{ $p₁ }}) (dcom { $d₁ })
          ({{ $p₂ }}) (dcom { $d₂ })
          ({{ $q }}))
      | `(dcom|
          while ($b:imp_bexp) do
            {{ $p }}
            $body:dcom
          end
            {{ $q }}) =>
        `(DCom.whileDo (bexp { $b }) ({{ $p }})
          (dcom { $body }) ({{ $q }}))
      | `(dcom| ↠ {{ $p }} $body:dcom) =>
        `(DCom.pre ({{ $p }}) (dcom { $body }))
      | `(dcom| $body:dcom ↠ {{ $q }}) =>
        `(DCom.post (dcom { $body }) ({{ $q }}))
      | _ => Lean.Macro.throwUnsupported
    return Imp.Elab.withSourceInfoOf s stx

namespace DCom.Delab

open Lean PrettyPrinter Delaborator SubExpr Parenthesizer
  Imp.Elab Imp.Delab

@[category_parenthesizer «dcom»]
def dcom.parenthesizer : CategoryParenthesizer := fun prec => do
  maybeParenthesize `dcom false wrapParens prec <|
    parenthesizeCategoryCore `dcom prec
where
  wrapParens (stx : Syntax) : Syntax := Unhygienic.run do
    let stxInfo := SourceInfo.fromRef stx
    let stx := stx.setInfo .none
    let pstx ← `(dcom| ($(⟨stx⟩)))
    return pstx.raw.setInfo stxInfo

def getAssnBody (stx : Term) : Term :=
  withSourceInfoOf (canonical := false) stx <| Unhygienic.run do
    match stx with
    | `({{ $p }}) => return p
    | _ => return stx

private def getDCom? (stx : Term) : Option (TSyntax `dcom) :=
  match stx with
  | `(dcom { $d:dcom }) =>
      some <| withSourceInfoOf (canonical := false) stx d
  | _ => none

@[app_unexpander DCom.skip]
def unexpandSkip : Unexpander
  | `($_ $q) => `(dcom { skip {{ $(getAssnBody q) }} })
  | _ => throw ()

@[app_unexpander DCom.asgn]
def unexpandAsgn : Unexpander
  | `($_ $x:ident $a $q) =>
      `(dcom { $x:ident := $(getAexp a) {{ $(getAssnBody q) }} })
  | _ => throw ()

@[app_unexpander DCom.seq]
def unexpandSeq : Unexpander
  | `($_ $first $second) => do
      let some first := getDCom? first | throw ()
      let some second := getDCom? second | throw ()
      `(dcom { $first; $second })
  | _ => throw ()

@[app_unexpander DCom.cond]
def unexpandCond : Unexpander
  | `($_ $b $thenPre $thenBranch $elsePre $elseBranch $post) => do
      let some thenBranch := getDCom? thenBranch | throw ()
      let some elseBranch := getDCom? elseBranch | throw ()
      `(dcom {
        if ($(getBexp b)) then
          {{ $(getAssnBody thenPre) }}
          $thenBranch
        else
          {{ $(getAssnBody elsePre) }}
          $elseBranch
        end
          {{ $(getAssnBody post) }}
      })
  | _ => throw ()

@[app_unexpander DCom.whileDo]
def unexpandWhileDo : Unexpander
  | `($_ $b $bodyPre $body $post) => do
      let some body := getDCom? body | throw ()
      `(dcom {
        while ($(getBexp b)) do
          {{ $(getAssnBody bodyPre) }}
          $body
        end
          {{ $(getAssnBody post) }}
      })
  | _ => throw ()

@[app_unexpander DCom.pre]
def unexpandPre : Unexpander
  | `($_ $pre $body) => do
      let some body := getDCom? body | throw ()
      `(dcom { ↠ {{ $(getAssnBody pre) }} $body })
  | _ => throw ()

@[app_unexpander DCom.post]
def unexpandPost : Unexpander
  | `($_ $body $post) => do
      let some body := getDCom? body | throw ()
      `(dcom { $body ↠ {{ $(getAssnBody post) }} })
  | _ => throw ()

end DCom.Delab
```
::::

:::ignore
```lean -show
/-- info: dcom {
  ↠ {{True}}
    if (X ≤ Y) then
          {{X ≤ Y}}
          skip {{True}}
        else
          {{X > Y}}
          X := Y + 1 {{True}}
        end
          {{True}};
      while (X ≠ 0) do
        {{True}}
        X := X - 1 {{True}}
      end
        {{X = 0}}
      ↠ {{X = 0}}
} : DCom -/
#guard_msgs in
#check DCom.pre ({{ True }}) <|
  DCom.post
    (DCom.seq
      (DCom.cond (bexp {X ≤ Y}) ({{ X ≤ Y }})
        (DCom.skip ({{ True }})) ({{ X > Y }})
        (DCom.asgn X (aexp {Y + 1}) ({{ True }})) ({{ True }}))
      (DCom.whileDo (bexp {X ≠ 0}) ({{ True }})
        (DCom.asgn X (aexp {X - 1}) ({{ True }})) ({{ X = 0 }})))
    ({{ X = 0 }})

/-- info: dcom {
  ((↠ {{True}}
            skip {{True}})
        ↠ {{False}});
  (↠ {{False}}
      skip {{False}})
} : DCom -/
#guard_msgs in
#check DCom.seq
  (DCom.post (DCom.pre ({{ True }}) (DCom.skip ({{ True }}))) ({{ False }}))
  (DCom.pre ({{ False }}) (DCom.skip ({{ False }})))

/-- info: dcom {
  skip {{True}};
  skip {{False}}
} : DCom -/
#guard_msgs in
#check DCom.seq (DCom.skip ({{ True }})) (DCom.skip ({{ False }}))

/-- info: dcom {
  if (X ≤ Y) then
    {{True}}
    skip {{True}}
  else
    {{False}}
    skip {{False}}
  end
    {{True}}
} : DCom -/
#guard_msgs in
#check DCom.cond (bexp {X ≤ Y}) ({{ True }})
  (DCom.skip ({{ True }})) ({{ False }})
  (DCom.skip ({{ False }})) ({{ True }})
```
:::

:::slidebreak
:::

```lean
example : DCom :=
  dcom { skip {{ True }} }

example : DCom :=
  dcom {
    while (true) do
      {{ True }}
      skip {{ True }}
    end
      {{ True }}
  }
```

::::full
이 표기법 뒤에 있는 완전히 정교화된 항을 살펴보려면 `#check`나 `#print` 명령 앞에 `set_option pp.all true in`을 붙이면 됩니다.
::::
장식된 프로그램의 맨 위에 오는 최초의 사전 조건을 제공하기 위해 새로운 타입 `decorated`를 도입합니다.

```lean
structure Decorated where
  pre : Assertion
  body : DCom
```

:::slidebreak
:::

`X`를 `0`까지 감소시키는 `decorated` 프로그램의 예입니다.

```lean
def decWhile : Decorated where
  pre := ({{ True }})
  body := dcom {
    while (X ≠ 0) do
      {{ True ∧ ¬ X = 0 }}
      X := X - 1 {{ True }}
    end
      {{ True ∧ X = 0 }}
    ↠ {{ X = 0 }}
  }
```

::::hide
```
Print dec0.
Print dec1.
Print dec_while.
```
::::

:::slidebreak
:::

모든 주석을 지우면 `dcom`에서 `com`으로 쉽게 넘어갈 수 있습니다.

```lean
def DCom.erase (d : DCom) : Com :=
  match d with
  | .skip _ => .skip
  | .seq d₁ d₂ => .seq d₁.erase d₂.erase
  | .asgn x a _ => .asgn x a
  | .cond b _ d₁ _ d₂ _ => .cond b d₁.erase d₂.erase
  | .whileDo b _ body _ => .whileDo b body.erase
  | .pre _ body => body.erase
  | .post body _ => body.erase

def Decorated.erase (dec : Decorated) : Com :=
  dec.body.erase
```

::::full
```lean
example :
    decWhile.erase =
      (imp {
        while (X ≠ 0) {
          X := X - 1
        }
      }) := by
  rfl
```
::::

::::terse
Note: We cannot use `dcom { ... }` syntax in patterns.
::::

::::full
여담: {name}`DCom.erase` 함수에서는 패턴 매칭에 `dcom { ... }` 구문을 쓰지 않습니다. `dcom` 구문이 `elab_rules`로 구현되어 있기 때문입니다. 이 방식은 패턴을 확장할 방법을 제공하지 않는 대신, `imp` 구문을 구현할 때 쓴 `macro_rules`보다 더 도움이 되는 오류 메시지를 내 줍니다. 정의 안에서는 생성자를 직접 쓰거나 장식된 명령 표기법을 쓸 수 있습니다.
::::

:::slidebreak
:::

장식된 프로그램에서 사전 조건과 사후 조건을 추출하는 것도 간단합니다.

```lean
@[simp]
def Decorated.precondition (dec : Decorated) : Assertion :=
  dec.pre
```

여기에 붙인 `@[simp]` 표시를 눈여겨보세요.
::::full
이 표시는 Lean에게 등식 보조정리를 하나 생성해서 `simp` 집합에 추가하라고 지시합니다. 이 보조정리는 {ref "Hoare"}[Hoare] 장의 {name}`validHoareTriple_def`나 {name}`Assertion.subst_apply`처럼 지금까지 손으로 써 온 특성화 보조정리와 같은 꼴입니다. 추가된 등식은 출력해서 확인할 수 있습니다.
::::

```lean (name := Decorated_precondition_eq)
#print equations Decorated.precondition
```

```leanOutput Decorated_precondition_eq
equations:
@[backward_defeq] theorem Decorated.precondition.eq_1 : ∀ (dec : Decorated), dec.precondition = dec.pre
```

::::full
다음 정의들에도 `@[simp]`를 붙이겠습니다.
::::

```lean
@[simp]
def DCom.postcondition (d : DCom) : Assertion :=
  match d with
  | .skip q => q
  | .seq _ d₂ => d₂.postcondition
  | .asgn _ _ q => q
  | .cond _ _ _ _ _ q => q
  | .whileDo _ _ _ q => q
  | .pre _ body => body.postcondition
  | .post _ q => q

@[simp]
def Decorated.postcondition (dec : Decorated) : Assertion :=
  dec.body.postcondition
```

::::full
```lean
example : decWhile.precondition = {{ True }} := by
  funext st
  rfl

example : decWhile.postcondition = {{ X = 0 }} := by
  funext st
  rfl
```
::::

## 검증 조건 추출

장식된 프로그램이 무엇인지 정의했으니, 이제 어떤 장식된 프로그램이 _올바르다_는 것이 무슨 뜻인지를 타당한 호어 삼중쌍으로 표현할 수 있습니다.

```lean
def Decorated.OuterTripleValid (dec : Decorated) : Prop :=
  ValidHoareTriple dec.precondition dec.erase
    dec.postcondition
```

예를 들어, {name}`decWhile`에 대해 이 정의를 펼치면 다음과 같습니다.

```lean
example : decWhile.OuterTripleValid =
    {{ True }}
      while (X ≠ 0) {
        X := X - 1
      }
    {{ X = 0 }} := by
  rfl
```

:::slidebreak
:::

장식된 프로그램의 바깥쪽 호어 삼중쌍은 그저 하나의 `Prop`입니다. 따라서 이것이 _타당함_을 보이려면 이 명제의 증명을 만들어 내야 합니다.

이는 프로그램 곳곳에 뿌려진 장식들로부터 "증명 의무(proof obligation)"를 추출하는 방식으로 하겠습니다.

이런 의무를 흔히 _검증 조건_이라고 부릅니다. 장식들이 국소적으로 일관되며 따라서 바깥쪽 삼중쌍이 타당하다는 증명을 이룬다는 것을 확인하기 위해 검증해야 하는 사실들이기 때문입니다.

함수 `DCom.VerificationConditions`는 장식된 명령 `d`와 사전 조건 `p`를 받아 하나의 _명제_를 돌려줍니다. 이 명제가 증명될 수 있다면, 다음 삼중쌍은

```display
{{p}} d.erase {{d.postcondition}}
```

타당합니다.

이 함수는 `d`를 훑어 가면서 다음을 포함하는 커다란 논리곱을 생성합니다.

- 각 명령 형태에 대한 국소 일관성(local consistency) 검사, 그리고

- 장식된 명령 안에서 발견된 단언과 바깥쪽 사전 조건이 부과하는 단언 사이의 간극을 메우기 위한 `↠`의 사용. 이런 사용은 귀결 규칙의 적용에 해당합니다.

### 국소 일관성

*건너뛰기* 명령 `skip {{q}}`는 `p ↠ q`이면 사전 조건 `p`에 대해 국소적으로 일관됩니다.

:::slidebreak
:::

`d₁`과 `d₂`의 *순차 합성*은 다음이 성립하면 `p`에 대해 국소적으로 일관됩니다.

1. `d₁`이 `p`에 대해 국소적으로 일관됩니다.
2. `d₂`가 `d₁`의 사후 조건에 대해 국소적으로 일관됩니다.

:::slidebreak
:::

*대입* `X := a {{q}}`는 `p ↠ q [X ↦ a]`이면 사전 조건 `p`에 대해 국소적으로 일관됩니다.

:::slidebreak
:::

*조건문* `if b then {{p₁}} d₁ else {{p₂}} d₂ end {{q}}`는 다음이 성립하면 사전 조건 `p`에 대해 국소적으로 일관됩니다.

1. `p ∧ b ↠ p₁`
2. `p ∧ ¬ b ↠ p₂`
3. `d₁`이 `p₁`에 대해 국소적으로 일관됩니다.
4. `d₂`가 `p₂`에 대해 국소적으로 일관됩니다.
5. `d₁.postcondition ↠ q`
6. `d₂.postcondition ↠ q`

:::slidebreak
:::

*루프* `while (b) {{{q}} d} {{r}}`는 다음이 성립하면 사전 조건 `p`에 대해 국소적으로 일관됩니다.

1. `p ↠ d.postcondition`
2. `d.postcondition ∧ b ↠ q`
3. `d.postcondition ∧ ¬ b ↠ r`
4. `d`가 `q`에 대해 국소적으로 일관됩니다.

:::slidebreak
:::

*맨 앞에 단언*이 추가로 붙은 명령 `↠ {{q}} d`는 다음이 성립하면 사전 조건 `p`에 대해 국소적으로 일관됩니다.

1. `p ↠ q`
2. `d`가 `q`에 대해 국소적으로 일관됩니다.

:::slidebreak
:::

*맨 끝에 단언*이 추가로 붙은 명령 `d ↠ {{q}}`는 다음이 성립하면 사전 조건 `p`에 대해 국소적으로 일관됩니다.

1. `d`가 `p`에 대해 국소적으로 일관됩니다.
2. `d.postcondition ↠ q`

:::slidebreak
:::

### 검증 조건 생성

이 모든 것을 염두에 두면, 장식된 명령을 받아서 그 모든 장식이 국소적으로 일관된다는 명제를 읽어 내는 _검증 조건 생성기_를 작성할 수 있습니다.

형식적으로 보면, 장식된 명령은 "자신의 사전 조건을 기다리는" 중이므로 주 VC 생성기는 `dcom` 하나와 주어진 사전 조건을 인자로 받습니다.

:::dev
HIDE: There was some discussion in 2016 about whether the VC
generator should should use equivalence or implication in a few
places.  I (BCP) believe Phil (Wadler) changed some instances of
the former to the latter.
:::

```lean
@[simp]
def DCom.VerificationConditions
    (p : Assertion) (d : DCom) : Prop :=
  match d with
  | .skip q =>
      p ↠ q
  | .seq d₁ d₂ =>
      d₁.VerificationConditions p ∧
      d₂.VerificationConditions d₁.postcondition
  | .asgn x a q =>
      p ↠ {{ q [x ↦ a] }}
  | .cond b p₁ d₁ p₂ d₂ q =>
      ({{ p ∧ b }} ↠ p₁) ∧
      ({{ p ∧ ¬ b }} ↠ p₂) ∧
      (d₁.postcondition ↠ q) ∧
      (d₂.postcondition ↠ q) ∧
      d₁.VerificationConditions p₁ ∧
      d₂.VerificationConditions p₂
  | .whileDo b bodyPre body q =>
      -- 본문의 사후 조건은 루프 불변식이면서
      -- 첫 번째 반복의 사전 조건이기도 합니다.
      (p ↠ body.postcondition) ∧
      ({{ body.postcondition ∧ b }} ↠ bodyPre) ∧
      ({{ body.postcondition ∧ ¬ b }} ↠ q) ∧
      body.VerificationConditions bodyPre
  | .pre p' body =>
      (p ↠ p') ∧ body.VerificationConditions p'
  | .post body q =>
      body.VerificationConditions p ∧
      (body.postcondition ↠ q)
```

:::slidebreak
:::

다음의 핵심 정리는 `DCom.VerificationConditions`가 자기 일을 올바르게 해낸다는 것을 말해 줍니다. 놀랄 것도 없이, 호어 논리 규칙 각각이 증명의 어느 시점에선가 결정적인 역할을 합니다.

```lean
theorem verification_correct (d : DCom) (p : Assertion)
    (hvc : d.VerificationConditions p) :
    ValidHoareTriple p d.erase d.postcondition := by
  induction d generalizing p with
    simp only [DCom.VerificationConditions, DCom.erase,
      DCom.postcondition] at hvc ⊢
  -- Hoare2의 `dcom` 구문에서는 `skip`이 예약어이므로
  -- `«skip»`으로 탈출해 써야 한다는 점에 유의하세요.
  | «skip» q =>
    apply hoare_consequence_pre
    · apply hoare_skip
    · exact hvc
  | seq d₁ d₂ ih₁ ih₂ =>
    obtain ⟨h₁, h₂⟩ := hvc
    apply hoare_seq
    · apply ih₂; exact h₂
    · apply ih₁; exact h₁
  | asgn x a q =>
    apply hoare_consequence_pre
    · apply hoare_asgn
    · exact hvc
  | cond b p₁ d₁ p₂ d₂ q ih₁ ih₂ =>
    obtain ⟨hpre₁, hpre₂, hd₁, hd₂, hthen, helse⟩ := hvc
    specialize ih₁ p₁ hthen
    specialize ih₂ p₂ helse
    apply hoare_if
    · apply hoare_consequence
      · exact ih₁
      · exact hpre₁
      · exact hd₁
    · apply hoare_consequence
      · exact ih₂
      · exact hpre₂
      · exact hd₂
  | whileDo b bodyPre body q ih =>
    obtain ⟨hpre, hbody, hpost, hd⟩ := hvc
    apply hoare_consequence
    · apply hoare_while
      apply hoare_consequence_pre
      · apply ih; exact hd
      · exact hbody
    · exact hpre
    · exact hpost
  | pre p' body ih =>
    obtain ⟨hp, hd⟩ := hvc
    apply hoare_consequence_pre
    · apply ih; exact hd
    · exact hp
  | post body q ih =>
    obtain ⟨hd, hq⟩ := hvc
    apply hoare_consequence_post
    · apply ih; exact hd
    · exact hq
```

:::instructors
Note that the reverse implication (of the theorem
above) doesn't hold.
:::

:::slidebreak
:::

이제 모든 조각이 갖춰졌으니, 프로그램 전체를 검증한다는 것이 무슨 뜻인지 정의할 수 있습니다.

```lean
@[simp]
def Decorated.VerificationConditions
    (dec : Decorated) : Prop :=
  dec.body.VerificationConditions dec.pre
```

그리고 이로써 이 절의 주요 정리에 이르게 됩니다.

```lean
theorem verification_conditions_correct (dec : Decorated)
    (hvc : dec.VerificationConditions) :
    dec.OuterTripleValid := by
  exact verification_correct dec.body dec.pre hvc
```

## 더 많은 자동화

`DCom.VerificationConditions`가 생성하는 명제는 꽤 크고, 본질적으로 자명한 논리곱 항을 많이 담고 있습니다.

```lean +error
example : decWhile.VerificationConditions := by
  rw [Decorated.VerificationConditions, decWhile]
  simp only [DCom.VerificationConditions,
    DCom.postcondition]
```

:::slidebreak
:::

다행히 우리의 {tactic}`verify_assertion` 택틱은 대개 그중 대부분(때로는 전부)을 처리해 줍니다.

```lean
example : decWhile.VerificationConditions := by
  simp only [decWhile]
  verify_assertion
```

:::slidebreak
:::

검증의 전체 과정을 자동화하기 위해 또 다른 택틱 `verify`를 만듭니다. 이 택틱은 {name}`verification_conditions_correct`를 사용해 검증 조건을 추출하고, {tactic}`verify_assertion`의 논리를 사용해 할 수 있는 만큼 검증합니다.

과정을 조금 더 매끄럽게 하려고, 이 논리에 다음에 정의할 저수준 단순화 보조정리 네 개를 보탭니다. 특히 이 보조정리들은 조건문의 조건과 루프 조건에서 생겨나는 `Bexp.eval` 등식을, 바탕이 되는 산술식에 대한 부등식으로 바꿔 줍니다. 그러면 {tactic}`lia`가 이 부등식을 보고 더 단순화할 수 있게 됩니다. 이 보조정리들이 최대한의 효과를 내도록, 택틱은 {name}`Bexp.eval_le`와 {name}`Bexp.eval_gt`를 제외합니다. 이 둘이 `Bexp.eval` 식을 재작성해 버리면 네 단순화 보조정리가 들어맞지 않게 될 수 있기 때문입니다.

```lean
theorem Bexp.eval_le_true {st : State} {a₁ a₂ : Aexp} :
    (Bexp.le a₁ a₂).eval st = true ↔ a₁.eval st ≤ a₂.eval st := by
  simp

theorem Bexp.eval_le_false {st : State} {a₁ a₂ : Aexp} :
    (Bexp.le a₁ a₂).eval st = false ↔ ¬ a₁.eval st ≤ a₂.eval st := by
  simp

theorem Bexp.eval_gt_true {st : State} {a₁ a₂ : Aexp} :
    (Bexp.gt a₁ a₂).eval st = true ↔ a₁.eval st > a₂.eval st := by
  simp

theorem Bexp.eval_gt_false {st : State} {a₁ a₂ : Aexp} :
    (Bexp.gt a₁ a₂).eval st = false ↔ ¬ a₁.eval st > a₂.eval st := by
  simp

macro "verify" : tactic =>
  `(tactic|
    (apply verification_conditions_correct;
     simp +decide [-Bexp.eval_le, -Bexp.eval_gt,
       Bexp.eval_le_true, Bexp.eval_le_false,
       Bexp.eval_gt_true, Bexp.eval_gt_false,
       assertImplies_def, assertIff_def,
       validHoareTriple_def, Assertion.subst_def];
     all_goals and_intros;
     all_goals try lia))
```

:::slidebreak
:::

다음은 `decWhile`이 올바르다는 최종적인 형식적 증명입니다.

```lean
theorem dec_while_correct : decWhile.OuterTripleValid := by
  simp only [decWhile]
  verify
```

::::::full
마찬가지로, 다음은 앞에서 본 "덧셈과 뺄셈으로 맞바꾸기" 예제의 형식적인 장식된 프로그램입니다.

```lean
def swapDec (m n : Nat) : Decorated where
  pre := ({{ X = m ∧ Y = n }})
  body := dcom {
    ↠ {{ (X + Y) - ((X + Y) - Y) = n ∧ (X + Y) - Y = m }}
    X := X + Y {{ X - (X - Y) = n ∧ X - Y = m }};
    Y := X - Y {{ X - Y = n ∧ Y = m }};
    X := X - Y {{ X = n ∧ Y = m }}
  }

theorem swap_correct (m n : Nat) :
    (swapDec m n).OuterTripleValid := by
  simp only [swapDec]
  verify
```

그리고 다음은 앞에서 본 "양의 차이" 프로그램의 형식적인 장식된 버전입니다.

```lean
def positiveDifferenceDec : Decorated where
  pre := ({{ True }})
  body := dcom {
    if (X ≤ Y) then
      {{ True ∧ X ≤ Y }}
      ↠ {{ (Y - X) + X = Y ∨ (Y - X) + Y = X }}
      Z := Y - X {{ Z + X = Y ∨ Z + Y = X }}
    else
      {{ True ∧ ¬ X ≤ Y }}
      ↠ {{ (X - Y) + X = Y ∨ (X - Y) + Y = X }}
      Z := X - Y {{ Z + X = Y ∨ Z + Y = X }}
    end
      {{ Z + X = Y ∨ Z + Y = X }}
  }

theorem positive_difference_correct :
    positiveDifferenceDec.OuterTripleValid := by
  simp only [positiveDifferenceDec]
  verify
```

:::::exercise (rating := 2) (name := "if_minus_plus_correct")
다음은 앞에서 본 `if_minus_plus` 프로그램의 형식적인 장식된 버전의 골격입니다. 모든 {tactic}`sorry`를 적절한 단언으로 바꾸고 증명을 채우세요(위의 예제들만큼 간단할 것입니다).

```lean
def ifMinusPlusDec : Decorated where
  pre := ({{ True }})
  body := dcom {
    if (X ≤ Y) then
      {{ solution!({{ True ∧ X ≤ Y }}) }}
      ↠ {{ solution!({{ Y = X + (Y - X) }}) }}
      Z := Y - X {{ solution!({{ Y = X + Z }}) }}
    else
      {{ solution!({{ True ∧ ¬ X ≤ Y }}) }}
      ↠ {{ solution!({{ X + Z = X + Z }}) }}
      Y := X + Z {{ solution!({{ Y = X + Z }}) }}
    end
      {{ Y = X + Z }}
  }

theorem if_minus_plus_correct :
    ifMinusPlusDec.OuterTripleValid := by
  solution!
    simp only [ifMinusPlusDec]
    verify
```
:::autogradedHole ifMinusPlusDec
:::
:::gradeTheorem 2 if_minus_plus_correct
:::
:::::

:::::exercise (rating := 2) (name := "div_mod_outer_triple_valid") (optional := true)
위의 나눗셈 프로그램에 적절한 단언을 채워 넣으세요.

```lean
def divModDec (a b : Nat) : Decorated where
  pre := ({{ True }})
  body := dcom {
    ↠ {{ solution!({{ b * 0 + a = a }}) }}
    X := ~(Aexp.num a) {{ solution!({{ b * 0 + X = a }}) }};
    Y := 0 {{ solution!({{ b * Y + X = a }}) }};
    while (~(Aexp.num b) ≤ X) do
      {{ solution!({{ b * Y + X = a ∧ b ≤ X }}) }}
      ↠ {{ solution!({{ b * (Y + 1) + (X - b) = a }}) }}
      X := X - ~(Aexp.num b) {{ solution!({{ b * (Y + 1) + X = a }}) }};
      Y := Y + 1 {{ solution!({{ b * Y + X = a }}) }}
    end
      {{ solution!({{ b * Y + X = a ∧ ¬ b ≤ X }}) }}
    ↠ {{ solution!({{ b * Y + X = a ∧ X < b }}) }}
  }

theorem div_mod_outer_triple_valid (a b : Nat) :
    (divModDec a b).OuterTripleValid := by
  solution!
    simp only [divModDec]
    verify
```
:::::

::::::

# 루프 불변식 찾기

::::full
가장 바깥쪽의 사전 조건과 사후 조건을 정하고 나면, 호어 논리로 프로그램을 검증하는 과정에서 창의력이 필요한 부분은 알맞은 루프 불변식을 찾는 일뿐입니다. 이것이 어려운 이유는 귀납법을 쓰는 수학 증명이 어려운 이유와 같습니다.

- _루프 불변식_을 강화하면 루프 본문의 사후 조건을 확립하려 할 때 더 강한 가정을 사용할 수 있지만, 동시에 루프 본문의 사후 조건을 증명하기가 더 어려워집니다.

- 마찬가지로 _귀납 가설_을 강화하면 증명의 귀납 단계를 마무리하려 할 때 더 강한 가정을 사용할 수 있지만, 동시에 귀납적으로 증명하려는 진술 자체를 증명하기가 더 어려워집니다.

이 절에서는 일련의 예제와 연습문제를 통해 루프 불변식을 찾는 과제에 어떻게 접근하면 되는지 설명합니다.
::::

::::terse
Once the outer pre- and postcondition are chosen, the only
creative part in verifying programs using Hoare Logic is finding
the right loop invariants...
::::

## 예제: 느린 뺄셈

:::dev "Chris Henson (chenson2018)" PotentialImprovement
After the latest changes I'm no fully longer
convinced about the use of incrementality in this example (the
reasoning at the end can be done directly on the original
skeleton). Try to find another example in which the pre- +
postcondition are enough to derive the invariant?
:::

:::instructors
The formal decorated program for this is called
`subtract_slowly_dec`, and it's given as an example in the formal
decorated programs section below
:::

다음 프로그램은 `X`와 `Y`를 반복해서 하나씩 줄여 나가는 방식으로 `Y`의 값에서 `X`의 값을 뺍니다. 이 프로그램이 다음에 보인 사전 조건과 사후 조건에 대해 올바른지 검증하려고 합니다.

```display
{{ X = m ∧ Y = n }}
  while X ≠ 0 do
    Y := Y - 1;
    X := X - 1
  end
{{ Y = n - m }}
```

:::slidebreak
:::

이 프로그램을 검증하려면 루프의 불변식 `Inv`를 찾아야 합니다. 첫 단계로, `Inv`를 미지수로 남겨 둔 채 평소처럼 프로그램의 끝에서 처음 쪽으로 거슬러 가면서 국소 일관성 규칙을 적용해 증명의 _골격_을 만들 수 있습니다. 아직은 아무 생각도 하지 않고 말이죠.

:::slidebreak
:::

그러면 다음과 같은 골격이 나옵니다.

```display
(1)    {{ X = m ∧ Y = n }}  ↠                  (a)
(2)    {{ Inv }}
         while X ≠ 0 do
(3)              {{ Inv ∧ X ≠ 0 }}  ↠          (c)
(4)              {{ Inv [X ↦ X-1] [Y ↦ Y-1] }}
           Y := Y - 1;
(5)              {{ Inv [X ↦ X-1] }}
           X := X - 1
(6)              {{ Inv }}
         end
(7)    {{ Inv ∧ ¬ (X ≠ 0) }}  ↠                (b)
(8)    {{ Y = n - m }}
```

:::slidebreak
:::

이 골격을 살펴보면, 타당한 `Inv`라면 어느 것이든 다음 세 조건을 지켜야 함을 알 수 있습니다.
- (a) 루프의 사전 조건이 함의할 수 있을 만큼 충분히 _약해야_ 합니다. 즉, (1)이 (2)를 함의해야 합니다.
- (b) 프로그램의 사후 조건을 함의할 수 있을 만큼 충분히 _강해야_ 합니다. 즉, (7)이 (8)을 함의해야 합니다.
- (c) 루프 조건도 참으로 평가된다고 가정할 때, 루프를 한 번 반복해도 _보존되어야_ 합니다. 즉, (3)이 (4)를 함의해야 합니다.

:::dev PotentialImprovement
Here's another opportunity for a bad `~` (in the proof)...
:::

::::terse
WORK IN CLASS (by filling in the previous template)
::::

:::slidebreak
:::

::::full
사실 이 조건들은 지금 살펴보는 특정 프로그램이나 명세와는 무관합니다. 모든 루프 불변식이 이 조건들을 만족해야 합니다.

이 세 조건을 동시에 만족하는 루프 불변식을 찾는 한 가지 방법은 반복적인 과정을 거치는 것입니다. "후보" 불변식(예를 들어 추측이나 경험적으로 고른 것)에서 출발해 위의 세 조건을 확인합니다. 확인에 실패하는 조건이 있으면, 실패에서 얻은 정보를 이용해 (바라건대 더 나은) 다른 후보 불변식을 만들어 보고, 이를 반복합니다.

예를 들어 앞의 0으로 줄이기 예제에서는, 아주 단순한 루프의 경우 `True`를 루프 불변식으로 고르는 것으로 충분했습니다. 어쩌면 여기서도 통할지 모릅니다. 확인해 보기 위해, 위의 골격에서 `Inv`를 `True`로 인스턴스화해서 어떻게 되는지 봅시다...

```display
(1)    {{ X = m ∧ Y = n }} ↠                   (a - OK)
(2)    {{ True }}
         while X ≠ 0 do
(3)                   {{ True ∧ X ≠ 0 }} ↠     (c - OK)
(4)                   {{ True }}
           Y := Y - 1;
(5)                   {{ True }}
           X := X - 1
(6)                   {{ True }}
         end
(7)    {{ True ∧ ¬(X ≠ 0) }} ↠                 (b - 틀림!)
(8)    {{ Y = n - m }}
```

조건 (a)와 (c)는 자명하게 만족되지만 (b)는 틀렸습니다. `True ∧ X = 0` (7)이 `Y = n - m` (8)을 함의하지 않습니다. 사실 두 단언은 서로 전혀 관련이 없으므로, 이 함의에 대한 반례를 아주 쉽게 찾을 수 있습니다(예를 들어 `Y = X = m = 0`이고 `n = 1`인 경우).

(b)가 성립하게 하려면, 루프 불변식이 사후 조건 (8)을 함의하도록 루프 불변식을 강화해야 합니다. 이를 위한 간단한 방법 하나는 사후 조건 자체를 루프 불변식으로 _삼는_ 것입니다. 그러니 골격으로 돌아가서 `Inv`를 `Y = n - m`으로 인스턴스화하고, 조건 (a)부터 (c)까지 다시 확인해 봅시다.

```display
(1)    {{ X = m ∧ Y = n }} ↠                       (a - 틀림!)
(2)    {{ Y = n - m }}
         while X ≠ 0 do
(3)                     {{ Y = n - m ∧ X ≠ 0 }} ↠  (c - 틀림!)
(4)                     {{ Y - 1 = n - m }}
           Y := Y - 1;
(5)                     {{ Y = n - m }}
           X := X - 1
(6)                     {{ Y = n - m }}
         end
(7)    {{ Y = n - m ∧ ¬(X ≠ 0) }} ↠                (b - OK)
(8)    {{ Y = n - m }}
```

이번에는 조건 (b)가 자명하게 성립하지만, (a)와 (c)가 깨집니다. 조건 (a)는 (1) `X = m ∧ Y = n`이 (2) `Y = n - m`을 함의할 것을 요구합니다. `Y`를 `n`으로 치환하면 임의의 `m`과 `n`에 대해 `n = n - m`임을 보여야 하는데, 이는 사실이 아닙니다(예를 들어 `m = n = 1`일 때). 조건 (c)는 `n - m - 1 = n - m`을 요구하는데, 이는 예를 들어 `n = 1`이고 `m = 0`일 때 성립하지 않습니다. 따라서 `Y = n - m`은 루프가 끝날 때는 성립하지만 처음부터 성립하지는 않으며, 매 반복마다 성립하지도 않습니다. 즉, 올바른 루프 불변식이 아닙니다.

이런 실패는 그리 놀랍지 않습니다. 변수 `Y`는 루프를 도는 동안 바뀌는 반면 `m`과 `n`은 상수이므로, 우리가 고른 단언이 루프 불변식이 될 가능성은 애초에 별로 없었던 것입니다!

더 잘하려면 (7)을 어떤 진술로 일반화해야 합니다. 그 진술은 `X`가 `0`일 때(루프가 종료할 때가 바로 이 경우입니다) (8)과 동치이고, `X`가 0이 아닐 때는 그 간극을 적절한 방식으로 "메워" 주어야 합니다. 루프가 어떻게 동작하는지 살펴보면, `X`가 `0`에 이를 때까지 `X`와 `Y`가 함께 감소한다는 것을 알 수 있습니다. 따라서 처음에 `X = 2`이고 `Y = 5`라면, 루프를 한 번 반복한 뒤에는 `X = 1`이고 `Y = 4`가 되고, 두 번 반복한 뒤에는 `X = 0`이고 `Y = 3`이 되며, 그러고 나서 루프가 멈춥니다. `Y`와 `X`의 차이가 반복을 거쳐도 일정하게 유지된다는 점에 주목하세요. 처음에 `Y = n`이고 `X = m`이므로, 그 차이는 언제나 `n - m`입니다. 그러니 위의 골격에서 `Inv`를 `Y - X = n - m`으로 인스턴스화해 봅시다.

```display
(1)    {{ X = m ∧ Y = n }} ↠                           (a - OK)
(2)    {{ Y - X = n - m }}
         while X ≠ 0 do
(3)                    {{ Y - X = n - m ∧ X ≠ 0 }} ↠   (c - OK)
(4)                    {{ (Y - 1) - (X - 1) = n - m }}
           Y := Y - 1;
(5)                    {{ Y - (X - 1) = n - m }}
           X := X - 1
(6)                    {{ Y - X = n - m }}
         end
(7)    {{ Y - X = n - m ∧ ¬(X ≠ 0) }} ↠                (b - OK)
(8)    {{ Y = n - m }}
```

성공입니다! 이제 조건 (a), (b), (c)가 모두 성립합니다. ((c)를 검증하려면 `X ≠ 0`이라는 가정 아래에서 `Y - X = (Y - 1) - (X - 1)`임을 확인해야 하는데, 이는 모든 자연수 `X`와 `Y`에 대해 성립합니다.)

다음은 장식된 프로그램의 최종 버전입니다.

```lean
def subtractSlowlyDec (m n : Nat) : Decorated where
  pre := ({{ X = m ∧ Y = n }})
  body := dcom {
    ↠ {{ Y - X = n - m }}
    while (X ≠ 0) do
      {{ Y - X = n - m ∧ ¬ X = 0 }}
      ↠ {{ (Y - 1) - (X - 1) = n - m }}
      Y := Y - 1 {{ Y - (X - 1) = n - m }};
      X := X - 1 {{ Y - X = n - m }}
    end
      {{ Y - X = n - m ∧ X = 0 }}
    ↠ {{ Y = n - m }}
  }

theorem subtract_slowly_outer_triple_valid (m n : Nat) :
    (subtractSlowlyDec m n).OuterTripleValid := by
  simp only [subtractSlowlyDec]
  verify
```
::::

## 연습문제: 느린 대입

:::suppressPreviousHeaderWhenTerse
:::

::::::full
:::::exercise (rating := 2) (name := "slow_assignment")
현재 `X`에 저장된 수를 변수 `Y`에 대입하는 우회적인 방법이 있습니다. `Y`를 `0`에서 시작하고, `X`가 `0`이 될 때까지 감소시키면서 매 단계마다 `Y`를 증가시키는 것입니다. 다음은 이 아이디어를 구현한 프로그램입니다. 장식을 채워 넣고, 장식된 프로그램이 올바르다는 것을 증명하세요. (증명은 아주 간단할 것입니다.)

```lean
def slowAssignmentDec (m : Nat) : Decorated where
  pre := ({{ X = m }})
  body := dcom {
    Y := 0 {{ solution!({{ X = m ∧ Y = 0 }}) }};
    (↠ {{ solution!({{ Y + X = m }}) }}
      while (X ≠ 0) do
        {{ solution!({{ Y + X = m ∧ ¬ X = 0 }}) }}
        ↠ {{ solution!({{ Y + (X - 1) + 1 = m }}) }}
        X := X - 1 {{ solution!({{ Y + X + 1 = m }}) }};
        (↠ {{ solution!({{ Y + X + 1 = m }}) }}
          Y := Y + 1 {{ solution!({{ Y + X = m }}) }})
      end
        {{ solution!({{ Y + X = m ∧ X = 0 }}) }}
      ↠ {{ Y = m }})
  }

theorem slow_assignment (m : Nat) :
    (slowAssignmentDec m).OuterTripleValid := by
  solution!
    simp only [slowAssignmentDec]
    verify
```
:::autogradedHole slowAssignmentDec
:::
:::gradeTheorem 2 slow_assignment
:::
:::::

::::::

## 예제: 홀짝성

:::suppressPreviousHeaderWhenTerse
:::

:::instructors
This is the simplest implementation we could find of
parity in Imp.
:::

::::::full
다음은 처음에 `X`에 저장된 값의 홀짝성(parity)을 계산하는 재치 있는 방법으로, Daniel Cristofani가 고안한 것입니다.

```display
{{ X = m }}
  while 2 ≤ X do
    X := X - 2
  end
{{ X = parity m }}
```

명세에 쓰인 `parity` 함수는 Lean에서 다음과 같이 정의됩니다.

```lean
def parity : Nat → Nat
  | 0 => 0
  | 1 => 1
  | Nat.succ (Nat.succ n) => parity n
```

:::slidebreak
:::

임의의 `m`에 대해 `m = parity m`이 성립하지는 않으므로 사후 조건은 루프의 시작 시점에 성립하지 않습니다. 따라서 이를 루프 불변식으로 쓰기를 기대할 수는 없습니다. 제대로 동작하는 루프 불변식을 찾기 위해 이 루프가 무슨 일을 하는지 잠시 생각해 봅시다. 매 반복마다 루프는 `X`를 `2`만큼 감소시키는데, 이렇게 해도 `X`의 홀짝성은 보존됩니다. 따라서 `X`의 홀짝성은 변하지 않습니다. 즉, 불변입니다. `X`의 초깃값은 `m`이므로, `X`의 홀짝성은 언제나 `m`의 홀짝성과 같습니다. `parity X = parity m`을 불변식으로 사용하면 다음과 같은 장식된 프로그램을 얻습니다.

```display
{{ X = m }} ↠                                       (a - OK)
{{ parity X = parity m }}
  while 2 ≤ X do
               {{ parity X = parity m ∧ 2 ≤ X }} ↠  (c - OK)
               {{ parity (X-2) = parity m }}
    X := X - 2
               {{ parity X = parity m }}
  end
{{ parity X = parity m ∧ ¬(2 ≤ X) }} ↠              (b - OK)
{{ X = parity m }}
```

이 루프 불변식을 쓰면 조건 (a), (b), (c)가 모두 만족됩니다. (b)를 검증할 때는 `X < 2`이면 `parity X = X`라는 점을 이용합니다(`parity`의 정의를 보면 쉽게 알 수 있습니다). (c)를 검증할 때는 `2 ≤ X`이면 `parity X = parity (X-2)`라는 점을 이용합니다.

:::dev
```
HIDE: A more complexly phrased loop invariant for the same program
[[
        {{ X = m }} ↠                       (a - OK)
        {{ ev X <-> ev m }}
      while 2 ≤ X do
          {{ ev X <-> ev m ∧ 2 ≤ X }} ↠     (c - OK)
          {{ ev (X-2) <-> ev m }}
        X := X - 2
          {{ ev X <-> ev m }}
      end
        {{ (ev X <-> ev m) ∧ ~(2 ≤ X) }} ↠  (b - OK)
        {{ X=0 <-> ev m }}
]]
```

```
HIDE: find_parity'_dec; more complicated phrasing of invariant
there is very little resemblance between the invariant and the
postcondition -- the implication is also non-obvious, and the
X ≤ m condition makes the invariant more complicated
[[
 {{ X = m }} ↠
 {{ X ≤ m ∧ ev (m - X) }}
while 2 ≤ X do
   {{ X ≤ m ∧ ev (m - X) ∧ 2 ≤ X }} ↠
   {{ X - 2 ≤ m ∧ ev (m - (X - 2)) }}
 X := X - 2
   {{ X ≤ m ∧ ev (m - X) }}
end
 {{ X ≤ m ∧ ev (m - X) ∧ ~(2 ≤ X) }} ↠
 {{ X=0 <-> ev m }}
]]
```
:::

:::::exercise (rating := 3) (name := "parity") (optional := true)
위의 비형식적인 장식된 프로그램을 형식적인 것으로 옮기고, 그것이 올바르다는 것을 증명하세요.

힌트: 사실 좋은 증명으로 이어지는 루프 불변식은 여러 가지가 있습니다. 그중 특히 간단한 증명으로 이어지는 것은 `parity X = parity m`입니다. 단언 안에서는 보통의 Lean 함수를 Imp 변수에 직접 적용할 수 있으므로, 이 불변식은 `{{ parity X = parity m }}`로 쓸 수 있습니다.

```lean
def parityDec (m : Nat) : Decorated where
  pre := ({{ X = m }})
  body :=
    let inv : Assertion :=
      solution!(fun st => parity st[X] = parity m)
    let guardedInv : Assertion :=
      solution!(fun st =>
        parity st[X] = parity m ∧ 2 ≤ st[X])
    let bodyPre : Assertion :=
      solution!(fun st => parity (st[X] - 2) = parity m)
    let exit : Assertion :=
      solution!(fun st =>
        parity st[X] = parity m ∧ ¬ 2 ≤ st[X])
    let post : Assertion :=
      fun st => st[X] = parity m
    dcom {
    ↠ {{ inv }}
    while (2 ≤ X) do
      {{ guardedInv }}
      ↠ {{ bodyPre }}
      X := X - 2 {{ inv }}
    end
      {{ exit }}
    ↠ {{ post }}
  }
```

제안한 루프 불변식을 사용한다면 다음 두 보조정리가 도움이 될 것입니다.

```lean
theorem parity_ge_2 (x : Nat) (h : 2 ≤ x) :
    parity (x - 2) = parity x := by
  cases x with
  | zero => rfl
  | succ x =>
    cases x with
    | zero => lia
    | succ x =>
      -- 양변 모두 `parity x`로 계산됩니다.
      rfl

theorem parity_lt_2 (x : Nat) (h : ¬ 2 ≤ x) :
    parity x = x := by
  cases x with
  | zero => rfl
  | succ x =>
    cases x with
    | zero => rfl
    | succ x => lia

theorem parity_outer_triple_valid (m : Nat) :
    (parityDec m).OuterTripleValid := by
  solution!
    simp only [parityDec]
    verify
    · -- 루프 불변식이 보존됨
      intro st h hle
      rw [← h]
      apply parity_ge_2
      exact hle
    · -- 루프 불변식이 충분히 강함
      intro st h hlt
      rw [← h]
      symm
      apply parity_lt_2
      lia
```

:::solution
```lean
/- Here is another loop invariant — arguably a more natural
one —
which sadly leads to a rather long proof. -/
inductive Even : Nat → Prop where
  | zero : Even 0
  | addTwo {n : Nat} : Even n → Even (Nat.succ (Nat.succ n))

def findParityDec (m : Nat) : Decorated where
  pre := ({{ X = m }})
  body :=
    let inv : Assertion :=
      fun st => st[X] ≤ m ∧ Even (m - st[X])
    let guardedInv : Assertion :=
      fun st => (st[X] ≤ m ∧ Even (m - st[X])) ∧ 2 ≤ st[X]
    let bodyPre : Assertion :=
      fun st => st[X] - 2 ≤ m ∧ Even (m - (st[X] - 2))
    let exit : Assertion :=
      fun st => (st[X] ≤ m ∧ Even (m - st[X])) ∧ st[X] < 2
    let post : Assertion := fun st => st[X] = 0 ↔ Even m
    dcom {
    ↠ {{ inv }}
    while (2 ≤ X) do
      {{ guardedInv }}
      ↠ {{ bodyPre }}
      X := X - 2 {{ inv }}
    end
      {{ exit }}
    ↠ {{ post }}
  }

-- The proof will want a few useful (but not terribly interesting)
-- helper lemmas:

theorem l1 (m n p : Nat) (h₁ : p ≤ n) (h₂ : n ≤ m) :
    m - (n - p) = m - n + p := by
  lia

theorem l2 (m : Nat) (h : Even m) : Even (m + 2) := by
  apply Even.addTwo
  exact h

theorem Even.not_add_one {n : Nat} (h : Even n) :
    ¬ Even (n + 1) := by
  induction n with
  | zero =>
    intro h₂
    inversion h₂
  | succ n ih =>
    intro h₂
    apply ih
    · inversion h₂ with
      | addTwo h' => exact h'
    · exact h

theorem l3 (m : Nat) (h : 1 ≤ m) (h₁ : Even m)
    (h₂ : Even (m - 1)) : False := by
  apply l2 at h₂
  have g : m - 1 + 2 = m + 1 := by lia
  rw [g] at h₂
  apply Even.not_add_one at h₁
  apply h₁
  exact h₂

theorem find_parity_correct (m : Nat) :
    (findParityDec m).OuterTripleValid := by
  simp only [findParityDec]
  verify
  · -- loop invariant holds initially
    intro st h
    rw [h, Nat.sub_self]
    constructor
    · lia
    · apply Even.zero
  · -- loop invariant preserved
    intro st hle heven hge
    constructor
    · lia
    · rw [l1]
      · apply l2
        exact heven
      · exact hge
      · exact hle
  · intro st
    generalize st[X] = x
    intro hle heven hlt
    constructor
    · -- loop invariant strong enough to imply conclusion
      -- (→ direction)
      intro hx
      rw [hx, Nat.sub_zero] at heven
      exact heven
    · -- loop invariant strong enough to imply conclusion
      -- (← direction)
      intro hm
      -- At loop exit, X can only be 0 or 1.
      cases x with
      | zero => rfl
      | succ x =>
        cases x with
        | zero =>
          exfalso
          apply l3 m
          · lia
          · exact hm
          · exact heven
        | succ x => lia

/- Here is a more intuitive way of writing the loop
invariant. -/
def findParityDec' (m : Nat) : Decorated where
  pre := ({{ X = m }})
  body :=
    let inv : Assertion := fun st => Even st[X] ↔ Even m
    let guardedInv : Assertion :=
      fun st => (Even st[X] ↔ Even m) ∧ 2 ≤ st[X]
    let bodyPre : Assertion :=
      fun st => Even (st[X] - 2) ↔ Even m
    let exit : Assertion :=
      fun st => (Even st[X] ↔ Even m) ∧ ¬ 2 ≤ st[X]
    let post : Assertion := fun st => st[X] = 0 ↔ Even m
    dcom {
    ↠ {{ inv }}
    while (2 ≤ X) do
      {{ guardedInv }}
      ↠ {{ bodyPre }}
      X := X - 2 {{ inv }}
    end
      {{ exit }}
    ↠ {{ post }}
  }

theorem Even.sub_two_iff {n : Nat} (h : 2 ≤ n) :
    Even (n - 2) ↔ Even n := by
  cases n with
  | zero =>
    constructor
    · intro _
      apply Even.zero
    · intro _
      apply Even.zero
  | succ n =>
    cases n with
    | zero =>
      exfalso
      lia
    | succ n =>
      show Even n ↔ Even (n + 1 + 1)
      constructor
      · intro h'
        apply Even.addTwo
        exact h'
      · intro h'
        inversion h' with
        | addTwo h'' => exact h''

theorem find_parity_correct' (m : Nat) :
    (findParityDec' m).OuterTripleValid := by
  simp only [findParityDec']
  verify
  · -- loop invariant preserved
    intro st h hle
    rw [Even.sub_two_iff]
    · exact h
    · exact hle
  · intro st
    generalize st[X] = x
    intro h hlt
    constructor
    · -- loop invariant strong enough to imply conclusion
      -- (→ direction)
      intro hx
      rw [hx] at h
      apply h.mp
      apply Even.zero
    · -- loop invariant strong enough to imply conclusion
      -- (← direction)
      intro hm
      -- At loop exit, X can only be 0 or 1.
      cases x with
      | zero => rfl
      | succ x =>
        cases x with
        | zero =>
          apply h.mpr at hm
          inversion hm
        | succ x => lia

/- Finally, just for fun, here is an old-style
non-decorated-program proof. -/
theorem parity_correct (m : Nat) :
    {{ X = m }}
        while (2 ≤ X) {
          X := X - 2
        }
    {{ fun st => st[X] = parity m }} := by
  apply hoare_consequence
  · -- loop invariant preserved by loop
    apply hoare_while (P := {{ parity X = parity m }})
    apply hoare_consequence_pre
    · apply hoare_asgn
    · simp [assertImplies_def, Assertion.subst_def]
      intro st h hle
      rw [← h]
      apply parity_ge_2
      exact hle
  · -- loop invariant holds initially
    simp [assertImplies_def]
    intro st h
    rw [h]
  · -- loop invariant holds at the end
    simp [assertImplies_def]
    intro st h hlt
    rw [← h]
    symm
    apply parity_lt_2
    lia
```
:::
:::::

::::::

## 예제: 제곱근 구하기

:::instructors
The main idea introduced here is preserving equalities for
variables that don't change, and it appears in its purest form here.
:::

다음 프로그램은 단순한 반복으로 `X`의 정수 제곱근을 계산합니다.

```display
{{ X=m }}
  Z := 0;
  while (Z+1)*(Z+1) ≤ X do
    Z := Z+1
  end
{{ Z*Z≤m ∧ m<(Z+1)*(Z+1) }}
```

::::terse
WORK IN CLASS
::::

::::::full
앞에서 했던 것처럼 사후 조건을 루프 불변식 후보로 사용해 볼 수 있습니다. 그러면 다음과 같은 장식된 프로그램을 얻습니다.

```display
(1)  {{ X=m }} ↠                (a - (2)의 두 번째 논리곱 항이 틀림!)
(2)  {{ 0*0 ≤ m ∧ m<(0+1)*(0+1) }}
        Z := 0
(3)            {{ Z*Z ≤ m ∧ m<(Z+1)*(Z+1) }};
        while (Z+1)*(Z+1) ≤ X do
(4)            {{ Z*Z≤m ∧ m<(Z+1)*(Z+1)
                         ∧ (Z+1)*(Z+1)≤X }} ↠          (c - 틀림!)
(5)            {{ (Z+1)*(Z+1)≤m ∧ m<((Z+1)+1)*((Z+1)+1) }}
          Z := Z+1
(6)            {{ Z*Z≤m ∧ m<(Z+1)*(Z+1) }}
        end
(7)  {{ Z*Z≤m ∧ m<(Z+1)*(Z+1) ∧ ¬((Z+1)*(Z+1)≤X) }} ↠      (b - OK)
(8)  {{ Z*Z≤m ∧ m<(Z+1)*(Z+1) }}
```

이것은 그다지 잘 되지 않았습니다. 조건 (a)와 (c)가 모두 실패했습니다. 조건 (c)를 살펴보면, (4)의 두 번째 논리곱 항은 (5)의 첫 번째 논리곱 항과 거의 같은데, (4)에는 `X`가 나오고 (5)에는 `m`이 나온다는 점만 다릅니다. 그런데 이 프로그램에서 `X`에는 아무것도 대입되지 않으므로 언제나 `X=m`이어야 합니다. 우리는 이 정보를 (1)에서 루프 불변식으로 전달하지 않았지만, 그렇게 할 수 있습니다!

또한 (8)의 두 번째 논리곱 항은 필요하지 않습니다. 이번에도 `X=m`이라는 가정 아래에서, 루프 조건의 부정, 즉 (7)의 세 번째 논리곱 항으로부터 얻을 수 있기 때문입니다. 덕분에 조금 단순화할 수 있습니다.

그래서 이번에는 `X=m ∧ Z*Z ≤ m`을 루프 불변식으로 시도해 봅니다.

```display
{{ X=m }} ↠                                       (a - OK)
{{ X=m ∧ 0*0 ≤ m }}
  Z := 0
             {{ X=m ∧ Z*Z ≤ m }};
  while (Z+1)*(Z+1) ≤ X do
             {{ X=m ∧ Z*Z≤m ∧ (Z+1)*(Z+1)≤X }} ↠  (c - OK)
             {{ X=m ∧ (Z+1)*(Z+1)≤m }}
    Z := Z + 1
             {{ X=m ∧ Z*Z≤m }}
  end
{{ X=m ∧ Z*Z≤m ∧ ¬((Z+1)*(Z+1)≤X) }} ↠            (b - OK)
{{ Z*Z≤m ∧ m<(Z+1)*(Z+1) }}
```

이제 조건 (a), (b), (c)가 모두 꽤 자명하게 만족되므로 이 불변식은 제대로 동작합니다.

어떤 변수가 루프 안에서 읽기 전용으로 쓰일 때(즉, 프로그램이나 명세가 그 변수를 참조하지만 루프가 그 값을 바꾸지 않을 때)에는, 그 변수가 변하지 않는다는 _사실_을 루프 불변식에 기록해 두어야 하는 경우가 아주 많습니다.

:::::exercise (rating := 3) (name := "sqrt") (optional := true)
위의 비형식적인 장식된 프로그램을 형식적인 것으로 옮기고, 그것이 올바르다는 것을 증명하세요.

힌트: 여기서 루프 불변식은 `Z*Z`가 언제나 X 이하임을 보장해야 합니다.

```lean
def sqrtDec (m : Nat) : Decorated where
  pre := ({{ X = m }})
  body := dcom {
    ↠ {{ solution!({{ X = m ∧ 0 * 0 ≤ m }}) }}
    Z := 0 {{ solution!({{ X = m ∧ Z * Z ≤ m }}) }};
    while ((Z + 1) * (Z + 1) ≤ X) do
      {{ solution!({{
        (X = m ∧ Z * Z ≤ m) ∧
        (Z + 1) * (Z + 1) ≤ X
      }}) }}
      ↠ {{ solution!({{
        X = m ∧ (Z + 1) * (Z + 1) ≤ m
      }}) }}
      Z := Z + 1 {{ solution!({{ X = m ∧ Z * Z ≤ m }}) }}
    end
      {{ solution!({{
        (X = m ∧ Z * Z ≤ m) ∧
        ¬ (Z + 1) * (Z + 1) ≤ X
      }}) }}
    ↠ {{ Z * Z ≤ m ∧ m < (Z + 1) * (Z + 1) }}
  }

theorem sqrt_correct (m : Nat) :
    (sqrtDec m).OuterTripleValid := by
  solution!
    simp only [sqrtDec]
    verify
```
:::::

::::::

## 예제: 제곱

:::instructors
Using an easier version of this: counting up, instead of
counting down...
:::

:::dev
HIDE: CH: it might make sense to show all the variants
for future exercise builders, together with some hints on how to
write programs that are easier to verify
:::

다음은 덧셈을 반복해서 `X`를 제곱하는 프로그램입니다.

```display
{{ X = m }}
  Y := 0;
  Z := 0;
  while Y ≠ X  do
    Z := Z + X;
    Y := Y + 1
  end
{{ Z = m*m }}
```

::::terse
WORK IN CLASS
::::

::::full
먼저 주목할 점은 루프가 `X`를 읽기만 하고 그 값을 바꾸지 않는다는 것입니다. 앞의 예제에서 보았듯이, 이런 경우에는 루프 불변식에 `X = m`을 추가하는 것이 좋은 생각일 수 있습니다. 또 루프 불변식에 흔히 유용하다고 알고 있는 것이 사후 조건이므로 이것도 추가해 봅시다. 그러면 루프 불변식 후보로 `Z = m*m ∧ X = m`을 얻습니다.

```display
{{ X = m }} ↠                                    (a - 틀림)
{{ 0 = m*m ∧ X = m }}
  Y := 0
               {{ 0 = m*m ∧ X = m }};
  Z := 0
               {{ Z = m*m ∧ X = m }};
  while Y ≠ X do
               {{ Z = m*m ∧ X = m ∧ Y ≠ X }} ↠   (c - 틀림)
               {{ Z+X = m*m ∧ X = m }}
    Z := Z + X
               {{ Z = m*m ∧ X = m }};
    Y := Y + 1
               {{ Z = m*m ∧ X = m }}
  end
{{ Z = m*m ∧ X = m ∧ ¬(Y ≠ X) }} ↠               (b - OK)
{{ Z = m*m }}
```

조건 (a)와 (c)는 `Z = m*m` 부분 때문에 실패합니다. `Z`는 `0`에서 시작해 점점 `m*m`까지 올라가므로, 처음부터 `Z`가 `m*m`이기를 기대할 수는 없습니다. 루프에서 `Z`가 어떻게 변해 가는지 보면, 첫 번째 반복 후에는 `Z = m`, 두 번째 반복 후에는 `Z = 2*m`, 그리고 마지막에는 `Z = m*m`입니다. 변수 `Y`가 루프를 몇 번 돌았는지 추적하므로, 이로부터 새로운 루프 불변식 후보 `Z = Y*m ∧ X = m`을 이끌어 낼 수 있습니다.

```display
{{ X = m }} ↠                                     (a - OK)
{{ 0 = 0*m ∧ X = m }}
  Y := 0
                {{ 0 = Y*m ∧ X = m }};
  Z := 0
                {{ Z = Y*m ∧ X = m }};
  while Y ≠ X do
                {{ Z = Y*m ∧ X = m ∧ Y ≠ X }} ↠   (c - OK)
                {{ Z+X = (Y+1)*m ∧ X = m }}
    Z := Z + X
                {{ Z = (Y+1)*m ∧ X = m }};
    Y := Y + 1
                {{ Z = Y*m ∧ X = m }}
  end
{{ Z = Y*m ∧ X = m ∧ ¬(Y ≠ X) }} ↠                (b - OK)
{{ Z = m*m }}
```

이 새 루프 불변식을 쓰면 증명이 통과합니다. 세 조건 모두 쉽게 확인할 수 있습니다.

사후 조건 `Z = m*m`과 루프 불변식의 논리곱 항 `Z = Y*m`을 비교해 볼 만합니다. 사후 조건에서 루프 불변식으로 넘어갈 때는 매개변수를 변수로, 또는 `m - Y`처럼 변수와 매개변수를 함께 포함하는 식으로 바꿔야 하는 경우가 많습니다.

:::dev
```
HIDE: the more complicated version from 2012's class

Here is a program that squares X by repeated addition:
[[
  X := n;
  Y := X;
  Z := 0;
  while Y ≠ 0 do
    Z := Z + X;
    Y := Y - 1
  end
]]

  Bob's simpler loop invariant for squaring [square_dec]:
  (a very similar invariant given as solution in 2011 final; exercise 3)

[[
  {{ True }}
  X := n;
  {{ X = n }}
  Y := X;
  {{ X = n ∧ Y = n }}
  Z := 0;
  {{ X = n ∧ Y = n ∧ Z = 0}} ↠
  {{ Z + X * Y = n * n }}
  while Y ≠ 0 do
    {{ Z + X * Y = n * n ∧ (Y ≠ 0)}} ↠
    {{ Z + X + X * (Y - 1) = n * n }}
    Z := Z + X;
    {{ Z + X * (Y - 1) = n * n }}
    Y := Y - 1
    {{ Z + X * Y = n * n }}
  end
  {{ Z + X * Y = n * n ∧ ~(Y ≠ 0)}} ↠
  {{ Z = n * n }}
]]

The other loop invariant [square_dec']:
[[
  {{ True }}
  X := n;
  {{ X = n }}
  Y := X;
  {{ X = n ∧ Y = n }}
  Z := 0;
  {{ X = n ∧ Y = n ∧ Z = 0}} ↠
  {{ Z = X * (X - Y) ∧ X = n ∧ Y ≤ X }}
  while Y ≠ 0 do
    {{ Z = X * (X - Y) ∧ X = n ∧ Y ≤ X ∧ (Y ≠ 0)}} ↠
    {{ Z + X = X * (X - (Y - 1)) ∧ X = n ∧ (Y - 1) ≤ X }}
    Z := Z + X;
    {{ Z = X * (X - (Y - 1)) ∧ X = n ∧ (Y - 1) ≤ X }}
    Y := Y - 1
    {{ Z = X * (X - Y) ∧ X = n ∧ Y ≤ X }}
  end
  {{ Z = X * (X - Y) ∧ X = n ∧ Y ≤ X ∧ ~(Y ≠ 0)}} ↠
  {{ Z = n * n }}
]]
```
:::
::::

::::hide
```
/- HIDE: Don't really see the point of making them type in the
decorations again. -/
-- EX3? (square)
/- Translate the above informal decorated program into a formal one
and prove it correct. -/

/- HIDE: Again, there are several ways of annotating the
squaring program.  The simplest variant we've found,
[square_simpler_dec], is given last. -/
        Definition square_dec (m : nat) : decorated :=
          <{
          {{ X = m }}
            Y := X
            {{ X = m ∧ Y = m }};
            Z := 0
            {{ X = m ∧ Y = m ∧ Z = 0}} ↠
            {{ Z + X * Y = m * m }};
            while Y ≠ 0 do
              {{ Z + X * Y = m * m ∧ Y ≠ 0 }} ↠
              {{ (Z + X) + X * (Y - 1) = m * m }}
              Z := Z + X
              {{ Z + X * (Y - 1) = m * m }};
              Y := Y - 1
              {{ Z + X * Y = m * m }}
            end
          {{ Z + X * Y = m * m ∧ Y = 0 }} ↠
          {{ Z = m * m }} }>.

        Theorem square_outer_triple_valid : ∀ m,
          outer_triple_valid (square_dec m).
        Proof.
          verify.
          - (* loop invariant preserved *)
            destruct (st Y) as [| y'].
            + exfalso. auto.
            + simpl. rewrite sub_0_r.
            assert (G : ∀ n m, n * S m = n + n * m). {
              clear. intros. induction n.
              - reflexivity.
              - simpl. rewrite IHn. lia. }
            rewrite <- H. rewrite G. lia.
        Qed.

        Definition square_dec' (n : nat) : decorated :=
          <{
          {{ True }}
          X := n
          {{ X = n }};
          Y := X
          {{ X = n ∧ Y = n }};
          Z := 0
          {{ X = n ∧ Y = n ∧ Z = 0 }} ↠
          {{ Z = X * (X - Y)
                       ∧ X = n ∧ Y ≤ X }};
          while Y ≠ 0 do
            {{ (Z = X * (X - Y)
                        ∧ X = n ∧ Y ≤ X)
                        ∧  Y ≠ 0 }}
            Z := Z + X
            {{ Z = X * (X - (Y - 1))
                         ∧ X = n ∧ Y ≤ X }};
            Y := Y - 1
            {{ Z = X * (X - Y)
                         ∧ X = n ∧ Y ≤ X }}
          end
          {{ (Z = X * (X - Y)
                      ∧ X = n ∧ Y ≤ X)
                       ∧ Y = 0 }} ↠
          {{ Z = n * n }} }>.

        Theorem square_dec'_correct : ∀ (n:nat),
          outer_triple_valid (square_dec' n).
        Proof.
          verify.
          /- loop invariant holds initially, proven by verify -/
          (* loop invariant preserved *) subst.
          rewrite mul_sub_distr_l.
          repeat rewrite mul_sub_distr_l. rewrite mul_1_r.
          assert (G : ∀ n m p,
                     m ≤ n -> p ≤ m -> n - (m - p) = n - m + p).
          { intros. lia. }
          rewrite G.
          - reflexivity.
          - apply mul_le_mono_l. assumption.
          - destruct (st Y).
            + exfalso. auto.
            + lia.
          /- loop invariant + negation of guard imply
          desired postcondition proven by [verify] -/
        Qed.

/- HIDE: Here's the main exercise... -/
    Definition square_simpler_dec (m : nat) : decorated :=
      <{
        {{ X = m }} ↠
        {{ (* SOL *) 0 = 0*m ∧ X = m (* /SOL *)}}
          Y := 0
                       {{ 0 = Y*m ∧ X = m }};
          Z := 0
                       {{ Z = Y*m ∧ X = m }};
          while Y ≠ X do
                       {{ (* SOL *) (Z = Y*m ∧ X = m) ∧ Y ≠ X (* /SOL *) }} ↠
                       {{ (* SOL *) Z + X = (Y + 1)*m ∧ X = m (* /SOL *) }}
            Z := Z + X
                       {{ (* SOL *) Z = (Y + 1)*m ∧ X = m (* /SOL *) }};
            Y := Y + 1
                       {{ Z = Y*m ∧ X = m }}
          end
        {{ (* SOL *) (Z = Y*m ∧ X = m) ∧ Y = X (* /SOL *) }} ↠
        {{ Z = m*m }}
      }>.

    Theorem square_simpler_outer_triple_valid : ∀ m,
      outer_triple_valid (square_simpler_dec m).
    Proof.
      solution!
        verify.
      Qed.
-- []
```
::::

## 연습문제: 팩토리얼

:::suppressPreviousHeaderWhenTerse
:::

:::dev BeforeNextRelease
Move this later?  Might be harder than some of the others.
:::

::::::full
:::::exercise (rating := 4) (name := "factorial_correct") (level := Advanced)
`n!`은 `n`의 팩토리얼(즉, `n! = 1*2*...*n`)을 나타낸다는 것을 떠올려 봅시다. Lean에서는 팩토리얼 함수를 다음과 같이 재귀적으로 정의할 수 있습니다.

```lean
def fact : Nat → Nat
  | 0 => 1
  | Nat.succ n => Nat.succ n * fact n

#eval fact 5
```

먼저, 처음에 변수 `X`에 저장된 수의 팩토리얼을 계산해 변수 `Y`에 넣는 Imp 프로그램 `factorial`을 작성하세요.

여러분이 정의한 `factorial`과 `slowAssignmentDec`을 참고하여, 팩토리얼 함수를 구현하는 형식적인 장식된 프로그램 `factorialDec`을 작성하세요. 단언 안에서는 `fact` 같은 보통의 Lean 함수를 Imp 변수에 직접 적용할 수 있습니다.

빈칸을 채우고 정확성 증명을 마무리하세요. 우리가 다루는 것은 자연수이므로 나눗셈과 뺄셈 모두 실수에서와 다르게 동작할 수 있다는 점을 명심하세요. 루프 불변식에서는 두 연산을 모두 배제하는 것이 좋습니다!

그런 다음 `factorialDec`이 올바르다는 내용의 정리 `factorial_correct`를 진술하고 증명하세요. 모든 것이 잘 된다면 `verify`를 실행한 뒤 하위 목표가 두 개만 남을 것입니다. 각각은 여러분의 프로그램에 대해 무언가를 증명하는 것이 아니라 `fact`의 어떤 수학적 성질을 확립하는 것을 요구합니다.

힌트: 이 두 하위 목표를 증명하기가 지루해진다면, Lean에서 수학 연산을 더 쉽게 다룰 수 있도록 단언을 다시 쓰는 방법을 생각해 보세요. 예를 들어 `1 + ...` 꼴이 `... + 1` 꼴보다 다루기 쉽다는 점을 떠올려 보세요.

```lean
def factorialDec (m : Nat) : Decorated := solution!({
  pre := ({{ X = m }})
  body := dcom {
    ↠ {{ 1 * fact X = fact m }}
    Y := 1 {{ Y * fact X = fact m }};
    while (X ≠ 0) do
      {{ Y * fact X = fact m ∧ ¬ X = 0 }}
      ↠ {{ (Y * X) * fact (X - 1) = fact m }}
      Y := Y * X {{ Y * fact (X - 1) = fact m }};
      X := X - 1 {{ Y * fact X = fact m }}
    end
      {{ Y * fact X = fact m ∧ X = 0 }}
    ↠ {{ Y = fact m }}
  }
})

theorem fact_sub_one (m : Nat) (h : m ≠ 0) :
    m * fact (m - 1) = fact m := by
  solution!
    cases m with
    | zero => contradiction
    | succ m =>
      -- 양변 모두 `(m + 1) * fact m`으로 계산됩니다.
      rfl

theorem factorial_correct (m : Nat) :
    (factorialDec m).OuterTripleValid := by
  solution!
    simp only [factorialDec]
    verify
    · intro st h hne
      rw [Nat.mul_assoc, fact_sub_one]
      · exact h
      · exact hne
    · intro st h hx
      rw [hx] at h
      simp only [fact] at h
      lia
```

:::dev PotentialImprovement
```
Here's a variant that I (BCP) tried working out.  I'm not
sure I've got it quite right yet, but it's probably worth finishing
because it nicely illustrates the point that the way you write the
program often determines how hard it is to verify...

 {{ True }} ↠
 {{ m! = 1 * m!/0! ∧ 0 ≤ m }}
Y := 1;
 {{ m! = Y * m!/0! ∧ 0 ≤ m }}
X := 0;
 {{ m! = Y * m!/X! ∧ X ≤ m }}
while X .< m do
   {{ m! = Y * m!/X! ∧ X ≤ m ∧ X < m }} ↠
   {{ ... needs work here! ... }} ↠
   {{ m! = (Y*(X+1)) * m!/(X+1)! ∧ (X+1) ≤ m }} ↠
 X := X + 1;
   {{ m! = (Y*X) * m!/X! ∧ X ≤ m }} ↠
 Y := Y * X
   {{ m! = Y * m!/X! ∧ X ≤ m }}
end
 {{ m! = Y * m!/X! ∧ X ≤ m ∧ ~(X < m) }} ↠
 {{ Y = m! }}
```
:::

:::dev
```
HIDE: LY: I saw one submission for [factorial_dec] use a program
like that instead of the one already given by the informal
exercise. I accepted it because the exercise does not require to
reuse the given program, and we did not strictly define what it
means to "implement" factorial in Imp.  This other one "implements"
factorial in the same way two_loops_dec "implements" the sum (a + b
+ c).
```
:::
:::autogradedHole factorialDec
:::
:::gradeTheorem 4 factorial_correct
:::
:::::

::::::

## 연습문제: 최솟값

:::suppressPreviousHeaderWhenTerse
:::

::::hide
```
/- SAZ 2022: Double checking the loop invariant for 2020 midterm2 -/

Definition DONE : string := "DONE".

Definition LI m n (st:state) : Prop :=
  (¬(st DONE = 0) ∧ (st X) = min m n ∧ (st Y) = max m n)
  ∨
  ((st DONE = 0) ∧ ((st X = m ∧ st Y = n) ∨ (m > n ∧ st X = n ∧ st Y = m)))
  .

Definition min_exam_question (m n : nat) : decorated :=
  <{
      {{ X = m ∧ Y = n }}
        DONE := 0
                  {{ DONE = 0 ∧ X = m ∧ Y = n }} ;
        while DONE = 0 do
                  {{ DONE = 0 ∧ $(LI m n)}}
                        if X > Y then
                          {{ X > Y ∧ (DONE = 0 ∧ ((Y = m ∧ X = n) ∨ (m > n ∧ Y = n ∧ X = m)) ) }} ↠
                          {{ (~(DONE = 0) ∧ Y = #min m n ∧ X = #max m n) ∨
                                      (DONE = 0 ∧ ((Y = m ∧ X = n) ∨ (m > n ∧ Y = n ∧ X = m))) }}
                          Z := Y
                                 {{ (~(DONE = 0) ∧ Z = #min m n ∧ X = #max m n) ∨
                                      (DONE = 0 ∧ ((Z = m ∧ X = n) ∨ (m > n ∧ Z = n ∧ X = m)))
                                 }} ;
                          Y := X
                                 {{ (~(DONE = 0) ∧ Z = #min m n ∧ Y = #max m n) ∨
                                    (DONE = 0 ∧ ((Z = m ∧ Y = n) ∨ (m > n ∧ Z = n ∧ Y = m)))
                                 }} ;
                          X := Z
                                 {{ $(LI m n) }}
                        else
                          {{ ~(X > Y) ∧ X = #min m n ∧ Y = #max m n }} ↠
                          {{ (~(1 = 0) ∧ X = #min m n ∧ Y = #max m n) }}
                          DONE := 1
                          {{ $(LI m n) }}
                  end
                  {{ $(LI m n) }}
                  end
     {{ ~(DONE = 0) ∧ $(LI m n) }} ↠
      {{ X = #min m n ∧ Y = #max m n }}
    }>.

Theorem min_exam_question_v1_correct : ∀ m n,
  outer_triple_valid (min_exam_question m n).
Proof.
  solution!
    unfold min_exam_question.
    unfold LI.
    verify.
  Qed.

  Definition LI2 m n (st:state) : Prop :=
    (~(st DONE = 0) ∧ (st X) = min m n ∧ (st Y) = max m n)
    ∨
    ((st DONE = 0) ∧ ((st X = m ∧ st Y = n) ∨ (st X = n ∧ st Y = m)))
    .

  Definition min_exam_question2 (m n : nat) : decorated :=
    <{
        {{ X = m ∧ Y = n }}
          DONE := 0
                    {{ DONE = 0 ∧ X = m ∧ Y = n }} ;
          while DONE = 0 do
                    {{ DONE = 0 ∧ $(LI2 m n)}}
                          if X > Y then
                            {{ X > Y ∧ (DONE = 0 ∧ ((Y = m ∧ X = n) ∨ (Y = n ∧ X = m)) ) }} ↠
                            {{ (~(DONE = 0) ∧ Y = #min m n ∧ X = #max m n) ∨
                                        (DONE = 0 ∧ ((Y = m ∧ X = n) ∨ (Y = n ∧ X = m))) }}
                            Z := Y
                                   {{ (~(DONE = 0) ∧ Z = #min m n ∧ X = #max m n) ∨
                                        (DONE = 0 ∧ ((Z = m ∧ X = n) ∨ (Z = n ∧ X = m)))
                                   }} ;
                            Y := X
                                   {{ (~(DONE = 0) ∧ Z = #min m n ∧ Y = #max m n) ∨
                                      (DONE = 0 ∧ ((Z = m ∧ Y = n) ∨ (Z = n ∧ Y = m)))
                                   }} ;
                            X := Z
                                   {{ $(LI2 m n) }}
                          else
                            {{ ~(X > Y) ∧ X = #min m n ∧ Y = #max m n }} ↠
                            {{ (~(1 = 0) ∧ X = #min m n ∧ Y = #max m n) }}
                            DONE := 1
                            {{ $(LI2 m n) }}
                    end
                    {{ $(LI2 m n) }}
                    end
       {{ ~(DONE = 0) ∧ $(LI2 m n) }} ↠
        {{ X = #min m n ∧ Y = #max m n }}
      }>.

  Theorem min_exam_question_v2_correct : ∀ m n,
    outer_triple_valid (min_exam_question2 m n).
  Proof.
  -- ADMITTED
    unfold min_exam_question2.
    unfold LI2.
    verify.
  Qed.
```
::::

::::::full
:::::exercise (rating := 3) (name := "minimum_correct") (level := Advanced)
다음 프로그램에 장식을 채워 넣고 그것이 올바름을 증명하세요. `factorial`에서와 마찬가지로, 자연수가 관련된 수학적 추론, 특히 뺄셈에 주의하세요.

단언 안에서는 Lean 함수를 바로 적용할 수 있습니다. 예를 들어 `a`와 `b`의 최솟값은 `Nat.min a b`로 쓸 수 있습니다.

```lean
def minimumDec (a b : Nat) : Decorated where
  pre := ({{ True }})
  body := dcom {
    ↠ {{ solution!({{ 0 + Nat.min a b = Nat.min a b }}) }}
    X := ~(Aexp.num a) {{
      solution!({{ 0 + Nat.min X b = Nat.min a b }})
    }};
    Y := ~(Aexp.num b) {{
      solution!({{ 0 + Nat.min X Y = Nat.min a b }})
    }};
    Z := 0 {{
      solution!({{ Z + Nat.min X Y = Nat.min a b }})
    }};
    while (X ≠ 0 ∧ Y ≠ 0) do
      {{ solution!({{
        Z + Nat.min X Y = Nat.min a b ∧ (¬ X = 0 ∧ ¬ Y = 0)
      }}) }}
      ↠ {{ solution!({{
        Z + 1 + Nat.min (X - 1) (Y - 1) = Nat.min a b
      }}) }}
      X := X - 1 {{
        solution!({{
          Z + 1 + Nat.min X (Y - 1) = Nat.min a b
        }})
      }};
      Y := Y - 1 {{
        solution!({{ Z + 1 + Nat.min X Y = Nat.min a b }})
      }};
      Z := Z + 1 {{
        solution!({{ Z + Nat.min X Y = Nat.min a b }})
      }}
    end
      {{ solution!({{
        Z + Nat.min X Y = Nat.min a b ∧
        ¬ (¬ X = 0 ∧ ¬ Y = 0)
      }}) }}
    ↠ {{ Z = Nat.min a b }}
  }
```

:::dev PotentialImprovement
HIDE:

- The first implication follows by substitution and arithmetic.
- For the second, the loop guard says that `X` and `Y` are nonzero.
  Thus `Nat.min X Y` is nonzero, and
  `Nat.min (X - 1) (Y - 1) = Nat.min X Y - 1`. Natural-number
  subtraction therefore does not truncate the result to zero, and
  `Z + 1 + Nat.min (X - 1) (Y - 1)` can be rewritten as
  `Z + Nat.min X Y`.
- For the third, the negated loop guard says that at least one of `X`
  and `Y` is zero, so `Nat.min X Y = 0`.
:::

```lean
theorem minimum_correct (a b : Nat) :
    (minimumDec a b).OuterTripleValid := by
  solution!
    simp only [minimumDec]
    verify
```

:::autogradedHole minimumDec
:::
:::gradeTheorem 3 minimum_correct
:::
:::::

::::::

## 연습문제: 두 개의 루프

:::suppressPreviousHeaderWhenTerse
:::

:::dev
HIDE: Taken from midterm 2, 2012
:::

::::::full
:::::exercise (rating := 3) (name := "two_loops")
다음은 세 수를 더하는 꽤 비효율적인 방법입니다.

```display
X := 0;
Y := 0;
Z := c;
while X ≠ a do
  X := X + 1;
  Z := Z + 1
end;
while Y ≠ b do
  Y := Y + 1;
  Z := Z + 1
end
```

다음 장식된 프로그램을 완성하여 이 프로그램이 해야 할 일을 제대로 한다는 것을 보이세요.

```lean
def twoLoopsDec (a b c : Nat) : Decorated where
  pre := ({{ True }})
  body := dcom {
    ↠ {{ solution!({{ c = 0 + c ∧ 0 = 0 }}) }}
    X := 0 {{ solution!({{ c = X + c ∧ 0 = 0 }}) }};
    Y := 0 {{ solution!({{ c = X + c ∧ Y = 0 }}) }};
    Z := ~(Aexp.num c) {{
      solution!({{ Z = X + c ∧ Y = 0 }})
    }};
    (while (X ≠ ~(Aexp.num a)) do
      {{ solution!({{ (Z = X + c ∧ Y = 0) ∧ ¬ X = a }}) }}
      ↠ {{ solution!({{ Z + 1 = X + 1 + c ∧ Y = 0 }}) }}
      X := X + 1 {{
        solution!({{ Z + 1 = X + c ∧ Y = 0 }})
      }};
      Z := Z + 1 {{ solution!({{ Z = X + c ∧ Y = 0 }}) }}
    end
      {{ solution!({{ (Z = X + c ∧ Y = 0) ∧ X = a }}) }}
    ↠ {{ solution!({{ Z = a + Y + c }}) }});
    while (Y ≠ ~(Aexp.num b)) do
      {{ solution!({{ Z = a + Y + c ∧ ¬ Y = b }}) }}
      ↠ {{ solution!({{ Z + 1 = a + Y + 1 + c }}) }}
      Y := Y + 1 {{ solution!({{ Z + 1 = a + Y + c }}) }};
      Z := Z + 1 {{ solution!({{ Z = a + Y + c }}) }}
    end
      {{ solution!({{ Z = a + Y + c ∧ Y = b }}) }}
    ↠ {{ Z = a + b + c }}
  }

theorem two_loops (a b c : Nat) :
    (twoLoopsDec a b c).OuterTripleValid := by
  solution!
    simp only [twoLoopsDec]
    verify
```

:::solution
```
Solution:
[[
    {{ True }} ↠
    {{ c = 0 + c ∧ 0 = 0 }}
  X := 0;
    {{ c = X + c ∧ 0 = 0 }}
  Y := 0;
    {{ c = X + c ∧ Y = 0 }}
  Z := c;
    {{ Z = X + c ∧ Y = 0 }}
  while X ≠ a do
      {{ Z = X + c ∧ Y = 0 ∧ X ≠ a }} ↠
      {{ Z + 1 = X + 1 + c ∧ Y = 0 }}
    X := X + 1;
      {{ Z + 1 = X + c ∧ Y = 0 }}
    Z := Z + 1
      {{ Z = X + c ∧ Y = 0 }}
  end;
    {{ Z = X + c ∧ Y = 0 ∧ ¬(X ≠ a) }} ↠
    {{ Z = a + Y + c }}
  while Y ≠ b do
      {{ Z = a + Y + c ∧ Y ≠ b }} ↠
      {{ Z + 1 = a + Y + 1 + c }}
    Y := Y + 1;
      {{ Z + 1 = a + Y + c }}
    Z := Z + 1
      {{ Z = a + Y + c }}
  end
    {{ Z = a + Y + c ∧ (Y ≠ b) }} ↠
    {{ Z = a + b + c }}
]]

Another solution follows.  It doesn't require carrying an additional
[Y = 0] conjunct through the first loop, but instead carries an
additional [ + Y] term through it.

[[
      {{ True }} ↠
        {{ c = 0 + 0 + c }}
    X := 0;
        {{ c = X + 0 + c }}
    Y := 0;
        {{ c = X + Y + c }}
    Z := c;
        {{ Z = X + Y + c }}
    while X ≠ a do
        {{ Z = X + Y + c ∧ X ≠ a }} ↠
        {{ Z + 1 = (X + 1) + Y + c }}
      X := X + 1;
        {{ Z + 1 = X + Y + c }}
      Z := Z + 1
        {{ Z = X + Y + c }}
    end;
      {{ Z = X + Y + c ∧ ¬(X ≠ a) }} ↠
      {{ Z = a + Y + c }}
    while Y ≠ b do
        {{ Z = a + Y + c ∧ (Y ≠ b) }} ↠
        {{ Z + 1 = a + (Y + 1) + c }}
      Y := Y + 1;
        {{ Z + 1 = a + Y + c }}
      Z := Z + 1
        {{ Z = a + Y + c }}
    end
      {{ Z = a + Y + c ∧ ¬(Y ≠ b) }} ↠
      {{ Z = a + b + c }}
]]
```
:::
:::autogradedHole twoLoopsDec
:::
:::gradeTheorem 3 two_loops
:::
:::::

::::::

## 연습문제: 거듭제곱 급수

:::suppressPreviousHeaderWhenTerse
:::


::::::full
:::::exercise (rating := 4) (name := "dpow2") (optional := true)
다음은 급수 `1 + 2 + 2^2 + ... + 2^m = 2^(m+1) - 1`을 계산하는 프로그램입니다.

```display
X := 0;
Y := 1;
Z := 1;
while X ≠ m do
  Z := 2 * Z;
  Y := Y + Z;
  X := X + 1
end
```

이를 장식된 프로그램으로 바꾸고 그것이 올바름을 증명하세요.

```lean
def pow2 : Nat → Nat
  | 0 => 1
  | Nat.succ n => 2 * pow2 n

def dpow2Dec (n : Nat) : Decorated where
  pre := ({{ True }})
  body := dcom {
    ↠ {{ solution!({{
      1 = pow2 (0 + 1) - 1 ∧ 1 = pow2 0
    }}) }}
    X := 0 {{
      solution!({{ 1 = pow2 (X + 1) - 1 ∧ 1 = pow2 X }})
    }};
    Y := 1 {{
      solution!({{ Y = pow2 (X + 1) - 1 ∧ 1 = pow2 X }})
    }};
    Z := 1 {{
      solution!({{ Y = pow2 (X + 1) - 1 ∧ Z = pow2 X }})
    }};
    while (X ≠ ~(Aexp.num n)) do
      {{ solution!({{
        (Y = pow2 (X + 1) - 1 ∧ Z = pow2 X) ∧ ¬ X = n
      }}) }}
      ↠ {{ solution!({{
        Y + 2 * Z = pow2 (X + 2) - 1 ∧
        2 * Z = pow2 (X + 1)
      }}) }}
      Z := 2 * Z {{
        solution!({{
          Y + Z = pow2 (X + 2) - 1 ∧ Z = pow2 (X + 1)
        }})
      }};
      Y := Y + Z {{
        solution!({{
          Y = pow2 (X + 2) - 1 ∧ Z = pow2 (X + 1)
        }})
      }};
      X := X + 1 {{
        solution!({{
          Y = pow2 (X + 1) - 1 ∧ Z = pow2 X
        }})
      }}
    end
      {{ solution!({{
        (Y = pow2 (X + 1) - 1 ∧ Z = pow2 X) ∧ X = n
      }}) }}
    ↠ {{ Y = pow2 (n + 1) - 1 }}
  }
```

유용할 만한 보조정리 몇 개입니다...

```lean
theorem pow2_add_one (n : Nat) :
    pow2 (n + 1) = pow2 n + pow2 n := by
  simp only [pow2]
  lia

theorem one_le_pow2 (n : Nat) : 1 ≤ pow2 n := by
  induction n with
  | zero => constructor
  | succ n ih =>
    simp only [pow2]
    lia
```

주요 정확성 정리입니다.

```lean
theorem dpow2_down_correct (n : Nat) :
    (dpow2Dec n).OuterTripleValid := by
  solution!
    have add_2_1 (n : Nat) : n + 2 = n + 1 + 1 := by lia
    simp only [dpow2Dec]
    verify
    · intro st hy hz _
      rw [hy, hz]
      constructor
      · -- 1
        rw [add_2_1]
        repeat rw [pow2_add_one]
        lia
      · -- 2
        rw [pow2_add_one]
        lia
```
:::::

:::dev PotentialImprovement
```
Another nice problem (from 09-final):

For each of the while programs below, we have provided a precondition
and postcondition. In the blank before each loop, fill in a loop invariant
that would allow us to annotate the rest of the program. Assume X, Y
and Z are distinct program variables.
(a)
(b)
    X := n;
    Y := 1;
    while (X ≠ 0) do
         Y := Y * 2;
         X := X - 1
    end
Answer: Y = 2^(n-X)
    X := x;
    Y := y;
    Z := 0
{ True }
{ _______________________________________ }
{ Y = 2^n }
{ True }
                                   { _______________________________________ }
    while (X ≠ 0 ∧ Y ≠ 0) do
         X := X - 1;
         Y := Y - 1;
         Z := Z + 1
    end
(where min is the mathematical "minimum" function)
Answer: Z = min(x,y) - min(X,Y)
```
:::

:::dev
```
HIDE: Another (very) good exercise from 09-mid₂ -- just needs typeset

The notion of weakest precondition has a natural dual : given a
precondition and a command, we can ask what is the strongest
postcondition of the command with respect to the
precondition. Formally, we can define it like this:

q is the strongest postcondition of c for p if:

(a) {{p}} c {{q}}, and

(b) if Q′ is an assertion such that {{p}}c{{Q′}},
    then q st implies Q′ st, for all states st.

q is the strongest (most difficult to satisfy) assertion that is
guaranteed to hold after c if p holds before. For example, the
strongest postcondition of the command skip with respect to the
precondition Y = 1 is Y = 1. Similarly, the postcondition in...

         {{ Y = y }}
           if Y = 0 then X := 0 else Y := Y * 2
         {{ (Y = y = X = 0) ∨ (Y = 2*y ∧ y ≠ 0) }}

...is the strongest one.

Complete each of the following Hoare triples with the strongest
postcondition for the given command and precondition.

(a) {{ Y = 1 }} X := Y + 1 {{ ? }}
(b) {{ True }} X := 5 {{ ? }}
(c) {{ True }} skip {{ ? }}
(d) {{ True }} while true do skip {{ ? }}
(e) {{ X = x ∧ Y = y }}
    while X ≠ 0 do
      Y := Y + 2;
      X := X - 1
    end
    {{ ? }}
```
:::

:::::exercise (rating := 2) (name := "fib_eqn") (level := Advanced) (optional := true)
피보나치 함수는 다음 등식들로 특징지어집니다.

```display
fib 0 = 1
fib 1 = 1
fib (n + 2) = fib (n + 1) + fib n
```

이 점화식은 Lean에서 다음과 같이 구조적 재귀로 정의할 수 있습니다.

```lean
def fib : Nat → Nat
  | 0 => 1
  | Nat.succ 0 => 1
  | Nat.succ (Nat.succ n) => fib (Nat.succ n) + fib n
```

`fib`가 다음 등식을 만족함을 증명하세요. 다음 연습문제에서 이것을 보조정리로 사용하게 됩니다.

```lean
theorem fib_eqn (n : Nat) (h : n > 0) :
    fib n + fib (Nat.pred n) = fib (1 + n) := by
  solution!
    cases n with
    | zero => lia
    | succ k =>
      rw [Nat.add_comm 1]
      -- 양변 모두 `fib (k + 1) + fib k`로 계산됩니다.
      rfl
```
:::::

:::::exercise (rating := 4) (name := "fib") (level := Advanced) (optional := true)
다음 Imp 프로그램은 종료할 때 변수 `Y`에 `fib n`의 값을 남깁니다.

```display
X := 1;
Y := 1;
Z := 1;
while X ≠ 1 + n do
  T := Z;
  Z := Z + Y;
  Y := T;
  X := 1 + X
end
```

다음 `dfib`의 정의를 채우고, 이것이 다음 명세를 만족함을 증명하세요.

```display
{{ True }} dfib {{ Y = fib n }}
```

단언 안에서는 보통의 Lean 함수 적용을 그대로 쓸 수 있습니다. 모든 것이 잘 된다면 증명은 아주 짧을 것입니다.

```lean
def T : Ident := "T"

def dfib (n : Nat) : Decorated where
  pre := ({{ True }})
  body :=
    let init : Assertion :=
      solution!(fun _ =>
        1 = fib 0 ∧ 1 = fib (Nat.pred 0) ∧ 1 > 0)
    let afterX : Assertion :=
      solution!(fun st =>
        1 = fib st[X] ∧
        1 = fib (Nat.pred st[X]) ∧ st[X] > 0)
    let afterY : Assertion :=
      solution!(fun st =>
        1 = fib st[X] ∧
        st[Y] = fib (Nat.pred st[X]) ∧ st[X] > 0)
    let inv : Assertion :=
      solution!(fun st =>
        st[Z] = fib st[X] ∧
        st[Y] = fib (Nat.pred st[X]) ∧ st[X] > 0)
    let guardedInv : Assertion :=
      solution!(fun st =>
        st[Z] = fib st[X] ∧ st[Y] = fib (Nat.pred st[X]) ∧
        st[X] > 0 ∧ st[X] ≠ 1 + n)
    let bodyPre : Assertion :=
      solution!(fun st =>
        st[Z] + st[Y] = fib (1 + st[X]) ∧
        st[Z] = fib (Nat.pred (1 + st[X])) ∧ 1 + st[X] > 0)
    let afterT : Assertion :=
      solution!(fun st =>
        st[Z] + st[Y] = fib (1 + st[X]) ∧
        st[T] = fib (Nat.pred (1 + st[X])) ∧ 1 + st[X] > 0)
    let afterZ : Assertion :=
      solution!(fun st =>
        st[Z] = fib (1 + st[X]) ∧
        st[T] = fib (Nat.pred (1 + st[X])) ∧ 1 + st[X] > 0)
    let afterYBody : Assertion :=
      solution!(fun st =>
        st[Z] = fib (1 + st[X]) ∧
        st[Y] = fib (Nat.pred (1 + st[X])) ∧ 1 + st[X] > 0)
    let exit : Assertion :=
      solution!(fun st =>
        st[Z] = fib st[X] ∧ st[Y] = fib (Nat.pred st[X]) ∧
        st[X] > 0 ∧ st[X] = 1 + n)
    dcom {
      ↠ {{ init }}
      X := 1 {{ afterX }};
      Y := 1 {{ afterY }};
      Z := 1 {{ inv }};
      while (X ≠ ~(Aexp.num (1 + n))) do
        {{ guardedInv }}
        ↠ {{ bodyPre }}
        T := Z {{ afterT }};
        Z := Z + Y {{ afterZ }};
        Y := T {{ afterYBody }};
        X := 1 + X {{ inv }}
      end
        {{ exit }}
      ↠ {{ Y = fib n }}
    }

theorem dfib_correct (n : Nat) :
    (dfib n).OuterTripleValid := by
  solution!
    simp only [dfib, T]
    verify
    · intro st hz hy hx _
      rw [hz, hy]
      constructor
      · apply fib_eqn
        exact hx
      · lia
    · intro st _ hy _ hx
      rw [hy, hx]
      lia
```
:::::

::::::

::::hide
```
/- LATER: some potential additional examples and exercises;
sort them out at some point -/

/- ### Euclid's Greatest Common Divisor (GCD) Algorithm -/

/- LATER: CH: this might make a good advanced/optional
exercise. But what exactly can we ask the students to do?
Translating from informal to formal is trivial, and the only
hard to prove part are the 3 lemmas, which I didn't prove either
since they have nothing to do with Hoare logics -/

/- RECALL: The greatest common divisor (GCD) of two numbers [m] and
    [n], written [gcd m n], is the largest number that evenly divides
    both [m] and [n].

    SOME USEFUL FACTS:
    - If y1>y2 then gcd y1 y2 = gcd (y1-y2) y2
    - If y1<y2 then gcd y1 y2 = gcd y1 (y2-y1)
    - gcd n n = n

    Euclid's algorithm for calculating GCDs:
[[
    {{ X = m ∧ Y = n }}
  while X ≠ Y do
    if Y ≤ X
      then
         X := X - Y
      else
         Y := Y - X
    end
  end
    {{ X = gcd m n }}
]]

    Informal decorated program:
[[
    {{ X = m ∧ Y = n }} ↠
    {{ gcd m n = gcd X Y }}
  while X ≠ Y do
      {{ gcd m n = gcd X Y ∧ X≠Y }}
    if Y ≤ X
      then
          {{ gcd m n = gcd X Y ∧ X≠Y ∧ Y≤X }} ↠
          {{ gcd m n = gcd (X-Y) Y }}
        X := X - Y
          {{ gcd m n = gcd X Y }}
      else
          {{ gcd m n = gcd X Y ∧ X≠Y ∧ ~(Y≤X) }} ↠
          {{ gcd m n = gcd X (Y-X) }}
        Y := Y - X
          {{ gcd m n = gcd X Y }}
    end
  end
    {{ gcd m n = gcd X Y ∧ ~(X≠Y) }} ↠
    {{ gcd m n = gcd X Y ∧ X=Y }} ↠
    {{ gcd m n = X }}
]]

    Formal decorated program: -/

/- LATER: Fix the concrete syntax, if we ever uncomment this! -/
Print gcd. (* this actually uses Euclid's algorithm internally;
              the more efficient version with mod not minus *)

Definition gcd_dec (m n:nat) : decorated :=
  <{
    {{ X = m ∧ Y = n }} ↠
    {{ #gcd m n = #gcd X Y }}
  while BNot (BEq (AId X) (AId Y)) do
      {{ #gcd m n = #gcd X Y ∧ X ≠ Y }}
    if (Y ≤ X)
      then
          {{ #gcd m n = #gcd X Y
                       ∧ X ≠ Y ∧  Y ≤ X }} ↠
          {{ #gcd m n = #gcd (X - Y) Y }}
        X := AMinus (AId X) (AId Y)
          {{ #gcd m n = #gcd X Y }}
      else

      {{ #gcd m n = #gcd X Y ∧
                        X≠ Y ∧ ¬(Y≤X) }} ↠
          {{ #gcd m n = #gcd X (Y - X) }}
        Y := AMinus (AId Y) (AId X)
          {{ #gcd m n = #gcd X Y }}
    end
      {{ #gcd m n = #gcd X Y }}
  end
    {{ #gcd m n = #gcd X Y ∧ (X ≠ Y) }} ↠
    {{ #gcd m n = #gcd X Y ∧ X =  Y }} ↠
    {{ #gcd m n =  X }} }>.

Lemma gcd_eq : ∀ n, gcd n n = n.
Proof.
  apply Nat.gcd_diag.
Qed.

Lemma gcd_gt1 : ∀ y1 y2,
  y1 > y2 ->
  gcd y1 y2 = gcd (y1 - y2) y2.
Proof.
  intros.
  rewrite Nat.gcd_comm.
  rewrite <- Nat.gcd_sub_diag_r.
  - apply Nat.gcd_comm.
  - lia.
Qed.

Lemma gcd_gt2 : ∀ y1 y2,
  y1 < y2 ->
  gcd y1 y2 = gcd y1 (y2 - y1).
Proof.
  intros.
  rewrite Nat.gcd_sub_diag_r; auto.
  lia.
Qed.

Theorem gcd_correct : ∀ m n,
  outer_triple_valid (gcd_dec m n).
Proof. verify.
  - (* 1 *) rewrite H. apply gcd_gt1. lia.
  - (* 2 *) rewrite H. apply gcd_gt2. lia.
  - (* 3 *) rewrite H. apply gcd_eq.
Qed.

/- ---------------------------------------------- -/
/- Absurdly slow multiplication -/

/- PROGRAM AND SPEC:

  { X = m } ↠
Z := 0;
while X ≠ 0 do
  W := n;
  while W ≠ 0 do
    Z := Z + 1;
    W := W - 1
  end;
  X := X - 1
end
  { Z = m * n }

DECORATED PROGRAM:

  { X = m } ↠
  { 0 = (m-X) * n ∧ X≤m }
Z := 0;
  { Z = (m-X) * n ∧ X≤m }
while X ≠ 0 do
    { Z = (m-X) * n ∧ X≤m ∧ X≠0 } ↠
    { Z = (m-X) * n + (n-n) ∧ X≤m }
  W := n;
    { Z = (m-X) * n + (n-W) ∧ X≤m ∧ W≤n }
  while W ≠ 0 do
      { Z = (m-X) * n + (n-W) ∧ X≤m ∧ W≤n ∧ W≠0 } ↠
      { Z + 1 = (m-X) * n + (n-W) + 1 ∧ X≤m ∧ W-1≤n ∧ W≠0 } ↠
      { Z + 1 = (m-X) * n + (n-(W-1)) ∧ X≤m ∧ W-1≤n }
    Z := Z + 1;
      { Z = (m-X) * n + (n-(W-1)) ∧ X≤m ∧ W-1≤n }
    W := W - 1
      { Z = (m-X) * n + (n-W) ∧ X≤m ∧ W≤n }
  end;
    { Z = (m-X) * n + (n-W) ∧ X≤m ∧ W≤n ∧ ~(W≠0) } ↠
    { Z = (m-X) * n + n ∧ X≤m } ↠
    { Z = ((m-X)+1) * n ∧ X≤m } ↠
    { Z = (m-(X-1)) * n ∧ X≤m }
  X := X - 1
    { Z = (m-X) * n ∧ X≤m }
end
  { Z = (m-X) * n ∧ X≤m ∧ ~(X≠0) } ↠
  { Z = (m-X) * n ∧ X=0 } ↠
  { Z = m * n } -/

/- LATER: From 2009 final

Give the weakest precondition for each of the following commands.
(Use the informal notation for assertions rather than Rocq notation,
i.e., write X = 5, not fun st => st X = 5.)
(a) {{ ? }} X := (ANum 5) {{ X = 6 }}
Answer: False
(b) {{ ? }}
testif (BLe (AId X) (AId Y))
then skip
else Z := (AId Y); Y := (AId X); X := (AId Z)
{{ X ≤ Y }}
Answer: True
(c) {{ ? }} while BNot (BEq (AId Y) (ANum 5)) do Y := APlus (AId Y) (ANum 1) {{ Y = 5 }}
Answer: True
(d) {{ ? }} while BEq (AId X) (ANum 0) do Y := (ANum 1) {{ Y = 5 }}
Answer: X=0 ∨ Y=5

--------------------

For each of the while programs below, we have provided a precondition
and postcondition. In the blank before each loop, in an invariant that
would allow us to annotate the rest of the program. Assume X, Y and Z
are distinct program variables.
(a) { True }
X := ANum n;
Y := (ANum 1);
{ _______________________________________ }
while (BNot (BEq (AId X) (ANum 0))) do (
Y := AMult (AId Y) (ANum 2);
X := AMinus (AId X) (ANum 1)
)
{ Y = 2^n }
Answer: Y = 2^(n-X)
(b) { True }
X := ANum m;
Y := ANum n;
Z := (ANum 0);
{ _______________________________________ }
while (BAnd (BNot (BEq (AId X) (ANum 0))) (BNot (BEq (AId Y) (ANum 0)))) do (
X := AMinus (AId X) (ANum 1);
Y := AMinus (AId Y) (ANum 1);
Z := APlus (AId Z) (ANum 1)
)
{ Z = min(m,n) }
(where min is the mathematical minimum function)
Answer: Z = min(m,n) - min(X,Y) -/
```
::::

:::dev "Benjamin Pierce (bcpierce00)" BeforeNextRelease (year := 2021)
This exercise should really be expanded into its
own whole section.  Moreover, there is a proposal to make the
decorations in Hoare look more like the decorations earlier in the
present chapter.  All three should be aligned.
:::

::::::full
:::::exercise (rating := 5) (name := "improve_dcom") (level := Advanced) (optional := true)
위에서 정의한 형식적인 장식된 프로그램은 앞에서 정의한 비형식적인 것과 최대한 비슷해 보이도록 만든 것입니다. 이 요구 사항을 버린다면, 최종 사후 조건과 루프 불변식만 명시적으로 제공하도록 하고 나머지 주석은 거의 모두 없앨 수 있습니다. 이렇게 해 보세요. 즉, 주석을 가능한 한 적게 쓰는 새로운 버전의 `DCom`을 정의하고, `verification_correct` 정리에 이르는 나머지 형식적 전개를 그에 맞게 고치세요.

:::instructors
The syntax in the solution below follows the command and
decorated-command templates.
:::

```lean
namespace SparseAnnotations
```

:::solution
```lean
/- (This solution also allows optional post-condition
assertions at any point, since these are quite useful in
practice when debugging the results of automated VC
solvers.) -/

inductive DCom where
  | skip
  | seq (first second : DCom)
  | asgn (x : Ident) (a : Aexp)
  | cond (b : Bexp) (thenBranch elseBranch : DCom)
  | whileDo (b : Bexp) (invariant : Assertion) (body : DCom)
  | assert (assertion : Assertion)

structure Decorated where
  pre : Assertion
  body : DCom
  post : Assertion

declare_syntax_cat sparse_dcom

syntax:max "(" sparse_dcom ")" : sparse_dcom
syntax:max "skip" : sparse_dcom
syntax:max ident " := " imp_aexp : sparse_dcom
syntax:20 sparse_dcom:21 ";" ppDedent(ppLine
  sparse_dcom:20) : sparse_dcom
syntax:max "if " "(" imp_bexp ")" ppHardSpace "then"
  ppLine sparse_dcom ppDedent(ppLine ppDedent("else"))
  ppLine sparse_dcom
  ppDedent(ppLine ppDedent("end")) : sparse_dcom
syntax:max "while " "(" imp_bexp ")" ppHardSpace "do"
  ppLine "{{" term "}}" ppLine sparse_dcom
  ppDedent(ppLine ppDedent("end")) : sparse_dcom
syntax:max "assert" " {{" term "}}" : sparse_dcom

syntax:min "sdcom" ppHardSpace "{" ppLine
  sparse_dcom ppDedent(ppLine "}") : term

macro_rules
  | `(sdcom { $s }) => do
    let stx ← match s with
      | `(sparse_dcom| ($body:sparse_dcom)) => `(sdcom { $body })
      | `(sparse_dcom| skip) => `(DCom.skip)
      | `(sparse_dcom| $x:ident := $a:imp_aexp) =>
        `(DCom.asgn $x (aexp { $a }))
      | `(sparse_dcom| $d₁:sparse_dcom; $d₂:sparse_dcom) =>
        `(DCom.seq (sdcom { $d₁ }) (sdcom { $d₂ }))
      | `(sparse_dcom|
          if ($b:imp_bexp) then
            $d₁:sparse_dcom
          else
            $d₂:sparse_dcom
          end) =>
        `(DCom.cond (bexp { $b })
          (sdcom { $d₁ }) (sdcom { $d₂ }))
      | `(sparse_dcom|
          while ($b:imp_bexp) do
            {{ $inv }}
            $body:sparse_dcom
          end) =>
        `(DCom.whileDo (bexp { $b }) ({{ $inv }})
          (sdcom { $body }))
      | `(sparse_dcom| assert {{ $p }}) => `(DCom.assert ({{ $p }}))
      | _ => Lean.Macro.throwUnsupported
    return Imp.Elab.withSourceInfoOf s stx

namespace DCom.Delab

open Lean PrettyPrinter Delaborator SubExpr Parenthesizer
  Imp.Elab Imp.Delab

@[category_parenthesizer «sparse_dcom»]
def sparse_dcom.parenthesizer : CategoryParenthesizer :=
  fun prec => do
  maybeParenthesize `sparse_dcom false wrapParens prec <|
    parenthesizeCategoryCore `sparse_dcom prec
where
  wrapParens (stx : Syntax) : Syntax := Unhygienic.run do
    let stxInfo := SourceInfo.fromRef stx
    let stx := stx.setInfo .none
    let pstx ← `(sparse_dcom| ($(⟨stx⟩)))
    return pstx.raw.setInfo stxInfo

private def getDCom? (stx : Term) : Option (TSyntax `sparse_dcom) :=
  match stx with
  | `(sdcom { $d:sparse_dcom }) =>
      some <| withSourceInfoOf (canonical := false) stx d
  | _ => none

@[app_delab SparseAnnotations.DCom.skip]
def delabSkip : Delab := whenPPOption getPPNotation do
  `(sdcom { skip })

@[app_unexpander SparseAnnotations.DCom.asgn]
def unexpandAsgn : Unexpander
  | `($_ $x:ident $a) => `(sdcom { $x:ident := $(getAexp a) })
  | _ => throw ()

@[app_unexpander SparseAnnotations.DCom.seq]
def unexpandSeq : Unexpander
  | `($_ $first $second) => do
      let some first := getDCom? first | throw ()
      let some second := getDCom? second | throw ()
      `(sdcom { $first; $second })
  | _ => throw ()

@[app_unexpander SparseAnnotations.DCom.cond]
def unexpandCond : Unexpander
  | `($_ $b $thenBranch $elseBranch) => do
      let some thenBranch := getDCom? thenBranch | throw ()
      let some elseBranch := getDCom? elseBranch | throw ()
      `(sdcom {
        if ($(getBexp b)) then
          $thenBranch
        else
          $elseBranch
        end
      })
  | _ => throw ()

@[app_unexpander SparseAnnotations.DCom.whileDo]
def unexpandWhileDo : Unexpander
  | `($_ $b $invariant $body) => do
      let some body := getDCom? body | throw ()
      `(sdcom {
        while ($(getBexp b)) do
          {{ $(_root_.DCom.Delab.getAssnBody invariant) }}
          $body
        end
      })
  | _ => throw ()

@[app_unexpander SparseAnnotations.DCom.assert]
def unexpandAssert : Unexpander
  | `($_ $assertion) =>
      `(sdcom {
        assert {{ $(_root_.DCom.Delab.getAssnBody assertion) }}
      })
  | _ => throw ()

end DCom.Delab

/- Here's how our decorated programs look now: -/

def decWhile : Decorated where
  pre := ({{ True }})
  body := sdcom {
    while (X ≠ 0) do
      {{ True }}
      X := X - 1
    end
  }
  post := ({{ X = 0 }})

/- It is easy to go from a `DCom` to a `Com` by erasing all
annotations. -/

def DCom.erase (d : DCom) : Com :=
  match d with
  | .skip => .skip
  | .seq d₁ d₂ => .seq d₁.erase d₂.erase
  | .asgn x a => .asgn x a
  | .cond b d₁ d₂ => .cond b d₁.erase d₂.erase
  | .whileDo b _ body => .whileDo b body.erase
  | .assert _ => .skip

/- We can express what it means for a decorated program to
be correct as follows: -/

def Decorated.OuterTripleValid (dec : Decorated) : Prop :=
  ValidHoareTriple dec.pre dec.body.erase dec.post

theorem Decorated.outerTripleValid_def {dec : Decorated} :
    dec.OuterTripleValid ↔
      ValidHoareTriple dec.pre dec.body.erase dec.post := by
  rfl

/- This VC generator is derived from Mike Gordon,
"Background reading on Hoare Logic,"
https://www.cl.cam.ac.uk/archive/mjcg/HL/Notes/Notes.pdf -/

@[simp]
def DCom.awp (post : Assertion) (d : DCom) : Assertion :=
  match d with
  | .skip => post
  | .seq d₁ d₂ => d₁.awp (d₂.awp post)
  | .asgn x a => {{ post [x ↦ a] }}
  | .cond b d₁ d₂ =>
      fun st =>
        (b.eval st = true ∧ d₁.awp post st) ∨
        (b.eval st = false ∧ d₂.awp post st)
  | .whileDo _ invariant _ => invariant
  | .assert assertion => fun st => assertion st ∧ post st

@[simp]
def DCom.VerificationConditions
    (post : Assertion) (d : DCom) : Prop :=
  match d with
  | .seq d₁ d₂ =>
      d₁.VerificationConditions (d₂.awp post) ∧
      d₂.VerificationConditions post
  | .cond _ d₁ d₂ =>
      d₁.VerificationConditions post ∧
      d₂.VerificationConditions post
  | .whileDo b invariant body =>
      (∀ st, invariant st ∧ b.eval st ≠ true → post st) ∧
      (∀ st, invariant st ∧ b.eval st = true →
        body.awp invariant st) ∧
      body.VerificationConditions invariant
  | _ => True

-- `validHoareTriple_def` for `ValidHoareTriple` written
-- directly rather than with `{{ P }} c {{ Q }}` notation.
theorem validHoareTriple_def' {P : Assertion} {c : Com}
    {Q : Assertion} :
    ValidHoareTriple P c Q ↔ ∀ {st st' : State},
      (st =[ c ]=> st') →
      P st →
      Q st' := by
  exact validHoareTriple_def

theorem vc_correct (d : DCom) (post : Assertion)
    (hvc : d.VerificationConditions post) :
    ValidHoareTriple (d.awp post) d.erase post := by
  induction d generalizing post with
    simp only [DCom.VerificationConditions, DCom.awp,
      DCom.erase] at hvc ⊢
  | «skip» =>
    apply hoare_skip
  | seq d₁ d₂ ih₁ ih₂ =>
    obtain ⟨h₁, h₂⟩ := hvc
    apply hoare_seq
    · apply ih₂; exact h₂
    · apply ih₁; exact h₁
  | asgn x a =>
    apply hoare_asgn
  | cond b d₁ d₂ ih₁ ih₂ =>
    obtain ⟨hthen, helse⟩ := hvc
    specialize ih₁ post hthen
    specialize ih₂ post helse
    apply hoare_if
    · apply hoare_consequence_pre
      · exact ih₁
      · verify_assertion
    · apply hoare_consequence_pre
      · exact ih₂
      · verify_assertion
  | whileDo b inv body ih =>
    obtain ⟨h₁, h₂, h₃⟩ := hvc
    specialize ih inv h₃
    apply hoare_consequence_post
    · apply hoare_while
      apply hoare_consequence_pre
      · exact ih
      · rw [assertImplies_def]
        intro st h
        apply h₂
        exact h
    · rw [assertImplies_def]
      intro st h
      apply h₁
      exact h
  | «assert» a =>
    rw [validHoareTriple_def']
    intro st st' heval hpre
    inversion heval
    obtain ⟨_, hq⟩ := hpre
    exact hq

@[simp]
def Decorated.VerificationConditions
    (dec : Decorated) : Prop :=
  (dec.pre ↠ dec.body.awp dec.post) ∧
  dec.body.VerificationConditions dec.post

theorem verification_correct (dec : Decorated)
    (hvc : dec.VerificationConditions) :
    dec.OuterTripleValid := by
  obtain ⟨hpre, hd⟩ := hvc
  rw [Decorated.outerTripleValid_def]
  apply hoare_consequence_pre
  · apply vc_correct
    exact hd
  · exact hpre

-- We redefine `verify` for this section's `verification_correct`,
-- again leaving any conjunct `lia` cannot prove open as a separate goal.
scoped macro_rules
  | `(tactic| verify) =>
    `(tactic|
      (apply verification_correct;
       simp +decide [-Bexp.eval_le, -Bexp.eval_gt,
         Bexp.eval_le_true, Bexp.eval_le_false,
         Bexp.eval_gt_true, Bexp.eval_gt_false,
         assertImplies_def, assertIff_def,
         validHoareTriple_def, Assertion.subst_def];
       all_goals and_intros;
       all_goals try lia))

/- Let's redo all the examples to date. -/
theorem dec_while_correct :
    decWhile.OuterTripleValid := by
  simp only [decWhile]
  verify

def swapDec (m n : Nat) : Decorated where
  pre := ({{ X = m ∧ Y = n }})
  body := sdcom {
    X := X + Y;
    Y := X - Y;
    X := X - Y
  }
  post := ({{ X = n ∧ Y = m }})

theorem swap_correct (m n : Nat) :
    (swapDec m n).OuterTripleValid := by
  simp only [swapDec]
  verify

def ifMinusDec : Decorated where
  pre := ({{ True }})
  body := sdcom {
    if (X ≤ Y) then
      Z := Y - X
    else
      Z := X - Y
    end
  }
  post := ({{ Z + X = Y ∨ Z + Y = X }})

theorem if_minus_correct :
    ifMinusDec.OuterTripleValid := by
  simp only [ifMinusDec]
  verify

def ifMinusPlusDec : Decorated where
  pre := ({{ True }})
  body := sdcom {
    if (X ≤ Y) then
      Z := Y - X
    else
      Y := X + Z
    end
  }
  post := ({{ Y = X + Z }})

theorem if_minus_plus_correct :
    ifMinusPlusDec.OuterTripleValid := by
  simp only [ifMinusPlusDec]
  verify

def divModDec (a b : Nat) : Decorated where
  pre := ({{ True }})
  body := sdcom {
    X := ~(Aexp.num a);
    Y := 0;
    while (~(Aexp.num b) ≤ X) do
      {{ b * Y + X = a }}
      X := X - ~(Aexp.num b);
      Y := Y + 1
    end
  }
  post := ({{ b * Y + X = a ∧ X < b }})

theorem div_mod_outer_triple_valid (a b : Nat) :
    (divModDec a b).OuterTripleValid := by
  simp only [divModDec]
  verify

def parityDec (m : Nat) : Decorated where
  pre := ({{ X = m }})
  body := sdcom {
    while (2 ≤ X) do
      {{ parity X = parity m }}
      X := X - 2
    end
  }
  post := ({{ X = parity m }})

theorem parity_outer_triple_valid (m : Nat) :
    (parityDec m).OuterTripleValid := by
  simp only [parityDec]
  verify
  · intro st h hlt
    rw [← h, parity_lt_2]
    lia
  · intro st h hle
    rw [← h, parity_ge_2]
    exact hle

def sqrtDec (m : Nat) : Decorated where
  pre := ({{ X = m }})
  body := sdcom {
    Z := 0;
    while ((Z + 1) * (Z + 1) ≤ X) do
      {{ X = m ∧ Z * Z ≤ m }}
      Z := Z + 1
    end
  }
  post := ({{ Z * Z ≤ m ∧ m < (Z + 1) * (Z + 1) }})

theorem sqrt_correct (m : Nat) :
    (sqrtDec m).OuterTripleValid := by
  simp only [sqrtDec]
  verify

def squareDec (m : Nat) : Decorated where
  pre := ({{ X = m }})
  body := sdcom {
    Y := X;
    Z := 0;
    while (Y ≠ 0) do
      {{ Z + X * Y = m * m }}
      Z := Z + X;
      Y := Y - 1
    end
  }
  post := ({{ Z = m * m }})

theorem square_outer_triple_valid (m : Nat) :
    (squareDec m).OuterTripleValid := by
  simp only [squareDec]
  verify
  -- loop invariant preserved
  intro st h hy
  generalize st[Y] = y at *
  cases y with
  | zero => contradiction
  | succ y =>
    rw [Nat.add_sub_cancel]
    rw [Nat.mul_succ] at h
    lia

def squareDec' (n : Nat) : Decorated where
  pre := ({{ True }})
  body := sdcom {
    X := ~(Aexp.num n);
    Y := X;
    Z := 0;
    while (Y ≠ 0) do
      {{ Z = X * (X - Y) ∧ X = n ∧ Y ≤ X }}
      Z := Z + X;
      Y := Y - 1
    end
  }
  post := ({{ Z = n * n }})

theorem square_dec'_correct (n : Nat) :
    (squareDec' n).OuterTripleValid := by
  simp only [squareDec']
  verify
  · intro st hz hx _ hy
    rw [hz, hy, Nat.sub_zero, hx]
  · -- loop invariant preserved
    intro st hz hx hle hy
    constructor
    · rw [hz, Nat.mul_sub, Nat.mul_sub, Nat.mul_sub, Nat.mul_one]
      have hxy : st[X] * st[Y] ≤ st[X] * st[X] := by
        apply Nat.mul_le_mul_left
        exact hle
      have hx' : st[X] ≤ st[X] * st[Y] := by
        apply Nat.le_mul_of_pos_right
        lia
      lia
    · lia

def squareSimplerDec (m : Nat) : Decorated where
  pre := ({{ X = m }})
  body := sdcom {
    Y := 0;
    Z := 0;
    while (Y ≠ X) do
      {{ Z = Y * m ∧ X = m }}
      Z := Z + X;
      Y := Y + 1
    end
  }
  post := ({{ Z = m * m }})

theorem square_simpler_outer_triple_valid (m : Nat) :
    (squareSimplerDec m).OuterTripleValid := by
  simp only [squareSimplerDec]
  verify

def twoLoopsDec (a b c : Nat) : Decorated where
  pre := ({{ True }})
  body := sdcom {
    X := 0;
    Y := 0;
    Z := ~(Aexp.num c);
    (while (X ≠ ~(Aexp.num a)) do
      {{ Z = X + c ∧ Y = 0 }}
      X := X + 1;
      Z := Z + 1
    end);
    while (Y ≠ ~(Aexp.num b)) do
      {{ Z = a + Y + c }}
      Y := Y + 1;
      Z := Z + 1
    end
  }
  post := ({{ Z = a + b + c }})

theorem two_loops_correct (a b c : Nat) :
    (twoLoopsDec a b c).OuterTripleValid := by
  simp only [twoLoopsDec]
  verify

def subtractSlowlyDec (m p : Nat) : Decorated where
  pre := ({{ X = m ∧ Z = p }})
  body := sdcom {
    while (X ≠ 0) do
      {{ Z - X = p - m }}
      Z := Z - 1;
      X := X - 1
    end
  }
  post := ({{ Z = p - m }})

theorem subtract_slowly_correct (m p : Nat) :
    (subtractSlowlyDec m p).OuterTripleValid := by
  simp only [subtractSlowlyDec]
  verify

def dpow2Down (n : Nat) : Decorated where
  pre := ({{ True }})
  body := sdcom {
    X := 0;
    Y := 1;
    Z := 1;
    while (X ≠ ~(Aexp.num n)) do
      {{ Y = pow2 (X + 1) - 1 ∧ Z = pow2 X }}
      Z := 2 * Z;
      Y := Y + Z;
      X := X + 1
    end
  }
  post := ({{ Y = pow2 (n + 1) - 1 }})

theorem dpow2_down_correct (n : Nat) :
    (dpow2Down n).OuterTripleValid := by
  simp only [dpow2Down]
  verify
  intro st hy hz _
  rw [hy, hz]
  constructor
  · rw [pow2_add_one, pow2_add_one, pow2_add_one]
    lia
  · rw [pow2_add_one]
    lia

def factorialDec (m : Nat) : Decorated where
  pre := ({{ X = m }})
  body := sdcom {
    Y := 1;
    while (X ≠ 0) do
      {{ Y * fact X = fact m }}
      Y := Y * X;
      X := X - 1
    end
  }
  post := ({{ Y = fact m }})

theorem factorial_outer_triple_valid (m : Nat) :
    (factorialDec m).OuterTripleValid := by
  simp only [factorialDec]
  verify
  · intro st h hx
    rw [hx] at h
    simp only [fact] at h
    lia
  · intro st h hne
    rw [Nat.mul_assoc, fact_sub_one]
    · exact h
    · exact hne

def T : Ident := "T"

def dfib (n : Nat) : Decorated where
  pre := ({{ True }})
  body := sdcom {
    X := 1;
    Y := 1;
    Z := 1;
    while (X ≠ ~(Aexp.num (1 + n))) do
      {{ Z = fib X ∧ Y = fib (Nat.pred X) ∧ X > 0 }}
      T := Z;
      Z := Z + Y;
      Y := T;
      X := 1 + X
    end
  }
  post := ({{ Y = fib n }})

theorem dfib_correct (n : Nat) :
    (dfib n).OuterTripleValid := by
  simp only [dfib, T]
  verify
  · intro st _ hy _ hx
    rw [hy, hx]
    lia
  · intro st hz hy hx _
    rw [hz, hy]
    constructor
    · apply fib_eqn
      exact hx
    · lia
```
:::

```lean
end SparseAnnotations
```

:::ignore
```lean -show
namespace SparseAnnotations

/-- info: sdcom {
  if (X ≤ Y) then
      skip
    else
      X := Y + 1
    end;
  while (X ≠ 0) do
      {{True}}
      X := X - 1
    end;
  assert {{X = 0}}
} : DCom -/
#guard_msgs in
#check DCom.seq
  (DCom.cond (bexp {X ≤ Y}) DCom.skip (DCom.asgn X (aexp {Y + 1})))
  (DCom.seq
    (DCom.whileDo (bexp {X ≠ 0}) ({{ True }}) (DCom.asgn X (aexp {X - 1})))
    (DCom.assert ({{ X = 0 }})))

/-- info: sdcom {
  (skip;
      X := Y + 1);
  skip
} : DCom -/
#guard_msgs in
#check DCom.seq (DCom.seq DCom.skip (DCom.asgn X (aexp {Y + 1}))) DCom.skip

/-- info: sdcom {
  if (X ≤ Y) then
      skip
    else
      X := Y + 1
    end;
  skip
} : DCom -/
#guard_msgs in
#check DCom.seq
  (DCom.cond (bexp {X ≤ Y}) DCom.skip (DCom.asgn X (aexp {Y + 1})))
  DCom.skip

/-- info: sdcom {
  while (X ≠ 0) do
    {{True}}
    X := X - 1
  end
} : DCom -/
#guard_msgs in
#check DCom.whileDo (bexp {X ≠ 0}) ({{ True }})
  (DCom.asgn X (aexp {X - 1}))

end SparseAnnotations
```
:::
:::::

::::::

# 최약 사전 조건

:::dev
HIDE: BCP 21: We talked about moving this stuff to the HoareAsLogic
chapter to lighten this chapter, but it fits awkwardly there, so
I'm leaving it here.  It's optional anyway.  We might consider
assigning one of the exercises as advanced-only though.
:::

::::full
어떤 사전 조건은 다른 것보다 더 흥미롭습니다. 예를 들어 호어 삼중쌍

```display
{{ False }}  X := Y + 1  {{ X ≤ 5 }}
```

는 그다지 흥미롭지 _않습니다_. 완벽하게 타당하기는 하지만 쓸모 있는 정보를 하나도 알려 주지 않습니다. 이 사전 조건을 만족하는 상태는 하나도 없으므로, 이 삼중쌍은 명령 `X := Y + 1`을 사용해 사후 조건 `X ≤ 5`를 달성할 수 있는 상황을 전혀 기술하지 않습니다.

이와 달리

```display
{{ Y ≤ 4 ∧ Z = 0 }}  X := Y + 1 {{ X ≤ 5 }}
```

는 쓸모 있는 사전 조건을 가지고 있습니다. 이 삼중쌍은 어떻게든 `Y ≤ 4 ∧ Z = 0`임을 아는 상황을 만들 수 있다면, 이 명령을 실행해 사후 조건을 만족하는 상태를 얻을 수 있다는 것을 알려 줍니다. 하지만 이 사전 조건이 가장 쓸모 있는 것은 아닙니다. 사전 조건의 `Z = 0` 부분은 사실 사후 조건 `X ≤ 5`와 아무 관련이 없기 때문입니다.

이 명령에 대해 _가장_ 쓸모 있는 사전 조건은 다음과 같습니다.

```display
{{ Y ≤ 4 }}  X := Y + 1  {{ X ≤ 5 }}
```

단언 `Y ≤ 4`를 사후 조건 `X ≤ 5`에 대한 `X := Y + 1`의 _최약 사전 조건(weakest precondition)_이라고 부릅니다.
::::

:::terse
A useless (though valid) Hoare triple:

```display
{{ False }}  X := Y + 1  {{ X ≤ 5 }}
```

A better precondition:

```display
{{ Y ≤ 4 ∧ Z = 0 }}  X := Y + 1 {{ X ≤ 5 }}
```

The _best_ precondition:

```display
{{ Y ≤ 4 }}  X := Y + 1  {{ X ≤ 5 }}
```
:::

단언 `Y ≤ 4`는 사후 조건 `X ≤ 5`에 대한 명령 `X := Y + 1`의 _최약 사전 조건_입니다. 여기서 _가장 약하다_는 것은 "가장 만족시키기 쉽다"는 뜻으로 생각하면 됩니다. 최약 사전 조건은 가능한 한 많은 상태가 만족할 수 있는 사전 조건입니다.

:::slidebreak
:::

다음이 성립하면 `p`는 사후 조건 `q`에 대한 명령 `c`의 최약 사전 조건입니다.

  - `p`가 사전 조건이다. 즉, `{{p}} c {{q}}`이다. 그리고
  - `p`가 다른 모든 사전 조건보다 약하거나 같다. 즉, `{{p'}} c {{q}}`이면 `p' ↠ p`이다.

최약 사전 조건이 유일할 필요는 없다는 점에 유의하세요. 예를 들어 위에서 `Y ≤ 4`는 최약 사전 조건이었지만, 이와 논리적으로 동치인 단언 `Y < 5`, `Y ≤ 2 * 2` 등도 최약 사전 조건입니다. 사후 조건 `q`에 대한 명령 `c`의 최약 사전 조건 `p`와 `p'`가 있다면, 둘은 언제나 논리적으로 동치임을, 즉 `p ↞↠ p'`임을 쉽게 보일 수 있습니다.

```lean
def IsWp (p : Assertion) (c : Com) (q : Assertion) : Prop :=
  ValidHoareTriple p c q ∧
  ∀ p' : Assertion, {{ p' }} c {{ q }} → p' ↠ p

theorem isWp_def {p : Assertion} {c : Com} {q : Assertion} :
    IsWp p c q ↔
      ValidHoareTriple p c q ∧
      ∀ p' : Assertion, {{ p' }} c {{ q }} → p' ↠ p := by
  rfl
```

:::slidebreak
:::

::::quiz
다음 각 명령에서, 주어진 사후 조건에 대한 최약 사전 조건은 무엇일까요?

1. `{{ ? }}  skip  {{ X = 5 }}`

2. `{{ ? }}  X := Y + Z  {{ X = 5 }}`

3. `{{ ? }}  X := Y  {{ X = Y }}`

4.
   ```display
   {{ ? }}
   if X = 0 then Y := Z + 1 else Y := W + 2 end
   {{ Y = 5 }}
   ```

5. `{{ ? }}  X := 5  {{ X = 0 }}`

6.
   ```display
   {{ ? }}
   while (true) {X := 0}
   {{ X = 0 }}
   ```

:::quizSolution
1. `X = 5`
2. `Y + Z = 5`
3. `True`
4. `(X = 0 ∧ Z = 4) ∨ (X ≠ 0 ∧ W = 3)`
5. `False`
6. `True`
:::
::::

:::dev PotentialImprovement
```
Another similar problem:

For each of the following Hoare triples, give a weakest precondition
that makes the triple valid.
(a)
    {{ ? }}
while Y ≤ X do
X := X - 1 end
{{ Y > X }}
    {{ ? }}
if X .> 3 then Z := X else Z := Y end
{{ Z = W }}

---------
And:

In the Imp program below, we have provided a precondition and
postcondition. In the blank before the loop, fill in an invariant
that would allow us to annotate the rest of the program.
X := n
Y := X
Z := 0
while Y ≠ 0 do
    Z := Z + X;
Y := Y - 1 end
{ True }
{ _____________________________________________ }
{ Z = n*n }
```
:::

::::::full
:::::exercise (rating := 3) (name := "is_wp") (level := Advanced) (optional := true)
`ValidHoareTriple`의 정의를 사용해, `Y ≤ 4`가 실제로 사후 조건 `X ≤ 5`에 대한 `X := Y + 1`의 최약 사전 조건임을 형식적으로 증명하세요.

:::dev PotentialImprovement
Rocq requires parentheses around the three arguments to `is_wp` here
to avoid parsing them as a Hoare triple. Lean's `IsWp` syntax has no
corresponding ambiguity, so the reader-facing parsing note does not
carry over.
:::

```lean
theorem is_wp_example :
    IsWp ({{ Y ≤ 4 }}) (imp {X := Y + 1})
      ({{ X ≤ 5 }}) := by
  solution!
    rw [isWp_def]
    constructor
    · -- 사전 조건
      apply hoare_consequence_pre
      · apply hoare_asgn
      · verify_assertion
    · -- 최약 사전 조건
      intro p' htriple
      rw [validHoareTriple_def] at htriple
      rw [assertImplies_def]
      intro st hp'
      have hst : st =[ X := Y + 1 ]=> (X →ₜ st[Y] + 1 ; st) := by
        apply Com.EvalR.asgn
        rfl
      specialize htriple (st := st) (st' := X →ₜ st[Y] + 1 ; st) hst hp'
      · simp at htriple
        assumption
```
:::::

:::::exercise (rating := 2) (name := "hoare_asgn_weakest") (level := Advanced) (optional := true)
`hoare_asgn` 규칙의 사전 조건이 실제로 최약 사전 조건임을 보이세요.

```lean
theorem hoare_asgn_weakest
    (q : Assertion) (x : Ident) (a : Aexp) :
    IsWp ({{ q [x ↦ a] }}) (imp {x := a}) q := by
  solution!
    rw [isWp_def]
    constructor
    · apply hoare_asgn
    · intro p hP
      rw [validHoareTriple_def] at hP
      rw [assertImplies_def]
      intro st hst
      rw [Assertion.subst_apply]
      apply hP
      · apply Com.EvalR.asgn
        rfl
      · exact hst
```
:::::

:::::exercise (rating := 2) (name := "hoare_havoc_weakest") (level := Advanced) (optional := true)
{ref "Hoare"}[Hoare] 장의 `himp_hoare` 연습문제에서 여러분이 작성한 `havoc_pre` 함수가 최약 사전 조건을 돌려준다는 것을 보이세요.

```lean
namespace HimpHoare2
open HimpHoare

theorem validHoareTriple_def' {P : Assertion} {c : HimpHoare.Com}
    {Q : Assertion} :
    HimpHoare.ValidHoareTriple P c Q ↔ ∀ {st st' : State},
      (st =[ c ]=> st') →
      P st →
      Q st' := by
  exact HimpHoare.validHoareTriple_def

theorem hoare_havoc_weakest (p q : Assertion) (x : Ident)
    (h : ValidHoareTriple p (Com.havoc x) q) :
    p ↠ havoc_pre x q := by
  solution!
    rw [validHoareTriple_def'] at h
    rw [assertImplies_def]
    intro st hp
    rw [havoc_pre]
    intro n
    simp only [Assertion.subst_apply, Aexp.eval_num]
    apply h
    · constructor
    · exact hp

end HimpHoare2
```
:::::

::::::

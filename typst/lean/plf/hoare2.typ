// Hoare2: 호어 논리, 2부: 이 판의 몫. 본문은 /common/plf/hoare2.typ에 있고, 이 파일은 이 판의 레이블(ids),
// 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/plf/hoare2.typ": hoare2
#show: chapter

#let ids = (
  "Hoare2": <plf-Hoare2>,
  "장식된 프로그램": <plf-Hoare2--1>,
  "예제: 교환": <plf-Hoare2--1-1>,
  "예제: 단순한 조건문": <plf-Hoare2--1-2>,
  "예제: 0으로 줄이기": <plf-Hoare2--1-3>,
  "예제: 나눗셈": <plf-Hoare2--1-4>,
  "장식된 프로그램에서 형식적 증명으로": <plf-Hoare2--1-5>,
  "형식적인 장식된 프로그램": <plf-Hoare2--2>,
  "구문": <plf-Hoare2--2-1>,
  "더 많은 자동화": <plf-Hoare2--2-3>,
  "루프 불변식 찾기": <plf-Hoare2--3>,
  "예제: 느린 뺄셈": <plf-Hoare2--3-1>,
  "연습문제: 느린 대입": <plf-Hoare2--3-2>,
  "예제: 홀짝성": <plf-Hoare2--3-3>,
  "예제: 제곱근 구하기": <plf-Hoare2--3-4>,
  "예제: 제곱": <plf-Hoare2--3-5>,
  "연습문제: 팩토리얼": <plf-Hoare2--3-6>,
  "연습문제: 최솟값": <plf-Hoare2--3-7>,
  "연습문제: 두 개의 루프": <plf-Hoare2--3-8>,
  "연습문제: 거듭제곱 급수": <plf-Hoare2--3-9>,
  "Hoare": <plf-Hoare>,
)

#let tokens = (
  "X - Y": (body: [`X - Y`], batchim: false),
  "Y - X": (body: [`Y - X`], batchim: false),
  "->>": (body: [`↠`], batchim: false),
  "n × Y + X = m ∧ X < n": (body: [`n * Y + X = m ∧ X < n`], batchim: true),
  "n × Y + X = m": (body: [`n * Y + X = m`], batchim: true),
  "valid_hoare_triple": [`ValidHoareTriple`],
  "verification_conditions": (body: [`DCom.VerificationConditions`], batchim: false),
  "verify_assertion": [`verify_assertion`],
  "FILL_IN_HERE": (body: [`sorry`], batchim: false),
  "True ∧ X = 0": [`True ∧ X = 0`],
  "Y = n - m": (body: [`Y = n - m`], batchim: true),
  "Y = X = m = 0": (body: [`Y = X = m = 0`], batchim: true),
  "n = 1": (body: [`n = 1`], batchim: true),
  "X = m ∧ Y = n": (body: [`X = m ∧ Y = n`], batchim: true),
  "n = n - m": [`n = n - m`],
  "m = n = 1": [`m = n = 1`],
  "n - m - 1 = n - m": (body: [`n - m - 1 = n - m`], batchim: true),
  "m = 0": [`m = 0`],
  "X = 2": (body: [`X = 2`], batchim: true),
  "Y = 5": [`Y = 5`],
  "X = 1": (body: [`X = 1`], batchim: true),
  "Y = 4": (body: [`Y = 4`], batchim: false),
  "X = 0": (body: [`X = 0`], batchim: true),
  "Y = 3": (body: [`Y = 3`], batchim: true),
  "Y = n": (body: [`Y = n`], batchim: true),
  "X = m": (body: [`X = m`], batchim: true),
  "n - m": [`n - m`],
  "Y - X = n - m": (body: [`Y - X = n - m`], batchim: true),
  "X ≠ 0": (body: [`X ≠ 0`], batchim: true),
  "Y - X = (Y - 1) - (X - 1)": [`Y - X = (Y - 1) - (X - 1)`],
  "m = parity m": (body: [`m = parity m`], batchim: true),
  "parity X = parity m": (body: [`parity X = parity m`], batchim: true),
  "X < 2": (body: [`X < 2`], batchim: true),
  "parity X = X": (body: [`parity X = X`], batchim: false),
  "2 ≤ X": (body: [`2 ≤ X`], batchim: true),
  "parity X = parity (X-2)": (body: [`parity X = parity (X-2)`], batchim: false),
  "X=m ∧ Z×Z ≤ m": (body: [`X=m ∧ Z*Z ≤ m`], batchim: true),
  "Z = m × m ∧ X = m": (body: [`Z = m*m ∧ X = m`], batchim: true),
  "Z = m×m": (body: [`Z = m*m`], batchim: true),
  "m×m": [`m*m`],
  "Z = m": [`Z = m`],
  "Z = 2*m": [`Z = 2*m`],
  "Z = Y×m ∧ X = m": (body: [`Z = Y*m ∧ X = m`], batchim: true),
  "Z = Y×m": (body: [`Z = Y*m`], batchim: true),
  "m - Y": [`m - Y`],
  "factorial_dec": (body: [`factorialDec`], batchim: true),
  "1 + 2 + 2^2 + ... + 2^m = 2^(m+1) - 1": (body: [`1 + 2 + 2^2 + ... + 2^m = 2^(m+1) - 1`], batchim: true),
  "fib n": [`fib n`],
  "Y ≤ 4": (body: [`Y ≤ 4`], batchim: false),
  "X ≤ 5": [`X ≤ 5`],
  "X := Y + 1": [`X := Y + 1`],
  "P": (body: [`p`], batchim: false),
  "Q": [`q`],
  "{{P}} c {{Q}}": (body: [`{{p}} c {{q}}`], batchim: true),
  "{{P'}} c {{Q}}": (body: [`{{p'}} c {{q}}`], batchim: true),
  "P' ->> P": (body: [`p' ↠ p`], batchim: true),
  "Y < 5, Y ≤ 2 × 2": [`Y < 5`, `Y ≤ 2 * 2`],
  "P'": (body: [`p'`], batchim: false),
  "P <<->> P'": [`p ↞↠ p'`],
)

#let parts = (
  // Hoare2
  "intuition_solver": [
#link(<plf-Hoare>)[Hoare] 장에서는 호어 논리의 증명 규칙을 정의하고 그 규칙들이 건전함을 증명했습니다. 이 장에서는 그 규칙들을 실제로 활용합니다. _장식된 프로그램_이라고 부르는 비형식적인 증명 스케치를 형식화하여 Imp 프로그램을 검증하는 것입니다.

이런 증명에는 _명세_, 즉 프로그램이 무엇을 해야 하는지를 설명하는 사전 조건과 사후 조건이 필요합니다. 명세를 직접 적어 보며 감을 익혀 봅시다.

#quiz[
다음 프로그램에 대한 호어 삼중쌍 명세를 적어 보세요.

#display(centered: true, ```
X := 2;
Y := X + X
```)

#solution[
#display(centered: true, ```
{{True}} c {{X = 2 ∧ Y = 4}}
```)
]
]

#quiz[
다음 프로그램에 대한 (쓸모 있는) 명세를 적어 보세요.

#display(centered: true, ```
X := X + 1;
Y := X + 1
```)

#solution[
#display(centered: true, ```
∀ m, {{ X=m }} c {{ X = m+1 ∧ Y = m+2 }}
```)

이 명세는 `{{ True }} c {{ Y > X }}`보다 더 흥미롭습니다.
]
]

#quiz[
다음 프로그램에 대한 (쓸모 있는) 명세를 적어 보세요.

#display(centered: true, ```
if X ≤ Y then
  skip
else
  Z := X;
  X := Y;
  Y := Z
end
```)

#solution[
가장 먼저 떠오르는 명세는 `{{True}} c {{X≤Y}}`이지만, 이 명세는 최종 값이 초깃값 그대로이거나 서로 맞바뀐 값이라는 사실을 놓칩니다. 그러니 매개변수를 쓰는 명세가 더 나아 보입니다. 사후 조건에서 `Z`에 대해서도 무언가를 말해야 하는지 하는 문제도 있습니다.
]
]

#quiz[
다음 프로그램에 대한 (쓸모 있는) 명세를 적어 보세요.

#display(centered: true, ```
X := m;
Y := X + X
```)

#solution[
#display(centered: true, ```
{{True}} c {{X = m ∧ Y = 2 * m}}
```)
]
]

#quiz[
다음 프로그램에 대한 (쓸모 있는) 명세를 적어 보세요.

#display(centered: true, ```
X := m;
Z := 0;
while X ≠ 0 do
  X := X - 2;
  Z := Z + 1
end
```)

#solution[
#display(centered: true, ```
{{True}} c {{X = 0 ∧ Z = (m + 1) / 2}}
```)

여기서 `/`는 자연수 나눗셈입니다. 루프는 한 바퀴 돌 때마다 `X`에서 2를 빼므로, `m`이 짝수이든 홀수이든 `⌈m / 2⌉`번 실행됩니다. 홀수일 때는 마지막에 남은 `1`이 음수가 되는 대신 `0`이 되는데, 뺄셈의 결과가 0 아래로 내려가지 않고 0에서 잘리기 때문입니다.
]
]
],
  // 장식된 프로그램
  "장식된 프로그램 1": [
호어 논리의 아름다움은 _구문 지향적(syntax directed)_이라는 데 있습니다. 즉, 증명의 구조가 프로그램의 구조를 정확히 따라갑니다.

프로그램의 각 명령에 적절한 단언을 붙여 프로그램을 "장식"하면, 저수준의 계산 세부 사항은 생략한 채 호어 논리 증명의 핵심 아이디어를 기록할 수 있습니다.

이렇게 만든 _장식된 프로그램_은 자기 자신이 올바르다는 논증을 그 안에 담고 있습니다.

예를 들어 다음 프로그램을 생각해 봅시다.

#display(```
X := m;
Z := p;
while X ≠ 0 do
  Z := Z - 1;
  X := X - 1
end
```)

이 프로그램에 대한 명세 하나를 호어 삼중쌍 형태로 적어 보면 다음과 같습니다.

#display(```
{{ True }}
X := m;
Z := p;
while X ≠ 0 do
  Z := Z - 1;
  X := X - 1
end
{{ Z = p - m }}
```)

(_매개변수_ `m`과 `p`에 유의하세요. 이들은 고정되어 있지만 임의인 수를 나타냅니다. 형식적으로는 그저 `Nat` 타입의 Lean 변수입니다.)

다음은 이 명세의 증명을 담고 있는, 이 프로그램의 장식된 버전입니다.

#display(```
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
```)

구체적으로 말하면, 장식된 프로그램은 프로그램 텍스트 사이사이에 단언(때로는 ↠로 구분된 여러 개의 단언)을 끼워 넣은 것입니다.

장식된 프로그램은 호어 논리 증명을 간결하게 표현한 것으로 볼 수 있습니다. 각 명령을 둘러싼 단언들은 프로그램의 그 부분에 대해 호어 논리 규칙 중 하나를 써서 증명해야 할 호어 삼중쌍을 지정하고, 프로그램 자체의 구조는 이 개별 단계들을 어떻게 조립해 프로그램 전체에 대한 증명을 만드는지 보여 줍니다.

우리의 목표는 이런 장식된 프로그램을 "거의 자동으로" 검증하는 것입니다. 하지만 무언가를 검증하려면 먼저 주어진 명세에 대한 증명을 _찾을_ 수 있어야 하고, 그러려면 알맞은 단언을 찾아내야 합니다. 이 일은 루프 불변식을 찾는 것만 빼면 거의 기계적으로 할 수 있습니다. 이 절의 나머지 부분에서는 루프가 없거나 루프 불변식이 단순한 짧은 프로그램 몇 개를 가지고 장식을 만드는 방법을 자세히 설명합니다. 더 흥미로운 루프 불변식을 찾는 문제는 이 장의 뒷부분에서 다시 다룹니다.
],
  // 예제: 교환
  "예제: 교환 1": [
#display(```
X := X + Y;
Y := X - Y;
X := X - Y
```)
],
  "예제: 교환 2": [
#display(```
(1)    {{ X = m ∧ Y = n }} ↠
(2)    {{ (X + Y) - ((X + Y) - Y) = n ∧ (X + Y) - Y = m }}
         X := X + Y
(3)                     {{ X - (X - Y) = n ∧ X - Y = m }};
         Y := X - Y
(4)                     {{ X - Y = n ∧ Y = m }};
         X := X - Y
(5)    {{ X = n ∧ Y = m }}
```)
],
  // 예제: 단순한 조건문
  "예제: 단순한 조건문 1": [
#display(```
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
```)
],
  "예제: 단순한 조건문 2": [
- 마지막으로 (2)가 (3)을 함의하고 (5)가 (6)을 함의함을 검증합니다. 두 함의 모두 조건식에서 얻은 `X`와 `Y`의 대소 관계에 결정적으로 의존합니다. 예를 들어 `X ≤ Y`임을 알면, `Y`에서 `X`를 뺀 뒤 다시 `X`를 더했을 때 (3)의 첫 번째 논리합 항이 요구하는 대로 `Y`가 나온다는 것이 보장됩니다. 마찬가지로 `¬ (X ≤ Y)`임을 알면, `X`에서 `Y`를 뺀 뒤 다시 `Y`를 더했을 때 (6)의 두 번째 논리합 항이 요구하는 대로 `X`가 나온다는 것이 보장됩니다. 임의의 자연수 `n`과 `m`에 대해 `n - m + m = n`이 성립하지는 _않는다는_ 점에 유의하세요(예를 들어 \[3 - 5 + 5 = 5\]입니다).
],
  "예제: 단순한 조건문 3": none,
  "연습문제 if_minus_plus_reloaded": body => exercise(stars: 2, name: "if_minus_plus_reloaded", optional: true, manual: true, body),
  "예제: 단순한 조건문 4": [
#display(```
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
```)
],
  "예제: 단순한 조건문 5": none,
  // 예제: 0으로 줄이기
  "예제: 0으로 줄이기 1": [
#display(```
(1)    {{ True }}
         while X ≠ 0 do
(2)                  {{ True ∧ X ≠ 0 }} ↠
(3)                  {{ True }}
           X := X - 1
(4)                  {{ True }}
         end
(5)    {{ True ∧ ¬(X ≠ 0) }} ↠
(6)    {{ X = 0 }}
```)
],
  // 예제: 나눗셈
  "예제: 나눗셈 1": [
#display(```
X := m;
Y := 0;
while n ≤ X do
  X := X - n;
  Y := Y + 1
end;
```)
],
  "예제: 나눗셈 2": [
#display(```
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
```)
],
  "예제: 나눗셈 3": [
- (1) ↠ (2): 대수적으로 자명합니다.
- (5) ↠ (6): `n ≤ X`이므로 (6)의 뺄셈이 0으로 잘리지 않는다는 것이 보장됩니다. 따라서 (6)을 `n * Y + n + X - n`으로 고쳐 쓰고 `n`들을 소거할 수 있으며, 그 결과는 (5)의 왼쪽 논리곱 항이 됩니다.
- (9) ↠ (10): `¬ (n ≤ X)`이면 `X < n`입니다. 고등학교 대수로 바로 알 수 있습니다.
  이로써 타당한 장식된 프로그램을 얻었습니다.
],
  // 장식된 프로그램에서 형식적 증명으로
  "reduce_to_zero": [
#hidden-code(```lean
open scoped Com MyGetElem Assertion HasTriple HasEval
```)
```lean
def reduceToZero : Com :=
  imp {
    while (X ≠ 0) {
      X := X - 1
    }
  }
```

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

#link(<plf-Hoare>)[Hoare] 장에서 우리는 단언이 관련된 증명을 자동화하기 위해 `assertion_auto`라는 이름의 택틱들을 도입했습니다.

다음 선언은 이 장의 나머지 부분에서 단언을 증명할 때 도움이 될 좀 더 정교한 택틱을 도입합니다. 세부 사항을 이해할 필요는 없지만 간단히 말하면, 이 택틱은 쓸 수 있는 가설들을 도입하고, 단언과 맵과 산술식을 단순화한 다음, 선형 산술 목표를 `lia`에게 풀게 합니다. `verify_assertion`이 할 일을 마친 뒤 남는 것은 증명의 "흥미로운 부분"뿐이어야 합니다(운이 좋다면 아무것도 남지 않을 수도 있습니다!).

```lean
macro "verify_assertion" : tactic =>
  `(tactic| assertion_auto)
```
],
  "reduce_to_zero_correct'''": ```lean
theorem reduce_to_zero_correct''' :
    {{ True }} reduceToZero {{ X = 0 }} := by
  apply hoare_consequence_post
  apply hoare_while
  all_goals verify_assertion
```,
  // 구문
  "dcom": ```lean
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
```,
  "구문 1": [
#display(```
{{p}} ({{p}} skip {{p}}) ; ({{p}} skip {{p}}) {{p}}
```)
],
  "구문 2": [
*건너뛰기* 명령 `skip`은 사후 조건으로만 장식합니다.

#display(```
skip {{ q }}
```)

사전 조건은 다른 누군가가 제공해 줄 것입니다. 다른 구문 형태에도 같은 가정을 적용합니다. 즉, 각 장식된 명령은 자신의 사후 조건을 스스로 지니고 있지만, 사전 조건은 자신이 사용되는 문맥에서 받아 온다고 가정합니다.

*순차* `d₁ ; d₂`에는 추가 장식이 필요 없습니다. 왜 그럴까요? `d₂` 안에 사후 조건이 있을 것이고, 그것이 `d₁;d₂`의 사후 조건 역할도 하기 때문입니다. 마찬가지로 `d₁` 안에도 사후 조건이 있을 것이고, 그것은 `d₂`의 _사전 조건_ 역할도 합니다.

*대입* `X := a`는 사후 조건으로만 장식합니다.

#display(```
X := a {{ q }}
```)

*조건문* `if b then d₁ else d₂`는 문 전체에 대한 사후 조건과 함께 각 분기에 대한 사전 조건으로 장식합니다.

#display(```
if b then {{ p₁ }} d₁ else {{ p₂ }} d₂ end {{ q }}
```)

*루프* `while (b) {d}`는 최종 사후 조건과 함께 본문에 대한 사전 조건으로 장식합니다.

#display(```
while (b) {{ p }} { d } {{ q }}
```)

`d` 안에 포함된 사후 조건이 루프 불변식 역할을 합니다.

*함의* `↠`는 사전 조건에 대한 장식으로 추가할 수도 있고\...

#display(```
↠ {{ p }} d
```)

\...사후 조건에 대한 장식으로 추가할 수도 있습니다.

#display(```
d ↠ {{ q }}
```)

앞의 것은 문맥이 다른 사전 조건을 제공해 주기를 기다리고, 뒤의 것은 `d`에 이미 포함된 사후 조건에 의존합니다.
],
  "DCom": [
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

#details(summary: [표기법 구현: 장식된 명령])[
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
]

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

이 표기법 뒤에 있는 완전히 정교화된 항을 살펴보려면 `#check`나 `#print` 명령 앞에 `set_option pp.all true in`을 붙이면 됩니다.
],
  "decorated": [
```lean
structure Decorated where
  pre : Assertion
  body : DCom
```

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
],
  "erase": [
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

여담: `DCom.erase` 함수에서는 패턴 매칭에 `dcom { ... }` 구문을 쓰지 않습니다. `dcom` 구문이 `elab_rules`로 구현되어 있기 때문입니다. 이 방식은 패턴을 확장할 방법을 제공하지 않는 대신, `imp` 구문을 구현할 때 쓴 `macro_rules`보다 더 도움이 되는 오류 메시지를 내 줍니다. 정의 안에서는 생성자를 직접 쓰거나 장식된 명령 표기법을 쓸 수 있습니다.
],
  "precondition_from": [
```lean
@[simp]
def Decorated.precondition (dec : Decorated) : Assertion :=
  dec.pre
```

여기에 붙인 `@[simp]` 표시를 눈여겨보세요.

이 표시는 Lean에게 등식 보조정리를 하나 생성해서 `simp` 집합에 추가하라고 지시합니다. 이 보조정리는 #link(<plf-Hoare>)[Hoare] 장의 `validHoareTriple_def`나 `Assertion.subst_apply`처럼 지금까지 손으로 써 온 특성화 보조정리와 같은 꼴입니다. 추가된 등식은 출력해서 확인할 수 있습니다.

```lean
#print equations Decorated.precondition
```

#output(severity: "information", ```
equations:
@[backward_defeq] theorem Decorated.precondition.eq_1 : ∀ (dec : Decorated), dec.precondition = dec.pre
```)

다음 정의들에도 `@[simp]`를 붙이겠습니다.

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

```lean
example : decWhile.precondition = {{ True }} := by
  funext st
  rfl

example : decWhile.postcondition = {{ X = 0 }} := by
  funext st
  rfl
```

=== 검증 조건 추출 <plf-Hoare2--2-2>

장식된 프로그램이 무엇인지 정의했으니, 이제 어떤 장식된 프로그램이 _올바르다_는 것이 무슨 뜻인지를 타당한 호어 삼중쌍으로 표현할 수 있습니다.

```lean
def Decorated.OuterTripleValid (dec : Decorated) : Prop :=
  ValidHoareTriple dec.precondition dec.erase
    dec.postcondition
```

예를 들어, `decWhile`에 대해 이 정의를 펼치면 다음과 같습니다.

```lean
example : decWhile.OuterTripleValid =
    {{ True }}
      while (X ≠ 0) {
        X := X - 1
      }
    {{ X = 0 }} := by
  rfl
```
],
  "구문 3": [
함수 `DCom.VerificationConditions`는 장식된 명령 `d`와 사전 조건 `p`를 받아 하나의 _명제_를 돌려줍니다. 이 명제가 증명될 수 있다면, 다음 삼중쌍은

#display(```
{{p}} d.erase {{d.postcondition}}
```)

타당합니다.
],
  "구문 4": [
- 각 명령 형태에 대한 국소 일관성(local consistency) 검사, 그리고
],
  "구문 5": [
==== 국소 일관성 <plf-Hoare2--2-2-1>

*건너뛰기* 명령 `skip {{q}}`는 `p ↠ q`이면 사전 조건 `p`에 대해 국소적으로 일관됩니다.

`d₁`과 `d₂`의 *순차 합성*은 다음이 성립하면 `p`에 대해 국소적으로 일관됩니다.

1. `d₁`이 `p`에 대해 국소적으로 일관됩니다.
2. `d₂`가 `d₁`의 사후 조건에 대해 국소적으로 일관됩니다.

*대입* `X := a {{q}}`는 `p ↠ q [X ↦ a]`이면 사전 조건 `p`에 대해 국소적으로 일관됩니다.

*조건문* `if b then {{p₁}} d₁ else {{p₂}} d₂ end {{q}}`는 다음이 성립하면 사전 조건 `p`에 대해 국소적으로 일관됩니다.

1. `p ∧ b ↠ p₁`
2. `p ∧ ¬ b ↠ p₂`
3. `d₁`이 `p₁`에 대해 국소적으로 일관됩니다.
4. `d₂`가 `p₂`에 대해 국소적으로 일관됩니다.
5. `d₁.postcondition ↠ q`
6. `d₂.postcondition ↠ q`

*루프* `while (b) {{{q}} d} {{r}}`는 다음이 성립하면 사전 조건 `p`에 대해 국소적으로 일관됩니다.

1. `p ↠ d.postcondition`
2. `d.postcondition ∧ b ↠ q`
3. `d.postcondition ∧ ¬ b ↠ r`
4. `d`가 `q`에 대해 국소적으로 일관됩니다.

*맨 앞에 단언*이 추가로 붙은 명령 `↠ {{q}} d`는 다음이 성립하면 사전 조건 `p`에 대해 국소적으로 일관됩니다.

1. `p ↠ q`
2. `d`가 `q`에 대해 국소적으로 일관됩니다.

*맨 끝에 단언*이 추가로 붙은 명령 `d ↠ {{q}}`는 다음이 성립하면 사전 조건 `p`에 대해 국소적으로 일관됩니다.

1. `d`가 `p`에 대해 국소적으로 일관됩니다.
2. `d.postcondition ↠ q`

==== 검증 조건 생성 <plf-Hoare2--2-2-2>
],
  "verification_conditions": ```lean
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
```,
  "verification_correct": ```lean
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
```,
  "verification_conditions_from": ```lean
@[simp]
def Decorated.VerificationConditions
    (dec : Decorated) : Prop :=
  dec.body.VerificationConditions dec.pre
```,
  "verification_conditions_correct": ```lean
theorem verification_conditions_correct (dec : Decorated)
    (hvc : dec.VerificationConditions) :
    dec.OuterTripleValid := by
  exact verification_correct dec.body dec.pre hvc
```,
  // 더 많은 자동화
  "더 많은 자동화 1": code-role("error")[```lean
example : decWhile.VerificationConditions := by
  rw [Decorated.VerificationConditions, decWhile]
  simp only [DCom.VerificationConditions,
    DCom.postcondition]
```],
  "vc_dec_while": [
```lean
example : decWhile.VerificationConditions := by
  simp only [decWhile]
  verify_assertion
```

검증의 전체 과정을 자동화하기 위해 또 다른 택틱 `verify`를 만듭니다. 이 택틱은 `verification_conditions_correct`를 사용해 검증 조건을 추출하고, `verify_assertion`의 논리를 사용해 할 수 있는 만큼 검증합니다.

과정을 조금 더 매끄럽게 하려고, 이 논리에 다음에 정의할 저수준 단순화 보조정리 네 개를 보탭니다. 특히 이 보조정리들은 조건문의 조건과 루프 조건에서 생겨나는 `Bexp.eval` 등식을, 바탕이 되는 산술식에 대한 부등식으로 바꿔 줍니다. 그러면 `lia`가 이 부등식을 보고 더 단순화할 수 있게 됩니다. 이 보조정리들이 최대한의 효과를 내도록, 택틱은 `Bexp.eval_le`와 `Bexp.eval_gt`를 제외합니다. 이 둘이 `Bexp.eval` 식을 재작성해 버리면 네 단순화 보조정리가 들어맞지 않게 될 수 있기 때문입니다.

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

다음은 `decWhile`이 올바르다는 최종적인 형식적 증명입니다.

```lean
theorem dec_while_correct : decWhile.OuterTripleValid := by
  simp only [decWhile]
  verify
```
],
  "swap_dec": ```lean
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
```,
  "positive_difference_dec": ```lean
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
```,
  "연습문제 if_minus_plus_correct": body => exercise(stars: 2, name: "if_minus_plus_correct", body),
  "ifMinusPlusDec": ```lean
def ifMinusPlusDec : Decorated where
  pre := ({{ True }})
  body := dcom {
    if (X ≤ Y) then
      {{ sorry }}
      ↠ {{ sorry }}
      Z := Y - X {{ sorry }}
    else
      {{ sorry }}
      ↠ {{ sorry }}
      Y := X + Z {{ sorry }}
    end
      {{ Y = X + Z }}
  }

theorem if_minus_plus_correct :
    ifMinusPlusDec.OuterTripleValid := by
  sorry
```,
  "if_minus_plus_dec": [
#exercise(stars: 2, name: "div_mod_outer_triple_valid", optional: true)[
위의 나눗셈 프로그램에 적절한 단언을 채워 넣으세요.

```lean
def divModDec (a b : Nat) : Decorated where
  pre := ({{ True }})
  body := dcom {
    ↠ {{ sorry }}
    X := ~(Aexp.num a) {{ sorry }};
    Y := 0 {{ sorry }};
    while (~(Aexp.num b) ≤ X) do
      {{ sorry }}
      ↠ {{ sorry }}
      X := X - ~(Aexp.num b) {{ sorry }};
      Y := Y + 1 {{ sorry }}
    end
      {{ sorry }}
    ↠ {{ sorry }}
  }

theorem div_mod_outer_triple_valid (a b : Nat) :
    (divModDec a b).OuterTripleValid := by
  sorry
```
]
],
  // 예제: 느린 뺄셈
  "예제: 느린 뺄셈 1": [
#display(```
{{ X = m ∧ Y = n }}
  while X ≠ 0 do
    Y := Y - 1;
    X := X - 1
  end
{{ Y = n - m }}
```)
],
  "예제: 느린 뺄셈 2": [
#display(```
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
```)
],
  "예제: 느린 뺄셈 3": [
#display(```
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
```)
],
  "예제: 느린 뺄셈 4": [
#display(```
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
```)
],
  "예제: 느린 뺄셈 5": [
#display(```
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
```)
],
  "subtract_slowly_dec": ```lean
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
```,
  // 연습문제: 느린 대입
  "slow_assignment_dec": [
#exercise(stars: 2, name: "slow_assignment")[
현재 `X`에 저장된 수를 변수 `Y`에 대입하는 우회적인 방법이 있습니다. `Y`를 `0`에서 시작하고, `X`가 `0`이 될 때까지 감소시키면서 매 단계마다 `Y`를 증가시키는 것입니다. 다음은 이 아이디어를 구현한 프로그램입니다. 장식을 채워 넣고, 장식된 프로그램이 올바르다는 것을 증명하세요. (증명은 아주 간단할 것입니다.)

```lean
def slowAssignmentDec (m : Nat) : Decorated where
  pre := ({{ X = m }})
  body := dcom {
    Y := 0 {{ sorry }};
    (↠ {{ sorry }}
      while (X ≠ 0) do
        {{ sorry }}
        ↠ {{ sorry }}
        X := X - 1 {{ sorry }};
        (↠ {{ sorry }}
          Y := Y + 1 {{ sorry }})
      end
        {{ sorry }}
      ↠ {{ Y = m }})
  }

theorem slow_assignment (m : Nat) :
    (slowAssignmentDec m).OuterTripleValid := by
  sorry
```
]
],
  // 예제: 홀짝성
  "예제: 홀짝성 1": [
#display(```
{{ X = m }}
  while 2 ≤ X do
    X := X - 2
  end
{{ X = parity m }}
```)
],
  "parity": ```lean
def parity : Nat → Nat
  | 0 => 0
  | 1 => 1
  | Nat.succ (Nat.succ n) => parity n
```,
  "예제: 홀짝성 2": [
#display(```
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
```)
],
  "parity_dec": [
#exercise(stars: 3, name: "parity", optional: true)[
위의 비형식적인 장식된 프로그램을 형식적인 것으로 옮기고, 그것이 올바르다는 것을 증명하세요.

힌트: 사실 좋은 증명으로 이어지는 루프 불변식은 여러 가지가 있습니다. 그중 특히 간단한 증명으로 이어지는 것은 `parity X = parity m`입니다. 단언 안에서는 보통의 Lean 함수를 Imp 변수에 직접 적용할 수 있으므로, 이 불변식은 `{{ parity X = parity m }}`로 쓸 수 있습니다.

```lean
def parityDec (m : Nat) : Decorated where
  pre := ({{ X = m }})
  body :=
    let inv : Assertion :=
      sorry
    let guardedInv : Assertion :=
      sorry
    let bodyPre : Assertion :=
      sorry
    let exit : Assertion :=
      sorry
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
  sorry
```
]
],
  // 예제: 제곱근 구하기
  "예제: 제곱근 구하기 1": [
#display(```
{{ X=m }}
  Z := 0;
  while (Z+1)*(Z+1) ≤ X do
    Z := Z+1
  end
{{ Z*Z≤m ∧ m<(Z+1)*(Z+1) }}
```)
],
  "예제: 제곱근 구하기 2": [
#display(```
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
```)
],
  "예제: 제곱근 구하기 3": [
#display(```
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
```)
],
  "sqrt_dec": [
#exercise(stars: 3, name: "sqrt", optional: true)[
위의 비형식적인 장식된 프로그램을 형식적인 것으로 옮기고, 그것이 올바르다는 것을 증명하세요.

힌트: 여기서 루프 불변식은 `Z*Z`가 언제나 X 이하임을 보장해야 합니다.

```lean
def sqrtDec (m : Nat) : Decorated where
  pre := ({{ X = m }})
  body := dcom {
    ↠ {{ sorry }}
    Z := 0 {{ sorry }};
    while ((Z + 1) * (Z + 1) ≤ X) do
      {{ sorry }}
      ↠ {{ sorry }}
      Z := Z + 1 {{ sorry }}
    end
      {{ sorry }}
    ↠ {{ Z * Z ≤ m ∧ m < (Z + 1) * (Z + 1) }}
  }

theorem sqrt_correct (m : Nat) :
    (sqrtDec m).OuterTripleValid := by
  sorry
```
]
],
  // 예제: 제곱
  "예제: 제곱 1": [
#display(```
{{ X = m }}
  Y := 0;
  Z := 0;
  while Y ≠ X  do
    Z := Z + X;
    Y := Y + 1
  end
{{ Z = m*m }}
```)
],
  "예제: 제곱 2": [
#display(```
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
```)
],
  "예제: 제곱 3": [
#display(```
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
```)
],
  "예제: 제곱 4": none,
  // 연습문제: 팩토리얼
  "fact": none,
  "연습문제 factorial_correct": body => exercise(stars: 4, name: "factorial_correct", level: "advanced", body),
  "fact 2": [
`n!`은 `n`의 팩토리얼(즉, `n! = 1*2*...*n`)을 나타낸다는 것을 떠올려 봅시다. Lean에서는 팩토리얼 함수를 다음과 같이 재귀적으로 정의할 수 있습니다.

```lean
def fact : Nat → Nat
  | 0 => 1
  | Nat.succ n => Nat.succ n * fact n

#eval fact 5
```
],
  "연습문제: 팩토리얼 1": [
여러분이 정의한 `factorial`과 `slowAssignmentDec`을 참고하여, 팩토리얼 함수를 구현하는 형식적인 장식된 프로그램 `factorialDec`을 작성하세요. 단언 안에서는 `fact` 같은 보통의 Lean 함수를 Imp 변수에 직접 적용할 수 있습니다.
],
  "factorialDec": [
힌트: 이 두 하위 목표를 증명하기가 지루해진다면, Lean에서 수학 연산을 더 쉽게 다룰 수 있도록 단언을 다시 쓰는 방법을 생각해 보세요. 예를 들어 `1 + ...` 꼴이 `... + 1` 꼴보다 다루기 쉽다는 점을 떠올려 보세요.

```lean
def factorialDec (m : Nat) : Decorated := sorry

theorem fact_sub_one (m : Nat) (h : m ≠ 0) :
    m * fact (m - 1) = fact m := by
  sorry

theorem factorial_correct (m : Nat) :
    (factorialDec m).OuterTripleValid := by
  sorry
```
],
  "factorial_dec": none,
  // 연습문제: 최솟값
  "연습문제: 최솟값 1": none,
  "연습문제 minimum_correct": body => exercise(stars: 3, name: "minimum_correct", level: "advanced", body),
  "minimumDec": [
단언 안에서는 Lean 함수를 바로 적용할 수 있습니다. 예를 들어 `a`와 `b`의 최솟값은 `Nat.min a b`로 쓸 수 있습니다.

```lean
def minimumDec (a b : Nat) : Decorated where
  pre := ({{ True }})
  body := dcom {
    ↠ {{ sorry }}
    X := ~(Aexp.num a) {{
      sorry
    }};
    Y := ~(Aexp.num b) {{
      sorry
    }};
    Z := 0 {{
      sorry
    }};
    while (X ≠ 0 ∧ Y ≠ 0) do
      {{ sorry }}
      ↠ {{ sorry }}
      X := X - 1 {{
        sorry
      }};
      Y := Y - 1 {{
        sorry
      }};
      Z := Z + 1 {{
        sorry
      }}
    end
      {{ sorry }}
    ↠ {{ Z = Nat.min a b }}
  }
```

```lean
theorem minimum_correct (a b : Nat) :
    (minimumDec a b).OuterTripleValid := by
  sorry
```
],
  "minimum_dec": none,
  // 연습문제: 두 개의 루프
  "연습문제: 두 개의 루프 1": none,
  "연습문제 two_loops": body => exercise(stars: 3, name: "two_loops", body),
  "연습문제: 두 개의 루프 2": [
#display(```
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
```)
],
  "twoLoopsDec": ```lean
def twoLoopsDec (a b c : Nat) : Decorated where
  pre := ({{ True }})
  body := dcom {
    ↠ {{ sorry }}
    X := 0 {{ sorry }};
    Y := 0 {{ sorry }};
    Z := ~(Aexp.num c) {{
      sorry
    }};
    (while (X ≠ ~(Aexp.num a)) do
      {{ sorry }}
      ↠ {{ sorry }}
      X := X + 1 {{
        sorry
      }};
      Z := Z + 1 {{ sorry }}
    end
      {{ sorry }}
    ↠ {{ sorry }});
    while (Y ≠ ~(Aexp.num b)) do
      {{ sorry }}
      ↠ {{ sorry }}
      Y := Y + 1 {{ sorry }};
      Z := Z + 1 {{ sorry }}
    end
      {{ sorry }}
    ↠ {{ Z = a + b + c }}
  }

theorem two_loops (a b c : Nat) :
    (twoLoopsDec a b c).OuterTripleValid := by
  sorry
```,
  "two_loops_dec": none,
  // 연습문제: 거듭제곱 급수
  "연습문제: 거듭제곱 급수 1": none,
  "연습문제 dpow2": body => exercise(stars: 4, name: "dpow2", optional: true, body),
  "연습문제: 거듭제곱 급수 2": [
#display(```
X := 0;
Y := 1;
Z := 1;
while X ≠ m do
  Z := 2 * Z;
  Y := Y + Z;
  X := X + 1
end
```)
],
  "pow2": [
```lean
def pow2 : Nat → Nat
  | 0 => 1
  | Nat.succ n => 2 * pow2 n

def dpow2Dec (n : Nat) : Decorated where
  pre := ({{ True }})
  body := dcom {
    ↠ {{ sorry }}
    X := 0 {{
      sorry
    }};
    Y := 1 {{
      sorry
    }};
    Z := 1 {{
      sorry
    }};
    while (X ≠ ~(Aexp.num n)) do
      {{ sorry }}
      ↠ {{ sorry }}
      Z := 2 * Z {{
        sorry
      }};
      Y := Y + Z {{
        sorry
      }};
      X := X + 1 {{
        sorry
      }}
    end
      {{ sorry }}
    ↠ {{ Y = pow2 (n + 1) - 1 }}
  }
```

유용할 만한 보조정리 몇 개입니다\...

```lean
theorem pow2_add_one (n : Nat) :
    pow2 (n + 1) = pow2 n + pow2 n := by
  simp only [pow2]
  lia

theorem one_le_pow2 (n : Nat) : 1 ≤ pow2 n := by
  induction n with
  | zero => exact Nat.le.refl
  | succ n ih =>
    simp only [pow2]
    lia
```

주요 정확성 정리입니다.

```lean
theorem dpow2_down_correct (n : Nat) :
    (dpow2Dec n).OuterTripleValid := by
  sorry
```
],
  "dpow2_down_correct": none,
  "연습문제 fib_eqn": body => exercise(stars: 2, name: "fib_eqn", level: "advanced", optional: true, body),
  "fib": [
피보나치 함수는 다음 등식들로 특징지어집니다.

#display(```
fib 0 = 1
fib 1 = 1
fib (n + 2) = fib (n + 1) + fib n
```)

이 점화식은 Lean에서 다음과 같이 구조적 재귀로 정의할 수 있습니다.

```lean
def fib : Nat → Nat
  | 0 => 1
  | Nat.succ 0 => 1
  | Nat.succ (Nat.succ n) => fib (Nat.succ n) + fib n
```
],
  "fib_eqn": ```lean
theorem fib_eqn (n : Nat) (h : n > 0) :
    fib n + fib (Nat.pred n) = fib (1 + n) := by
  sorry
```,
  "fib_eqn 2": none,
  "연습문제 fib": body => exercise(stars: 4, name: "fib", level: "advanced", optional: true, body),
  "연습문제: 거듭제곱 급수 3": [
#display(```
X := 1;
Y := 1;
Z := 1;
while X ≠ 1 + n do
  T := Z;
  Z := Z + Y;
  Y := T;
  X := 1 + X
end
```)
],
  "T": [
#display(```
{{ True }} dfib {{ Y = fib n }}
```)

단언 안에서는 보통의 Lean 함수 적용을 그대로 쓸 수 있습니다. 모든 것이 잘 된다면 증명은 아주 짧을 것입니다.

```lean
def T : Ident := "T"

def dfib (n : Nat) : Decorated where
  pre := ({{ True }})
  body :=
    let init : Assertion :=
      sorry
    let afterX : Assertion :=
      sorry
    let afterY : Assertion :=
      sorry
    let inv : Assertion :=
      sorry
    let guardedInv : Assertion :=
      sorry
    let bodyPre : Assertion :=
      sorry
    let afterT : Assertion :=
      sorry
    let afterZ : Assertion :=
      sorry
    let afterYBody : Assertion :=
      sorry
    let exit : Assertion :=
      sorry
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
  sorry
```
],
  "dfib": [
#exercise(stars: 5, name: "improve_dcom", level: "advanced", optional: true)[
위에서 정의한 형식적인 장식된 프로그램은 앞에서 정의한 비형식적인 것과 최대한 비슷해 보이도록 만든 것입니다. 이 요구 사항을 버린다면, 최종 사후 조건과 루프 불변식만 명시적으로 제공하도록 하고 나머지 주석은 거의 모두 없앨 수 있습니다. 이렇게 해 보세요. 즉, 주석을 가능한 한 적게 쓰는 새로운 버전의 `DCom`을 정의하고, `verification_correct` 정리에 이르는 나머지 형식적 전개를 그에 맞게 고치세요.

```lean
namespace SparseAnnotations
```

```lean
end SparseAnnotations
```
]

== 최약 사전 조건 <plf-Hoare2--4>
],
  "연습문제: 거듭제곱 급수 4": [
#display(```
{{ False }}  X := Y + 1  {{ X ≤ 5 }}
```)

는 그다지 흥미롭지 _않습니다_. 완벽하게 타당하기는 하지만 쓸모 있는 정보를 하나도 알려 주지 않습니다. 이 사전 조건을 만족하는 상태는 하나도 없으므로, 이 삼중쌍은 명령 `X := Y + 1`을 사용해 사후 조건 `X ≤ 5`를 달성할 수 있는 상황을 전혀 기술하지 않습니다.

이와 달리

#display(```
{{ Y ≤ 4 ∧ Z = 0 }}  X := Y + 1 {{ X ≤ 5 }}
```)

는 쓸모 있는 사전 조건을 가지고 있습니다. 이 삼중쌍은 어떻게든 `Y ≤ 4 ∧ Z = 0`임을 아는 상황을 만들 수 있다면, 이 명령을 실행해 사후 조건을 만족하는 상태를 얻을 수 있다는 것을 알려 줍니다. 하지만 이 사전 조건이 가장 쓸모 있는 것은 아닙니다. 사전 조건의 `Z = 0` 부분은 사실 사후 조건 `X ≤ 5`와 아무 관련이 없기 때문입니다.
],
  "연습문제: 거듭제곱 급수 5": [
#display(```
{{ Y ≤ 4 }}  X := Y + 1  {{ X ≤ 5 }}
```)
],
  "is_wp": [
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

#quiz[
다음 각 명령에서, 주어진 사후 조건에 대한 최약 사전 조건은 무엇일까요?

1. `{{ ? }}  skip  {{ X = 5 }}`
2. `{{ ? }}  X := Y + Z  {{ X = 5 }}`
3. `{{ ? }}  X := Y  {{ X = Y }}`
4.
  #display(```
  {{ ? }}
  if X = 0 then Y := Z + 1 else Y := W + 2 end
  {{ Y = 5 }}
  ```)
5. `{{ ? }}  X := 5  {{ X = 0 }}`
6.
  #display(```
  {{ ? }}
  while (true) {X := 0}
  {{ X = 0 }}
  ```)

#solution[
1. `X = 5`
2. `Y + Z = 5`
3. `True`
4. `(X = 0 ∧ Z = 4) ∨ (X ≠ 0 ∧ W = 3)`
5. `False`
6. `True`
]
]
],
  "연습문제 is_wp": body => exercise(stars: 3, name: "is_wp", level: "advanced", optional: true, body),
  "is_wp_example": ```lean
theorem is_wp_example :
    IsWp ({{ Y ≤ 4 }}) (imp {X := Y + 1})
      ({{ X ≤ 5 }}) := by
  sorry
```,
  "hoare_asgn_weakest": [
#exercise(stars: 2, name: "hoare_asgn_weakest", level: "advanced", optional: true)[
`hoare_asgn` 규칙의 사전 조건이 실제로 최약 사전 조건임을 보이세요.

```lean
theorem hoare_asgn_weakest
    (q : Assertion) (x : Ident) (a : Aexp) :
    IsWp ({{ q [x ↦ a] }}) (imp {x := a}) q := by
  sorry
```
]
],
  "연습문제 hoare_havoc_weakest": body => exercise(stars: 2, name: "hoare_havoc_weakest", level: "advanced", optional: true, body),
  "validHoareTriple_def'": ```lean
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
  sorry

end HimpHoare2
```,
  "hoare_havoc_weakest": none,
)

#hoare2(..side(ids, parts, tokens: tokens))

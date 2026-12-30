#import "/lib/sf.typ": *
#show: chapter

= Induction: 귀납법에 의한 증명 <lf-Induction>

이 장에서는 전산학과 수학에서 가장 기본적인 추론 도구 가운데 하나인 _귀납법에 의한 증명_을 Lean에서 어떻게 하는지 보여 줍니다.

== 분할 컴파일 <lf-Induction--1>

이 장을 시작하기 전에 먼저 이전 장의 정의를 모두 가져와야 합니다.

```
import LF.Basics
```

이 `import`가 동작하려면 Lean이 이전 장(`Basics.lean`)을 컴파일한 결과물을 찾을 수 있어야 합니다. `Basics.olean`이라고 부르는 이 컴파일 결과물은 `.java` 소스 파일을 컴파일해서 얻는 `.class` 파일이나 `.c` 파일을 컴파일해서 얻는 `.o` 파일에 해당합니다.

Lean의 빌드 시스템인 Lake를 쓸 때는 `lakefile.toml` 파일에 의존 관계와 빌드 설정을 적습니다. `lake build`를 실행하면 필요한 파일을 모두 올바른 순서로 컴파일합니다.

VS Code에서 Lean 4 확장을 쓰고 있다면 컴파일은 백그라운드에서 자동으로 이루어집니다. 파일을 열면 확장이 그 파일이 의존하는 파일들을 필요에 따라 컴파일합니다.

문제 해결:

- 가져올 모듈을 찾을 수 없다는 오류가 나온다면, 터미널에서 프로젝트 최상위 디렉터리로 가서 `lake build`를 적어도 한 번은 실행했는지 확인하세요.

- `Basics.lean`을 고치면 VS Code가 저장할 때 자동으로 다시 컴파일합니다. 이 파일을 다시 열거나 재컴파일이 끝날 때까지 기다려야 할 수도 있습니다.

- 소스와 맞지 않는 것 같은 오류가 나온다면, `lake clean`에 이어 `lake build`를 실행해서 모든 것을 처음부터 다시 컴파일해 보세요.

  (VS Code의 Lean 4 확장을 쓰고 있다면, InfoView의 `Restart File` 버튼으로 현재 파일에 대해 확장을 다시 시작할 수도 있습니다. 의존 관계 트리에서 위쪽에 있는 파일을 고쳤다면 확장이 이렇게 하라고 알려 줄 것입니다.)

== 복습 <lf-Induction--2>

이 장의 정의와 정리를 앞 장에서 직접 만든 자연수 관련 정의들과 한데 묶고, 그 이름이 표준 라이브러리의 이름과 겹치지 않도록 이전 장의 네임스페이스를 다시 엽니다.

이제 퀴즈 몇 개와 연습문제 하나로 #link(<lf-Basics>)[Basics] 장에서 배운 내용을 복습해 봅시다.

```lean
namespace NatPlayground.Nat
```

#quiz[
`||` 표기법이 붙어 있고 `@[irreducible]`로 표시되어 있지 _않은_ `or`의 정의를 떠올려 봅시다.

#display(```
def or (b1 : Bool) (b2 : Bool) : Bool :=
  match b1 with
  | true => true
  | false => b2
```)

다음 정리를 증명하려면 `rfl` 말고 어떤 택틱이 필요할까요?

#display(```
theorem review₁ : (true || false) = true
```)

(A) 필요 없음

(B) `rewrite`

(C) `cases`

(D) `rewrite`와 `cases` 둘 다

(E) 지금까지 본 택틱으로는 증명할 수 없음

#solution[
#code-role("unsaved")[```lean
theorem review₁ : (true || false) = true := by rfl
```]
]
]

#quiz[
다음 정리는 어떨까요?

#display(```
theorem review₂ (b : Bool) : (true || b) = true
```)

`rfl` 말고 어떤 택틱이 필요할까요?

(A) 필요 없음

(B) `rewrite`

(C) `cases`

(D) `rewrite`와 `cases` 둘 다

(E) 지금까지 본 택틱으로는 증명할 수 없음

#solution[
#code-role("unsaved")[```lean
theorem review₂ (b : Bool) : (true || b) = true := by rfl
```]
]
]

#quiz[
`||`의 두 인자 순서를 바꾸면 어떨까요?

#display(```
theorem review₃ (b : Bool) : (b || true) = true
```)

`rfl` 말고 어떤 택틱이 필요할까요?

(A) 필요 없음

(B) `rewrite`

(C) `cases`

(D) `rewrite`와 `cases` 둘 다

(E) 지금까지 본 택틱으로는 증명할 수 없음

#solution[
#code-role("unsaved")[```lean
theorem review₃ (b : Bool) : (b || true) = true := by
  cases b with
  | false => rfl
  | true  => rfl
```]
]
]

#code-role("recall")[```lean
def add (n : Nat) (m : Nat) : Nat :=
  match m with
  | zero => n
  | succ m' => succ (add n m')
```]

#code-role("recall-statement")[```lean
add_zero : ∀ n : Nat, n + zero = n
```]

#code-role("recall-statement")[```lean
add_succ : ∀ n m : Nat, n + (succ m) = succ (n + m)
```]

#quiz[
이번 정리는 어떨까요? 우리가 정의한 `add` 함수에는 `+` 표기법이 붙어 있고, `@[irreducible]`로 표시되어 _있다는_ 점을 떠올려 봅시다.

#display(```
theorem review₄ (n : Nat) : n + zero = n
```)

(A) 필요 없음

(B) `rewrite`

(C) `cases`

(D) `rewrite`와 `cases` 둘 다

(E) 지금까지 본 택틱으로는 증명할 수 없음

#solution[
#code-role("unsaved")[```lean
theorem review₄ (n : Nat) : n + zero = n := by
  rewrite [add_zero]
  rfl
```]
]
]

#quiz[
이것은 어떨까요?

#display(```
theorem review₅ (n : Nat) : zero + n = n
```)

(A) 필요 없음

(B) `rewrite`

(C) `cases`

(D) `rewrite`와 `cases` 둘 다

(E) 지금까지 본 택틱으로는 증명할 수 없음

#solution[
이 정리는 `rfl`, `cases`, 재작성만으로는 증명할 수 _없습니다_. 귀납법이 필요합니다! (이유는 아래에서 살펴봅니다.)
]
]

#exercise(stars: 1, name: "succ_eq_add_one")[
준비 운동 삼아 연습문제를 하나 더 풀어 봅시다. Basics 장의 정리를 이용해 다음 정리를 증명하세요.

```lean
theorem succ_eq_add_one (n : Nat) : succ n = n + one := by
  sorry
```
]

== 귀납법에 의한 증명 <lf-Induction--3>

이제 자연수에 대한 귀납법으로 증명하는 방법을 소개합니다. 먼저 귀납법이 왜 필요한지 살펴본 다음, 귀납법이 무엇이고 Lean에서 어떻게 쓰는지 설명합니다.

=== 동기 <lf-Induction--3-1>

우리는 `add`가 _두 번째_ 인자에 대해 재귀하도록 정의했습니다.

#code-role("recall")[```lean
def add (n : Nat) (m : Nat) : Nat :=
  match m with
  | zero => n
  | succ m' => succ (add n m')
```]

`add_zero` 단순화 규칙, 즉 `zero`가 `+`의 _오른쪽_ 항등원이라는 사실은 `rfl`만으로 증명할 수 있었습니다.

#display(```
theorem add_zero : ∀ (n : Nat), n + zero = n := by
  intro n
  rfl
```)

이것이 통한 까닭은 `n + zero`가 정의에 따라 `n`으로 축약되기 때문입니다. 그렇다면 `zero`가 _왼쪽_ 항등원이기도 하다는 규칙을 증명하려면 어떻게 해야 할까요? 이번에는 `rfl`만 적용해서는 되지 않습니다. `zero + n`의 `n`은 임의의 알 수 없는 수이므로 `+`의 정의에 있는 `match`를 축약할 수 없기 때문입니다.

#code-role("error")[```lean
example (n : Nat) : zero + n = n := by
  rfl    -- 여기서는 통하지 않습니다!
```]

#output(severity: "error", ```
Tactic `rfl` failed: The left-hand side
  zero + n
is not definitionally equal to the right-hand side
  n

n : Nat
⊢ zero + n = n
```)

`n`에 `cases`를 써서 경우를 나누어 추론해도 별로 나아가지 못합니다. 경우 분석에서 `n = zero`라고 가정하는 갈래는 문제없이 통과하지만, 어떤 `n'`에 대해 `n = n' + 1`인 갈래에서는 똑같은 방식으로 막혀 버립니다.

#code-role("error")[```lean
example (n : Nat) : zero + n = n := by
  cases n with
  | zero => /- n = zero -/
    rewrite [add_zero]
    rfl
    -- 여기까지는 좋습니다...
  | succ n' =>   /- n = succ n' -/
    _     -- ...하지만 zero + n'에서 막힙니다
```]

#output(severity: "error", ```
unsolved goals
case succ
n' : Nat
⊢ zero + succ n' = succ n'
```)

`n'`에 `cases`를 쓰면 조금 더 나아갈 수는 있지만, `n`은 얼마든지 클 수 있으므로 이런 식으로 계속해서는 결코 끝에 닿을 수 없습니다.

=== 귀납법: 원리와 Lean에서의 실제 <lf-Induction--3-2>

수, 리스트, 그 밖의 귀납적으로 정의된 집합에 대한 흥미로운 사실을 증명하려면 더 강력한 추론 원리가 필요할 때가 많습니다. 바로 _귀납법_입니다.

(아마 이산 수학 수업에서 배웠을) _자연수에 대한 귀납 원리_를 떠올려 봅시다. `P(n)`이 자연수 `n`에 관한 어떤 명제이고 모든 수 `n`에 대해 `P`가 성립함을 보이고 싶다면, 다음과 같이 추론할 수 있습니다.

- `P(zero)`가 성립함을 보입니다.
- 임의의 `n'`에 대해 `P(n')`이 성립하면 `P(succ n')`도 성립함을 보입니다.
- 따라서 모든 `n`에 대해 `P(n)`이 성립한다고 결론짓습니다.

Lean에서도 단계는 같습니다. 모든 `n`에 대해 `P(n)`을 증명한다는 목표에서 출발해 `induction` 택틱을 쓰면, 목표가 두 개의 하위 목표로 나뉩니다. 하나는 `P(zero)`를 보여야 하는 하위 목표이고, 다른 하나는 `P(n') → P(succ n')`을 보여야 하는 하위 목표입니다. 지금 다루는 정리에서는 이렇게 동작합니다\...

```lean
theorem zero_add (n : Nat) : zero + n = n := by
  induction n with
  | zero => /- n = zero -/
    rewrite [add_zero]
    rfl
  | succ n' ih => /- n = succ n' -/
    /-
      목표: zero + (succ n') = succ n'
      `zero + (succ n')`를 `succ (zero + n')`로 재작성할 수 있습니다.
      그런 다음 귀납 가설로 재작성하면 됩니다.
    -/
    rewrite [add_succ, ih]
    rfl
```

`cases`와 마찬가지로 `induction` 택틱도 하위 목표에 도입할 변수의 이름을 지정하는 `with` 절을 받습니다. 하위 목표가 (`zero`에 대한 것과 `succ`에 대한 것) 두 개이므로 `with` 절에도 갈래가 두 개 있습니다.

첫 번째 하위 목표에서는 `n`이 `zero`로 바뀝니다. 목표는 `zero + zero = zero`가 되고, 이는 `rewrite [add_zero]`와 `rfl`로 증명됩니다.

두 번째 하위 목표에서는 `n`이 `succ n'`으로 바뀌고, 귀납 가설 `ih : zero + n' = n'`이 문맥에 추가됩니다. 목표는 `zero + (succ n') = succ n'`이 됩니다. `add_succ`에 따르면 `a + (succ b) = succ (a + b)`이므로, `rewrite [add_succ]`는 목표를 `succ (zero + n') = succ n'`으로 바꿉니다. 이어서 `rewrite [ih]`가 `zero + n'`을 `n'`으로 재작성하면 목표는 `succ n' = succ n'`이 되고, 이것은 반사성으로 마무리됩니다.

이번에는 자연수의 동등성이 들어간 정리를 하나 더 증명해 봅시다.

```lean
theorem beq_self (n : Nat) : (n == n) = true := by
  induction n with
  | zero =>
    rewrite [zero_beq_zero]
    rfl
  | succ n' ih =>
    rewrite [succ_beq_succ]
    exact ih
```

#exercise(stars: 2, name: "basic_induction")[
다음을 귀납법으로 증명하세요. 앞에서 증명한 결과가 필요할 수도 있습니다.

```lean
theorem zero_mul (n : Nat) :
    zero * n = zero := by
  sorry
```

```lean
theorem succ_add (n m : Nat) :
    (succ n) + m = succ (n + m) := by
  sorry
```

```lean
theorem add_comm (n m : Nat) :
    n + m = m + n := by
  sorry
```

```lean
theorem add_assoc (n m p : Nat) :
    n + (m + p) = (n + m) + p := by
  sorry
```
]

=== 팁: `rw` 택틱 <lf-Induction--3-3>

이미 눈치챘겠지만, Lean 증명에서는 `rewrite [...]` 뒤에 `rfl`이 이어지는 패턴이 자주 나옵니다. Lean에는 이 두 단계를 하나로 합친 택틱도 있습니다. `rw [...]`는 재작성으로 목표가 정의상 참이 되면 그 목표를 자동으로 닫아 줍니다. 예를 들어 다음과 같이 쓰는 대신

#display(```
rewrite [double_zero]; rfl
```)

이렇게 쓸 수 있습니다.

#display(```
rw [double_zero]
```)

작은 주의 사항이 하나 있습니다. `rw [...]`는 재작성한 뒤에 간단한 반사성 검사만 할 뿐, 모든 정의를 펼치지는 않습니다. 그래서 경우에 따라서는 `rw`가 실제로는 `rfl`로 바로 풀리는 목표를 남기기도 합니다. 예를 들어 다음 코드에서 `rw`는 `aliasOfTwo`의 정의를 펼치지 않으므로 `rfl`을 따로 써 주어야 합니다.

```lean
def aliasOfTwo := two

example (n : Nat) (h : n = aliasOfTwo) : n = two := by
  rw [h]
  /- 남은 목표는 `aliasOfTwo = two`입니다. -/
  rfl
```

`rw`를 쓰는 연습을 해 봅시다.

#details(summary: [세부 사항])[
```lean
set_option pp.fieldNotation false
```
]

#exercise(stars: 2, name: "double_add")[
인자를 두 배로 만드는 다음 함수를 생각해 봅시다.

```lean
def double (n : Nat) : Nat :=
  match n with
  | zero    => zero
  | succ n' => succ (succ (double n'))

theorem double_zero : double zero = zero := by rfl
theorem double_succ n : double (succ n) = succ (succ (double n)) := by rfl
attribute [irreducible] double
```

귀납법을 써서 `double`에 관한 다음의 간단한 사실을 증명하세요. `rewrite` 대신 `rw`를 써 보세요.

```lean
theorem double_add (n : Nat) : double n = n + n := by
  sorry
```
]

== 증명 속의 증명 <lf-Induction--4>

비형식적인 수학에서와 마찬가지로 Lean에서도 큰 증명은 흔히 여러 정리로 나누고, 뒤의 증명에서 앞의 정리를 참조합니다. 하지만 때로는 증명에 필요한 자잘한 사실이 너무 사소하고 일반적인 쓸모도 적어서 굳이 최상위 수준의 이름을 따로 붙여 줄 가치가 없을 때가 있습니다. 이런 경우에는 필요한 사실을 "그 자리에서" 바로 진술하고 증명할 수 있으면 편리합니다. `have` 택틱이 바로 이런 일을 해 줍니다.

```lean
theorem mul_zero_add' (n m : Nat) :
    ((zero + n) + zero) * m = n * m := by
  have h : (zero + n) + zero = n := by
    rw [zero_add, add_zero]
  rw [h]
```

`have` 택틱은 증명 안에 지역 보조정리를 도입합니다. 이렇게 도입한 보조정리는 그 자리에서 바로 증명하며, 그 뒤로는 증명의 나머지 부분에서 가설로 쓸 수 있습니다.

또 다른 예로, `(n + m) + (p + q) = (m + n) + (p + q)`를 증명하고 싶다고 해 봅시다. `=` 양쪽의 차이는 안쪽 첫 번째 `+`의 인자 `m`과 `n`이 서로 바뀌어 있다는 것뿐이므로, 덧셈의 교환 법칙(`add_comm`)을 써서 한쪽을 다른 쪽으로 재작성할 수 있을 것 같습니다. 그런데 `rw` 택틱은 재작성을 _어디에_ 적용할지에 대해 그다지 똑똑하지 않습니다. 여기에는 `+`가 세 번 쓰였는데, `rw [add_comm]`은 엉뚱한 것을 고를 수도 있습니다\...

#code-role("error")[```lean
example (n m p q : Nat) :
   (n + m) + (p + q) = (m + n) + (p + q) := by
  /-
    (n + m)을 (m + n)으로 바꾸기만 하면 됩니다... add_comm이면
    될 것 같네요!
    하지만 `rw [add_comm]`은 엉뚱한 `+`를 재작성할 수도 있습니다!
  -/
  rw [add_comm]
```]

#output(severity: "error", ```
unsolved goals
n m p q : Nat
⊢ p + q + (n + m) = m + n + (p + q)
```)

`add_comm`을 필요한 자리에 쓰려면 인자를 명시적으로 넘겨 주면 됩니다. `rw [add_comm n m]`이라고 쓰면 어느 `+`를 재작성할지 Lean에게 정확히 알려 줄 수 있습니다. (원하는 등식을 `have`로 먼저 세운 다음 그것으로 재작성할 수도 있습니다.)

```lean
theorem add_rearrange (n m p q : Nat) :
    (n + m) + (p + q) = (m + n) + (p + q) := by
  rw [add_comm n m]
```

== 형식적 증명과 비형식적 증명 <lf-Induction--5>

#epigraph[
"비형식적 증명은 알고리즘이고, 형식적 증명은 코드다."
]

수학적 주장을 성공적으로 증명했다는 것은 무엇을 뜻할까요?

이 질문은 수천 년 동안 철학자들을 괴롭혀 왔지만, 대략적이고 실용적인 답은 다음과 같을 것입니다. 수학적 명제 `P`의 증명이란 읽는 사람에게 `P`가 참이라는 확신을 심어 주는 글입니다. 다시 말해 증명은 _의사소통_ 행위입니다.

의사소통 행위에는 여러 종류의 독자가 있을 수 있습니다. 우선 독자는 Lean 같은 프로그램일 수 있습니다. 이 경우 심어지는 "믿음"은 `P`를 정해진 형식적 논리 규칙들로부터 기계적으로 유도할 수 있다는 것이고, 증명은 프로그램이 이 사실을 검사하도록 이끄는 레시피입니다. 이런 레시피가 _형식적_ 증명입니다.

또는 독자가 사람일 수도 있습니다. 이 경우 증명은 아마 영어나 다른 자연어로 쓰일 것이고, 따라서 필연적으로 _비형식적_일 수밖에 없습니다. 여기서는 성공의 기준이 그리 명확하지 않습니다. "타당한" 증명이란 독자가 `P`를 믿게 만드는 증명입니다. 하지만 같은 증명을 여러 독자가 읽을 수 있고, 어떤 독자는 논증을 특정한 방식으로 표현하면 납득하지만 다른 독자는 그렇지 않을 수 있습니다. 어떤 독자는 그 분야에 익숙하지 않아서 논증을 아주 세세하게 풀어 주어야 합니다. 반면 그 분야에 더 익숙한 독자는 그런 세부 사항 때문에 오히려 논증을 따라가기가 _더 어렵다고_ 느낄 수 있습니다. 이런 독자는 핵심 아이디어만 듣기를 원합니다. 글로 적힌 세부 사항을 힘들게 헤쳐 나가기보다 세부 사항을 스스로 채우는 편이 더 쉽기 때문입니다. 결국 보편적인 기준은 없습니다. 상상할 수 있는 모든 독자를 납득시키는 비형식적 증명 작성법이 하나로 정해져 있지 않기 때문입니다.

실제로 수학자들은 복잡한 수학적 대상에 관해 글을 쓰기 위한 풍부한 관례와 관용 표현을 발전시켜 왔고, 이 덕분에 적어도 특정 공동체 안에서는 의사소통이 상당히 믿을 만하게 이루어집니다. 이렇게 정형화된 의사소통 방식의 관례는 증명이 좋은지 나쁜지 판단하는 꽤 명확한 기준이 되어 줍니다.

이 과정에서는 Lean을 사용하므로 형식적 증명을 많이 다루게 됩니다. 그렇다고 비형식적 증명을 완전히 잊어도 된다는 뜻은 아닙니다! 형식적 증명은 여러모로 유용하지만, 사람 사이에서 아이디어를 전달하는 데는 대개 가장 효율적인 방법이 _아닙니다_.

예를 들어 다음은 덧셈이 결합 법칙을 만족한다는 증명입니다(여러분도 최근에 이와 비슷한 증명을 직접 써 봤을지도 모릅니다\...).

```lean
theorem add_assoc' (n m p : Nat) :
    n + (m + p) = (n + m) + p := by
  induction p with
  | zero       => rw [add_zero, add_zero]
  | succ p' ih => rw [add_succ, add_succ, add_succ, ih]
```

Lean은 이것으로 충분히 만족합니다. 하지만 사람이 이것을 제대로 이해하기는 어렵습니다. `add_succ` 정리에 인자를 넘겨 주면 구조를 조금 더 분명하게 보여 줄 수 있습니다\...

```lean
theorem add_assoc'' (n m p : Nat) :
    add n (add m p) = add (add n m) p := by
  induction p with
  | zero => /- p = zero -/
    rw [add_zero, add_zero]
  | succ p' ih => /- p = succ p', 즉 p = p' + 1 -/
    rw [add_succ m p', add_succ n (m + p'), add_succ (n + m) p', ih]
```

\... 그리고 Lean에 익숙하다면 머릿속으로 택틱을 하나씩 차례로 따라가며 각 시점의 문맥과 목표 스택의 상태를 그려 볼 수 있을지도 모릅니다. 하지만 증명이 조금만 더 복잡해져도 이는 거의 불가능합니다.

(조금 깐깐한) 수학자라면 종이에 이 증명을 다음과 같이 쓸 것입니다.

- _정리_: 임의의 `n`, `m`, `p`에 대해

#display(```
  n + (m + p) = (n + m) + p.
```)

_증명_: `p`에 대한 귀납법으로 증명합니다.

- 먼저 `p = zero`라고 합시다. 다음을 보여야 합니다.

#display(```
  n + (m + zero) = (n + m) + zero.
```)

이는 `+`의 정의로부터 바로 따라 나옵니다(임의의 `x`에 대해 `x + zero = x`이기 때문입니다).

- 다음으로 `p = p' + 1`(즉, `p = succ p'`)이고 다음이 성립한다고 합시다.

#display(```
  n + (m + p') = (n + m) + p'.
```)

이제 다음을 보여야 합니다.

#display(```
  n + (m + (p' + 1)) = (n + m) + (p' + 1).
```)

`+`의 정의에 따라 (`add_succ`를 써서) 양변을 재작성하면 각각 다음과 같이 됩니다.

#display(```
  (n + (m + p')) + 1   과   ((n + m) + p') + 1
```)

그리고 이 둘은 귀납 가설에 의해 같습니다. ∎

형식적 증명과 비형식적 증명의 전체적인 형태는 기본적으로 비슷한데, 이는 물론 우연이 아닙니다. Lean은 `induction` 택틱이 수학자가 보통 쓰는 글머리 항목과 같은 하위 목표를 같은 순서로 만들어 내도록 설계되었습니다. 하지만 세부적으로는 중요한 차이가 있습니다. 형식적 증명은 어떤 면에서는 훨씬 더 명시적이지만(예를 들어 어떤 재작성을 어떤 순서로 하는지가 모두 드러납니다), 다른 면에서는 덜 명시적입니다. 특히 Lean 증명의 각 시점에서 "증명 상태"는 완전히 암묵적인 반면, 비형식적 증명은 지금 상황이 어떤지를 독자에게 여러 번 상기시켜 줍니다.

#exercise(stars: 2, name: "add_comm_informal", level: "advanced", optional: true, manual: true)[
`add_comm`에 대한 여러분의 해답을 비형식적 증명으로 옮겨 보세요.

정리: 덧셈은 교환 법칙을 만족한다.

증명: \...
]

#exercise(stars: 2, name: "beq_refl_informal", optional: true, manual: true)[
`add_assoc`의 비형식적 증명을 본보기로 삼아 다음 정리의 비형식적 증명을 써 보세요. Lean 택틱을 그저 우리말로 바꿔 쓰기만 해서는 안 됩니다!

정리: 임의의 `n`에 대해 `(n == n) = true`이다.

증명:
]

== 여담: 코드 액션으로 패턴 매칭 골격 만들기 <lf-Induction--6>

Lean의 언어 서버는 _코드 액션_(code action)을 제안할 수 있습니다. 코드 액션은 소스 코드를 고치는 작은 편집기 명령입니다.

VS Code에서는 커서 위치에서 쓸 수 있는 코드 액션이 있으면 왼쪽에 전구 아이콘이 나타납니다.

이 아이콘을 클릭하거나, Windows/Linux에서는 `Ctrl + .` 키, macOS에서는 `Command + .` 키를 눌러 코드 액션 메뉴를 열 수 있습니다. 더 자세한 내용은 #link("https://github.com/leanprover/vscode-lean4/blob/master/vscode-lean4/manual/manual.md#code-actions")[Lean 4 VSCode 확장 설명서]를 참고하세요.

예를 들어 코드 액션은 패턴 매칭에 필요한 분기들을 명시적으로 만들어 줍니다. 이 기능은 `match` 식을 다룰 때나, 앞에서 본 `cases`, `induction` 같은 택틱을 쓸 때 특히 유용합니다.

`induction`에 대한 코드 액션을 살펴봅시다. 다음과 같은 미완성 증명에서 시작한다고 해 봅시다.

#code-role("error")[```lean
example (n : Nat) : Nat.beq n n = true := by
  induction n
```]

`induction n`에 커서를 두고 코드 액션 메뉴를 여세요.

목록에 "Generate an explicit pattern match for 'induction'."이라는 항목이 보일 것입니다. 이 액션을 고르면 Lean이 생성자마다 분기를 명시적으로 추가합니다.

```lean
example (n : Nat) : Nat.beq n n = true := by
  induction n with
  | zero => sorry
  | succ n ih => sorry
```

이렇게 하면 분기를 하나하나 손으로 쓰지 않고도 증명의 기본 구조를 얻을 수 있습니다. 그런 다음 각 경우를 증명하는 데 집중하면 됩니다.

가능한 증명 하나는 다음과 같습니다.

```lean
example (n : Nat) : Nat.beq n n = true := by
  induction n with
  | zero => exact (beq_self zero)
  | succ n ih => rw [Nat.beq, ih]
```

같은 요령은 `match` 식에도 통합니다. 예를 들어 다음 코드에서 시작한다고 해 봅시다.

#code-role("error")[```lean
def isZero (n : Nat) : Bool :=
  match n
```]

Lean은 빠진 분기들을 생성해 줄 수 있습니다.

#code-role("error")[```lean
def isZero (n : Nat) : Bool :=
  match n with
  | .zero => _
  | .succ n => _
```]

이제 구멍 `_`을 여러분의 정의로 바꾸기만 하면 됩니다. 이 책으로 공부하는 동안 `induction`, `case`, `match`의 분기를 채울 때 코드 액션을 마음껏 써도 좋습니다.

한 가지 유의할 점이 있습니다. 코드 액션이 고르는 변수 이름이 썩 좋지 않을 때가 있으므로, 이름을 바꾸고 싶어질 수도 있습니다.

예를 들어 `add_comm`에 코드 액션을 쓰면 다음과 같은 결과를 얻습니다.

```lean
theorem add_comm' (n m : Nat) : n + m = m + n := by
  induction m with
  | zero => sorry
  | succ n ih => sorry -- 변수 이름 `n`은 잘못 고른 것, `m`이나 `m'`이 좋음 !
```

`m`에 대한 귀납법을 쓰고 있는데도 코드 액션이 `succ` 경우에 `n`을 골랐다는 점에 주목하세요. 이 변수를 직접 `m`이나 `m'`으로 바꿔 주면 증명을 읽기가 더 쉬워집니다.

== 추가 연습문제 <lf-Induction--7>

#exercise(stars: 1, name: "one_mul")[
```lean
theorem one_mul (p : Nat) :
    one * p = p := by
  sorry
```
]

기본적으로 `rewrite`와 `rw`는 왼쪽에서 오른쪽으로 재작성합니다. 즉, 목표(또는 가설)를 등식의 좌변 꼴에서 우변 꼴로 바꿉니다. 오른쪽에서 왼쪽으로 재작성하려면 `rewrite [← h]`나 `rw [← h]`를 쓰면 됩니다. 여기서 `←`는 `\l`이나 `\<-`로 입력합니다.

#exercise(stars: 2, name: "two_mul")[
```lean
theorem two_mul (p : Nat) :
    two * p = p + p := by
  sorry
```
]

#exercise(stars: 3, name: "mul_comm")[
`have`를 (또는 인자를 명시한 `rw`를) 활용해 `add_shuffle3`을 증명하세요. 귀납법을 쓸 필요는 없습니다.

```lean
theorem add_shuffle3 (n m p : Nat) : n + m + p = n + p + m := by
  sorry
```

```lean
theorem succ_mul (m n : Nat) :
    (succ n) * m = (n * m) + m := by
  sorry
```

이제 곱셈의 교환 법칙을 증명하세요.

```lean
theorem mul_comm (m n : Nat) :
    m * n = n * m := by
  sorry
```
]

#exercise(stars: 3, name: "more_exercises", optional: true)[
종이 한 장을 준비하세요. 다음 각 정리에 대해, 먼저 그 정리가 (a) 단순화와 재작성만으로 증명되는지, (b) 경우 분석(`cases`)도 필요한지, (c) 귀납법도 필요한지 _생각해_ 보세요. 예측한 것을 적어 둔 다음 증명을 채워 넣으세요. (종이는 제출하지 않아도 됩니다. 무작정 코드부터 두드리기 전에 한번 생각해 보도록 권하려는 것일 뿐입니다!)

```lean
theorem ble_refl (n : Nat) :
    Nat.ble n n = true := by
  sorry

theorem andb_false (b : Bool) :
    (b && false) = false := by
  sorry

theorem all3_spec (b c : Bool) :
    ((b && c) || ((!b) || (!c))) = true := by
  sorry

theorem right_distrib (n m p : Nat) :
    (n + m) * p = (n * p) + (m * p) := by
  sorry

theorem left_distrib (n m p : Nat) :
    p * (n + m) = (p * n) + (p * m) := by
  sorry

theorem mul_assoc (n m p : Nat) :
    n * (m * p) = (n * m) * p := by
  sorry
```
]

== 새로운 택틱 조합자: `<;>` <lf-Induction--8>

다음 연습문제 묶음으로 넘어가기 전에 간단한 _택틱 조합자_(tactic combinator)를 하나 소개하겠습니다. 택틱 조합자는 여러 택틱을 조합해 더 큰 택틱을 만듭니다.

`t₁`과 `t₂`가 택틱일 때 `t₁ <;> t₂`는 먼저 `t₁`을 실행한 다음, `t₁`이 만들어 낸 모든 하위 목표에 대해 `t₂`를 실행하라는 뜻입니다.

이 조합자는 첫 번째 택틱이 목표를 여러 하위 목표로 나누고, 그 하위 목표를 모두 두 번째 택틱으로 끝낼 수 있을 때 유용합니다.

```lean
example (b : Bool) : (b || true) = true := by
  cases b <;> rfl
```

이는 다음을 줄여 쓴 것입니다.

```lean
example (b : Bool) : (b || true) = true := by
  cases b with
  | false => rfl
  | true  => rfl
```

`<;>` 조합자를 여러 번 이어 쓸 수도 있습니다. 다음 예에서 `b`에 대한 `cases`는 목표 두 개를 만들고, 그 각각에서 `c`에 대한 `cases`가 목표를 다시 나눈 뒤, 남은 목표 네 개를 모두 `rfl`이 해결합니다.

```lean
example (b c : Bool) : (b && c) = (c && b) := by
  cases b <;> cases c <;> rfl
```

당분간은 생성된 하위 목표들의 증명이 정말로 똑같을 때만 `<;>` 조합자를 쓰는 것이 좋습니다. 분기마다 다른 논증이 필요하다면 보통 경우를 명시적으로 나누어 쓰는 편이 더 명확합니다. 다른 택틱 조합자 몇 가지는 #link(<lf-Automation>)[Automation] 장에서 다룹니다.

== Nat에서 Bin으로, 다시 Nat으로 <lf-Induction--9>

```lean
namespace NatToBin
```

#link(<lf-Basics>)[Basics]에서 정의한 `Bin` 타입을 떠올려 봅시다.

```lean
inductive Bin : Type where
  | z
  | b0 (n : Bin)
  | b1 (n : Bin)
```

다음 연습문제를 풀기 전에, 아래에 있는 `incr`, `binToNat`의 임시 정의를 #link(<lf-Basics>)[Basics]에서 작성한 여러분의 해답으로 바꾸어 이 파일만으로도 채점할 수 있게 하세요.

```lean
def incr (m : Bin) : Bin
  := sorry
```

```lean
theorem incr_z : incr .z = .b1 .z := sorry
theorem incr_b0 m : incr (.b0 m) = .b1 m := sorry
theorem incr_b1 m : incr (.b1 m) = .b0 (incr m) := sorry
```

```lean
def binToNat (m : Bin) : Nat
  := sorry

theorem binToNat_z : binToNat .z = zero := sorry
theorem binToNat_b0 m : binToNat (.b0 m) = mul (binToNat m) two := sorry
theorem binToNat_b1 m : binToNat (.b1 m) = add (mul (binToNat m) two) one := sorry
```

#details(summary: [세부 사항])[
```lean
attribute [pp_nodot] Bin.b0 Bin.b1
```
]

Basics 장에서는 `binToNat`을 몇 가지 단위 테스트로 확인했지만 그 정확성을 증명하지는 않았습니다. 이제 그것을 증명해 봅시다.

#exercise(stars: 3, name: "binary_commute")[
다음 도식이 가환함을 증명하세요. 즉, 이진수를 1 증가시킨 다음 (보통의 일진법) 자연수로 변환한 결과는, 먼저 자연수로 변환한 다음 1 증가시킨 결과와 같습니다.

#display(centered: true, ```
                      incr
          Bin ------------------------> Bin
           |                             |
binToNat   |                             |  binToNat
           |                             |
           v                             v
          Nat ------------------------> Nat
                      succ
```)

이 성질을 더 쉽게 증명하려고 앞에서 작성한 `incr` 또는 `binToNat`의 정의를 바꾸고 싶다면 얼마든지 그렇게 해도 됩니다!

```lean
theorem bin_to_nat_pres_incr (b : Bin) :
    binToNat (incr b) = (binToNat b) + one := by
  sorry
```
]

#exercise(stars: 3, name: "nat_bin_nat")[
자연수를 이진수로 변환하는 함수를 작성하세요. 그리고 이 함수에 대한 단순화 보조정리도 몇 개 작성하세요.

```lean
def natToBin (n : Nat) : Bin := sorry
```

```lean
--  여기를 채우세요
```

임의의 `Nat`에서 시작해 `Bin`으로 변환했다가 다시 되돌리면 처음 시작한 것과 같은 `Nat`을 얻는다는 것을 증명하세요.

힌트: 앞의 `incr`에 관한 연습문제를 보조정리로 쓰면 이 증명은 순조롭게 진행될 것입니다. 그렇지 않다면 관련된 함수들의 정의를 다시 살펴보고, 필요 이상으로 복잡하지 않은지 생각해 보세요. 귀납법에 의한 증명의 모양은 검증하려는 프로그램의 재귀 구조를 그대로 따르므로, 재귀를 가능한 한 단순하게 만드세요.

```lean
theorem nat_bin_nat (n : Nat) :
    binToNat (natToBin n) = n := by
  sorry
```
]

== Bin에서 Nat으로, 다시 Bin으로 (고급) <lf-Induction--10>

반대 방향, 즉 `Bin`에서 시작해 `Nat`으로 변환했다가 다시 `Bin`으로 되돌리는 방향은 알고 보면 문제가 있습니다. 기대했던 "정리"가 성립하지 않는 것입니다.

#code-role("error")[```lean
example (b : Bin) : natToBin (binToNat b) = b := by
```]

이 정리가 왜 성립하지 않는지, 그리고 이를 고친 버전은 어떻게 증명하는지 살펴봅시다. 얼핏 관계없어 보이지만 나중에 필요해지는 보조정리 몇 개부터 시작하겠습니다.

#exercise(stars: 2, name: "double_bin", level: "advanced")[
이 장 앞부분에서 정의한 `double`에 관한 다음 보조정리를 증명하세요.

```lean
theorem double_incr (n : Nat) :
    double (succ n) = (double n) + two := by
  sorry
```

이제 `Bin`에 대해서도 비슷한, 두 배로 만드는 함수를 정의하세요.

```lean
def doubleBin (b : Bin) : Bin := sorry
```

아래에 이 정의를 특징짓는 보조정리들을 채워 넣으세요.

```lean
--  여기를 채우세요
```

여러분의 함수가 0을 올바르게 두 배로 만드는지 확인하세요.

```lean
theorem double_bin_zero : doubleBin .z = .z := sorry
```

`double_incr`에 대응하는 다음 보조정리를 증명하세요.

```lean
theorem double_incr_bin (b : Bin) :
    doubleBin (incr b) = incr (incr (doubleBin b)) := by
  sorry
```
]

우리가 원하던 정리로 돌아가 봅시다.

#code-role("error")[```lean
example (b : Bin) : natToBin (binToNat b) = b := by
```]

이 정리가 성립하지 않는 이유는, 어떤 `Bin`은 변환했다가 되돌렸을 때 반드시 _원래의_ `Bin`으로 돌아오지 않고 그와 "동치인" 다른 `Bin`이 되기 때문입니다. (여러분이 생각해 볼 수 있도록 여기서는 일부러 이 개념을 형식적으로 정의하지 않고 남겨 둡니다.)

이런 실패가 왜 일어나는지 아래 주석에 설명해 보세요. 이 설명은 채점하지 않지만, 다음 부분으로 넘어가기 전에 머릿속에서 분명히 정리해 두는 것이 중요합니다. 막힌다면, `double_bin_zero`를 만족하지 못했을 뿐 다른 면에서는 올바른 것처럼 보이는 `doubleBin`의 다른 구현들을 생각해 보세요.

이 문제를 해결하려면, 서로 동치인 모든 `Bin` 가운데 가장 단순한 `Bin`을 골라내는 _정규화_ 함수를 도입하면 됩니다. 그러면 `Bin`을 `Nat`으로 변환했다가 다시 되돌리면 정규화된, 가장 단순한 `Bin`이 나온다는 것을 증명할 수 있습니다.

#exercise(stars: 4, name: "bin_nat_bin", level: "advanced")[
`normalize`를 정의하세요. 이후의 증명이 순조롭게 진행되도록 정의를 가능한 한 단순하게 유지하세요. `binToNat`이나 `natToBin`은 쓰지 말고, `doubleBin`은 꼭 쓰세요.

힌트: 재귀가 _항상_ `Bin`의 끝까지 도달하고 각 비트를 _딱 한 번만_ 처리하도록 구성하세요. 앞으로 나올 비트를 "미리 내다보려고" 하지 마세요. 그러면 증명이 복잡해집니다.

```lean
def normalize (b : Bin) : Bin := sorry
```

이 정의를 특징짓는 보조정리들도 작성하세요.

```lean
--  여기를 채우세요
```

다음으로, 진행하기 전에 `example` 증명을 몇 개 해 보면서 여러분이 정의한 `normalize`가 의도한 대로 동작하는지 확인하는 것이 좋습니다. 채점하지는 않지만 아래에 몇 개 채워 넣으세요.

```lean
--  여기를 채우세요
```

함수들과 그 함수들을 특징짓는 보조정리들을 모두 정의했으니, 늘 하던 대로 정의들을 축약 불가능(irreducible)으로 표시합니다. 이제부터 이 정의들에 관한 증명에서는 `rfl`이 아니라 `rewrite`나 `rw`를 써야 합니다.

```lean
attribute [irreducible] normalize doubleBin natToBin incr binToNat
```

마지막으로 주 정리를 증명하세요. 귀납 경우가 조금 까다로울 수 있습니다.

힌트: 먼저 주 진술을 증명해 보면서 어디서 막히는지 확인하고, 주 증명을 진전시켜 줄 보조정리(어쩌면 그 자체로 귀납법에 의한 증명이 필요할 수도 있습니다)를 찾을 수 있는지 살펴보세요. 우리는 `b0` 경우를 위한 보조정리 하나(이 보조정리는 `double_incr_bin`도 사용합니다)와 `b1` 경우를 위한 보조정리 하나를 두었습니다.

```lean
--  여기를 채우세요

theorem bin_nat_bin (b : Bin) :
    natToBin (binToNat b) = normalize b := by
  sorry
```
]

```lean
end NatToBin
end NatPlayground.Nat
```

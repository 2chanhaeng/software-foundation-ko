// Perm: 비교와 순열을 다루는 기본 기법: 이 판의 몫. 본문은 /common/vfa/perm.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/vfa/perm.typ": perm
#show: chapter

#let ids = (
  "Perm": <vfa-Perm>,
  "자연수의 미만 순서": <vfa-Perm--2>,
  "Lia 택틱": <vfa-Perm--2-1>,
  "교환": <vfa-Perm--3>,
  "리플렉션": <vfa-Perm--3-1>,
  "불리언 분해 택틱": <vfa-Perm--3-2>,
  "maybe_swap 증명 마무리하기": <vfa-Perm--3-3>,
  "순열": <vfa-Perm--4>,
  "maybe_swap의 정확성": <vfa-Perm--4-1>,
  "inversion 택틱": <vfa-Perm--5>,
  "요약: 비교와 순열": <vfa-Perm--6>,
)

#let tokens = (
  "maybe_swap": (body: [`maybeSwap`], batchim: true),
  "maybe_swap_correct": (body: [`maybeSwap_correct`], batchim: false),
  "Permutation": (body: [`List.Perm`], batchim: true),
  "Permutation_app_comm": (body: [`List.perm_append_comm`], batchim: true),
  "Permutation_app_head": (body: [`List.Perm.append_left`], batchim: false),
  "perm_skip": (body: [`List.Perm.cons`], batchim: false),
  "perm_swap": (body: [`List.Perm.swap`], batchim: true),
  "perm_trans": (body: [`List.Perm.trans`], batchim: false),
  "length": (body: [`List.length`], batchim: false),
  "[1;1]": (body: [`[1, 1]`], batchim: true, rieul: true),
  "[1;2]": (body: [`[1, 2]`], batchim: false),
  "[1;2;3;4]": (body: [`[1, 2, 3, 4]`], batchim: false),
  "[3;4;2;1]": (body: [`[3, 4, 2, 1]`], batchim: true, rieul: true),
  "[u;t;t;e;r]": (body: [`[u, t, t, e, r]`], batchim: true, rieul: true),
  "[f;l]": (body: [`[f, l]`], batchim: true, rieul: true),
  "Check": (body: [`#check`], batchim: false),
  "×": (body: [`*`], batchim: false),
)

#let parts = (
  // Perm
  "Perm 1": [
== Lean 코어 라이브러리 <vfa-Perm--1>
],
  "Perm 2": [
이번 권에서는 필요한 정의와 정리를 1권의 장들이 아니라 Lean 코어 라이브러리에서 직접 가져옵니다. 1권에서 직접 만든 것과 이름이나 모양이 다른 것도 있는데, 그런 것은 처음 나올 때마다 짚어 두겠습니다. 또 이 장에서 만드는 정의와 정리는 다른 장의 이름과 겹치지 않도록 `VFA.Perm` 네임스페이스에 둡니다.
],
  // 자연수의 미만 순서
  "자연수의 미만 순서 1": [
탐색 알고리즘과 정렬 알고리즘에 대한 증명에서는 자연수의 미만 순서에 대해 추론해야 할 때가 많습니다. Lean 코어 라이브러리에는 자연수에 대한 명제 버전의 미만 연산자와 불리언 버전의 미만 연산자가 모두 들어 있음을 떠올려 봅시다. `x`가 `y`보다 작다는 명제는 `x < y`로 씁니다.
],
  "자연수의 미만 순서 2": [
```lean
namespace VFA.Perm
```

```lean
-- `x < y`는 `LT.lt x y`의 표기법이고, `Nat`에서 `LT.lt`는 `Nat.lt`입니다.
example (x y : Nat) : (x < y) = Nat.lt x y := by rfl
#check (Nat.lt : Nat → Nat → Prop)
```
],
  "자연수의 미만 순서 3": [
그리고 `x`가 `y`보다 작은지에 따라 `true`나 `false`를 반환하는 계산은 `decide (x < y)`로 씁니다. `Nat`에서 이 계산은 `Nat.blt x y`입니다.
],
  "자연수의 미만 순서 4": ```lean
-- `Nat`에서 `decide (x < y)`는 `Nat.blt x y`를 계산합니다.
example (x y : Nat) : decide (x < y) = Nat.blt x y := by rfl
#check (Nat.blt : Nat → Nat → Bool)
```,
  "자연수의 미만 순서 5": [
#xlink(<lf-Logic>)[Logic]과 #xlink(<lf-Typeclasses>)[Typeclasses]에서 다룬 것처럼, 명제 `x < y`는 불리언 `decide (x < y)`의 리플렉션입니다. 코어 라이브러리에는 결정 가능한 명제 모두에 대해 둘의 관계를 보여 주는 정리 `decide_eq_true_iff`가 있고, `Nat.blt`에 대해서도 `Nat.blt_eq`가 있습니다.
],
  "자연수의 미만 순서 6": ```lean
example (n m : Nat) : decide (n < m) = true ↔ n < m := by
  exact decide_eq_true_iff

#check Nat.blt_eq
```,
  "자연수의 미만 순서 7": [
`Nat.lt`의 정의를 보면 `n < m`은 `n + 1 ≤ m`을 뜻합니다.
],
  "자연수의 미만 순서 8": [
```lean
#print Nat.lt
```

#output(severity: "information", ```
@[implicit_reducible] protected def Nat.lt : Nat → Nat → Prop :=
fun n m => n.succ.le m
```)
],
  "자연수의 미만 순서 9": [
`>`와 `≥`는 따로 정의할 필요가 없습니다. Lean에서 `n ≥ m`과 `n > m`은 각각 `m ≤ n`과 `m < n`을 달리 쓴 것일 뿐이므로, `if n > m then … else …`나 `decide (n > m)`처럼 그대로 쓸 수 있습니다.
],
  "geb": ```lean
-- `n ≥ m`은 `m ≤ n`을, `n > m`은 `m < n`을 뜻합니다.
example (n m : Nat) : (n ≥ m) = (m ≤ n) := by rfl
example (n m : Nat) : (n > m) = (m < n) := by rfl
```,
  // Lia 택틱
  "Lia 택틱 1": [
부등식에 대해 손으로 추론하는 일은 조금 고통스러울 수 있습니다. 다행히 Lean은 이럴 때 꽤 도움이 되는 `lia`라는 택틱을 제공합니다.
],
  "lia_example1": [
#code-role("error")[```lean
theorem lia_example1 : ∀ (i j k : Nat),
    i < j →
    ¬ (k - 3 ≤ j) →
    k > i := by
  intro i j k h h₀
```]

#output(severity: "error", ```
unsolved goals
i j k : Nat
h : i < j
h₀ : ¬k - 3 ≤ j
⊢ k > i
```)
],
  "truncated_subtraction": [
#code-role("error")[```lean
theorem lia_example1 : ∀ (i j k : Nat),
    i < j →
    ¬ (k - 3 ≤ j) →
    k > i := by
  intro i j k h h₀
  -- 부정과 ≤에 관한 보조정리의 이름을 떠올려 보세요
  rw [Nat.not_le] at h₀
  -- >는 <를 써서 정의되어 있습니다. 모든 부등식을 <로 바꿔 봅시다.
  unfold GT.gt
  -- >에 관한 추이성 보조정리의 이름을 떠올려 보세요
  apply Nat.lt_trans (m := j)
  exact h
  apply Nat.lt_trans (m := k - 3)
  exact h₀
  -- k가 k-3보다 클까요? 정수라면 물론 그렇습니다. 하지만 우리가 다루는 것은
  -- 뺄셈 결과가 0 아래로 내려가면 0에서 잘라 버리는 자연수입니다.
```]

#output(severity: "error", ```
unsolved goals
case a.a
i j k : Nat
h : i < j
h₀ : j < k - 3
⊢ k - 3 < k
```)

```lean
theorem truncated_subtraction : ¬ (∀ (k : Nat), k > k - 3) := by
  intro contra
  -- specialize는 가설을 인자에 적용합니다
  specialize contra 0
  simp only [Nat.zero_sub] at contra
  cases contra
```
],
  "Lia 택틱 2": ```lean
theorem lia_example1 : ∀ (i j k : Nat),
    i < j →
    ¬ (k - 3 ≤ j) →
    k > i := by
  -- 다시 해 봅시다!
  intro i j k h h₀
  rw [Nat.not_le] at h₀
  unfold GT.gt
  -- 이름을 떠올려 보세요 ...
  apply Nat.lt_of_lt_of_le (m := j)
  exact h
  apply Nat.le_trans (m := k - 3)
  apply Nat.le_of_lt
  exact h₀
  apply Nat.sub_le
```,
  "lia_example2": ```lean
theorem lia_example2 : ∀ (i j k : Nat),
    i < j →
    ¬ (k - 3 ≤ j) →
    k > i := by
  intro i j k h h₀
  lia
```,
  "Lia 택틱 3": [
`lia`는 선형 정수 산술의 결정 절차입니다. #xlink(<lf-Automation>)[Automation]에서 보았듯이 Lean 코어에 들어 있으므로 따로 임포트하지 않아도 쓸 수 있습니다. 이 택틱이 다룰 수 있는 것은 Lean 타입 `Int`와 `Nat`, 연산자 `<` `=` `>` `≤` `≥` `+` `-` `¬`, 그리고 작은 정수 리터럴(0, 1, 2, 3 등)과의 곱셈과 `∨`, `∧`, `↔`, `→`의 일부 용법입니다.
],
  "lia_example_3": ```lean
theorem lia_example_3 : ∀ (f : Nat → Nat → Nat) (a b x y : Nat),
    f x y > a * b → f x y + 3 ≥ a * b := by
  intro f a b x y h
  lia
```,
  // 교환
  "maybe_swap": ```lean
def maybeSwap (al : List Nat) : List Nat :=
  match al with
  | a :: b :: ar => if a > b then b :: a :: ar else a :: b :: ar
  | _ => al

example : maybeSwap [1, 2, 3] = [1, 2, 3] := by rfl

example : maybeSwap [3, 2, 1] = [2, 3, 1] := by rfl
```,
  "maybe_swap_idempotent": ```lean
example (al : List Nat) :
    maybeSwap (maybeSwap al) = maybeSwap al := by
  match al with
  | [] | [_] => rfl
  | a :: b :: ar =>
    simp only [maybeSwap]
    by_cases h₁ : a > b
    · simp only [ite_eq_left h₁]
      by_cases h₂ : b > a
      · simp only [ite_eq_left h₂]
```,
  "교환 1": [
이제 어떻게 할까요? 가설들 사이에 모순이 있습니다. `a`가 `b`보다 작으면서 동시에 `b`가 `a`보다 작을 수는 없습니다. 다행히 `by_cases`가 넣어 준 가설 `h₁`과 `h₂`는 `Bool`이 아니라 `Prop`에서의 비교입니다. `lia`는 `Prop`에서의 비교에 대해 추론하므로 이 모순을 곧바로 보여 줍니다.
],
  "교환 2": ```lean
        lia
      · simp only [ite_eq_right h₂]
    · simp only [ite_eq_right h₁]
```,
  "교환 3": [
이렇게 증명을 마칠 수 있지만, 비교 하나로 경우를 나눌 때마다 `by_cases`를 쓰고, 경우마다 `ite_eq_left`나 `ite_eq_right`로 `if`를 단순화하는 일을 되풀이해야 했습니다. 이런 상황은 정렬을 공부하는 동안 거듭해서 일어날 것입니다.
],
  "교환 4": [
이 일을 한 번에 해 주는 장치를 마련해 봅시다. 그 전에 Lean의 `if`가 명제를 조건으로 받으면서도 어떻게 계산할 수 있는지부터 살펴봅시다.
],
  // 리플렉션
  "리플렉션 1": [
Lean 코어 라이브러리에 정의되어 있는(그리고 #xlink(<lf-Typeclasses>)[Typeclasses]에서 `Decidable`의 필드 `reflects_decide`의 타입으로 만난) `Bool.Reflects`는 명제와 불리언을 연결합니다. 즉, `b.Reflects P`는 `b`가 `true`이면 `P`이고, `b`가 `false`이면 `¬ P`인 명제입니다.
],
  "reflect": [
```lean
#print Bool.Reflects
```

#output(severity: "information", ```
@[reducible] def Bool.Reflects : Bool → Prop → Prop :=
fun x x_1 =>
  match x, x_1 with
  | false, p => ¬p
  | true, p => p
```)
],
  "리플렉션 2": [
코어 라이브러리에는 `b = true`가 증명 가능할 때마다 `P`가 증명 가능하고 그 역도 성립하면 `b`가 `P`를 반영(reflect)한다는 정리가 증명되어 있습니다.
],
  "리플렉션 3": [
```lean
#check Bool.Reflects.of_imp
```

#output(severity: "information", ```
Bool.Reflects.of_imp {x : Bool} {p : Prop} (h₁ : x = true → p) (h₂ : p → x = true) : x.Reflects p
```)
],
  "eqb_reflect": ```lean
theorem eqb_reflect (x y : Nat) : (Nat.beq x y).Reflects (x = y) := by
  apply Bool.Reflects.of_imp <;> rw [Nat.beq_eq] <;> exact id

theorem ltb_reflect (x y : Nat) : (Nat.blt x y).Reflects (x < y) := by
  apply Bool.Reflects.of_imp <;> rw [Nat.blt_eq] <;> exact id

theorem leb_reflect (x y : Nat) : (Nat.ble x y).Reflects (x ≤ y) := by
  apply Bool.Reflects.of_imp <;> rw [Nat.ble_eq] <;> exact id

theorem gtb_reflect (x y : Nat) : (Nat.blt y x).Reflects (x > y) := by
  apply Bool.Reflects.of_imp <;> rw [Nat.blt_eq] <;> exact id

theorem geb_reflect (x y : Nat) : (Nat.ble y x).Reflects (x ≥ y) := by
  apply Bool.Reflects.of_imp <;> rw [Nat.ble_eq] <;> exact id

-- 코어 라이브러리의 인스턴스 `Nat.decLt x y`는 바로 불리언 `Nat.blt x y`와
-- 리플렉션 증명 `ltb_reflect x y`를 묶은 것입니다.
example (x y : Nat) : Nat.decLt x y = ⟨Nat.blt x y, ltb_reflect x y⟩ := by rfl
```,
  "리플렉션 4": [
이 보조정리들이 실제로 쓰이는 예를 하나 봅시다. `(if a < 5 then a else 2)`라는 간단한 프로그램이 있고, 이 프로그램을 평가한 결과가 6보다 작은 수임을 증명하고 싶다고 합시다. 이 `if`가 쓰는 인스턴스 `Nat.decLt a 5`, 곧 `Nat.blt a 5`와 `ltb_reflect a 5`의 묶음을 "손으로" 분해해 볼 수 있습니다.
],
  "reflect_example1": ```lean
example (a : Nat) : (if a < 5 then a else 2) < 6 := by
  -- 이 `if`가 쓰는 `Decidable (a < 5)` 인스턴스는 `Nat.decLt a 5`입니다.
  cases Nat.decLt a 5 with
  | isTrue H =>
    -- 다음 줄은 꼭 필요하지는 않지만, `cases`가 무슨 일을 하는지
    -- 분명히 보는 데 도움이 됩니다.
    show a < 6
    lia
  | isFalse H =>
    show 2 < 6
    lia
```,
  "리플렉션 5": [
`isTrue` 경우에는 인스턴스의 불리언이 `true`이므로, 목표의 `if` 식은 `a`로 계산됩니다. 화면에는 여전히 `if`가 보이지만 `show a < 6`이 통한다는 것이 그 증거입니다. 또한 `a < 5`가 성립한다는 증거 `H`가 있습니다. 여기서부터는 `a < 5`가 `a < 6`을 함축함을 보이기만 하면 됩니다. 부등식에 관한 몇몇 정리를 자동으로 증명할 수 있는 `lia` 택틱이 이를 해냅니다.
],
  "리플렉션 6": [
`isFalse` 경우에는 인스턴스의 불리언이 `false`이고 `¬ a < 5`의 증거 `H`가 있습니다. 목표의 `if` 식은 `2 < 6`으로 계산되고, 이는 `lia`로 바로 증명할 수 있습니다.
],
  "리플렉션 7": [
위 증명을 덜 교육적인 방식으로 쓴다면 `show`를 생략하고, 인스턴스를 분해한 뒤 두 경우 모두에 곧바로 `lia`를 쓸 수 있습니다.
],
  "reflect_example1'": ```lean
example (a : Nat) : (if a < 5 then a else 2) < 6 := by
  cases Nat.decLt a 5 <;> lia
```,
  "리플렉션 8": [
하지만 이 증명도 아직 조금 아쉽습니다. `cases`에 넘기는 식 `Nat.decLt a 5`만 봐서는 그것이 `if`의 조건 `a < 5`를 판정하는 인스턴스라는 것이 한눈에 드러나지 않습니다. 게다가 그 이름을 알고 있어야 합니다.
],
  "리플렉션 9": [
`bdestruct (a < 5)`처럼 나눌 조건만 말해도 리플렉션과 `if`의 단순화를 "공짜로" 얻을 수 있다면 좋을 것입니다. 바로 다음에 만들 것이 그것입니다.
],
  // 불리언 분해 택틱
  "불리언 분해 택틱 1": [
Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로 Rocq처럼 이 `reflect` 보조정리들을 `Hint Resolve`로 등록하지 않습니다. 다만 이 장에서는 타입클래스 해소를 이용해 어느 정도 대체합니다. 이 택틱은 리플렉션 보조정리를 직접 찾아 쓰지 않아도 됩니다. `by_cases`가 `Decidable` 인스턴스, 곧 불리언과 리플렉션 증명의 묶음을 타입클래스 해소로 찾아 주기 때문입니다. 이름은 불리언 분해(boolean destruct)라는 뜻에서 `bdestruct`로 붙입니다.
],
  "불리언 분해 택틱 2": none,
  "불리언 분해 택틱 3": [
택틱은 다음과 같은데, 본문은 이해하지 않아도 됩니다. 결정 가능한 명제 `p`에 대해 `bdestruct p`를 호출하면 앞에서 우리가 했던 것과 같은 종류의 추론을 합니다. 즉 `p`가 참인 경우와 거짓인 경우로 나누고, 목표와 가설에 있는 `if p then … else …`를 알맞은 쪽으로 단순화합니다. 또한 가설에 있는 부등식의 부정을 단순화하려고 시도합니다. 단순화하다가 목표가 저절로 증명되면 그 경우는 사라집니다. 가설에 이름을 붙이려면 `bdestruct h : p`처럼 씁니다. 이 택틱은 `scoped`로 선언했으므로, 다른 장에서는 `open scoped VFA.Perm`을 한 뒤에 쓸 수 있습니다.
],
  "bdestruct": ```lean
-- `scoped`이므로 다른 장에서는 `open scoped VFA.Perm` 뒤에 쓸 수 있습니다.
scoped syntax "bdestruct " (atomic(ident " : "))? term : tactic

macro_rules
  | `(tactic| bdestruct $p:term) => `(tactic| bdestruct h : $p)
  | `(tactic| bdestruct $h:ident : $p:term) =>
    `(tactic| (by_cases $h:ident : $p <;>
      (try simp only [ite_eq_left $h:ident, dite_eq_left $h:ident] at *) <;>
      (try simp only [ite_eq_right $h:ident, dite_eq_right $h:ident] at *) <;>
      (try first | rw [Nat.not_lt] at $h:ident | rw [Nat.not_le] at $h:ident)))
```,
  "reflect_example2": ```lean
example (a : Nat) : (if a < 5 then a else 2) < 6 := by
  bdestruct (a < 5) <;>  -- 다음 대신: cases Nat.decLt a 5
  lia
```,
  // maybe_swap 증명 마무리하기
  "maybe_swap 증명 마무리하기 1": ```lean
theorem maybeSwap_idempotent (al : List Nat) :
    maybeSwap (maybeSwap al) = maybeSwap al := by
  match al with
  | [] | [_] => rfl
  | a :: b :: ar =>
    simp only [maybeSwap]
    bdestruct (a > b)
```,
  "maybe_swap 증명 마무리하기 2": [
`a > b`가 거짓인 경우에는 두 `if`가 모두 `else` 쪽으로 단순화되어 목표가 `a :: b :: ar = a :: b :: ar`이 되므로, `bdestruct`가 그 자리에서 증명을 끝냈습니다. 남은 경우에서는 가설이 `a > b`이고 목표의 `if`가 모두 `then` 쪽으로 단순화되었다는 점에 주목하세요.
],
  "maybe_swap 증명 마무리하기 3": ```lean
    bdestruct (b > a)
```,
  "maybe_swap 증명 마무리하기 4": ```lean
    lia
```,
  "maybe_swap 증명 마무리하기 5": [
`if`로 비교하는 프로그램에 대한 정리를 증명할 때는 `by_cases`를 쓴 뒤 `if`에 관한 여러 정리를 적용하기보다, `bdestruct`를 쓴 뒤 `lia`를 쓰세요.
],
  // 순열
  "순열 1": [
Lean 코어 라이브러리의 `List.Perm`이 순열을 귀납적으로 정의합니다. `open scoped List`를 해 두면 `List.Perm l₁ l₂`를 `l₁ ~ l₂`로 쓸 수 있습니다.
],
  "Permutation": [
```lean
-- `List.Perm l₁ l₂`를 `l₁ ~ l₂`로 쓸 수 있게 합니다.
open scoped List

#print List.Perm
```

#output(severity: "information", ```
inductive List.Perm.{u} : {α : Type u} → List α → List α → Prop
number of parameters: 1
constructors:
List.Perm.nil : ∀ {α : Type u}, [] ~ []
List.Perm.cons : ∀ {α : Type u} (x : α) {l₁ l₂ : List α}, l₁ ~ l₂ → x :: l₁ ~ x :: l₂
List.Perm.swap : ∀ {α : Type u} (x y : α) (l : List α), y :: x :: l ~ x :: y :: l
List.Perm.trans : ∀ {α : Type u} {l₁ l₂ l₃ : List α}, l₁ ~ l₂ → l₂ ~ l₃ → l₁ ~ l₃
```)
],
  "연습문제 Permutation_properties": body => exercise(stars: 2, name: "Permutation_properties", manual: true, body),
  "순열 2": [
`List.Perm` 관계가 가져야 할 바람직한 성질들을 생각해 보고, 자연어로, 혹은 Lean과 자연어를 섞어서 비형식적으로 적어 보세요. 시작에 도움이 되도록 네 가지를 들어 보겠습니다.
],
  "순열 3": [
이제 Lean 코어 라이브러리에 있는 순열에 관한 정리를 살펴봅시다. Lean에는 조건에 맞는 정리를 찾아 주는 명령이 따로 없으므로, 라이브러리 문서에서 `List.Perm` 네임스페이스와 이름이 `List.perm_`으로 시작하는 정리들을 훑어보세요. 편집기에서 `List.Perm.`까지 입력해 자동 완성 목록을 보아도 됩니다.
],
  "순열 4": none,
  "순열 5": [
위에 적은 성질 가운데 Lean 라이브러리 개발자들이 이미 정리로 증명해 둔 것은 무엇인가요? 여기에 답하세요.
],
  "manual_grade_for_Permutation_properties": none,
  "butterfly": ```lean
example (b u t e r f l y : Nat) :
    [b, u, t, t, e, r] ++ [f, l, y] ~ [f, l, u, t, t, e, r] ++ [b, y] := by
```,
  "순열 6": [
양쪽에서 `[u, t, t, e, r]`을 하나로 묶어 봅시다. `change e` 택틱은 목표를 `e`로 바꿉니다. 목표와 `e`는 _정의상 같아야_ 하는데, 여기서는 둘이 같은 항으로 평가된다는 뜻입니다. Lean에서 `++`는 왼쪽으로 결합하므로 `[b] ++ [u, t, t, e, r] ++ [f, l, y]`는 `([b] ++ [u, t, t, e, r]) ++ [f, l, y]`입니다.
],
  "순열 7": ```lean
  change [b] ++ [u, t, t, e, r] ++ [f, l, y] ~ [f, l] ++ [u, t, t, e, r] ++ [b, y]
```,
  "순열 8": ```lean
  generalize [u, t, t, e, r] = utter
```,
  "순열 9": ```lean
  change [b] ++ utter ++ ([f, l] ++ [y]) ~ [f, l] ++ utter ++ [b, y]
  generalize [f, l] = fl
```,
  "순열 10": ```lean
  rw [List.append_assoc fl utter [b, y]]
```,
  "순열 11": ```lean
  apply List.Perm.trans (l₂ := fl ++ ([y] ++ ([b] ++ utter)))
  · rw [← List.append_assoc fl [y] ([b] ++ utter)]
    exact List.perm_append_comm
```,
  "순열 12": ```lean
  · apply List.Perm.append_left
```,
  "순열 13": ```lean
    apply List.Perm.trans (l₂ := utter ++ ([y] ++ [b]))
    · rw [← List.append_assoc [y] [b] utter]
      exact List.perm_append_comm
    · apply List.Perm.append_left
```,
  "순열 14": ```lean
      apply List.Perm.swap
```,
  "연습문제 permut_example": body => exercise(stars: 3, name: "permut_example", body),
  "순열 15": [
라이브러리의 순열 규칙들을 이용해 다음 정리를 증명하세요. 아래의 `#check` 명령들은 쓸모 있는 보조정리에 대한 힌트입니다. 이것들이 모두 필요하지는 않으며, 어떤 방법으로 접근하느냐에 따라 더 유용한 보조정리가 달라질 것입니다. 원한다면 라이브러리 문서에서 다른 보조정리를 찾아보세요. (Lean에서는 `::`가 `++`보다 우선순위가 높으므로, 진술에 괄호를 넣어 `5 :: 6 :: (a ++ b)`처럼 썼습니다.)
],
  "permut_example": ```lean
#check List.Perm.cons
#check List.Perm.trans
#check List.Perm.refl
#check List.perm_append_comm
#check List.append_assoc
#check List.append_nil
#check List.cons_append

theorem permut_example (a b : List Nat) :
    5 :: 6 :: (a ++ b) ~ (5 :: b) ++ (6 :: (a ++ [])) := by
  sorry
```,
  "연습문제 not_a_permutation": body => exercise(stars: 2, name: "not_a_permutation", body),
  "not_a_permutation": ```lean
#check List.Perm.cons_inv
#check List.singleton_perm

theorem not_a_permutation : ¬ [1, 1] ~ [1, 2] := by
  sorry
```,
  // maybe_swap의 정확성
  "maybe_swap_perm": ```lean
theorem maybeSwap_perm (al : List Nat) : al ~ maybeSwap al := by
  -- 수업 시간에 풀이함
  unfold maybeSwap
  match al with
  | [] => exact List.Perm.nil
  | [a] => exact List.Perm.refl [a]
  | a :: b :: ar =>
    bdestruct (a > b)
    apply List.Perm.swap
```,
  "first_le_second": ```lean
def FirstLeSecond (al : List Nat) : Prop :=
  match al with
  | a :: b :: _ => a ≤ b
  | _ => True

theorem maybeSwap_correct (al : List Nat) :
    al ~ maybeSwap al ∧ FirstLeSecond (maybeSwap al) := by
  constructor
  · apply maybeSwap_perm
  · -- 수업 시간에 풀이함
    unfold maybeSwap
    match al with
    | [] | [_] => trivial
    | a :: b :: ar =>
      bdestruct (a > b) <;> simp only [FirstLeSecond] <;> lia
```,
  // inversion 택틱
  "inversion 택틱 1": [
`LF.CustomTactics`에 정의된 `inversion h` 택틱은 가설 `h`에서 정보를 아주 잘 뽑아내기 때문에, 그 뒤에는 `h`가 완전히 쓸모없어져서 문맥에서 지워 버려도 될 때가 있습니다. `inversion +clear h`가 그렇게 합니다. 또 `inversion`은 보통 몇 가지 등식을 만들어 내니, `subst_vars`까지 해 버리면 어떨까요? `inv` 택틱이 바로 그 일을 합니다. (간단한 경우에는 `cases h`도 같은 일을 합니다.)
],
  "inv": ```lean
-- `inversion` 뒤에 가설을 지우고(`+clear`) 생긴 등식을 모두 치환합니다(`subst_vars`).
scoped macro "inv " h:ident : tactic =>
  `(tactic| (inversion +clear $h:ident <;> subst_vars))
```,
  "연습문제 Forall_perm": body => exercise(stars: 3, name: "forall_perm", body),
  "inversion 택틱 2": [
Lean 라이브러리에서는 #xlink(<lf-Logic>)[Logic]에서 정의한 `List.All` 같은 술어 대신 `∀ x ∈ al, f x`처럼 리스트의 원소에 대한 한정 기호로 이 성질을 나타냅니다. 이 보조정리를 귀납법으로 증명하세요. 무엇에 대해 귀납법을 쓸지는 직접 정해야 합니다. `al`, `bl`, `al ~ bl` 등이 후보입니다.
],
  "Forall_perm": ```lean
theorem forall_perm {α : Type} (f : α → Prop) (al bl : List α)
    (h : al ~ bl) (hf : ∀ x ∈ al, f x) : ∀ x ∈ bl, f x := by
  sorry
```,
  // 요약: 비교와 순열
  "요약: 비교와 순열 1": ```lean
end VFA.Perm
```,
)

#perm(..side(ids, parts, tokens: tokens))

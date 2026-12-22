import SFLMeta

import LF.IndProp

open Verso.Genre Manual
open SFLMeta

#doc (Manual) "Automation: 더 많은 자동화" =>
%%%
tag := "Automation"
htmlSplit := .never
file := "Automation"
%%%

::::full
지금까지는 Lean의 택틱 기능 가운데 손으로 직접 하는 부분만 사용했습니다. 이 장에서는 Lean의 강력한 자동화 기능을 몇 가지 더 배웁니다. {tactic}`try`와 {tactic}`repeat` 같은 택틱 조합자, {tactic}`lia` 같은 결정 절차, 그리고 {tactic}`simp`를 이용한 자동 단순화가 그것입니다. 이 기능들을 Lean의 메타프로그래밍 기능과 함께 쓰면 몇몇 증명을 깜짝 놀랄 만큼 짧게 만들 수 있습니다! 제대로 쓰면 증명을 유지 보수하기도 쉬워지고, 바탕에 깔린 정의가 바뀌어도 쉽게 깨지지 않는 증명을 만들 수 있습니다.

출발점으로 삼을 예제는 다음 증명입니다. {ref "IndProp"}[IndProp] 장에 나왔던 증명을 몇 군데만 조금 고쳐서 다시 가져왔습니다. 이 증명을 여러 단계에 걸쳐 단순하게 만들어 보겠습니다.
::::

::::terse
Consider the proof below. Notice all the repetition and near-repetition...
::::

```lean
theorem Perm3_In_old (α : Type) (x : α) (l₁ l₂ : List α)
    (hPerm : Perm3 l₁ l₂) (hIn : x ∈ l₁) : x ∈ l₂ := by
  induction hPerm with
  | swap12 =>
    rw [List.mem_cons, List.mem_cons, List.mem_cons] at *
    obtain h | h | h | h := hIn
    . right; left; assumption
    . left; assumption
    . right; right; left; assumption
    . contradiction
  | swap23 =>
    rw [List.mem_cons, List.mem_cons, List.mem_cons] at *
    obtain h | h | h | h := hIn
    . left; assumption
    . right; right; left; assumption
    . right; left; assumption
    . contradiction
  | trans _ _ ih₁₂ ih₂₃ =>
    apply ih₂₃; apply ih₁₂; apply hIn
```

이 장에서는 이 증명을 18줄가량에서 한 줄로 줄여 줄 택틱들을 소개합니다.

# {tactic}`lia` 택틱

::::full
{tactic}`lia` 택틱은 _선형 정수 산술_에 대한 결정 절차를 구현합니다. 선형 정수 산술이란 자연수와 정수에 대한 선형 제약 조건을 원자로 삼는 명제 논리식들을 말합니다. 이것은 1차 논리({ref "Logic"}[Logic] 장 참고)에서 연결사와 양화사를 산술의 구성 요소에만 쓰도록 제한해서 얻는 부분 체계와 정확히 같습니다.

목표가 다음 요소로 이루어진 전칭 양화된 논리식이라면

  - 수 상수, 덧셈(`+`와 `succ`), 뺄셈(`-`와 `pred`), 상수 곱셈

  - 동등성(`=`와 `≠`)과 순서(`≤`와 `<`)

  - 논리 연결사 `∧`, `∨`, `¬`, `→`

{tactic}`lia`를 호출했을 때 목표가 해결되거나, 목표가 실제로 거짓이어서 실패하거나 둘 중 하나입니다. 즉 이 범위 안에서 {tactic}`lia`는 완전한 결정 절차입니다. {tactic}`lia`는 목표와 함께 지역 문맥에 이미 있는 가설도 모두 고려해서 추론합니다. 각 가설은 마치 목표 안에 `→`의 전건으로 적혀 있었던 것과 똑같이 쓰입니다.

이 범위를 벗어나면 {tactic}`lia`는 목표가 참이어도 실패할 수 있습니다. 예를 들어 `n * n ≥ n`은 상수와 변수가 아니라 변수 두 개를 서로 곱하므로 여기에 해당합니다. 이런 실패는 {tactic}`lia`가 목표를 판정하지 못했다는 뜻일 뿐, 목표가 거짓이라는 뜻은 아닙니다. 참고로 {tactic}`lia`는 실패할 때 {tactic}`grind`라는 다른 택틱을 언급하기도 합니다. 이것은 {tactic}`lia`를 포괄하는 더 강력한 택틱이지만, 여기서는 사용하지 않겠습니다.

목표나 가설 가운데 이런 산술 요소로 만들어지지 않은 것은 — `x ∈ l` 같은 임의의 명제도 포함해서 — {tactic}`lia`가 그저 불투명한 원자로 취급합니다. 그래서 {tactic}`lia`는 산술이 전혀 들어 있지 않은 순수한 명제 목표도 해결할 수 있습니다. 단, 그런 원자들이 `∧`, `∨`, `¬`, `→`로만 조합되어 있어야 합니다.
::::

```lean
example (m n o p : Nat) :
    m + n ≤ n + o ∧ o + 3 = p + 3 →
    m ≤ p := by
  lia

example (m n : Nat) :
    m + n = n + m := by
  lia

example (m n p : Nat) :
    m + (n + p) = m + n + p := by
  lia

example (a b c d : Prop) :
    (a → b) → (b → c) → (c → d) → (a → d) := by
  lia

example (α : Type) (x : α) (l₁ l₂ l₃ : List α)
  (h₁ : x ∈ l₁ → x ∈ l₂) (h₂ : x ∈ l₂ → x ∈ l₃) : x ∈ l₁ → x ∈ l₃ := by
  lia
```

{tactic}`lia` 택틱은 앞에서 본 {name}`Perm3.In` 예제의 여러 경우를 해결할 수 있습니다.

```lean
theorem Perm3_In_better_with_lia (α : Type) (x : α) (l₁ l₂ : List α)
    (hPerm : Perm3 l₁ l₂) (hIn : x ∈ l₁) : x ∈ l₂ := by
  induction hPerm with
  | swap12 =>
    rw [List.mem_cons, List.mem_cons, List.mem_cons] at *
    obtain h | h | h | h := hIn
    /- `lia`는 기본적인 산술뿐 아니라 논리에 관한 단순한 사실로
      이루어진 목표도 해결할 수 있습니다. -/
    . lia -- 원래는 right; left; assumption
    . lia -- 원래는 left; assumption
    . lia -- 원래는 right; right; left; assumption
    . lia -- 원래는 contradiction
  | swap23 =>
    rw [List.mem_cons, List.mem_cons, List.mem_cons] at *
    obtain h | h | h | h := hIn
    . lia -- 원래는 left; assumption
    . lia -- 원래는 right; right; left; assumption
    . lia -- 원래는 right; right; assumption
    . lia -- 원래는 contradiction
  | trans _ _ ih₁₂ ih₂₃ =>
    lia -- 원래는 apply ih₂₃; apply ih₁₂; apply hIn
```

# 택틱 조합자

::::full
{ref "Induction"}[Induction] 장에서는 {tactic}`<;>` 조합자를 써서 증명의 모든 하위 목표에 같은 택틱을 적용하는 방법을 보았습니다. 기억을 되살리기 위해 다음 예를 봅시다. 여기서 `b`와 `c`에 대한 {tactic}`cases`는 각각 하위 목표를 두 개씩 남기는데, 이 하위 목표들은 모두 똑같은 방법으로 해결됩니다.
::::

::::terse
Recall the `<;>` combinator...
::::

```lean
example (b c : Bool) : (b && c) = (c && b) := by
  cases b <;> cases c <;> rfl
```

이 조합자를 쓰면 `Perm3` 증명을 더 단순하게 만들 수 있습니다.

```lean
theorem Perm3_In_better_with_lia_semi (α : Type) (x : α) (l₁ l₂ : List α)
    (hPerm : Perm3 l₁ l₂) (hIn : x ∈ l₁) : x ∈ l₂ := by
  induction hPerm with
  | swap12 =>
    rw [List.mem_cons, List.mem_cons, List.mem_cons] at * <;> lia
  | swap23 =>
    rw [List.mem_cons, List.mem_cons, List.mem_cons] at * <;> lia
  | trans _ _ ih₁₂ ih₂₃ => lia
```

::::full
Lean이 제공하는 조합자는 `<;>`만이 아닙니다. 일반적으로 조합자를 쓰면 작은 택틱들을 엮어 새로운 택틱을 만들 수 있습니다. 조합자에 익숙해지려면 약간의 노력이 필요하지만, 일단 익숙해지면 지루하고 반복적인 세부 사항에 파묻히지 않고도 더 복잡한 정의와 더 흥미로운 성질로 나아갈 수 있습니다.
::::

:::dev "Benjamin Pierce (bcpierce00)"
```
INCOMING BOCHUM MATERIAL summarized by Claude (old/bochum-lf-updates/AltAuto.v): the
   Bochum LF updates extend AltAuto's discussion of the sequencing
   tactical with new material on Rocq's "local form with `..`":

     T; [T1 .. | Tn]

   which applies T1 to the first goal, Tn to the last, and T1 to all
   goals in between (variants: T; [T1 | .. | Tn] applies nothing in
   between; the `..` may also appear first, last, or alone).  The new
   material illustrates this by revisiting star_app from IndProp:

     Lemma star_app'': forall T (s1 s2 : list T) (re : reg_exp T),
       s1 =~ Star re ->
       s2 =~ Star re ->
       s1 ++ s2 =~ Star re.
     Proof.
       intros T s1 s2 re H1.
       remember (Star re) as re' eqn:Eq.
       induction H1
         as [|x'|s1 re1 s2' re2 Hmatch1 IH1 Hmatch2 IH2
             |s1 re1 re2 Hmatch IH|re1 s2' re2 Hmatch IH
             |re''|s1 s2' re'' Hmatch1 IH1 Hmatch2 IH2];
         [discriminate .. | intros H; apply H | idtac]. (* <=== *)
       (* MStarApp *)
       intros H1. rewrite <- app_assoc.
       apply MStarApp.
       + apply Hmatch1.
       + apply IH2.
         * apply Eq.
         * apply H1.
     Qed.

   (first shown in its long form with all seven cases spelled out, then
   shortened as above).  Bochum also adds a QUIETSOLUTION alternate
   solution to AltAuto's re_opt exercise that uses nested `..` lists
   instead of `try`, and rewords the introduction of `T; T'` to say
   simply that it is "equivalent to locally performing T' on all the
   subgoals".

   To incorporate: Lean has no direct analogue of the positional
   `[T1 .. | Tn]` goal-selector list; the closest idioms are
   case-labelled alternatives (`case ... =>`/`next`), `all_goals`,
   and `first`.  A future pass should decide whether to add a
   parallel discussion here (e.g. using `star_app` below, proving the
   six non-MStarApp cases uniformly) or to record the Rocq material
   as intentionally unported.
```
:::

## {tactic}`try` 조합자

::::full
처음으로 살펴볼 조합자는 {tactic}`try`입니다. `t`가 택틱이면 `try t`도 택틱인데, `t`와 똑같이 동작하되 `t`가 실패하면 `try t`는 (실패하는 대신) 아무것도 하지 않고 _성공_합니다.
::::

::::terse
The {tactic}`try` combinator swallows a tactic's failure.
::::

```lean
example {a : Prop} (h : a) : a := by
  try rfl -- 여기서 `rfl`은 실패하지만 `try`가 그 실패를 삼킵니다...
  exact h -- ...그래서 다른 방법으로 증명을 끝낼 수 있습니다.

example : 1 = 1 := by
  try rfl -- 여기서 `try rfl`은 그냥 `rfl`을 수행합니다
```

::::full
이처럼 완전히 손으로 하는 증명에서는 {tactic}`try`를 쓸 이유가 별로 없지만, {tactic}`<;>` 조합자와 함께 쓰면 아주 유용합니다.
::::

```lean
inductive Silly : Nat → Prop where
| mk1 {n : Nat} (h : n > 1) : Silly n
| mk2 {n : Nat} (h : 1 ∈ []) : Silly n
| mk3 {n : Nat} (h : ∃ m, n = m + 2) : Silly n

example {n : Nat} (h : Silly n) : n ≠ 1 := by
  inversion h with
  | mk1 => lia
  | mk2 => contradiction
  | mk3 => lia
```

::::full
여기서 {tactic}`lia` 택틱으로 이 목표들 중 일부는 끝낼 수 있지만 전부를 끝낼 수는 없습니다. 그래서 이 증명을 더 간결하게 쓰면 다음과 같습니다.
::::

::::terse
The {tactic}`try` and {tactic}`<;>` combinators used together allow you to apply a tactic to some,
but not all, goals...
::::

```lean
example {n} (h : Silly n) : n ≠ 1 := by
  cases h <;> try lia
  -- `lia`는 `1 ∈ []`가 불가능하다는 것을 모르지만,
  -- `contradiction`을 쓰면 됩니다
  contradiction
```

{tactic}`try`를 쓰면 {name}`Perm3.In` 예제를 더 단순하게 만들 수 있습니다.

```lean
theorem Perm3_In_better_with_try (α : Type) (x : α) (l₁ l₂ : List α)
    (hPerm : Perm3 l₁ l₂) (hIn : x ∈ l₁) : x ∈ l₂ := by
  induction hPerm with
    (try rw [List.mem_cons, List.mem_cons, List.mem_cons] at * <;> lia)
  | trans => lia
```

`try lia <;> try rw [...] <;> lia`는 동작하지 _않는다는_ 점에 유의하세요. `<;>`가 단락(short circuit) 방식으로 동작하기 때문입니다. 첫 번째 `lia`가 실패하면 나머지 부분이 실행되지 않으므로 `try rw [...]`는 끝내 실행되지 않습니다. (`try lia <;> ...`는 `try (lia <;> (...))`로 파싱되며, 이 경우 실패를 잡아내는 것은 가장 바깥쪽의 `try`입니다.) 이 문제의 해결책은 뒤에서 살펴보겠습니다.

```lean +error (name := Perm3_try)
example (α : Type) (x : α) (l₁ l₂ : List α)
    (hPerm : Perm3 l₁ l₂) (hIn : x ∈ l₁) : x ∈ l₂ := by
  induction hPerm <;> try lia <;>
    try rw [List.mem_cons, List.mem_cons, List.mem_cons] at * <;> lia
```

```leanOutput Perm3_try
unsolved goals
case swap12
α : Type
x : α
l₁ l₂ : List α
x✝ y✝ z✝ : α
hIn : x ∈ [x✝, y✝, z✝]
⊢ x ∈ [y✝, x✝, z✝]

case swap23
α : Type
x : α
l₁ l₂ : List α
x✝ y✝ z✝ : α
hIn : x ∈ [x✝, y✝, z✝]
⊢ x ∈ [x✝, z✝, y✝]
```

## {tactic}`repeat` 조합자

{tactic}`repeat` 조합자는 다른 택틱 하나나 괄호로 묶은 택틱 나열을 받아서, 그것이 실패할 때까지 계속 적용합니다.

다음은 {tactic}`repeat`를 써서 {lean}`10`이 긴 리스트 안에 있음을 증명하는 예입니다.

```lean
example : 10 ∈ [1, 2, 3, 4, 5, 6, 7, 8, 9, 10] := by
  repeat
    rw [List.mem_cons]
    try left; rfl
    -- `try`를 붙여 이 단계를 건너뛸 수 있게 합니다. `left; rfl`이
    -- 성공하는 마지막 반복에서는 이것이 꼭 필요합니다
    try right
```

::::full
`repeat t` 택틱은 절대 실패하지 않습니다. 택틱 `t`를 원래 목표에 적용할 수 없으면 `repeat t`는 목표를 전혀 바꾸지 않은 채 _성공_합니다(즉, 0번 반복합니다).

```lean
example : 10 ∈ [1, 2, 3, 4, 5, 6, 7, 8, 9, 10] := by
  -- 이 줄은 아무 일도 하지 않습니다
  repeat lia
  repeat
    rw [List.mem_cons]
    try left; rfl
    try right
```
::::

::::full
`repeat t` 택틱은 `t`를 적용하는 횟수에 아무런 상한이 없습니다. `t`가 _항상_ 성공하는(그리고 무언가를 진척시키는) 택틱이라면 `repeat t`는 영원히 반복합니다.
::::

::::terse
The {tactic}`repeat` combinator can loop forever.
::::

```lean +error
example (m n : Nat) : m + n = n + m := by
  /- 다음 줄의 주석을 풀면 무한 루프가 일어나는 것을 볼 수 있습니다. 그런
     다음에는 Lean이 다시 말을 듣게 하려면 도로 주석 처리해야 합니다. -/
  -- repeat rewrite [Nat.add_comm]
```

::::full
잠깐만요, 방금 Lean에서 무한 루프를 작성한 건가요?!?!

어떤 의미에서는 그렇습니다.

Lean의 항 언어에서 평가는 반드시 종료하도록 보장되지만, _택틱_의 평가는 그렇지 않습니다. 하지만 그렇다고 Lean의 논리적 일관성이 깨지지는 않습니다. {tactic}`repeat`를 비롯한 택틱들이 하는 일은 Lean이 증명을 구성하도록 안내하는 것이기 때문입니다. 구성 과정이 발산한다면(즉, 종료하지 않는다면) 그것은 잘못된 증명을 구성했다는 뜻이 아니라, 그저 증명을 구성하는 데 아예 실패했다는 뜻일 뿐입니다.
::::

## {tactic}`first` 조합자

::::full
{tactic}`first` 조합자는 택틱 나열을 받아서 순서대로 시도하다가, 처음으로 성공한 택틱에서 멈춥니다. 다음은 시시한 예입니다.
::::

::::terse
The {tactic}`first` combinator applies the first successful tactic in a list:
::::

```lean
example (n m : Nat) : n * (m + 1) = n * m + n := by
  first | rfl | left | lia | induction n
```

::::full
이 목표에서 {tactic}`rfl`과 {tactic}`left`는 성공하지 못하지만 {tactic}`lia`는 성공합니다. 그래서 {tactic}`first`는 {tactic}`lia`에서 멈추고 {tactic}`induction`은 시도하지 않습니다. {tactic}`try`와 마찬가지로 {tactic}`first`도 다른 조합자와 함께 쓸 때 가장 유용합니다. 예를 들어 앞에서 {tactic}`repeat`와 {tactic}`try`를 썼던 예제를 다음과 같이 다시 쓸 수 있습니다.
::::

::::terse
We can combine {tactic}`first` with {tactic}`repeat`:
::::

```lean
example : 10 ∈ [1, 2, 3, 4, 5, 6, 7, 8, 9, 10] := by
  repeat first
    | exact List.mem_cons_self
    | apply List.mem_cons_of_mem
```

::::dev "Mike Hicks (mwhicks1)"
It occurs to me having gotten this far that we could really use some
quizzes to test understanding of these various combinators to this
point.
::::

::::full
여기서 {tactic}`first` 택틱은 가능하면 {name}`List.mem_cons_self`를 적용해서 목표를 끝내려 하고, 그럴 수 없으면 `apply List.mem_cons_of_mem`을 수행해서 리스트의 다음 원소를 확인하는 단계로 넘어갑니다. 여기서는 순서가 중요하다는 점에 유의하세요! 만약 순서를 바꿔서 다음과 같이 썼다면 어떻게 될까요?

```lean +error
example : 10 ∈ [1, 2, 3, 4, 5, 6, 7, 8, 9, 10] := by
  repeat first
    | apply List.mem_cons_of_mem
    | exact List.mem_cons_self
  -- 증명할 수 없는 상태!
```

이 경우 목표 {lean}`10 ∈ [10]`에 이르면, 앞에서처럼 {name}`List.mem_cons_self`로 목표를 끝내는 대신 먼저 `apply List.mem_cons_of_mem`을 시도하게 되는데, 이것 역시 성공합니다. 그러면 목표 {lean}`10 ∈ []`가 남는데, 이것은 당연히 거짓입니다.
::::

{tactic}`first`를 쓰면 앞에서 {tactic}`try`를 쓸 때 겪었던 문제, 즉 첫 번째 실패에서 나머지 나열의 실행이 멈춰 버리는 문제를 해결할 수 있습니다.

```lean
theorem Perm3_In_better_with_first (α : Type) (x : α) (l₁ l₂ : List α)
    (hPerm : Perm3 l₁ l₂) (hIn : x ∈ l₁) : x ∈ l₂ := by
  induction hPerm <;>
    first
    | rw [List.mem_cons, List.mem_cons, List.mem_cons] at * <;> lia
    | lia
```

이제 {name}`Perm3.In` 예제가 꽤 짧아졌습니다! 여기서 더 나아질 수 있을까요?

# {tactic}`simp` 택틱

{tactic}`simp` 택틱은 Lean의 _단순화기_(simplifier)입니다. Lean에서 가장 강력한 도구 가운데 하나이며, 실제 Lean 개발 프로젝트에서도 아주 많이 쓰입니다.

::::full
이 택틱은 보조정리 집합을 이용해 대상(목표나 하나 이상의 가설, 또는 둘 다)을 거듭 재작성해서 단순화합니다. 각 단계에서 {tactic}`first`처럼 쓸 수 있는 보조정리를 모두 시도해 보고, 들어맞는 것을 {tactic}`rw`로 적용하며, 이 일을 어디에도 적용할 보조정리가 없을 때까지 {tactic}`repeat`처럼 반복합니다. {tactic}`repeat`와 마찬가지로, 재작성을 한 번도 적용하지 못하면 이 택틱은 곧바로 실패합니다("simp made no progress"). {tactic}`try` {tactic}`simp`처럼 아무것도 하지 않고 성공하는 일은 없습니다.
::::

::::terse
The tactic simplifies the target (the goal and/or one or more hypotheses)
by repeatedly rewriting it using a set of lemmas.
::::

::::full
{tactic}`simp` 택틱이 쓸 수 있는 보조정리 집합은 기본 집합에서 시작하며, `@[simp]`가 붙은 정리들을 포함하도록 확장할 수 있습니다. 사실 이 책 전체에 걸쳐 우리가 정의마다 작성해 온 특성화 보조정리들은 바로 이런 _단순화 보조정리_, Lean 프로그래머들이 흔히 부르는 이름으로는 _{tactic}`simp` 보조정리_의 예입니다. 다만 (지금까지는!) 그렇게 표시하지 않았을 뿐입니다.
::::

::::terse
The {tactic}`simp` tactic's available set of lemmas begins with a default set and can be extended
to include theorems labeled `@[simp]`.
Indeed, the characterizing lemmas we've been using for rewriting are
good ones to give to {tactic}`simp`, which is why they are also called _simplification lemmas_.
::::

```lean
namespace simp_lemmas_example

/- `add_zero`와 `add_succ`는 `+`에 대한 `simp` 보조정리입니다. -/
@[simp]
theorem add_zero (n : Nat) : n + 0 = n := by rfl

@[simp]
theorem add_succ (n m : Nat) : n + (m + 1) = (n + m) + 1 := by rfl
```

아래 예제에서는 특성화 보조정리로 손수 재작성하는 대신 {tactic}`simp`가 그 일을 자동으로 해 줍니다.

```lean
theorem add_succ_nested (n m : Nat) :
    n + (m + 1 + 1) = (n + m + 1) + 1 := by
  simp
```

::::full
{tactic}`simp`가 쓸 수 있는 보조정리 집합을 확장하는 또 다른 방법은 `simp [<theorems>]`처럼 보조정리를 명시적으로 나열하는 것입니다. {tactic}`simp`가 _그 보조정리들만_ 쓰게 하려면 `simp only [<theorems>]`를 쓰면 됩니다. {tactic}`rw`와 마찬가지로 {tactic}`simp`에 정의를 넘겨서 그 정의로 단순화하게 할 수도 있습니다.
::::

::::terse
Writing `simp only` applies {tactic}`simp` with only the provided theorems:
::::

```lean
theorem add_succ_nested_2 (n m : Nat) :
    n + (m + 1 + 1) = (n + m + 1) + 1 := by
  simp only [add_succ, add_zero]
```

{tactic}`simp`가 무엇을 하는지 알고 싶다면 {tactic}`simp?`를 실행하면 됩니다.

```lean (name := simp_output)
theorem add_succ_nested_3 (n m : Nat) :
    n + (m + 1 + 1) = (n + m + 1) + 1 := by
  simp?

end simp_lemmas_example
```

InfoView에는 다음과 같이 나타납니다.
```leanOutput simp_output
Try this:
  [apply] simp only [add_succ, Nat.add_zero, Nat.add_left_cancel_iff]
```

::::full
`[apply]` 버튼을 누르면 {tactic}`simp?`가 제안된 택틱으로 바뀝니다. {ref "UsingLean"}[UsingLean] 장에서 {tactic}`rw?`와 {tactic}`exact?`에 대해 권했던 것과 마찬가지로, 최종 증명 스크립트에서는 항상 이렇게 바꿔 두어야 합니다.

흥미롭게도 이 예에서 {tactic}`simp`는 위에서 우리가 추가한 것이 아니라 {lean}`Nat` 버전의 `add_zero`를 사용했고, 꼭 필요하지는 않은 {lean}`Nat.add_left_cancel_iff`까지 끌어왔음을 알 수 있습니다. 하지만 최소한의 조합은 아니더라도 이 조합으로 증명은 됩니다.

{tactic}`apply`나 {tactic}`rw`와 마찬가지로 {tactic}`simp`도 가설을 단순화할 수 있습니다. {tactic}`simp`를 `simp [<lemmas>] at h`처럼 호출하면 가설 `h`에 대해 단순화기를 실행합니다.
::::

::::terse
The `simp ... at ...` tactic simplifies in a hypothesis.
::::

```lean
example α x (l₁ l₂ l₃ : List α)
    (h₁ : x ∈ l₁ ++ l₂)
    (h₂ : x ∈ l₂ ++ l₃) :
    x ∈ l₁ ++ l₃ ∨ x ∈ l₂ := by
  simp at h₁; simp at h₂; simp; lia
```

다음과 같이 써도 똑같습니다.
```lean
example α x (l₁ l₂ l₃ : List α)
    (h₁ : x ∈ l₁ ++ l₂)
    (h₂ : x ∈ l₂ ++ l₃) :
    x ∈ l₁ ++ l₃ ∨ x ∈ l₂ := by
  simp at *; lia
```

::::terse
If we want to _mutually_ simplify everywhere, we can use {tactic}`simp_all`, which
simplifies in all hypotheses and in the goal at the same time.
::::

::::full
모든 곳을 _서로 맞물려_ 단순화하고 싶다면 {tactic}`simp_all`을 쓰면 됩니다. 이 택틱은 모든 가설과 목표를 동시에 단순화합니다. {tactic}`simp_all` 택틱은 `simp at *`와 같지 않습니다. 후자는 각 대상을 _독립적으로_ 단순화하는 반면, {tactic}`simp_all`은 여기에 더해 (단순화된) 가설들로 다른 가설과 목표를 단순화하게 하며, 이 과정을 전체가 함께 고정점에 이를 때까지 반복합니다.
::::

차이를 보여 주는 예를 하나 봅시다.

```lean +error (name := simp_at_star_fail)
example (a b : Nat) (h1 : a = 0) (h2 : a + b = 5) : b = 5 := by
  simp at *
```

이 증명은 다음 오류를 내며 실패합니다.

```leanOutput simp_at_star_fail
`simp` made no progress
```

하지만 {tactic}`simp_all`은 목표를 해결합니다.

```lean
example (a b : Nat) (h1 : a = 0) (h2 : a + b = 5) : b = 5 := by
  simp_all
```

{tactic}`simp_all`을 쓰면 `Perm3_In_shortest` 정리를 극적으로 단순하게 만들 수 있습니다.

```lean
theorem Perm3_In_shortest (α : Type) (x : α) (l₁ l₂ : List α)
    (hPerm : Perm3 l₁ l₂) (hIn : x ∈ l₁) : x ∈ l₂ := by
  induction hPerm <;> simp_all <;> lia
```

:::dev "Mike Hicks (mwhicks1)"
Should we add something like the following, to explain conditional rewrites?

Recall from {ref "Tactics"}[Tactics] that rewriting with a theorem `h₁ -> h₂ -> a = b` uses
`a = b` and leaves `h₁` and `h₂` as new subgoals. We can include such theorems
in {tactic}`simp`'s available set, too, but it handles the premises differently:
it tries to discharge `h₁`, `h₂` too, recursively, using {tactic}`simp` again (by default),
and only fires the rewrite if it succeeds.
If it can't discharge a premise, it just doesn't use that lemma.

Claude tested three variants of this against the real toolchain (`lake env lean`).
The `double_injective` lemma from `Tactics` doesn't actually work here: its conclusion is the
bare variable `n = m`, which isn't a usable rewrite pattern (simp lemmas need a real
compound term on the left), so `simp [double_injective]` fails outright with "simp made
no progress" before it ever gets anywhere near the `n.double = m.double` premise.

A conditional lemma that does have a proper compound left-hand side, like
`Nat.sub_add_cancel : n ≤ m -> m - n + n = m`, tells a cleaner three-part story. With
`hle : n ≤ m` in context:

```
example (n m : Nat) (hle : n ≤ m) : m - n + n = m := by
  simp [Nat.sub_add_cancel]        -- fails: "simp made no progress"

example (n m : Nat) (hle : n ≤ m) : m - n + n = m := by
  simp [Nat.sub_add_cancel, hle]   -- succeeds

example (n m : Nat) (hle : n ≤ m) : m - n + n = m := by
  simp_all [Nat.sub_add_cancel]    -- succeeds, without naming hle
```

The first case shows the discharge step only consults the active simp set (default set
plus whatever's explicitly listed) -- not arbitrary context hypotheses -- so `hle`
sitting right there doesn't help; simp just skips the lemma, exactly the "no error, no
leftover subgoal" behavior claimed above. The second shows discharge working once `hle`
is added to the set. The third previews `simp_all` (introduced a bit further down this
chapter): it folds every hypothesis into the active set automatically, so it discharges
the premise without `hle` being named at all. That third point makes this example worth
placing right here rather than after `simp_all` -- it's a preview, and it ties the two
sections together.
:::

## 관용적인 {tactic}`simp` 사용법

:::dev "Claude"
Worth tying this convention explicitly back to the fixpoint framing suggested near the
top of this section: a terminal `simp` is safe precisely because nothing downstream
depends on its exact resulting term -- only on whether it helped close the goal. A
nonterminal `simp` is risky because whatever manual tactic comes next (`cases h1 with |
inl h => ...` in the example below) depends on the specific shape `simp` leaves behind,
and that shape isn't a stable contract -- it can change as the simp set grows, since
`simp` just runs to whatever fixpoint the current lemma set produces. Saying that
explicitly might make the "why" land harder than jumping straight to the
terminal/nonterminal rule.
:::

::::full
{tactic}`simp`는 워낙 강력한 택틱이라서, Lean 커뮤니티에는 이 택틱을 적절히 쓰는 방법에 관한 관례가 여럿 생겼습니다. 그 가운데 하나가 _종결_(terminal) {tactic}`simp` 사용에 관한 관례입니다.

{tactic}`simp` 호출은 목표를 끝내는 마지막 택틱이거나, 그 뒤에 {tactic}`simp`나 {tactic}`lia` 같은 다른 자동 택틱("유연한" 택틱이라고도 합니다)만 이어질 때 종결 호출로 간주됩니다. 관용적인 Lean 코드에서는 {tactic}`simp`를 종결 위치가 아닌 곳에서 쓸 때 항상 `only` 한정자를 붙이고, 단순화에 쓰는 보조정리를 정확히 명시해야 합니다. `only` 없는 {tactic}`simp`는 종결 위치에서만 써야 합니다.

앞에서 본 예제에서 {tactic}`simp`는 그 뒤에 다른 {tactic}`simp`들과 {tactic}`lia`만 이어지므로 종결 위치에 쓰였습니다(따라서 괜찮습니다).

```lean
example α x (l₁ l₂ l₃ : List α)
    (h₁ : x ∈ l₁ ++ l₂)
    (h₂ : x ∈ l₂ ++ l₃) :
    x ∈ l₁ ++ l₃ ∨ x ∈ l₂ := by
  simp at h₁; simp at h₂; simp; lia
```

반면 {tactic}`lia`를 쓰지 않고 목표를 손으로 해결한다면, 다음 예제는 {tactic}`simp`를 종결 위치가 아닌 곳에서 쓰므로 좋지 않은 스타일로 여겨집니다.
::::

::::terse
Don't use {tactic}`simp` without `only` unless you're closing a goal or following with a flexible
tactic. The example below breaks this rule:
::::

```lean
example α x (l₁ l₂ l₃ : List α)
    (h₁ : x ∈ l₁ ++ l₂)
    (h₂ : x ∈ l₂ ++ l₃) :
    x ∈ l₁ ++ l₃ ∨ x ∈ l₂ := by
  simp at h₁; simp at h₂; simp
  cases h₁ with
  | inl h => left; left; exact h
  | inr h => right; exact h
```

::::full
{tactic}`simp`를 이렇게 쓰면 증명이 깨지기 쉽습니다. 라이브러리에 새 {tactic}`simp` 보조정리를 추가하면 가설과 목표가 단순화되는 방식이 바뀔 수 있기 때문입니다. {tactic}`simp`들 뒤에 이어지는 증명은 목표와 가설의 정확한 구조에 기대고 있으므로, 개발이 진행되면서 구조가 바뀌면 이런 변화 때문에 증명이 깨질 수 있습니다.
::::

::::terse
This usage of {tactic}`simp` is brittle and can break due to upstream changes.
::::

{tactic}`simp`들이 단순화에 어떤 정리를 쓰는지 명시하도록 고치면 이 증명의 스타일을 바로잡을 수 있습니다.

```lean
example α x (l₁ l₂ l₃ : List α)
    (h₁ : x ∈ l₁ ++ l₂)
    (h₂ : x ∈ l₂ ++ l₃) :
    x ∈ l₁ ++ l₃ ∨ x ∈ l₂ := by
  -- 여기서 *는 모든 가설과 목표를 대상으로 합니다
  simp only [List.mem_append] at *
  cases h₁ with
  | inl h => left; left; exact h
  | inr h => right; exact h
```

::::full
이렇게 `simp only`를 쓰는 편이 더 낫습니다. 새 {tactic}`simp` 보조정리를 추가해도 이 증명은 달라지지 않기 때문입니다.
::::

{tactic}`simp`를 올바르게 쓰는 방법에 관한 또 다른 규칙은 {tactic}`simp` 보조정리를 적절하게 정의하는 일과 관련이 있습니다.

::::full
Lean 라이브러리에서 `@[simp]` 속성(attribute)이 붙은 정리를 모두 모은 것이 그 라이브러리의 _simp 집합_이고, 어떤 식을 simp 집합의 정리를 모두 써서 거듭 단순화한 결과가 그 식의 _simp 정규형_입니다.

{tactic}`simp`를 쓰는 증명이 안정적이려면 simp 집합의 모든 정리가 이 정규형을 향해 나아가야 합니다. 그래서 라이브러리 설계자들은 흔히 정규형이 어떤 모양이기를 바라는지부터 정한 다음, 그에 맞춰 정리들을 정의합니다. 간단한 예로, 리스트의 simp 정규형은 {name}`List.append` 대신 `++` 표기법을 쓰는 쪽을 택합니다. 그래서 타입이 `List.append_eq {α : Type u} {as bs : List α} : as.append bs = as ++ bs`인 {tactic}`simp` 정리 {name}`List.append_eq`가 있습니다.

이 경우 {tactic}`simp` 정규형은 오른쪽에 나오고, 단순화가 필요한 식은 왼쪽에 나옵니다. 그러므로 이 정리는 왼쪽에서 오른쪽으로 단순화한다고 생각할 수 있습니다. 표준 라이브러리의 모든 {tactic}`simp` 보조정리가 오른쪽에 {tactic}`simp` 정규형을 두는 것은 아니지만, 모두 적용했을 때 {tactic}`simp` 정규형을 향해 나아갑니다.

이 교재와 이어지는 교재들에서는 {tactic}`simp` 보조정리를 정의할 때 이러한 왼쪽에서 오른쪽으로의 단순화 방향을 지키도록 주의하겠습니다.
::::

::::terse
Appropriately defined {tactic}`simp` lemmas simplify left to right.
::::

# {tactic}`trivial` 택틱

도구 상자에 마지막으로 넣어 둘 자동화 택틱은 {tactic}`trivial`입니다. 이 택틱은 현재 목표를 끝내기 위해 여러 가지 간단한 택틱({tactic}`rfl`이나 {tactic}`contradiction` 등)을 시도해 봅니다. 몇 가지 예를 봅시다.

```lean
example : 1 = 1 := by trivial
example : (1, 2).fst = 1 := by trivial
example (a b : Prop) : ¬ a → a → b := by intro h₁ h₂; trivial
```

# 사례 연구: 정규 표현식

::::full
이 장을 마무리하는 연습이자 앞에서 다룬 자동화 기법을 실제 증명에 써 보는 기회로, 정규 표현식 이론을 살펴보면서 마지막에는 펌핑 보조정리의 증명까지 나아가 보겠습니다.
::::

## 정의

::::full
정규 표현식은 문자열의 집합을 기술하는 형식 언어입니다. 그 구문은 다음과 같이 정의됩니다.
::::

```lean
inductive RegExp (α : Type) : Type where
  | EmptySet
  | EmptyStr
  | Char (c : α)
  | App (r1 r2 : RegExp α)
  | Union (r1 r2 : RegExp α)
  | Star (r : RegExp α)
deriving BEq, DecidableEq, Repr

-- r1.App r2처럼 점으로 이어 붙인 메서드 호출 꼴로 출력되지 않게 합니다
attribute [pp_nodot] RegExp.Char RegExp.App RegExp.Union RegExp.Star

namespace RegExp
```

이 정의가 _다형적_이라는 점에 유의하세요. `RegExp α`의 정규 표현식은 `α`에서 뽑은 문자로 이루어진 문자열을 기술하며, 이 연습에서는 그런 문자열을 `α`의 원소로 이루어진 _리스트_로 표현합니다.

::::full
(기술적인 여담: 타입 `α`가 유한할 것을 요구하지 않는다는 점에서 표준적인 관행과 조금 다릅니다. 그 결과 정규 표현식 이론이 다소 달라지지만, 지금의 목적에서는 그 차이가 중요하지 않습니다.)
::::

::::dev "Daniel Sainati (dsainati1)"
CH: Do you mean here that this is different because the inductive type doesn't specify α is finite? In Lean the convention is for inductives not to carry Prop-valued typeclass assumptions, enforcing this only at the theorems that use them. So this could give off a slightly wrong impression.
DHS: @bcpierce00 What was the purpose of this aside in the original Rocq text? Does it make sense to keep here?
::::

정규 표현식이 어떤 문자열과 _매치_되는 때를 정의하여 정규 표현식과 문자열을 연결합니다.

:::dev "Mike Hicks (mwhicks1)"
It would be convenient to declare the variables below so that inline prose
throughout the rest of this section can use `α`, `x`, `s`, `s₁`, `s₂`, `s₃`,
`ss`, `re`, `re₁`, and `re₂` without repeating their type annotations, but the
same problem described in {ref "Logic"}[Logic] applies: an unused `variable`
is silently added to the local context in basically every proof from here on,
even when the theorem never mentions it, which makes theorem hover-overs in
the HTML book unusable. Until we have a way to declare variables visible only
for inline prose (rather than for every `lean` block), we leave this
commented out:

```
-- variable
--   (α : Type)
--   (x : α)
--   (s s₁ s₂ s₃ : List α)
--   (ss : List (List α))
--   (re re₁ re₂ : RegExp α)
```
:::

비형식적으로는 다음과 같습니다.

  - 정규 표현식 {lean}`EmptySet`은 어떤 문자열과도 매치되지 않습니다.

  - {lean}`EmptyStr`은 빈 문자열 {lean}`[]`와 매치됩니다.

  - `Char x`는 문자 하나짜리 문자열 `[x]`와 매치됩니다.

  - `re₁`이 `s₁`과 매치되고 `re₂`가 `s₂`와 매치되면, `App re₁ re₂`는 `s₁ ++ s₂`와 매치됩니다.

  - `re₁`과 `re₂` 중 적어도 하나가 `s`와 매치되면, `Union re₁ re₂`는 `s`와 매치됩니다.

  - 마지막으로, 어떤 문자열 `s`를 문자열들의 나열을 이어 붙인 `s = s₁ ++ ... ++ sₖ`로 쓸 수 있고 식 `re`가 각 문자열 `sᵢ`와 매치되면, `Star re`는 `s`와 매치됩니다.

    특히 문자열들의 나열은 비어 있을 수도 있으므로, `re`가 무엇이든 `Star re`는 항상 빈 문자열 {lean}`[]`와 매치됩니다.

이 직관은 규칙들의 집합으로 쉽게 옮길 수 있습니다. 여기서 `re`가 `s`와 매치된다는 것을 `s =~ re`로 적습니다.

```display +centered
        ─────────────── (mEmpty)
        [] =~ EmptyStr

        ─────────────── (mChar)
        [x] =~ (Char x)

    s₁ =~ re₁     s₂ =~ re₂
  ─────────────────────────── (mApp)
  (s₁ ++ s₂) =~ (App re₁ re₂)

           s₁ =~ re₁
    ───────────────────── (mUnionL)
    s₁ =~ (Union re₁ re₂)

           s₂ =~ re₂
    ───────────────────── (mUnionR)
    s₂ =~ (Union re₁ re₂)

      ──────────────── (mStar0)
      [] =~ (Star re)

s₁ =~ re     s₂ =~ (Star re)
──────────────────────────── (mStarApp)
  (s₁ ++ s₂) =~ (Star re)
```

이는 다음 귀납적 정의에 그대로 대응합니다.

```lean
inductive ExpMatch {α : Type} : List α → RegExp α → Prop where
  | mEmpty : ExpMatch [] EmptyStr
  | mChar (c : α) : ExpMatch [c] (Char c)
  | mApp (s₁ s₂ : List α) {re₁ re₂ : RegExp α}
         (h₁ : ExpMatch s₁ re₁) (h₂ : ExpMatch s₂ re₂)
       : ExpMatch (s₁ ++ s₂) (App re₁ re₂)
  | mUnionL (s₁ : List α) {re₁ re₂ : RegExp α}
            (h₁ : ExpMatch s₁ re₁) : ExpMatch s₁ (Union re₁ re₂)
  | mUnionR (s₂ : List α) {re₁ re₂ : RegExp α}
            (h₂ : ExpMatch s₂ re₂) : ExpMatch s₂ (Union re₁ re₂)
  | mStar0 (re : RegExp α) : ExpMatch [] (Star re)
  | mStarApp (s₁ s₂ : List α) {re : RegExp α}
             (h₁ : ExpMatch s₁ re) (h₂ : ExpMatch s₂ (Star re))
           : ExpMatch (s₁ ++ s₂) (Star re)
open ExpMatch

infix:40 " =~ " => ExpMatch
```

::::quiz
비형식적 정의에 있던 다음 조항이...

  > "식 `EmptySet`은 어떤 문자열과도 매치되지 않는다."

... 위의 정의에는 명시적으로 반영되어 있지 않다는 점에 주목하세요. 무언가를 추가해야 할까요?

(A) 예, 이를 위한 규칙을 추가해야 합니다.

(B) 아니요, 다른 규칙 중 하나가 이미 이 경우를 다룹니다.

(C) 아니요, 규칙이 _없다는_ 것 자체가 바로 우리가 원하는 동작을 만들어 냅니다.

:::quizSolution
```lean
example α (s: List α) : ¬ (s =~ EmptySet) := by
  intro contra; inversion contra
```
:::
::::

::::full
이 규칙들이 이 절 처음에 제시한 직관과 _완전히_ 같지는 않다는 점에 주목하세요. 첫째, 어떤 문자열도 {name}`EmptySet`과 매치되지 않는다고 명시적으로 진술하는 규칙을 넣을 필요가 없습니다. 실제로 귀납적 정의의 구문은 그런 "부정 규칙"을 아예 _허용하지_ 않습니다. 그저 {name}`EmptySet`이 어떤 문자열과 매치되게 만드는 규칙을 하나도 넣지 않았을 뿐입니다.

둘째, {name}`Union`과 {name}`Star`에 대해 제시한 직관은 각각 두 개의 생성자, 즉 {name}`mUnionL` / {name}`mUnionR`와 {name}`mStar0` / {name}`mStarApp`에 대응합니다. 이렇게 한 결과는 원래 직관과 논리적으로 동치이지만 Lean에서 쓰기에는 더 편리합니다. {name}`ExpMatch`의 재귀적 출현이 생성자의 직접적인 인자로 주어지므로 증거에 대한 귀납법을 수행하기가 더 쉽기 때문입니다. (아래 연습문제에서는 귀납적 선언에 주어진 생성자들이, 직관을 더 문자 그대로 옮겼을 때 나오는 생성자들과 실제로 동치임을 증명합니다.)

몇 가지 예로 이 규칙들을 살펴봅시다.
::::

## 예제

```lean
example : [1] =~ Char 1 := by
  apply mChar

example : [1, 2] =~ App (Char 1) (Char 2) := by
  apply mApp [1] <;> constructor
```

::::full
마지막 예제에서 {name}`mApp`을 문자열 `[1]`에 직접 적용했다는 점에 주목하세요. 목표에 `[1] ++ [2]`가 아니라 `[1, 2]`가 나와 있으므로, Lean이 문자열을 어떻게 나눌지 스스로 알아낼 수 없기 때문입니다.

{tactic}`inversion`을 사용하면 어떤 문자열이 정규 표현식과 매치되지 _않음_을 보일 수도 있습니다.
::::

```lean
example : ¬([1, 2] =~ Char 1) := by
  intro contra; inversion contra
```

정규 표현식을 적을 때 쓸 보조 함수를 정의할 수도 있습니다. `reg_exp_of_list` 함수는 인자로 받은 문자열과 정확히 매치되는 정규 표현식을 만들어 냅니다.

```lean
def reg_exp_of_list {α} (l : List α) :=
  match l with
  | [] => EmptyStr
  | x :: l' => App (Char x) (reg_exp_of_list l')

example : [1, 2, 3] =~ reg_exp_of_list [1, 2, 3] := by
  apply mApp [1]; constructor
  apply mApp [2]; constructor
  apply mApp [3]; constructor
  constructor
```

:::::full
::::exercise (rating := 1) (name := "regexp_match_of_list")
간단한 연습으로, 모든 리스트가 자기 자신의 `reg_exp_of_list`와 매치됨을 증명하세요.

```lean
theorem regexp_match_of_list α (l : List α) : l =~ reg_exp_of_list l := by
  solution!
    induction l with
    | nil => constructor
    | cons hd tl ih =>
      simp only [reg_exp_of_list]
      have h : hd :: tl = [hd] ++ tl := by simp
      rw [h]
      constructor; constructor; assumption
```
:::gradeTheorem 1 regexp_match_of_list
:::
::::

:::::

::::full
{name}`ExpMatch`에 대한 일반적인 사실을 증명할 수도 있습니다. 예를 들어 다음 보조정리는 `re`와 매치되는 모든 문자열 `s`가 `Star re`와도 매치됨을 보여 줍니다.
::::

::::terse
Something more interesting:
::::

```lean
theorem MStar1 α s (re : RegExp α) (h : s =~ re) : s =~ Star re := by
  workinclass!
    rw [← List.append_nil s]
    constructor
    . assumption
    . constructor
```

:::::full
(정리의 목표를 {name}`mStarApp`이 기대하는 모양 그대로 바꾸기 위해 {name}`List.append_nil`을 사용했다는 점에 유의하세요.)

다음 보조정리들은 이 절 처음에 제시한 매치에 대한 직관을 형식적인 귀납적 정의로부터 얻어 낼 수 있음을 보여 줍니다.
:::::
:::::full
::::exercise (rating := 1) (name := "EmptySet_is_empty")

```lean
theorem EmptySet_is_empty α (s : List α) : ¬(s =~ EmptySet) := by
  solution!
    intro h
    inversion h
```
:::gradeTheorem 1 EmptySet_is_empty
:::
::::
:::::

:::::full
::::exercise (rating := 1) (name := "MUnion'")

```lean
theorem MUnion' α (s : List α) (re₁ re₂ : RegExp α) :
    s =~ re₁ ∨ s =~ re₂ →
    s =~ Union re₁ re₂ := by
  solution!
    intro h
    obtain h | h := h
    case inl => apply mUnionL; assumption
    case inr => apply mUnionR; assumption
```
:::gradeTheorem 1 MUnion'
:::
::::
:::::

다음 보조정리는 리스트에 대한 {name}`List.foldr` 함수를 사용해 진술되어 있습니다. `ss : List (List α)`가 문자열들의 나열 `s₁, ..., sₙ`을 나타낸다면, `List.foldr (· ++ ·) [] ss`는 그것들을 모두 이어 붙인 결과입니다.

:::::full
::::exercise (rating := 2) (name := "MStar'")

```lean
theorem MStar' α (ss : List (List α)) (re : RegExp α)
    (h : ∀ s, s ∈ ss → s =~ re) :
    ss.foldr (· ++ ·) [] =~ Star re := by
  solution!
    induction ss with
    | nil => constructor
    | cons s ss' ih =>
      simp only [List.foldr_cons]
      constructor
      · apply h; simp
      · apply ih; intro s' hs'
        apply h; right; assumption
```
:::gradeTheorem 2 MStar'
:::
::::
:::::

:::::full
::::exercise (rating := 1) (name := "EmptyStr_not_needed") (optional := true) (manual := true)
사실 {name}`EmptyStr` 생성자는 필요하지 않습니다. 빈 문자열과 매치되는 정규 표현식은 {name}`Star`와 {name}`EmptySet`으로도 정의할 수 있기 때문입니다.

```lean
def EmptyStr' {α : Type} := @Star α (EmptySet)
```

이 `EmptyStr'` 정의가 {name}`EmptyStr` 생성자와 정확히 같은 문자열들과 매치됨을 진술하고 증명하세요.

:::solution
```lean
theorem empty_equiv {α : Type} (s : List α) :
    s =~ EmptyStr ↔ s =~ EmptyStr' := by
  constructor <;> intro h
  . inversion h; constructor
  . inversion h with
    | mStar0 => constructor
    | mStarApp _ _ h₁ _ => inversion h₁
```
:::
::::
:::::


{name}`ExpMatch`의 정의는 재귀적 구조를 가지므로, 정규 표현식이 관련된 증명에서는 증거에 대한 귀납법이 자주 필요하리라고 예상할 수 있습니다.


::::terse
Naturally, proofs about {name}`ExpMatch` often require induction (on evidence!).
::::

예를 들어 다음의 직관적인 사실을 증명하고 싶다고 합시다. 문자열 `s`가 정규 표현식 `re`와 매치되면, `s`의 모든 원소는 `re`의 어딘가에 문자 리터럴로 나타나야 합니다.

이를 정리로 진술하기 위해, 먼저 정규 표현식에 나타나는 모든 문자를 나열하는 함수 `reChars`를 정의합니다.

```lean
def reChars {α : Type} (re : RegExp α) : List α :=
  match re with
  | EmptySet => []
  | EmptyStr => []
  | Char x => [x]
  | App re₁ re₂ => reChars re₁ ++ reChars re₂
  | Union re₁ re₂ => reChars re₁ ++ reChars re₂
  | Star re => reChars re
```

이제 주 정리입니다.

```lean
theorem in_re_match {α : Type} {s : List α} {re : RegExp α} {x : α}
    (hmatch : s =~ re) (hin : x ∈ s) : x ∈ reChars re := by
  induction hmatch with
  | mEmpty => contradiction
  | mChar c => simp only [reChars]; assumption
  | mApp _ _ _ _ ih₁ ih₂ =>
  /- `mApp` 경우에서 흥미로운 일이 일어납니다. 귀납 가설을
    _두 개_ 얻게 됩니다. 하나는 `x`가 (`re₁`과 매치되는) `s₁`에
    나타날 때 적용되고, 다른 하나는 `x`가 (`re₂`와 매치되는)
    `s₂`에 나타날 때 적용됩니다. -/
    workinclass!
      simp only [reChars, List.mem_append] at *
      cases hin with
      | inl hin₁ => left; exact ih₁ hin₁
      | inr hin₂ => right; exact ih₂ hin₂
  | mUnionL _ _ ih =>
    simp only [reChars, List.mem_append]; left; exact ih hin
  | mUnionR _ _ ih =>
    simp only [reChars, List.mem_append]; right; exact ih hin
  | mStar0 => simp at hin
  | mStarApp _ _ _ _ ih₁ ih₂ =>
  /- 여기서도 귀납 가설이 두 개 생기는데, 이는 정규 표현식 `re`에
    대한 귀납법이 아니라 `ExpMatch`의 증거에 대한 귀납법이 필요한
    이유를 보여 줍니다. 정규 표현식에 대한 귀납법은 `re`와 매치되는
    문자열에 대한 귀납 가설만 제공하므로, `x ∈ s₂` 경우에 대해서는
    추론할 수 없을 것입니다. -/
    workinclass!
      simp only [List.mem_append] at hin
      cases hin with
      | inl hin₁ => exact ih₁ hin₁
      | inr hin₂ => exact ih₂ hin₂
```

:::::full
::::exercise (rating := 3) (name := "reNotEmpty") (manual := true)
정규 표현식과 매치되는 문자열이 하나라도 있는지 판정하는 재귀 함수 `reNotEmpty`를 작성하세요.

완전한 정규 표현식 매칭(멋진 알고리즘이지만 어렵습니다)을 구현하라는 것이 _아님_에 유의하세요! 그 대신 `re`와 매치되는 문자열이 _존재할 수 있을_ 때 `true`를 반환하도록 `reNotEmpty`를 작성하면 됩니다. (힌트: 그런 문자열이 존재할 수 없는 때는 언제일까요?)

작성한 함수가 올바름을 증명하세요.

```lean
def reNotEmpty {α : Type} (re : RegExp α) : Bool :=
  solution!
  (match re with
  | EmptySet => false
  | EmptyStr => true
  | Char _ => true
  | App re₁ re₂ => reNotEmpty re₁ && reNotEmpty re₂
  | Union re₁ re₂ => reNotEmpty re₁ || reNotEmpty re₂
  | Star _ => true)

theorem reNotEmpty_correct {α : Type} (re : RegExp α) :
  (∃ s, s =~ re) ↔ reNotEmpty re = true := by
  solution!
    (induction re with (simp only [reNotEmpty])
    | EmptySet =>
      simp only [Bool.false_eq_true, iff_false, not_exists]
      intro s h; inversion h
    | EmptyStr =>
      simp only [iff_true]; exists []; constructor
    | Char x =>
      simp only [iff_true]; exists [x]; constructor
    | App re₁ re₂ ih₁ ih₂ =>
      simp only [Bool.and_eq_true]
      constructor
      · intro h
        obtain ⟨s, h⟩ := h
        inversion h with
        | mApp s₁ s₂ h₁ h₂ =>
          constructor
          case left  => apply ih₁.mp; exists s₁
          case right => apply ih₂.mp; exists s₂
      · intro h
        obtain ⟨h₁, h₂⟩ := h
        obtain ⟨s₁, hs₁⟩ := ih₁.mpr h₁
        obtain ⟨s₂, hs₂⟩ := ih₂.mpr h₂
        exists (s₁ ++ s₂); constructor <;> assumption
    | Union re₁ re₂ ih₁ ih₂ =>
      simp only [Bool.or_eq_true]
      constructor
      · intro h
        obtain ⟨s, h⟩ := h
        inversion h with
        | mUnionL h₁ => left; apply ih₁.mp; exists s
        | mUnionR h₂ => right; apply ih₂.mp; exists s
      · intro h
        obtain h₁ | h₂ := h
        case inl => obtain ⟨s, hs⟩ := ih₁.mpr h₁; exists s; constructor; assumption
        case inr => obtain ⟨s, hs⟩ := ih₂.mpr h₂; exists s; apply mUnionR; assumption
    | Star re _ =>
      simp only [iff_true]; exists []; constructor)
```

::::

:::::

## {tactic}`generalize` 택틱

{tactic}`induction` 택틱의 혼란스러울 수 있는 특징 하나는, 충분히 일반적이지 않은 항에 대해서는 귀납법을 수행하지 못하게 한다는 것입니다. 예를 들어 보겠습니다.

```lean +error (name := induction_generalize)
example (α : Type) (s₁ s₂ : List α) (re : RegExp α) :
    s₁ =~ Star re →
    s₂ =~ Star re →
    s₁ ++ s₂ =~ Star re := by
  intro h₁
  /- 그런데 `h₁`에 `inversion`만 해서는 재귀적인 경우들에서
    그리 멀리 나아가지 못합니다. (직접 해 보세요!) 그러니 (증거에
    대한) 귀납법이 필요합니다. 다음처럼 해 볼 수도 있겠지만 Lean이 허락하지 않습니다. -/
  induction h₁
```

```leanOutput induction_generalize
Invalid target: Index in target's type is not a variable (consider using the `cases` tactic instead)
  Star re
```

여기서 문제는 {lean}`Prop` 가설에 대한 {tactic}`induction`이 "완전히 일반적인" 가설, 즉 `Star re` 같은 더 구체적인 식이 아니라 변수만 인자로 갖는 가설에서만 제대로 동작한다는 것입니다.

이 문제를 해결하는 한 가지 방법은, 어색하긴 하지만, 보조정리에 명시적인 등식 가설을 추가하여 문제가 되는 식을 "손으로 일반화"하는 것입니다.

```lean +error
example α (s₁ s₂ : List α) (re re' : RegExp α) :
    re' = Star re →
    s₁ =~ re' →
    s₂ =~ Star re →
    s₁ ++ s₂ =~ Star re := by
  intro h₁ h₂ h₃
  /- 이제 첫 번째 가설의 인자가 충분히 일반적이므로 증거에 대한
    귀납법을 바로 수행할 수 있습니다. 즉 문맥에 있는 등식
    `re' = Star re`를 역전하여 대부분의 경우를 해치울 수
    있습니다. -/
  induction h₂
  /- 이 방법이 통하기는 하지만 보조정리의 진술이 좀 지저분해집니다.
    다행히 더 좋은 방법이 있습니다... -/
```

`generalize h : e = x` 택틱은 Lean이 (1) 식 `e`가 나타나는 모든 곳을 변수 `x`로 바꾸고 (2) 등식 `h : e = x`를 문맥에 추가하도록 합니다. 이것을 사용해 위의 결과를 보이는 방법은 다음과 같습니다.

```lean
theorem star_app α (s₁ s₂ : List α) (re : RegExp α) :
    s₁ =~ Star re →
    s₂ =~ Star re →
    s₁ ++ s₂ =~ Star re := by
  intro h₁
  generalize heq : Star re = re' at h₁
  /- 이제 `heq : Star re = re'`가 생겼습니다.
    대부분의 경우에 `heq`가 모순이므로 `contradiction`으로
    곧바로 결론을 낼 수 있습니다. -/
  induction h₁ <;> try contradiction
  -- 흥미로운 경우는 `Star`에 대응하는 경우들입니다.
  case mStar0 _ => intro h₂; simp only [List.nil_append]; exact h₂
  case mStarApp _ _ _ _ _ _ ih₂ =>
    injections heq; subst heq
    intro h₂; simp only [List.append_assoc]
    apply mStarApp
    . assumption
    . apply ih₂ <;> trivial
  /- `mStarApp` 경우의 귀납 가설 `ih₂`에는 `generalize`가 만든
    등식 때문에 생긴 추가 전제 `Star re'' = Star re`가 들어 있다는
    점에 유의하세요. -/
```

{tactic}`generalize`를 {ref "Tactics"}[Tactics] 장에서 소개한 {tactic}`induction`의 `generalizing` 절과 혼동하지 마세요. 여기서는 `generalizing` 절이 도움이 되지 않습니다. `Star re`는 단순한 변수가 아니라 복합식이므로 `s₁ =~ Star re`에 대한 {tactic}`induction`은 여전히 실패합니다.

:::::full
::::exercise (rating := 1) (name := "exp_match_ex2") (optional := true)
아래의 `MStar''` 보조정리는 (그 역인 위의 `MStar'` 연습문제와 함께) {name}`Star`에 대한 우리의 {name}`ExpMatch` 정의가 앞에서 제시한 비형식적인 정의와 동치임을 보여 줍니다.

```lean
theorem MStar'' α (s : List α) (re : RegExp α) (h : s =~ Star re) :
    exists ss : List (List α),
      s = List.foldr (· ++ ·) [] ss
      ∧ ∀ s', s' ∈ ss → s' =~ re := by
  solution!
    generalize heq : Star re = re' at h
    induction h <;> try trivial
    case mStar0 ih => exists []; simp
    case mStarApp s₁ s₂ re h₁ h₂ ih₁ ih₂ =>
      injections heq; subst heq
      obtain ⟨ss, hfold, hall⟩ := ih₂ (by rfl)
      exists (s₁ :: ss)
      simp only [List.foldr_cons, List.mem_cons, forall_eq_or_imp]; rw [← hfold]
      repeat
        constructor
        trivial
      intro s h; apply hall; trivial
```
::::

:::::

## "약한" 펌핑 보조정리

:::suppressPreviousHeaderWhenTerse
:::

::::terse
The remainder of this section in the full version of the chapter develops an extended
exercise on regular expressions, leading up to a proof of the
so-called _pumping lemma_, which states, informally, that any sufficiently
long string `s` matching a regular expression `re` can be "pumped" by
repeating some middle section of `s` an arbitrary number of times to produce a new
string also matching `re`.
::::

:::::full
정규 표현식 이론에서 처음 만나는 정말 흥미로운 정리 가운데 하나는 이른바 _펌핑 보조정리_(pumping lemma)입니다. 비형식적으로 말하면, 정규 표현식 `re`와 매치되는 충분히 긴 문자열 `s`는 `s`의 가운데 어느 부분을 임의의 횟수만큼 반복하여 "펌핑"할 수 있고, 그렇게 만든 새 문자열도 `re`와 매치된다는 정리입니다. 간단하게 하기 위해 이 연습에서는 오토마타 이론 강의에서 보통 진술하는 것보다 조금 약한 정리를 다룹니다. 그래서 이름이 `weak_pumping`입니다. 더 강한 정리는 아래에 있습니다.

시작하려면 "충분히 길다"는 것을 정의해야 합니다. 우리는 구성적 논리 안에서 작업하고 있으므로, 각 정규 표현식 `re`마다 "펌핑 가능성"을 보장하는 문자열 `s`의 최소 길이를 실제로 _계산_할 수 있어야 합니다.
:::::
```lean
def pumpingConstant {α : Type} (re : RegExp α) : Nat :=
  match re with
  | EmptySet => 1
  | EmptyStr => 1
  | Char _ => 2
  | App re₁ re₂ => re₁.pumpingConstant + re₂.pumpingConstant
  | Union re₁ re₂ => re₁.pumpingConstant + re₂.pumpingConstant
  | Star r => r.pumpingConstant
```

아래의 펌핑 보조정리를 증명할 때 펌핑 상수에 관한 다음 보조정리들이 유용할 수 있습니다.

```lean
theorem pumping_constant_ge_1 {α : Type} (re : RegExp α) :
    re.pumpingConstant ≥ 1 := by
  induction re with (simp_all [pumpingConstant]; try lia)

theorem pumping_constant_0_false {α : Type} (re : RegExp α)
    (h : re.pumpingConstant = 0) : False := by
  have := pumping_constant_ge_1 re; lia
```

다음으로, 문자열을 몇 번 반복하는(자기 자신에 이어 붙이는) 보조 함수를 정의해 두면 유용합니다. `napp`의 정의와 함께 쓸 {tactic}`simp` 보조정리도 정의한다는 점에 주목하세요.

```lean
def napp {α : Type} (n : Nat) (l : List α) : List α :=
  match n with
  | 0 => []
  | n' + 1 => l ++ napp n' l

@[simp]
theorem napp_zero {α : Type} (l : List α) : napp 0 l = [] := by rfl

@[simp]
theorem napp_succ {α : Type} (n : Nat) (l : List α) :
  napp (n + 1) l = l ++ napp n l := by rfl
```

다음 보조 보조정리들도 펌핑 보조정리를 증명할 때 유용할 수 있습니다.

```lean
@[simp]
theorem napp_plus {α : Type} (n m : Nat) (l : List α) :
    napp (n + m) l = napp n l ++ napp m l := by
  induction n with simp_all [Nat.succ_add]

theorem napp_star {α : Type} (m : Nat) (s₁ s₂ : List α) (re : RegExp α)
    (hs₁ : s₁ =~ re) (hs₂ : s₂ =~ Star re) :
    napp m s₁ ++ s₂ =~ Star re := by
  induction m with
  | zero => simp only [napp_zero, List.nil_append]; trivial
  | succ m ih =>
    simp only [napp_succ]
    rw [List.append_assoc]
    apply mStarApp <;> trivial
```

(약한) 펌핑 보조정리 자체는 다음과 같이 말합니다. `s =~ re`이고 `s`의 길이가 `re`의 펌핑 상수 이상이면, `s`를 세 부분 문자열 `s₁ ++ s₂ ++ s₃`로 나누되, `s₂`를 몇 번 반복하든 그 결과를 `s₁`, `s₃`과 합치면 여전히 `re`와 매치되도록 나눌 수 있습니다. `s₂`가 빈 문자열이 아니라는 것도 보장되므로, 이로써 `re`와 매치되는 문자열을 원하는 만큼 길게 만들어 내는 (구성적인!) 방법을 얻습니다.

이 증명은 꽤 길기 때문에, 다루기 쉽도록 여러 개의 하위 증명으로 나누고 그것들을 조립해 주 보조정리를 증명하도록 했습니다.

여러분이 할 일은 보조 보조정리들의 증명을 완성하는 것입니다. 주 보조정리는 이 보조정리들에 의존합니다.

:::::full
::::exercise (rating := 2) (name := "weak_pumping_char")
```lean
theorem weak_pumping_char {α : Type} (x : α)
    (h : (Char x).pumpingConstant ≤ [x].length) :
    ∃ s₁ s₂ s₃ : List α,
      [x] = s₁ ++ s₂ ++ s₃ ∧ s₂ ≠ [ ] ∧
      (∀ m : Nat, s₁ ++ napp m s₂ ++ s₃ =~ Char x) := by
  solution!
    simp [pumpingConstant] at h
```
:::gradeTheorem 2 weak_pumping_char
:::
::::
:::::

:::::full
::::exercise (rating := 4) (name := "weak_pumping_app")
```lean
theorem weak_pumping_app {α : Type} (s₁ s₂ : List α) (re₁ re₂ : RegExp α)
    (h₁ : s₁ =~ re₁)
    (h₂ : s₂ =~ re₂)
    (ih₁ : re₁.pumpingConstant ≤ s₁.length →
      ∃ s₂ s₃ s₄ : List α,
        s₁ = s₂ ++ s₃ ++ s₄ ∧
        s₃ ≠ [ ] ∧
        (∀ m : Nat, s₂ ++ napp m s₃ ++ s₄ =~ re₁))
    (ih₂ : re₂.pumpingConstant ≤ s₂.length →
      ∃ s₁ s₃ s₄ : List α,
        s₂ = s₁ ++ s₃ ++ s₄ ∧
        s₃ ≠ [ ] ∧
        (∀ m : Nat, s₁ ++ napp m s₃ ++ s₄ =~ re₂))
    (hLen : (App re₁ re₂).pumpingConstant ≤ (s₁ ++ s₂).length) :
    ∃ s₀ s₃ s₄ : List α,
      s₁ ++ s₂ = s₀ ++ s₃ ++ s₄ ∧
      s₃ ≠ [ ] ∧
      (∀ m : Nat, s₀ ++ napp m s₃ ++ s₄ =~ App re₁ re₂) := by
  obtain h | h :
    re₁.pumpingConstant ≤ s₁.length ∨ re₂.pumpingConstant ≤ s₂.length := by
    solution!
      rw [List.length_append] at hLen
      simp [pumpingConstant] at hLen
      lia
  case inl =>
    solution!
      specialize ih₁ h
      let ⟨s₁₂, s₁₃, s₁₄, h₁, h₂, h₃⟩ := ih₁
      rw [h₁]
      exists s₁₂, s₁₃, s₁₄ ++ s₂
      constructor
      case left => simp
      case right =>
        constructor
        case left => assumption
        case right =>
          intro m; specialize h₃ m
          rw [← List.append_assoc]
          constructor <;> trivial
  case inr =>
    solution!
      specialize ih₂ h
      let ⟨s₂₁, s₂₂, s₂₃, h₁, h₂, h₃⟩ := ih₂
      rw [h₁]
      exists (s₁ ++ s₂₁), s₂₂, s₂₃
      constructor
      case left => simp
      case right =>
        constructor
        case left => assumption
        case right =>
          intro m; specialize h₃ m
          simp only [List.append_assoc] at *
          constructor <;> assumption
```
:::gradeTheorem 4 weak_pumping_app
:::
::::
:::::

:::::full
::::exercise (rating := 3) (name := "weak_pumping_union_l")
```lean
theorem weak_pumping_union_l  {α : Type} (s₁ : List α) (re₁ re₂ : RegExp α)
    (h₁ : s₁ =~ re₁)
    (ih : re₁.pumpingConstant ≤ s₁.length →
      ∃ s₂ s₃ s₄ : List α,
        s₁ = s₂ ++ s₃ ++ s₄ ∧
        s₃ ≠ [ ] ∧
        (∀ m : Nat, s₂ ++ napp m s₃ ++ s₄ =~ re₁))
    (hLen : (Union re₁ re₂).pumpingConstant ≤ s₁.length) :
    ∃ s₀ s₂ s₃ : List α,
      s₁ = s₀ ++ s₂ ++ s₃ ∧
      s₂ ≠ [ ] ∧
      (∀ m : Nat, s₀ ++ napp m s₂ ++ s₃ =~ Union re₁ re₂) := by
  have h : re₁.pumpingConstant ≤ s₁.length := by
    solution!
      simp only [pumpingConstant] at hLen; lia
  solution!
    specialize ih h
    obtain ⟨s₁₁, s₁₂, s₁₃, h₁, h₂, h₃⟩ := ih
    exists s₁₁; exists s₁₂; exists s₁₃
    constructor
    case left => assumption
    case right =>
      constructor
      case left => assumption
      case right =>
        intro m; specialize h₃ m
        apply mUnionL
        assumption
```
:::gradeTheorem 3 weak_pumping_union_l
:::
::::
:::::

:::::full
::::exercise (rating := 3) (name := "weak_pumping_union_r")
```lean
theorem weak_pumping_union_r {α : Type} (s₂ : List α) (re₁ re₂ : RegExp α)
  (h₂ : s₂ =~ re₂)
  (ih : re₂.pumpingConstant ≤ s₂.length →
    ∃ s₁ s₃ s₄ : List α,
      s₂ = s₁ ++ s₃ ++ s₄ ∧
      s₃ ≠ [ ] ∧
      (∀ m : Nat, s₁ ++ napp m s₃ ++ s₄ =~ re₂))
  (hLen : (Union re₁ re₂).pumpingConstant ≤ s₂.length) :
  ∃ s₁ s₀ s₃ : List α,
    s₂ = s₁ ++ s₀ ++ s₃ ∧
    s₀ ≠ [ ] ∧
    (∀ m : Nat, s₁ ++ napp m s₀ ++ s₃ =~ Union re₁ re₂) := by
  -- 앞의 것과 대칭입니다
  have h : re₂.pumpingConstant ≤ s₂.length := by
   solution!
      simp only [pumpingConstant] at hLen; lia
  solution!
    specialize ih h
    let ⟨s₂₁, s₂₂, s₂₃, h₁, h₂, h₃⟩ := ih
    exists s₂₁; exists s₂₂; exists s₂₃
    constructor
    case left => assumption
    case right =>
      constructor
      case left => assumption
      case right =>
        intro m; specialize h₃ m
        apply mUnionR
        assumption
```
:::gradeTheorem 3 weak_pumping_union_r
:::
::::
:::::

::::exercise (rating := 1) (name := "weak_pumping_star_zero")
```lean
theorem weak_pumping_star_zero {α : Type} (re : RegExp α)
    (h : (Star re).pumpingConstant ≤ @List.length α []) :
    ∃ s₁ s₂ s₃ : List α,
      [ ] = s₁ ++ s₂ ++ s₃ ∧
      s₂ ≠ [ ] ∧
      (∀ m : Nat, s₁ ++ napp m s₂ ++ s₃ =~ Star re) := by
  solution!
    simp only [List.length_nil, Nat.le_zero] at h
    apply pumping_constant_0_false at h
    contradiction
```
:::gradeTheorem 1 weak_pumping_star_zero
:::
::::


::::exercise (rating := 5) (name := "weak_pumping_star_app")
```lean
theorem weak_pumping_star_app {α : Type} (s₁ s₂ : List α) (re : RegExp α)
    (h₁ : s₁ =~ re)
    (h₂ : s₂ =~ Star re)
    (ih₁ : re.pumpingConstant ≤ List.length s₁ →
      ∃ s₂ s₃ s₄ : List α,
        s₁ = s₂ ++ s₃ ++ s₄
        ∧ s₃ ≠ [ ] ∧
        (∀ m : Nat, s₂ ++ napp m s₃ ++ s₄ =~ re))
    (ih₂ : (Star re).pumpingConstant ≤ s₂.length →
      ∃ s₁ s₃ s₄ : List α,
        s₂ = s₁ ++ s₃ ++ s₄ ∧
        s₃ ≠ [ ] ∧
        (∀ m : Nat, s₁ ++ napp m s₃ ++ s₄ =~ Star re))
    (hLen : (Star re).pumpingConstant ≤ (s₁ ++ s₂).length) :
    ∃ s₀ s₃ s₄ : List α,
      s₁ ++ s₂ = s₀ ++ s₃ ++ s₄ ∧
      s₃ ≠ [ ] ∧
      (∀ m : Nat, s₀ ++ napp m s₃ ++ s₄ =~ .Star re) := by
  rw [List.length_append] at *
  obtain hs₁len0 | ⟨s₁len, hs₁re₁⟩ | hs₁re₁ :
    (s₁.length = 0
      ∨ (s₁.length ≠ 0 ∧ s₁.length < re.pumpingConstant)
      ∨ re.pumpingConstant ≤ s₁.length) := by
    cases s₁ with
    | nil => solution!(left; rfl)
    | cons h s₁' =>
      solution!
        right
        have hcases : (List.length (h :: s₁') < re.pumpingConstant
                      ∨ re.pumpingConstant ≤ List.length (h :: s₁')) := by
          lia
        cases hcases with
        | inl =>
          left; constructor
          case left => intro contra; contradiction
          case right => assumption
        | inr => right; assumption
  . solution!
      have hs₁nil : s₁ = [] := by
        cases s₁; rfl; contradiction
      subst hs₁nil
      simp only [List.length_nil, Nat.zero_add] at hLen
      apply ih₂; apply hLen
  . solution!
      exists []; exists s₁; exists s₂
      constructor; rfl
      constructor
      case left => intro contra; subst contra; contradiction
      case right =>
        intro m; apply napp_star
        assumption
        assumption
  . solution!
      specialize ih₁ hs₁re₁
      let ⟨s₁₁, s₁₂, s₁₃, h₁, h₂, h₃⟩ := ih₁
      exists s₁₁; exists s₁₂; exists (s₁₃ ++ s₂)
      rw [h₁]
      constructor
      case left => simp
      case right =>
        constructor
        case left => assumption
        case right =>
          intro m; specialize h₃ m
          rw [← List.append_assoc]
          apply mStarApp <;> assumption
```
::::


:::::full
::::exercise (rating := 3) (name := "weak_pumping")
```lean
theorem weak_pumping {α : Type} {re : RegExp α} {s : List α}
    (hmatch : s =~ re) (hlen : re.pumpingConstant ≤ s.length) :
    ∃ s₁ s₂ s₃ : List α,
      s = s₁ ++ s₂ ++ s₃ ∧ s₂ ≠ [] ∧
      ∀ m, s₁ ++ napp m s₂ ++ s₃ =~ re := by
  solution!
    induction hmatch
    case mEmpty   => simp [pumpingConstant] at hlen
    case mChar    => apply weak_pumping_char; assumption
    case mApp     => apply weak_pumping_app <;> assumption
    case mUnionL  => apply weak_pumping_union_l <;> assumption
    case mUnionR  => apply weak_pumping_union_r <;> assumption
    case mStar0   => apply weak_pumping_star_zero <;> assumption
    case mStarApp => apply weak_pumping_star_app <;> assumption
```
:::gradeTheorem 3 weak_pumping
:::
::::

:::::

## (강한) 펌핑 보조정리

::::suppressPreviousHeaderWhenTerse
::::

:::::full
::::exercise (rating := 5) (name := "strong_pumping") (level := Advanced) (optional := true)
이제 흔히 보는 형태의 펌핑 보조정리입니다. `s₂ ≠ []`를 요구하는 것에 더해, `s₁.length + s₂.length ≤ re.pumpingConstant`라는 주장까지 포함하도록 결과를 강화합니다.

```lean
theorem pumping {α : Type} {re : RegExp α} {s : List α}
    (hmatch : s =~ re) (hlen : re.pumpingConstant ≤ s.length) :
    ∃ s₁ s₂ s₃ : List α,
      s = s₁ ++ s₂ ++ s₃ ∧ s₂ ≠ [] ∧
      s₁.length + s₂.length ≤ re.pumpingConstant ∧
      ∀ m, s₁ ++ napp m s₂ ++ s₃ =~ re := by
  solution!
    induction hmatch with
    | mEmpty
    | mChar _ =>
        simp [pumpingConstant] at hlen
    | @mApp s₁ s₂ re₁ re₂ h₁ h₂ ih₁ ih₂ =>
        have h : re₁.pumpingConstant ≤ s₁.length ∨  re₂.pumpingConstant ≤ s₂.length := by
          simp only [append_length, pumpingConstant] at hlen
          lia
        obtain h | h := h
        · obtain ⟨s₁', s₂', s₃', heq, hneq, hlen', hmatch'⟩ := ih₁ h; clear ih₁ ih₂
          subst_vars
          exists s₁', s₂', (s₃' ++ s₂)
          simp only [List.append_assoc]
          constructor; exact True.intro
          constructor; assumption
          constructor
          · simp_all [pumpingConstant]; lia
          · intro m
            rw [←List.append_assoc, ←List.append_assoc]
            apply mApp <;> simp_all
        · have h' : s₁.length < re₁.pumpingConstant ∨ re₁.pumpingConstant <= s₁.length := by lia
          obtain h' | h' := h'
          · obtain ⟨s₁', s₂', s₃', heq, hneq, hlen', hmatch'⟩ := ih₂ h; clear ih₁ ih₂
            subst_vars
            exists (s₁ ++ s₁'), s₂', s₃'
            simp only [List.append_assoc]
            constructor; exact True.intro
            constructor; assumption
            constructor
            · simp_all [pumpingConstant]; lia
            · intro m
              apply mApp <;> simp_all
          · obtain ⟨s₁', s₂', s₃', heq, hneq, hlen', hmatch'⟩ := ih₁ h'; clear ih₁ ih₂
            subst_vars
            exists s₁', s₂', (s₃' ++ s₂)
            constructor; simp only [List.append_assoc]
            constructor; assumption
            constructor
            · simp_all [pumpingConstant]; lia
            · intro m
              rw [←List.append_assoc]
              apply mApp <;> simp_all
    | @mUnionL s₁ re₁ re₂ h₁ ih =>
        have h : re₁.pumpingConstant ≤ s₁.length := by
          simp only [pumpingConstant] at hlen
          lia
        obtain ⟨s₁', s₂', s₃', heq, hneq, hlen', hmatch'⟩ := ih h; clear ih
        exists s₁', s₂', s₃'; subst_vars
        constructor; simp only [List.append_assoc]
        constructor; assumption
        constructor
        · simp_all [pumpingConstant]; lia
        · intro m
          apply mUnionL <;> simp_all
    | @mUnionR s₂ re₁ re₂ h₂ ih =>
        have h : re₂.pumpingConstant ≤ s₂.length := by
          simp only [pumpingConstant] at hlen
          lia
        obtain ⟨s₁', s₂', s₃', heq, hneq, hlen', hmatch'⟩ := ih h; clear ih
        exists s₁', s₂', s₃'; subst_vars
        constructor; simp only [List.append_assoc]
        constructor; assumption
        constructor
        · simp_all [pumpingConstant]; lia
        · intro m
          apply mUnionR <;> simp_all
    | mStar0 re =>
        simp only [pumpingConstant, List.length_nil, Nat.le_zero_eq] at hlen
        apply pumping_constant_0_false at hlen; contradiction
    | @mStarApp s₁ s₂ re h₁ h₂ ih₁ ih₂ =>
        simp only [List.length_append, pumpingConstant] at hlen
        have h' : s₁.length = 0
                      ∨ (s₁.length ≠ 0 ∧ s₁.length < re.pumpingConstant)
                      ∨ re.pumpingConstant ≤ s₁.length := by
          induction s₁ with
          | nil => simp
          | cons hd tl ih =>
              right
              have hcases : (hd :: tl).length < re.pumpingConstant
                        ∨ re.pumpingConstant ≤ (hd :: tl).length := by lia
              simp_all
        obtain h' | ⟨hneq', hlen'⟩ | h' := h'
        · have heq : s₁ = [] := by
            cases s₁ <;> trivial
          simp_all [pumpingConstant]
        · exists [], s₁, s₂
          simp only [pumpingConstant, List.nil_append] at *
          constructor; exact True.intro
          constructor
          · simp_all
          · constructor
            · simp_all; lia
            · intro m
              apply napp_star <;> trivial
        · obtain ⟨s₁', s₂', s₃', heq, hneq, hlen', hmatch'⟩ := ih₁ h'; clear ih₁
          exists s₁', s₂', s₃' ++ s₂
          subst_vars
          constructor; simp only [List.append_assoc]
          constructor; assumption
          constructor
          · simp_all [pumpingConstant]
          · intro m
            rw [←List.append_assoc]
            apply mStarApp <;> simp_all

```
::::

:::::

```lean
end RegExp
```

## 회문 다시 보기

::::suppressPreviousHeaderWhenTerse
::::

::::::full
:::::exercise (rating := 5) (name := "palindrome_converse") (optional := true)

다음은 {ref "IndProp"}[지난 장]에서 본 회문(palindrome) 귀납 술어 {name}`Pal`을 정의하는 한 가지 방법입니다.

```lean
namespace PalConv

inductive Pal {α : Type} : List α → Prop where
  | nil : Pal []
  | singleton {x : α} : Pal [x]
  | cons_snoc {x : α} {l : List α} (h : Pal l) : Pal (x :: (l ++ [x]))
```

앞에서 `∀ l, Pal l → l = l.reverse`를 증명했습니다. 그 역도 참이지만, 증거가 없기 때문에 증명하기가 훨씬 어렵습니다. 위의 `Pal` 정의를 사용해 다음을 증명하세요.

```display
∀ l, l = l.reverse → Pal l
```

:::dev "Yipeng Liu (berberman)"

A similar proof using strong induction!
(`Nat.strongRec` is available in Batteries.)

```display
theorem reverse_pal {α : Type} {l : List α}
    (h : l = l.reverse) : Pal l := by
  induction hlen : l.length using Nat.strongRec generalizing l with
  | ind n ih =>
    cases l with
    | nil => constructor
    | cons x xs =>
      cases hxs : xs.reverse with
      | nil =>
        rw [← List.reverse_nil] at hxs
        simp only [List.reverse_nil, List.reverse_eq_nil_iff] at hxs
        subst xs
        constructor
      | cons y ys =>
        rw [List.reverse_cons, hxs] at h
        injection h with hxy htail
        subst y
        simp only [htail, List.append_eq, List.reverse_append, List.reverse_cons, List.reverse_nil,
          List.nil_append, List.cons_append, List.cons.injEq, true_and] at hxs
        rw [htail]
        apply Pal.cons_snoc
        apply ih ys.length _ hxs.symm rfl
        rw [← hlen]
        simp only [htail, List.append_eq, List.length_cons, List.length_append, List.length_nil,
          Nat.zero_add]
        lia
```
:::

:::solution

```lean
/- Proving the converse theorem is much harder, because a standard
    induction over the list `l` doesn't work.  The trick to the
    following proof, due to Nathan Collins, is to induct over _half
    the length_ of `l`. -/

theorem reverse_pal {α : Type} {n : Nat} {l : List α}
    (hlen : l.length / 2 = n) (hrev : l = l.reverse) : Pal l := by
  induction n generalizing l with
  /- (length l) / 2 = 0 || l has length 0 or 1 -/
  | zero =>
    cases l with
    | nil => constructor
    | cons x xs =>
      cases xs with
      | nil => constructor
      | cons y ys =>
        /- impossible : (x :: y :: ys) has length > 1 -/
        simp only [List.length_cons, simp_lemmas_example.add_succ, Nat.add_zero,
          Nat.div_eq_zero_iff, reduceCtorEq, false_or] at hlen
        lia
  /- (length l) / 2 >= 1  || l has length at least 2 -/
  | succ n ih =>
    cases l with
    | nil => rw [List.length_nil, Nat.zero_div] at hlen; contradiction
    | cons x xs =>
      rw [List.length_cons] at hlen
      rw [List.reverse_cons] at hrev
      cases heq : xs.reverse with
      | nil =>
        simp only [List.reverse_eq_nil_iff] at heq
        subst xs
        constructor
      | cons y ys =>
        rw [heq] at hrev
        injection hrev with hxy heq'
        simp only [heq', List.append_eq, List.reverse_append, List.reverse_cons, List.reverse_nil,
          List.nil_append, List.cons_append, List.cons.injEq] at heq
        rw [heq']
        constructor
        apply ih
        · simp only [heq', List.append_eq, List.length_append, List.length_cons, List.length_nil,
          simp_lemmas_example.add_succ, Nat.add_zero] at hlen
          lia
        · exact heq.2.symm

theorem palindrome_converse {α : Type} {l : List α} (h : l = l.reverse) : Pal l := by
  apply reverse_pal (by rfl) h

end PalConv
```
:::

:::::

::::::

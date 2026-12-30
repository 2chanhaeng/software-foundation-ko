// Auto: 더 많은 자동화: 이 판의 몫. 본문은 /common/lf/auto.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/lf/auto.typ": auto-chapter
#show: chapter

#let ids = (
  "Auto": <lf-Auto>,
  "auto 택틱": <lf-Auto--1>,
  "연습문제": <lf-Auto--1-1>,
  "정규 표현식 최적화 연습문제": <lf-Auto--1-1-1>,
  "선택 사항인 펌핑 연습문제": <lf-Auto--1-1-2>,
  "가설 찾기": <lf-Auto--2>,
  "eapply와 eauto 택틱": <lf-Auto--3>,
  "존재 변수에 대한 제약": <lf-Auto--4>,
  "등식 해결기: congruence 택틱": <lf-Auto--5>,
)

#let tokens = (
  "auto": (body: [`solve_by_elim`], batchim: true),
  "congruence": (body: [`grind`], batchim: false),
  "H₁": (body: [`h₁`], batchim: true, rieul: true),
  "H₂": (body: [`h₂`], batchim: false),
  "rewrite": (body: [`rw`], batchim: false),
  "discriminate": (body: [`contradiction`], batchim: true),
  "REPEAT": (body: [`repeat`], batchim: false),
  "E_RepeatEnd": (body: [`EvalR.repeatEnd`], batchim: false),
  "E_RepeatLoop": (body: [`EvalR.repeatLoop`], batchim: false),
  "E_Seq": (body: [`EvalR.seq`], batchim: true),
  "eapply HQ": (body: [`apply hq`], batchim: false),
  "destruct HP": (body: [`obtain ⟨y, hp'⟩ := hp`], batchim: false),
)

#let parts = (
  // Auto
  "Auto 1": ```lean
namespace Auto

open scoped Com HasEval KVPair
open Com
```,
  "Auto 2": [
지금까지 우리는 Lean 택틱 기능 가운데 주로 수동으로 쓰는 부분을 사용했고, #link(<lf-Automation>)[Automation] 장에서 `simp`, `lia` 같은 자동화 도구와 택틱 조합자를 처음 만났습니다. 이 장에서는 Lean의 강력한 자동화 기능 몇 가지를 더 배웁니다. `solve_by_elim` 택틱을 통한 증명 탐색, 문맥의 가설을 찾아 쓰는 사용자 정의 택틱을 이용한 자동 순방향 추론, 그리고 `apply`가 만드는 메타변수를 이용한 지연된 인스턴스화가 그것입니다. 이 기능들을 Lean의 매크로와 택틱 정의 기능과 함께 쓰면 몇몇 증명을 놀라울 만큼 짧게 만들 수 있습니다! 제대로 쓰기만 하면 증명을 유지 보수하기 쉽게 만들고, 바탕이 되는 정의가 바뀌어도 잘 깨지지 않게 만들 수도 있습니다.
],
  "Auto 3": [
아직 많이 다루지 않은 자동화의 주요 범주가 하나 더 있는데, 바로 특정한 종류의 문제를 위한 내장 결정 절차입니다. `lia`가 그 한 예이고, 이 장의 끝에서는 등식 추론을 중심으로 여러 결정 절차를 한데 묶은 `grind`를 하나 더 소개합니다.
],
  "Auto 4": [
하지만 먼저 `solve_by_elim` 택틱부터 시작합시다. 동기가 되는 예제는 다음 증명으로, #link(<lf-Imp>)[Imp] 장에 나온 결정성 증명을 몇 군데만 바꿔 다시 실었습니다. `induction`이 만든 각 경우에서 `<;>`로 두 번째 평가 유도를 `cases`로 분석하고 `subst_vars`로 등식 가설을 정리한 다음, 남은 경우들을 `case`로 하나씩 처리합니다. `case` 뒤에 쓴 이름들은 그 경우의 이름 없는(접근할 수 없는) 가설들 가운데 마지막 몇 개에 차례로 이름을 붙이고, `_`는 이름을 붙이지 않고 건너뜁니다. 이 증명을 여러 단계에 걸쳐 단순화해 나가겠습니다.
],
  "ceval_deterministic": ```lean
theorem ceval_deterministic {c : Com} {st st₁ st₂ : State}
    (e₁ : st =[ c ]=> st₁) (e₂ : st =[ c ]=> st₂) : st₁ = st₂ := by
  induction e₁ generalizing st₂ <;> cases e₂ <;> subst_vars
  case skip.skip => rfl
  case asgn.asgn => rfl
  case seq.seq ih₁ ih₂ _ h₁ h₂ =>
    rw [ih₁ h₁] at ih₂
    apply ih₂; assumption
  -- ifTrue
  case ifTrue.ifTrue ih _ hc =>
    -- b가 true로 평가됨
    apply ih; assumption
  case ifTrue.ifFalse hb _ _ hb' _ =>
    -- b가 false로 평가됨 (모순)
    rw [hb] at hb'; contradiction
  -- ifFalse
  case ifFalse.ifTrue hb _ _ hb' _ =>
    -- b가 true로 평가됨 (모순)
    rw [hb] at hb'; contradiction
  case ifFalse.ifFalse ih _ hc =>
    -- b가 false로 평가됨
    apply ih; assumption
  -- whileFalse
  case whileFalse.whileFalse =>
    -- b가 false로 평가됨
    rfl
  case whileFalse.whileTrue hb _ hb' _ _ =>
    -- b가 true로 평가됨 (모순)
    rw [hb] at hb'; contradiction
  -- whileTrue
  case whileTrue.whileFalse hb _ _ _ _ hb' =>
    -- b가 false로 평가됨 (모순)
    rw [hb] at hb'; contradiction
  case whileTrue.whileTrue ih₁ ih₂ _ _ h₁ h₂ =>
    -- b가 true로 평가됨
    rw [ih₁ h₁] at ih₂
    apply ih₂; assumption
```,
  "Auto 5": [
== `solve_by_elim` 택틱 <lf-Auto--1>
],
  "auto_example_1": ```lean
theorem auto_example_1 (P Q R : Prop) : (P → Q) → (Q → R) → P → R := by
  intro hpq hqr hp
  apply hqr; apply hpq; assumption
```,
  "auto_example_1'": ```lean
theorem auto_example_1' (P Q R : Prop) : (P → Q) → (Q → R) → P → R := by
  intros
  solve_by_elim
```,
  "Auto 6": [
`solve_by_elim` 택틱은 `intro`와 `apply`를 어떻게든 조합해서 풀 수 있는 목표라면 (탐색 깊이 한도 안에서) 모두 풀어 냅니다. 다만 `intro`도 탐색 깊이를 한 단계씩 차지하므로, 위처럼 `intros`로 가설을 먼저 도입한 뒤에 부르는 것이 좋습니다.
],
  "Auto 7": [
`solve_by_elim`은 증명 상태를 어중간하게 바꾸어 놓지 않는다는 의미에서 "안전"하게 쓸 수 있습니다. 현재 목표를 완전히 풀거나, 아니면 실패합니다. Rocq의 `auto`와 달리 실패할 때는 오류를 내므로, 실패해도 그냥 넘어가게 하려면 #link(<lf-Automation>)[Automation] 장에서 본 `try` 조합자로 감싸서 `try solve_by_elim`이라고 씁니다.
],
  "auto_example_2": ```lean
theorem auto_example_2 (P Q R S T U : Prop) :
    (P → Q) →
    (P → R) →
    (T → R) →
    (S → T → U) →
    ((P → Q) → (P → S)) →
    T →
    P →
    U := by
  intros
  solve_by_elim
```,
  "Auto 8": [
- 목표에 가설이나 보조정리 하나를 `apply`해 봅니다. 후보는 문맥의 가설 전부와 몇 가지 기본 보조정리(`rfl`, `trivial`, `congrFun`, `congrArg`), 그리고 `solve_by_elim [...]`처럼 대괄호 안에 적어 준 보조정리들입니다. 타입이 목표와 같은 가설을 적용하는 것은 `assumption`과 같습니다.
- 적용에 성공하면 새로 생긴 하위 목표들에 대해 재귀합니다. 어떤 하위 목표를 닫을 수 없으면 되돌아가서(backtrack) 다음 후보를 시도합니다.
- 어떤 후보도 적용되지 않으면, 목표가 함의(`→`)이거나 전칭 양화사(`∀`)일 때는 `intro`를, 그 밖에는 `constructor`를 시도합니다.
],
  "Auto 9": [
어떤 후보 경로도 완전한 증명으로 이어지지 않으면 `solve_by_elim`은 실패합니다.
],
  "Auto 10": [
`solve_by_elim`이 기대한 대로 목표를 풀지 못하면 앞에 `set_option trace.Meta.Tactic.solveByElim true in`을 붙여서 추적 기록을 볼 수 있습니다. 이 옵션은 `solve_by_elim`이 _성공_할 때에도 탐색 추적 전체를 출력하므로, `solve_by_elim`이 되돌아가는 모습을 지켜보는 데에도 쓸 수 있습니다. 추적 기록에서 `_fvar.…`처럼 표시되는 것은 문맥의 가설들입니다.
],
  "auto_algorithm": ```lean
theorem auto_algorithm (P Q R : Prop) :
    (Q → R) →        -- hqr : Q가 필요함 — 막다른 길
    ((P → P) → R) →  -- hppr : P → P가 필요함 — intro와 assumption으로 증명됨
    R := by
  intro hqr hppr
  set_option trace.Meta.Tactic.solveByElim true in
  solve_by_elim
```,
  "Auto 11": [
증명 탐색은 원리적으로는 얼마든지 오래 걸릴 수 있으므로, `solve_by_elim`이 탐색할 깊이에는 한계가 있습니다(기본값은 6).
],
  "auto_example_3": ```lean
theorem auto_example_3 (P Q R S T U : Prop) :
    (P → Q) →
    (Q → R) →
    (R → S) →
    (S → T) →
    (T → U) →
    P →
    U := by
  intro hpq hqr hrs hst htu hp
  -- 풀 수 있어 보이는데도 solve_by_elim은 이 목표를 풀지 못하고
  -- 실패하므로, try로 감싸서 실패를 무시합니다
  try solve_by_elim

  -- 추적 옵션을 켜고 기본 탐색 깊이 6으로 solve_by_elim이
  -- 무엇을 하는지 살펴봅시다:
  try (set_option trace.Meta.Tactic.solveByElim true in solve_by_elim)

  -- solve_by_elim이 한 일은 이렇습니다:
  -- apply htu
  -- apply hst
  -- apply hrs
  -- apply hqr
  -- apply hpq
  -- 하지만 그다음에는 P를 가설로 가지고 있었는데도
  -- P를 증명하지 못했습니다

  -- maxDepth 설정으로 최대 탐색 깊이를 바꿀 수 있습니다.
  -- 이 경우에는 깊이 7이면 충분합니다:
  solve_by_elim (maxDepth := 7)
```,
  "Auto 12": [
현재 목표의 증명이 될 만한 것을 탐색할 때, `solve_by_elim`은 현재 문맥의 가설들과 함께 앞에서 말한 몇 가지 기본 보조정리만 고려합니다. Rocq의 `auto`는 동등성과 논리 연산자에 관한 흔한 보조정리들을 모아 둔 _힌트 데이터베이스_를 씁니다. Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로 `solve_by_elim`의 기본 후보 집합은 이처럼 아주 작습니다. 그 대신 `solve_by_elim [l₁, l₂]`처럼 대괄호 안에 보조정리를 적어 후보에 더할 수 있습니다. 다음 예제에서는 `Or.inr`을 더해 줍니다. `solve_by_elim`이 스스로 시도하는 `constructor`는 논리합(`∨`)의 두 생성자 가운데 목표에 맞는 첫 번째 것인 `Or.inl`만 적용해 보기 때문입니다.
],
  "auto_example_4": ```lean
theorem auto_example_4 (P Q R : Prop) : Q → (Q → R) → P ∨ (Q ∧ R) := by
  intros
  solve_by_elim [Or.inr]
```,
  "Auto 13": [
`solve_by_elim`이 어떤 사실들을 썼는지 보고 싶다면 앞에 `show_term`을 붙이면 됩니다. 실패한 경로까지 출력하는 추적 옵션과 달리, `show_term`은 성공한 탐색이 만든 증명 항만 `Try this:` 제안으로 보여 줍니다.
],
  "auto_example_4'": [
```lean
theorem auto_example_4' (P Q R : Prop) : Q → (Q → R) → P ∨ (Q ∧ R) := by
  intro hq hqr
  show_term solve_by_elim [Or.inr]
```

#output(severity: "information", ```
Try this:
  [apply] exact Or.inr ⟨hq, hqr hq⟩
```)
],
  "Auto 14": [
`solve_by_elim`은 대괄호로 더해 준 `Or.inr`과 함께 논리곱의 생성자 `And.intro`를 사용했습니다. 증명 항에서 `⟨hq, hqr hq⟩`로 표시된 것이 `And.intro hq (hqr hq)`이고, `And.intro`는 `solve_by_elim`이 스스로 시도하는 `constructor` 단계에서 왔습니다.
],
  "auto_example_5": [
```lean
#check @Or.inr
```

#output(severity: "information", ```
@Or.inr : ∀ {a b : Prop}, b → a ∨ b
```)

```lean
#check @And.intro
```

#output(severity: "information", ```
@And.intro : ∀ {a b : Prop}, a → b → a ∧ b
```)

```lean
theorem auto_example_5 : 2 = 2 := by
  show_term solve_by_elim
```

#output(severity: "information", ```
Try this:
  [apply] exact rfl
```)
],
  "Auto 15": [
`rfl`이 `solve_by_elim`의 기본 후보에 들어 있으므로 `solve_by_elim`은 등식에 대해 `rfl` 택틱이 하는 일을 포괄합니다.
],
  "Auto 16": [
```lean
#check @rfl
```

#output(severity: "information", ```
@rfl : ∀ {α : Sort u_1} {a : α}, a = a
```)
],
  "Auto 17": [
앞에서 본 것처럼 "`solve_by_elim [...]`"이라고 쓰면 `solve_by_elim`을 한 번 적용하는 동안에만 후보 집합을 확장할 수 있습니다.
],
  "le_antisym": ```lean
theorem le_antisym (n m : Nat) : n ≤ m ∧ m ≤ n → n = m := by
  lia

theorem auto_example_6 (n m p q : Nat) :
    (p = q → (n ≤ m ∧ m ≤ n)) →
    p = q →
    n = m := by
  intros
  solve_by_elim [le_antisym]
```,
  "Auto 18": [
물론 어떤 개발에서든 증명에 아주 자주 쓰이는 특정한 생성자와 보조정리가 몇 가지 있기 마련입니다. 이런 것들은 매번 적어 주는 대신 자동화 택틱이 늘 쓰도록 등록해 두면 편리합니다. Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로 Rocq처럼 `Hint Resolve`나 `Hint Constructors`로 등록할 수는 없습니다. 다만 이 장에서는 `grind`의 속성을 이용해 어느 정도 대체합니다. `solve_by_elim`에도 이런 장치(레이블 속성)가 있지만, 그 속성은 그것을 쓰는 파일과 다른 파일에서 선언해야 하므로 여기서는 다루지 않습니다. 대신 이 장의 끝에서 다시 살펴볼 강력한 자동화 택틱 `grind`에 사실을 등록하는 방법을 봅시다. 최상위 수준에서
],
  "Auto 19": code-role("display")[```lean
attribute [grind →] T
```],
  "Auto 20": [
라고 쓰면 `T`를 `grind`가 쓸 사실로 등록할 수 있습니다. 여기서 `T`는 함의 꼴의 최상위 정리이고, `→`는 전제들이 모두 성립하는 것을 알게 되면 결론을 새 사실로 추가하는 순방향 규칙으로 쓰라는 뜻입니다. 정리를 선언할 때 `@[grind →]`처럼 붙여도 됩니다. 귀납적으로 정의된 명제에 대해서는
],
  "Auto 21": code-role("display")[```lean
attribute [grind intro] c
```],
  "Auto 22": [
라고 쓰면 `c`의 귀납적 정의에 있는 생성자 _전부_를 `grind`에 등록할 수 있습니다.
],
  "Auto 23": code-role("display")[```lean
attribute [grind] d
```],
  "Auto 24": [
를 추가해야 할 때도 있습니다. 여기서 `d`는 정의된 기호로, 이렇게 하면 `grind`가 `d`의 정의 등식을 쓸 수 있게 되어, 즉 `d`가 쓰인 곳을 펼칠 줄 알게 되어 자신이 아는 사실을 적용할 가능성이 더 넓어집니다. 한 번만 펼치게 하려면 `grind [d]`처럼 대괄호 안에 적어도 됩니다.
],
  "Auto 25": [
이렇게 등록한 사실은 그 모듈을 불러오는 모든 곳에서 쓰입니다. 필요할 때만 쓰이게 하는 방법도 있습니다. `attribute [local grind] d`처럼 `local`을 붙이면 현재 섹션이나 네임스페이스 안에서만, `scoped`를 붙이면 그 네임스페이스를 열었을 때만 등록이 유효합니다. 실제로 모든 곳에 영향을 주는 전역 등록 대신 이렇게 범위를 좁혀 등록하는 것이 좋은 스타일입니다.
],
  "Auto 26": [
자세한 내용은 #link("https://lean-lang.org/doc/reference/latest/")[Lean 언어 레퍼런스]의 `grind` 설명을 보세요.
],
  "auto_example_6'": [
```lean
theorem auto_example_6' (n m p q : Nat) :
    (p = q → (n ≤ m ∧ m ≤ n)) →
    p = q →
    n = m := by
  grind  -- grind는 ≤에 관한 사실을 이미 알고 있으므로 힌트가 필요 없음

def isFortytwo (x : Nat) : Prop := x = 42
```

#code-role("error")[```lean
theorem auto_example_7 (x : Nat) :
    (x ≤ 42 ∧ 42 ≤ x) → isFortytwo x := by
  grind  -- isFortytwo를 펼칠 줄 모르므로 실패함
```]

#output(severity: "error", ```
`grind` has failed, use `+verbose` to obtain diagnostic information
```)

```lean
attribute [local grind] isFortytwo

theorem auto_example_7' (x : Nat) :
    (x ≤ 42 ∧ 42 ≤ x) → isFortytwo x := by
  grind
```
],
  "Auto 27": [
예제 위에 있는 `attribute [local grind] isFortytwo` 명령이 필요하다는 점에 유의하세요. `grind`는 등록되지 않은 정의를 펼치지 않기 때문입니다. 반면 `auto_example_6'`에서는 `le_antisym`을 등록할 필요가 없었습니다. `grind`는 `≤`에 관한 산술 사실을 이미 알고 있기 때문입니다. 한편 `solve_by_elim`은 보통의 `apply` 택틱처럼 필요하면 정의를 펼치면서 단일화하므로, `solve_by_elim [le_antisym]`은 아무 등록 없이도 `auto_example_7`의 목표를 풉니다.
],
  "ceval_deterministic'": ```lean
theorem ceval_deterministic' {c : Com} {st st₁ st₂ : State}
    (e₁ : st =[ c ]=> st₁) (e₂ : st =[ c ]=> st₂) : st₁ = st₂ := by
  induction e₁ generalizing st₂ <;> cases e₂ <;> subst_vars <;>
    try solve_by_elim  -- <---- 여기가 solve_by_elim을 시도해 보기 좋은 곳 하나
  case seq.seq ih₁ ih₂ _ h₁ h₂ =>
    rw [ih₁ h₁] at *
    solve_by_elim  -- <---- 여기도 하나
  case ifTrue.ifFalse hb _ _ hb' _ =>
    rw [hb] at hb'; contradiction
  case ifFalse.ifTrue hb _ _ hb' _ =>
    rw [hb] at hb'; contradiction
  case whileFalse.whileTrue hb _ hb' _ _ =>
    rw [hb] at hb'; contradiction
  case whileTrue.whileFalse hb _ _ _ _ hb' =>
    -- whileTrue, b가 false인 경우
    rw [hb] at hb'; contradiction
  case whileTrue.whileTrue ih₁ ih₂ _ _ h₁ h₂ =>
    -- whileTrue, b가 true인 경우
    rw [ih₁ h₁] at *
    solve_by_elim  -- <---- 그리고 또 하나
```,
  "Auto 28": [
Rocq에서는 `Proof with t`라고 쓰면(`t`는 임의의 택틱) 증명 안에서 `t₁...`이라고 쓴 것이 `t₁; t`를 줄여 쓴 것으로 취급되므로, 증명 안에서 여러 번 쓰는 택틱을 그 증명의 기본 택틱으로 정해 둘 수 있습니다. Lean에는 이런 장치가 없습니다. 대신 위의 증명에서처럼 `<;>` 조합자로 여러 하위 목표에 같은 택틱을 한꺼번에 적용하거나, 자주 쓰는 택틱 조합에 매크로로 짧은 이름을 붙이면(이 장의 뒤에서 그렇게 합니다) 비슷한 효과를 얻을 수 있습니다.
],
  "ceval_deterministic'_alt": none,
  // 연습문제
  "연습문제 1": ```lean
namespace Exercises

open RegExp ExpMatch
```,
  "연습문제 pumping_constant_ge_1_redux": body => exercise(stars: 1, name: "napp_star", manual: true, body),
  "연습문제 2": [
`induction`, `simp_all`, `solve_by_elim`, `<;>`를 써서 이 보조정리를 "한" 줄로 다시 증명해 보세요. #link(<lf-Automation>)[Automation]에 있는 "공식" 증명(`napp_star`)은 여섯 줄쯤 됩니다.
],
  "pumping_constant_ge_1": ```lean
theorem napp_star {α : Type} (m : Nat) (s₁ s₂ : List α) (re : RegExp α)
    (hs₁ : s₁ =~ re) (hs₂ : s₂ =~ Star re) :
    napp m s₁ ++ s₂ =~ Star re := by
  sorry
```,
  // 정규 표현식 최적화 연습문제
  "연습문제 re_opt_match_auto": body => exercise(stars: 3, name: "re_opt_match''", manual: true, body),
  "정규 표현식 최적화 연습문제 1": [
자동화의 이점을 보여 주는 간단한 예로, #link(<lf-Automation>)[Automation]에서 형식화했던 정규 표현식에 관한 문제를 하나 더 생각해 봅시다. 주어진 문자열 집합은 서로 다른 여러 정규 표현식으로 나타낼 수 있습니다. 예를 들어 `App EmptyStr re`는 `re`와 정확히 같은 문자열들에 매치됩니다. 이 사실을 정규 표현식 전체에 걸쳐 적용해서, 임의의 정규 표현식을 더 단순할 수도 있는 정규 표현식으로 "최적화"하는 함수를 작성할 수 있습니다. (단순하게 하려고, 이 함수는 다른 최적화의 결과로 생겨나는 식은 최적화하지 않는다는 점에 유의하세요.)
],
  "re_opt": ```lean
def reOpt {α : Type} (re : RegExp α) : RegExp α :=
  match re with
  | .App _ .EmptySet => .EmptySet
  | .App .EmptyStr re₂ => reOpt re₂
  | .App re₁ .EmptyStr => reOpt re₁
  | .App re₁ re₂ => .App (reOpt re₁) (reOpt re₂)
  | .Union .EmptySet re₂ => reOpt re₂
  | .Union re₁ .EmptySet => reOpt re₁
  | .Union re₁ re₂ => .Union (reOpt re₁) (reOpt re₂)
  | .Star .EmptySet => .EmptyStr
  | .Star .EmptyStr => .EmptyStr
  | .Star re => .Star (reOpt re)
  | .EmptySet => .EmptySet
  | .EmptyStr => .EmptyStr
  | .Char x => .Char x
```,
  "re_opt_match": ```lean
theorem re_opt_match {α : Type} {re : RegExp α} {s : List α}
    (h : s =~ re) : s =~ reOpt re := by
  induction h with
  | mEmpty => apply mEmpty
  | mChar x => apply mChar
  | @mApp s₁ s₂ re₁ re₂ h₁ h₂ ih₁ ih₂ =>
    cases re₁ with
    | EmptySet => cases ih₁
    | EmptyStr =>
      cases ih₁
      cases re₂ with
      | EmptySet => apply ih₂
      | EmptyStr => apply ih₂
      | Char _ => apply ih₂
      | App _ _ => apply ih₂
      | Union _ _ => apply ih₂
      | Star _ => apply ih₂
    | Char _ =>
      cases re₂ with
      | EmptySet => cases ih₂
      | EmptyStr => cases ih₂; rw [List.append_nil]; apply ih₁
      | Char _ =>
        apply mApp
        · apply ih₁
        · apply ih₂
      | App _ _ =>
        apply mApp
        · apply ih₁
        · apply ih₂
      | Union _ _ =>
        apply mApp
        · apply ih₁
        · apply ih₂
      | Star _ =>
        apply mApp
        · apply ih₁
        · apply ih₂
    | App _ _ =>
      cases re₂ with
      | EmptySet => cases ih₂
      | EmptyStr => cases ih₂; rw [List.append_nil]; apply ih₁
      | Char _ =>
        apply mApp
        · apply ih₁
        · apply ih₂
      | App _ _ =>
        apply mApp
        · apply ih₁
        · apply ih₂
      | Union _ _ =>
        apply mApp
        · apply ih₁
        · apply ih₂
      | Star _ =>
        apply mApp
        · apply ih₁
        · apply ih₂
    | Union _ _ =>
      cases re₂ with
      | EmptySet => cases ih₂
      | EmptyStr => cases ih₂; rw [List.append_nil]; apply ih₁
      | Char _ =>
        apply mApp
        · apply ih₁
        · apply ih₂
      | App _ _ =>
        apply mApp
        · apply ih₁
        · apply ih₂
      | Union _ _ =>
        apply mApp
        · apply ih₁
        · apply ih₂
      | Star _ =>
        apply mApp
        · apply ih₁
        · apply ih₂
    | Star _ =>
      cases re₂ with
      | EmptySet => cases ih₂
      | EmptyStr => cases ih₂; rw [List.append_nil]; apply ih₁
      | Char _ =>
        apply mApp
        · apply ih₁
        · apply ih₂
      | App _ _ =>
        apply mApp
        · apply ih₁
        · apply ih₂
      | Union _ _ =>
        apply mApp
        · apply ih₁
        · apply ih₂
      | Star _ =>
        apply mApp
        · apply ih₁
        · apply ih₂
  | @mUnionL s₁ re₁ re₂ h ih =>
    cases re₁ with
    | EmptySet => cases ih
    | EmptyStr =>
      cases re₂ with
      | EmptySet => apply ih
      | EmptyStr => apply mUnionL; apply ih
      | Char _ => apply mUnionL; apply ih
      | App _ _ => apply mUnionL; apply ih
      | Union _ _ => apply mUnionL; apply ih
      | Star _ => apply mUnionL; apply ih
    | Char _ =>
      cases re₂ with
      | EmptySet => apply ih
      | EmptyStr => apply mUnionL; apply ih
      | Char _ => apply mUnionL; apply ih
      | App _ _ => apply mUnionL; apply ih
      | Union _ _ => apply mUnionL; apply ih
      | Star _ => apply mUnionL; apply ih
    | App _ _ =>
      cases re₂ with
      | EmptySet => apply ih
      | EmptyStr => apply mUnionL; apply ih
      | Char _ => apply mUnionL; apply ih
      | App _ _ => apply mUnionL; apply ih
      | Union _ _ => apply mUnionL; apply ih
      | Star _ => apply mUnionL; apply ih
    | Union _ _ =>
      cases re₂ with
      | EmptySet => apply ih
      | EmptyStr => apply mUnionL; apply ih
      | Char _ => apply mUnionL; apply ih
      | App _ _ => apply mUnionL; apply ih
      | Union _ _ => apply mUnionL; apply ih
      | Star _ => apply mUnionL; apply ih
    | Star _ =>
      cases re₂ with
      | EmptySet => apply ih
      | EmptyStr => apply mUnionL; apply ih
      | Char _ => apply mUnionL; apply ih
      | App _ _ => apply mUnionL; apply ih
      | Union _ _ => apply mUnionL; apply ih
      | Star _ => apply mUnionL; apply ih
  | @mUnionR s₂ re₁ re₂ h ih =>
    cases re₁ with
    | EmptySet => apply ih
    | EmptyStr =>
      cases re₂ with
      | EmptySet => cases ih
      | EmptyStr => apply mUnionR; apply ih
      | Char _ => apply mUnionR; apply ih
      | App _ _ => apply mUnionR; apply ih
      | Union _ _ => apply mUnionR; apply ih
      | Star _ => apply mUnionR; apply ih
    | Char _ =>
      cases re₂ with
      | EmptySet => cases ih
      | EmptyStr => apply mUnionR; apply ih
      | Char _ => apply mUnionR; apply ih
      | App _ _ => apply mUnionR; apply ih
      | Union _ _ => apply mUnionR; apply ih
      | Star _ => apply mUnionR; apply ih
    | App _ _ =>
      cases re₂ with
      | EmptySet => cases ih
      | EmptyStr => apply mUnionR; apply ih
      | Char _ => apply mUnionR; apply ih
      | App _ _ => apply mUnionR; apply ih
      | Union _ _ => apply mUnionR; apply ih
      | Star _ => apply mUnionR; apply ih
    | Union _ _ =>
      cases re₂ with
      | EmptySet => cases ih
      | EmptyStr => apply mUnionR; apply ih
      | Char _ => apply mUnionR; apply ih
      | App _ _ => apply mUnionR; apply ih
      | Union _ _ => apply mUnionR; apply ih
      | Star _ => apply mUnionR; apply ih
    | Star _ =>
      cases re₂ with
      | EmptySet => cases ih
      | EmptyStr => apply mUnionR; apply ih
      | Char _ => apply mUnionR; apply ih
      | App _ _ => apply mUnionR; apply ih
      | Union _ _ => apply mUnionR; apply ih
      | Star _ => apply mUnionR; apply ih
  | mStar0 re =>
    cases re with
    | EmptySet => apply mEmpty
    | EmptyStr => apply mEmpty
    | Char _ => apply mStar0
    | App _ _ => apply mStar0
    | Union _ _ => apply mStar0
    | Star _ => apply mStar0
  | @mStarApp s₁ s₂ re h₁ h₂ ih₁ ih₂ =>
    cases re with
    | EmptySet => cases ih₁
    | EmptyStr => cases ih₁; cases ih₂; apply mEmpty
    | Char _ =>
      apply star_app
      · apply MStar1; apply ih₁
      · apply ih₂
    | App _ _ =>
      apply star_app
      · apply MStar1; apply ih₁
      · apply ih₂
    | Union _ _ =>
      apply star_app
      · apply MStar1; apply ih₁
      · apply ih₂
    | Star _ =>
      apply star_app
      · apply MStar1; apply ih₁
      · apply ih₂
```,
  "re_opt_match''": ```lean
theorem re_opt_match'' {α : Type} {re : RegExp α} {s : List α}
    (h : s =~ re) : s =~ reOpt re := by
  sorry
```,
  // 선택 사항인 펌핑 연습문제
  "연습문제 pumping_redux_strong": body => exercise(stars: 3, name: "pumping", level: "advanced", optional: true, manual: true, body),
  "선택 사항인 펌핑 연습문제 1": [
`solve_by_elim`, `lia`, `repeat`, `<;>`, `try` 등을 써서 #link(<lf-Automation>)[Automation]의 선택 연습문제였던 더 강한 펌핑 보조정리를 짧게 증명해 보세요. 그 연습문제를 이미 풀었다면 여러분의 증명을 줄여 보세요.
],
  "pumping": ```lean
theorem pumping {α : Type} {re : RegExp α} {s : List α}
    (hmatch : s =~ re) (hlen : re.pumpingConstant ≤ s.length) :
    ∃ s₁ s₂ s₃ : List α,
      s = s₁ ++ s₂ ++ s₃ ∧ s₂ ≠ [] ∧
      s₁.length + s₂.length ≤ re.pumpingConstant ∧
      ∀ m, s₁ ++ napp m s₂ ++ s₃ =~ re := by
  sorry
```,
  "선택 사항인 펌핑 연습문제 2": ```lean
end Exercises
```,
  // 가설 찾기
  "가설 찾기 1": code-role("display")[```lean
h₁ : Bexp.eval st b = false
```],
  "가설 찾기 2": code-role("display")[```lean
h₂ : Bexp.eval st b = true
```],
  "가설 찾기 3": [
첫 단계로, 매크로(`macro`)로 작은 택틱을 작성해서 문제의 스크립트 조각을 추상화할 수 있습니다. `scoped`를 붙였으므로 이 택틱은 `Auto` 네임스페이스 안에서만 쓸 수 있습니다.
],
  "rwd": ```lean
/-- `rwd h₁ h₂`: `h₁`로 `h₂`를 재작성한 뒤 모순으로 목표를 닫습니다. -/
scoped macro "rwd " h₁:ident h₂:ident : tactic =>
  `(tactic| (rw [$h₁:ident] at $h₂:ident; contradiction))

theorem ceval_deterministic'' {c : Com} {st st₁ st₂ : State}
    (e₁ : st =[ c ]=> st₁) (e₂ : st =[ c ]=> st₂) : st₁ = st₂ := by
  induction e₁ generalizing st₂ <;> cases e₂ <;> subst_vars <;>
    try solve_by_elim
  case seq.seq ih₁ ih₂ _ h₁ h₂ =>
    rw [ih₁ h₁] at *
    solve_by_elim
  case ifTrue.ifFalse hb _ _ hb' _ =>
    rwd hb hb'  -- <-----
  case ifFalse.ifTrue hb _ _ hb' _ =>
    rwd hb hb'  -- <-----
  case whileFalse.whileTrue hb _ hb' _ _ =>
    rwd hb hb'  -- <-----
  case whileTrue.whileFalse hb _ _ _ _ hb' =>
    -- whileTrue - b가 false
    rwd hb hb'  -- <-----
  case whileTrue.whileTrue ih₁ ih₂ _ _ h₁ h₂ =>
    -- whileTrue - b가 true
    rw [ih₁ h₁] at *
    solve_by_elim
```,
  "가설 찾기 4": [
조금 나아졌지만, 우리가 정말 원하는 것은 Lean이 관련된 가설을 대신 찾아 주는 것입니다. Rocq에서는 Ltac의 `match goal` 기능으로 가설의 모양을 패턴으로 찾지만, Lean의 매크로에는 이런 기능이 없습니다. 대신 `elab`으로 택틱을 정의하면 Lean의 메타프로그래밍 API를 써서 문맥의 가설들을 직접 훑어볼 수 있습니다. 메타프로그래밍은 이 책의 범위를 벗어나므로 아래 코드의 세부 사항은 넘어가도 좋습니다. 무엇을 하는지만 이해하면 충분합니다.
],
  "find_rwd": ```lean
open Lean Elab Tactic Meta in
/-- `find_rwd`: 문맥에서 `h₁ : e = true`와 `h₂ : e = false` 꼴의
    두 가설을 찾아 `rwd h₁ h₂`를 적용합니다. -/
scoped elab "find_rwd" : tactic => withMainContext do
  for h₁ in ← getLocalHyps do
    for h₂ in ← getLocalHyps do
      let_expr Eq _ e₁ b₁ := ← instantiateMVars (← inferType h₁) | continue
      let_expr Eq _ e₂ b₂ := ← instantiateMVars (← inferType h₂) | continue
      if b₁.isConstOf ``true && b₂.isConstOf ``false && (← isDefEq e₁ e₂) then
        let n₁ := mkIdent (← h₁.fvarId!.getUserName)
        let n₂ := mkIdent (← h₂.fvarId!.getUserName)
        evalTactic (← `(tactic| rwd $n₁ $n₂))
        return
  throwError "find_rwd: 맞는 가설을 찾지 못했습니다"
```,
  "가설 찾기 5": [
`find_rwd`는 문맥의 가설들을 두 개씩 짝지어 보면서 등식 형태를 가진 두 가설, 즉 왼쪽에는 같은 식 `e`가 있고(`isDefEq`로 확인합니다) 오른쪽에는 각각 `true`와 `false`가 있는 두 가설을 찾습니다. 그런 가설들을 찾으면 그 이름을 `n₁`과 `n₂`로 얻어서 `rwd` 택틱을 적용합니다. 끝까지 찾지 못하면 오류를 내며 실패합니다.
],
  "ceval_deterministic'''": ```lean
theorem ceval_deterministic''' {c : Com} {st st₁ st₂ : State}
    (e₁ : st =[ c ]=> st₁) (e₂ : st =[ c ]=> st₂) : st₁ = st₂ := by
  induction e₁ generalizing st₂ <;> cases e₂ <;> subst_vars <;>
    (try find_rwd) <;>  -- <------
    try solve_by_elim
  case seq.seq ih₁ ih₂ _ h₁ h₂ =>
    rw [ih₁ h₁] at *
    solve_by_elim
  case whileTrue.whileTrue ih₁ ih₂ _ _ h₁ h₂ =>
    -- whileTrue - b가 true
    rw [ih₁ h₁] at *
    solve_by_elim
```,
  "find_eqn": ```lean
open Lean Elab Tactic Meta in
/-- `find_eqn`: 문맥에서 `h₁ : ∀ x, P x → L = R` 꼴의 가설과
    `h₂ : P X` 꼴의 가설을 찾아, 등식 `h₁ X h₂ : L = R`로
    모든 가설과 목표를 재작성합니다. -/
scoped elab "find_eqn" : tactic => withMainContext do
  for h₁ in (← getLocalHyps).reverse do
    for h₂ in (← getLocalHyps).reverse do
      let s ← saveState
      -- h₁의 ∀와 전제를 메타변수로 바꾸고, 마지막 전제를 h₂와 맞춰 봅니다
      let (xs, _, concl) ← forallMetaTelescopeReducing (← inferType h₁)
      if let some p := xs.back? then
        if ← isDefEq p h₂ then
          if let some (_, l, r) := (← instantiateMVars concl).eq? then
            if l != r then
              let pf ← Term.exprToSyntax (← instantiateMVars (mkAppN h₁ xs))
              try
                -- 여기서는 등식의 한쪽이 변수이므로, subst로
                -- 그 변수를 모든 가설과 목표에서 한꺼번에 바꿉니다
                evalTactic (← `(tactic| (have e := $pf; subst e)))
                return
              catch _ => pure ()
      s.restore
  throwError "find_eqn: 맞는 가설을 찾지 못했습니다"
```,
  "가설 찾기 6": [
`find_eqn`은 문맥에서 "모든 `x`에 대해, _`x`에 관한 어떤 성질_이 _어떤 등식_을 함의한다"라는 형태의 가설 `h₁`을 찾습니다. `forallMetaTelescopeReducing`은 `h₁`의 양화된 변수와 전제들을 메타변수로 바꾸어 주는데, 그 마지막 전제(`x`의 성질)가 다른 가설 `h₂`와 단일화되면(`isDefEq`), `h₂`가 어떤 구체적인 `X`에 대해 그 성질이 성립한다는 증거라는 뜻입니다. 그러면 (양화된 `x`를 `X`로 인스턴스화하고 필요한 증거로 `h₂`를 넘겨서) 등식 `L = R`을 얻고, 이 등식으로 모든 가설과 목표를 재작성합니다. 여기서 쓰는 등식은 한쪽이 변수이므로 `rw … at *` 대신 `subst`로 그 변수를 한꺼번에 바꿉니다. 시도가 실패하면 `saveState`로 저장해 둔 상태로 되돌아가 다음 짝을 시도합니다.
],
  "ceval_deterministic''''": ```lean
theorem ceval_deterministic'''' {c : Com} {st st₁ st₂ : State}
    (e₁ : st =[ c ]=> st₁) (e₂ : st =[ c ]=> st₂) : st₁ = st₂ := by
  induction e₁ generalizing st₂ <;> cases e₂ <;> subst_vars <;>
    (try find_rwd) <;>
    (try find_eqn) <;>  -- <-------
    try solve_by_elim
```,
  "com": ```lean
namespace Repeat

inductive Com where
  | skip
  | asgn (x : Ident) (a : Aexp)
  | seq (c₁ c₂ : Com)
  | cond (b : Bexp) (c₁ c₂ : Com)
  | whileDo (b : Bexp) (c : Com)
  | «repeat» (c : Com) (b : Bexp)
```,
  "ceval": ```lean
scoped syntax:max "repeat " "{" imp_com "}" " until " "(" imp_bexp ")" : imp_com

namespace Com

open Lean

scoped macro_rules
  | `(imp { $s }) => do
    let stx ← match s with
      | `(imp_com| skip) => ``(Com.skip)
      | `(imp_com| $x:ident) => do Imp.Elab.elabMetavarOnlyIdent "command" (← ``(Com)) x
      | `(imp_com| $c₁ ; $c₂) =>
        ``(Com.seq (imp {$c₁}) (imp {$c₂}))
      | `(imp_com| $x:ident := $a) =>
          match Imp.Elab.classifyIdent? x with
          | some (.object, name) =>
              let nameLit : Term := ⟨Syntax.mkStrLit name⟩
              ``(Com.asgn $nameLit (aexp {$a}))
          | some (.metavar, _) => ``(Com.asgn $x (aexp {$a}))
          | none => Macro.throwErrorAt x "invalid bare identifier"
      | `(imp_com| if ($b) {$c₁} else {$c₂}) =>
        ``(Com.cond (bexp {$b}) (imp {$c₁}) (imp {$c₂}))
      | `(imp_com| while ($b) {$c}) =>
        ``(Com.whileDo (bexp {$b}) (imp {$c}))
      | `(imp_com| repeat {$c} until ($b)) =>
        ``(Com.repeat (imp {$c}) (bexp {$b}))
      | `(imp_com| ~$c) => `(($c : Com))
      | _ => Macro.throwUnsupported
    return Imp.Elab.withSourceInfoOf s stx

end Com

open scoped Com

namespace Delab
open Lean PrettyPrinter Imp.Delab

@[app_unexpander Com.repeat]
private def unexpandComRepeat : Unexpander
  | `($_ $c $b) => `(imp { repeat { $(getImp c) } until ($(getBexp b)) })
  | _ => throw ()

attribute [app_unexpander Com.skip] unexpandComSkip
attribute [app_unexpander Com.asgn] unexpandComAsgn
attribute [app_unexpander Com.seq] unexpandComSeq
attribute [app_unexpander Com.cond] unexpandComCond
attribute [app_unexpander Com.whileDo] unexpandComWhileDo

end Delab

inductive Com.EvalR : Com → State → State → Prop where
  | skip {st : State} : EvalR (imp {skip}) st st
  | asgn {st : State} {a : Aexp} {n : Nat} {x : Ident}
      (h : a.eval st = n) :
      EvalR (imp {x := a}) st (x →ₜ n ; st)
  | seq {c₁ c₂ : Com} {st st' st'' : State}
      (h₁ : EvalR c₁ st st') (h₂ : EvalR c₂ st' st'') :
      EvalR (imp {c₁; c₂}) st st''
  | ifTrue {st st' : State} {b : Bexp} {c₁ c₂ : Com}
      (hb : b.eval st = true) (hc : EvalR c₁ st st') :
      EvalR (imp {if (b) {c₁} else {c₂}}) st st'
  | ifFalse {st st' : State} {b : Bexp} {c₁ c₂ : Com}
      (hb : b.eval st = false) (hc : EvalR c₂ st st') :
      EvalR (imp {if (b) {c₁} else {c₂}}) st st'
  | whileFalse {b : Bexp} {st : State} {c : Com}
      (hb : b.eval st = false) :
      EvalR (imp {while (b) {c}}) st st
  | whileTrue {st st' st'' : State} {b : Bexp} {c : Com}
      (hb : b.eval st = true) (hc : EvalR c st st')
      (hloop : EvalR (imp {while (b) {c}}) st' st'') :
      EvalR (imp {while (b) {c}}) st st''
  | repeatEnd {st st' : State} {b : Bexp} {c : Com}
      (hc : EvalR c st st') (hb : b.eval st' = true) :
      EvalR (imp {repeat {c} until (b)}) st st'
  | repeatLoop {st st' st'' : State} {b : Bexp} {c : Com}
      (hc : EvalR c st st') (hb : b.eval st' = false)
      (hloop : EvalR (imp {repeat {c} until (b)}) st' st'') :
      EvalR (imp {repeat {c} until (b)}) st st''

instance : HasEval Com State State where
  Eval := Com.EvalR
```,
  "가설 찾기 7": ```lean
theorem ceval_deterministic {c : Com} {st st₁ st₂ : State}
    (e₁ : st =[ c ]=> st₁) (e₂ : st =[ c ]=> st₂) : st₁ = st₂ := by
  induction e₁ generalizing st₂ <;> cases e₂ <;> subst_vars <;>
    (try find_rwd) <;> (try find_eqn) <;> try solve_by_elim
  case repeatEnd.repeatLoop =>
    -- b가 false로 평가됨 (모순)
    find_rwd
    -- 이런: find_rwd가 왜 이걸 이미 풀어 주지 않았을까?
    -- 답: 순서를 잘못 썼기 때문입니다.
  case repeatLoop.repeatEnd =>
    -- b가 true로 평가됨 (모순)
    find_rwd
```,
  "가설 찾기 8": ```lean
theorem ceval_deterministic' {c : Com} {st st₁ st₂ : State}
    (e₁ : st =[ c ]=> st₁) (e₂ : st =[ c ]=> st₂) : st₁ = st₂ := by
  induction e₁ generalizing st₂ <;> cases e₂ <;> subst_vars <;>
    (try find_eqn) <;> (try find_rwd) <;> try solve_by_elim

end Repeat
```,
  "가설 찾기 9": [
이 예제들은 Lean에서 "초자동화(hyper-automation)"로 무엇을 할 수 있는지 맛보기로 보여 줄 뿐입니다. 메타프로그래밍의 세부 사항은 조금 까다롭습니다(그리고 솔직히 말해, 이렇게 만든 택틱을 디버깅하는 일은 그다지 즐겁지 않습니다). 하지만 지루함을 피하고 증명을 "미래에도 끄떡없게" 만들기 위해, 적어도 간단한 용도로라도 증명에 넣어 볼 가치는 충분합니다.
],
  "가설 찾기 10": [
== 메타변수와 지연된 인스턴스화 <lf-Auto--3>
],
  "가설 찾기 11": [
이 장을 마무리하면서 Lean의 편의 기능을 하나 더 살펴봅시다. 바로 양화사의 인스턴스화를 뒤로 미루는 기능입니다. 이 기능이 왜 필요한지 보기 위해, #link(<lf-Imp>)[Imp] 장에 나온 다음 예제를 떠올려 봅시다.
],
  "ceval_example1": ```lean
theorem ceval_example1 :
    ∅ =[
      X := 2;
      if (X ≤ 1) {
        Y := 3
      } else {
        Z := 4
      }
    ]=> {Z ↦ 4, X ↦ 2} := by
  -- 중간 상태 st'의 값을 우리가 직접 제공합니다...
  apply EvalR.seq (st' := {X ↦ 2})
  · apply EvalR.asgn; rfl
  · apply EvalR.ifFalse
    · rfl
    · apply EvalR.asgn; rfl
```,
  "가설 찾기 12": [
```lean
#check @EvalR.seq
```

#output(severity: "information", ```
@EvalR.seq : ∀ {c₁ c₂ : Com} {st st' st'' : State}, c₁.EvalR st st' → c₂.EvalR st' st'' → imp {c₁; c₂}.EvalR st st''
```)
],
  "가설 찾기 13": [
에서는 결론에 나타나지 않는 변수 `st'`에 대해 양화가 이루어지므로, 결론을 목표 상태와 단일화해도 이 변수에 알맞은 값이 정해지지 않기 때문입니다. Rocq의 `apply`는 이럴 때 "Unable to find an instance for the variable `st'`"라는 오류를 내며 실패합니다. Lean의 `apply`는 실패하지 않고, 다음에 보듯이 값이 정해지지 않은 인자를 _메타변수_로 남겨 둡니다.
],
  "가설 찾기 14": [
사실 `st'`에 알맞은 값은 바로 다음 단계, 즉 `EvalR.asgn`을 적용하는 단계에서 뻔히 드러납니다. 그 단계에 이를 때까지 그냥 기다려 줄 수 있다면 우리가 값을 명시적으로 줄 필요가 없을 것입니다. Rocq에서는 이를 위해 `apply` 대신 `eapply` 택틱을 써야 하지만, Lean의 `apply`는 처음부터 이렇게 동작합니다.
],
  "ceval'_example1": ```lean
theorem ceval'_example1 :
    ∅ =[
      X := 2;
      if (X ≤ 1) {
        Y := 3
      } else {
        Z := 4
      }
    ]=> {Z ↦ 4, X ↦ 2} := by
  -- (1)
  apply EvalR.seq  -- 메타변수 ?st' 도입
  · -- (2)
    apply EvalR.asgn  -- ?st' 자리를 X →ₜ ?n ; ∅로 인스턴스화함;
                      -- 새 메타변수 ?n을 사용
    -- (3)
    rfl  -- ?n을 2로 인스턴스화함
  · -- (4)
    apply EvalR.ifFalse
    · rfl
    · apply EvalR.asgn; rfl
```,
  "가설 찾기 15": [
`apply h` 택틱은 목표를 `h`의 결론과 단일화하고 나서, 그 과정에서 도입된 변수들이 단일화 중에 모두 구체적인 값을 얻었는지 검사하지 않습니다. 값을 얻지 못한 변수는 메타변수로 남고, 그 메타변수의 값을 정하는 일은 다른 목표들 뒤에 놓이는 새 목표가 됩니다.
],
  "가설 찾기 16": [
위의 증명을 한 단계씩 실행해 보면, 위치 `(1)`의 `apply`가 만든 두 하위 목표 모두에 _메타변수_ `?st'`에 대한 언급이 들어 있는 것을 볼 수 있습니다. 다음 단계(위치 `(2)`의 `apply`)는 `?st'` 자리를 구체적인 값으로 채웁니다. 이 새 값에는 새로운 메타변수 `?n`이 들어 있는데, 이 변수는 이어지는 위치 `(3)`의 `rfl` 단계에서 인스턴스화됩니다. 두 번째 하위 목표(위치 `(4)`)에 대한 작업을 시작하면, 이 하위 목표에 나타난 `?st'` 자리가 첫 번째 하위 목표를 처리하는 동안 주어진 값으로 바뀌어 있는 것을 볼 수 있습니다. (`?st'`의 값을 정하는 세 번째 목표 `st'`도 있었지만, 첫 번째 하위 목표를 푸는 동안 값이 정해지면서 저절로 사라집니다.)
],
  "가설 찾기 17": [
지금까지 본 다른 택틱들, 예를 들어 `constructor`와 `solve_by_elim`도 `apply`처럼 값을 정할 수 없는 인자를 메타변수로 남겨 둡니다.
],
  "가설 찾기 18": [
예를 들어 `∃ x, P x` 형태의 목표를 증명할 때, `exists t` 택틱은 구체적인 항 `t`를 제공하도록 요구하고 목표를 `P t`로 바꿉니다. 반면 `apply Exists.intro`라고 쓰면 그 자리에 새 메타변수 `?w`를 도입해서 목표 `P ?w`를 남깁니다. Rocq에서 `eexists` 택틱이 하는 일입니다. `?w`의 값은 나중의 어떤 증명 단계에서 단일화를 통해 정해져야 합니다.
],
  "eexists_example": ```lean
theorem eexists_example : ∃ s',
    {Y ↦ 1, X ↦ 2} =[
      if (X ≤ Y) {
        Z := Y - X
      } else {
        Y := X + Z
      }
    ]=> s' := by
  apply Exists.intro
  apply EvalR.ifFalse
  · rfl
  · apply EvalR.asgn; rfl
```,
  "가설 찾기 19": [
마찬가지로 `constructor`도 값을 정할 수 없는 인자를 메타변수로 남깁니다. `ceval'_example1`의 증명에서 `apply EvalR.seq` 대신 `constructor`라고 쓸 수도 있었습니다. 그러면 Lean이 맞는 생성자(`EvalR.seq`)를 고르고, 중간 상태는 나중 단계에서 정해지도록 메타변수로 남겨 둡니다. `constructor`를 써서 그 증명을 다시 쓰면 다음과 같습니다.
],
  "econstructor_example": ```lean
theorem econstructor_example :
    ∅ =[
      X := 2;
      if (X ≤ 1) {
        Y := 3
      } else {
        Z := 4
      }
    ]=> {Z ↦ 4, X ↦ 2} := by
  constructor
  · apply EvalR.asgn; rfl
  · apply EvalR.ifFalse
    · rfl
    · apply EvalR.asgn; rfl
```,
  "가설 찾기 20": [
Rocq에는 `apply` 대신 `eapply`를 쓰는 `auto`의 변형 `eauto`가 따로 있지만, `solve_by_elim`은 Lean의 `apply`를 쓰므로 처음부터 메타변수를 다룰 수 있습니다. 다음 예제에서는 `solve_by_elim`에 `Exists.intro`와 `EvalR`의 생성자들을 후보로 더해 줍니다. Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로 Rocq의 `Hint Constructors`처럼 귀납적 정의의 생성자를 한꺼번에 더할 수 없어, `solve_by_elim`에는 생성자를 하나씩 적어야 합니다.
],
  "eauto_example": [
```lean
theorem eauto_example : ∃ s',
    {Y ↦ 1, X ↦ 2} =[
      if (X ≤ Y) {
        Z := Y - X
      } else {
        Y := X + Z
      }
    ]=> s' := by
  show_term solve_by_elim [Exists.intro, EvalR.skip, EvalR.asgn, EvalR.seq,
    EvalR.ifTrue, EvalR.ifFalse, EvalR.whileFalse, EvalR.whileTrue]
```

#output(severity: "information", ```
Try this:
  [apply] exact Exists.intro ("Y" →ₜ Aexp.eval {Y ↦ 1, X ↦ 2} (aexp {X + Z}) ; {Y ↦ 1, X ↦ 2})
    (EvalR.ifFalse rfl (EvalR.asgn rfl))
```)
],
  "가설 찾기 21": [
`show_term`이 보여 주는 증명 항에서 `solve_by_elim`이 어떤 사실들을 사용했는지 볼 수 있습니다. 최종 상태 `s'`의 값도 단일화를 통해 정해졌습니다.
],
  "가설 찾기 22": [
전문가의 팁: 탐색하는 택틱은 후보가 많을수록, 탐색 깊이가 깊을수록 느려집니다. `solve_by_elim`에 후보를 너무 많이 주거나 `maxDepth`를 크게 잡으면 상당히 느려질 수 있으므로, 필요한 만큼만 주는 것이 좋습니다.
],
  "가설 찾기 23": [
== 메타변수에 대한 제약 <lf-Auto--4>
],
  "가설 찾기 24": [
증명이 받아들여지려면 증명이 끝날 때까지 모든 메타변수가 정해져야 합니다. 그렇지 않으면 Lean은 (당연하게도) 증명을 받아들이지 않습니다. Lean 택틱은 증명 객체를 만들어 내며, 메타변수가 들어 있는 증명 객체는 완전하지 않다는 점을 기억하세요.
],
  "silly1": ```lean
theorem silly1 (P : Nat → Nat → Prop) (Q : Nat → Prop) :
    (∀ x y : Nat, P x y) →
    (∀ x y : Nat, P x y → Q x) →
    Q 42 := by
  intro hp hq
  apply hq
  apply hp
  -- 아직 y의 값을 고르는 목표 `case y ⊢ Nat`이 남아 있습니다
  exact 0
```,
  "가설 찾기 25": [
`apply hp` 다음에는 `?y`의 값을 정하는 목표 `y`(`⊢ Nat`)만 남습니다. 주된 증명 의무는 모두 끝냈지만 그 과정에서 `?y`의 값은 정해지지 않았다는 뜻입니다. Rocq는 이런 목표를 "선반(shelf)"에 치워 두고 경고를 내지만, Lean은 보통의 목표로 남겨 둡니다. 그래서 `exact 0`처럼 값을 직접 주어야 증명이 끝납니다. 마지막 줄을 지우면 "unsolved goals" 오류가 납니다. (직접 해 보세요!)
],
  "가설 찾기 26": none,
  "가설 찾기 27": [
또 다른 제약은, 메타변수가 만들어진 시점에 존재하지 않던 일반 변수를 포함하는 항으로는 그 메타변수를 인스턴스화할 수 없다는 것입니다. (이런 기술적 제약을 두는 이유는, 그런 인스턴스화를 허용하면 Lean 논리의 일관성이 깨지기 때문입니다.)
],
  "silly2": [
#code-role("error")[```lean
theorem silly2 (P : Nat → Nat → Prop) (Q : Nat → Prop) :
    (∃ y, P 42 y) →
    (∀ x y : Nat, P x y → Q x) →
    Q 42 := by
  intro hp hq
  apply hq
  obtain ⟨y, hp'⟩ := hp
  apply hp'
```]

#output(severity: "error", ```
Tactic `apply` failed: could not unify the type of `hp'`
  P 42 y
with the goal
  P 42 (?m.14 ⋯)

case a
P : Nat → Nat → Prop
Q : Nat → Prop
hq : ∀ (x y : Nat), P x y → Q x
y : Nat
hp' : P 42 y
⊢ P 42 (?m.14 ⋯)
```)
],
  "가설 찾기 28": [
Lean은 위와 같은 오류를 냅니다. 목표에서 `y` 자리에 `?m.…` `⋯`로 표시된 것이 `?y`인데, 이 메타변수는 `y`가 문맥에 들어오기 전에 만들어졌으므로 `y`로 인스턴스화할 수 없습니다. 그래서 `hp'`의 타입 `P 42 y`와 목표를 단일화하지 못합니다.
],
  "가설 찾기 29": none,
  "silly2_fixed": ```lean
theorem silly2_fixed (P : Nat → Nat → Prop) (Q : Nat → Prop) :
    (∃ y, P 42 y) →
    (∀ x y : Nat, P x y → Q x) →
    Q 42 := by
  intro hp hq
  obtain ⟨y, hp'⟩ := hp
  apply hq
  apply hp'
```,
  "가설 찾기 30": [
마지막 단계의 `apply hp'` 택틱은 목표의 메타변수를 변수 `y`와 단일화합니다.
],
  "가설 찾기 31": [
Rocq에서는 이 경우에 `assumption` 택틱이 존재 변수를 다루지 못하므로 `eassumption`이라는 택틱을 따로 써야 합니다. Lean의 `assumption`은 전제 중 하나가 메타변수의 인스턴스화를 고려했을 때 목표와 매치되면 그 목표를 풀어 주므로, 원한다면 `apply hp'` 대신 이것을 쓸 수 있습니다.
],
  "silly2_eassumption": ```lean
theorem silly2_eassumption (P : Nat → Nat → Prop) (Q : Nat → Prop) :
    (∃ y, P 42 y) →
    (∀ x y : Nat, P x y → Q x) →
    Q 42 := by
  intro hp hq
  obtain ⟨y, hp'⟩ := hp
  apply hq
  assumption
```,
  "가설 찾기 32": [
`solve_by_elim`은 이런 `apply`와 가설 사용을 탐색해 주므로 증명을 한층 더 간결하게 만들어 줍니다.
],
  "silly2_eauto": ```lean
theorem silly2_eauto (P : Nat → Nat → Prop) (Q : Nat → Prop) :
    (∃ y, P 42 y) →
    (∀ x y : Nat, P x y → Q x) →
    Q 42 := by
  intro hp hq
  obtain ⟨y, hp'⟩ := hp
  solve_by_elim
```,
  "가설 찾기 33": [
== 등식 해결기: `grind` 택틱 <lf-Auto--5>
],
  "가설 찾기 34": [
Lean에는 특정 수학·논리 분야를 위한 알고리즘에 기반해서 특정한 종류의 목표를 자동으로 풀 수 있는 특수 목적 택틱이 여럿 있습니다. 그런 택틱 가운데 하나인 `lia`는 이미 #link(<lf-Automation>)[Automation]에서 소개했고, 여기서는 하나를 더 배웁니다. 바로 `grind`입니다.
],
  "eq_example1": ```lean
theorem eq_example1 (A B C : Type) (f : A → B) (g : B → C) (x : A) (y : B) :
    y = f x → g y = g (f x) := by
  intro h
  rw [h]
```,
  "가설 찾기 35": [
위의 증명에서 `rw`를 할 때 사용하는 것이 바로 이 합동 성질입니다. 즉, `a = b`이면 `f a = f b`입니다. (#link(<lf-ProofObjects>)[ProofObjects] 장에서는 이 아이디어를 "라이프니츠 동등성"이라는 이름으로 더 깊이 살펴봅니다.)
],
  "가설 찾기 36": [
`grind` 택틱의 핵심에는 해석되지 않은 함수와 그 밖의 기호들이 있는 동등성에 대한 결정 절차인 _합동 폐포(congruence closure)_가 있습니다. `grind`는 여기에 산술 추론, 등록된 사실의 인스턴스화 같은 여러 절차를 더한 것입니다.
],
  "eq_example1'": ```lean
theorem eq_example1' (A B C : Type) (f : A → B) (g : B → C) (x : A) (y : B) :
    y = f x → g y = g (f x) := by
  grind
```,
  "eq_example2": ```lean
theorem eq_example2 (n m o p : Nat) :
    (n, o) = (m, p) →
    n = m := by
  grind

theorem eq_example3 (α : Type) (h : α) (t : List α) :
    [] ≠ h :: t := by
  grind
```,
  "ceval_deterministic_congruence": ```lean
theorem ceval_deterministic_congruence {c : Com} {st st₁ st₂ : State}
    (e₁ : st =[ c ]=> st₁) (e₂ : st =[ c ]=> st₂) : st₁ = st₂ := by
  induction e₁ generalizing st₂ <;> cases e₂ <;> subst_vars <;>
    (try solve_by_elim) <;>
    try grind  -- <---- 이것이 이전에 rw와 contradiction으로 증명했던
               --       4가지 경우를 해결함
  case seq.seq ih₁ ih₂ _ h₁ h₂ =>
    rw [ih₁ h₁] at *
    solve_by_elim
  case whileTrue.whileTrue ih₁ ih₂ _ _ h₁ h₂ =>
    -- whileTrue, b가 true인 경우
    rw [ih₁ h₁] at *
    solve_by_elim
```,
  "연습문제 automatic_solvers": body => exercise(stars: 2, name: "automatic_solvers", body),
  "cons_equal": ```lean
theorem cons_equal {α : Type} (n m : α) (l : List α) :
    n = m → n :: l = m :: l := by
  sorry

theorem plus_le_cancel_r (n m p : Nat) :
    n + p ≤ m + p → n ≤ m := by
  sorry

theorem no_half (n : Nat) :
    2 * n ≠ 1 := by
  sorry

theorem pair_equal {α : Type} (a b c d : α) (e : α × α) :
    (a, (b, c)) = (d, e) →
    e = (d, c) →
    b = d := by
  sorry
```,
  "가설 찾기 37": ```lean
end Auto
```,
)

#auto-chapter(..side(ids, parts, tokens: tokens))

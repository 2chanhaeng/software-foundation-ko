// ProofObjects: 커리-하워드 대응: 이 판의 몫. 본문은 /common/lf/proofobjects.typ에 있고, 이 파일은 이 판의 레이블(ids),
// 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/lf/proofobjects.typ": proofobjects
#show: chapter

#let ids = (
  "ProofObjects": <lf-ProofObjects>,
  "증명 스크립트": <lf-ProofObjects--1>,
  "양화사, 함의, 함수": <lf-ProofObjects--2>,
  "택틱으로 프로그래밍하기": <lf-ProofObjects--3>,
  "귀납 타입으로서의 논리 연결사": <lf-ProofObjects--6>,
  "논리곱": <lf-ProofObjects--6-1>,
  "논리합": <lf-ProofObjects--6-2>,
  "존재 양화": <lf-ProofObjects--6-3>,
  "True와 False": <lf-ProofObjects--6-4>,
  "동등성": <lf-ProofObjects--7>,
  "LANG의 신뢰 컴퓨팅 기반": <lf-ProofObjects--8>,
  "추가 연습문제": <lf-ProofObjects--9>,
  "Logic": <lf-Logic>,
)

#let tokens = (
  "nat": (body: [`Nat`], batchim: true),
  "list": [`List`],
  "ev": [`Even`],
  "Inductive": (body: [`inductive`], batchim: false),
  "A → B": [`A → B`],
  "ev_0 : ev 0": [`(Even.zero : Even 0)`],
  "ev_0": (body: [`Even.zero`], batchim: false),
  "ev 0": [`Even 0`],
  "ev_SS": (body: [`Even.succ_succ`], batchim: false),
  "ev n": (body: [`Even n`], batchim: true),
  "ev (S (S n))": [`Even (n + 2)`],
  "Print": [`#print`],
  "∀ X, list X": (body: [`{α : Type} → List α`], batchim: false),
  "nil": (body: [`List.nil`], batchim: true),
  "?Goal": [`?_`],
  "ev_plus4": (body: [`even_plus4`], batchim: false),
  "∀ n, ev n → ev (4 + n)": [`∀ (n : Nat), Even n → Even (n + 4)`],
  "fun n ⇒ blah": (body: [`fun n => blah`], batchim: false),
  "4 + n": (body: [`n + 4`], batchim: false),
  "S (S (S (S n)))": (body: [`n + 2 + 2`], batchim: false),
  "ev_plus2": [`even_plus2`],
  "P → Q": [`P → Q`],
  "∀ (_:P), Q": [`∀ (_ : P), Q`],
  "P ∧ Q": (body: [`P ∧ Q`], batchim: false),
  "or": (body: [`Or`], batchim: false),
  "∃ x, ev x": (body: [`∃ x, Even x`], batchim: false),
  "ex": (body: [`Exists`], batchim: false),
  "True": (body: [`True`], batchim: false),
  "False": [`False`],
  "match": (body: [`match`], batchim: false),
)

#let parts = (
  // ProofObjects
  "ProofObjects 1": [
#epigraph[
"알고리즘은 증명의 계산적 내용이다."
(Robert Harper)
]
],
  "ev": [
`Even` 성질의 형식적 정의를 다시 살펴봅시다. 설명을 위해 `Even.succ_succ`의 암묵적 인자 `{n : Nat}`을 명시적 인자로 바꾸어 두었습니다.

#hidden-code(```lean
-- 까다로운 실수를 저지르기 어렵게 하려고 이 설정을 켭니다.
set_option autoImplicit false
```)
```lean
namespace EvenProp
inductive Even : Nat → Prop where
  | zero : Even 0
  | succ_succ (n : Nat) (h : Even n) : Even (n + 2)
```
],
  "ProofObjects 2": [
타입과 명제 사이의 이 말장난, 즉 "타입을 가진다"라는 뜻으로 쓰인 `:`와 "…의 증명이다" 또는 "…에 대한 증거이다"라는 뜻으로 쓰인 `:` 사이의 말장난을 _커리-하워드 대응_이라고 합니다. 커리-하워드 대응은 논리의 세계와 계산의 세계 사이에 깊은 연결이 있음을 말해 줍니다.

#display(centered: true, ```
명제  ~  타입
증명  ~  프로그램
```)

간략한 역사와 현대적인 해설은 #citation[Wadler (2015)][Philip Wadler (2015). #link("https://dl.acm.org/citation.cfm?id=2699407")[“Propositions as Types”]\. _Communications of the ACM._ *58*(12), pp. 75–84.]를 참고하세요.
],
  "ProofObjects 3": [
`Even.succ_succ`의 타입은 이것이 두 인자(수 `n` 하나와 `Even n`에 대한 증거)를 받아 `n + 2`가 짝수라는 증거를 돌려주는 _함수_(더 정확히 말하면 데이터 _생성자_)라는 것을 말해 줍니다.

```lean
#check @Even.succ_succ
```

#output(severity: "information", ```
Even.succ_succ : ∀ (n : Nat), Even n → Even (n + 2)
```)
],
  "ev_4": ```lean
theorem even_4 : Even 4 := by
  apply Even.succ_succ
  apply Even.succ_succ
  apply Even.zero
```,
  "ProofObjects 4": [
```lean
#print even_4
```

#output(severity: "information", ```
theorem EvenProp.even_4 : Even 4 :=
Even.succ_succ 2 (Even.succ_succ 0 Even.zero)
```)
],
  "ProofObjects 5": [
```lean
#check (Even.succ_succ 2 (Even.succ_succ 0 Even.zero)
  : Even (2 + 2))
```

#output(severity: "information", ```
Even.succ_succ 2 (Even.succ_succ 0 Even.zero) : Even (2 + 2)
```)

식 `Even.succ_succ 2 (Even.succ_succ 0 Even.zero)`는 매개변수화된 생성자 `Even.succ_succ`를 구체적인 인자 `2`와 `0`, 그리고 그 전제인 `Even 2`와 `Even 0`에 대응하는 증명 객체로 인스턴스화합니다. 달리 생각하면 `Even.succ_succ`는 특정한 수에 적용되고 나면 그 수가 짝수라는 증거에 다시 적용되기를 기다리는 기본 "증거 생성자"라고 볼 수 있습니다. 그 타입

#display(centered: true, ```
∀ (n : Nat), Even n → Even (n + 2)
```)
],
  "ProofObjects 6": [
`List`의 `{α}`나 실제 `Even.succ_succ`의 `{n}`처럼 일부 인자가 암묵적이라는 점은 실은 아무런 차이도 만들지 않습니다. `List`는 여전히 인자 하나를 받고, `Even.succ_succ`는 여전히 인자 두 개를 받습니다. 암묵적 인자는 (`Even.succ_succ` 같은) 정의를 (`Even n`의 증명 같은) 명시적 인자에 적용할 때 일부 인자는 스스로 추론하라고 Lean에 알려 주는, 사용 편의를 위한 기능일 뿐입니다. 이 경우에는 `Even n`에 `n`이 들어 있으므로 애초에 `n`을 넘겨줄 필요가 없고, 중괄호를 써서 `{n}`처럼 암묵적 인자로 표시할 수 있습니다.
],
  "ev_4'": ```lean
theorem even_4' : Even 4 := by
  apply Even.succ_succ 2 (Even.succ_succ 0 Even.zero)
```,
  // 증명 스크립트
  "ev_4''": [
지금까지 이야기한 _증명 객체_는 Lean이 동작하는 방식의 핵심에 있습니다. Lean이 증명 스크립트를 따라갈 때 내부에서 일어나는 일은 증명 객체, 즉 증명하려는 명제를 타입으로 가지는 항을 점차 구성해 나가는 것입니다. `by` 뒤에 오는 택틱들은 모두 필요한 타입의 항을 어떻게 쌓아 올릴지 Lean에 알려 줍니다. 이 과정을 실제로 볼 수 있도록, 다음 택틱 증명의 여러 지점에서 증명 트리의 현재 상태를 보여 주는 `show_proof` 택틱을 마련해 두었습니다.

`show_proof`는 택틱 스크립트를 감싸서, 각 단계의 앞뒤로 부분 증명 항, 즉 아직 남은 증명 의무가 있는 자리에 _구멍_이 뚫린 항을 출력합니다. 항의 구멍은 `?_`로 표시됩니다.

#details(summary: [택틱: show\_proof])[
```lean
section ShowProof
open Lean Elab Tactic Meta

/-- Like `instantiateMVars`, but also substitutes holes
whose assignment Lean delays until they are complete
(e.g., the body under an `intro`). -/
partial def instantiatePartial (e : Expr) : MetaM Expr := do
  let e ← instantiateMVars e
  transform e (pre := fun e => do
    let .mvar m := e.getAppFn | return .continue
    let some d ← getDelayedMVarAssignment? m
      | return .continue
    let v ← instantiatePartial (mkMVar d.mvarIdPending)
    let args := e.getAppArgs
    let n := d.fvars.size
    let v :=
      (v.abstract d.fvars).instantiateRevRange 0 n args
    return .done (mkAppN v args[n:]))

/-- `show_proof tac₁ … tacₙ` runs the tactics in order,
printing the partial proof term (with `?_` for unfilled
holes) before the first tactic and after each one. -/
elab "show_proof" seq:tacticSeq : tactic => do
  let root ← getMainGoal
  let s := seq.raw[0]
  let tacs :=
    if s.getKind == ``Parser.Tactic.tacticSeqBracketed then
      s[1].getSepArgs
    else s[0].getSepArgs
  let render : TacticM Format := do
    let e ← instantiatePartial (mkMVar root)
    withOptions
      (fun o => (o.setBool `pp.mvars false).setBool
        `pp.fieldNotation false)
      (ppExpr e)
  let mut out ← render
  for t in tacs do
    evalTactic t
    let tac ← PrettyPrinter.ppTactic ⟨t⟩
    out := out ++ .line ++ .line ++ f!"after {tac}:" ++
      .nest 2 (.line ++ (← render))
  logInfo m!"{out}"

end ShowProof
```
]

```lean
theorem even_4'' : Even 4 := by
  show_proof
    apply Even.succ_succ
    apply Even.succ_succ
    apply Even.zero
```

#output(severity: "information", ```
?_

after apply Even.succ_succ:
  Even.succ_succ 2 ?_

after apply Even.succ_succ:
  Even.succ_succ 2 (Even.succ_succ 0 ?_)

after apply Even.zero:
  Even.succ_succ 2 (Even.succ_succ 0 Even.zero)
```)
],
  "ev_4'''": [
각 구멍은 하위 목표 하나에 대응하며, 하위 목표가 더 이상 남지 않으면 증명이 끝납니다. 이 시점에 우리가 만든 증거는 `theorem` 명령에 주어진 이름으로 전역 문맥(즉 Lean이 타입 검사에 사용하는 환경)에 저장됩니다.

택틱 증명은 편리하지만 Lean에서 꼭 필요한 것은 아닙니다. 원리적으로는 필요한 증거를 언제나 손으로 직접 구성할 수 있습니다. 그런 다음 (`by`와 택틱을 쓰는 대신) `:=` 바로 뒤에 증명 항을 직접 적어서 이 증거에 전역 이름을 붙이면 됩니다.

```lean
theorem even_4''' : Even 4 :=
  Even.succ_succ 2 (Even.succ_succ 0 Even.zero)
```
],
  "ev_8": [
```lean
#print even_4
#print even_4'
#print even_4''
#print even_4'''
```

#output(severity: "information", ```
theorem EvenProp.even_4 : Even 4 :=
Even.succ_succ 2 (Even.succ_succ 0 Even.zero)
```)

#output(severity: "information", ```
theorem EvenProp.even_4' : Even 4 :=
Even.succ_succ 2 (Even.succ_succ 0 Even.zero)
```)

#output(severity: "information", ```
theorem EvenProp.even_4'' : Even 4 :=
Even.succ_succ 2 (Even.succ_succ 0 Even.zero)
```)

#output(severity: "information", ```
theorem EvenProp.even_4''' : Even 4 :=
Even.succ_succ 2 (Even.succ_succ 0 Even.zero)
```)

#exercise(stars: 2, name: "eight_is_even")[
`Even 8`임을 보이는 택틱 증명과 증명 객체를 작성하세요.

```lean
theorem even_8_tactics : Even 8 := by
  sorry

theorem even_8_term : Even 8 :=
  sorry
```
]
],
  // 양화사, 함의, 함수
  "ev_plus4": ```lean
theorem even_plus4 (n : Nat) (h : Even n) :
    Even (n + 4) := by
  apply Even.succ_succ
  apply Even.succ_succ
  apply h
```,
  "ev_plus4'": ```lean
theorem even_plus4' : ∀ (n : Nat), Even n → Even (n + 4) :=
  fun (n : Nat) => fun (h : Even n) =>
    Even.succ_succ (n + 2) (Even.succ_succ n h)
```,
  "ev_plus4''": [
```lean
theorem even_plus4'' (n : Nat) (h : Even n) :
    Even (n + 4) :=
  Even.succ_succ (n + 2) (Even.succ_succ n h)

#check (even_plus4'' : ∀ (n : Nat), Even n → Even (n + 4))
```

=== 의존성, 동치, 증명 무관성 <lf-proof-irrelevance>
],
  "ev_plus2": [
이런 _의존 타입_은 대부분의 주류 프로그래밍 언어에서는 찾아볼 수 없지만, 지난 수십 년간 함수형 프로그래밍 커뮤니티에서 활발하게 이루어진 연구들이 (그리고 최근에는 무엇보다도 Lean이!) 보여 주듯 프로그래밍에서도 꽤 유용할 수 있습니다. 의존 타입은 람다 큐브의 "가장 높은 꼭짓점"에 자리합니다(_Programming Language Foundations_의 `Stlc` 장을 참고하세요). 타입이 다른 타입뿐 아니라 _값_에도 의존할 수 있는 것입니다.

함의(`→`)와 양화(`∀`)가 모두 증거에 대한 함수에 대응한다는 점에 유의하세요. 사실 이 둘은 정말로 같은 것입니다. `→`는 의존성이 없는 경우, 즉 화살표 왼쪽에 있는 타입에 이름을 붙일 필요가 없는 경우에 `∀`를 퇴화된 방식으로 쓴 것을 줄여 쓴 표기일 뿐입니다.

#display(centered: true, ```
   ∀ (x : Nat), Nat
=  ∀ (_ : Nat), Nat
=  Nat        → Nat
```)

예를 들어 다음 명제를 생각해 봅시다.

```lean
def even_plus2 : Prop :=
  ∀ (n : Nat), ∀ (E : Even n), Even (n + 2)
```
],
  "ev_plus2'": [
```lean
def even_plus2' : Prop :=
  ∀ (n : Nat), ∀ (_ : Even n), Even (n + 2)
```

또는 똑같은 것을 좀 더 익숙한 다른 방식으로 적을 수도 있습니다.

```lean
def even_plus2'' : Prop :=
  ∀ (n : Nat), Even n → Even (n + 2)
```
],
  "even_plus2_thm": [
Lean에서 정리의 진술을 쓸 때는 양화된 증거에 이름을 _붙이는_ 경우가 많으며, 그 이름은 흔히 `h`로 시작합니다.

```lean
theorem even_plus2_thm :
  ∀ (n : Nat) (heven : Even n), Even (n + 2) := by
    intro n h; constructor; assumption
```

또한 이름을 `:` 앞에 두기도 하는데, 이렇게 하면 `intro`를 쓸 필요가 없어집니다.

```lean
theorem even_plus2_thm' (n : Nat) (heven : Even n) :
    Even (n + 2) := by
    constructor; assumption
```

이 정리 진술들은 _모두_ 동치입니다! `def`를 쓸 때 우리는 진술, 즉 타입만 적는 것입니다. `theorem`을 쓸 때는 타입을 진술한 다음 `:=` 뒤에 (`by`와 택틱으로, 또는 항으로 직접) 증인을 제시하는 것입니다. 두 정의가 동치라는 것을 Lean 안에서 직접 보일 수도 있습니다.

```lean
theorem even_plus2_defs_same :
    even_plus2 = even_plus2'' := by rfl
```

정리의 진술은 타입일 뿐이라는 점을 기억하세요. 따라서 여기서 `rfl`은 두 타입을 비교하고 있을 뿐입니다.

두 정리는 어떨까요? 여기서는 두 _증명_이 같은지를 묻고 있는데, 이제 우리가 알다시피 두 증명은 모두 _함수_입니다. 그렇다면 `funext`를 써야 할까요?

```lean
theorem even_plus2_theorems_same :
    even_plus2_thm = even_plus2_thm' := by rfl
```

놀랍게도 그럴 필요가 없습니다. Lean에는 _정의상 증명 무관성_(definitional proof irrelevance)이라는 특별한 기능이 있기 때문입니다. 이에 따르면 같은 명제의 두 증명은 언제나 정의상 같습니다. 따라서 같은 증명을 다른 택틱으로 쓰든, 택틱 대신 항을 쓰든 원하는 대로 다시 써도 여전히 "같은 정리"를 얻게 됩니다.

```lean
theorem even_plus2_thm'' (n : Nat) (heven : Even n) :
    Even (n + 2) := by
    exact Even.succ_succ n heven

theorem even_plus2_theorems_still_same :
  even_plus2_thm = even_plus2_thm'' := by rfl
```

#quiz[
`Even`의 정의를 떠올려 봅시다.

#display(centered: true, ```
inductive Even : Nat → Prop where
  | zero : Even 0
  | succ_succ (n : Nat) (h : Even n) : Even (n + 2)
```)

이 식의 타입은 무엇일까요?

#display(centered: true, ```
fun (n : Nat) =>
  fun (h : Even n) =>
     Even.succ_succ (n + 2) (Even.succ_succ n h)
```)

(A) `∀ (n : Nat), Even n`

(B) `∀ (n : Nat), Even (n + 2)`

(C) `∀ (n : Nat), Even n → Even n`

(D) `∀ (n : Nat), Even n → Even (n + 2)`

(E) `∀ (n : Nat), Even n → Even (n + 4)`

(F) 타입을 매길 수 없음

#solution[
(E)

#code-role("unsaved")[```lean
#check (fun (n : Nat) =>
          fun (h : Even n) =>
            Even.succ_succ (n + 2) (Even.succ_succ n h)
        : ∀ (n : Nat), Even n → Even (n + 4))
```]
]
]
],
  // 택틱으로 프로그래밍하기
  "add2": [
```lean
def add2 : Nat → Nat := by
  show_proof
    intro n
    apply Nat.succ
    apply Nat.succ
    exact n
```

#output(severity: "information", ```
?_

after intro n:
  fun n => ?_

after apply Nat.succ:
  fun n => Nat.succ ?_

after apply Nat.succ:
  fun n => Nat.succ (Nat.succ ?_)

after exact n:
  fun n => Nat.succ (Nat.succ n)
```)

```lean
#print add2
```

#output(severity: "information", ```
def EvenProp.add2 : Nat → Nat :=
fun n => n.succ.succ
```)

```lean
#eval add2 2
```

#output(severity: "information", ```
4
```)

`def … :=` 뒤에 항이 아니라 `by`를 썼다는 점에 유의하세요. 이렇게 하면 Lean은 `Nat → Nat` 타입의 객체를 만들기 위해 _증명 스크립트 모드_로 들어갑니다.
],
  "add2_with_theorem_wrong": [
`def`와 `theorem`은 둘 다 항이나 `by`를 쓸 수 있는데, 그렇다면 둘 사이에 차이가 있기는 할까요? 하나 있습니다. `theorem`은 반드시 `Prop` 타입을 가져야 합니다.

#code-role("error")[```lean
theorem add2_with_theorem_wrong : Nat → Nat := by
    apply Nat.succ
```]

#output(severity: "error", ```
type of theorem `EvenProp.add2_with_theorem_wrong` is not a proposition
  Nat → Nat
```)

== 증명 객체를 점진적으로 만들기 (선택 사항) <lf-ProofObjects--4>

이 장 앞부분의 연습문제를 풀면서 눈치챘겠지만, 증명 객체를 구성하는 일은 그에 대응하는 택틱 증명을 구성하는 일보다 품이 더 듭니다. 다행히 구성을 도와주는 간단한 요령이 있습니다. _항_ `sorry`를 우리가 원하는 어떤 타입의 자리표시자로든 쓸 수 있다는 것입니다.

예를 들어 `8`이 짝수임을 보이는 증명 객체를 구성하는 과정을 차근차근 따라가 봅시다.

#hidden-code(```lean
section IncrementalProofObjects
set_option warn.sorry false
```)
```lean
theorem even_8_atmpt_1 : Even 8 := sorry
```

`Even.succ_succ`을 사용하면 `Even 8` 타입의 항을 구성할 수 있지 않을까요? `Even.succ_succ`의 타입이 다음과 같았음을 떠올려 봅시다.

#display(centered: true, ```
∀ (n : Nat), Even n → Even (n + 2)
```)

`6`이 짝수임을 보일 수 있다면 증명이 끝날 것입니다.

```lean
theorem even_8_atmpt_2 : Even 8 := Even.succ_succ 6 sorry
```

위 시도에서는 `6`이 짝수라는 증명을 생략했지만, 그 증명도 다음과 같이 같은 절차를 따라 쉽게 구성할 수 있습니다.

```lean
theorem even_8_atmpt_3 : Even 8 :=
  Even.succ_succ 6 (Even.succ_succ 4 sorry)

theorem even_8_atmpt_4 : Even 8 :=
  Even.succ_succ 6 (Even.succ_succ 4
    (Even.succ_succ 2 sorry))

theorem even_8_atmpt_5 : Even 8 :=
  Even.succ_succ 6 (Even.succ_succ 4
    (Even.succ_succ 2 (Even.succ_succ 0 Even.zero)))
```

정리하자면, 우리는 머릿속에 있는 비형식적 증명을 길잡이로 삼아, 증명의 복잡한 세부를 채우기 전에 큰 줄기부터 확인했습니다. `sorry` 항이 있기에 이렇게 할 수 있습니다.

== 증명에서 항의 실제 쓰임새 <lf-ProofObjects--5>

`Even` 예제에서는 증명과 항이 결국 같은 것임을 보여 주려고 항을 사용해 증명을 만드는 방법을 보였습니다. 하지만 바로 앞의 예제에서 보듯 그렇게 하는 것은 실용적이지 않습니다. 증명 항이 장황하고, 택틱 증명보다 작성하기도 따라가기도 더 어렵다고 할 만합니다. 그러니 자연스럽게 이런 질문이 생깁니다. _실제_ Lean 증명에서 항을 쓸 일이 있기는 할까요? 답은 '그렇다'입니다. 이렇게 항을 쓰는 것이 도움이 되고, 실제 Lean 개발에서는 오히려 적극적으로 권장되기까지 하는 예를 몇 가지 보이겠습니다.

Lean 증명에서 항이 가장 자주 쓰이는 곳을 몇 가지 꼽으면 다음과 같습니다.

1. `rfl`: _항_ `rfl`은 (같은 이름의 _택틱_ `rfl`을 가리키는) `by rfl` 대신 그 자체로 완전한 증명으로 아주 자주 쓰이며, Lean의 Mathlib에서는 오히려 이쪽을 선호해서 정의에 의해 성립하는 `@[simp]` 보조정리를 이런 식으로 작성합니다.

#hidden-code(```lean
end IncrementalProofObjects
```)
```lean
theorem two_add_two : 2 + 2 = 4 := rfl

@[simp]
theorem length_cons {α : Type} (x : α) (xs : List α) :
    (x :: xs).length = xs.length + 1 := rfl
```

2. 기존 보조정리를 간결하게 적용할 때(경우에 따라 증명에 점 표기법을 써서)

```lean
theorem add_comm_flip (a b : Nat) : b + a = a + b := Nat.add_comm b a
theorem le_chain {a b c : Nat} (h₁ : a ≤ b) (h₂ : b ≤ c) : a ≤ c :=
  Nat.le_trans h₁ h₂
```

3. `And` (`∧`), `Iff` (`↔`), `Exists` (`∃`)의 익명 생성자와 사영 안에서

```lean
theorem and_swap {P Q : Prop} (h : P ∧ Q) : Q ∧ P := ⟨h.2, h.1⟩
theorem iff_swap {P Q : Prop} (h : P ↔ Q) : Q ↔ P := ⟨h.2, h.1⟩
theorem exists_double : ∃ n, n + n = 4 := ⟨2, rfl⟩
```

4. 함의를 위한 `fun`(`even_plus4'`에서처럼)

```lean
theorem imp_trans {P Q R : Prop} (hpq : P → Q) (hqr : Q → R) :
    P → R :=
  fun hp => hqr (hpq hp)
```

5. 구조체/인스턴스의 증명 필드(#link(<lf-Typeclasses>)[Typeclasses] 장의 Monoid 법칙에서처럼)

```lean
structure PosNat where
  val : Nat
  pos : 0 < val
def three : PosNat where
  val := 3
  pos := Nat.succ_pos 2
```

증명에서 항을 쓰면 택틱을 일일이 적는 것보다 더 간결하고 더 유용할 수 있습니다. 이 책의 증명에서 `rfl` 같은 항을 직접 써 보고 무엇을 발견하게 되는지 확인해 보세요!
],
  // 귀납 타입으로서의 논리 연결사
  "귀납 타입으로서의 논리 연결사 1": [
이제 Lean에서 택틱이 "특별한" 것이 아님을 보았습니다. 택틱은 항을 조작하는 도구일 뿐입니다. Lean의 논리 연결사 역시 "특별한" 것이 아니었음을 떠올려 봅시다. Lean에 내장된 것은 (함의를 특수한 경우로 포함하는) 전칭 양화뿐이고, 나머지 연결사는 모두 귀납적으로 정의됩니다. 항과 택틱의 관계를 더 잘 알게 되었으니, 이제 논리 연결사를 다루는 고급 방법을 깊이 살펴볼 수 있습니다.
],
  // 논리곱
  "and": [
#hidden-code(```lean
namespace Props
```)
#hidden-code(```lean
namespace AndPlayground
```)
```lean
structure And (P Q : Prop) : Prop where
  intro ::
  left : P
  right : Q
```

덮개를 조금 더 걷어 냈으니 이제 또 다른 사실을 밝힐 수 있습니다. `structure`는 매개변수에 이름이 붙은 생성자 하나를 가진 귀납 타입일 뿐입니다. 생성자의 이름은 기본적으로 `mk`인데, 이 예제에서처럼 `<name> ::`을 써서 `<name>`으로 바꿀 수 있습니다.

또한 이 `And` 정의가 Lean 코어의 `And`와 정확히 일치한다는 것도 확인할 수 있습니다. 둘 다 생성자 `intro`와 필드 `left`/`right`를 가진 `structure`입니다(다만 코어에서는 `P`와 `Q` 대신 `a`와 `b`를 씁니다).

```lean
#print _root_.And
```

#output(severity: "information", ```
structure _root_.And (a b : Prop) : Prop
number of parameters: 2
fields:
  _root_.And.left : a
  _root_.And.right : b
constructor:
  _root_.And.intro {a b : Prop} (left : a) (right : b) : a ∧ b
```)

이 정의가 #link(<lf-Poly>)[Poly] 장에서 정의한 `MyProd` 타입과 비슷하다는 점에 주목하세요. 유일한 차이는 `MyProd`는 `Type` 인자를 받는 반면 `And`는 `Prop` 인자를 받는다는 것뿐입니다.

```lean
#print MyProd
```

#output(severity: "information", ```
structure MyProd (α β : Type) : Type
number of parameters: 2
fields:
  MyProd.fst : α
  MyProd.snd : β
constructor:
  MyProd.mk {α β : Type} (fst : α) (snd : β) : MyProd α β
```)

이 유사성을 보면 왜 논리곱 가설에 `cases`나 `obtain` `⟨hp, hq⟩`, `intro` `⟨hp, hq⟩` 패턴을 쓸 수 있는지 분명해질 것입니다. 경우 분석을 하면 `P ∧ Q`가 증명될 수 있었던 모든 방법을 고려할 수 있는데, `And`의 경우 그 방법은 `And.intro` 생성자 하나뿐입니다.

```lean
theorem proj1' (P Q : Prop) (hpq : And P Q) : P := by
  cases hpq with
  | intro hp _ => exact hp
```

다음은 `obtain`을 사용하는 예입니다.

```lean
theorem and_comm (P Q : Prop) : And P Q ↔ And Q P := by
  constructor
  · intro h
    obtain ⟨hp, hq⟩ := h
    constructor
    · exact hq
    · exact hp
  · intro h
    obtain ⟨hq, hp⟩ := h
    constructor
    · exact hp
    · exact hq
```

`And`의 `inductive`(`structure`) 정의를 택틱으로 다룰 수 있는 것처럼, 이 정의를 사용해 증명을 직접 만들 수도 있습니다.

#hidden-code(```lean
end AndPlayground
```)
```lean
theorem proj1'' (P Q : Prop) (hpq : P ∧ Q) : P :=
  match hpq with
  | And.intro hp _ => hp

theorem and_comm'_aux (P Q : Prop) (h : P ∧ Q) : Q ∧ P :=
  match h with
  | And.intro hp hq => And.intro hq hp

theorem and_comm' (P Q : Prop) : P ∧ Q ↔ Q ∧ P :=
  Iff.intro (and_comm'_aux P Q) (and_comm'_aux Q P)
```

여기서 `Iff.intro`는 `And.intro`와 같은 일을 합니다. 두 인자를 받아 `Iff` `structure`를 만듭니다.

#exercise(stars: 2, name: "conj_fact")[
다음 명제에 대한 증명 객체를 구성하세요.

```lean
theorem conj_fact : ∀ (P Q R : Prop),
    P ∧ Q → Q ∧ R → P ∧ R :=
  sorry
```
]

#quiz[
이 식의 타입은 무엇일까요?

#display(centered: true, ```
fun P Q R (h1 : And P Q) (h2 : And Q R) =>
  match h1, h2 with
  | And.intro hp _, And.intro _ hr => And.intro hp hr
```)

(A) `∀ (P Q R : Prop), P ∧ Q → Q ∧ R → P ∧ R`

(B) `∀ (P Q R : Prop), Q ∧ P → R ∧ Q → P ∧ R`

(C) `∀ (P Q R : Prop), P ∧ R`

(D) `∀ (P Q R : Prop), P ∨ Q → Q ∨ R → P ∨ R`

(E) 타입을 매길 수 없음

#solution[
(A)

#code-role("unsaved")[```lean
#check (fun P Q R (h1 : And P Q) (h2 : And Q R) =>
          match h1, h2 with
          | And.intro hp _, And.intro _ hr =>
            And.intro hp hr
        : ∀ (P Q R : Prop), P ∧ Q → Q ∧ R → P ∧ R)
```]
]
]
],
  // 논리합
  "or": [
#hidden-code(```lean
namespace OrPlayground
```)
```lean
inductive Or (P Q : Prop) : Prop where
  | inl : P → Or P Q
  | inr : Q → Or P Q
```

이 선언을 보면 논리합 가설에 `cases` 택틱을 썼을 때의 동작이 이해됩니다. 생성되는 하위 목표들이 `Or.inl`과 `Or.inr` 생성자의 모양과 일치하기 때문입니다.
],
  "inj_l": [
```lean
theorem inj_l : ∀ (P Q : Prop), P → Or P Q :=
  fun _ _ hp => Or.inl hp

theorem inj_l' (P Q : Prop) (hp : P) : Or P Q := by
  show_proof
    left
    exact hp
```

#output(severity: "information", ```
?_

after left:
  Or.inl ?_

after exact hp:
  Or.inl hp
```)

```lean
theorem or_elim : ∀ (P Q R : Prop),
    Or P Q → (P → R) → (Q → R) → R :=
  fun _ _ _ hpq hpr hqr =>
    match hpq with
    | Or.inl hp => hpr hp
    | Or.inr hq => hqr hq

theorem or_elim' (P Q R : Prop) (hpq : Or P Q)
    (hpr : P → R) (hqr : Q → R) : R := by
  cases hpq with
  | inl hp =>
    apply hpr
    exact hp
  | inr hq =>
    apply hqr
    exact hq
```

#exercise(stars: 2, name: "or_commut'")[
다음 명제에 대한 증명 객체를 구성하세요.

#hidden-code(```lean
end OrPlayground
```)
```lean
theorem or_commut' : ∀ (P Q : Prop), P ∨ Q → Q ∨ P :=
  sorry
```
]

#quiz[
이 식의 타입은 무엇일까요?

#display(centered: true, ```
fun P Q h =>
  match h with
  | Or.inl hp => @Or.inr Q P hp
  | Or.inr hq => @Or.inl Q P hq
```)

(A) `∀ P Q H, Q ∨ P ∨ H`

(B) `∀ (P Q : Prop), P ∨ Q → Q ∨ P`

(C) `∀ P Q H, P ∨ Q → Q ∨ P → H`

(D) `∀ (P Q : Prop), P ∨ Q → P ∨ Q`

(E) 타입을 매길 수 없음

#solution[
(B)

#code-role("unsaved")[```lean
#check (fun P Q h =>
          match h with
          | Or.inl hp => @Or.inr Q P hp
          | Or.inr hq => @Or.inl Q P hq
        : ∀ (P Q : Prop), P ∨ Q → Q ∨ P)
```]
]
]
],
  // 존재 양화
  "ex": [
존재 양화된 명제 `P`에 대한 증거를 내놓으려면 증인 `x`를 `P x`의 증명, 즉 `x`가 `P`를 만족한다는 증명과 함께 묶어 줍니다.

#hidden-code(```lean
namespace ExistsPlayground
```)
```lean
inductive Exists {α : Type} (P : α → Prop) : Prop where
  | intro : ∀ (w : α), P w → Exists P
```

이 정의는 조금 풀어서 설명할 필요가 있겠습니다. `Exists`는 `Exists P` 꼴의 명제를 만드는 데 쓸 수 있는데, 여기서 `P`는 술어, 즉 타입 `α`에 속하는 증인 값을 `Prop`으로 보내는 _함수_입니다. 그리고 `Exists.intro` 생성자는 증인 `w`와 `P w`의 증명이 주어졌을 때 `Exists P`에 대한 증거를 구성하는 방법을 제공합니다.
],
  "존재 양화 1": [
#hidden-code(```lean
end ExistsPlayground
```)
```lean
#check (Exists (fun n => Even n) : Prop)
```

#output(severity: "information", ```
∃ n, Even n : Prop
```)
],
  "some_nat_is_even": [
```lean
theorem some_nat_is_even : ∃ n, Even n :=
  Exists.intro 4
    (Even.succ_succ 2 (Even.succ_succ 0 Even.zero))
```

표준 라이브러리의 표기법은 위의 것을 조금 확장한 것으로, `∃ x y, P x y` 같은 구문 형태도 쓸 수 있게 해 줍니다. 또한 표준 라이브러리의 `Exists`는 `P`를 암묵적 인자로 받습니다.

#quiz[
다음 명제 중 `exists` `w`를 사용해 명시적인 증인 `w`를 제시하는 방식으로 증명되는 것은 무엇일까요?

(A) `∀ (x : Nat), (∃ n, x = n + 1) → x ≠ 0`

(B) `∀ (x : Nat), x ≠ 0 → (∃ n, x = n + 1)`

(C) `∀ (x : Nat), x = 0 → ¬(∃ n, x = n + 1)`

(D) `∀ (x : Nat), x = 4 → x ≠ 0`

(E) 위의 어느 것도 아님

#solution[
(B)

#code-role("unsaved")[```lean
example : ∀ (x : Nat), x ≠ 0 → (∃ n, x = n + 1) := by
  intro x h
  cases x with
  | zero =>
    exfalso
    apply h
    rfl
  | succ x' => exists x'
```]
]
]

#exercise(stars: 2, name: "ex_even_Sn")[
다음 명제에 대한 증명 객체를 구성하세요.

```lean
theorem ex_even_Sn : Exists (fun n => Even (n + 1)) :=
  sorry
```
]

증명 항에서 존재 양화를 분해하려면 그냥 `match`를 쓰면 됩니다.

```lean
theorem dist_exists_or_term (α : Type) (P Q : α → Prop) :
    (∃ x, P x ∨ Q x) → (∃ x, P x) ∨ (∃ x, Q x) :=
  fun h => match h with
           | Exists.intro x hx =>
               match hx with
               | Or.inl hpx => Or.inl (Exists.intro x hpx)
               | Or.inr hqx => Or.inr (Exists.intro x hqx)
```

#exercise(stars: 2, name: "ex_match")[
다음 명제에 대한 증명 객체를 구성하세요.

```lean
theorem ex_match : ∀ (A : Type) (P Q : A → Prop),
    (∀ (x : A), P x → Q x) →
    (∃ x, P x) → (∃ x, Q x) :=
  sorry
```
]
],
  // True와 False
  "True": [
```lean
inductive True : Prop where
  | intro : True
```

생성자가 하나뿐입니다. 즉 `True`를 만드는 방법은 정의상 하나뿐입니다. (하지만 참인 것을 진술하고 증명하는 방법은 아주 많습니다!)

#exercise(stars: 1, name: "p_implies_true")[
다음 명제에 대한 증명 객체를 구성하세요.

```lean
theorem p_implies_true : ∀ (P : Prop), P → True :=
  sorry
```
]
],
  "False": [
```lean
inductive False : Prop
```

즉 `False`는 생성자가 _하나도 없는_ 귀납 타입, 다시 말해 그에 대한 증거를 만들 방법이 전혀 없는 타입입니다. 따라서 (`sorry`를 바꿔 넣어) 다음 정의가 성공하도록 완성할 방법은 없습니다.

```lean
theorem contra : False := sorry
```

하지만 패턴 매칭으로 `False`를 분해하는 것은 _가능합니다_. 생성자가 없으므로 이와 매칭되는 패턴도 있을 수 없습니다. 이런 경우를 다루기 위해 Lean은 `nomatch` 구문을 사용합니다.

```lean
theorem false_implies_zero_eq_one : False → 0 = 1 :=
  fun contra => nomatch contra
```

평가할 분기가 하나도 없으므로 이 `nomatch` 식에는 `0 = 1`을 포함해 우리가 원하는 어떤 타입이든 줄 수 있습니다. 다행히도 이 `nomatch`가 평가되게 만드는 것은 절대 불가능합니다. 함수에 넘겨줄 `False` 타입의 값을 결코 만들 수 없기 때문입니다.

#exercise(stars: 1, name: "ex_falso_quodlibet'")[
다음 명제에 대한 증명 객체를 구성하세요.

```lean
theorem ex_falso_quodlibet' : ∀ (P : Prop), False → P :=
  sorry
```
]
],
  // 동등성
  "eq": [
#hidden-code(```lean
end Props
```)
#hidden-code(```lean
namespace EqualityPlayground
```)
```lean
inductive Eq {α : Type} : α → α → Prop where
  | refl : ∀ (x : α), Eq x x

scoped infix:50 " =' " => Eq
```

`Eq` 정의는 타입 `α`의 원소 쌍 사이의 관계를 나타냅니다. 원소 쌍 `a`와 `b`에 대해 `Eq a b`를 증명하는 방법은 `Eq.refl` 생성자를 쓰는 것뿐인데, 이 생성자는 모든 `x`에 대해 `Eq x x`를 요구하므로 `a`와 `b`가 _같은 것_일 수밖에 없게 만듭니다.

따라서 `Eq.refl`을 사용하면 예를 들어 `2 = 2`에 대한 증거를 구성할 수 있습니다. 그렇다면 `1 + 1 = 2`에 대한 증거를 구성하는 데에도 쓸 수 있을까요? 어쩌면 놀랍게도, 쓸 수 있습니다!

그 이유는 Lean이 간단한 계산 규칙들에 따라 _변환 가능한(convertible)_ 두 항을 "같은" 것으로 취급하기 때문입니다. `#eval`이 사용하는 규칙과 비슷한 이 규칙들에는 함수 적용의 평가, 정의의 인라인화, `match` 식의 단순화 등이 있습니다.

```lean
theorem four : 2 + 2 =' 1 + 3 := by
  apply Eq.refl
```

지금까지 `x = y` 꼴의 등식을 증명하는 데 사용해 온 `rfl` 택틱은 본질적으로 `apply` `Eq.refl`을 줄여 쓴 것에 지나지 않습니다.

택틱 기반의 동등성 증명에서는 이 변환 규칙들이 눈에 띄지 않게 작동합니다. Lean은 두 항이 정의상 같은지 검사할 때마다 — `rfl`이 목표 `x = y`를 닫을 때나, `exact`와 `apply`가 어떤 항을 기대되는 타입에 맞춰 단일화할 때처럼 — 먼저 양쪽을 이 계산 규칙들로 축약한 다음 비교합니다. Lean 옵션 `trace.Meta.isDefEq`를 켜면 무슨 일이 일어나는지 볼 수 있습니다.

```lean
set_option trace.Meta.isDefEq true in
example : 1 + 1 = 2 := rfl
```

명시적인 동등성 증명에서도 변환 규칙은 여전히 눈에 띄지 않게 작동하지만, 그 _결과_만큼은 증명 항 안에서 `Eq.refl`의 인자로 드러납니다.

```lean
theorem four' : 2 + 2 =' 1 + 3 :=
  Eq.refl 4

theorem singleton : ∀ (α : Type) (x : α),
    [] ++ [x] =' x :: [] :=
  fun (α : Type) (x : α) => Eq.refl [x]
```
],
  "eq_add": [
```lean
theorem eq_add : ∀ (n1 n2 : Nat),
    n1 =' n2 → (n1 + 1) =' (n2 + 1) :=
  fun n1 n2 heq =>
    match heq with
    | Eq.refl _ => Eq.refl (n1 + 1)
```

`n1 =' n2`에 대해 패턴 매칭을 하면, 만들어야 할 타입에서 `n2`가 `n1`로 바뀝니다. 그러므로 이제 `(n1 + 1) =' (n2 + 1)` 대신 `(n1 + 1) =' (n1 + 1)` 타입의 무언가를 만들어야 하고, 이것은 `Eq.refl (n1 + 1)`로 얻을 수 있습니다.

`rw`나 `rfl` 같은 늘 쓰던 택틱들을 사용하려 하면 택틱 기반 증명은 몇 가지 어려움에 부딪힙니다. 이 택틱들은 `=`처럼 Lean이 알고 있는 관계에는 통하지만, 우리가 만든 `='` 관계에는 통하지 않습니다. Lean에게 `='` 관계를 알려 줄 수도 있지만(`rfl`에는 반사성 보조정리를 등록해 주고, `rw`에는 `='` 관계가 `=` 관계가 되는 _몫 타입(quotient type)_ 안에서 작업하는 식으로), 그보다는 `cases`와 `apply`를 쓰는 편이 더 간단합니다.

#code-role("error")[```lean
example (n1 n2 : Nat) (heq : n1 =' n2) :
    (n1 + 1) =' (n2 + 1) := by
  rw [heq] -- _우리의_ =' 관계에는 통하지 않음
```]

#code-role("error")[```lean
example (n1 : Nat) : (n1 + 1) =' (n1 + 1) := by
  rfl -- _우리의_ =' 관계에는 통하지 않음
```]

```lean
theorem eq_add' (n1 n2 : Nat) (heq : n1 =' n2) :
    (n1 + 1) =' (n2 + 1) := by
  cases heq -- 목표에서 n2가 n1로 바뀜!
  apply Eq.refl
```
],
  "연습문제 eq_cons": body => exercise(stars: 2, name: "eq_cons", body),
  "eq_cons": ```lean
theorem eq_cons : ∀ (α : Type) (h1 h2 : α) (t1 t2 : List α),
    h1 =' h2 → t1 =' t2 → h1 :: t1 =' h2 :: t2 :=
  sorry
```,
  "equality__leibniz_equality": [
#exercise(stars: 2, name: "equality__leibniz_equality")[
동등성의 귀납적 정의는 _라이프니츠 동등성_을 함의합니다. 즉, "`x`와 `y`가 같다"라고 말할 때 우리가 뜻하는 바는 `x`에 대해 참인 모든 성질 `P`가 `y`에 대해서도 참이라는 것입니다. 이를 증명하세요.

```lean
theorem equality__leibniz_equality : ∀ (α : Type) (x y : α),
    x =' y → ∀ (P : α → Prop), P x → P y := by
  sorry
```
]
],
  "연습문제 equality__leibniz_equality_term": body => exercise(stars: 2, name: "equality__leibniz_equality_term", body),
  "equality__leibniz_equality_term": ```lean
theorem equality__leibniz_equality_term :
    ∀ (α : Type) (x y : α),
    x =' y → ∀ (P : α → Prop), P x → P y :=
  sorry
```,
  "leibniz_equality__equality": [
#exercise(stars: 2, name: "leibniz_equality__equality", optional: true)[
사실 동등성의 귀납적 정의가 라이프니츠 동등성과 _동치_임을 보이세요. 힌트: 증명은 꽤 짧습니다. 전건을 인스턴스화할 영리한 성질 `P`를 고안해서 증명을 작성할 수도 있고, Lean이 알아서 찾아내도록 맡길 수도 있습니다\...

```lean
theorem leibniz_equality__equality : ∀ (α : Type) (x y : α),
    (∀ (P : α → Prop), P x → P y) → x =' y := by
  sorry
```
]

#quiz[
다음 명제를 생각해 봅시다.

#display(centered: true, ```
∃ x, x + 3 =' 4
```)

이 명제에 대한 올바른 증명 객체는 다음 중 무엇일까요?

(A) `Eq.refl 4`

(B) `@Exists.intro Nat (z + 3 =' 4) 1 (Eq.refl 4)`

(C) `@Exists.intro Nat (fun z => z + 3 =' 4) 1 (Eq.refl 4)`

(D) `@Exists.intro Nat (fun z => z + 3 =' 4) 1 (Eq.refl 1)`

(E) 위의 어느 것도 아님

#solution[
#code-role("error")[```lean
theorem quiz1 : ∃ x, x + 3 =' 4 :=
  Eq.refl 4
```]

#code-role("error")[```lean
theorem quiz2 : ∃ x, x + 3 =' 4 :=
  @Exists.intro Nat (z + 3 =' 4) 1 (Eq.refl 4)
```]

#code-role("unsaved")[```lean
theorem quiz3 : ∃ x, x + 3 =' 4 :=
  @Exists.intro Nat (fun z => z + 3 =' 4) 1 (Eq.refl 4)
```]

#code-role("error")[```lean
theorem quiz4 : ∃ x, x + 3 =' 4 :=
  @Exists.intro Nat (fun z => z + 3 =' 4) 1 (Eq.refl 1)
```]
]
]
],
  // LANG의 신뢰 컴퓨팅 기반
  "or_bogus": [
그렇다면 Lean은 그 많고 복잡한 동작들을 어떻게 작은 코드베이스에 맡길 수 있을까요?

Lean은 두 층으로 이루어져 있습니다. _정교화기(elaborator)_는 크고 복잡합니다. 정교화기는 표기법, 암묵적 인자, `match`, 재귀, 택틱을 처리합니다. 정교화기가 내놓는 것은 Lean의 핵심 타입 이론으로 된 평범한 항이며, 정교화기는 이 항을 _커널_에 넘깁니다. 신뢰하는 것은 커널뿐입니다. 커널은 작고, 하는 일도 그 항을 타입 검사하는 것뿐입니다. 이때 두 타입이 같은지 판단하는 데 필요한 만큼만 계산을 합니다.

이렇게 나누어 두었기 때문에 정교화기나 택틱에 버그가 있더라도 Lean이 거짓인 정리를 받아들이는 일은 일어나지 않습니다. 최악의 경우라도 커널이 거부할 항이 만들어질 뿐입니다. 모든 선언은 항으로 직접 작성했든 택틱으로 만들었든 환경에 추가될 때 커널의 검사를 받습니다.

타입 검사기가 할 것이라고 예상할 만한 검사 두 가지, 즉 `match`의 완전성(exhaustiveness) 검사와 재귀 함수의 종료 검사는 정교화기에서 이루어집니다. 커널의 언어에는 사실 `match`도 재귀도 전혀 없기 때문입니다. 커널의 언어에서 값을 구조 분해하는 수단은 _재귀자(recursor)_라는 개념 하나뿐입니다. 재귀자는 그 구성상 완전하고 반드시 종료하는 원시 함수입니다. 정교화기는 어떤 정의를 커널이 생성한 재귀자들로 표현할 수 없으면 그 정의를 거부합니다.

여기에는 `partial def`처럼 가벼운 예외가 몇 가지 있지만, 그런 예외에는 `False`의 증명을 막기 위한 엄격한 규칙이 적용되며, 일반적으로 그런 버그를 잡아내는 것은 재귀자로 옮기는 과정입니다.

그냥 두었다면 `False`를 증명할 수 있게 해 주었을 정의를 정교화기가 거부하는 모습을 볼 수 있습니다.

#hidden-code(```lean
end EqualityPlayground
```)
#code-role("error")[```lean
theorem or_bogus : ∀ (P Q : Prop), P ∨ Q → P :=
  fun (P Q : Prop) (A : P ∨ Q) =>
    match A with
    | Or.inl h => h
```]
],
  "infinite_loop": [
#code-role("error")[```lean
def infinite_loop {α : Type} (n : Nat) : α :=
  infinite_loop n
termination_by structural n

theorem falso : False := infinite_loop 0
```]

재귀 함수 `infinite_loop`는 여러분이 원하는 어떤 타입 `α`의 값이든 돌려준다고 자처합니다. (`termination_by structural n` 표기는 이 함수가 `α`가 아니라 인자 `n`에 대해 재귀한다고 Lean에 알려 줍니다.) 만약 Lean이 `infinite_loop`를 허용한다면 `falso`를 정의할 수 있게 되고, 따라서 `False`에 대한 증거가 생기게 됩니다. 그래서 Lean은 `infinite_loop`를 거부합니다.

커널 말고도 우리는 `propext`처럼 Lean이 가정하는 몇 안 되는 _공리_도 신뢰합니다. `#print axioms` 명령은 어떤 정리가 어떤 공리에 의존하는지 보여 줍니다. `native_decide` 택틱은 한 걸음 더 나아가 Lean의 컴파일러까지 신뢰하며, 그래서 신중한 개발에서는 이 택틱을 피합니다.
],
  // 추가 연습문제
  "and_assoc": [
#exercise(stars: 2, name: "and_assoc")[
```lean
theorem and_assoc : ∀ (P Q R : Prop),
    P ∧ (Q ∧ R) → (P ∧ Q) ∧ R :=
  sorry
```
]

#exercise(stars: 3, name: "or_distributes_over_and")[
```lean
theorem or_distributes_over_and : ∀ (P Q R : Prop),
    P ∨ (Q ∧ R) ↔ (P ∨ Q) ∧ (P ∨ R) :=
  sorry
```
]

#exercise(stars: 3, name: "negations")[
```lean
theorem double_neg : ∀ (P : Prop),
    P → ¬¬P :=
  sorry
```

```lean
theorem contradiction_implies_anything : ∀ (P Q : Prop),
    (P ∧ ¬P) → Q :=
  sorry
```

```lean
theorem de_morgan_not_or : ∀ (P Q : Prop),
    ¬(P ∨ Q) → ¬P ∧ ¬Q :=
  sorry
```
]

#exercise(stars: 2, name: "currying")[
```lean
theorem curry : ∀ (P Q R : Prop),
    ((P ∧ Q) → R) → (P → (Q → R)) :=
  sorry
```

```lean
theorem uncurry : ∀ (P Q R : Prop),
    (P → (Q → R)) → ((P ∧ Q) → R) :=
  sorry
```
]

== 증명 무관성 다루기 <lf-ProofObjects--10>

#link(<lf-Logic>)[Logic] 장에서 함수 외연성(`funext`)이 Lean의 핵심 성질임을 보았습니다. 명제에 대해서도 비슷한 개념이 Lean에 있는데, 이번에는 _명제 외연성_이라는 핵심 공리의 형태로 존재합니다.

```lean
-- 명제 외연성을 풀어 쓰면 다음과 같습니다.
def propositional_extensionality : Prop :=
  ∀ (P Q : Prop), (P ↔ Q) → P = Q

-- Lean에서는 이것을 `propext`라고 부릅니다.
#check propext
```

#output(severity: "information", ```
propext {a b : Prop} : (a ↔ b) → a = b
```)
],
  "pe_implies_or_eq": [
#exercise(stars: 1, name: "pe_implies_or_eq", level: "advanced")[
명제 외연성으로부터 따라 나오는 다음 결과를 증명하세요.

```lean
theorem pe_implies_or_eq :
    propositional_extensionality →
    ∀ (P Q : Prop), (P ∨ Q) = (Q ∨ P) := by
  sorry
```
]

#exercise(stars: 1, name: "pe_implies_true_eq", level: "advanced")[
명제 외연성의 결과로서, 명제 `P`가 증명 가능하다면 그 명제는 `True`와 같음을 증명하세요.

```lean
theorem pe_implies_true_eq :
    propositional_extensionality →
    ∀ (P : Prop), P → True = P := by
  sorry
```
]

명제 외연성은 마침 동치인 서로 다른 두 _명제_를 같다고 보는 원리입니다. 이와 관련되어 있지만 구별되는 개념인 _증명 무관성_은 그와 달리 _같은_ 명제에 대한 서로 다른 두 _증명_을 같다고 보는 원리입니다.

```lean
def proof_irrelevance : Prop :=
  ∀ (P : Prop) (pf1 pf2 : P), pf1 = pf2
```

많은 증명 보조기에서는 이 사실을 곧바로 증명하려면 명제 외연성 같은 가정이 필요합니다. 기댈 공리가 없으면 같은 명제에 대한 두 증명은 그저 두 개의 항일 뿐이고, 둘이 같아야 할 까닭은 어디에도 없습니다. 하지만 이 장 앞부분의 #link(<lf-proof-irrelevance>)[의존성, 동치, 증명 무관성] 절을 떠올려 봅시다. Lean의 `Prop`은 타입 이론 안에 이미 증명 무관성을 내장하고 있어서, 같은 명제에 대한 두 증명은 무엇이든 자동으로 _정의상_ 같습니다. 그러므로 여기서는 `proof_irrelevance`가 공리 하나 없이 곧바로 성립합니다.

```lean
theorem proof_irrelevance_lean : proof_irrelevance :=
  fun _ _ _ => rfl

#print axioms proof_irrelevance_lean
```

#output(severity: "information", ```
'EvenProp.proof_irrelevance_lean' does not depend on any axioms
```)

#hidden-code(```lean
end EvenProp
```)

이것은 Lean의 타입 이론이 남다른 점 가운데 하나입니다. 다른 증명 보조기 대부분은 기본적으로 이 성질을 갖추고 있지 않거나, 사용자가 직접 골라서 써야 하는 별도의 특수 목적용 명제 종류에 대해서만 이 성질을 제공합니다.
],
)

#proofobjects(..side(ids, parts, tokens: tokens))

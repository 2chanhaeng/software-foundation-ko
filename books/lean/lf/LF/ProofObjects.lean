import SFLMeta
import LF.IndProp

open Verso.Genre Manual
open SFLMeta

#doc (Manual) "ProofObjects: 커리-하워드 대응" =>
%%%
tag := "ProofObjects"
htmlSplit := .never
file := some "ProofObjects"
%%%

```lean -show
-- 까다로운 실수를 저지르기 어렵게 하려고 이 설정을 켭니다.
set_option autoImplicit false
```

:::epigraph
"알고리즘은 증명의 계산적 내용이다."
(Robert Harper)
:::

::::terse
Programming and proving in Lean are two sides of the same coin.
Proofs manipulate evidence much as programs manipulate data.
::::

::::full
지금까지 보았듯이 Lean에는 {name}`Nat`이나 {name}`List` 같은 귀납 데이터 타입과 그 위의 함수를 사용하는 _프로그래밍_ 메커니즘과, ({name}`Even` 같은) 귀납적 명제, 함의, 전칭 양화 등을 사용해 그 프로그램의 성질을 _증명_하는 메커니즘이 모두 있습니다. 지금까지는 이 두 메커니즘을 대체로 서로 꽤 동떨어진 것처럼 다루었고, 많은 경우 이렇게 생각하는 편이 좋습니다. 하지만 Lean의 프로그래밍 기능과 증명 기능이 밀접하게 관련되어 있다는 단서도 이미 보았습니다. 예를 들어 `inductive` 키워드는 데이터 타입과 명제를 선언하는 데 모두 쓰이고, `→`는 데이터에 대한 함수의 타입과 논리적 함의를 나타내는 데 모두 쓰입니다. 이것은 단지 구문상의 우연이 아닙니다! 사실 Lean에서 프로그램과 증명은 거의 같은 것입니다. 이 장에서는 이 연결 관계를 더 자세히 살펴봅니다.

기본 아이디어는 이미 보았습니다. Lean에서 증명 가능성은 언제나 _증거_로 뒷받침됩니다. 기본적인 명제의 증명을 구성할 때 우리는 실제로 증거의 트리를 만들고 있는 것이며, 이 트리는 구체적인 자료 구조로 생각할 수 있습니다.

명제가 `A → B` 같은 함의라면, 그 증명은 증거 _변환기_, 즉 A에 대한 증거를 B에 대한 증거로 바꾸는 방법입니다. 따라서 근본적인 수준에서 보면 증명이란 그저 증거를 다루는 프로그램입니다.
::::

질문: 증거가 데이터라면, 명제 자체는 무엇일까요?

답: 명제는 타입입니다!

:::slidebreak
:::

{name}`Even` 성질의 형식적 정의를 다시 살펴봅시다. 설명을 위해 {name}`Even.succ_succ`의 암묵적 인자 `{n : Nat}`을 명시적 인자로 바꾸어 두었습니다.

```lean
namespace EvenProp
inductive Even : Nat → Prop where
  | zero : Even 0
  | succ_succ (n : Nat) (h : Even n) : Even (n + 2)
```

여기서 ":"는 "타입을 가진다" 또는 "…의 증명이다"라고 읽을 수 있습니다. 예를 들어 {name}`Even`의 정의에서 두 번째 줄은 {lean}`(Even.zero : Even 0)`임을 선언합니다. "{name}`Even.zero`는 {lean}`Even 0` 타입을 가진다" 대신 "{name}`Even.zero`는 {lean}`Even 0`의 증명이다"라고 말할 수 있습니다.

:::slidebreak
:::

타입과 명제 사이의 이 말장난, 즉 "타입을 가진다"라는 뜻으로 쓰인 `:`와 "…의 증명이다" 또는 "…에 대한 증거이다"라는 뜻으로 쓰인 `:` 사이의 말장난을 _커리-하워드 대응_이라고 합니다. 커리-하워드 대응은 논리의 세계와 계산의 세계 사이에 깊은 연결이 있음을 말해 줍니다.

```display +centered
명제  ~  타입
증명  ~  프로그램
```

간략한 역사와 현대적인 해설은 {citet Bib.wadler2015}[]를 참고하세요.

:::slidebreak
:::

이 연결로부터 유용한 통찰을 많이 얻을 수 있습니다. 우선 {name}`Even.succ_succ` 생성자의 타입을 자연스럽게 해석할 수 있습니다.

{name}`Even.succ_succ`의 타입은 이것이 두 인자(수 `n` 하나와 `Even n`에 대한 증거)를 받아 `n + 2`가 짝수라는 증거를 돌려주는 _함수_(더 정확히 말하면 데이터 _생성자_)라는 것을 말해 줍니다.

```lean (name := check_succ_succ)
#check @Even.succ_succ
```

```leanOutput check_succ_succ
Even.succ_succ : ∀ (n : Nat), Even n → Even (n + 2)
```

이것은 "{name}`Even.succ_succ`는 두 인자, 즉 수 `n`과 명제 `Even n`에 대한 증거를 받아서 명제 `Even (n + 2)`에 대한 증거를 내놓는 생성자이다"라고 읽을 수 있습니다.

:::slidebreak
:::

이제 앞에서 보았던 {name}`Even`에 관한 증명을 다시 살펴봅시다.

```lean
theorem even_4 : Even 4 := by
  apply Even.succ_succ
  apply Even.succ_succ
  apply Even.zero
```

일반적인 데이터 값이나 함수에서 그랬듯이, `#print` 명령을 사용하면 이 증명 스크립트로부터 만들어진 _증명 객체_를 볼 수 있습니다.

```lean (name := print_even_4)
#print even_4
```

```leanOutput print_even_4
theorem EvenProp.even_4 : Even 4 :=
Even.succ_succ 2 (Even.succ_succ 0 Even.zero)
```

:::slidebreak
:::

실제로 증명 스크립트를 전혀 쓰지 않고 이 증명 객체를 직접 적을 수도 있습니다.

```lean (name := check_even_4_term)
#check (Even.succ_succ 2 (Even.succ_succ 0 Even.zero)
  : Even (2 + 2))
```

```leanOutput check_even_4_term
Even.succ_succ 2 (Even.succ_succ 0 Even.zero) : Even (2 + 2)
```

::::full
식 {lean}`Even.succ_succ 2 (Even.succ_succ 0 Even.zero)`는 매개변수화된 생성자 {name}`Even.succ_succ`를 구체적인 인자 {lean}`2`와 {lean}`0`, 그리고 그 전제인 {lean}`Even 2`와 {lean}`Even 0`에 대응하는 증명 객체로 인스턴스화합니다. 달리 생각하면 {name}`Even.succ_succ`는 특정한 수에 적용되고 나면 그 수가 짝수라는 증거에 다시 적용되기를 기다리는 기본 "증거 생성자"라고 볼 수 있습니다. 그 타입

```display +centered
∀ (n : Nat), Even n → Even (n + 2)
```

은 바로 이 기능을 나타냅니다. 이는 다형적 타입 {lean}`{α : Type} → List α`가 생성자 {name}`List.nil`을 타입으로부터 그 타입의 원소를 담는 빈 리스트로 가는 함수로 생각할 수 있다는 사실을 나타내는 것과 같은 방식입니다.

{lean}`List`의 `{α}`나 실제 {name}`Even.succ_succ`의 `{n}`처럼 일부 인자가 암묵적이라는 점은 실은 아무런 차이도 만들지 않습니다. {name}`List`는 여전히 인자 하나를 받고, {name}`Even.succ_succ`는 여전히 인자 두 개를 받습니다. 암묵적 인자는 ({name}`Even.succ_succ` 같은) 정의를 (`Even n`의 증명 같은) 명시적 인자에 적용할 때 일부 인자는 스스로 추론하라고 Lean에 알려 주는, 사용 편의를 위한 기능일 뿐입니다. 이 경우에는 `Even n`에 `n`이 들어 있으므로 애초에 `n`을 넘겨줄 필요가 없고, 중괄호를 써서 `{n}`처럼 암묵적 인자로 표시할 수 있습니다.

{ref "Logic"}[Logic] 장에서 보았듯이, 함수 적용 구문을 사용하면 보조정리의 전칭 양화된 변수를 인스턴스화할 수 있을 뿐 아니라 그 보조정리가 요구하는 가정에 대한 증거도 넘겨줄 수 있습니다. 예를 들면 다음과 같습니다.
::::

::::terse
Similarly, as we've seen, we can directly apply theorems to
arguments in proof scripts:
::::

```lean
theorem even_4' : Even 4 := by
  apply Even.succ_succ 2 (Even.succ_succ 0 Even.zero)
```

# 증명 스크립트

::::full
지금까지 이야기한 _증명 객체_는 Lean이 동작하는 방식의 핵심에 있습니다. Lean이 증명 스크립트를 따라갈 때 내부에서 일어나는 일은 증명 객체, 즉 증명하려는 명제를 타입으로 가지는 항을 점차 구성해 나가는 것입니다. `by` 뒤에 오는 택틱들은 모두 필요한 타입의 항을 어떻게 쌓아 올릴지 Lean에 알려 줍니다. 이 과정을 실제로 볼 수 있도록, 다음 택틱 증명의 여러 지점에서 증명 트리의 현재 상태를 보여 주는 `show_proof` 택틱을 마련해 두었습니다.

`show_proof`는 택틱 스크립트를 감싸서, 각 단계의 앞뒤로 부분 증명 항, 즉 아직 남은 증명 의무가 있는 자리에 _구멍_이 뚫린 항을 출력합니다. 항의 구멍은 `?_`로 표시됩니다.

::::

::::terse
When we write a proof using tactics, what we are doing is
instructing Lean to build a proof object under the hood.  We can
see this using the custom tactic `show_proof`:
::::

::::details "택틱: show_proof"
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
::::

```lean (name := even_4_show_proof)
theorem even_4'' : Even 4 := by
  show_proof
    apply Even.succ_succ
    apply Even.succ_succ
    apply Even.zero
```

```leanOutput even_4_show_proof
?_

after apply Even.succ_succ:
  Even.succ_succ 2 ?_

after apply Even.succ_succ:
  Even.succ_succ 2 (Even.succ_succ 0 ?_)

after apply Even.zero:
  Even.succ_succ 2 (Even.succ_succ 0 Even.zero)
```

::::full
어느 순간이든 Lean은 "구멍"(여기서는 `?_` 등으로 표시됨)이 있는 항을 구성해 둔 상태이며, 이 구멍을 채우려면 어떤 타입의 증거가 필요한지 알고 있습니다.

각 구멍은 하위 목표 하나에 대응하며, 하위 목표가 더 이상 남지 않으면 증명이 끝납니다. 이 시점에 우리가 만든 증거는 `theorem` 명령에 주어진 이름으로 전역 문맥(즉 Lean이 타입 검사에 사용하는 환경)에 저장됩니다.
::::

:::slidebreak
:::

택틱 증명은 편리하지만 Lean에서 꼭 필요한 것은 아닙니다. 원리적으로는 필요한 증거를 언제나 손으로 직접 구성할 수 있습니다. 그런 다음 (`by`와 택틱을 쓰는 대신) `:=` 바로 뒤에 증명 항을 직접 적어서 이 증거에 전역 이름을 붙이면 됩니다.

```lean
theorem even_4''' : Even 4 :=
  Even.succ_succ 2 (Even.succ_succ 0 Even.zero)
```

::::::full
증명을 만드는 이 모든 방법은 결국 전역 환경에 정확히 같은 증거를 저장하게 됩니다.

```lean (name := print_all_even_4)
#print even_4
#print even_4'
#print even_4''
#print even_4'''
```

```leanOutput print_all_even_4
theorem EvenProp.even_4 : Even 4 :=
Even.succ_succ 2 (Even.succ_succ 0 Even.zero)
```

```leanOutput print_all_even_4
theorem EvenProp.even_4' : Even 4 :=
Even.succ_succ 2 (Even.succ_succ 0 Even.zero)
```

```leanOutput print_all_even_4
theorem EvenProp.even_4'' : Even 4 :=
Even.succ_succ 2 (Even.succ_succ 0 Even.zero)
```

```leanOutput print_all_even_4
theorem EvenProp.even_4''' : Even 4 :=
Even.succ_succ 2 (Even.succ_succ 0 Even.zero)
```

:::::exercise (rating := 2) (name := "eight_is_even")
{lean}`Even 8`임을 보이는 택틱 증명과 증명 객체를 작성하세요.

```lean
theorem even_8_tactics : Even 8 := by
  solution!
    apply Even.succ_succ
    apply Even.succ_succ
    apply even_4

theorem even_8_term : Even 8 :=
  solution!(Even.succ_succ 6 (Even.succ_succ 4 even_4))
```

:::gradeTheorem 1 even_8_tactics
:::

:::gradeTheorem 1 even_8_term
:::
:::::

::::::

# 양화사, 함의, 함수

(자료 구조와 프로그램이 사는) Lean의 계산 세계에는 타입에 화살표가 들어 있는 값이 두 종류 있습니다. `inductive`로 정의된 데이터 타입이 도입하는 _생성자_, 그리고 _함수_입니다.

마찬가지로 (우리가 증명을 수행하는) Lean의 논리 세계에는 함의에 대한 증거를 내놓는 방법이 두 가지 있습니다. `inductive`로 정의된 명제가 도입하는 생성자, 그리고... 함수입니다!

:::slidebreak
:::

예를 들어 다음 진술을 생각해 봅시다.

```lean
theorem even_plus4 (n : Nat) (h : Even n) :
    Even (n + 4) := by
  apply Even.succ_succ
  apply Even.succ_succ
  apply h
```

{name}`even_plus4`에 대응하는 증명 객체는 무엇일까요?

:::slidebreak
:::

우리가 찾는 것은 _타입_이 {lean}`∀ (n : Nat), Even n → Even (n + 4)`인 식, 즉 두 인자(수 하나와 증거 하나)를 받아 증거 하나를 돌려주는 _함수_입니다!

바로 이것입니다.

```lean
theorem even_plus4' : ∀ (n : Nat), Even n → Even (n + 4) :=
  fun (n : Nat) => fun (h : Even n) =>
    Even.succ_succ (n + 2) (Even.succ_succ n h)
```

::::full
`fun n => blah`는 "`n`이 주어지면 `blah`를 내놓는 함수"를 뜻하고, Lean은 `n + 4`와 `n + 2 + 2`를 같은 것으로 취급한다는 점을 떠올려 봅시다. 이 정의를 동치인 다른 방식으로 쓰면 다음과 같습니다.
::::

::::terse
Or equivalently:
::::

```lean
theorem even_plus4'' (n : Nat) (h : Even n) :
    Even (n + 4) :=
  Even.succ_succ (n + 2) (Even.succ_succ n h)

#check (even_plus4'' : ∀ (n : Nat), Even n → Even (n + 4))
```

:::slidebreak
:::

## 의존성, 동치, 증명 무관성
%%%
tag := "proof-irrelevance"
%%%

{name}`even_plus4`가 증명하는 명제를 함수 타입으로 보면 흥미로운 점이 하나 드러납니다. 두 번째 인자의 타입인 `Even n`이 첫 번째 인자 `n`의 _값_을 언급한다는 것입니다.

이런 _의존 타입_은 대부분의 주류 프로그래밍 언어에서는 찾아볼 수 없지만, 지난 수십 년간 함수형 프로그래밍 커뮤니티에서 활발하게 이루어진 연구들이 (그리고 최근에는 무엇보다도 Lean이!) 보여 주듯 프로그래밍에서도 꽤 유용할 수 있습니다. 의존 타입은 람다 큐브의 "가장 높은 꼭짓점"에 자리합니다(_Type Systems_의 `Stlc` 장을 참고하세요). 타입이 다른 타입뿐 아니라 _값_에도 의존할 수 있는 것입니다.

:::slidebreak
:::

함의(`→`)와 양화(`∀`)가 모두 증거에 대한 함수에 대응한다는 점에 유의하세요. 사실 이 둘은 정말로 같은 것입니다. `→`는 의존성이 없는 경우, 즉 화살표 왼쪽에 있는 타입에 이름을 붙일 필요가 없는 경우에 `∀`를 퇴화된 방식으로 쓴 것을 줄여 쓴 표기일 뿐입니다.

```display +centered
   ∀ (x : Nat), Nat
=  ∀ (_ : Nat), Nat
=  Nat        → Nat
```

::::full

예를 들어 다음 명제를 생각해 봅시다.

```lean
def even_plus2 : Prop :=
  ∀ (n : Nat), ∀ (E : Even n), Even (n + 2)
```

이 명제에 속하는 증명 항은 두 인자, 즉 수 `n`과 `n`이 짝수라는 어떤 증거 `E`를 받는 함수일 것입니다. 하지만 이 증거의 이름 `E`는 {name}`even_plus2`의 진술 나머지 부분에서 쓰이지 않으므로, 굳이 이름을 지어 주는 것은 좀 쓸데없는 일입니다. 대신 실제 이름 자리에 더미 식별자 `_`를 써서 다음과 같이 적을 수 있습니다.

```lean
def even_plus2' : Prop :=
  ∀ (n : Nat), ∀ (_ : Even n), Even (n + 2)
```

또는 똑같은 것을 좀 더 익숙한 다른 방식으로 적을 수도 있습니다.

```lean
def even_plus2'' : Prop :=
  ∀ (n : Nat), Even n → Even (n + 2)
```

일반적으로 "`P → Q`"는 "`∀ (_ : P), Q`"에 대한 문법적 설탕일 뿐입니다.

Lean에서 정리의 진술을 쓸 때는 양화된 증거에 이름을 _붙이는_ 경우가 많으며, 그 이름은 흔히 `h`로 시작합니다.

```lean
theorem even_plus2_thm :
  ∀ (n : Nat) (heven : Even n), Even (n + 2) := by
    intro n h; constructor; assumption
```

또한 이름을 `:` 앞에 두기도 하는데, 이렇게 하면 {tactic}`intro`를 쓸 필요가 없어집니다.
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
정리의 진술은 타입일 뿐이라는 점을 기억하세요. 따라서 여기서 {name}`rfl`은 두 타입을 비교하고 있을 뿐입니다.

두 정리는 어떨까요? 여기서는 두 _증명_이 같은지를 묻고 있는데, 이제 우리가 알다시피 두 증명은 모두 _함수_입니다. 그렇다면 {tactic}`funext`를 써야 할까요?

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

::::

:::::quiz
{name}`Even`의 정의를 떠올려 봅시다.

```display +centered
inductive Even : Nat → Prop where
  | zero : Even 0
  | succ_succ (n : Nat) (h : Even n) : Even (n + 2)
```

이 식의 타입은 무엇일까요?

```display +centered
fun (n : Nat) =>
  fun (h : Even n) =>
     Even.succ_succ (n + 2) (Even.succ_succ n h)
```

(A) {lean}`∀ (n : Nat), Even n`

(B) {lean}`∀ (n : Nat), Even (n + 2)`

(C) {lean}`∀ (n : Nat), Even n → Even n`

(D) {lean}`∀ (n : Nat), Even n → Even (n + 2)`

(E) {lean}`∀ (n : Nat), Even n → Even (n + 4)`

(F) 타입을 매길 수 없음

:::quizSolution
(E)
```lean
#check (fun (n : Nat) =>
          fun (h : Even n) =>
            Even.succ_succ (n + 2) (Even.succ_succ n h)
        : ∀ (n : Nat), Even n → Even (n + 4))
```
:::
:::::

# 택틱으로 프로그래밍하기

:::suppressPreviousHeaderWhenTerse
:::

::::full
택틱 스크립트를 실행하는 대신 명시적인 항을 주어 증명을 만들 수 있다면, 반대로 명시적인 항을 적는 대신 택틱을 사용해 _프로그램_을 만들 수도 있는지 궁금할 것입니다.

물론 답은 '그렇다'입니다!

```lean (name := add2_show_proof)
def add2 : Nat → Nat := by
  show_proof
    intro n
    apply Nat.succ
    apply Nat.succ
    exact n
```

```leanOutput add2_show_proof
?_

after intro n:
  fun n => ?_

after apply Nat.succ:
  fun n => Nat.succ ?_

after apply Nat.succ:
  fun n => Nat.succ (Nat.succ ?_)

after exact n:
  fun n => Nat.succ (Nat.succ n)
```

```lean (name := print_add2)
#print add2
```

```leanOutput print_add2
def EvenProp.add2 : Nat → Nat :=
fun n => n.succ.succ
```

```lean (name := eval_add2)
#eval add2 2
```

```leanOutput eval_add2
4
```

`def … :=` 뒤에 항이 아니라 `by`를 썼다는 점에 유의하세요. 이렇게 하면 Lean은 {lean}`Nat → Nat` 타입의 객체를 만들기 위해 _증명 스크립트 모드_로 들어갑니다.

이 기능은 주로 의존 타입을 가진 함수를 작성할 때 유용한데, 이 책에서는 그런 함수를 더 깊이 다루지 않습니다. 하지만 이 기능은 Lean의 기본 아이디어들이 얼마나 균일하고 서로 직교하는지를 잘 보여 줍니다.

:::dev "Michael Hicks (mwhicks1)"
This statement is a bit mysterious. Why are dependent types special?
I think the answer is that they allow for more explicit specifications --
normal types are just not strong enough to say much about a function you might
ask tactics to synthesize. There are lots of Nat -> Nat functions,
but far fewer that ... insert dependent type here.
:::

`def`와 `theorem`은 둘 다 항이나 `by`를 쓸 수 있는데, 그렇다면 둘 사이에 차이가 있기는 할까요? 하나 있습니다. `theorem`은 반드시 {lean}`Prop` 타입을 가져야 합니다.

```lean +error -keep (name := add2_theorem_wrong)
theorem add2_with_theorem_wrong : Nat → Nat := by
    apply Nat.succ
```

```leanOutput add2_theorem_wrong
type of theorem `EvenProp.add2_with_theorem_wrong` is not a proposition
  Nat → Nat
```
::::

# 증명 객체를 점진적으로 만들기 (선택 사항)

:::suppressPreviousHeaderWhenTerse
:::

```lean -show
section IncrementalProofObjects
set_option warn.sorry false
```

::::full
이 장 앞부분의 연습문제를 풀면서 눈치챘겠지만, 증명 객체를 구성하는 일은 그에 대응하는 택틱 증명을 구성하는 일보다 품이 더 듭니다. 다행히 구성을 도와주는 간단한 요령이 있습니다. _항_ {lean}`sorry`를 우리가 원하는 어떤 타입의 자리표시자로든 쓸 수 있다는 것입니다.

예를 들어 {lean}`8`이 짝수임을 보이는 증명 객체를 구성하는 과정을 차근차근 따라가 봅시다.

```lean
theorem even_8_atmpt_1 : Even 8 := sorry
```

{name}`Even.succ_succ`을 사용하면 {lean}`Even 8` 타입의 항을 구성할 수 있지 않을까요? {name}`Even.succ_succ`의 타입이 다음과 같았음을 떠올려 봅시다.

```display +centered
∀ (n : Nat), Even n → Even (n + 2)
```

{lean}`6`이 짝수임을 보일 수 있다면 증명이 끝날 것입니다.

```lean
theorem even_8_atmpt_2 : Even 8 := Even.succ_succ 6 sorry
```

위 시도에서는 {lean}`6`이 짝수라는 증명을 생략했지만, 그 증명도 다음과 같이 같은 절차를 따라 쉽게 구성할 수 있습니다.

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

정리하자면, 우리는 머릿속에 있는 비형식적 증명을 길잡이로 삼아, 증명의 복잡한 세부를 채우기 전에 큰 줄기부터 확인했습니다. {lean}`sorry` 항이 있기에 이렇게 할 수 있습니다.
::::

```lean -show
end IncrementalProofObjects
```

# 증명에서 항의 실제 쓰임새

{name}`Even` 예제에서는 증명과 항이 결국 같은 것임을 보여 주려고 항을 사용해 증명을 만드는 방법을 보였습니다. 하지만 바로 앞의 예제에서 보듯 그렇게 하는 것은 실용적이지 않습니다. 증명 항이 장황하고, 택틱 증명보다 작성하기도 따라가기도 더 어렵다고 할 만합니다. 그러니 자연스럽게 이런 질문이 생깁니다. _실제_ Lean 증명에서 항을 쓸 일이 있기는 할까요? 답은 '그렇다'입니다. 이렇게 항을 쓰는 것이 도움이 되고, 실제 Lean 개발에서는 오히려 적극적으로 권장되기까지 하는 예를 몇 가지 보이겠습니다.

Lean 증명에서 항이 가장 자주 쓰이는 곳을 몇 가지 꼽으면 다음과 같습니다.

1. {lean}`rfl`: _항_ {lean}`rfl`은 (같은 이름의 _택틱_ {tactic}`rfl`을 가리키는) `by rfl` 대신 그 자체로 완전한 증명으로 아주 자주 쓰이며, Lean의 Mathlib에서는 오히려 이쪽을 선호해서 정의에 의해 성립하는 `@[simp]` 보조정리를 이런 식으로 작성합니다.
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

3. {name}`And` (`∧`), {name}`Iff` (`↔`), {name}`Exists` (`∃`)의 익명 생성자와 사영 안에서

```lean
theorem and_swap {P Q : Prop} (h : P ∧ Q) : Q ∧ P := ⟨h.2, h.1⟩
theorem iff_swap {P Q : Prop} (h : P ↔ Q) : Q ↔ P := ⟨h.2, h.1⟩
theorem exists_double : ∃ n, n + n = 4 := ⟨2, rfl⟩
```

4. 함의를 위한 `fun`({lean}`even_plus4'`에서처럼)
```lean
theorem imp_trans {P Q R : Prop} (hpq : P → Q) (hqr : Q → R) :
    P → R :=
  fun hp => hqr (hpq hp)
```

5. 구조체/인스턴스의 증명 필드({ref "Typeclasses"}[Typeclasses] 장의 Monoid 법칙에서처럼)
```lean
structure PosNat where
  val : Nat
  pos : 0 < val
def three : PosNat where
  val := 3
  pos := Nat.succ_pos 2
```

증명에서 항을 쓰면 택틱을 일일이 적는 것보다 더 간결하고 더 유용할 수 있습니다. 이 책의 증명에서 {name}`rfl` 같은 항을 직접 써 보고 무엇을 발견하게 되는지 확인해 보세요!

# 귀납 타입으로서의 논리 연결사

:::suppressPreviousHeaderWhenTerse
:::

::::full
이제 Lean에서 택틱이 "특별한" 것이 아님을 보았습니다. 택틱은 항을 조작하는 도구일 뿐입니다. Lean의 논리 연결사 역시 "특별한" 것이 아니었음을 떠올려 봅시다. Lean에 내장된 것은 (함의를 특수한 경우로 포함하는) 전칭 양화뿐이고, 나머지 연결사는 모두 귀납적으로 정의됩니다. 항과 택틱의 관계를 더 잘 알게 되었으니, 이제 논리 연결사를 다루는 고급 방법을 깊이 살펴볼 수 있습니다.
::::

```lean -show
namespace Props
```

## 논리곱

:::suppressPreviousHeaderWhenTerse
:::

::::::full
`P ∧ Q`가 성립함을 증명하려면 `P`와 `Q` 모두에 대한 증거를 제시해야 합니다. 따라서 `P ∧ Q`에 대한 증명 객체를 두 증명, 즉 `P`에 대한 증명과 `Q`에 대한 증명의 쌍으로 정의하는 것이 자연스럽습니다. 이로부터 다음 정의가 나옵니다.

```lean -show
namespace AndPlayground
```

```lean
structure And (P Q : Prop) : Prop where
  intro ::
  left : P
  right : Q
```

덮개를 조금 더 걷어 냈으니 이제 또 다른 사실을 밝힐 수 있습니다. `structure`는 매개변수에 이름이 붙은 생성자 하나를 가진 귀납 타입일 뿐입니다. 생성자의 이름은 기본적으로 `mk`인데, 이 예제에서처럼 `<name> ::`을 써서 `<name>`으로 바꿀 수 있습니다.

또한 이 {name}`And` 정의가 Lean 코어의 {lean}`And`와 정확히 일치한다는 것도 확인할 수 있습니다. 둘 다 생성자 {name _root_.And.intro}`intro`와 필드 {name _root_.And.left}`left`/{name _root_.And.right}`right`를 가진 `structure`입니다(다만 코어에서는 `P`와 `Q` 대신 `a`와 `b`를 씁니다).
```lean (name := print_core_and)
#print _root_.And
```

```leanOutput print_core_and
structure _root_.And (a b : Prop) : Prop
number of parameters: 2
fields:
  _root_.And.left : a
  _root_.And.right : b
constructor:
  _root_.And.intro {a b : Prop} (left : a) (right : b) : a ∧ b
```

이 정의가 {ref "Poly"}[Poly] 장에서 정의한 {name}`MyProd` 타입과 비슷하다는 점에 주목하세요. 유일한 차이는 {name}`MyProd`는 {lean}`Type` 인자를 받는 반면 {name}`And`는 {lean}`Prop` 인자를 받는다는 것뿐입니다.

```lean (name := print_myprod)
#print MyProd
```

```leanOutput print_myprod
structure MyProd (α β : Type) : Type
number of parameters: 2
fields:
  MyProd.fst : α
  MyProd.snd : β
constructor:
  MyProd.mk {α β : Type} (fst : α) (snd : β) : MyProd α β
```

:::slidebreak
:::

이 유사성을 보면 왜 논리곱 가설에 {tactic}`cases`나 {tactic}`obtain` `⟨hp, hq⟩`, {tactic}`intro` `⟨hp, hq⟩` 패턴을 쓸 수 있는지 분명해질 것입니다. 경우 분석을 하면 `P ∧ Q`가 증명될 수 있었던 모든 방법을 고려할 수 있는데, {name}`And`의 경우 그 방법은 {name}`And.intro` 생성자 하나뿐입니다.

```lean (name := proj1'_cases)
theorem proj1' (P Q : Prop) (hpq : And P Q) : P := by
  cases hpq with
  | intro hp _ => exact hp
```

다음은 {tactic}`obtain`을 사용하는 예입니다.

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

```lean -show
end AndPlayground
```

:::slidebreak
:::

{name}`And`의 `inductive`(`structure`) 정의를 택틱으로 다룰 수 있는 것처럼, 이 정의를 사용해 증명을 직접 만들 수도 있습니다.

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

여기서 {lean}`Iff.intro`는 {name}`And.intro`와 같은 일을 합니다. 두 인자를 받아 {name}`Iff` `structure`를 만듭니다.

:::::exercise (rating := 2) (name := "conj_fact")
다음 명제에 대한 증명 객체를 구성하세요.

```lean
theorem conj_fact : ∀ (P Q R : Prop),
    P ∧ Q → Q ∧ R → P ∧ R :=
  solution!(fun _ _ _ hpq hqr =>
    match hpq, hqr with
    | And.intro hp _, And.intro _ hr => And.intro hp hr)
```

:::gradeTheorem 2 conj_fact
:::
:::::

::::::

:::::quiz
::::full
이 식의 타입은 무엇일까요?

```display +centered
fun P Q R (h1 : And P Q) (h2 : And Q R) =>
  match h1, h2 with
  | And.intro hp _, And.intro _ hr => And.intro hp hr
```

(A) {lean}`∀ (P Q R : Prop), P ∧ Q → Q ∧ R → P ∧ R`

(B) {lean}`∀ (P Q R : Prop), Q ∧ P → R ∧ Q → P ∧ R`

(C) {lean}`∀ (P Q R : Prop), P ∧ R`

(D) {lean}`∀ (P Q R : Prop), P ∨ Q → Q ∨ R → P ∨ R`

(E) 타입을 매길 수 없음

:::quizSolution
(A)
```lean
#check (fun P Q R (h1 : And P Q) (h2 : And Q R) =>
          match h1, h2 with
          | And.intro hp _, And.intro _ hr =>
            And.intro hp hr
        : ∀ (P Q R : Prop), P ∧ Q → Q ∧ R → P ∧ R)
```
:::
::::

:::::

## 논리합

:::suppressPreviousHeaderWhenTerse
:::

::::::full
논리합의 귀납적 정의는 논리합의 양쪽에 하나씩, 생성자 두 개를 사용합니다.

```lean -show
namespace OrPlayground
```

```lean
inductive Or (P Q : Prop) : Prop where
  | inl : P → Or P Q
  | inr : Q → Or P Q
```

이 선언을 보면 논리합 가설에 {tactic}`cases` 택틱을 썼을 때의 동작이 이해됩니다. 생성되는 하위 목표들이 {name}`Or.inl`과 {name}`Or.inr` 생성자의 모양과 일치하기 때문입니다.

:::slidebreak
:::

이번에도 택틱에 기대지 않고 {name}`Or`가 들어간 정리의 증명 객체를 직접 작성할 수 있습니다.

```lean (name := inj_l'_show_proof)
theorem inj_l : ∀ (P Q : Prop), P → Or P Q :=
  fun _ _ hp => Or.inl hp

theorem inj_l' (P Q : Prop) (hp : P) : Or P Q := by
  show_proof
    left
    exact hp
```

```leanOutput inj_l'_show_proof
?_

after left:
  Or.inl ?_

after exact hp:
  Or.inl hp
```

:::slidebreak
:::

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

:::dev "Mike Hicks (mwhicks1)"
It is confusing that we don't use {tactic}`show_proof` here, but if we did, it doesn't show the
proof in the first example; it looks more like the second example directly. Should we
change the example? Maybe use the non-sameness to explain how proofs can differ?
:::

```lean -show
end OrPlayground
```

:::::exercise (rating := 2) (name := "or_commut'")
다음 명제에 대한 증명 객체를 구성하세요.

```lean
theorem or_commut' : ∀ (P Q : Prop), P ∨ Q → Q ∨ P :=
  solution!(fun (P Q : Prop) (h : P ∨ Q) =>
    match h with
    | Or.inl hp => Or.inr hp
    | Or.inr hq => Or.inl hq)
```

:::gradeTheorem 2 or_commut'
:::
:::::

::::::

:::::quiz
::::full
이 식의 타입은 무엇일까요?

```display +centered
fun P Q h =>
  match h with
  | Or.inl hp => @Or.inr Q P hp
  | Or.inr hq => @Or.inl Q P hq
```

(A) {lean}`∀ P Q H, Q ∨ P ∨ H`

(B) {lean}`∀ (P Q : Prop), P ∨ Q → Q ∨ P`

(C) {lean}`∀ P Q H, P ∨ Q → Q ∨ P → H`

(D) {lean}`∀ (P Q : Prop), P ∨ Q → P ∨ Q`

(E) 타입을 매길 수 없음

:::quizSolution
(B)
```lean
#check (fun P Q h =>
          match h with
          | Or.inl hp => @Or.inr Q P hp
          | Or.inr hq => @Or.inl Q P hq
        : ∀ (P Q : Prop), P ∨ Q → Q ∨ P)
```
:::
::::

:::::

## 존재 양화

:::suppressPreviousHeaderWhenTerse
:::

::::full
존재 양화된 명제 `P`에 대한 증거를 내놓으려면 증인 `x`를 `P x`의 증명, 즉 `x`가 `P`를 만족한다는 증명과 함께 묶어 줍니다.

```lean -show
namespace ExistsPlayground
```

```lean
inductive Exists {α : Type} (P : α → Prop) : Prop where
  | intro : ∀ (w : α), P w → Exists P
```
```lean -show
end ExistsPlayground
```

이 정의는 조금 풀어서 설명할 필요가 있겠습니다. {name}`Exists`는 `Exists P` 꼴의 명제를 만드는 데 쓸 수 있는데, 여기서 `P`는 술어, 즉 타입 `α`에 속하는 증인 값을 {lean}`Prop`으로 보내는 _함수_입니다. 그리고 {name}`Exists.intro` 생성자는 증인 `w`와 `P w`의 증명이 주어졌을 때 `Exists P`에 대한 증거를 구성하는 방법을 제공합니다.

:::slidebreak
:::

더 익숙한 형태인 {lean}`∃ x, Even x`는 문법적 설탕을 벗기면 {name}`Exists`가 들어간 식이 됩니다.

```lean (name := check_exists)
#check (Exists (fun n => Even n) : Prop)
```

```leanOutput check_exists
∃ n, Even n : Prop
```

{name}`Exists`가 들어간 증명 객체를 명시적으로 정의하는 방법은 다음과 같습니다.

```lean
theorem some_nat_is_even : ∃ n, Even n :=
  Exists.intro 4
    (Even.succ_succ 2 (Even.succ_succ 0 Even.zero))
```
::::

::::hide
```
/- APT: Move to IndPrinciples ? -/
/- FULL: Here's the induction principle that Lean generates: -/

    Check ex_ind
      : forall (α: Type) (P: α->Prop) (Q: Prop),
        (forall witness:α, P witness -> Q) ->
        (exists y, P y) ->
        Q.

/- FULL: This induction principle can be understood as follows: If we have
a function [f] that can construct evidence for [Q] given _any_
witness of type [α] together with evidence that this witness has
property [P], then from a proof of [ex α P] we can extract the
witness and evidence that must have been supplied to the
constructor, give these to [f], and thus obtain a proof of [Q]. -/
```
:::dev "Claude" PotentialImprovement
AI-TODO: About the hidden block above. Lean generates no `Exists.ind`; its
eliminators are `Exists.rec` and the derived `Exists.elim`.

Proposed fix: if un-hidden, port the block as `#check @Exists.elim` (or `@Exists.rec`) with a `leanOutput`, and adjust "the induction principle that Lean generates". Otherwise leave it.
:::
::::

표준 라이브러리의 표기법은 위의 것을 조금 확장한 것으로, `∃ x y, P x y` 같은 구문 형태도 쓸 수 있게 해 줍니다. 또한 표준 라이브러리의 {lean}`Exists`는 `P`를 암묵적 인자로 받습니다.

::::::quiz
::::full
다음 명제 중 {tactic}`exists` `w`를 사용해 명시적인 증인 `w`를 제시하는 방식으로 증명되는 것은 무엇일까요?

(A) {lean}`∀ (x : Nat), (∃ n, x = n + 1) → x ≠ 0`

(B) {lean}`∀ (x : Nat), x ≠ 0 → (∃ n, x = n + 1)`

(C) {lean}`∀ (x : Nat), x = 0 → ¬(∃ n, x = n + 1)`

(D) {lean}`∀ (x : Nat), x = 4 → x ≠ 0`

(E) 위의 어느 것도 아님

:::quizSolution
(B)
```lean
example : ∀ (x : Nat), x ≠ 0 → (∃ n, x = n + 1) := by
  intro x h
  cases x with
  | zero =>
    exfalso
    apply h
    rfl
  | succ x' => exists x'
```
:::
::::
::::::

::::::full
:::::exercise (rating := 2) (name := "ex_even_Sn")
다음 명제에 대한 증명 객체를 구성하세요.

```lean
theorem ex_even_Sn : Exists (fun n => Even (n + 1)) :=
  solution!(Exists.intro 1 (Even.succ_succ 0 Even.zero))
```

:::gradeTheorem 2 ex_even_Sn
:::
:::::
::::::

:::slidebreak
:::

증명 항에서 존재 양화를 분해하려면 그냥 {tactic}`match`를 쓰면 됩니다.

```lean
theorem dist_exists_or_term (α : Type) (P Q : α → Prop) :
    (∃ x, P x ∨ Q x) → (∃ x, P x) ∨ (∃ x, Q x) :=
  fun h => match h with
           | Exists.intro x hx =>
               match hx with
               | Or.inl hpx => Or.inl (Exists.intro x hpx)
               | Or.inr hqx => Or.inr (Exists.intro x hqx)
```

::::::full
:::::exercise (rating := 2) (name := "ex_match")
다음 명제에 대한 증명 객체를 구성하세요.

```lean
theorem ex_match : ∀ (A : Type) (P Q : A → Prop),
    (∀ (x : A), P x → Q x) →
    (∃ x, P x) → (∃ x, Q x) :=
  solution!(fun _ _ _ hpq hp =>
    match hp with
    | Exists.intro x hpx => Exists.intro x (hpq x hpx))
```

:::gradeTheorem 2 ex_match
:::
:::::
::::::

## {lean}`True`와 {lean}`False`

:::suppressPreviousHeaderWhenTerse
:::

::::::full
{lean}`True` 명제의 귀납적 정의는 간단합니다.

```lean
inductive True : Prop where
  | intro : True
```

생성자가 하나뿐입니다. 즉 {lean}`True`를 만드는 방법은 정의상 하나뿐입니다. (하지만 참인 것을 진술하고 증명하는 방법은 아주 많습니다!)

:::::exercise (rating := 1) (name := "p_implies_true")
다음 명제에 대한 증명 객체를 구성하세요.

```lean
theorem p_implies_true : ∀ (P : Prop), P → True :=
  solution!(fun _ _ => True.intro)
```

:::gradeTheorem 1 p_implies_true
:::
:::::

:::slidebreak
:::

{lean}`False`도 똑같이 간단합니다. 사실 너무 간단해서 언뜻 보면 구문이 잘못된 것처럼 보일 정도입니다!

```lean
inductive False : Prop
```

즉 {lean}`False`는 생성자가 _하나도 없는_ 귀납 타입, 다시 말해 그에 대한 증거를 만들 방법이 전혀 없는 타입입니다. 따라서 ({lean}`sorry`를 바꿔 넣어) 다음 정의가 성공하도록 완성할 방법은 없습니다.

```lean
theorem contra : False := sorry
```

:::slidebreak
:::

하지만 패턴 매칭으로 {lean}`False`를 분해하는 것은 _가능합니다_. 생성자가 없으므로 이와 매칭되는 패턴도 있을 수 없습니다. 이런 경우를 다루기 위해 Lean은 {tactic}`nomatch` 구문을 사용합니다.

```lean
theorem false_implies_zero_eq_one : False → 0 = 1 :=
  fun contra => nomatch contra
```

평가할 분기가 하나도 없으므로 이 {tactic}`nomatch` 식에는 {lean}`0 = 1`을 포함해 우리가 원하는 어떤 타입이든 줄 수 있습니다. 다행히도 이 {tactic}`nomatch`가 평가되게 만드는 것은 절대 불가능합니다. 함수에 넘겨줄 {lean}`False` 타입의 값을 결코 만들 수 없기 때문입니다.

:::::exercise (rating := 1) (name := "ex_falso_quodlibet'")
다음 명제에 대한 증명 객체를 구성하세요.

```lean
theorem ex_falso_quodlibet' : ∀ (P : Prop), False → P :=
  solution!(fun _ contra => nomatch contra)
```

:::gradeTheorem 1 ex_falso_quodlibet'
:::
:::::
::::::

```lean -show
end Props
```

# 동등성

:::suppressPreviousHeaderWhenTerse
:::

```lean -show
namespace EqualityPlayground
```

::::::full
Lean의 동등성 관계조차도 내장된 것이 아닙니다. 우리가 직접 정의할 수 있습니다.

```lean
inductive Eq {α : Type} : α → α → Prop where
  | refl : ∀ (x : α), Eq x x

scoped infix:50 " =' " => Eq
```

{name}`Eq` 정의는 타입 `α`의 원소 쌍 사이의 관계를 나타냅니다. 원소 쌍 `a`와 `b`에 대해 `Eq a b`를 증명하는 방법은 {name}`Eq.refl` 생성자를 쓰는 것뿐인데, 이 생성자는 모든 `x`에 대해 `Eq x x`를 요구하므로 `a`와 `b`가 _같은 것_일 수밖에 없게 만듭니다.

:::slidebreak
:::

따라서 {name}`Eq.refl`을 사용하면 예를 들어 {lean}`2 = 2`에 대한 증거를 구성할 수 있습니다. 그렇다면 {lean}`1 + 1 = 2`에 대한 증거를 구성하는 데에도 쓸 수 있을까요? 어쩌면 놀랍게도, 쓸 수 있습니다!

그 이유는 Lean이 간단한 계산 규칙들에 따라 _변환 가능한(convertible)_ 두 항을 "같은" 것으로 취급하기 때문입니다. `#eval`이 사용하는 규칙과 비슷한 이 규칙들에는 함수 적용의 평가, 정의의 인라인화, {tactic}`match` 식의 단순화 등이 있습니다.

```lean
theorem four : 2 + 2 =' 1 + 3 := by
  apply Eq.refl
```

:::slidebreak
:::

지금까지 `x = y` 꼴의 등식을 증명하는 데 사용해 온 {tactic}`rfl` 택틱은 본질적으로 {tactic}`apply` {name}`Eq.refl`을 줄여 쓴 것에 지나지 않습니다.

택틱 기반의 동등성 증명에서는 이 변환 규칙들이 눈에 띄지 않게 작동합니다. Lean은 두 항이 정의상 같은지 검사할 때마다 — {tactic}`rfl`이 목표 `x = y`를 닫을 때나, {tactic}`exact`와 {tactic}`apply`가 어떤 항을 기대되는 타입에 맞춰 단일화할 때처럼 — 먼저 양쪽을 이 계산 규칙들로 축약한 다음 비교합니다. Lean 옵션 {InlineLean.option}`trace.Meta.isDefEq`를 켜면 무슨 일이 일어나는지 볼 수 있습니다.

```lean
set_option trace.Meta.isDefEq true in
example : 1 + 1 = 2 := rfl
```

명시적인 동등성 증명에서도 변환 규칙은 여전히 눈에 띄지 않게 작동하지만, 그 _결과_만큼은 증명 항 안에서 {name}`Eq.refl`의 인자로 드러납니다.

```lean
theorem four' : 2 + 2 =' 1 + 3 :=
  Eq.refl 4

theorem singleton : ∀ (α : Type) (x : α),
    [] ++ [x] =' x :: [] :=
  fun (α : Type) (x : α) => Eq.refl [x]
```

:::slidebreak
:::

동등성 증명에 대해 패턴 매칭을 할 수도 있습니다.

```lean
theorem eq_add : ∀ (n1 n2 : Nat),
    n1 =' n2 → (n1 + 1) =' (n2 + 1) :=
  fun n1 n2 heq =>
    match heq with
    | Eq.refl _ => Eq.refl (n1 + 1)
```

`n1 =' n2`에 대해 패턴 매칭을 하면, 만들어야 할 타입에서 `n2`가 `n1`로 바뀝니다. 그러므로 이제 `(n1 + 1) =' (n2 + 1)` 대신 `(n1 + 1) =' (n1 + 1)` 타입의 무언가를 만들어야 하고, 이것은 `Eq.refl (n1 + 1)`로 얻을 수 있습니다.

:::slidebreak
:::

{tactic}`rw`나 {tactic}`rfl` 같은 늘 쓰던 택틱들을 사용하려 하면 택틱 기반 증명은 몇 가지 어려움에 부딪힙니다. 이 택틱들은 `=`처럼 Lean이 알고 있는 관계에는 통하지만, 우리가 만든 `='` 관계에는 통하지 않습니다. Lean에게 `='` 관계를 알려 줄 수도 있지만({tactic}`rfl`에는 반사성 보조정리를 등록해 주고, {tactic}`rw`에는 `='` 관계가 `=` 관계가 되는 _몫 타입(quotient type)_ 안에서 작업하는 식으로), 그보다는 {tactic}`cases`와 {tactic}`apply`를 쓰는 편이 더 간단합니다.

```lean +error -keep
example (n1 n2 : Nat) (heq : n1 =' n2) :
    (n1 + 1) =' (n2 + 1) := by
  rw [heq] -- _우리의_ =' 관계에는 통하지 않음
```

```lean +error -keep
example (n1 : Nat) : (n1 + 1) =' (n1 + 1) := by
  rfl -- _우리의_ =' 관계에는 통하지 않음
```

```lean
theorem eq_add' (n1 n2 : Nat) (heq : n1 =' n2) :
    (n1 + 1) =' (n2 + 1) := by
  cases heq -- 목표에서 n2가 n1로 바뀜!
  apply Eq.refl
```

:::::exercise (rating := 2) (name := "eq_cons")
다음 정리에 대한 증명 객체를 구성하세요. 동등성 가설에 대해 패턴 매칭을 사용하세요.

```lean
theorem eq_cons : ∀ (α : Type) (h1 h2 : α) (t1 t2 : List α),
    h1 =' h2 → t1 =' t2 → h1 :: t1 =' h2 :: t2 :=
  solution!(fun _ h1 _ t1 _ heq teq =>
    match heq, teq with
    | Eq.refl _, Eq.refl _ => Eq.refl (h1 :: t1))
```

:::gradeTheorem 2 eq_cons
:::
:::::

:::dev PotentialImprovement
```
(PR) The leibniz_equality exercise may confuse students
because of the reuse of = for local equality. In the solution, the
inversion cannot be replaced with a rewrite, as it can outside this
module, because rewrite does not understand local equality. A quick
fix is to use notation such as "x == y" locally.  Then it is clear
that the inversion replaces local equality with library
equality. But to really clarify, perhaps the exercise should be
moved to IndPrinciples.v, where the text can show the actual
definition of library equality (after the discussion of the simpler
principle for le to motivate the use of a parameter) and the
resulting eq_ind, and the exercise can ask for an explicit proof
term instead of a tactics-based proof.

(BCP) At least one reader did get confused by the rewrite failure.
And the harder exercise is also confusing for the same reason (have
to use apply instead of reflexivity).  Would be good to do
something about this.  I agree with moving it elsewhere, I think.

(PR) I have put the == quick fix in.

MRC 3/22: I have added [eq_add'] above to explain why [rewrite] and
[reflexivity] fail, and to show that [destruct] and [apply] will
work.  I've also added a second exercise to give the proof object,
which does not actually require [eq_ind]. I think the exercise
stands on its own here, now.
```
:::

:::::exercise (rating := 2) (name := "equality__leibniz_equality")
동등성의 귀납적 정의는 _라이프니츠 동등성_을 함의합니다. 즉, "`x`와 `y`가 같다"라고 말할 때 우리가 뜻하는 바는 `x`에 대해 참인 모든 성질 `P`가 `y`에 대해서도 참이라는 것입니다. 이를 증명하세요.

```lean
theorem equality__leibniz_equality : ∀ (α : Type) (x y : α),
    x =' y → ∀ (P : α → Prop), P x → P y := by
  solution!
    intro α x y heq P hpx
    cases heq
    exact hpx
```

:::gradeTheorem 2 equality__leibniz_equality
:::
:::::

:::::exercise (rating := 2) (name := "equality__leibniz_equality_term")
앞 연습문제의 증명 객체를 구성하세요. 필요한 것은 익명 함수와 패턴 매칭뿐입니다. 앞 연습문제에서 택틱으로 구성한 커다란 증명 항은 쓸데없이 복잡합니다. 힌트: 가능한 한 빨리 패턴 매칭을 하세요.

```lean
theorem equality__leibniz_equality_term :
    ∀ (α : Type) (x y : α),
    x =' y → ∀ (P : α → Prop), P x → P y :=
  solution!(fun _ _ _ heq =>
    match heq with
    | Eq.refl _ => fun _ hp => hp)
```

:::gradeTheorem 2 equality__leibniz_equality_term
:::
:::::

:::::exercise (rating := 2) (name := "leibniz_equality__equality") (optional := true)
사실 동등성의 귀납적 정의가 라이프니츠 동등성과 _동치_임을 보이세요. 힌트: 증명은 꽤 짧습니다. 전건을 인스턴스화할 영리한 성질 `P`를 고안해서 증명을 작성할 수도 있고, Lean이 알아서 찾아내도록 맡길 수도 있습니다...

```lean
theorem leibniz_equality__equality : ∀ (α : Type) (x y : α),
    (∀ (P : α → Prop), P x → P y) → x =' y := by
  solution!
    intro α x y h
    apply h (fun z => x =' z) -- `apply h`만 써도 됩니다. Lean이 `P`를 채워 줍니다.
    apply Eq.refl
```
:::::
::::::

:::::quiz
::::full
다음 명제를 생각해 봅시다.

```display +centered
∃ x, x + 3 =' 4
```

이 명제에 대한 올바른 증명 객체는 다음 중 무엇일까요?

(A) `Eq.refl 4`

(B) `@Exists.intro Nat (z + 3 =' 4) 1 (Eq.refl 4)`

(C) `@Exists.intro Nat (fun z => z + 3 =' 4) 1 (Eq.refl 4)`

(D) `@Exists.intro Nat (fun z => z + 3 =' 4) 1 (Eq.refl 1)`

(E) 위의 어느 것도 아님

:::quizSolution
```lean +error -keep
theorem quiz1 : ∃ x, x + 3 =' 4 :=
  Eq.refl 4
```

```lean +error -keep
theorem quiz2 : ∃ x, x + 3 =' 4 :=
  @Exists.intro Nat (z + 3 =' 4) 1 (Eq.refl 4)
```

```lean
theorem quiz3 : ∃ x, x + 3 =' 4 :=
  @Exists.intro Nat (fun z => z + 3 =' 4) 1 (Eq.refl 4)
```

```lean +error -keep
theorem quiz4 : ∃ x, x + 3 =' 4 :=
  @Exists.intro Nat (fun z => z + 3 =' 4) 1 (Eq.refl 1)
```
:::
::::
:::::

```lean -show
end EqualityPlayground
```

:::dev
-- ## Inversion, Again

-- :::suppressPreviousHeaderWhenTerse
-- :::

HIDE: PR: This section may be repetitive given the increased
attention paid to {tactic}`inversion`, and it may be ineffective since
this chapter is no longer on the recommended path. We need to
think about whether this kind of reinforcement of the tactic is
needed, and if so, where to place it for best impact.

BCP 11/18: I agree — this material is a bit redundant.  On the
other hand, the examples at the end may be helpful, so maybe it's
fine to leave it.
:::

# Lean의 신뢰 컴퓨팅 기반

:::suppressPreviousHeaderWhenTerse
:::

:::dev "Mike Hicks (mwhicks1)"
There is some overlap here and with the discussion of the TCB in Logic.lean.
For that matter, much of the discussion of logical connective proofs here
overlaps with the presentation in Logic.lean. This split feels non-optimal
to me. I wonder if we can consider some sort of merge of these two chapters.
:::

::::full
자동화된 증명 보조기라면 어느 것에나 따라오는 질문이 하나 있습니다. "왜 이것을 믿어야 하는가?" 즉, 구현에 버그가 있어서 그 모든 추론을 의심스럽게 만든다면 어떻게 할 것인가?

이런 우려를 완전히 잠재우는 것은 불가능하지만, Lean이 커리-하워드 대응에 기반하고 있다는 사실은 Lean에 튼튼한 토대를 마련해 줍니다. 명제는 그저 타입이고 증명은 그저 항이므로, 어떤 명제의 증명이라고 주장되는 것이 타당한지 검사하는 일은 결국 그 항을 _타입 검사_하는 일이 됩니다. 타입 검사기는 비교적 작고 단순한 프로그램이므로, Lean의 "신뢰 컴퓨팅 기반(trusted computing base)", 즉 올바르게 동작한다고 믿어야만 하는 코드 부분 역시 작습니다.

그렇다면 Lean은 그 많고 복잡한 동작들을 어떻게 작은 코드베이스에 맡길 수 있을까요?

Lean은 두 층으로 이루어져 있습니다. _정교화기(elaborator)_는 크고 복잡합니다. 정교화기는 표기법, 암묵적 인자, {tactic}`match`, 재귀, 택틱을 처리합니다. 정교화기가 내놓는 것은 Lean의 핵심 타입 이론으로 된 평범한 항이며, 정교화기는 이 항을 _커널_에 넘깁니다. 신뢰하는 것은 커널뿐입니다. 커널은 작고, 하는 일도 그 항을 타입 검사하는 것뿐입니다. 이때 두 타입이 같은지 판단하는 데 필요한 만큼만 계산을 합니다.

이렇게 나누어 두었기 때문에 정교화기나 택틱에 버그가 있더라도 Lean이 거짓인 정리를 받아들이는 일은 일어나지 않습니다. 최악의 경우라도 커널이 거부할 항이 만들어질 뿐입니다. 모든 선언은 항으로 직접 작성했든 택틱으로 만들었든 환경에 추가될 때 커널의 검사를 받습니다.

타입 검사기가 할 것이라고 예상할 만한 검사 두 가지, 즉 {tactic}`match`의 완전성(exhaustiveness) 검사와 재귀 함수의 종료 검사는 정교화기에서 이루어집니다. 커널의 언어에는 사실 {tactic}`match`도 재귀도 전혀 없기 때문입니다. 커널의 언어에서 값을 구조 분해하는 수단은 _재귀자(recursor)_라는 개념 하나뿐입니다. 재귀자는 그 구성상 완전하고 반드시 종료하는 원시 함수입니다. 정교화기는 어떤 정의를 커널이 생성한 재귀자들로 표현할 수 없으면 그 정의를 거부합니다.

여기에는 `partial def`처럼 가벼운 예외가 몇 가지 있지만, 그런 예외에는 {name}`False`의 증명을 막기 위한 엄격한 규칙이 적용되며, 일반적으로 그런 버그를 잡아내는 것은 재귀자로 옮기는 과정입니다.

그냥 두었다면 {name}`False`를 증명할 수 있게 해 주었을 정의를 정교화기가 거부하는 모습을 볼 수 있습니다.

```lean +error -keep
theorem or_bogus : ∀ (P Q : Prop), P ∨ Q → P :=
  fun (P Q : Prop) (A : P ∨ Q) =>
    match A with
    | Or.inl h => h
```

여기서 타입은 모두 올바르게 맞아떨어지지만, 이 {tactic}`match`는 {name}`Or`의 가능한 생성자 중 하나만 고려합니다. Lean의 완전성 검사는 이 정의를 거부합니다.

```lean +error -keep
def infinite_loop {α : Type} (n : Nat) : α :=
  infinite_loop n
termination_by structural n

theorem falso : False := infinite_loop 0
```

재귀 함수 `infinite_loop`는 여러분이 원하는 어떤 타입 `α`의 값이든 돌려준다고 자처합니다. (`termination_by structural n` 표기는 이 함수가 `α`가 아니라 인자 `n`에 대해 재귀한다고 Lean에 알려 줍니다.) 만약 Lean이 `infinite_loop`를 허용한다면 `falso`를 정의할 수 있게 되고, 따라서 {lean}`False`에 대한 증거가 생기게 됩니다. 그래서 Lean은 `infinite_loop`를 거부합니다.

커널 말고도 우리는 {name}`propext`처럼 Lean이 가정하는 몇 안 되는 _공리_도 신뢰합니다. `#print axioms` 명령은 어떤 정리가 어떤 공리에 의존하는지 보여 줍니다. {tactic}`native_decide` 택틱은 한 걸음 더 나아가 Lean의 컴파일러까지 신뢰하며, 그래서 신중한 개발에서는 이 택틱을 피합니다.
::::

# 추가 연습문제

:::suppressPreviousHeaderWhenTerse
:::

::::::full
다음 정리 대부분은 {ref "Logic"}[Logic] 장에서 이미 택틱으로 증명했습니다. 이번에는 이 정리들의 증명 객체를 직접 구성하세요.

:::::exercise (rating := 2) (name := "and_assoc")
```lean
theorem and_assoc : ∀ (P Q R : Prop),
    P ∧ (Q ∧ R) → (P ∧ Q) ∧ R :=
  solution!(fun _ _ _ h =>
    match h with
    | And.intro hp (And.intro hq hr) =>
      And.intro (And.intro hp hq) hr)
```

:::gradeTheorem 2 and_assoc
:::
:::::

:::::exercise (rating := 3) (name := "or_distributes_over_and")
```lean
theorem or_distributes_over_and : ∀ (P Q R : Prop),
    P ∨ (Q ∧ R) ↔ (P ∨ Q) ∧ (P ∨ R) :=
  solution!(fun _ _ _ =>
    Iff.intro
      (fun h =>
        match h with
        | Or.inl hp => And.intro (Or.inl hp) (Or.inl hp)
        | Or.inr (And.intro hq hr) =>
          And.intro (Or.inr hq) (Or.inr hr))
      (fun h =>
        match h with
        | And.intro hpq hpr =>
          match hpq, hpr with
          | Or.inl hp, _ | _, Or.inl hp => Or.inl hp
          | Or.inr hq, Or.inr hr =>
            Or.inr (And.intro hq hr)))
```

:::gradeTheorem 3 or_distributes_over_and
:::
:::::

:::::exercise (rating := 3) (name := "negations")
```lean
theorem double_neg : ∀ (P : Prop),
    P → ¬¬P :=
  solution!(fun _ hp hnp => hnp hp)
```

:::gradeTheorem 1 double_neg
:::

```lean
theorem contradiction_implies_anything : ∀ (P Q : Prop),
    (P ∧ ¬P) → Q :=
  solution!(fun _ _ h =>
    match h with
    | And.intro hp hnp => nomatch hnp hp)
```

:::gradeTheorem 1 contradiction_implies_anything
:::

```lean
theorem de_morgan_not_or : ∀ (P Q : Prop),
    ¬(P ∨ Q) → ¬P ∧ ¬Q :=
  solution!(fun _ _ h =>
    And.intro (fun hp => h (Or.inl hp))
      (fun hq => h (Or.inr hq)))
```

:::gradeTheorem 1 de_morgan_not_or
:::
:::::

:::::exercise (rating := 2) (name := "currying")
```lean
theorem curry : ∀ (P Q R : Prop),
    ((P ∧ Q) → R) → (P → (Q → R)) :=
  solution!(fun _ _ _ h hp hq =>
    h (And.intro hp hq))
```

:::gradeTheorem 1 curry
:::

```lean
theorem uncurry : ∀ (P Q R : Prop),
    (P → (Q → R)) → ((P ∧ Q) → R) :=
  solution!(fun _ _ _ h hpq =>
    match hpq with
    | And.intro hp hq => h hp hq)
```

:::gradeTheorem 1 uncurry
:::
:::::

::::::

# 증명 무관성 다루기

:::suppressPreviousHeaderWhenTerse
:::

::::::full
{ref "Logic"}[Logic] 장에서 함수 외연성({tactic}`funext`)이 Lean의 핵심 성질임을 보았습니다. 명제에 대해서도 비슷한 개념이 Lean에 있는데, 이번에는 _명제 외연성_이라는 핵심 공리의 형태로 존재합니다.

```lean (name := check_propext)
-- 명제 외연성을 풀어 쓰면 다음과 같습니다.
def propositional_extensionality : Prop :=
  ∀ (P Q : Prop), (P ↔ Q) → P = Q

-- Lean에서는 이것을 `propext`라고 부릅니다.
#check propext
```

```leanOutput check_propext
propext {a b : Prop} : (a ↔ b) → a = b
```

명제 외연성은 두 명제가 동치이면, 즉 서로가 서로를 함의하면 그 두 명제가 실제로 같다고 주장합니다. 두 명제의 _증명 객체_는 구문적으로 서로 다른 항일 수도 있습니다. 하지만 함수 외연성이 함수 사이의 구문적 차이를 무시하듯, 명제 외연성은 그런 차이를 무시합니다.

:::::exercise (rating := 1) (name := "pe_implies_or_eq") (level := Advanced)
명제 외연성으로부터 따라 나오는 다음 결과를 증명하세요.

```lean
theorem pe_implies_or_eq :
    propositional_extensionality →
    ∀ (P Q : Prop), (P ∨ Q) = (Q ∨ P) := by
  solution!
    unfold propositional_extensionality
    intro PE P Q
    apply PE (P ∨ Q) (Q ∨ P)
    apply Or.comm
```

:::gradeTheorem 1 pe_implies_or_eq
:::
:::::

:::::exercise (rating := 1) (name := "pe_implies_true_eq") (level := Advanced)
명제 외연성의 결과로서, 명제 `P`가 증명 가능하다면 그 명제는 {lean}`True`와 같음을 증명하세요.

```lean
theorem pe_implies_true_eq :
    propositional_extensionality →
    ∀ (P : Prop), P → True = P := by
  solution!
    unfold propositional_extensionality
    intro PE P p
    apply PE
    constructor
    · intro _
      exact p
    · intro _
      apply True.intro
```

:::gradeTheorem 1 pe_implies_true_eq
:::
:::::

명제 외연성은 마침 동치인 서로 다른 두 _명제_를 같다고 보는 원리입니다. 이와 관련되어 있지만 구별되는 개념인 _증명 무관성_은 그와 달리 _같은_ 명제에 대한 서로 다른 두 _증명_을 같다고 보는 원리입니다.

```lean
def proof_irrelevance : Prop :=
  ∀ (P : Prop) (pf1 pf2 : P), pf1 = pf2
```

많은 증명 보조기에서는 이 사실을 곧바로 증명하려면 명제 외연성 같은 가정이 필요합니다. 기댈 공리가 없으면 같은 명제에 대한 두 증명은 그저 두 개의 항일 뿐이고, 둘이 같아야 할 까닭은 어디에도 없습니다. 하지만 이 장 앞부분의 {ref "proof-irrelevance"}[의존성, 동치, 증명 무관성] 절을 떠올려 봅시다. Lean의 {lean}`Prop`은 타입 이론 안에 이미 증명 무관성을 내장하고 있어서, 같은 명제에 대한 두 증명은 무엇이든 자동으로 _정의상_ 같습니다. 그러므로 여기서는 {name}`proof_irrelevance`가 공리 하나 없이 곧바로 성립합니다.

```lean (name := check_pi)
theorem proof_irrelevance_lean : proof_irrelevance :=
  fun _ _ _ => rfl

#print axioms proof_irrelevance_lean
```

```leanOutput check_pi
'EvenProp.proof_irrelevance_lean' does not depend on any axioms
```

이것은 Lean의 타입 이론이 남다른 점 가운데 하나입니다. 다른 증명 보조기 대부분은 기본적으로 이 성질을 갖추고 있지 않거나, 사용자가 직접 골라서 써야 하는 별도의 특수 목적용 명제 종류에 대해서만 이 성질을 제공합니다.

::::::

```lean -show
end EvenProp
```

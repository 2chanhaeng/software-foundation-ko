// QuickChickInterface: QuickChick 참조 매뉴얼: 이 판의 몫. 본문은 /common/qc/quickchickinterface.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/qc/quickchickinterface.typ": quickchickinterface
#show: chapter

#let ids = (
  "QuickChickInterface": <qc-QuickChickInterface>,
  "Show 타입클래스": <qc-QuickChickInterface--1>,
  "생성기": <qc-QuickChickInterface--2>,
  "기본 타입": <qc-QuickChickInterface--2-1>,
  "구조적 조합자": <qc-QuickChickInterface--2-2>,
  "기본 생성기 조합자": <qc-QuickChickInterface--2-3>,
  "구간에서 고르기": <qc-QuickChickInterface--2-4>,
  "Gen과 GenSized 타입클래스": <qc-QuickChickInterface--2-5>,
  "귀납적 술어를 만족하는 데이터를 위한 생성기": <qc-QuickChickInterface--2-6>,
  "축소": <qc-QuickChickInterface--3>,
  "Shrink 타입클래스": <qc-QuickChickInterface--3-1>,
  "Arbitrary 타입클래스": <qc-QuickChickInterface--3-2>,
  "생성기 타입클래스 계층": <qc-QuickChickInterface--3-3>,
  "검사기": <qc-QuickChickInterface--4>,
  "기본 정의": <qc-QuickChickInterface--4-1>,
  "검사기 조합자": <qc-QuickChickInterface--4-2>,
  "결정 가능성": <qc-QuickChickInterface--5>,
  "Dec 타입클래스": <qc-QuickChickInterface--5-1>,
  "Dec_Eq 타입클래스": <qc-QuickChickInterface--5-2>,
  "인스턴스 자동 유도": <qc-QuickChickInterface--6>,
  "최상위 명령과 설정": <qc-QuickChickInterface--7>,
  "quickChick 명령줄 도구": <qc-QuickChickInterface--8>,
  "테스트 어노테이션": <qc-QuickChickInterface--8-1>,
  "변이체 어노테이션": <qc-QuickChickInterface--8-2>,
  "섹션 어노테이션": <qc-QuickChickInterface--8-3>,
  "명령줄 도구 플래그": <qc-QuickChickInterface--8-4>,
)

#let tokens = (
  "G": (body: [`Gen`], batchim: true),
  "A": (body: [`α`], batchim: false),
  "Show": (body: [`Repr`], batchim: false),
  "Gen": (body: [`Arbitrary`], batchim: false),
  "GenSized": (body: [`ArbitraryFueled`], batchim: false),
  "sized": (body: [`Gen.sized`], batchim: false),
  "Shrink": (body: [`Shrinkable`], batchim: true, rieul: true),
  "Arbitrary": (body: [`SampleableExt`], batchim: false),
  "Dec": (body: [`Decidable`], batchim: true, rieul: true),
  "Dec_Eq": (body: [`DecidableEq`], batchim: false),
  "quickChick": [`qctool`],
  "장 제목": (body: [QuickChickInterface: Plausible 참조 매뉴얼], batchim: false),
)

#let parts = (
  // QuickChickInterface
  "QuickChickInterface 1": ```lean
namespace QC.QuickChickInterface

open Plausible
```,
  "QuickChickInterface 2": [
Lean의 속성 기반 테스팅 라이브러리 Plausible은 생성기 조합자와 테스트 명령, 그리고 이들을 엮는 타입클래스를 제공합니다. 원문의 이 장은 QuickChick의 공개 인터페이스 전체를 모듈 타입 `QuickChickSig`로 설명합니다. 이 판은 그 순서를 따라가면서, 각 항목에 해당하는 Plausible(v4.37.0)의 선언을 `#check`와 `#print`로 직접 보여 줍니다. 해당하는 것이 없는 항목은 그렇다고 밝혀 둡니다.
],
  "QuickChickInterface 3": none,
  // Show 타입클래스
  "Show 타입클래스 1": [
Plausible은 반례를 출력할 때 Lean 코어의 `Repr` 타입클래스를 씁니다. `Repr`는 값을 `Std.Format`으로 바꾸는데, 둘째 인자는 괄호를 칠지 정할 때 쓰는 우선순위입니다.
],
  "Show": [
```lean
#print Repr
```

#output(severity: "information", ```
class Repr.{u} (α : Type u) : Type u
number of parameters: 1
fields:
  Repr.reprPrec : α → Nat → Std.Format
constructor:
  Repr.mk.{u} {α : Type u} (reprPrec : α → Nat → Std.Format) : Repr α
```)
],
  "Show 타입클래스 2": ```lean
example : Repr Nat := inferInstance
example : Repr Bool := inferInstance
example : Repr Int := inferInstance
example : Repr String := inferInstance

example {α : Type} [Repr α] : Repr (List α) := inferInstance
example {α β : Type} [Repr α] [Repr β] : Repr (α × β) := inferInstance
example {α : Type} [Repr α] : Repr (Option α) := inferInstance
example {α : Type} [Repr α] (p : α → Prop) : Repr {x : α // p x} := inferInstance
```,
  "Show 타입클래스 3": [
직접 만든 데이터 타입에 대한 `Repr` 인스턴스를 정의할 때, 보기 좋게 출력하려면 새 줄을 시작해야 할 때가 있습니다. 문자열에서는 `"\n"`이라고 쓰면 되고, `Std.Format`에서는 줄을 바꿀 수 있는 자리를 `Std.Format.line`으로 나타냅니다. 하지만 대개는 `deriving Repr`로 인스턴스를 유도하는 편이 간단합니다.
],
  "nl": [
```lean
#check (Std.Format.line : Std.Format)
```

#output(severity: "information", ```
Std.Format.line : Std.Format
```)
],
  // 생성기
  // 기본 타입
  "기본 타입 1": [
Plausible은 Lean 코어의 의사 난수 생성기 `StdGen`을 씁니다. `mkStdGen s`는 시드 `s`에서 시작하는 생성기를 만듭니다.
],
  "RandomSeed": [
```lean
#check @mkStdGen
```

#output(severity: "information", ```
@mkStdGen : optParam Nat 0 → StdGen
```)
],
  "G": [
```lean
#print Gen
```

#output(severity: "information", ```
@[reducible] def Plausible.Gen.{u} : Type u → Type u :=
fun α => RandT (ReaderT (ULift Nat) (Except GenError)) α
```)
],
  "기본 타입 2": [
`Gen.run g size`는 생성기 `g`를 크기 매개변수 `size`(생성되는 값의 최대 깊이를 나타내는 자연수)로 실행합니다. 무작위 시드는 받지 않고 Lean 전체가 함께 쓰는 난수 생성기(`IO.stdGenRef`)를 쓰므로, 결과는 실행할 때마다 달라집니다. 시드를 정해서 실행하려면 `runRandWith`를 씁니다.
],
  "run": [
```lean
#check @Gen.run
#check @runRandWith
```

#output(severity: "information", ```
@Gen.run : {α : Type} → Gen α → Nat → IO α
```)

#output(severity: "information", ```
@runRandWith : {m : Type → Type u_1} → [Monad m] → {α : Type} → Nat → RandT m α → m α
```)
],
  "기본 타입 3": [
QuickChick은 생성기마다 그 생성기가 낼 수 있는 결과들의 집합이라는 의미론(`semGen`)을 주고, 생성기에 대해 그 의미론으로 증명할 수 있게 합니다. Plausible에는 이런 의미론이 없습니다.
],
  "semGen": none,
  // 구조적 조합자
  "구조적 조합자 1": [
생성기는 여러 범용 타입클래스의 인스턴스이기도 합니다. Lean에서는 `Monad`, `Functor`, `Applicative` 같은 클래스가 코어에 있으므로 `do` 표기법과 `<$>`, `<*>`를 그대로 쓸 수 있습니다. `Gen`은 생성 실패를 나타내는 `MonadExcept GenError` 인스턴스도 가집니다.
],
  "구조적 조합자 2": ```lean
example : Monad Gen := inferInstance
example : Functor Gen := inferInstance
example : Applicative Gen := inferInstance
example : MonadExcept GenError Gen := inferInstance
```,
  "구조적 조합자 3": [
QuickChick에서는 실패할 수 있는 생성기를 `G (option A)`로 나타내고, 그런 생성기들을 이어 붙이는 bind의 변형 `bindGenOpt`를 둡니다. Plausible의 `Gen`은 처음부터 실패를 담고 있으므로(`Except GenError`) 그런 변형이 필요 없습니다. 생성기 안에서 `throw`로 실패하면 보통의 `bind`가 그 실패를 전파하고, 테스트 중에 생성기가 실패하면 그 사례는 버려집니다.
],
  "bindGenOpt": [
```lean
#print GenError
#check (throw (.genError "실패") : Gen Nat)
```

#output(severity: "information", ```
inductive Plausible.GenError : Type
number of parameters: 0
constructors:
Plausible.GenError.genError : String → GenError
```)

#output(severity: "information", ```
throw (GenError.genError "실패") : Gen Nat
```)
],
  // 기본 생성기 조합자
  "기본 생성기 조합자 1": [
`Gen.listOf g`는 원소 생성기 `g`로 임의 길이의 리스트(빈 리스트일 수도 있음)를 만듭니다. 길이는 0과 크기 매개변수 사이에서 고릅니다. `Gen.arrayOf`는 같은 일을 배열에 대해 합니다. 고정된 길이 `n`의 리스트를 만드는 QuickChick의 `vectorOf`에 해당하는 것은 없습니다(#link(<qc-QC>)[QC] 장에서 직접 정의했습니다).
],
  "listOf": [
```lean
#check @Gen.listOf
#check @Gen.arrayOf
```

#output(severity: "information", ```
@Gen.listOf : {α : Type u_1} → Gen α → Gen (List α)
```)

#output(severity: "information", ```
@Gen.arrayOf : {α : Type u_1} → Gen α → Gen (Array α)
```)
],
  "기본 생성기 조합자 2": [
`Gen.elements xs h`는 리스트 `xs`에서 원소 하나를 균등하게 고르는 생성기입니다. QuickChick의 `elems_`처럼 기본 원소를 받는 대신, `xs`가 비어 있지 않다는 증명 `h`를 받습니다.
],
  "elems_": [
```lean
#check @Gen.elements
```

#output(severity: "information", ```
@Gen.elements : {α : Type u_1} → (xs : List α) → 0 < xs.length → Gen α
```)
],
  "기본 생성기 조합자 3": [
`Gen.oneOfWithDefault g gs`는 `gs`가 비어 있으면 `g`를 쓰고, 그렇지 않으면 `gs`의 생성기 하나를 균등하게 골라 실행합니다. `Gen.oneOf`는 기본 생성기 대신 배열이 비어 있지 않다는 증명을 받는데, 이 증명은 생략하면 `by decide`로 채워집니다. 배열의 원소에 자유 변수가 있으면 `decide`가 증명하지 못하므로 그때는 증명을 직접 넘겨야 합니다.
],
  "oneOf_": [
```lean
#check @Gen.oneOfWithDefault
#check @Gen.oneOf
```

#output(severity: "information", ```
@Gen.oneOfWithDefault : {α : Type} → Gen α → List (Gen α) → Gen α
```)

#output(severity: "information", ```
@Gen.oneOf : {α : Type u_1} → (xs : Array (Gen α)) → autoParam (0 < xs.size) Gen.oneOf._auto_1 → Gen α
```)
],
  "기본 생성기 조합자 4": [
균등 분포가 아닌 다른 분포로 생성기를 고를 수도 있습니다. `Gen.frequency g gs`는 `gs`가 비어 있으면 `g`를 쓰고, 그렇지 않으면 각 쌍의 첫째 필드를 가중치로 삼아 둘째 필드의 생성기를 고릅니다. 예를 들어 `Gen.frequency z [(2, x), (3, y)]`는 40% 확률로 `x`를, 60% 확률로 `y`를 고릅니다.
],
  "freq_": [
```lean
#check @Gen.frequency
```

#output(severity: "information", ```
@Gen.frequency : {α : Type} → Gen α → List (Nat × Gen α) → Gen α
```)
],
  "기본 생성기 조합자 5": [
`Gen.backtrack gs`는 생성기 하나가 성공하거나 모든 생성기가 한 번씩 실패할 때까지 `gs`의 생성기들을 시도합니다. 생성기는 가중치에 따라(`Gen.frequency`처럼) 무작위로 선택되며, 각 생성기는 많아야 한 번 실행됩니다. QuickChick과 달리 실패는 `None`이 아니라 `Gen`의 오류로 나타냅니다.
],
  "backtrack": [
```lean
#check @Gen.backtrack
```

#output(severity: "information", ```
@Gen.backtrack : {α : Type u_1} → List (Nat × Gen α) → Gen α
```)
],
  "기본 생성기 조합자 6": [
내부적으로 `Gen` 모나드는 생성기가 접근할 수 있는 크기 매개변수를 숨기고 있습니다. `Gen.getSize`는 이 값을 읽고, `Gen.sized f`는 이 값을 받는 함수 `f`로 생성기를 만듭니다. `Gen.resize f g`는 크기를 `f`로 바꾼 채 `g`를 실행합니다. QuickChick의 `resize`와 달리 새 크기 대신 크기를 바꾸는 함수를 받습니다.
],
  "sized": [
```lean
#check @Gen.sized
#check @Gen.resize
#check @Gen.getSize
```

#output(severity: "information", ```
@Gen.sized : {α : Type} → (Nat → Gen α) → Gen α
```)

#output(severity: "information", ```
@Gen.resize : {α : Type u_1} → (Nat → Nat) → Gen α → Gen α
```)

#output(severity: "information", ```
Gen.getSize : Gen Nat
```)
],
  "기본 생성기 조합자 7": [
QuickChick에는 사전 조건이 있는 데이터를 생성하기 위한 생성 후 검사(generate-and-test) 조합자 `suchThatMaybe`가 있습니다. Plausible에는 이에 해당하는 조합자가 없습니다. 대신 테스트할 명제의 결정 가능한 전제가 가드 노릇을 해서, 전제를 만족하지 않는 입력은 버려집니다(아래 「검사기」 절을 보세요).
],
  "suchThatMaybe": none,
  "기본 생성기 조합자 8": [
QuickChick의 `elems_`, `oneOf_`, `freq_` 조합자는 모두 기본값을 받고, 하위 모듈 `QcDefaultNotation`이 이 기본값을 감추는 (밑줄이 없는) 표기법 `elems`, `oneOf`, `freq`를 제공합니다. Plausible에는 이런 표기법이 없습니다. 기본값을 받는 것은 `Gen.oneOfWithDefault`와 `Gen.frequency`이고, `Gen.elements`와 `Gen.oneOf`는 기본값 대신 비어 있지 않다는 증명을 받습니다.
],
  "기본 생성기 조합자 9": none,
  "기본 생성기 조합자 10": none,
  "기본 생성기 조합자 11": none,
  "기본 생성기 조합자 12": none,
  "기본 생성기 조합자 13": none,
  "기본 생성기 조합자 14": none,
  "기본 생성기 조합자 15": none,
  "기본 생성기 조합자 16": [
(QuickChick의 초기 버전에서는 이 조합자들을 `elements`, `oneof`, `frequency`라고 불렀습니다. Haskell QuickCheck에도 같은 이름의 조합자가 있습니다.)
],
  // 구간에서 고르기
  "구간에서 고르기 1": [
또한 무작위 함수가 주어진 어떤 구간에서든 모든 원소를 고를 수 있기를 기대합니다. Plausible에서 이 일은 `BoundedRandom` 타입클래스가 맡습니다. 그 연산 `randomR`은 구간의 양 끝과 `lo ≤ hi`의 증명을 받아, 구간 안에 있다는 증명이 붙은 값을 돌려줍니다.
],
  "구간에서 고르기 2": [
Plausible은 `Nat`, `Int`, `Fin (n + 1)` 등에 대한 `BoundedRandom` 인스턴스를 제공합니다.
],
  "구간에서 고르기 3": ```lean
example : BoundedRandom Id Nat := inferInstance
example : BoundedRandom Id Int := inferInstance
example (n : Nat) : BoundedRandom Id (Fin (n + 1)) := inferInstance
```,
  "구간에서 고르기 4": [
`Gen.choose α lo hi h`는 양 끝을 포함하여 `lo`와 `hi` 사이의 값을 생성합니다. `lo ≤ hi`의 증명 `h`를 받으므로, QuickChick과 달리 `hi < lo`인 구간은 아예 넘길 수 없습니다. `Gen.chooseNat`은 0과 크기 매개변수 사이의 자연수를, `Gen.chooseNatLt`는 상한을 포함하지 않는 구간의 자연수를, `Gen.chooseAny`는 `Random` 인스턴스가 있는 타입의 아무 값이나 생성합니다.
],
  "choose": [
```lean
#check @Gen.choose
#check @Gen.chooseNat
#check @Gen.chooseNatLt
#check @Gen.chooseAny
```

#output(severity: "information", ```
Gen.choose : (α : Type u_1) →
  [inst : LE α] → [BoundedRandom Id α] → (lo hi : α) → lo ≤ hi → Gen { a // lo ≤ a ∧ a ≤ hi }
```)

#output(severity: "information", ```
Gen.chooseNat : Gen Nat
```)

#output(severity: "information", ```
Gen.chooseNatLt : (lo hi : Nat) → lo < hi → Gen { a // lo ≤ a ∧ a < hi }
```)

#output(severity: "information", ```
Gen.chooseAny : (α : Type u_1) → [Random Id α] → Gen α
```)
],
  // Gen과 GenSized 타입클래스
  "Gen과 GenSized 타입클래스 1": [
`ArbitraryFueled`와 `Arbitrary`는 인스턴스를 무작위로 생성할 수 있는 타입클래스입니다. `ArbitraryFueled`는 재귀가 끝나도록 보장하는 연료(fuel)를 받는 생성기를 줍니다. `deriving Arbitrary`로 유도되는 것이 이 클래스의 인스턴스입니다.
],
  "GenSized": [
```lean
#print ArbitraryFueled
#print Arbitrary
```

#output(severity: "information", ```
class Plausible.ArbitraryFueled (α : Type) : Type
number of parameters: 1
fields:
  Plausible.ArbitraryFueled.arbitraryFueled : Nat → Gen α
constructor:
  Plausible.ArbitraryFueled.mk {α : Type} (arbitraryFueled : Nat → Gen α) : ArbitraryFueled α
```)

#output(severity: "information", ```
class Plausible.Arbitrary.{u} (α : Type u) : Type u
number of parameters: 1
fields:
  Plausible.Arbitrary.arbitrary : Gen α
constructor:
  Plausible.Arbitrary.mk.{u} {α : Type u} (arbitrary : Gen α) : Arbitrary α
```)
],
  "Gen과 GenSized 타입클래스 2": [
```lean
#check @instArbitraryOfArbitraryFueled
```

#output(severity: "information", ```
@instArbitraryOfArbitraryFueled : {α : Type} → [ArbitraryFueled α] → Arbitrary α
```)
],
  "Gen과 GenSized 타입클래스 3": ```lean
example : Arbitrary Bool := inferInstance
example : Arbitrary Nat := inferInstance
example : Arbitrary Int := inferInstance

example {α : Type} [Arbitrary α] : Arbitrary (List α) := inferInstance
example {α : Type} [Arbitrary α] : Arbitrary (Option α) := inferInstance
example {α β : Type} [Arbitrary α] [Arbitrary β] : Arbitrary (α × β) := inferInstance
```,
  // 귀납적 술어를 만족하는 데이터를 위한 생성기
  "귀납적 술어를 만족하는 데이터를 위한 생성기 1": [
QuickChick은 `P : A → Prop`가 성립하는 값만 생성하는 생성기를 위한 타입클래스 `GenSizedSuchThat`과 `GenSuchThat`도 제공합니다. Plausible에는 이런 클래스가 없지만, 부분타입(subtype)이 그 역할을 합니다. `∀ x : α, p x → β x` 꼴의 명제를 테스트할 때 `{x : α // p x}`에 대한 `SampleableExt` 인스턴스가 있으면, Plausible은 `α`의 값을 생성해서 `p`로 걸러 내는 대신 그 인스턴스로 `p`를 만족하는 값을 바로 생성합니다. 이 일을 하는 것이 다음 인스턴스입니다.
],
  "GenSizedSuchThat": [
```lean
#check @Testable.subtypeVarTestable
```

#output(severity: "information", ```
@Testable.subtypeVarTestable : {var : String} →
  {α : Type u_1} →
    {p β : α → Prop} →
      [(x : α) → PrintableProp (p x)] →
        [(x : α) → Testable (β x)] →
          [SampleableExt (Subtype p)] →
            {var' : String} → Testable (NamedBinder var (∀ (x : α), NamedBinder var' (p x → β x)))
```)
],
  "귀납적 술어를 만족하는 데이터를 위한 생성기 2": [
예를 들어 어떤 언어에 대한 타이핑 관계 `HasType : Exp → Ty → Prop`이 있다면, 타입 `T`를 가진 식만 만들어 내는 생성기를 `Arbitrary {e : Exp // HasType e T}` 인스턴스로 직접 작성할 수 있습니다. QuickChick과 달리 이런 생성기를 자동으로 유도하는 기능은 없습니다.
],
  "귀납적 술어를 만족하는 데이터를 위한 생성기 3": [
Plausible에서는 이런 인스턴스를 직접 부를 필요가 없습니다. 테스트할 명제를 `∀ x, p x → β x` 꼴로 쓰기만 하면 됩니다. 다음은 정렬된 리스트만 생성하는 인스턴스를 등록하고, 정렬된 리스트에 대한 (거짓) 속성을 테스트하는 예입니다. 반례의 `guard:` 줄 끝에 붙은 `(by construction)`은 사전 조건을 검사해서 거른 것이 아니라 생성기가 보장했다는 뜻입니다.
],
  "귀납적 술어를 만족하는 데이터를 위한 생성기 4": [
#code-role("error")[```lean
def sorted : List Nat → Bool
  | x :: y :: t => decide (x ≤ y) && sorted (y :: t)
  | _ => true

-- `lo` 이상의 수로 이루어진, 길이가 `n`인 정렬된 리스트
def genSorted (lo : Nat) : Nat → Gen (List Nat)
  | 0 => pure []
  | n + 1 => do
    let ⟨d, _⟩ ← Gen.choose Nat 0 3 (by decide)
    let t ← genSorted (lo + d) n
    return (lo + d) :: t

instance : Arbitrary {l : List Nat // sorted l = true} where
  arbitrary := do
    let l ← genSorted 0 (← Gen.getSize)
    -- 증명은 생성 후에 결정 절차로 얻습니다(실제로 실패하는 일은 없습니다).
    if h : sorted l = true then return ⟨l, h⟩
    else throw (.genError "정렬되지 않은 리스트")

#eval Testable.check (∀ l : List Nat, sorted l = true → l.length < 3)
  { randomSeed := some 42 }
```]

#output(severity: "error", ```
===================
Found a counter-example!
l := [0, 0, 0]
guard: true (by construction)
issue: 3 < 3 does not hold
(4 shrinks)
-------------------
```)
],
  "귀납적 술어를 만족하는 데이터를 위한 생성기 5": none,
  "귀납적 술어를 만족하는 데이터를 위한 생성기 6": none,
  "귀납적 술어를 만족하는 데이터를 위한 생성기 7": none,
  // 축소
  // Shrink 타입클래스
  "Shrink 타입클래스 1": [
`Shrinkable`은 큰 원소를 더 작은 원소들로 축소하는 연산을 가진 인스턴스들의 타입클래스입니다. 이 덕분에 Plausible은 반례를 찾았을 때 그보다 작은 반례를 찾을 수 있습니다. `shrink`의 기본값은 빈 리스트를 돌려주는, 즉 축소하지 않는 함수입니다.
],
  "Shrink": [
```lean
#print Shrinkable
```

#output(severity: "information", ```
class Plausible.Shrinkable.{u} (α : Type u) : Type u
number of parameters: 1
fields:
  Plausible.Shrinkable.shrink : α → List α :=
    fun x => []
constructor:
  Plausible.Shrinkable.mk.{u} {α : Type u} (shrink : α → List α) : Shrinkable α
```)
],
  "Shrink 타입클래스 2": ```lean
example : Shrinkable Bool := inferInstance
example : Shrinkable Nat := inferInstance
example : Shrinkable Int := inferInstance

example {α : Type} [Shrinkable α] : Shrinkable (List α) := inferInstance
example {α β : Type} [Shrinkable α] [Shrinkable β] : Shrinkable (α × β) := inferInstance
example {α : Type} [Shrinkable α] : Shrinkable (Option α) := inferInstance
```,
  // Arbitrary 타입클래스
  "Arbitrary 타입클래스 1": [
`SampleableExt` 타입클래스는 생성과 축소, 그리고 출력을 하나로 묶습니다. 함수처럼 직접 생성하거나 출력할 수 없는 타입을 위해, 대리 타입 `proxy`의 값을 생성해서 `interp`로 해석하는 방식을 씁니다.
],
  "Arbitrary": [
```lean
#print SampleableExt
```

#output(severity: "information", ```
class Plausible.SampleableExt.{u, v} (α : Sort u) : Sort (max u (v + 2))
number of parameters: 1
fields:
  Plausible.SampleableExt.proxy : Type v
  Plausible.SampleableExt.proxyRepr : Repr (SampleableExt.proxy α)
  Plausible.SampleableExt.shrink : Shrinkable (SampleableExt.proxy α)
  Plausible.SampleableExt.sample : Arbitrary (SampleableExt.proxy α)
  Plausible.SampleableExt.interp : SampleableExt.proxy α → α
constructor:
  Plausible.SampleableExt.mk.{u, v} {α : Sort u} (proxy : Type v) [proxyRepr : Repr proxy] [shrink : Shrinkable proxy]
    [sample : Arbitrary proxy] (interp : proxy → α) : SampleableExt α
```)
],
  // 생성기 타입클래스 계층
  "생성기 타입클래스 계층 1": ```lean
--  ArbitraryFueled
--        |
--        |
--    Arbitrary   Shrinkable   Repr
--          \         |        /
--           \        |       /
--             SampleableExt
```,
  "생성기 타입클래스 계층 2": [
어떤 타입에 `Arbitrary`, `Shrinkable`, `Repr` 인스턴스가 있으면 `SampleableExt` 인스턴스도 자동으로 생깁니다. 다만 리스트, 배열, 옵션, 곱 같은 타입에는 원소 타입의 `SampleableExt` 인스턴스로부터 만드는 전용 인스턴스가 따로 있어서, 그런 타입에 `Arbitrary` 인스턴스를 새로 정의해도 테스트에는 쓰이지 않습니다. 그런 타입의 생성기를 바꾸려면 `SampleableExt` 인스턴스 자체를 정의해야 합니다.
],
  "생성기 타입클래스 계층 3": [
```lean
#check @SampleableExt.selfContained
```

#output(severity: "information", ```
@SampleableExt.selfContained : {α : Type u_1} → [Repr α] → [Shrinkable α] → [Arbitrary α] → SampleableExt α
```)
],
  // 검사기
  // 기본 정의
  "기본 정의 1": [
QuickChick의 `Checker`는 속성을 나타내는 불투명한 타입입니다. Plausible에서 그에 해당하는 것은 테스트 결과의 타입 `TestResult p`입니다. 테스트한 명제 `p`가 타입에 드러나며, 결과는 성공(`success`), 포기(`gaveUp`, 사전 조건을 만족하는 입력을 만들지 못한 횟수), 실패(`failure`, `¬p`의 증명과 반례를 출력한 문자열들, 축소 횟수) 중 하나입니다.
],
  "Checker": [
```lean
#print TestResult
```

#output(severity: "information", ```
inductive Plausible.TestResult : Prop → Type
number of parameters: 1
constructors:
Plausible.TestResult.success : {p : Prop} → Unit ⊕' p → TestResult p
Plausible.TestResult.gaveUp : {p : Prop} → Nat → TestResult p
Plausible.TestResult.failure : {p : Prop} → ¬p → List String → Nat → TestResult p
```)
],
  "기본 정의 2": [
`Testable p` 클래스는 명제 `p`를 테스트할 수 있음을 나타냅니다. QuickChick의 `Checkable`이 타입에 대한 클래스인 것과 달리 명제에 대한 클래스입니다. 그 연산 `run`은 설정과, 반례를 찾았을 때 축소할지를 나타내는 불리언을 받아 `TestResult p`의 생성기를 내놓습니다.
],
  "Checkable": [
```lean
#print Testable
```

#output(severity: "information", ```
class Plausible.Testable (p : Prop) : Type
number of parameters: 1
fields:
  Plausible.Testable.run : Configuration → Bool → Gen (TestResult p)
constructor:
  Plausible.Testable.mk {p : Prop} (run : Configuration → Bool → Gen (TestResult p)) : Testable p
```)
],
  "기본 정의 3": [
불리언 값 `b`는 명제 `b = true`로 강제 변환되어 테스트됩니다. 결정 가능한 명제이므로 아래의 `decidableTestable` 인스턴스가 쓰이고, 항상 통과하거나 항상 실패합니다.
],
  "기본 정의 4": ```lean
example (b : Bool) : Testable b := inferInstance
```,
  "기본 정의 5": [
Plausible에는 항상 폐기되는 검사기가 따로 없습니다. 입력을 폐기하는 것은 결정 가능한 전제(가드)를 처리하는 다음 인스턴스로, 전제가 거짓이면 결과는 `gaveUp`이 됩니다. QuickChick의 `==>`에 해당하는 것이 이 인스턴스입니다.
],
  "기본 정의 6": [
```lean
#check @Testable.decGuardTestable
```

#output(severity: "information", ```
@Testable.decGuardTestable : {p : Prop} →
  {var : String} →
    [PrintableProp p] →
      [Decidable p] → {β : p → Prop} → [(h : p) → Testable (β h)] → Testable (NamedBinder var (∀ (h : p), β h))
```)
],
  "기본 정의 7": [
QuickChick의 `forAll`은 출력 가능한 값들의 생성기가 주어지면 `Checker`를 만듭니다. Plausible에는 생성기를 인자로 받는 조합자가 없습니다. `∀ x : α, …`를 테스트할 때는 언제나 `SampleableExt α` 인스턴스의 생성기를 쓰므로, 다른 생성기를 쓰려면 지역 인스턴스(`local instance`)를 정의합니다.
],
  "forAll": none,
  "기본 정의 8": [
QuickChick의 `forAllProof`는 생성된 값이 생성기의 의미론에 속한다는 증거를 함께 제공하는 `forAll`의 변형입니다. Plausible에는 생성기의 의미론이 없으므로 이에 해당하는 것도 없습니다. 생성된 값에 대한 증거가 필요하면 앞에서처럼 부분타입의 값을 생성하면 됩니다.
],
  "forAllProof": none,
  "기본 정의 9": [
QuickChick의 `forAllShrink`는 생성기와 함께 축소기도 인자로 받습니다. Plausible에서는 축소기도 인스턴스(`SampleableExt α`의 `shrink`)로 정해집니다.
],
  "forAllShrink": none,
  "기본 정의 10": [
Plausible에서 전칭 명제 `∀ x : α, β x`를 테스트하는 것은 다음 인스턴스입니다. `SampleableExt α` 인스턴스로 `x`를 생성하고, 결론이 실패하면 반례를 축소합니다. 이 덕분에 `#test ∀ x : Nat, 0 < x`처럼 명제만 쓰면 됩니다. 명제에 붙은 `NamedBinder`는 반례를 보고할 때 쓸 변수 이름을 기억해 두는 표시로, `#test`와 `Testable.check`가 자동으로 붙입니다.
],
  "기본 정의 11": [
```lean
#check @Testable.varTestable
```

#output(severity: "information", ```
@Testable.varTestable : {var : String} →
  {α : Type u_1} →
    [SampleableExt α] → {β : α → Prop} → [(x : α) → Testable (β x)] → Testable (NamedBinder var (∀ (x : α), β x))
```)
],
  "기본 정의 12": [
원문은 의존 곱 `∀ (x : A), prop x`를 끌어올리는 인스턴스를 따로 두지만, Lean에서는 위의 `varTestable`이 의존 곱을 다룹니다. 대신 Plausible은 변수가 결론에 쓰이지 않는 `∀ a : α, β`에 대한 인스턴스를 따로 둡니다. 이때는 값을 생성하지 않고 `β`만 테스트합니다.
],
  "기본 정의 13": [
```lean
#check @Testable.unusedVarTestable
```

#output(severity: "information", ```
@Testable.unusedVarTestable : {var : String} →
  {α : Sort u_1} → {β : Prop} → [Nonempty α] → [Testable β] → Testable (NamedBinder var (∀ (a : α), β))
```)
],
  "기본 정의 14": [
타입에 대해 양화된 명제는 그 타입을 `Int`로 인스턴스화해서 테스트합니다.
],
  "기본 정의 15": [
```lean
#check @Testable.forallTypesTestable
```

#output(severity: "information", ```
@Testable.forallTypesTestable : {var : String} →
  {f : Type → Prop} → [Testable (f Int)] → Testable (NamedBinder var (∀ (x : Type), f x))
```)
],
  // 검사기 조합자
  "검사기 조합자 1": [
QuickChick의 검사기 조합자 가운데 `whenFail`(속성이 실패하면 지정한 문자열을 출력합니다), `expectFailure`(모든 테스트가 성공하면 실패합니다), `collect`(모든 테스트에 걸친 통계를 수집합니다), `tag`(실패 이유를 설정합니다)에 해당하는 것은 Plausible에 없습니다. (`collect`와 비슷한 함수는 #link(<qc-QC>)[QC] 장에서 직접 정의했습니다.)
],
  "whenFail": none,
  "검사기 조합자 2": none,
  "expectFailure": none,
  "검사기 조합자 3": none,
  "collect": none,
  "검사기 조합자 4": none,
  "tag": none,
  "검사기 조합자 5": [
검사기 리스트의 논리곱과 논리합을 만드는 `conjoin`, `disjoin` 대신, Plausible은 명제의 `∧`, `∨`, `↔`를 테스트하는 인스턴스를 둡니다.
],
  "conjoin": [
```lean
#check @Testable.andTestable
#check @Testable.orTestable
#check @Testable.iffTestable
```

#output(severity: "information", ```
@Testable.andTestable : {p q : Prop} → [Testable p] → [Testable q] → Testable (p ∧ q)
```)

#output(severity: "information", ```
@Testable.orTestable : {p q : Prop} → [Testable p] → [Testable q] → Testable (p ∨ q)
```)

#output(severity: "information", ```
@Testable.iffTestable : {p q : Prop} → [Testable (p ∧ q ∨ ¬p ∧ ¬q)] → Testable (p ↔ q)
```)
],
  "검사기 조합자 6": [
조건부 속성은 `→`로 씁니다. 앞에서 본 `decGuardTestable` 인스턴스가 결정 가능한 전건을 가드로 다루어, 전건이 실패하는 입력을 폐기합니다.
],
  "implication": none,
  "검사기 조합자 7": [
Lean의 `→`를 그대로 쓰므로 `==>` 같은 별도의 표기법은 필요 없습니다.
],
  "검사기 조합자 8": none,
  // 결정 가능성
  // Dec 타입클래스
  "Dec 타입클래스 1": [
Lean 코어의 결정 가능성 타입클래스 `Decidable`입니다. Lean v4.37.1에서 `Decidable p`는 불리언 `decide`와, 그 값이 `p`를 반영한다는 증명으로 이루어집니다.
],
  "Dec": [
```lean
#print Decidable
```

#output(severity: "information", ```
class Decidable (p : Prop) : Type
number of parameters: 1
fields:
  Decidable.decide : Bool
  Decidable.reflects_decide : (decide p).Reflects p
constructor:
  Decidable.intro {p : Prop} (decide : Bool) (reflects_decide : decide.Reflects p) : Decidable p
```)
],
  "Dec 타입클래스 2": [
결정 가능한 명제는 `Testable`입니다. 반례를 보고할 때는 `PrintableProp` 인스턴스로 명제를 글로 옮기는데, 인스턴스가 없는 명제는 `⋯`로 출력합니다.
],
  "Dec 타입클래스 3": [
```lean
#check @Testable.decidableTestable
```

#output(severity: "information", ```
@Testable.decidableTestable : {p : Prop} → [PrintableProp p] → [Decidable p] → Testable p
```)
],
  "Dec 타입클래스 4": ```lean
example {P : Prop} [Decidable P] : Decidable (¬ P) := inferInstance
example {P Q : Prop} [Decidable P] [Decidable Q] : Decidable (P ∧ Q) := inferInstance
example {P Q : Prop} [Decidable P] [Decidable Q] : Decidable (P ∨ Q) := inferInstance
```,
  "Dec 타입클래스 5": [
결정 가능한 명제를 `Bool`로 바꾸는 함수는 `decide`입니다. 불리언이 필요한 자리에 결정 가능한 명제를 쓰면 Lean이 `decide`를 자동으로 끼워 넣습니다.
],
  "Dec 타입클래스 6": [
```lean
#check @decide
#eval decide (3 < 5 ∧ 2 ≠ 2)
```

#output(severity: "information", ```
decide : (p : Prop) → [self : Decidable p] → Bool
```)

#output(severity: "information", ```
false
```)
],
  // Dec_Eq 타입클래스
  "Dec_Eq": [
```lean
#print DecidableEq
```

#output(severity: "information", ```
@[reducible] def DecidableEq.{u} : Sort u → Sort (max 1 u) :=
fun α => (a b : α) → Decidable (a = b)
```)
],
  "Dec_Eq 타입클래스 1": [
`DecidableEq α` 인스턴스가 있으면 `α`의 두 값의 동등성은 결정 가능합니다.
],
  "Dec_Eq 타입클래스 2": ```lean
example {α : Type} [DecidableEq α] (x y : α) : Decidable (x = y) := inferInstance
```,
  "Dec_Eq 타입클래스 3": [
동등성 판정은 테스트에서 매우 흔히 필요합니다. Lean에서는 `deriving DecidableEq`로 귀납 타입의 `DecidableEq` 인스턴스를 유도할 수 있습니다.
],
  "dec_eq": ```lean
inductive Color where
  | red | green | blue
  deriving DecidableEq, Repr
```,
  "Dec_Eq 타입클래스 4": [
Lean 코어에는 흔히 쓰는 타입의 동등성에 대한 `Decidable` 인스턴스가 이미 있습니다.
],
  "Dec_Eq 타입클래스 5": ```lean
example (x y : Bool) : Decidable (x = y) := inferInstance
example (m n : Nat) : Decidable (m = n) := inferInstance
example {α : Type} [DecidableEq α] (m n : Option α) : Decidable (m = n) := inferInstance
example {α β : Type} [DecidableEq α] [DecidableEq β] (m n : α × β) : Decidable (m = n) :=
  inferInstance
example {α : Type} [DecidableEq α] (m n : List α) : Decidable (m = n) := inferInstance

example (m n : Char) : Decidable (m = n) := inferInstance
example (m n : String) : Decidable (m = n) := inferInstance
```,
  // 인스턴스 자동 유도
  "인스턴스 자동 유도 1": [
Plausible은 단순한 귀납 타입에 대해 `Arbitrary`와 `Shrinkable` 인스턴스를 자동으로 유도하는 `deriving` 처리기를 제공합니다. 다른 유도 처리기처럼 `deriving instance … for T` 명령이나 `inductive` 선언 끝의 `deriving` 절로 씁니다.
],
  "인스턴스 자동 유도 2": ```lean
inductive Shape where
  | circle (r : Nat)
  | rect (w h : Nat)

deriving instance Arbitrary for Shape
```,
  "인스턴스 자동 유도 3": [
Plausible이 유도하는 클래스는 `Arbitrary`(실제로는 `ArbitraryFueled` 인스턴스를 만들고, `Arbitrary`는 거기서 따라 나옵니다)와 `Shrinkable`이고, 출력에 쓰는 `Repr`는 Lean 코어가 유도합니다. 대상 타입은 귀납적으로 정의된 데이터 타입(Haskell이나 OCaml의 데이터 타입을 떠올리면 됩니다)이어야 합니다.
],
  "인스턴스 자동 유도 4": ```lean
deriving instance Shrinkable, Repr for Shape
```,
  "인스턴스 자동 유도 5": [
QuickChick은 귀납적 관계 형태의 사전 조건을 만족하는 생성기도 `Derive ArbitrarySizedSuchThat`으로 자동으로 유도할 수 있습니다. Plausible에는 이 기능이 없습니다.
],
  "인스턴스 자동 유도 6": none,
  "인스턴스 자동 유도 7": none,
  "인스턴스 자동 유도 8": [
QuickChick은 자신이 유도한 생성기의 정확성 증명까지 자동으로 유도할 수 있습니다. 이 방법에 관심이 있다면 다음을 참고하세요.
],
  // 최상위 명령과 설정
  "최상위 명령과 설정 1": [
Plausible은 생성기에서 표본을 뽑는 `#sample` 명령과 속성을 테스트하는 `#test` 명령, 그리고 증명 중에 쓰는 `plausible` 택틱을 제공합니다.
],
  "최상위 명령과 설정 2": [
`#sample` 명령은 표본 10개를 뽑아 보여 줍니다. 인자는 출력 가능한 어떤 타입 `α`의 생성기(`Gen α`)이거나, `SampleableExt` 인스턴스가 있는 타입 자체일 수 있습니다. 결과는 실행할 때마다 달라집니다.
],
  "최상위 명령과 설정 3": ```lean
#sample Shape
#sample Gen.listOf (Gen.elements [Color.red, .green, .blue] (by decide))
```,
  "최상위 명령과 설정 4": [
주된 테스트 명령인 `#test`는 명제를 받아 테스트를 실행합니다. 명제에는 `Testable` 인스턴스가 있어야 하고, 정의의 이름이 아니라 명제 자체를 적어야 합니다(이름 뒤에 숨은 `∀`를 들여다보지 않기 때문입니다). 반례를 찾으면 오류로, 찾지 못하면 정보 메시지로 결과를 알려 줍니다. 증명 중에는 `plausible` 택틱으로 목표를 테스트할 수 있습니다. 반례를 찾으면 오류를 내고, 찾지 못하면 목표를 `sorry`로 닫고 경고를 남깁니다. 테스트는 증명이 아니기 때문입니다.
],
  "최상위 명령과 설정 5": [
```lean
#test ∀ (n : Nat) (l : List Nat), (n :: l).length = l.length + 1
```

#output(severity: "information", ```
Unable to find a counter-example
```)

#code-role("error")[```lean
example : ∀ n : Nat, n < 10 := by
  plausible (config := { randomSeed := some 42 })
```]

#output(severity: "error", ```
===================
Found a counter-example!
n := 13
issue: 13 < 10 does not hold
(0 shrinks)
-------------------
```)
],
  "최상위 명령과 설정 6": [
실행 방식은 설정 구조체 `Configuration`으로 조정합니다. `Testable.check`에는 둘째 인자로, `plausible` 택틱에는 `(config := …)`로 넘깁니다. `#test` 명령에는 설정을 넘길 수 없습니다.
],
  "Args": [
```lean
#print Configuration
```

#output(severity: "information", ```
structure Plausible.Configuration : Type
number of parameters: 0
fields:
  Plausible.Configuration.numInst : Nat :=
    100
  Plausible.Configuration.maxSize : Nat :=
    100
  Plausible.Configuration.numRetries : Nat :=
    10
  Plausible.Configuration.traceDiscarded : Bool :=
    false
  Plausible.Configuration.traceSuccesses : Bool :=
    false
  Plausible.Configuration.traceShrink : Bool :=
    false
  Plausible.Configuration.traceShrinkCandidates : Bool :=
    false
  Plausible.Configuration.randomSeed : Option Nat :=
    none
  Plausible.Configuration.quiet : Bool :=
    false
  Plausible.Configuration.sorryIfNoTestable : Bool :=
    false
constructor:
  Plausible.Configuration.mk (numInst maxSize numRetries : Nat)
    (traceDiscarded traceSuccesses traceShrink traceShrinkCandidates : Bool) (randomSeed : Option Nat)
    (quiet sorryIfNoTestable : Bool) : Configuration
```)
],
  "최상위 명령과 설정 7": [
QuickChick의 설정과 비교하면 `numInst`는 `maxSuccess`(QuickChick의 기본값 10000)에, `maxSize`는 같은 이름의 설정(QuickChick의 기본값 7)에 해당합니다. `numRetries`는 사례 하나마다 사전 조건을 만족하는 입력을 몇 번까지 다시 뽑을지 정합니다. 테스트 전체에 걸쳐 버릴 수 있는 횟수를 정하는 QuickChick의 `maxDiscard`와 달리 사례마다 매기는 상한입니다. 축소 횟수에는 상한(QuickChick의 `maxShrinks`)이 없습니다. `randomSeed`를 주면 같은 시드로 같은 테스트를 되풀이할 수 있습니다(QuickChick의 `replay`). QuickChick에서는 기본 설정을 바꾸려면 추출 상수를 덮어써야 하지만, Plausible에서는 다음과 같이 설정 구조체를 넘기기만 하면 됩니다.
],
  "최상위 명령과 설정 8": [
```lean
#eval Testable.check (∀ (n : Nat) (l : List Nat), (n :: l).length = l.length + 1)
  { numInst := 1000, maxSize := 7, randomSeed := some 42 }
```

#output(severity: "information", ```
Unable to find a counter-example
```)
],
  // quickChick 명령줄 도구
  "quickChick 명령줄 도구 1": [
QuickChick에는 명령줄 도구 _quickChick_이 딸려 있지만 Plausible에는 그런 도구가 없습니다. 그래서 이 판에서는 같은 일을 하는 명령줄 도구 `qctool`을 Lean으로 만들었습니다(#link(<qc-QuickChickTool>)[QuickChickTool] 장). `qctool`은 다음 기능을 지원합니다.
],
  "quickChick 명령줄 도구 2": [
`/-?`로 시작하는 블록 주석은 `qctool`의 파서에게 특별한 의미를 가지며, 테스트나 섹션이나 변이체를 나타냅니다. Lean에게는 평범한 주석이므로, 어노테이션이 들어 있는 파일도 그대로 컴파일됩니다.
],
  // 테스트 어노테이션
  "테스트 어노테이션 1": [
테스트 어노테이션(annotation)은 테스트할 속성의 이름을 `test`와 함께 블록 주석 `/-? … -/`에 적은 것입니다. `#test`와 달리, 이렇게 적은 테스트는 파일을 컴파일할 때는 실행되지 않고 `qctool`을 실행할 때만 실행됩니다.
],
  "테스트 어노테이션 2": code-role("display")[```lean
/-? test prop -/
```],
  "테스트 어노테이션 3": [
이렇게 표시된 테스트만 처리됩니다. 속성 이름만 쓸 수 있고, 이름은 어노테이션이 놓인 네임스페이스에서 찾습니다. 속성이 인자를 받는 함수이면 `qctool`이 인자마다 `∀`를 씌워 테스트합니다(`Bool`을 돌려주는 속성 `p`라면 `∀ x, p x = true`).
],
  // 변이체 어노테이션
  "변이체 어노테이션 1": [
변이체 어노테이션은 네 부분으로 이루어집니다. 먼저 변이체의 시작을 나타내는 어노테이션(`/-? -/`)이 옵니다. 그 뒤에 실제 코드가 이어집니다. 다음으로, 변이체 이름에 해당하는 어노테이션을 (물음표 두 개로 시작하는 주석 `/-?? … -/` 안에) 선택적으로 넣을 수 있습니다. 이름은 바로 다음 변이에 붙습니다. 마지막으로, 일반적인 어노테이션 주석 `/-? … -/` 안에 변이를 하나씩 넣습니다. 변이 하나가 변이체 하나가 됩니다. 각 변이는 원래 코드 자리에 구문적으로 그대로 치환해 넣을 수 있어야 합니다.
],
  "변이체 어노테이션 2": code-role("display")[```lean
/-? -/
normal code
/-?? mutant-name -/
/-? mutant 1 -/
/-? mutant 2 -/
... etc ...
```],
  // 섹션 어노테이션
  "섹션 어노테이션 1": [
규모가 큰 개발을 더 잘 정리하기 위해 여러 테스트와 변이체를 섹션으로 묶을 수 있습니다. 섹션 어노테이션은 섹션의 시작을 정의하는 하나의 어노테이션이며, 섹션은 다음 섹션이 나오거나 파일이 끝날 때까지 이어집니다. Lean의 `section` 명령과는 상관이 없습니다.
],
  "섹션 어노테이션 2": code-role("display")[```lean
/-? section section-name -/
```],
  "섹션 어노테이션 3": [
선택적으로 extends 절을 넣을 수도 있습니다. `qctool`에서는 같은 어노테이션 안에 씁니다.
],
  "섹션 어노테이션 4": code-role("display")[```lean
/-? section section-name extends other-section-name -/
```],
  "섹션 어노테이션 5": [
이는 지금 정의하는 섹션이 `other-section-name`의 모든 테스트와 변이체도 포함한다는 뜻입니다. `extends` 뒤에는 섹션 이름을 여러 개 쓸 수 있습니다. 명령줄에서 `-s section-name`으로 섹션을 고르면, 그 섹션과 그 섹션이 (전이적으로) 확장하는 섹션의 테스트와 변이체만 테스트합니다.
],
  // 명령줄 도구 플래그
  "명령줄 도구 플래그 1": [
`qctool`에는 다음 옵션을 넘길 수 있습니다.
],
  "명령줄 도구 플래그 2": [
- `-s` `<section>`: 어느 섹션의 속성과 변이체를 테스트할지 지정합니다
- `-v`: Lake와 테스트가 출력하는 것을 모두 보여 줍니다
- `-failfast`: 예상하지 못한 결과가 처음 나오면 멈춥니다
- `-color`: ANSI 호환 터미널에서 색을 사용합니다
- `-nobase`: 기준 개발(변이하지 않은 코드)을 테스트하지 않습니다
- `-m` `<number>`: 그 번호의 변이체만 테스트합니다. 번호는 프로젝트 전체에서 파일 이름 순서대로 0부터 매깁니다
- `-tag` `<name>`: 이름이 `<name>`으로 시작하는 변이체만 테스트합니다
- `-N` `<number>`: 속성마다 실행할 테스트 수를 정합니다(기본값 100)
- `-size` `<number>`: 생성기에 주는 최대 크기를 정합니다(기본값 7)
- `-seed` `<number>`: 난수 시드를 고정합니다(기본값: 실행할 때마다 새 시드). Lean은 실행할 때마다 시드를 새로 정하므로, 출력을 재현하려면 이 플래그가 필요합니다
- `-h`: 도움말을 보여 줍니다

`-m`이나 `-tag`를 주면 기준 개발은 테스트하지 않습니다. QuickChick 도구의 `-cmd`, `-top`, `-ocamlbuild`, `-include`, `-exclude`, `-analysis`는 `qctool`에 없습니다. `qctool`은 언제나 `lake build`로 빌드하고, 모듈 이름은 파일 경로에서 알아냅니다. 거꾸로 `-seed`는 QuickChick 도구에 없는 플래그입니다. 두 도구의 다른 점은 `lean/qctool/README.md`에 정리되어 있습니다.
],
  "명령줄 도구 플래그 3": ```lean
end QC.QuickChickInterface
```,
)

#quickchickinterface(..side(ids, parts, tokens: tokens))

// QC: QuickChick의 핵심: 이 판의 몫. 본문은 /common/qc/qc.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/qc/qc.typ": qc
#show: chapter

#let ids = (
  "QC": <qc-QC>,
  "생성기": <qc-QC--1>,
  "G 모나드": <qc-QC--1-1>,
  "기본 생성기": <qc-QC--1-2>,
  "리스트": <qc-QC--1-3>,
  "사용자 정의 생성기": <qc-QC--1-4>,
  "검사기": <qc-QC--1-5>,
  "축소": <qc-QC--2>,
  "연습문제: 삼진 트리": <qc-QC--2-1>,
  "모두 합치기": <qc-QC--3>,
  "크기 지정 생성기": <qc-QC--4>,
  "자동화": <qc-QC--5>,
  "통계 수집": <qc-QC--6>,
  "사전 조건 다루기": <qc-QC--7>,
  "또 다른 사전 조건: 이진 탐색 트리": <qc-QC--7-1>,
)

#let tokens = (
  "G": (body: [`Gen`], batchim: true),
  "A": (body: [`α`], batchim: false),
  "B": (body: [`β`], batchim: false),
  "bindGen": (body: [`bind`], batchim: false),
  "listOf": (body: [`Gen.listOf`], batchim: false),
  "Sample": (body: [`#sample`], batchim: true, rieul: true),
  "color": (body: [`Color`], batchim: false),
  "Show": (body: [`Repr`], batchim: false),
  "Red": (body: [`red`], batchim: false),
  "Green": (body: [`green`], batchim: true),
  "Blue": (body: [`blue`], batchim: false),
  "Yellow": (body: [`yellow`], batchim: false),
  "elems_": (body: [`Gen.elements`], batchim: false),
  "Leaf": (body: [`leaf`], batchim: false),
  "Node": (body: [`node`], batchim: false),
  "oneOf_": (body: [`Gen.oneOfWithDefault`], batchim: false),
  "O": (body: [`0`], batchim: true),
  "option color": (body: [`Option Color`], batchim: false),
  "None": (body: [`none`], batchim: true),
  "Some Red": (body: [`some .red`], batchim: false),
  "Success": (body: [`success`], batchim: false),
  "Failure": (body: [`failure`], batchim: false),
  "bool": (body: [`Bool`], batchim: true, rieul: true),
  "traverse_node": (body: [`traverseNode`], batchim: false),
  "direction": (body: [`Direction`], batchim: true),
  "path": (body: [`Path`], batchim: false),
  "nat": (body: [`Nat`], batchim: true),
  "Gen": (body: [`Arbitrary`], batchim: false),
  "QuickChick": (body: [`#test`], batchim: false),
  "Shrink": (body: [`Shrinkable`], batchim: true, rieul: true),
  "Arbitrary (2)": (body: [`SampleableExt`], batchim: false),
  "Dec": (body: [`Decidable`], batchim: true, rieul: true),
  "GenSized": (body: [`ArbitraryFueled`], batchim: false),
  "sized": (body: [`Gen.sized`], batchim: false),
  "arbitrarySized": (body: [`arbitraryFueled`], batchim: false),
  "장 제목": (body: [QC: Plausible의 핵심], batchim: false),
)

#let parts = (
  // QC
  // 생성기
  // G 모나드
  "G 모나드 1": [
Plausible에서 어떤 타입 `α`의 원소를 만드는 생성기는 `Gen α` 타입에 속합니다. 직관적으로 이 타입은 무작위 시드를 받아 `α`의 원소를 내놓는 함수들을 나타냅니다. 아래에서 보겠지만 `Gen`은 실제로는 이보다 조금 더 많은 것을 담고 있습니다. 하지만 지금은 이 정도 직관으로 충분합니다.
],
  "G 모나드 2": [
생성기를 만드는 기본 연산은 `Gen`의 `Monad` 인스턴스가 제공합니다. 먼저 `pure`는 상수 값 하나를 받아, 항상 그 값을 돌려주는 생성기를 만들어 냅니다.
],
  "G 모나드 3": [
```lean
namespace QC.QC

open Plausible
```

```lean
#check (pure : Nat → Gen Nat)
```

#output(severity: "information", ```
pure : Nat → Gen Nat
```)
],
  "G 모나드 4": none,
  "G 모나드 5": [
`#sample` 명령을 사용하면 이 생성기가 어떻게 동작하는지 볼 수 있습니다. 이 명령은 생성기를 서로 다른 무작위 시드로 10번 실행해서 결과를 한 줄에 하나씩 보여 줍니다.
],
  "G 모나드 6": [
```lean
#sample (pure 42 : Gen Nat)
```

#output(severity: "information", ```
42
42
42
42
42
42
42
42
42
42
```)
],
  "G 모나드 7": none,
  "G 모나드 8": [
```lean
#check (bind : Gen Nat → (Nat → Gen Bool) → Gen Bool)
```

#output(severity: "information", ```
bind : Gen Nat → (Nat → Gen Bool) → Gen Bool
```)
],
  "G 모나드 9": none,
  "G 모나드 10": [
실제로 Plausible에서 `Gen`은 `Monad` 타입클래스의 인스턴스이고, `pure`와 `bind`는 그 인스턴스의 연산입니다. 그래서 생성기는 `do` 표기법으로 작성할 수 있습니다.
],
  "GMonad": ```lean
-- `Gen`의 `Monad` 인스턴스는 Plausible이 정의해 두었습니다.
example : Monad Gen := inferInstance
```,
  // 기본 생성기
  "기본 생성기 1": [
Plausible은 구간에서 원소를 고를 수 있는 타입을 위한 기본 생성기 조합자(combinator) `Gen.choose`를 제공합니다.
],
  "기본 생성기 2": [
```lean
#check @Gen.choose
```

#output(severity: "information", ```
Gen.choose : (α : Type u_1) →
  [inst : LE α] → [BoundedRandom Id α] → (lo hi : α) → lo ≤ hi → Gen { a // lo ≤ a ∧ a ≤ hi }
```)
],
  "기본 생성기 3": none,
  "기본 생성기 4": [
`BoundedRandom` 타입클래스는 자연수나 정수(`Int`)처럼, 주어진 구간에서 원소를 무작위로 생성하는 것이 의미 있는 타입 `α`를 나타냅니다. `Gen.choose`는 구간의 하한 `lo`와 상한 `hi`에 더해 `lo ≤ hi`라는 증명도 받고, 고른 값을 그 값이 구간 안에 있다는 증명과 함께 부분타입(subtype) `{a // lo ≤ a ∧ a ≤ hi}`의 원소로 돌려줍니다. 아래에서는 증명은 떼어 내고 수만 돌려주는 자연수 생성기 `choose`를 정의해 씁니다.
],
  "기본 생성기 5": [
```lean
#print BoundedRandom
```

#output(severity: "information", ```
class Plausible.BoundedRandom.{u, u_1} (m : Type u → Type u_1) (α : Type u) [LE α] : Type (max (max 1 u) u_1)
number of parameters: 3
fields:
  Plausible.BoundedRandom.randomR : {g : Type} →
      (lo hi : α) → lo ≤ hi → [RandomGen g] → RandGT g m { a // lo ≤ a ∧ a ≤ hi }
constructor:
  Plausible.BoundedRandom.mk.{u, u_1} {m : Type u → Type u_1} {α : Type u} [LE α]
    (randomR : {g : Type} → (lo hi : α) → lo ≤ hi → [RandomGen g] → RandGT g m { a // lo ≤ a ∧ a ≤ hi }) :
    BoundedRandom m α
```)
],
  "기본 생성기 6": none,
  "기본 생성기 7": ```lean
-- `Gen.choose`가 돌려준 값에서 증명은 떼어 내고 수만 돌려줍니다.
-- 증명 인자 `h`는 생략하면 `omega`가 채웁니다.
def choose (lo hi : Nat) (h : lo ≤ hi := by omega) : Gen Nat := do
  let ⟨x, _⟩ ← Gen.choose Nat lo hi h
  return x

#sample choose 0 10
```,
  "기본 생성기 8": ```
0
5
10
10
1
4
2
1
0
4
```,
  "연습문제 cfi": body => exercise(stars: 1, name: "cfi", optional: true, body),
  "기본 생성기 9": [
`Nat`에 대한 `BoundedRandom` 인스턴스 `Plausible.Random.instBoundedRandomNat`의 정의를 `#print`로 출력해 보세요. 그 의미를 이해할 수 있나요? ☐
],
  // 리스트
  "리스트 1": [
리스트는 매우 흔히 쓰이는 복합 데이터 타입이기 때문에 Plausible에는 리스트 전용 조합자 `Gen.listOf`가 있습니다.
],
  "리스트 2": [
```lean
#check @Gen.listOf
```

#output(severity: "information", ```
@Gen.listOf : {α : Type u_1} → Gen α → Gen (List α)
```)
],
  "리스트 3": none,
  "리스트 4": ```lean
#sample Gen.listOf (choose 0 4)
```,
  "리스트 5": ```
[]
[0]
[4]
[1]
[1, 3, 3, 2]
[]
[2, 3, 0, 4]
[4, 4, 2, 0, 2, 4, 2]
[1, 1, 2]
[3, 0]
```,
  "리스트 6": [
원문의 QuickChick에는 두 번째 리스트 조합자 `vectorOf`도 있습니다. 이 조합자는 생성할 리스트의 길이를 나타내는 수 인자 `n`을 추가로 받습니다. Plausible에는 이 조합자가 없지만, `Gen`이 모나드이므로 쉽게 직접 정의할 수 있습니다.
],
  "리스트 7": ```lean
def vectorOf {α : Type} (n : Nat) (g : Gen α) : Gen (List α) :=
  match n with
  | 0 => pure []
  | n' + 1 => do
    let x ← g
    let xs ← vectorOf n' g
    return x :: xs
```,
  "리스트 8": none,
  "리스트 9": ```lean
#sample vectorOf 3 (choose 0 4)
```,
  "리스트 10": ```
[4, 4, 0]
[2, 4, 4]
[1, 4, 1]
[3, 3, 2]
[4, 1, 2]
[3, 0, 4]
[1, 4, 4]
[2, 0, 2]
[4, 2, 3]
[1, 1, 2]
```,
  "리스트 11": [
내부적으로 `Gen α`는 세 가지 모나드를 쌓아 만든 것입니다. 맨 아래의 `Except GenError`는 생성이 실패할 수 있다는 것을, 그 위의 리더 모나드 `ReaderT (ULift Nat)`은 크기 상한을, 맨 위의 `RandT`는 난수 생성기의 상태를 넘겨주는 일을 맡습니다. 대략 "크기와 난수 생성기 상태를 받아, `α`의 원소와 새 상태(또는 오류)를 내놓는 함수"라고 생각하면 됩니다.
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
  "리스트 12": [
Plausible은 반례를 찾을 때 크기 상한에 점점 더 큰 값을 넣어 보면서 탐색 공간의 더 깊은 곳까지 차츰 살펴봅니다. 테스트 사례를 `numInst`개 만드는 동안 크기를 0부터 `maxSize` 가까이까지 고르게 키우는데, 두 설정의 기본값은 모두 100입니다.
],
  // 사용자 정의 생성기
  "color": ```lean
inductive Color where
  | red | green | blue | yellow
```,
  "show_color": ```lean
instance : Repr Color where
  reprPrec c _ :=
    match c with
    | .red => "Color.red"
    | .green => "Color.green"
    | .blue => "Color.blue"
    | .yellow => "Color.yellow"
```,
  "사용자 정의 생성기 1": [
```lean
#check @Gen.elements
```

#output(severity: "information", ```
@Gen.elements : {α : Type u_1} → (xs : List α) → 0 < xs.length → Gen α
```)
],
  "genColor'": ```lean
def genColor' : Gen Color :=
  Gen.elements [.red, .green, .blue, .yellow] (by decide)

#sample genColor'
```,
  "사용자 정의 생성기 2": ```
Color.green
Color.green
Color.yellow
Color.red
Color.blue
Color.green
Color.red
Color.green
Color.red
Color.green
```,
  "사용자 정의 생성기 3": [
`Gen.elements`는 QuickChick의 `elems_`처럼 기본 결과를 받는 대신, 리스트가 비어 있지 않다는 증명 `0 < xs.length`를 두 번째 인자로 받습니다. 빈 리스트에서는 원소를 고를 수 없으니, 이렇게 해서 생성기가 언제나 리스트의 원소 하나를 고른다는 것을 타입으로 보장하는 것입니다. 상수 리스트라면 이 증명은 `by decide`로 얻을 수 있지만, 매번 적어 주기는 조금 번거롭습니다.
],
  "사용자 정의 생성기 4": [
Plausible에는 QuickChick의 `elems` 표기법 같은 지름길이 없지만, 증명 인자의 기본값을 `by decide`로 정해 두는 함수 `elems`를 정의하면 흔한 경우를 똑같이 매끄럽게 처리할 수 있습니다.
],
  "사용자 정의 생성기 5": none,
  "genColor": ```lean
def elems {α : Type} (xs : List α) (h : 0 < xs.length := by decide) : Gen α :=
  Gen.elements xs h

def genColor : Gen Color :=
  elems [.red, .green, .blue, .yellow]

#sample genColor
```,
  "사용자 정의 생성기 6": ```
Color.green
Color.green
Color.yellow
Color.red
Color.blue
Color.green
Color.red
Color.green
Color.red
Color.green
```,
  "사용자 정의 생성기 7": [
더 복잡한 대수적 데이터 타입(ADT)을 위해 Plausible은 더 많은 조합자를 제공합니다.
],
  "Tree": ```lean
inductive Tree (α : Type) where
  | leaf : Tree α
  | node : α → Tree α → Tree α → Tree α
```,
  "사용자 정의 생성기 8": [
트리 생성기로 넘어가기 전에, 이번에도 간단한 `Repr` 인스턴스를 하나 정의합니다. (인스턴스를 정의하는 동안에는 그 인스턴스를 하위 트리에 다시 쓸 수 없으므로, 지역 재귀 함수 `aux`를 `let rec`으로 정의해 씁니다. 대신 `aux`를 별도의 최상위 함수로 정의해도 됩니다.)
],
  "showTree": ```lean
instance {α : Type} [Repr α] : Repr (Tree α) where
  reprPrec t _ :=
    let rec aux : Tree α → String
      | .leaf => "leaf"
      | .node x l r =>
        "node (" ++ reprStr x ++ ") ("
          ++ aux l ++ ") ("
          ++ aux r ++ ")"
    aux t
```,
  "사용자 정의 생성기 9": [
```lean
#check @Gen.oneOfWithDefault
```

#output(severity: "information", ```
@Gen.oneOfWithDefault : {α : Type} → Gen α → List (Gen α) → Gen α
```)
],
  "사용자 정의 생성기 10": none,
  "사용자 정의 생성기 11": [
이 조합자는 기본 생성기 하나와 생성기 리스트를 받아, 리스트에서 생성기 하나를 균등하게 무작위로 고릅니다(리스트가 비어 있으면 기본 생성기를 씁니다). Plausible에는 기본 생성기 대신 배열이 비어 있지 않다는 증명을 받는 `Gen.oneOf`도 있지만, 그 증명을 `by decide`로 자동으로 채우려면 배열의 원소에 자유 변수가 없어야 합니다. 아래 생성기들처럼 매개변수를 쓰는 생성기에는 `Gen.oneOfWithDefault`가 편합니다.
],
  "사용자 정의 생성기 12": ```
def genTree {α : Type} (g : Gen α) : Gen (Tree α) :=
  Gen.oneOfWithDefault (pure .leaf) [
    pure .leaf,
    Tree.node <$> g <*> genTree g <*> genTree g
  ]
```,
  "genTreeSized": ```lean
def genTreeSized {α : Type} (sz : Nat) (g : Gen α) : Gen (Tree α) :=
  match sz with
  | 0 => pure .leaf
  | sz' + 1 =>
    Gen.oneOfWithDefault (pure .leaf) [
      pure .leaf,
      Tree.node <$> g <*> genTreeSized sz' g <*> genTreeSized sz' g
    ]

#sample genTreeSized 3 (choose 0 3)
```,
  "사용자 정의 생성기 13": ```
node (1) (node (0) (leaf) (node (0) (leaf) (leaf))) (node (0) (node (3) (leaf) (leaf)) (node (2) (leaf) (leaf)))
leaf
leaf
node (1) (node (3) (leaf) (leaf)) (leaf)
leaf
leaf
leaf
leaf
leaf
leaf
```,
  "사용자 정의 생성기 14": [
표현력이 더 풍부한 Plausible 조합자 `Gen.frequency`를 사용해 분포를 `node` 쪽으로 치우치게 하면 더 큰 트리를 더 자주 얻을 수 있습니다.
],
  "사용자 정의 생성기 15": [
```lean
#check @Gen.frequency
```

#output(severity: "information", ```
@Gen.frequency : {α : Type} → Gen α → List (Nat × Gen α) → Gen α
```)
],
  "사용자 정의 생성기 16": none,
  "사용자 정의 생성기 17": [
`Gen.oneOfWithDefault`와 마찬가지로 `Gen.frequency`도 기본 생성기 하나와 생성기들의 리스트를 받는데, 각 생성기에는 그 생성기의 가중치 역할을 하는 자연수가 붙어 있습니다. 예를 들어 다음 생성기에서는 1 / (sz + 1)의 비율로 `leaf`가 생성되고, 나머지 sz / (sz + 1)의 비율로 `node`가 생성됩니다.
],
  "genTreeSized'": ```lean
def genTreeSized' {α : Type} (sz : Nat) (g : Gen α) : Gen (Tree α) :=
  match sz with
  | 0 => pure .leaf
  | sz' + 1 =>
    Gen.frequency (pure .leaf) [
      (1, pure .leaf),
      (sz, Tree.node <$> g <*> genTreeSized' sz' g
                           <*> genTreeSized' sz' g)
    ]

#sample genTreeSized' 3 (choose 0 3)
```,
  "사용자 정의 생성기 18": ```
node (1) (node (0) (leaf) (node (0) (leaf) (leaf))) (node (0) (node (3) (leaf) (leaf)) (node (2) (leaf) (leaf)))
leaf
node (3) (node (1) (node (2) (leaf) (leaf)) (leaf)) (leaf)
node (0) (node (0) (leaf) (leaf)) (node (0) (leaf) (node (0) (leaf) (leaf)))
node (0) (leaf) (leaf)
leaf
node (3) (node (0) (leaf) (leaf)) (node (0) (node (0) (leaf) (leaf)) (node (0) (leaf) (leaf)))
leaf
node (0) (node (1) (node (2) (leaf) (leaf)) (node (0) (leaf) (leaf))) (node (1) (leaf) (node (0) (leaf) (leaf)))
node (2) (node (3) (leaf) (node (3) (leaf) (leaf))) (node (1) (node (2) (leaf) (leaf)) (leaf))
```,
  "연습문제 genListSized": body => exercise(stars: 2, name: "genListSized", body),
  "사용자 정의 생성기 19": ```lean
--  여기를 채우세요
```,
  "연습문제 genColorOption": body => exercise(stars: 3, name: "genColorOption", body),
  "사용자 정의 생성기 20": ```lean
--  여기를 채우세요
```,
  // 검사기
  "mirror": ```lean
def mirror {α : Type} (t : Tree α) : Tree α :=
  match t with
  | .leaf => .leaf
  | .node x l r => .node x (mirror r) (mirror l)
```,
  "검사기 1": [
`mirror`에 대한 속성을 세우려면 트리에 대한 구조적 동등성 검사가 필요합니다. Lean에서는 `deriving instance DecidableEq for Tree`로 결정 가능한 동등성(`DecidableEq`) 인스턴스를 자동으로 얻을 수 있습니다.
],
  "eq_dec_tree": ```lean
deriving instance DecidableEq for Tree
```,
  "mirrorP": ```lean
def mirrorP (t : Tree Nat) : Bool := mirror (mirror t) = t
```,
  "검사기 2": [
(QuickChick이나 Plausible 같은 라이브러리의 실제 정의를 단순화한 버전을 보여 줄 수 있도록 연습용 이름공간(namespace)을 하나 열겠습니다.)
],
  "검사기 3": ```lean
namespace CheckerPlayground1
```,
  "Result": ```lean
inductive Result where
  | success | failure

instance : Repr Result where
  reprPrec r _ := match r with | .success => "success" | .failure => "failure"
```,
  "Checker": ```lean
abbrev Checker := Gen Result
```,
  "Checkable": ```lean
class Checkable (α : Type) where
  checker : α → Checker
```,
  "checkableBool": ```lean
instance : Checkable Bool where
  checker b := if b then pure .success else pure .failure
```,
  "검사기 4": [
(Lean에서는 이름공간 안에서도 생성기를 실행할 수 있지만, 원문을 따라 연습용 이름공간을 닫은 다음 실행하겠습니다. 또 `#sample` 명령은 `Checker`처럼 `Gen`에 다른 이름을 붙인 타입의 값을 생성기로 알아보지 못하므로, 여기서는 생성기 하나를 받아 결과 10개를 출력하는 Plausible의 함수 `Gen.printSamples`를 `#eval`로 직접 호출합니다.)
],
  "검사기 5": [
```lean
end CheckerPlayground1

#eval Gen.printSamples (CheckerPlayground1.Checkable.checker true)
```

#output(severity: "information", ```
success
success
success
success
success
success
success
success
success
success
```)
],
  "검사기 6": none,
  "검사기 7": [
```lean
#eval Gen.printSamples (CheckerPlayground1.Checkable.checker false)
```

#output(severity: "information", ```
failure
failure
failure
failure
failure
failure
failure
failure
failure
failure
```)
],
  "검사기 8": none,
  "checkableDec": ```lean
namespace CheckerPlayground2

open CheckerPlayground1

def checkerOfProp (P : Prop) [Decidable P] : Checker :=
  if P then pure .success else pure .failure
```,
  "검사기 9": [
(원문의 이 정의는 `P`의 증명 `p`를 인자로 받지만 사용하지는 않습니다. `p`에 담긴 모든 정보는 이미 `P`에 들어 있다는 것이 직관입니다! 그래서 이 판의 `checkerOfProp`은 명제 `P`와 그 `Decidable` 인스턴스만 받습니다. Plausible의 `Testable` 클래스도 이처럼 명제 자체에 대해 정의되어 있습니다.)
],
  "검사기 10": [
이제 (결정 가능한) 명제를 두어 개 정의해 봅시다. `abbrev`로 정의하면 `Decidable` 인스턴스를 찾을 때 Lean이 정의를 펼쳐 볼 수 있습니다.
],
  "c₁": ```lean
abbrev C₁ : Prop := 0 = 42
abbrev C₂ : Prop := 41 + 1 = 42

end CheckerPlayground2
```,
  "검사기 11": [
원문에서 다소 놀라운 점은, 이것들이 증명 없이 세운 _추측_일 뿐인데도 검사기를 만들고 그 검사기에서 샘플링할 수 있다는 것입니다. 이 판에서는 처음부터 명제만 넘기므로 이상할 것이 없습니다. `C₁`처럼 거짓인 명제로도 검사기를 만들 수 있고, 필요한 것은 명제가 결정 가능하다는 사실, 즉 `Decidable` 인스턴스뿐입니다.
],
  "검사기 12": [
```lean
#eval Gen.printSamples (CheckerPlayground2.checkerOfProp CheckerPlayground2.C₁)
```

#output(severity: "information", ```
failure
failure
failure
failure
failure
failure
failure
failure
failure
failure
```)
],
  "검사기 13": none,
  "검사기 14": [
```lean
#eval Gen.printSamples (CheckerPlayground2.checkerOfProp CheckerPlayground2.C₂)
```

#output(severity: "information", ```
success
success
success
success
success
success
success
success
success
success
```)
],
  "검사기 15": none,
  "검사기 16": [
직관은 이렇습니다. 우리가 증명을 제시하지는 않았지만(첫 번째 경우에는 제시할 수도 없었겠지요!), 이 명제들은 결정 가능하므로 Lean은 각각에 대한 증명이나 반증을 계산해 낼 수 있습니다.
],
  "검사기 17": ```lean
namespace CheckerPlayground3

open CheckerPlayground1
```,
  "forAll": ```lean
def forAll {α β : Type} [Checkable β] (g : Gen α) (f : α → β) : Checker := do
  let a ← g
  Checkable.checker (f a)

end CheckerPlayground3
```,
  "isRed": ```lean
def isRed (c : Color) : Bool :=
  match c with
  | .red => true
  | _ => false
```,
  "검사기 18": ```lean
#eval Gen.printSamples (CheckerPlayground3.forAll genColor isRed)
```,
  "검사기 19": ```
failure
failure
failure
success
failure
failure
success
failure
success
failure
```,
  "검사기 20": [
```lean
#eval Gen.printSamples (CheckerPlayground3.forAll (genTreeSized' 3 (choose 0 3)) mirrorP)
```

#output(severity: "information", ```
success
success
success
success
success
success
success
success
success
success
```)
],
  "검사기 21": none,
  "faultyMirrorP": ```lean
def faultyMirrorP (t : Tree Nat) : Bool := mirror t = t

#eval Gen.printSamples (CheckerPlayground3.forAll (genTreeSized' 3 (choose 0 3)) faultyMirrorP)
```,
  "검사기 22": ```
failure
success
failure
failure
success
success
failure
success
failure
failure
```,
  "showResult": ```lean
namespace CheckerPlayground4

inductive Result where
  | success : Result
  | failure : List String → Result

instance : Repr Result where
  reprPrec r _ :=
    match r with
    | .success => "success"
    | .failure xs => "failure: " ++ ", ".intercalate xs

abbrev Checker := Gen Result

class Checkable (α : Type) where
  checker : α → Checker
```,
  "검사기 23": [
원문의 `Failure`는 출력할 수 있는(`Show`) 아무 타입의 값이나 담는 생성자이고, 그 값을 실패 이유와 짝지어 중첩된 튜플로 쌓아 갑니다. 이 판에서는 더 간단하게, 반례를 출력한 문자열을 문자열 리스트에 쌓습니다. Plausible의 테스트 결과 타입 `TestResult`도 반례를 이렇게 `List String`으로 기록합니다. `Bool` 검사기와 결정 가능한 명제의 검사기는 실패 경우에 기록할 반례가 없으므로 빈 리스트 `[]`를 넣습니다.
],
  "검사기 24": ```lean
instance : Checkable Bool where
  checker b := if b then pure .success else pure (.failure [])

def checkerOfProp (P : Prop) [Decidable P] : Checker :=
  if P then pure .success else pure (.failure [])
```,
  "검사기 25": ```lean
def forAll {α β : Type} [Repr α] [Checkable β]
    (g : Gen α) (f : α → β) : Checker := do
  let a ← g
  let r ← Checkable.checker (f a)
  match r with
  | .success => pure .success
  | .failure xs => pure (.failure (reprStr a :: xs))
```,
  "검사기 26": [
`a`를 출력한 문자열 `reprStr a`를, `f a`가 실패한 이유를 담은 리스트 `xs`의 앞에 붙인다는 점에 유의하세요. 이렇게 하면 `forAll`을 여러 개 이어서 써도 반례가 된 인자들이 모두 순서대로 리스트에 쌓입니다.
],
  "검사기 27": ```lean
end CheckerPlayground4

#eval Gen.printSamples (CheckerPlayground4.forAll (genTreeSized' 3 (choose 0 3)) faultyMirrorP)
```,
  "검사기 28": ```
failure: node (1) (node (0) (leaf) (node (0) (leaf) (leaf))) (node (0) (node (3) (leaf) (leaf)) (node (2) (leaf) (leaf)))
success
failure: node (3) (node (1) (node (2) (leaf) (leaf)) (leaf)) (leaf)
failure: node (0) (node (0) (leaf) (leaf)) (node (0) (leaf) (node (0) (leaf) (leaf)))
success
success
failure: node (3) (node (0) (leaf) (leaf)) (node (0) (node (0) (leaf) (leaf)) (node (0) (leaf) (leaf)))
success
failure: node (0) (node (1) (node (2) (leaf) (leaf)) (node (0) (leaf) (leaf))) (node (1) (leaf) (node (0) (leaf) (leaf)))
failure: node (2) (node (3) (leaf) (node (3) (leaf) (leaf))) (node (1) (node (2) (leaf) (leaf)) (leaf))
```,
  "검사기 29": [
생성기에서 반복해서 샘플링하는 것이 바로 Plausible의 `#test` 명령이 하는 일입니다. 다만 정해진 개수의 테스트를 실행해 그 결과를 리스트로 돌려주는 대신, 첫 번째 반례를 찾을 때까지만(반례가 없으면 테스트 사례를 `numInst`개, 기본값으로 100개 검사할 때까지) 테스트를 실행합니다. 아래에서는 `#test` 대신 그 바탕이 되는 함수 `Testable.check`를 `#eval`로 직접 부릅니다. 그래야 설정(`Configuration`)을 넘겨 무작위 시드를 `randomSeed := some 42`로 고정할 수 있고, 그러면 실행할 때마다 같은 반례가 나옵니다. 이 장에서 결과를 보여 주는 테스트는 모두 이렇게 시드를 고정했습니다. 또 Plausible에서는 어떤 생성기를 쓸지를 `forAll`처럼 인자로 넘기지 않고 타입클래스 인스턴스로 정합니다. 여기서는 `local instance`로 이 구역(`section`)에서만 쓰이는 `Tree Nat` 생성기를 지정하고, 축소기(곧 설명합니다)는 아무것도 하지 않는 빈 인스턴스로 둡니다.
],
  "검사기 30": [
#code-role("error")[```lean
section
local instance : Arbitrary (Tree Nat) := ⟨genTreeSized' 3 (choose 0 3)⟩
local instance : Shrinkable (Tree Nat) := {}

#eval Testable.check (∀ t : Tree Nat, faultyMirrorP t) { randomSeed := some 42 }
end
```]

#output(severity: "error", ```
===================
Found a counter-example!
t := node (1) (node (0) (leaf) (node (0) (leaf) (leaf))) (node (0) (node (3) (leaf) (leaf)) (node (2) (leaf) (leaf)))
issue: false does not hold
(0 shrinks)
-------------------
```)
],
  "검사기 31": none,
  // 축소
  "축소 1": [
`α → List α` 타입의 축소 함수 `s`와, 어떤 속성 `P`를 거짓으로 만든다고 알려진 `α` 타입의 값 `x`가 주어지면, Plausible은 다른 반례를 찾을 때까지 `s x`의 원소들에 대해 차례로 `P`를 시험합니다. 그리고 새 반례에서 출발해 이 과정을 반복하다가, `x`는 속성 `P`를 만족하지 못하지만 `s x`의 모든 원소는 만족하는 지점에 이르면 멈춥니다. 이 `x`가 "국소적으로 최소인" 반례입니다.
],
  "축소 2": [
분명히 이 탐욕 알고리즘은 모든 `x`에 대해 `s x`의 모든 원소가 `x`보다 엄격하게 "작을" 때만 제대로 동작합니다. 즉 `x`의 타입에 어떤 전순서가 있어서 `s`가 그 순서에 대해 엄격하게 감소해야 합니다. 이것이 축소기가 올바르기 위한 기본 요건입니다. Plausible이 제공하는 축소기와 `deriving Shrinkable`로 유도하는 축소기는 이 요건을 지키지만, 축소기를 직접 만든다면 주의해야 합니다. Plausible은 이 요건을 검사하지 않으므로(축소 과정은 `partial def`로 구현되어 있습니다), 요건을 어기는 축소기를 쓰면 테스트가 끝나지 않을 수 있습니다.
],
  "shrinkColor": ```lean
instance : Shrinkable Color where
  shrink c :=
    match c with
    | .red => []
    | .green => [.red]
    | .blue => [.red, .green]
    | .yellow => [.red, .green, .blue]
```,
  "축소 3": [
대부분의 경우 축소 함수는 주어진 원소보다 "딱 한 단계" 작은 원소들을 돌려주어야 합니다. 예를 들어 Plausible이 제공하는 리스트의 기본 축소기를 살펴봅시다.
],
  "축소 4": [
```lean
#print Plausible.List.shrinkable
```

#output(severity: "information", ```
@[instance_reducible] def Plausible.List.shrinkable.{u_1} : {α : Type u_1} → [Shrinkable α] → Shrinkable (List α) :=
fun {α} [Shrinkable α] =>
  {
    shrink := fun L =>
      List.mapIdx (fun i x => L.eraseIdx i) L ++
        (List.mapIdx (fun i a => List.map (fun a' => L.modify i fun x => a') (Shrinkable.shrink a)) L).flatten }
```)
],
  "축소 5": none,
  "축소 6": [
```lean
#eval Shrinkable.shrink [1, 2, 3]
```

#output(severity: "information", ```
[[2, 3], [1, 3], [1, 2], [0, 2, 3], [1, 1, 3], [1, 0, 3], [1, 2, 1], [1, 2, 0]]
```)
],
  "축소 7": none,
  "축소 8": [
Plausible의 리스트 축소기는 두 가지 방법으로 한 단계 작은 리스트를 만듭니다. 원소 하나를 지우거나(`List.eraseIdx`), 다른 원소는 그대로 두고 원소 하나만 축소하는 것입니다(`List.modify`). 위의 `[1, 2, 3]`의 경우 앞의 세 리스트는 원소를 하나씩 지운 것이고, 나머지는 원소 하나를 그 원소의 축소 결과로 바꾼 것입니다. 빈 리스트는 그보다 작은 리스트가 없으므로 축소할 수 없습니다. 이 두 단계를 되풀이하면 더 작은 리스트를 모두 얻을 수 있습니다.
],
  "축소 9": [
(전문가의 팁: 축소기는 "한 단계 작은" 값을 돌려주어야 한다는 조언을 조금 다듬자면, 클 수도 있는 자료 구조의 경우 축소기가 "약간 작은" 구조를 모두 돌려줄 뿐 아니라 "훨씬 작은" 구조도 한두 개 돌려주면 성능이 크게 좋아질 때가 있습니다. 예를 들어 `2`보다 큰 수 `x`는 `0`, `x / 2`, `x - 1`로 축소할 수 있습니다. Plausible의 자연수 축소기는 수를 거듭 반으로 줄인 값들을 돌려줍니다. `Shrinkable.shrink (5 : Nat)`은 `[2, 1, 0]`입니다.)
],
  "shrinkTreeAux": ```lean
def shrinkTreeAux {α : Type} (s : α → List α) (t : Tree α) : List (Tree α) :=
  match t with
  | .leaf => []
  | .node x l r =>
    [l] ++ [r] ++
    (s x).map (fun x' => .node x' l r) ++
    (shrinkTreeAux s l).map (fun l' => .node x l' r) ++
    (shrinkTreeAux s r).map (fun r' => .node x l r')

instance {α : Type} [Shrinkable α] : Shrinkable (Tree α) where
  shrink x := shrinkTreeAux Shrinkable.shrink x
```,
  "축소 10": [
이제 `Tree`에 `Shrinkable` 인스턴스가 있으니, `faultyMirrorP`를 다시 테스트하면 Plausible이 찾은 반례를 이 축소기로 줄여 줍니다. (QuickChick에서는 축소기를 추가 인자로 받는 `forAll`의 변형 `forAllShrink`를 쓰지만, Plausible에서는 생성기와 마찬가지로 축소기도 인스턴스로 정합니다.) 이번에는 깊이가 5까지인 트리를 생성합니다.
],
  "축소 11": [
#code-role("error")[```lean
section
local instance : Arbitrary (Tree Nat) := ⟨genTreeSized' 5 (choose 0 5)⟩

#eval Testable.check (∀ t : Tree Nat, faultyMirrorP t) { randomSeed := some 42 }
end
```]

#output(severity: "error", ```
===================
Found a counter-example!
t := node (0) (leaf) (node (0) (leaf) (leaf))
issue: false does not hold
(4 shrinks)
-------------------
```)
],
  "축소 12": none,
  // 연습문제: 삼진 트리
  "TernaryTree": ```lean
inductive TernaryTree (α : Type) where
  | leaf : TernaryTree α
  | node : α → TernaryTree α → TernaryTree α → TernaryTree α → TernaryTree α
```,
  "tern_mirror": ```lean
def ternMirror {α : Type} (t : TernaryTree α) : TernaryTree α :=
  match t with
  | .leaf => .leaf
  | .node x l m r => .node x (ternMirror r) m (ternMirror l)
```,
  "연습문제 show_tern_tree": body => exercise(stars: 1, name: "show_tern_tree", body),
  "연습문제: 삼진 트리 1": ```lean
--  여기를 채우세요
```,
  "연습문제 gen_tern_tree": body => exercise(stars: 2, name: "gen_tern_tree", body),
  "연습문제: 삼진 트리 2": ```lean
--  여기를 채우세요
```,
  "연습문제: 삼진 트리 3": [
다음 줄의 주석을 풀면 `Nat` 삼진 트리를 여럿 생성해야 합니다.
],
  "연습문제: 삼진 트리 4": ```lean
-- #sample genTernTreeSized 3 (choose 0 10)
```,
  "연습문제 shrink_tern_tree": body => exercise(stars: 2, name: "shrink_tern_tree", body),
  "연습문제: 삼진 트리 5": ```lean
--  여기를 채우세요
```,
  "direction": ```lean
inductive Direction where
  | left | middle | right
```,
  "traverse_node": ```lean
def traverseNode {α : Type} (d : Direction) (l m r : TernaryTree α) : TernaryTree α :=
  match d with
  | .left => l
  | .middle => m
  | .right => r
```,
  "path": ```lean
abbrev Path := List Direction
```,
  "traverse_path": ```lean
def traversePath {α : Type} (p : Path) (t : TernaryTree α) : TernaryTree α :=
  match t with
  | .leaf =>
    .leaf
  | .node _ l m r =>
    match p with
    | h :: tl => traversePath tl (traverseNode h l m r)
    | [] => t
```,
  "path_mirror": ```lean
def pathMirror (p : Path) : Path :=
  p.map fun d =>
    match d with
    | .left => .right
    | .right => .left
    | _ => d
```,
  "eq_dec_tern_tree": ```lean
deriving instance DecidableEq for TernaryTree
```,
  "tern_mirror_path_flip": ```lean
def ternMirrorPathFlip (t : TernaryTree Nat) (p : Path) : Bool :=
  traversePath p t = ternMirror (traversePath (pathMirror p) (ternMirror t))
```,
  "연습문제: 삼진 트리 6": [
이 속성으로 `ternMirror`를 테스트하려면 경로를 생성하고, 표시하고, 축소할 수 있어야 합니다. 먼저 `Direction`에 대해 이것들을 정의하겠습니다. `Direction`에 대한 `Repr` 인스턴스와 생성기 `genDirection`은 작성하기 쉽습니다. 축소는 기본적으로 왼쪽으로 갑니다.
],
  "showDirection": ```lean
instance : Repr Direction where
  reprPrec d _ :=
    match d with
    | .left => "Direction.left"
    | .middle => "Direction.middle"
    | .right => "Direction.right"

def genDirection : Gen Direction :=
  elems [.left, .middle, .right]

instance : Shrinkable Direction where
  shrink d :=
    match d with
    | .left => []
    | .right | .middle => [.left]
```,
  "연습문제: 삼진 트리 7": [
경로를 생성하는 데에는 Plausible의 `Gen.listOf`를 씁니다. 이 함수는 어떤 타입의 생성기를 받아 그 타입 원소들의 리스트를 생성합니다. `Path`는 `List Direction`의 `abbrev`이므로, 출력과 축소는 리스트에 대한 기존 인스턴스가 원소의 인스턴스를 바탕으로 알아서 처리합니다. 아래의 두 `example`은 그 인스턴스들이 있다는 것을 확인할 뿐입니다.
],
  "showPath": ```lean
example : Repr Path := inferInstance

instance : Arbitrary Path where
  arbitrary := Gen.listOf genDirection

example : Shrinkable Path := inferInstance
```,
  "연습문제 bug_finding_tern_tree": body => exercise(stars: 4, name: "bug_finding_tern_tree", body),
  "연습문제: 삼진 트리 8": [
`genTernTreeSized`와 삼진 트리 축소기를 사용해 `ternMirror`의 버그를 찾아 (고쳐) 보세요! (`faultyMirrorP`를 테스트할 때처럼 `local instance`로 생성기를 지정하고 `Testable.check`를 쓰면 됩니다.)
],
  "연습문제: 삼진 트리 9": ```lean
--  여기를 채우세요
```,
  // 모두 합치기
  "모두 합치기 1": [
이제 필요한 기본 장치는 거의 다 갖췄습니다. 지금까지는 테스트할 때마다 `local instance`로 생성기와 축소기를 지정했습니다. 이 절에서는 Plausible이 이 인스턴스들을 어떤 타입클래스로 엮어 두는지 살펴보고, 생성기를 전역 인스턴스로 등록해 속성만 진술하면 되도록 만들겠습니다.
],
  "모두 합치기 2": [
먼저 Plausible의 타입클래스 `Arbitrary α`는 `Gen α` 타입의 연산자 `arbitrary` 하나만 가진 클래스입니다.
],
  "Gen": [
```lean
#print Arbitrary
```

#output(severity: "information", ```
class Plausible.Arbitrary.{u} (α : Type u) : Type u
number of parameters: 1
fields:
  Plausible.Arbitrary.arbitrary : Gen α
constructor:
  Plausible.Arbitrary.mk.{u} {α : Type u} (arbitrary : Gen α) : Arbitrary α
```)
],
  "gen_color": ```lean
instance : Arbitrary Color where
  arbitrary := genColor
```,
  "모두 합치기 3": [
다음으로, Plausible은 생성기와 축소기, 그리고 반례를 출력하는 데 쓰는 `Repr`를 함께 묶은 `SampleableExt` 타입클래스를 둡니다. `∀ x : α, …` 꼴의 속성을 테스트할 때 Plausible이 찾는 것은 바로 `SampleableExt α` 인스턴스입니다. (`proxy`와 `interp`는 함수처럼 직접 출력하거나 축소할 수 없는 타입의 값을 대신하는 대리 타입과 그 해석입니다. 보통은 신경 쓸 필요가 없습니다.)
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
  "모두 합치기 4": [
`Repr`, `Shrinkable`, `Arbitrary` 인스턴스가 모두 있는 타입에는 이들을 그대로 묶은 기본 인스턴스 `SampleableExt.selfContained`가 쓰입니다. 그래서 보통은 이 세 인스턴스만 정의하면 됩니다. (다만 리스트처럼 Plausible이 자체 `SampleableExt` 인스턴스를 두는 타입도 있습니다. 이 이야기는 뒤에서 다시 나옵니다.)
],
  "모두 합치기 5": [
```lean
#check @SampleableExt.selfContained
```

#output(severity: "information", ```
@SampleableExt.selfContained : {α : Type u_1} → [Repr α] → [Shrinkable α] → [Arbitrary α] → SampleableExt α
```)
],
  "every_color_is_red": ```lean
def EveryColorIsRed : Prop := ∀ c : Color, c = .red
```,
  "eq_dec_color": ```lean
deriving instance DecidableEq for Color
```,
  "모두 합치기 6": [
#code-role("error")[```lean
#eval Testable.check (∀ c : Color, c = .red) { randomSeed := some 42 }
```]

#output(severity: "error", ```
===================
Found a counter-example!
c := Color.green
issue: Color.green = Color.red does not hold
(0 shrinks)
-------------------
```)
],
  "모두 합치기 7": none,
  // 크기 지정 생성기
  "크기 지정 생성기 1": [
다시 말해, 크기 지정 생성기를 받아 크기를 받지 않는 생성기를 만들어 내는 연산자를 정의할 수 있습니다. Plausible에서는 `Gen.sized`가 바로 그 연산자입니다.
],
  "sized": [
```lean
#print Gen.sized
```

#output(severity: "information", ```
def Plausible.Gen.sized : {α : Type} → (Nat → Gen α) → Gen α :=
fun {α} f => Gen.getSize >>= f
```)
],
  "GenSized": [
```lean
#print ArbitraryFueled
```

#output(severity: "information", ```
class Plausible.ArbitraryFueled (α : Type) : Type
number of parameters: 1
fields:
  Plausible.ArbitraryFueled.arbitraryFueled : Nat → Gen α
constructor:
  Plausible.ArbitraryFueled.mk {α : Type} (arbitraryFueled : Nat → Gen α) : ArbitraryFueled α
```)
],
  "GenOfGenSized": [
```lean
#print instArbitraryOfArbitraryFueled
```

#output(severity: "information", ```
@[instance_reducible] def Plausible.instArbitraryOfArbitraryFueled : {α : Type} → [ArbitraryFueled α] → Arbitrary α :=
fun {α} [ArbitraryFueled α] => { arbitrary := Gen.sized ArbitraryFueled.arbitraryFueled }
```)
],
  "genTree": ```lean
instance {α : Type} [Arbitrary α] : ArbitraryFueled (Tree α) where
  arbitraryFueled n := genTreeSized' n Arbitrary.arbitrary
```,
  "크기 지정 생성기 2": [
마지막으로, 트리에 대한 `Arbitrary` 인스턴스가 있으니 이제 `local instance` 없이 속성만 넘겨주면 됩니다. 다만 이 생성기는 크기 인자를 트리 깊이의 상한으로 쓰는데, Plausible은 크기를 100 가까이까지 키우므로 그대로 두면 엄청나게 큰 트리를 만들다가 테스트가 끝나지 않습니다. 그래서 설정에 `maxSize := 7`을 주어 크기의 상한을 낮춥니다. (QuickChick의 기본 최대 크기가 7입니다.)
],
  "크기 지정 생성기 3": [
#code-role("error")[```lean
#eval Testable.check (∀ t : Tree Nat, faultyMirrorP t) { randomSeed := some 42, maxSize := 7 }
```]

#output(severity: "error", ```
===================
Found a counter-example!
t := node (0) (node (0) (leaf) (leaf)) (leaf)
issue: false does not hold
(3 shrinks)
-------------------
```)
],
  "연습문제 tern_tree_typeclasses": body => exercise(stars: 2, name: "tern_tree_typeclasses", body),
  "크기 지정 생성기 4": [
아래 주석 처리된 테스트를 실행할 수 있도록 `TernaryTree`에 대한 `ArbitraryFueled`와 `Shrinkable` 타입클래스 인스턴스를 추가하세요(앞의 연습문제에서 이미 만든 것은 다시 만들지 않아도 됩니다).
],
  "크기 지정 생성기 5": ```lean
--  여기를 채우세요

-- #eval Testable.check (∀ (t : TernaryTree Nat) (p : Path), ternMirrorPathFlip t p)
--   { maxSize := 7 }
```,
  // 자동화
  "자동화 1": [
`Repr` 인스턴스와 `Arbitrary` 인스턴스를 작성하는 일은 대개 어렵지 않지만, 새 `inductive` 타입 선언이 많이 들어 있는 코드를 테스트할 때는 지루해질 수 있습니다. 이 과정을 간소화하기 위해 Plausible은 단순한 데이터 타입에 대해 `Arbitrary` 인스턴스와 `Shrinkable` 인스턴스를 자동으로 유도해 주는 `deriving` 처리기를 제공합니다! `Repr` 인스턴스는 Lean 자체가 유도해 줍니다. 아래에서는 추적 옵션을 켜서 유도된 코드를 출력합니다. 유도된 생성기는 우리의 `genTreeSized'`와 거의 같습니다. 크기를 연료로 쓰고, `leaf`의 가중치는 1, `node`의 가중치는 남은 연료에 1을 더한 값입니다. 유도된 `Repr` 인스턴스는 생성자를 `QC.QC.Tree.node`처럼 전체 이름으로 출력하며, 이후로는 앞에서 직접 정의한 인스턴스 대신 이 인스턴스가 쓰입니다.
],
  "자동화 2": [
```lean
set_option trace.plausible.deriving.arbitrary true in
deriving instance Arbitrary for Tree

set_option trace.plausible.deriving.shrinkable true in
deriving instance Shrinkable for Tree
```

#output(severity: "information", ```
[plausible.deriving.arbitrary]
    [mutual
       def instArbitraryTree.arbitrary {α✝} [Plausible.Arbitrary✝ α✝] : Nat → Plausible.Gen (@QC.QC.Tree✝ α✝) :=
         let rec aux_arb (fuel✝ : Nat) : Plausible.Gen (@QC.QC.Tree✝ α✝) :=
           (match fuel✝ with
           | Nat.zero => Plausible.Gen.oneOfWithDefault (pure QC.QC.Tree.leaf) [(pure QC.QC.Tree.leaf)]
           | fuel'✝ + 1 =>
             Plausible.Gen.frequency (pure QC.QC.Tree.leaf)
               [(1, (pure QC.QC.Tree.leaf)),
                 (fuel'✝ + 1,
                   (do
                     let a✝ ← Plausible.Arbitrary.arbitrary
                     let a✝¹ ← aux_arb fuel'✝
                     let a✝² ← aux_arb fuel'✝
                     return QC.QC.Tree.node a✝ a✝¹ a✝²))])
         fun fuel✝ => aux_arb fuel✝
     end,
     instance {α✝} [Plausible.Arbitrary✝ α✝] : Plausible.ArbitraryFueled✝ (@QC.QC.Tree✝ α✝) :=
       ⟨instArbitraryTree.arbitrary⟩]
```)

#output(severity: "information", ```
[plausible.deriving.shrinkable]
    [mutual
       def instShrinkableTree_1.shrink {α✝} [Plausible.Shrinkable✝ α✝] : @QC.QC.Tree✝ α✝ → List✝ (@QC.QC.Tree✝ α✝) :=
         fun (x✝ : @QC.QC.Tree✝ α✝) =>
         match x✝ with
         | QC.QC.Tree.leaf => []
         | QC.QC.Tree.node a✝ a✝¹ a✝² =>
           (([a✝¹] ++ [a✝²] ++ (Shrinkable.shrink✝ a✝).map✝ fun x'✝ => QC.QC.Tree.node x'✝ a✝¹ a✝²) ++
               (instShrinkableTree_1.shrink a✝¹).map✝ fun x'✝¹ => QC.QC.Tree.node a✝ x'✝¹ a✝²) ++
             (instShrinkableTree_1.shrink a✝²).map✝ fun x'✝² => QC.QC.Tree.node a✝ a✝¹ x'✝²
     end,
     instance {α✝} [Plausible.Shrinkable✝ α✝] : Shrinkable✝ (@QC.QC.Tree✝ α✝) :=
       ⟨instShrinkableTree_1.shrink⟩]
```)
],
  "자동화 3": none,
  "자동화 4": ```lean
deriving instance Repr for Tree
```,
  "자동화 5": none,
  "자동화 6": [
```lean
#eval (Tree.node 3 .leaf .leaf : Tree Nat)
```

#output(severity: "information", ```
QC.QC.Tree.node 3 (QC.QC.Tree.leaf) (QC.QC.Tree.leaf)
```)
],
  // 통계 수집
  "통계 수집 1": [
QuickChick에는 이런 통계를 모으는 속성 조합자 `collect`가 있습니다. Plausible에는 이에 해당하는 기능이 없으므로, 여기서는 생성기에서 값을 많이 뽑아 값마다 몇 번 나왔는지 세는 함수 `collect`를 직접 정의하겠습니다.
],
  "통계 수집 2": ```lean
-- `g`로 값을 `n`개 생성해서, 값마다 몇 번 나왔는지 많은 순서대로 출력합니다.
-- 크기 인자는 `size`, 무작위 시드는 `seed`로 고정해서 실행합니다.
def collect {α : Type} [ToString α] (n : Nat) (g : Gen α)
    (size : Nat := 10) (seed : Nat := 42) : IO Unit := do
  match (runRandWith seed (vectorOf n g)).run ⟨size⟩ with
  | .error e => throw (Gen.genFailure e)
  | .ok xs =>
    let ss := xs.map toString
    let counts := ss.eraseDups.map fun s => (ss.count s, s)
    for (c, s) in counts.mergeSort (fun a b => a.1 ≥ b.1) do
      IO.println s!"{c} : {s}"
```,
  "통계 수집 3": none,
  "통계 수집 4": [
이 `collect`는 뽑을 개수 `n`과 생성기 `g`를 받아, `g`로 값을 `n`개 생성한 다음 값마다 나온 횟수를 많은 순서대로 출력합니다. 값을 세려면 문자열로 바꿔야 하므로 `ToString` 인스턴스가 필요합니다.
],
  "통계 수집 5": [
QuickChick의 `collect`와 달리 이 함수는 속성을 테스트하지 않고 생성기만 실행합니다. 또 출력을 책에 그대로 실을 수 있도록 무작위 시드를 고정해서(`seed`, 기본값 42) 실행하므로, 몇 번을 실행해도 같은 통계가 나옵니다. (`runRandWith`는 주어진 시드로 생성기를 실행하는 Plausible의 함수이고, `size`는 생성기에 넘길 크기입니다.)
],
  "size": ```lean
def size {α : Type} (t : Tree α) : Nat :=
  match t with
  | .leaf => 0
  | .node _ l r => 1 + size l + size r
```,
  "통계 수집 6": [
생성하는 트리들의 크기를 모으기 위해, 트리 생성기의 결과에 `size`를 적용하는 생성기 `treeSizes`를 정의해서 `collect`에 넘깁니다.
],
  "treeProp": [
```lean
def treeSizes (g : Nat → Gen Nat → Gen (Tree Nat)) (n : Nat) : Gen Nat :=
  size <$> g n (choose 0 n)

#eval collect 10000 (treeSizes genTreeSized 5)
```

#output(severity: "information", ```
4987 : 0
1239 : 1
635 : 2
473 : 6
415 : 3
409 : 5
335 : 7
312 : 8
264 : 4
236 : 9
184 : 10
153 : 11
117 : 12
63 : 14
62 : 13
33 : 16
32 : 15
20 : 17
12 : 18
8 : 19
4 : 20
3 : 21
2 : 23
2 : 22
```)
],
  "통계 수집 7": none,
  "통계 수집 8": [
생성된 트리의 62.3%((4987 + 1239) / 10000)가 `leaf`이거나 하위 트리가 모두 `leaf`인 `node`이고, 크기가 더 큰 트리는 꽤 적다는 것을 알 수 있습니다.
],
  "통계 수집 9": [
```lean
#eval collect 10000 (treeSizes genTreeSized' 5)
```

#output(severity: "information", ```
1621 : 0
611 : 12
604 : 10
587 : 11
581 : 13
521 : 8
512 : 9
508 : 14
497 : 15
457 : 16
429 : 7
401 : 6
388 : 17
342 : 1
335 : 5
327 : 18
251 : 19
194 : 20
182 : 2
160 : 3
149 : 4
135 : 21
93 : 22
56 : 23
33 : 24
20 : 25
4 : 26
2 : 27
```)
],
  "통계 수집 10": none,
  "연습문제 genTreeSized''": body => exercise(stars: 2, name: "genTreeSized''", body),
  "통계 수집 11": ```lean
--  여기를 채우세요
```,
  // 사전 조건 다루기
  "사전 조건 다루기 1": [
속성 기반 테스팅에서 흔히 마주치는 속성 중 큰 부류가 _사전 조건이 있는 속성_입니다. 타입 정보를 바탕으로 입력을 생성하는 Plausible의 기본 방식은 이런 속성에 대해 비효율적일 수 있습니다. 특히 사전 조건이 드문드문한 속성(즉 입력 정의역에 비해 사전 조건이 드물게 만족되는 속성)에서 그렇습니다.
],
  "sorted": ```lean
def sorted (l : List Nat) : Bool :=
  match l with
  | [] => true
  | x :: xs =>
    match xs with
    | [] => true
    | y :: _ => decide (x ≤ y) && sorted xs

def insert (x : Nat) (l : List Nat) : List Nat :=
  match l with
  | [] => [x]
  | y :: ys => if x ≤ y then x :: l else y :: insert x ys
```,
  "사전 조건 다루기 2": [
`insert`는 _조건부_ 속성으로 테스트할 수 있습니다. Plausible에서는 조건부 속성을 보통의 함의 `→`로 씁니다. 전제가 결정 가능한 명제이면 Plausible은 그 전제를 _가드(guard)_로 다룹니다.
],
  "사전 조건 다루기 3": [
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
  "사전 조건 다루기 4": [
이 인스턴스는 결정 가능한 전제 `p`가 붙은 명제 `∀ h : p, β h`(즉 `p → β`)를 테스트하는 방법을 알려 줍니다. `p`가 참이면 결론을 테스트하고, 그렇지 않으면 현재 테스트를 기각(discard)합니다.
],
  "insert_spec": [
```lean
#test ∀ (x : Nat) (l : List Nat), sorted l → sorted (insert x l)
```

#output(severity: "information", ```
Unable to find a counter-example
```)
],
  "사전 조건 다루기 5": none,
  "사전 조건 다루기 6": [
이 속성을 테스트하기 위해 Plausible은 무작위 자연수 `x`와 리스트 `l`을 생성하고, 생성된 `l`이 정렬되어 있는지 _검사_한 다음, 정렬되어 있으면 결론을 검사하러 넘어갑니다. 정렬되어 있지 않으면 생성한 입력을 버리고 다시 시도합니다. 다시 시도하는 횟수는 사례 하나마다 최대 `numRetries`번(기본값 10번)입니다.
],
  "사전 조건 다루기 7": [
이렇게 하면 버려지는 테스트가 많아질 수 있습니다. Plausible은 버린 횟수를 보고하지 않지만, 설정에 `traceDiscarded := true`를 주면 입력을 버릴 때마다 그 사실을 표준 오류로 출력합니다. 시드를 42로 고정하고 세어 보면, 사례 100개를 위해 입력을 718번 생성했고 그중 672번을 버렸습니다. 결론까지 검사한 사례는 100개 중 46개뿐입니다. 이는 CPU를 많이 낭비하고 테스트를 비효율적으로 만듭니다.
],
  "insert_spec'": [
```lean
#eval collect 10000 (do
  let l : List Nat ← Arbitrary.arbitrary
  return (sorted l, l.length))
```

#output(severity: "information", ```
939 : (true, 1)
920 : (false, 10)
904 : (false, 9)
901 : (true, 0)
898 : (false, 4)
883 : (false, 8)
882 : (false, 5)
881 : (false, 6)
871 : (false, 7)
709 : (false, 3)
521 : (true, 2)
428 : (false, 2)
181 : (true, 3)
57 : (true, 4)
22 : (true, 5)
3 : (true, 6)
```)
],
  "사전 조건 다루기 8": none,
  "사전 조건 다루기 9": [
출력의 각 줄은 크기 10에서 생성한 리스트의 `(정렬 여부, 길이)` 쌍이 몇 번 나왔는지를 보여 줍니다. 정렬된 리스트는 대부분 길이가 2 이하이고, 더 긴 리스트는 거의 항상 정렬되어 있지 않아서 버려집니다!
],
  "사전 조건 다루기 10": [
(`#test`는 크기를 100 가까이까지 키워 가므로 생성되는 리스트도 점점 길어지고, 사전 조건을 만족하는 입력은 그만큼 더 드물어집니다. 앞에서 입력의 대부분이 버려진 것은 이 때문입니다.)
],
  "genSortedList": ```lean
def genSortedList (low high : Nat) (size : Nat) : Gen (List Nat) :=
  match size with
  | 0 => pure []
  | size' + 1 =>
    if h : high < low then
      pure []
    else
      Gen.frequency (pure []) [
        (1, pure []),
        (size, do
          let x ← choose low high (by omega)
          let xs ← genSortedList x high size'
          return x :: xs)
      ]
```,
  "사전 조건 다루기 11": ```lean
#sample genSortedList 0 10 10
```,
  "사전 조건 다루기 12": [
마지막으로 이 생성기로 속성을 테스트합니다. 여기서 주의할 점이 있습니다. Plausible은 리스트에 대해, 원소 타입의 `SampleableExt` 인스턴스로부터 리스트의 `SampleableExt` 인스턴스를 만드는 전용 인스턴스 `List.sampleableExt`를 둡니다. 그래서 `Arbitrary (List Nat)` 인스턴스를 지역적으로 새로 정의해도 테스트에는 쓰이지 않습니다. 대신 `SampleableExt (List Nat)` 인스턴스 자체를 지역적으로 정의합니다. 우리 생성기를 `Arbitrary` 인스턴스로 삼아 기본 인스턴스 `SampleableExt.selfContained`를 만든 것입니다.
],
  "insert_spec_sorted": [
```lean
section
local instance : SampleableExt (List Nat) :=
  let _ : Arbitrary (List Nat) := ⟨genSortedList 0 10 10⟩
  SampleableExt.selfContained

#test ∀ (x : Nat) (l : List Nat), sorted l → sorted (insert x l)
end
```

#output(severity: "information", ```
Unable to find a counter-example
```)
],
  "사전 조건 다루기 13": [
이제 버려지는 테스트가 하나도 없습니다(`traceDiscarded := true`로 세어 보면 0번입니다). 생성되는 리스트의 길이 분포도 훨씬 나아 보입니다.
],
  "사전 조건 다루기 14": [
```lean
#eval collect 10000 (List.length <$> genSortedList 0 10 10)
```

#output(severity: "information", ```
943 : 4
940 : 3
938 : 0
933 : 10
923 : 7
915 : 2
893 : 1
885 : 9
884 : 8
877 : 6
869 : 5
```)
],
  "사전 조건 다루기 15": none,
  "연습문제 uniform_sorted": body => exercise(stars: 5, name: "uniform_sorted", optional: true, body),
  "사전 조건 다루기 16": ```lean
--  여기를 채우세요
```,
  // 또 다른 사전 조건: 이진 탐색 트리
  "isBST": ```lean
def isBST (low high : Nat) (t : Tree Nat) : Bool :=
  match t with
  | .leaf => true
  | .node x l r =>
    decide (low < x) && decide (x < high)
      && isBST low x l && isBST x high r
```,
  "insertBST": ```lean
def insertBST (x : Nat) (t : Tree Nat) : Tree Nat :=
  match t with
  | .leaf => .node x .leaf .leaf
  | .node x' l r =>
    if x < x' then .node x' (insertBST x l) r
    else .node x' l (insertBST x r)
```,
  "insertBST_spec": [
#code-role("error")[```lean
#eval Testable.check
  (∀ (low high x : Nat) (t : Tree Nat),
    low < x → x < high → isBST low high t → isBST low high (insertBST x t))
  { randomSeed := some 42, maxSize := 7 }
```]

#output(severity: "error", ```
===================
Found a counter-example!
low := 1
high := 5
x := 2
t := QC.QC.Tree.node 2 (QC.QC.Tree.leaf) (QC.QC.Tree.leaf)
guard: 1 < 2
guard: 2 < 5
guard: true
issue: false does not hold
(0 shrinks)
-------------------
```)
],
  "또 다른 사전 조건: 이진 탐색 트리 1": none,
  "insertBST'": ```lean
def insertBST' (x : Nat) (t : Tree Nat) : Tree Nat :=
  match t with
  | .leaf => .node x .leaf .leaf
  | .node x' l r =>
    if x < x' then .node x' (insertBST' x l) r
    else if x' < x then .node x' l (insertBST' x r)
    else t
```,
  "또 다른 사전 조건: 이진 탐색 트리 2": [
```lean
#eval Testable.check
  (∀ (low high x : Nat) (t : Tree Nat),
    low < x → x < high → isBST low high t → isBST low high (insertBST' x t))
  { randomSeed := some 42, maxSize := 7 }

#eval collect 10000 (size := 7) (do
  let low : Nat ← Arbitrary.arbitrary
  let high : Nat ← Arbitrary.arbitrary
  let x : Nat ← Arbitrary.arbitrary
  let t : Tree Nat ← Arbitrary.arbitrary
  return decide (low < x) && decide (x < high) && isBST low high t)
```

#output(severity: "information", ```
Unable to find a counter-example
```)

#output(severity: "information", ```
9875 : false
125 : true
```)
],
  "또 다른 사전 조건: 이진 탐색 트리 3": none,
  "또 다른 사전 조건: 이진 탐색 트리 4": [
\... Plausible은 반례를 찾지 못했다고만 알려 줍니다. 하지만 이 결과를 믿어도 될까요? 두 번째 명령은 `low`, `high`, `x`, `t`를 크기 7에서 10000번 생성해서 사전 조건이 모두 성립한 경우를 센 것입니다. 사전 조건을 만족하는 입력은 1.25%뿐입니다. Plausible은 사례 하나마다 입력을 최대 10번까지만 다시 뽑으므로, 대부분의 사례는 결론을 한 번도 검사하지 못한 채 넘어갑니다. 실제로 `traceDiscarded := true`를 주고 세어 보면, 사례 100개를 위해 입력을 977번 생성했고 그중 969번을 버렸습니다. 결론까지 검사한 사례는 8개뿐입니다. (QuickChick은 이런 경우 "Gave up!"이라고 보고하지만, Plausible은 모든 사례가 버려졌을 때만 포기했다고 경고합니다.)
],
  "연습문제 gen_bst": body => exercise(stars: 4, name: "gen_bst", body),
  "또 다른 사전 조건: 이진 탐색 트리 5": [
이진 탐색 트리를 직접 만들어 내는 생성기를 작성해, 버려지는 테스트 없이 테스트 10000개(`numInst := 10000`)를 실행할 수 있게 하세요. 버려지는 테스트가 없는지는 `traceDiscarded := true`로 확인할 수 있습니다.
],
  "또 다른 사전 조건: 이진 탐색 트리 6": ```lean
--  여기를 채우세요
```,
  "또 다른 사전 조건: 이진 탐색 트리 7": ```lean
end QC.QC
```,
)

#qc(..side(ids, parts, tokens: tokens))

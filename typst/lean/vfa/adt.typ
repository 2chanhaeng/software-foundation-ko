// ADT: 추상 데이터 타입: 이 판의 몫. 본문은 /common/vfa/adt.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/vfa/adt.typ": adt
#show: chapter

#let ids = (
  "ADT": <vfa-ADT>,
  "테이블 ADT": <vfa-ADT--1>,
  "함수로 Table 구현하기": <vfa-ADT--2>,
  "리스트로 Table 구현하기": <vfa-ADT--3>,
  "BST로 Table 구현하기": <vfa-ADT--4>,
  "elements 연산을 갖춘 테이블": <vfa-ADT--5>,
  "ETable의 첫 번째 시도": <vfa-ADT--5-1>,
  "개정한 ETable": <vfa-ADT--5-2>,
  "Coq 모듈 시스템을 이용한 캡슐화 (고급)": <vfa-ADT--6>,
  "모델 기반 명세": <vfa-ADT--7>,
  "ADT 검증 요약": <vfa-ADT--8>,
  "또 다른 ADT: 큐": <vfa-ADT--9>,
  "표현 불변식과 부분집합 타입": <vfa-ADT--10>,
  "예제: 짝수 자연수": <vfa-ADT--10-1>,
  "부분집합 타입 정의하기": <vfa-ADT--10-2>,
  "예제: 벡터": <vfa-ADT--10-3>,
  "부분집합 타입으로 BST 불변식 강제하기": <vfa-ADT--10-4>,
  "SearchTree": <vfa-SearchTree>,
)

#let tokens = (
  "table": (body: [`Table`], batchim: false),
  "rep_ok": (body: [`RepOk`], batchim: false),
  "∀ (t : table), rep_ok t → ...": (body: [`∀ (t : Table), RepOk t → ...`], batchim: false),
  "tree": (body: [`Tree`], batchim: false),
  "list V": (body: [`List V`], batchim: false),
  "Abs": (body: [`abs`], batchim: false),
  "Abs'": (body: [`abs'`], batchim: true),
  "sig": (body: [`Subtype`], batchim: true),
  "ex": (body: [`Exists`], batchim: false),
  "vector X": (body: [`Vector X`], batchim: false),
)

#let parts = (
  // ADT
  "ADT 1": [
Lean에는 ML 계열 언어와 같은 _모듈 시스템_이 없습니다. 이 장에서는 그 대신 Lean의 구조체와 네임스페이스로 ADT의 인터페이스와 구현을 나타내고, `opaque`와 `@[irreducible]`을 써서 ADT 구현의 세부 사항 일부를 감추면서도 ADT의 형식적 명세는 드러내는 법을 공부합니다.
],
  "ADT 2": [
이 장의 구조체와 네임스페이스는 ML 계열의 모듈 시스템이 하는 일을 흉내 낸 것이므로, ML 계열의 모듈 시스템, 특히 OCaml의 모듈 시스템을 미리 알고 있으면 도움이 됩니다. 이를 다루는 자료로는 다음과 같은 것이 있습니다.
],
  // 테이블 ADT
  "테이블 ADT 1": [
아래는 테이블 ADT의 _인터페이스_, 즉 _시그니처_를 선언하는 Lean 구조체 `Table`입니다. 시그니처의 _필드_는 정의와 비슷하지만, 이름이 묶이는 값은 빼고 그 타입만 선언합니다. 값은 이 구조체의 값, 즉 구현을 만드는 쪽이 채워 넣습니다. 타입이 명제인 필드는 _법칙_이라고 부르겠습니다. 법칙은 정리와 비슷하지만 증명이 주어지지 않으며, 구현을 만드는 쪽이 그 증명을 채워 넣어야 합니다. 그래서 `Table` 타입의 값 하나는 곧 법칙을 모두 만족하는 테이블 구현 하나입니다. 첫 필드 `Table`은 테이블 자체의 타입입니다. 필드의 이름은 구조체의 이름과 같아도 괜찮습니다.
],
  "테이블 ADT 2": [
```lean
namespace VFA.ADT

open scoped VFA.Perm
open scoped VFA.SearchTree
open VFA.Maps

-- SearchTree 장의 트리와 그 연산, 정리를 이름만으로 쓸 수 있게 합니다.
-- 이 장에서 다시 정의하는 이름(`insert`, `bound`, `elements` 등)은
-- `SearchTree.bound`처럼 장 이름을 붙여 씁니다.
open VFA.SearchTree (Tree BST lookup emptyTree lookup_empty lookup_insert_eq
  lookup_insert_neq emptyTree_bst insert_bst find mapBound mapOfList)
open VFA.SearchTree.Tree (E T)
```

```lean
abbrev Key : Type := Nat

structure Table where
```
],
  "table": ```lean
  Table : Type
```,
  "테이블 ADT 3": [
키는 자연수입니다. 키의 타입은 이 장의 모든 테이블에서 같으므로 필드로 두지 않고, 구조체 앞에서 `abbrev Key : Type := Nat`으로 정의해 두었습니다.
],
  "key": ```lean
  -- (키의 타입은 구조체 앞에서 정의한 `Key`입니다.)
```,
  "V": ```lean
  V : Type
```,
  "default": ```lean
  default : V
```,
  "empty": ```lean
  empty : Table
```,
  "get": ```lean
  get : Key → Table → V
```,
  "set": ```lean
  set : Key → V → Table → Table
```,
  "테이블 ADT 4": [
다음 세 법칙은 테이블 ADT의 등식 명세입니다.
],
  "get_empty_default": ```lean
  get_empty_default (k : Key) :
    get k empty = default
  get_set_same (k : Key) (v : V) (t : Table) :
    get k (set k v t) = v
  get_set_other (k k' : Key) (v : V) (t : Table) :
    k ≠ k' → get k' (set k v t) = get k' t
```,
  // 함수로 Table 구현하기
  "함수로 Table 구현하기 1": [
`Table`의 _구현_은 `Table` 타입의 값입니다. 값의 타입을 정해 두지 않고 구현하려면, 값의 타입을 인자로 받아 `Table` 타입의 값을 돌려주는 함수를 만들면 됩니다. 더 정확히 말하면, 그런 타입을 기본값과 함께 담고 있는 구조체 값을 인자로 받는 함수입니다. ML 계열의 모듈 시스템에서는 모듈을 받아 모듈을 만드는 이런 것을 _펑터_(functor)라고 부르는데, 이 장에서도 이런 함수를 펑터라고 부르겠습니다.
],
  "함수로 Table 구현하기 2": [
구조체 `ValType`은 `V`라는 이름의 타입이 기본값과 함께 있어야 한다고 말합니다.
],
  "함수로 Table 구현하기 3": ```lean
structure ValType where
  V : Type
  default : V
```,
  "함수로 Table 구현하기 4": [
펑터 `funTable`은 `ValType` 타입의 값 `VT`를 입력으로 받으므로, 그 값에는 반드시 타입 `VT.V`가 들어 있습니다. `funTable`은 출력으로 `Table` 타입의 값을 만들어 냅니다. 출력의 필드를 채울 정의와 정리는 먼저 네임스페이스 `FunTable` 안에서 하나씩 만드는데, 이들은 저마다 `VT`를 인자로 받습니다. 그런 다음 네임스페이스를 닫고, 그것들을 모두 묶어 `Table` 타입의 값 `funTable VT`를 만듭니다. 그 값을 만들 때 Lean은 시그니처가 요구하는 필드가 모두 채워졌는지, 그리고 채운 것들의 타입이 시그니처의 타입과 맞아떨어지는지 검사합니다.
],
  "함수로 Table 구현하기 5": ```lean
-- 펑터 `funTable`이 만들어 낼 정의와 정리는 네임스페이스 `FunTable`에 모읍니다.
-- 펑터의 매개변수 `VT`는 정의마다 인자로 받습니다. 값의 타입과 기본값은
-- `VT.V`와 `VT.default`이고, 키의 타입은 `Key`입니다.
namespace FunTable
```,
  "함수로 Table 구현하기 6": ```lean
abbrev Table (VT : ValType) : Type := Key → VT.V

def empty (VT : ValType) : Table VT :=
  fun _ => VT.default

def get {VT : ValType} (k : Key) (t : Table VT) : VT.V :=
  t k

def set {VT : ValType} (k : Key) (v : VT.V) (t : Table VT) : Table VT :=
  fun k' => if k = k' then v else t k'
```,
  "함수로 Table 구현하기 7": [
구현은 시그니처가 법칙으로 명시한 것들을 정리로 증명해야 합니다.
],
  "get_set_same": ```lean
theorem get_empty_default (VT : ValType) (k : Key) :
    get k (empty VT) = VT.default := by
  unfold get empty
  rfl

theorem get_set_same {VT : ValType} (k : Key) (v : VT.V) (t : Table VT) :
    get k (set k v t) = v := by
  unfold get set
  bdall

theorem get_set_other {VT : ValType} (k k' : Key) (v : VT.V) (t : Table VT) :
    k ≠ k' → get k' (set k v t) = get k' t := by
  intro h
  unfold get set
  bdall

end FunTable

-- 시그니처의 필드마다 `FunTable`에서 정의하거나 증명한 것을 채워 넣습니다.
-- 빠진 필드가 있거나 타입이 맞지 않으면 Lean이 오류를 냅니다.
def funTable (VT : ValType) : Table where
  Table := FunTable.Table VT
  V := VT.V
  default := VT.default
  empty := FunTable.empty VT
  get := FunTable.get
  set := FunTable.set
  get_empty_default := FunTable.get_empty_default VT
  get_set_same := FunTable.get_set_same
  get_set_other := FunTable.get_set_other
```,
  "함수로 Table 구현하기 8": [
예로, 값이 문자열인 테이블을 만들어 봅시다. `ValType` 타입의 값 `stringVal`을 정의하고 펑터 `funTable`을 거기에 적용하면 됩니다. 그렇게 만든 테이블의 연산은 `stringFunTable.get`처럼 점 표기법으로 씁니다.
],
  "ex₁": ```lean
def stringVal : ValType where
  V := String
  default := ""

namespace FunTableExamples

-- 펑터를 `stringVal`에 적용합니다.
def stringFunTable : Table := funTable stringVal

example : stringFunTable.get 0 stringFunTable.empty = "" := by
  rfl

example :
    stringFunTable.get 0 (stringFunTable.set 0 "A" stringFunTable.empty) = "A" := by
  rfl

example :
    stringFunTable.get 1 (stringFunTable.set 0 "A" stringFunTable.empty) = "" := by
  rfl

end FunTableExamples
```,
  "연습문제 NatFunTableExamples": body => exercise(stars: 2, name: "NatFunTableExamples", optional: true, body),
  "함수로 Table 구현하기 9": [
`funTable`을 사용해 키를 값에 대응시키는 테이블을 정의하세요. 이때 값의 타입은 `Nat`이고 기본값은 `0`입니다. `get`과 `set`의 동작을 검사하는 단위 테스트도 작성하세요. 힌트: 테이블에 넣거나 테이블에서 꺼낼 값을 숫자로 쓸 때에는 `(5 : Nat)`처럼 타입을 밝혀 적으세요. 테이블의 필드 `V`가 `Nat`이라는 것은 테이블의 정의를 펼쳐야 알 수 있는데, 숫자 리터럴을 해석할 때 Lean은 그 정의를 펼쳐 보지 않습니다.
],
  "함수로 Table 구현하기 10": ```lean
namespace NatFunTableExamples
--  여기를 채우세요
end NatFunTableExamples
```,
  // 리스트로 Table 구현하기
  "연습문제 lists_table": body => exercise(stars: 3, name: "lists_table", body),
  "get_set_other": ```lean
namespace ListsTable

abbrev Table (VT : ValType) : Type := List (Key × VT.V)

def empty (VT : ValType) : Table VT := []

def get {VT : ValType} (k : Key) (t : Table VT) : VT.V :=
  sorry

def set {VT : ValType} (k : Key) (v : VT.V) (t : Table VT) : Table VT :=
  sorry

theorem get_empty_default (VT : ValType) (k : Key) :
    get k (empty VT) = VT.default := by
  sorry

theorem get_set_same {VT : ValType} (k : Key) (v : VT.V) (t : Table VT) :
    get k (set k v t) = v := by
  sorry

theorem get_set_other {VT : ValType} (k k' : Key) (v : VT.V) (t : Table VT) :
    k ≠ k' → get k' (set k v t) = get k' t := by
  sorry

end ListsTable

def listsTable (VT : ValType) : Table where
  Table := ListsTable.Table VT
  V := VT.V
  default := VT.default
  empty := ListsTable.empty VT
  get := ListsTable.get
  set := ListsTable.set
  get_empty_default := ListsTable.get_empty_default VT
  get_set_same := ListsTable.get_set_same
  get_set_other := ListsTable.get_set_other
```,
  "ex₂": ```lean
namespace StringListsTableExamples

def stringListsTable : Table := listsTable stringVal

example : stringListsTable.get 0 stringListsTable.empty = "" := by
  sorry

example :
    stringListsTable.get 0 (stringListsTable.set 0 "A" stringListsTable.empty) = "A" := by
  sorry

example :
    stringListsTable.get 1 (stringListsTable.set 0 "A" stringListsTable.empty) = "" := by
  sorry

end StringListsTableExamples
```,
  // BST로 Table 구현하기
  "BST로 Table 구현하기 1": ```lean
namespace TreeTable

abbrev Table (VT : ValType) : Type := Tree VT.V

def empty (VT : ValType) : Table VT :=
  @emptyTree VT.V

def get {VT : ValType} (k : Key) (t : Table VT) : VT.V :=
  lookup VT.default k t

def set {VT : ValType} (k : Key) (v : VT.V) (t : Table VT) : Table VT :=
  SearchTree.insert k v t
```,
  "BST로 Table 구현하기 2": ```lean
theorem get_empty_default (VT : ValType) (k : Key) :
    get k (empty VT) = VT.default := by
  apply lookup_empty

theorem get_set_same {VT : ValType} (k : Key) (v : VT.V) (t : Table VT) :
    get k (set k v t) = v := by
  unfold get set
  apply lookup_insert_eq

theorem get_set_other {VT : ValType} (k k' : Key) (v : VT.V) (t : Table VT) :
    k ≠ k' → get k' (set k v t) = get k' t := by
  intro h
  unfold get set
  apply lookup_insert_neq
  assumption

end TreeTable

def treeTable (VT : ValType) : Table where
  Table := TreeTable.Table VT
  V := VT.V
  default := VT.default
  empty := TreeTable.empty VT
  get := TreeTable.get
  set := TreeTable.set
  get_empty_default := TreeTable.get_empty_default VT
  get_set_same := TreeTable.get_set_same
  get_set_other := TreeTable.get_set_other
```,
  // elements 연산을 갖춘 테이블
  // ETable의 첫 번째 시도
  "ETable의 첫 번째 시도 1": ```lean
structure ETableFirstAttempt
```,
  "ETable의 첫 번째 시도 2": [
`extends Table`은 `Table`의 필드를 모두 이 구조체에 포함시킵니다. 이렇게 하면 타이핑을 줄일 수 있을 뿐 아니라, 나중에 `Table`에 새로운 연산이나 타입을 추가하더라도 그것들이 여기에도 자동으로 포함됩니다.
],
  "bound": ```lean
    extends Table where
  bound : Key → Table → Bool
  elements : Table → List (Key × V)
  elements_complete (k : Key) (v : V) (t : Table) :
    bound k t = true →
    get k t = v →
    (k, v) ∈ elements t
  elements_correct (k : Key) (v : V) (t : Table) :
    (k, v) ∈ elements t →
    bound k t = true ∧ get k t = v
```,
  "ETable의 첫 번째 시도 3": ```lean
namespace TreeETableFirstAttempt
```,
  "ETable의 첫 번째 시도 4": [
`TreeTable`의 모든 정의와 정리를 이 네임스페이스에서도 쓸 수 있게 합니다. `export`로 나열한 이름은 `TreeTable.get` 대신 `get`처럼 쓸 수 있고, 바깥에서는 `TreeETableFirstAttempt.get`처럼 이 네임스페이스의 이름으로도 쓸 수 있습니다.
],
  "ETable의 첫 번째 시도 5": ```lean
export TreeTable (Table empty get set get_empty_default get_set_same get_set_other)
```,
  "ETable의 첫 번째 시도 6": [
`export` 덕분에 이제 이 네임스페이스에서는 트리 연산이 모두 "공짜로" 정의되어 있습니다. 예를 들어 `get`은 다음 타입을 가집니다.
],
  "elements": [
```lean
example (VT : ValType) : Key → Table VT → VT.V :=
  get

def bound {VT : ValType} (k : Key) (t : Table VT) : Bool :=
  SearchTree.bound k t

def elements {VT : ValType} (t : Table VT) : List (Key × VT.V) :=
  SearchTree.elements t

theorem elements_complete {VT : ValType} (k : Key) (v : VT.V) (t : Table VT) :
    bound k t = true →
    get k t = v →
    (k, v) ∈ elements t := by
  intro hbound hlookup
  apply SearchTree.elements_complete <;> assumption
```

#code-role("error")[```lean
theorem elements_correct {VT : ValType} (k : Key) (v : VT.V) (t : Table VT) :
    (k, v) ∈ elements t →
    bound k t = true ∧ get k t = v := by
  intro hin
  apply SearchTree.elements_correct <;> assumption
```]

#output(severity: "error", ```
Tactic `assumption` failed

case a
VT : ValType
k : Key
v : VT.V
t : Table VT
hin : (k, v) ∈ elements t
⊢ BST t
```)
],
  "ETable의 첫 번째 시도 7": ```lean
-- `elements_correct`가 없으므로 `ETableFirstAttempt` 값으로 묶을 수 없습니다.
end TreeETableFirstAttempt
```,
  // 개정한 ETable
  "개정한 ETable 1": [
`elements`가 정확하다는 것을 증명하려면 트리가 BST 불변식을 만족한다는 사실을 알아야 합니다. 그래서 시그니처에 함수 `RepOk`를 필드로 선언하고, 이를 `Table` 타입 값에 대한 사전 조건으로 사용합니다. 또한 ADT 연산이 만들어 내는 값이 표현 불변식을 만족한다는 것, 즉 표현 불변식이 사후 조건이라는 것을 진술하는 법칙도 추가합니다. 그리고 `bound`의 명세도 추가합니다.
],
  "rep_ok": ```lean
structure ETable extends Table where
  RepOk : Table → Prop
  bound : Key → Table → Bool
  elements : Table → List (Key × V)
```,
  "empty_ok": ```lean
  empty_ok : RepOk empty
  set_ok (k : Key) (v : V) (t : Table) :
    RepOk t → RepOk (set k v t)
```,
  "bound_empty": ```lean
  bound_empty (k : Key) :
    bound k empty = false
  bound_set_same (k : Key) (v : V) (t : Table) :
    bound k (set k v t) = true
  bound_set_other (k k' : Key) (v : V) (t : Table) :
    k ≠ k' → bound k' (set k v t) = bound k' t
```,
  "elements_complete": [
```lean
  elements_complete (k : Key) (v : V) (t : Table) :
    RepOk t →
    bound k t = true →
    get k t = v →
    (k, v) ∈ elements t
  elements_correct (k : Key) (v : V) (t : Table) :
    RepOk t →
    (k, v) ∈ elements t →
    bound k t = true ∧ get k t = v
```

```lean
namespace TreeETable

export TreeTable (Table empty get set get_empty_default get_set_same get_set_other)

def RepOk {VT : ValType} (t : Table VT) : Prop :=
  BST t

def bound {VT : ValType} (k : Key) (t : Table VT) : Bool :=
  SearchTree.bound k t

def elements {VT : ValType} (t : Table VT) : List (Key × VT.V) :=
  SearchTree.elements t

theorem empty_ok (VT : ValType) : RepOk (empty VT) := by
  apply emptyTree_bst

theorem set_ok {VT : ValType} (k : Key) (v : VT.V) (t : Table VT) :
    RepOk t → RepOk (set k v t) := by
  apply insert_bst

theorem bound_empty (VT : ValType) (k : Key) :
    bound k (empty VT) = false := by
  rfl

theorem bound_set_same {VT : ValType} (k : Key) (v : VT.V) (t : Table VT) :
    bound k (set k v t) = true := by
  unfold bound set
  induction t <;> bdall

theorem bound_set_other {VT : ValType} (k k' : Key) (v : VT.V) (t : Table VT) :
    k ≠ k' → bound k' (set k v t) = bound k' t := by
  intro hneq
  unfold bound set
  induction t <;> bdall

theorem elements_complete {VT : ValType} (k : Key) (v : VT.V) (t : Table VT) :
    RepOk t →
    bound k t = true →
    get k t = v →
    (k, v) ∈ elements t := by
  intro _ hbound hlookup
  apply SearchTree.elements_complete <;> assumption

theorem elements_correct {VT : ValType} (k : Key) (v : VT.V) (t : Table VT) :
    RepOk t →
    (k, v) ∈ elements t →
    bound k t = true ∧ get k t = v := by
  intro hrep hin
  apply SearchTree.elements_correct <;> assumption

end TreeETable

def treeETable (VT : ValType) : ETable where
  -- `Table`에서 온 필드는 `treeTable VT`의 것을 그대로 씁니다.
  toTable := treeTable VT
  RepOk := TreeETable.RepOk
  bound := TreeETable.bound
  elements := TreeETable.elements
  empty_ok := TreeETable.empty_ok VT
  set_ok := TreeETable.set_ok
  bound_empty := TreeETable.bound_empty VT
  bound_set_same := TreeETable.bound_set_same
  bound_set_other := TreeETable.bound_set_other
  elements_complete := TreeETable.elements_complete
  elements_correct := TreeETable.elements_correct
```
],
  "개정한 ETable 2": ```lean
namespace StringTreeETableExample

def stringTreeETable : ETable := treeETable stringVal

example :
    (0, "A") ∈ stringTreeETable.elements
      (stringTreeETable.set 0 "A" (stringTreeETable.set 1 "B" stringTreeETable.empty)) := by
  apply stringTreeETable.elements_complete <;>
    solve_by_elim [stringTreeETable.empty_ok, stringTreeETable.set_ok,
      stringTreeETable.bound_set_same, stringTreeETable.get_set_same]

end StringTreeETableExample
```,
  "개정한 ETable 3": [
== `opaque`와 `irreducible`을 이용한 캡슐화 (고급) <vfa-ADT--6>
],
  "개정한 ETable 4": [
위의 펑터 `treeETable`은 내부 구현의 세부 사항을 드러내는데, 아마 자료 구조 수업에서는 이런 것을 비공개로 두는 편이 낫다고 배웠을 것입니다. 예를 들어 트리의 생성자 `E`와 `T`, 그리고 `get`의 구현이 바깥에 그대로 노출되어 있습니다.
],
  "exposed_trees_ex": ```lean
example :
    StringTreeETableExample.stringTreeETable.get 0 (T E 0 "A" E) = "A" := by
  unfold StringTreeETableExample.stringTreeETable treeETable treeTable
  dsimp only
  unfold TreeTable.get  -- `lookup`이 보입니다
  rfl
```,
  "개정한 ETable 5": [
여러 언어와 마찬가지로 Lean에서도 이런 세부 사항을 _캡슐화_할 수 있습니다. 즉, 바깥에서는 보이지 않게 만들 수 있습니다. 가장 간단한 방법은 `def` 대신 `opaque`로 선언하는 것입니다. 아래 선언은 `treeETable`과 같은 값을 `opaque`로 선언한 것일 뿐입니다.
],
  "개정한 ETable 6": [
`opaque`로 선언한 상수는 _불투명합니다_. 즉, 바깥의 코드는 그 타입에 드러난 것만 사용할 수 있고, Lean은 그 상수를 결코 값으로 펼치지 않습니다. 반면 `def`로 선언한 상수는 _투명합니다_. 즉, 상수의 값은 선언한 타입을 따라야 하지만 그 값의 모든 것이 여전히 드러납니다.
],
  "set_ok": ```lean
-- 구현은 `treeETable`과 같고, `def` 대신 `opaque`로 선언한 것만 다릅니다.
opaque treeETableFullyEncapsulated (VT : ValType) : ETable :=
  treeETable VT
```,
  "개정한 ETable 7": [
안타깝게도 이제는 테이블이 지나치게 캡슐화되어 쓸모가 없어졌습니다.
],
  "개정한 ETable 8": [
```lean
namespace OverlyEncapsulatedExample

def stringTreeETableFullyEncapsulated : ETable :=
  treeETableFullyEncapsulated stringVal
```

#code-role("error")[```lean
-- `""`가 `V` 타입을 가지지 않는다는 오류와 함께 실패합니다.
example :
    stringTreeETableFullyEncapsulated.get 0
      stringTreeETableFullyEncapsulated.empty = "" := by
  rfl
```]

#output(severity: "error", ```
Type mismatch
  ""
has type
  String
but is expected to have type
  stringTreeETableFullyEncapsulated.V
```)

```lean
end OverlyEncapsulatedExample
```
],
  "개정한 ETable 9": [
문제는 이제 테이블이 내부 구현뿐 아니라 값의 타입 `V`까지 감춘다는 것입니다. 이 테이블은 `stringVal`로 만들었고, `stringVal`은 그 타입을 `String`으로 정의합니다. 그런데 `opaque`는 값 전체를 감추므로, 바깥에서는 그 테이블이 `ETable` 타입을 가진다는 것만 알 수 있고, `ETable`은 `V`가 `Type`이라는 것 외에는 아무것도 드러내지 않습니다. 다음 명령의 출력에서 `treeETableFullyEncapsulated`가 값 없이 타입만 출력된다는 점에 유의하세요. 이는 (바깥에서는) 그 값에 대해, 따라서 `V`의 구현에 대해서도 아무것도 알 수 없다는 뜻입니다.
],
  "개정한 ETable 10": [
```lean
#print treeETableFullyEncapsulated
```

#output(severity: "information", ```
opaque VFA.ADT.treeETableFullyEncapsulated : ValType → ETable
```)
],
  "개정한 ETable 11": [
구현의 세부 사항 가운데 일부만 골라서 노출해야 합니다. 방금 `V`는 노출되어야 한다는 것을 보았습니다. 그와 함께 `default`도 노출하고 싶을 것입니다. OCaml이나 Coq의 모듈 시스템에서는 이를 _공유 제약_(sharing constraint)으로 해냅니다. 공유 제약은 모듈 타입의 몇몇 구성 요소가 특정한 정의와 같다고 밝혀 두는 기능입니다. Lean에는 이런 기능이 없지만 비슷한 효과를 낼 수는 있습니다. 구조체 값은 `def`로 투명하게 정의하되, 감추고 싶은 구성 요소만 따로 상수로 정의해서 `@[irreducible]` 속성을 붙이는 것입니다. Lean은 두 항이 정의상 같은지 검사할 때 `irreducible` 상수를 펼치지 않으므로, 그런 상수는 바깥에서 불투명한 것처럼 동작합니다. 반면 값에 직접 적어 넣은 구성 요소는 그대로 드러납니다. 다만 이 봉인은 모듈 시스템의 봉인만큼 엄격하지는 않습니다. `unfold`로 명시적으로 펼치면 `irreducible` 상수의 정의도 볼 수 있기 때문입니다. 아래의 작은 예에서 `simpleStringTable1`은 값 전체를 감추고, `simpleStringTable2`는 `V`만, `simpleStringTable3`은 `V`와 `default`를 드러냅니다.
],
  "개정한 ETable 12": [
```lean
structure SimpleTable where
  Key : Type
  V : Type
  default : V
  Table : Type
  -- 간단한 예를 위해 나머지는 모두 생략합니다.

-- 값 전체를 감춥니다.
opaque simpleStringTable1 : SimpleTable :=
  { Key := Nat, V := String, default := "", Table := Tree String }
```

#code-role("error")[```lean
-- `V`는 추상적입니다.
example : simpleStringTable1.V = String := by
  rfl
```]

#output(severity: "error", ```
Tactic `rfl` failed: The left-hand side
  simpleStringTable1.V
is not definitionally equal to the right-hand side
  String

⊢ simpleStringTable1.V = String
```)

```lean
-- `V`만 드러내고 나머지는 감춥니다.
namespace SimpleStringTable2
@[irreducible] def Key : Type := Nat
@[irreducible] def default : String := ""
@[irreducible] def Table : Type := Tree String
end SimpleStringTable2

def simpleStringTable2 : SimpleTable where
  Key := SimpleStringTable2.Key
  V := String
  default := SimpleStringTable2.default
  Table := SimpleStringTable2.Table

-- `V`는 드러나지만 `default`는 추상적입니다.
example : simpleStringTable2.V = String := by
  rfl
```

#code-role("error")[```lean
example : simpleStringTable2.default = "" := by
  rfl
```]

#output(severity: "error", ```
Tactic `rfl` failed: The left-hand side
  simpleStringTable2.default
is not definitionally equal to the right-hand side
  ""

⊢ simpleStringTable2.default = ""
```)

```lean
-- `V`와 `default`를 드러내고 나머지는 감춥니다.
namespace SimpleStringTable3
@[irreducible] def Key : Type := Nat
@[irreducible] def Table : Type := Tree String
end SimpleStringTable3

def simpleStringTable3 : SimpleTable where
  Key := SimpleStringTable3.Key
  V := String
  default := ""
  Table := SimpleStringTable3.Table

-- `V`와 `default`가 모두 드러납니다.
example : simpleStringTable3.V = String := by
  rfl

example : simpleStringTable3.default = "" := by
  rfl
```
],
  "개정한 ETable 13": [
같은 방법으로, 트리 기반 테이블 구현에서 `V`와 `default`만 노출해 봅시다. 감출 구성 요소는 앞에서 만든 `TreeETable`의 정의를 그대로 가져다 쓰되, 새 이름의 상수로 다시 정의합니다. `TreeETable`의 정의 자체를 봉인하면 앞에서 만든 투명한 `treeETable`까지 봉인되기 때문입니다. 법칙 필드는 `TreeETable`의 정리로 채웁니다. 새 상수들이 아직 투명할 때 값을 만들어야 그 정리들의 타입이 맞으므로, 상수들은 값을 만든 다음에 `attribute [irreducible]`로 봉인합니다.
],
  "bound_set_same": [
```lean
-- 감출 정의들을 `TreeETable`의 것과 별개의 상수로 둡니다.
namespace TreeETableEncapsulated

def Table (VT : ValType) : Type := TreeETable.Table VT

def empty (VT : ValType) : Table VT := TreeETable.empty VT

def get {VT : ValType} (k : Key) (t : Table VT) : VT.V := TreeETable.get k t

def set {VT : ValType} (k : Key) (v : VT.V) (t : Table VT) : Table VT :=
  TreeETable.set k v t

def RepOk {VT : ValType} (t : Table VT) : Prop := TreeETable.RepOk t

def bound {VT : ValType} (k : Key) (t : Table VT) : Bool := TreeETable.bound k t

def elements {VT : ValType} (t : Table VT) : List (Key × VT.V) :=
  TreeETable.elements t

end TreeETableEncapsulated

-- 법칙의 증명은 `TreeETable`의 정리를 그대로 씁니다.
def treeETableEncapsulated (VT : ValType) : ETable where
  Table := TreeETableEncapsulated.Table VT
  V := VT.V
  default := VT.default
  empty := TreeETableEncapsulated.empty VT
  get := TreeETableEncapsulated.get
  set := TreeETableEncapsulated.set
  get_empty_default := TreeETable.get_empty_default VT
  get_set_same := TreeETable.get_set_same
  get_set_other := TreeETable.get_set_other
  RepOk := TreeETableEncapsulated.RepOk
  bound := TreeETableEncapsulated.bound
  elements := TreeETableEncapsulated.elements
  empty_ok := TreeETable.empty_ok VT
  set_ok := TreeETable.set_ok
  bound_empty := TreeETable.bound_empty VT
  bound_set_same := TreeETable.bound_set_same
  bound_set_other := TreeETable.bound_set_other
  elements_complete := TreeETable.elements_complete
  elements_correct := TreeETable.elements_correct

-- 이제 `V`와 `default`를 뺀 나머지를 봉인합니다.
attribute [irreducible] TreeETableEncapsulated.Table TreeETableEncapsulated.empty
  TreeETableEncapsulated.get TreeETableEncapsulated.set TreeETableEncapsulated.RepOk
  TreeETableEncapsulated.bound TreeETableEncapsulated.elements
```

```lean
namespace NicelyEncapsulatedExample

def stringTreeETableEncapsulated : ETable :=
  treeETableEncapsulated stringVal

example :
    stringTreeETableEncapsulated.get 0 stringTreeETableEncapsulated.empty = "" := by
  -- `get`이 봉인되어 있으므로 바로 단순화할 수는 없습니다.
  fail_if_success rfl
  -- 하지만 시그니처에 드러난 명세는 사용할 수 있습니다.
  apply stringTreeETableEncapsulated.get_empty_default
```

#code-role("error")[```lean
-- 표현 타입이 봉인되어 있으므로 이제 `T`와 `E`로 트리를 지어낼 수 없습니다.
example : stringTreeETableEncapsulated.get 0 (T E 0 "A" E) = "A" := by
  rfl
```]

#output(severity: "error", ```
Application type mismatch: The argument
  T E 0 "A" E
has type
  Tree String
but is expected to have type
  stringTreeETableEncapsulated.Table
in the application
  stringTreeETableEncapsulated.get 0 (T E 0 "A" E)
```)

```lean
end NicelyEncapsulatedExample
```
],
  "연습문제 elements_spec": body => exercise(stars: 4, name: "elements_spec", level: "advanced", optional: true, body),
  // 모델 기반 명세
  "모델 기반 명세 1": [
먼저 곧 작성할 테이블 명세에서 더 명확하게 보이도록 기존 맵 연산들을 다시 정의합니다. `bound`의 명세에는 #link(<vfa-SearchTree>)[SearchTree]에서 정의한 맵 연산 `mapBound`를 씁니다.
],
  "map_update": ```lean
def mapUpdate {V : Type} (k : Key) (v : V) (m : PartialMap V) : PartialMap V :=
  PartialMap.update m k v

def mapFind {V : Type} (d : V) (k : Key) (m : PartialMap V) : V :=
  find d k m

def emptyMap {V : Type} : PartialMap V :=
  PartialMap.empty
```,
  "Abs": ```lean
structure ETableAbs where
  Table : Type
  V : Type
  default : V

  empty : Table
  get : Key → Table → V
  set : Key → V → Table → Table
  bound : Key → Table → Bool
  elements : Table → List (Key × V)

  abs : Table → PartialMap V
  RepOk : Table → Prop

  empty_ok :
    RepOk empty
  set_ok (k : Key) (v : V) (t : Table) :
    RepOk t → RepOk (set k v t)
  empty_relate :
    abs empty = emptyMap
  bound_relate (t : Table) (k : Key) :
    RepOk t →
    mapBound k (abs t) = bound k t
  lookup_relate (t : Table) (k : Key) :
    RepOk t →
    mapFind default k (abs t) = get k t
  insert_relate (t : Table) (k : Key) (v : V) :
    RepOk t →
    mapUpdate k v (abs t) = abs (set k v t)
  elements_relate (t : Table) :
    RepOk t →
    abs t = mapOfList (elements t)
```,
  "연습문제 list_etable_abs": body => exercise(stars: 4, name: "list_etable_abs", body),
  "empty_relate": ```lean
namespace ListETableAbs

abbrev Table (VT : ValType) : Type := List (Key × VT.V)

def empty (VT : ValType) : Table VT :=
  sorry

def get {VT : ValType} (k : Key) (t : Table VT) : VT.V :=
  sorry

def set {VT : ValType} (k : Key) (v : VT.V) (t : Table VT) : Table VT :=
  sorry

def bound {VT : ValType} (k : Key) (t : Table VT) : Bool :=
  sorry

def elements {VT : ValType} (t : Table VT) : List (Key × VT.V) :=
  sorry

def abs {VT : ValType} (t : Table VT) : PartialMap VT.V :=
  sorry

def RepOk {VT : ValType} (t : Table VT) : Prop :=
  sorry

theorem empty_ok (VT : ValType) : RepOk (empty VT) := by
  sorry

theorem set_ok {VT : ValType} (k : Key) (v : VT.V) (t : Table VT) :
    RepOk t → RepOk (set k v t) := by
  sorry

theorem empty_relate (VT : ValType) :
    abs (empty VT) = emptyMap := by
  sorry

theorem bound_relate {VT : ValType} (t : Table VT) (k : Key) :
    RepOk t →
    mapBound k (abs t) = bound k t := by
  sorry

theorem lookup_relate {VT : ValType} (t : Table VT) (k : Key) :
    RepOk t →
    mapFind VT.default k (abs t) = get k t := by
  sorry

theorem insert_relate {VT : ValType} (t : Table VT) (k : Key) (v : VT.V) :
    RepOk t →
    mapUpdate k v (abs t) = abs (set k v t) := by
  sorry

theorem elements_relate {VT : ValType} (t : Table VT) :
    RepOk t →
    abs t = mapOfList (elements t) := by
  sorry

end ListETableAbs

def listETableAbs (VT : ValType) : ETableAbs where
  Table := ListETableAbs.Table VT
  V := VT.V
  default := VT.default
  empty := ListETableAbs.empty VT
  get := ListETableAbs.get
  set := ListETableAbs.set
  bound := ListETableAbs.bound
  elements := ListETableAbs.elements
  abs := ListETableAbs.abs
  RepOk := ListETableAbs.RepOk
  empty_ok := ListETableAbs.empty_ok VT
  set_ok := ListETableAbs.set_ok
  empty_relate := ListETableAbs.empty_relate VT
  bound_relate := ListETableAbs.bound_relate
  lookup_relate := ListETableAbs.lookup_relate
  insert_relate := ListETableAbs.insert_relate
  elements_relate := ListETableAbs.elements_relate

-- 펑터를 인스턴스화해 봅니다.
def stringListETableAbs : ETableAbs := listETableAbs stringVal
```,
  "연습문제 TreeTableModel": body => exercise(stars: 3, name: "TreeTableModel", optional: true, manual: true, body),
  "모델 기반 명세 2": [
#link(<vfa-SearchTree>)[SearchTree]의 추상화 함수 `abs`를 사용해 `ETableAbs`의 구현을 작성하세요. `relate` 법칙들의 증명은 모두 그 장에서 연습문제로 이미 증명한 보조정리를 간단히 적용하는 것으로 끝나야 합니다.
],
  "manual_grade_for_TreeTableModel": none,
  "연습문제 TreeTableModel'": body => exercise(stars: 2, name: "TreeTableModel'", level: "advanced", optional: true, body),
  // ADT 검증 요약
  // 또 다른 ADT: 큐
  "queue": ```lean
structure Queue where
  V : Type
  Queue : Type
  empty : Queue
  isEmpty : Queue → Bool
  enq : Queue → V → Queue
  deq : Queue → Queue
  peek : V → Queue → V
  isEmpty_empty : isEmpty empty = true
  isEmpty_nonempty (q : Queue) (v : V) : isEmpty (enq q v) = false
  peek_empty (d : V) : peek d empty = d
  peek_nonempty (d : V) (q : Queue) (v : V) : peek d (enq q v) = peek v q
  deq_empty : deq empty = empty
  deq_nonempty (q : Queue) (v : V) :
    deq (enq q v) = if isEmpty q then q else enq (deq q) v
```,
  "연습문제 list_queue": body => exercise(stars: 3, name: "list_queue", body),
  "is_empty": ```lean
namespace ListQueue

abbrev V : Type := Nat  -- 간단하게 하기 위해
abbrev Queue : Type := List V

def empty : Queue :=
  sorry

def isEmpty (q : Queue) : Bool :=
  sorry

def enq (q : Queue) (v : V) : Queue :=
  sorry

def deq (q : Queue) : Queue :=
  sorry

def peek (default : V) (q : Queue) : V :=
  sorry

theorem isEmpty_empty : isEmpty empty = true := by
  sorry

theorem isEmpty_nonempty (q : Queue) (v : V) :
    isEmpty (enq q v) = false := by
  sorry

theorem peek_empty (d : V) :
    peek d empty = d := by
  sorry

theorem peek_nonempty (d : V) (q : Queue) (v : V) :
    peek d (enq q v) = peek v q := by
  sorry

theorem deq_empty :
    deq empty = empty := by
  sorry

theorem deq_nonempty (q : Queue) (v : V) :
    deq (enq q v) = if isEmpty q then q else enq (deq q) v := by
  sorry

end ListQueue

def listQueue : Queue where
  V := ListQueue.V
  Queue := ListQueue.Queue
  empty := ListQueue.empty
  isEmpty := ListQueue.isEmpty
  enq := ListQueue.enq
  deq := ListQueue.deq
  peek := ListQueue.peek
  isEmpty_empty := ListQueue.isEmpty_empty
  isEmpty_nonempty := ListQueue.isEmpty_nonempty
  peek_empty := ListQueue.peek_empty
  peek_nonempty := ListQueue.peek_nonempty
  deq_empty := ListQueue.deq_empty
  deq_nonempty := ListQueue.deq_nonempty
```,
  "enq": ```lean
structure QueueAbs where
  V : Type
  Queue : Type
  empty : Queue
  isEmpty : Queue → Bool
  enq : Queue → V → Queue
  deq : Queue → Queue
  peek : V → Queue → V
  abs : Queue → List V
  empty_relate : abs empty = []
  enq_relate (q : Queue) (v : V) : abs (enq q v) = abs q ++ [v]
  peek_relate (d : V) (q : Queue) : peek d q = (abs q).headD d
  deq_relate (q : Queue) : abs (deq q) = (abs q).tail
```,
  "연습문제 two_list_queue": body => exercise(stars: 3, name: "two_list_queue", body),
  "deq": ```lean
namespace TwoListQueueAbs

abbrev V : Type := Nat  -- 간단하게 하기 위해

abbrev Queue : Type := List V × List V

-- `(f, b)`는 앞쪽 리스트가 `f`이고 뒤쪽 리스트가
-- `b`인 큐를 나타냅니다. 뒤쪽 리스트는 역순으로 저장됩니다.
def abs (q : Queue) : List V :=
  match q with
  | (f, b) => f ++ b.reverse

def empty : Queue :=
  ([], [])

def isEmpty (q : Queue) : Bool :=
  match q with
  | ([], []) => true
  | _ => false

def enq (q : Queue) (v : V) : Queue :=
  match q with
  | (f, b) => (f, v :: b)

def deq (q : Queue) : Queue :=
  match q with
  | ([], []) => ([], [])
  | ([], b) =>
    match b.reverse with
    | [] => ([], [])
    | _ :: f => (f, [])
  | (_ :: f, b) => (f, b)

def peek (d : V) (q : Queue) : V :=
  match q with
  | ([], []) => d
  | ([], b) =>
    match b.reverse with
    | [] => d
    | v :: _ => v
  | (v :: _, _) => v

theorem empty_relate : abs empty = [] := by
  sorry

theorem enq_relate (q : Queue) (v : V) :
    abs (enq q v) = abs q ++ [v] := by
  sorry

theorem peek_relate (d : V) (q : Queue) :
    peek d q = (abs q).headD d := by
  sorry

theorem deq_relate (q : Queue) :
    abs (deq q) = (abs q).tail := by
  sorry

end TwoListQueueAbs

def twoListQueueAbs : QueueAbs where
  V := TwoListQueueAbs.V
  Queue := TwoListQueueAbs.Queue
  empty := TwoListQueueAbs.empty
  isEmpty := TwoListQueueAbs.isEmpty
  enq := TwoListQueueAbs.enq
  deq := TwoListQueueAbs.deq
  peek := TwoListQueueAbs.peek
  abs := TwoListQueueAbs.abs
  empty_relate := TwoListQueueAbs.empty_relate
  enq_relate := TwoListQueueAbs.enq_relate
  peek_relate := TwoListQueueAbs.peek_relate
  deq_relate := TwoListQueueAbs.deq_relate
```,
  // 표현 불변식과 부분집합 타입
  "표현 불변식과 부분집합 타입 1": [
Lean에서는 어떤 타입의 값이 명제를 만족해야 한다는 요구 사항을 직접 표현할 수 있습니다. 타입
],
  "표현 불변식과 부분집합 타입 2": code-role("display")[```lean
{x : A // P}
```],
  "표현 불변식과 부분집합 타입 3": [
는 성질 `P`를 만족하는, 타입 `A`의 모든 값 `x`의 타입이며, `fun x => P`는 `A → Prop` 타입을 가집니다. 이 표기법은 일부러 수학에서 쓰는 조건 제시법(set-builder notation)을 떠올리게 만든 것입니다. 수학처럼 세로 막대(`|`)를 쓰지 않고 `//`를 쓰는 것은, 세로 막대를 쓴 `{x : A | P}`가 Mathlib 같은 라이브러리에서 집합을 나타내는 표기법으로 쓰이기 때문입니다. 이런 타입을 _부분집합 타입_이라고 합니다.
],
  // 예제: 짝수 자연수
  "예제: 짝수 자연수 1": [
Lean의 코어 라이브러리에는 짝수라는 성질이 정의되어 있지 않으므로, 먼저 성질 `Even`을 직접 정의합니다. 그러면 그것을 사용해 짝수 자연수의 부분집합 타입을 정의할 수 있습니다.
],
  "even_nat": ```lean
def Even (n : Nat) : Prop := ∃ m, n = 2 * m

def EvenNat : Type := {x : Nat // Even x}
```,
  "예제: 짝수 자연수 2": [
하지만 `2`가 `EvenNat`이라고 말하려고 하면 Lean은 그 정의를 거부합니다.
],
  "예제: 짝수 자연수 3": [
#code-role("error")[```lean
def two : EvenNat := 2
```]

#output(severity: "error", ```
failed to synthesize instance of type class
  OfNat EvenNat 2
numerals are polymorphic in Lean, but the numeral `2` cannot be used in a context where the expected type is
  EvenNat
due to the absence of the instance above

Hint: Type class instance resolution failures can be inspected with the `set_option trace.Meta.synthInstance true` command.
```)
],
  "예제: 짝수 자연수 4": [
Lean은 숫자 `2`를 `EvenNat` 타입의 값으로 읽을 방법이 없다고 불평합니다. 문제는 `2`가 `Nat`이기는 하지만 아직 `Even 2`를 증명하지 않았다는 점입니다. 증명은 쉽습니다.
],
  "Even2": ```lean
theorem even_two : Even 2 := by
  exists 1
```,
  "예제: 짝수 자연수 5": [
이제 그 증명을 제공해서 `two`가 `EvenNat`이라는 것을 Lean에게 납득시킬 수 있습니다. 그러려면 생성자 `Subtype.mk`를 사용합니다. 이 생성자는 값 `x : α`와, 그 값이 성질 `p`를 만족한다는 증명을 받아서 부분집합 타입의 값을 만듭니다. `Subtype.mk 2 even_two` 대신 익명 생성자 표기법으로 `⟨2, even_two⟩`라고 써도 됩니다.
],
  "two": ```lean
example : ∀ {α : Type} {p : α → Prop} (x : α), p x → {x : α // p x} := by
  exact Subtype.mk

def two : EvenNat := Subtype.mk 2 even_two
```,
  "예제: 짝수 자연수 6": [
`two`를 만드는 또 다른 방법은 `by`로 택틱 모드에 들어가서 택틱을 사용하는 것입니다. 이 방법은 #xlink(<lf-ProofObjects>)[ProofObjects]에서 잠깐 보았습니다.
],
  "two'": ```lean
def two' : EvenNat := by
  apply Subtype.mk 2
  exists 1
```,
  "예제: 짝수 자연수 7": [
`EvenNat` 타입의 값은 `Nat`과, 그 `Nat`이 짝수라는 증명을 함께 담은 "꾸러미"와 같습니다. 꾸러미에서 이 구성 요소들을 꺼내려면 사영 `Subtype.val`과 `Subtype.property`를 사용해야 합니다. `two.val`과 `two.property`처럼 점 표기법으로 써도 됩니다.
],
  "plus_two": [
#code-role("error")[```lean
example : 1 + two = 3 := by
  rfl
```]

#output(severity: "error", ```
failed to synthesize instance of type class
  HAdd Nat EvenNat EvenNat

Hint: Type class instance resolution failures can be inspected with the `set_option trace.Meta.synthInstance true` command.
```)

```lean
example : ∀ {α : Type} {p : α → Prop}, {x : α // p x} → α := by
  exact Subtype.val

example : 1 + two.val = 3 := by
  rfl

example : ∀ {α : Type} {p : α → Prop} (e : {x : α // p x}), p e.val := by
  exact Subtype.property

example : Even 2 := by
  exact two.property
```
],
  // 부분집합 타입 정의하기
  "부분집합 타입 정의하기 1": [
Lean에서 지금까지 본 거의 모든 것과 마찬가지로, 부분집합 타입도 언어에 내장된 것이 아니라 실제로는 코어 라이브러리에서 정의됩니다. 코어 라이브러리는 이를 필드 `val`과 `property`를 가진 구조체 `Subtype`으로 정의합니다. 아래에서는 네임스페이스 `SigSandbox` 안에서 같은 타입을 귀납 타입으로 다시 정의해 봅니다.
],
  "부분집합 타입 정의하기 2": ```lean
namespace SigSandbox
```,
  "sig": ```lean
inductive Subtype {α : Type} (p : α → Prop) : Type where
  | mk (val : α) : p val → Subtype p

-- 코어 라이브러리에서 `{x : α // p}`는 `Subtype (fun (x : α) => p)`를 나타내는
-- 표기법입니다.
```,
  "부분집합 타입 정의하기 3": [
Lean은 이 타입을 `Subtype`이라고 부르지만, 부분집합 타입은 타입 이론에서 _시그마 타입_, 다른 이름으로 _의존 합_(dependent sum)이라고 알려진 것과 비슷합니다. Lean에도 시그마 타입이 `Sigma`라는 이름으로 따로 있습니다.
],
  "ex": ```lean
inductive Exists {α : Type} (p : α → Prop) : Prop where
  | intro (w : α) : p w → Exists p
```,
  "proj1_sig": [
```lean
def Subtype.val {α : Type} {p : α → Prop} (e : Subtype p) : α :=
  match e with
  | .mk x _ => x

theorem Subtype.property {α : Type} {p : α → Prop} (e : Subtype p) :
    p e.val := by
  match e with
  | .mk _ h => exact h
```

#code-role("error", expect: "can only eliminate into `Prop`")[```lean
def Exists.val {α : Type} {p : α → Prop} (e : Exists p) : α :=
  match e with
  | .intro x _ => x
```]

```lean
end SigSandbox
```
],
  // 예제: 벡터
  "vector": ```lean
def Vector (X : Type) : Type :=
  {p : List X × Nat // p.1.length = p.2}
```,
  "연습문제 a_vector": body => exercise(stars: 1, name: "aVector", body),
  "a_vector": ```lean
def aVector : Vector Nat := by
  sorry
```,
  "연습문제 vector_cons_correct": body => exercise(stars: 2, name: "vectorCons_correct", body),
  "예제: 벡터 1": [
벡터에 대한 cons 연산을 정의하세요. 택틱으로 정의해도 괜찮습니다. 택틱으로 만들었더라도 `def`로 선언한 정의는 그 내용이 드러나므로, 나중에 이 연산의 정확성을 증명할 때 펼쳐 볼 수 있습니다.
],
  "vector_cons": ```lean
def vectorCons {X : Type} (x : X) (v : Vector X) : Vector X := by
  sorry
```,
  "list_of_vector": ```lean
def listOfVector {X : Type} (v : Vector X) : List X :=
  v.val.1

theorem vectorCons_correct {X : Type} (x : X) (v : Vector X) :
    listOfVector (vectorCons x v) = x :: listOfVector v := by
  sorry
```,
  "연습문제 vector_app_correct": body => exercise(stars: 2, name: "vectorApp_correct", body),
  "vector_app": ```lean
def vectorApp {X : Type} (v₁ v₂ : Vector X) : Vector X := by
  sorry
```,
  "vector_app_correct": ```lean
theorem vectorApp_correct {X : Type} (v₁ v₂ : Vector X) :
    listOfVector (vectorApp v₁ v₂) =
    listOfVector v₁ ++ listOfVector v₂ := by
  sorry
```,
  // 부분집합 타입으로 BST 불변식 강제하기
  "부분집합 타입으로 BST 불변식 강제하기 1": ```lean
structure ETableSubset extends Table where
```,
  "bound_set_other": [
```lean
  bound : Key → Table → Bool
  elements : Table → List (Key × V)

  bound_empty (k : Key) :
    bound k empty = false
  bound_set_same (k : Key) (v : V) (t : Table) :
    bound k (set k v t) = true
  bound_set_other (k k' : Key) (v : V) (t : Table) :
    k ≠ k' → bound k' (set k v t) = bound k' t

  elements_complete (k : Key) (v : V) (t : Table) :
    bound k t = true →
    get k t = v →
    (k, v) ∈ elements t
  elements_correct (k : Key) (v : V) (t : Table) :
    (k, v) ∈ elements t →
    bound k t = true ∧ get k t = v
```

```lean
namespace TreeETableSubset
```
],
  "부분집합 타입으로 BST 불변식 강제하기 2": ```lean
abbrev Table (VT : ValType) : Type := {t : Tree VT.V // BST t}
```,
  "부분집합 타입으로 BST 불변식 강제하기 3": ```lean
def empty (VT : ValType) : Table VT := by
  apply Subtype.mk emptyTree
  apply emptyTree_bst
```,
  "부분집합 타입으로 BST 불변식 강제하기 4": ```lean
def get {VT : ValType} (k : Key) (t : Table VT) : VT.V :=
  lookup VT.default k t.val

def set {VT : ValType} (k : Key) (v : VT.V) (t : Table VT) : Table VT := by
  rcases t with ⟨t, ht⟩
  apply Subtype.mk (SearchTree.insert k v t)
  apply insert_bst
  assumption

def bound {VT : ValType} (k : Key) (t : Table VT) : Bool :=
  SearchTree.bound k t.val

def elements {VT : ValType} (t : Table VT) : List (Key × VT.V) :=
  SearchTree.elements t.val

theorem get_empty_default (VT : ValType) (k : Key) :
    get k (empty VT) = VT.default := by
  apply lookup_empty
```,
  "elements_correct": ```lean
theorem get_set_same {VT : ValType} (k : Key) (v : VT.V) (t : Table VT) :
    get k (set k v t) = v := by
  unfold get set
  rcases t with ⟨t, hbst⟩
  apply lookup_insert_eq

theorem get_set_other {VT : ValType} (k k' : Key) (v : VT.V) (t : Table VT) :
    k ≠ k' → get k' (set k v t) = get k' t := by
  intro h
  unfold get set
  rcases t with ⟨t, hbst⟩
  apply lookup_insert_neq
  assumption

theorem bound_empty (VT : ValType) (k : Key) :
    bound k (empty VT) = false := by
  rfl

theorem bound_set_same {VT : ValType} (k : Key) (v : VT.V) (t : Table VT) :
    bound k (set k v t) = true := by
  unfold bound set
  rcases t with ⟨t, hbst⟩
  dsimp only at *
  induction t <;> inv hbst <;> bdall

theorem bound_set_other {VT : ValType} (k k' : Key) (v : VT.V) (t : Table VT) :
    k ≠ k' → bound k' (set k v t) = bound k' t := by
  intro hneq
  unfold bound set
  rcases t with ⟨t, hbst⟩
  dsimp only at *
  induction t <;> inv hbst <;> bdall

theorem elements_complete {VT : ValType} (k : Key) (v : VT.V) (t : Table VT) :
    bound k t = true →
    get k t = v →
    (k, v) ∈ elements t := by
  intro hbound hlookup
  apply SearchTree.elements_complete (d := VT.default) <;> assumption

theorem elements_correct {VT : ValType} (k : Key) (v : VT.V) (t : Table VT) :
    (k, v) ∈ elements t →
    bound k t = true ∧ get k t = v := by
  intro hin
  apply SearchTree.elements_correct <;> try assumption
  rcases t with ⟨t, hbst⟩
  assumption

end TreeETableSubset

def treeETableSubset (VT : ValType) : ETableSubset where
  Table := TreeETableSubset.Table VT
  V := VT.V
  default := VT.default
  empty := TreeETableSubset.empty VT
  get := TreeETableSubset.get
  set := TreeETableSubset.set
  get_empty_default := TreeETableSubset.get_empty_default VT
  get_set_same := TreeETableSubset.get_set_same
  get_set_other := TreeETableSubset.get_set_other
  bound := TreeETableSubset.bound
  elements := TreeETableSubset.elements
  bound_empty := TreeETableSubset.bound_empty VT
  bound_set_same := TreeETableSubset.bound_set_same
  bound_set_other := TreeETableSubset.bound_set_other
  elements_complete := TreeETableSubset.elements_complete
  elements_correct := TreeETableSubset.elements_correct
```,
  "연습문제 ListsETable": body => exercise(stars: 4, name: "ListsETable", level: "advanced", manual: true, body),
  "manual_grade_for_ListsETable": none,
  "부분집합 타입으로 BST 불변식 강제하기 5": ```lean
end VFA.ADT
```,
)

#adt(..side(ids, parts, tokens: tokens))

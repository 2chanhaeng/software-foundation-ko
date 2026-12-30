// Extract: Coq 프로그램을 OCaml에서 실행하기: 이 판의 몫. 본문은 /common/vfa/extract.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/vfa/extract.typ": extract
#show: chapter

#let ids = (
  "Extract": <vfa-Extract>,
  "추출": <vfa-Extract--1>,
  "int로의 가벼운 추출": <vfa-Extract--2>,
  "추출된 삽입 정렬": <vfa-Extract--3>,
  "추출된 이진 탐색 트리": <vfa-Extract--4>,
  "성능 테스트": <vfa-Extract--5>,
  "Perm": <vfa-Perm>,
)

#let tokens = (
  "int": (body: [`Int64`], batchim: false),
  "Z": (body: [`Int`], batchim: false),
  "장 제목": (body: [Extract: 증명한 프로그램을 효율적으로 실행하기], batchim: false),
)

#let parts = (
  // Extract
  "Extract 1": [
Rocq에서는 _추출(extraction)_ 기능을 써서, Rocq 안에서 작성하고 정확성에 관한 성질을 증명한 함수형 프로그램을 OCaml 프로그램으로 번역한 다음, 최적화 OCaml 컴파일러로 컴파일합니다. Lean에서는 이런 번역 단계가 필요하지 않습니다. Lean은 정리를 증명하는 도구이면서 그 자체로 프로그래밍 언어이기도 해서, 우리가 작성한 정의를 Lean 컴파일러가 곧바로 C 코드로, 다시 기계어로 컴파일하기 때문입니다. 그래서 이 장에서 따질 것은 프로그램을 어떻게 옮기느냐가 아니라, 효율적으로 실행되는 타입을 골라 쓰면서도 그 프로그램에 관해 증명할 수 있느냐입니다.
],
  "Extract 2": [
_Logical Foundations_의 #xlink(<lf-Extraction>)[Extraction] 장에 Lean 정의를 컴파일해서 실행하는 간단한 예제가 있지만, 꼭 읽어야 하는 것은 아닙니다. 이 장은 처음부터 시작해 더 깊이 들어갑니다.
],
  "Extract 3": [
== 컴파일과 실행 <vfa-Extract--1>
],
  "Extract 4": [
예로서 #link(<vfa-Sort>)[Sort]에서 구현했던 삽입 정렬을 실행해 봅시다.
],
  "ins": [
```lean
namespace VFA.Extract

open scoped List
open scoped VFA.Perm
```

```lean
def ins (i : Nat) (l : List Nat) : List Nat :=
  match l with
  | [] => [i]
  | h :: t => if i ≤ h then i :: h :: t else h :: ins i t

def sort (l : List Nat) : List Nat :=
  match l with
  | [] => []
  | h :: t => ins h (sort t)
```
],
  "Extract 5": [
`#eval` 명령은 주어진 식을 컴파일해서 실행하고 그 결과를 보여 줍니다.
],
  "Extract 6": [
```lean
#eval sort [3, 1, 4, 1, 5, 9, 2, 6, 5, 3, 5]
```

#output(severity: "information", ```
[1, 1, 2, 3, 3, 4, 5, 5, 5, 6, 9]
```)
],
  "Extract 7": [
Lean 컴파일러는 모듈을 빌드할 때 그 안의 정의를 C 코드로 옮기고, Lake는 이 C 코드를 빌드 디렉터리의 `ir` 폴더에 모듈마다 하나씩 남겨 둡니다. 이 장의 C 코드는 `.lake/build/ir/VFA/Extract.c`에 있습니다. 이 파일에서 `sort`가 어떤 C 함수가 되었는지 살펴보며, Lean 정의와 비슷한 점과 다른 점을 눈여겨보세요. (그 C 함수의 이름에는 `VFA_Extract_sort`가 들어 있습니다.) Rocq의 추출과 달리, 함수 하나를 얻으려고 그 함수가 쓰는 정의를 모두 모아 올 필요도 없습니다. 모든 Lean 모듈이 이렇게 컴파일되어 있기 때문입니다.
],
  "Extract 8": none,
  "Extract 9": [
Rocq의 추출 결과에서 가장 먼저 보이는 것은 `bool`과 `list` 타입을 OCaml 코드 안에서 다시 정의하는 부분입니다. 그래서 추출한 함수를 일반 OCaml 코드에서 호출하려면, 이런 타입을 OCaml의 표준 타입으로 추출하라고 따로 지시해야 합니다. Lean에서는 그럴 필요가 없습니다. 모든 Lean 프로그램이 같은 `Bool`과 `List`를 쓰므로, 우리가 작성한 함수를 다른 Lean 코드에서 그대로 호출할 수 있습니다. 게다가 컴파일러는 몇몇 타입을 처음부터 특별하게 다룹니다. 예를 들어 `Bool` 값은 C의 8비트 정수로 표현됩니다.
],
  "Extract 10": none,
  "Extract 11": [
Rocq의 추출 결과는 자연수를 여전히 단항(unary) 표현으로 나타냅니다. 숫자 7은 실제로는 `S (S (S (S (S (S (S O))))))`이고, OCaml에서는 포인터 일곱 개 깊이의 자료 구조가 되며, 두 수의 비교에는 그 크기에 비례하는 선형 시간이 걸립니다. Lean의 `Nat`은 사정이 다릅니다. 정의는 `zero`와 `succ`로 된 단항 표현이지만, 컴파일러는 `Nat` 값을 작은 수는 기계어 정수로, 큰 수는 임의 정밀도 정수로 나타내고, 비교나 덧셈 같은 연산도 런타임의 효율적인 함수로 바꿉니다. 앞의 C 코드에서 `ins`의 `i ≤ h`가 `lean_nat_dec_le` 호출이 된 것을 확인해 보세요.
],
  "Extract 12": [
음수도 다루려면 Lean의 `Int`를 쓸 수 있습니다. `Int`도 `Nat`처럼 컴파일러가 효율적인 표현을 쓰며, 아래 `insZ`의 비교는 `lean_int_dec_le` 호출이 됩니다. 다만 `Nat`과 `Int`는 수학의 자연수, 정수처럼 크기에 제한이 없으므로, 큰 수의 연산에는 상수 시간이 아니라 자릿수에 비례하는 시간이 걸립니다.
],
  "insZ": [
```lean
def insZ (i : Int) (l : List Int) : List Int :=
  match l with
  | [] => [i]
  | h :: t => if i ≤ h then i :: h :: t else h :: insZ i t

def sortZ (l : List Int) : List Int :=
  match l with
  | [] => []
  | h :: t => insZ h (sortZ t)

#eval sortZ [3, -1, 4, -1, 5, -9, 2, 6]
```

#output(severity: "information", ```
[-9, -1, -1, 2, 3, 4, 5, 6]
```)
],
  "Extract 13": [
물론 이 프로그램을 믿고 쓰려면 `sortZ`가 정렬 알고리즘이라는 것을 증명해야 합니다.
],
  "Extract 14": [
OCaml의 `int`처럼 크기가 고정된 기계어 정수를 쓰려면 어떻게 해야 할까요? Rocq에서는 다음과 같은 방법들을 생각할 수 있습니다.
],
  "Extract 15": [
- `nat`을 OCaml `int`로 바로 추출합니다. 하지만 `int`는 유한하므로(요즘 구현에서는 2^63), Rocq에서는 증명할 수 있지만 OCaml에서는 성립하지 않는 정리가 생깁니다. Lean에서 이에 해당하는 것은 `@[implemented_by]`나 `@[extern]` 속성으로 `Nat`의 연산을 기계어 정수의 연산으로 바꿔 끼우는 것인데, 마찬가지로 위험합니다. 바꿔 끼운 구현이 원래 정의와 같은지는 Lean이 검사하지 않습니다.
- 63비트 순환 산술을 충실하게 모델링하는 Rocq의 `Int63`을 쓰고, 이를 OCaml `int`로 바로 추출합니다. Rocq에서는 이 방법이 고생스럽지만, Lean에서는 이것이 가장 자연스러운 방법입니다. Lean의 코어 라이브러리에는 64비트 순환 산술을 충실하게 모델링하는 `UInt64`와 `Int64`가 정의되어 있고, 컴파일러는 이 타입들을 기계어 정수로 컴파일하며, 이 타입들에 관한 정리도 많이 마련되어 있습니다.
- 정수를 나타내는 가벼운 추상 타입을 직접 선언하고 공리화합니다. 하지만 이 방법은 위험합니다! 공리가 일관되지 않으면 무엇이든 증명할 수 있게 됩니다. 공리가 실제 기계어 정수에 충실하지 않으면 우리의 증명은 무의미해집니다.
],
  "Extract 16": [
== 기계어 정수 `Int64` <vfa-Extract--2>
],
  "Extract 17": [
Rocq판은 이 대목에서 OCaml의 `int`로 추출될 타입 `int`를 `Parameter`로 상정합니다. Lean에서는 그럴 필요 없이 코어 라이브러리의 `Int64`를 씁니다. `Int64`는 OCaml의 `int`처럼 크기가 고정된 부호 있는 정수이며, Lean 안에서 정의되어 있습니다.
],
  "int": [
```lean
#print Int64
```

#output(severity: "information", ```
structure Int64 : Type
number of parameters: 0
fields:
  Int64.toUInt64 : UInt64
constructor:
  Int64.ofUInt64 (toUInt64 : UInt64) : Int64
```)
],
  "Extract 18": [
`Int64`는 `UInt64` 값 하나를 감싼 구조체이고, `UInt64`는 다시 64비트 비트 벡터로 정의되어 있습니다. 하지만 컴파일러는 이 정의대로 값을 표현하지 않고, `Int64` 값을 64비트 기계어 정수로 나타냅니다. 증명할 때는 `Int64`를 수학의 정수 `Int`로 옮기는 함수 `Int64.toInt`를 쓰면 편리합니다. 모든 `Int64`는 `Int`로 표현할 수 있지만, 그 반대 방향은 성립하지 않습니다.
],
  "Abs": [
```lean
#check Int64.toInt
#check Int64.toInt_inj
```

#output(severity: "information", ```
Int64.toInt (i : Int64) : Int
```)

#output(severity: "information", ```
Int64.toInt_inj {x y : Int64} : x.toInt = y.toInt ↔ x = y
```)
],
  "Extract 19": [
Rocq판에서는 `Abs`의 단사성을 공리로 두어야 하지만, Lean에서 `Int64.toInt_inj`는 코어 라이브러리가 증명해 둔 정리입니다. 비교 연산자도 마찬가지입니다. `Int64`의 `<`와 `≤`는 정의되어 있고, 컴파일러는 이를 기계어 비교 명령으로 컴파일합니다. 그 의미는 다음 정리들이 `Int`의 비교로 설명해 줍니다.
],
  "ltb": [
```lean
#check Int64.lt_iff_toInt_lt
#check Int64.le_iff_toInt_le
```

#output(severity: "information", ```
Int64.lt_iff_toInt_lt {x y : Int64} : x < y ↔ x.toInt < y.toInt
```)

#output(severity: "information", ```
Int64.le_iff_toInt_le {x y : Int64} : x ≤ y ↔ x.toInt ≤ y.toInt
```)
],
  "Extract 20": [
Rocq판에서는 이런 성질을 공리로 두므로, 공리가 OCaml의 실제 동작과 맞는지는 사람이 확인해야 합니다. Lean에서는 모두 `Int64`의 정의로부터 증명한 정리이므로 그럴 걱정이 없습니다. 남는 것은 컴파일러가 `Int64`의 비교를 기계어 명령으로 옮길 때 그 명령이 정의와 같은 일을 한다는 믿음뿐이고, 이는 Lean 컴파일러를 믿는 것의 일부입니다. 또 `Int64.toInt`와 이 정리들은 증명에만 나타나므로, 프로그램을 컴파일한 결과에는 나타나지 않습니다.
],
  "Extract 21": [
같은 식으로 `Int64`의 덧셈 `+`도 `Int`의 덧셈과 일치한다고, 즉 `a + b = c`와 `a.toInt + b.toInt = c.toInt`가 동치라고 생각할지 모르지만, 그것은 잘못입니다. Rocq판에서는 이런 명제를 공리로 잘못 둘 수 있지만, Lean에서는 그것이 거짓임을 증명할 수 있습니다.
],
  "ocaml_plus": ```lean
theorem int64_plus_plus_false :
    ¬ ∀ (a b c : Int64), a + b = c ↔ a.toInt + b.toInt = c.toInt := by
  intro h
  have := (h Int64.maxValue Int64.maxValue (Int64.maxValue + Int64.maxValue)).mp rfl
  revert this
  decide
```,
  "Extract 22": [
증명은 반례 하나를 보입니다. `Int64.maxValue`는 `Int64`로 나타낼 수 있는 가장 큰 수인 2^63 - 1입니다.
],
  "Extract 23": [
이 수를 두 번 더한 값을 `Int`에서 계산한 것과 `Int64`에서 계산한 것을 비교해 보면 반례가 드러납니다.
],
  "Extract 24": [
```lean
#eval Int64.maxValue.toInt + Int64.maxValue.toInt
#eval (Int64.maxValue + Int64.maxValue).toInt
#check Int64.toInt_add
```

#output(severity: "information", ```
18446744073709551614
```)

#output(severity: "information", ```
-2
```)

#output(severity: "information", ```
Int64.toInt_add (a b : Int64) : (a + b).toInt = (a.toInt + b.toInt).bmod (2 ^ 64)
```)
],
  "Extract 25": [
`Int64`의 덧셈은 오버플로가 일어나면 2^64를 법으로 하여 값이 순환하기 때문입니다. 코어 라이브러리의 `Int64.toInt_add`가 이를 정확히 말해 줍니다. Rocq판에서 공리를 두는 방식이 위험한 까닭이 바로 이것입니다. 그럴듯한 공리 하나 때문에 실제로는 참이 아닌 것을 증명하게 될 수 있습니다. Lean에서는 `Int64`의 정의로부터 증명하므로, 이런 실수가 끼어들 틈이 없습니다.
],
  "int_ltb_reflect": ```lean
theorem int64_ltb_reflect (x y : Int64) :
    (decide (x < y)).Reflects (x.toInt < y.toInt) := by
  apply Bool.Reflects.of_imp <;> rw [decide_eq_true_iff, Int64.lt_iff_toInt_lt] <;> exact id

theorem int64_leb_reflect (x y : Int64) :
    (decide (x ≤ y)).Reflects (x.toInt ≤ y.toInt) := by
  apply Bool.Reflects.of_imp <;> rw [decide_eq_true_iff, Int64.le_iff_toInt_le] <;> exact id

theorem int_eqb_reflect (x y : Int) : (decide (x = y)).Reflects (x = y) := by
  apply Bool.Reflects.of_imp <;> rw [decide_eq_true_iff] <;> exact id

theorem int_ltb_reflect (x y : Int) : (decide (x < y)).Reflects (x < y) := by
  apply Bool.Reflects.of_imp <;> rw [decide_eq_true_iff] <;> exact id

theorem int_leb_reflect (x y : Int) : (decide (x ≤ y)).Reflects (x ≤ y) := by
  apply Bool.Reflects.of_imp <;> rw [decide_eq_true_iff] <;> exact id

theorem int_gtb_reflect (x y : Int) : (decide (x > y)).Reflects (x > y) := by
  apply Bool.Reflects.of_imp <;> rw [decide_eq_true_iff] <;> exact id

theorem int_geb_reflect (x y : Int) : (decide (x ≥ y)).Reflects (x ≥ y) := by
  apply Bool.Reflects.of_imp <;> rw [decide_eq_true_iff] <;> exact id
```,
  "Extract 26": [
이제 #link(<vfa-SearchTree>)[SearchTree]의 `bdall`을 이 장에서 쓸 수 있게 다시 정의합니다. Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로 Rocq처럼 리플렉션 보조정리를 `Hint Resolve … : bdestruct`로 더할 수는 없습니다. 다만 이 장에서는 `macro_rules`를 이용해 어느 정도 대체합니다. `split`과 `lia`는 `Int`와 `Int64`에서도 동작하므로 바꿀 것이 많지 않습니다. 다만 `lia`는 `Int64`의 대소 비교는 `Int`의 비교로 옮겨서 다루지만, `Int64`의 등식과 부등식(`≠`)은 다루지 못합니다. 그래서 `Int64.toInt_inj`로 이것들을 `Int`의 등식과 부등식으로 바꾸는 단계를 넣습니다. 또 펼칠 정의를 `bdall [lookup, insert]`처럼 넘길 수 있게 합니다.
],
  "bdestruct_guard": ```lean
-- `split`은 목표에서 첫 번째 `if`를 찾아, 그 조건이 참인 경우와 거짓인 경우로
-- 목표를 나눕니다. `bdall [f, g]`처럼 펼칠 정의를 함께 넘길 수 있습니다.
open Lean.Parser.Tactic in
scoped syntax "bdall" (" [" simpLemma,* "]")? : tactic

macro_rules
  | `(tactic| bdall) => `(tactic| bdall [])
  | `(tactic| bdall [$ids,*]) => `(tactic|
      repeat'
        (try simp only [$ids,*] at *)
        -- `Int64`의 등식을 `Int`의 등식으로 바꿉니다.
        (try simp only [ne_eq, ← Int64.toInt_inj] at *)
        split <;> try lia)
```,
  "Extract 27": [
== 기계어 정수의 삽입 정렬 <vfa-Extract--3>
],
  "Extract 28": [
이제 `Int64`로 삽입 정렬을 작성해 봅시다. 앞의 C 파일에서 `insInt`의 비교는 64비트 정수를 C의 `<=`로 비교하는 `lean_int64_dec_le` 호출이 됩니다.
],
  "ins_int": [
```lean
def insInt (i : Int64) (l : List Int64) : List Int64 :=
  match l with
  | [] => [i]
  | h :: t => if i ≤ h then i :: h :: t else h :: insInt i t

def sortInt (l : List Int64) : List Int64 :=
  match l with
  | [] => []
  | h :: t => insInt h (sortInt t)

#eval sortInt [3, -1, 4, -1, 5, -9, 2, 6]
```

#output(severity: "information", ```
[-9, -1, -1, 2, 3, 4, 5, 6]
```)
],
  "Extract 29": [
이번에도 이 프로그램을 믿고 쓰려면 `sortInt`가 정렬 알고리즘이라는 것을 증명해야 합니다. #link(<vfa-Sort>)[Sort]에서 썼던 것과 같은 기법으로 증명할 수 있습니다. 특히 `lia`는 `Int64`의 대소 비교를 `Int`의 비교로 옮겨서 다루므로, `Int64`에 관한 보조정리를 따로 증명하지 않고도 자동화의 혜택을 누릴 수 있습니다. 그래서 아래의 `Sorted`는 Rocq판처럼 `Abs x ≤ Abs y`로 쓰지 않고 `x ≤ y`로 바로 씁니다.
],
  "sorted": ```lean
inductive Sorted : List Int64 → Prop where
  | nil : Sorted []
  | singleton {x : Int64} : Sorted [x]
  | cons {x y : Int64} {l : List Int64} (hxy : x ≤ y) (hyl : Sorted (y :: l)) :
      Sorted (x :: y :: l)
```,
  "연습문제 sort_int_correct": body => exercise(stars: 3, name: "sortInt_correct", body),
  "Extract 30": [
#link(<vfa-Sort>)[Sort]의 `insertion_sort_correct`에 대한 여러분의 해답을 고쳐서 `sortInt`의 정확성을 증명하세요. Lean에서는 `≤`와 `bdestruct`를 `Nat`과 `Int64`에 똑같이 쓸 수 있으므로 증명의 대부분을 그대로 옮겨 올 수 있지만, `Nat`에 관한 라이브러리 정리를 쓴 곳은 조정해야 할 수도 있다는 점에 유의하세요.
],
  "sort_int_correct": ```lean
theorem sortInt_correct (al : List Int64) :
    al ~ sortInt al ∧ Sorted (sortInt al) := by
  sorry
```,
  "Extract 31": [
== 기계어 정수 키를 쓰는 이진 탐색 트리 <vfa-Extract--4>
],
  "key": ```lean
abbrev Key : Type := Int64

inductive Tree (V : Type) : Type where
  | E : Tree V
  | T (l : Tree V) (k : Key) (v : V) (r : Tree V) : Tree V

-- 생성자를 `Tree.E`, `Tree.T` 대신 `E`, `T`로 쓸 수 있게 합니다.
open Tree (E T)

-- `T l k v r`를 `l.T k v r`로 출력하지 않게 합니다.
attribute [pp_nodot] Tree.T

def emptyTree {V : Type} : Tree V :=
  E

def lookup {V : Type} (d : V) (x : Key) (t : Tree V) : V :=
  match t with
  | E => d
  | T l k v r => if x < k then lookup d x l
                 else if x > k then lookup d x r
                 else v

def insert {V : Type} (x : Key) (v : V) (t : Tree V) : Tree V :=
  match t with
  | E => T E x v E
  | T l y v' r => if x < y then T (insert x v l) y v' r
                  else if x > y then T l y v' (insert x v r)
                  else T l x v r

def elementsAux {V : Type} (t : Tree V) (acc : List (Key × V)) : List (Key × V) :=
  match t with
  | E => acc
  | T l k v r => elementsAux l ((k, v) :: elementsAux r acc)

def elements {V : Type} (t : Tree V) : List (Key × V) :=
  elementsAux t []

theorem lookup_empty {V : Type} (d : V) (k : Key) :
    lookup d k (@emptyTree V) = d := by
  rfl
```,
  "연습문제 lookup_insert_eq": body => exercise(stars: 1, name: "lookup_insert_eq", body),
  "lookup_insert_eq": ```lean
theorem lookup_insert_eq {V : Type} (d : V) (t : Tree V) (k : Key) (v : V) :
    lookup d k (insert k v t) = v := by
  sorry
```,
  "연습문제 lookup_insert_neq": body => exercise(stars: 2, name: "lookup_insert_neq", body),
  "lookup_insert_neq": ```lean
theorem lookup_insert_neq {V : Type} (d : V) (t : Tree V) (k k' : Key) (v : V)
    (h : k ≠ k') :
    lookup d k' (insert k v t) = lookup d k' t := by
  sorry
```,
  "연습문제 int_elements": body => exercise(stars: 4, name: "int_elements", optional: true, body),
  "Extract 32": [
`BST`의 정의를 옮겨 오고, `Int64` 키를 쓰는 트리에 대해 `elements`의 성질을 다시 증명하세요.
],
  "Extract 33": [
이제 이 트리를 실행해 봅시다.
],
  "Extract 34": [
```lean
#eval elements (insert 5 "five" (insert 2 "two" (insert 4 "four" emptyTree)))
```

#output(severity: "information", ```
[(2, "two"), (4, "four"), (5, "five")]
```)
],
  // 성능 테스트
  "성능 테스트 1": [
BST의 성능을 측정해 봅시다. Rocq판에서는 트리를 OCaml 파일로 추출한 다음 OCaml로 작성한 시험 프로그램과 함께 실행하지만, Lean에서는 시험 프로그램도 Lean으로 작성합니다. 다음 프로그램은 키 배열의 키를 모두 트리에 넣고 다시 찾는 데 걸리는 시간을 잽니다. `runTests`는 무작위 키 백만 개와 2만 개, 그리고 연속된 키 2만 개로 시험합니다.
],
  "성능 테스트 2": ```lean
-- `keys`의 키를 차례로 빈 트리에 넣습니다.
def insertAll (keys : Array Key) : Tree Nat :=
  keys.foldl (fun t k => insert k 1 t) emptyTree

-- `keys`의 키 가운데 트리 `t`에서 찾은 키의 개수입니다.
def countFound (keys : Array Key) (t : Tree Nat) : Nat :=
  keys.foldl (fun n k => if lookup 0 k t = 1 then n + 1 else n) 0

-- `0`부터 `n - 1`까지의 정수 가운데에서 무작위로 `n`개를 고릅니다.
def randomKeys (n : Nat) : IO (Array Key) := do
  let mut keys := #[]
  for _ in [0:n] do
    keys := keys.push (← IO.rand 0 (n - 1)).toInt64
  return keys

-- `0`부터 `n - 1`까지의 연속된 정수입니다.
def consecutiveKeys (n : Nat) : Array Key :=
  (Array.range n).map Nat.toInt64

def printTest (name : String) (keys : Array Key) : IO Unit := do
  let start ← IO.monoNanosNow
  -- `IO.lazyPure`로 감싸서, 계산이 두 시각을 재는 사이에 일어나게 합니다.
  let t ← IO.lazyPure fun _ => insertAll keys
  let found ← IO.lazyPure fun _ => countFound keys t
  let stop ← IO.monoNanosNow
  let seconds := (stop - start).toFloat / 1e9
  IO.println s!"Insert and lookup {found} {name} integers in {seconds} seconds."

def runTests : IO Unit := do
  printTest "random" (← randomKeys 1000000)
  printTest "random" (← randomKeys 20000)
  printTest "consecutive" (consecutiveKeys 20000)
```,
  "성능 테스트 3": [
이 프로그램을 독립된 프로그램으로 실행하려면 프로그램의 시작점인 `main : IO Unit`이 필요합니다. Lake 프로젝트 안에 `ExtractTest.lean`이라는 파일을 만들고, `import VFA.Extract` 다음 줄에 `def main : IO Unit := VFA.Extract.runTests`라고 씁니다. 그런 다음 아래와 같이 이 파일을 실행합니다. (`lake env`는 Lake 프로젝트에서 빌드한 모듈을 `lean`이 찾을 수 있게 해 주고, `--run`은 파일을 읽어 들인 다음 `main`을 실행하게 합니다.)
],
  "성능 테스트 4": ```
$ lake env lean --run ExtractTest.lean
```,
  "성능 테스트 5": [
Apple M5 칩을 탑재한 컴퓨터에서는 다음과 같이 출력됩니다.
],
  "성능 테스트 6": ```
Insert and lookup 1000000 random integers in 3.685849 seconds.
Insert and lookup 20000 random integers in 0.046923 seconds.
Insert and lookup 20000 consecutive integers in 36.023361 seconds.
```,
  "성능 테스트 7": [
`lean --run`은 `main`을 Lean의 인터프리터로 실행합니다. 기계어로 컴파일하면 성능이 훨씬 좋아집니다. 프로젝트 설정 파일 `lakefile.toml`에 이 파일을 `lean_exe` 대상으로 등록하고(`[[lean_exe]]` 아래에 `name = "extract-test"`와 `root = "ExtractTest"`를 씁니다), 빌드한 다음 실행합니다.
],
  "성능 테스트 8": ```
$ lake build extract-test
$ ./.lake/build/bin/extract-test
```,
  "성능 테스트 9": ```
Insert and lookup 1000000 random integers in 0.348318 seconds.
Insert and lookup 20000 random integers in 0.002521 seconds.
Insert and lookup 20000 consecutive integers in 1.668234 seconds.
```,
  "성능 테스트 10": ```lean
end VFA.Extract
```,
  // 이 장보다 나중에 이 판에 들어온 장으로 가는 링크
  "링크 vfa-Redblack": body => link(<vfa-Redblack>, body),
)

#extract(..side(ids, parts, tokens: tokens))

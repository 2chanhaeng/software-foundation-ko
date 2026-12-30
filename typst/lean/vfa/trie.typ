// Trie: 수 표현과 효율적인 조회 테이블: 이 판의 몫. 본문은 /common/vfa/trie.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/vfa/trie.typ": trie
#show: chapter

#let ids = (
  "Trie": <vfa-Trie>,
  "함수형 프로그래밍의 logN 불이익": <vfa-Trie--1>,
  "너어어어무 느린 간단한 프로그램": <vfa-Trie--2>,
  "효율적인 양수": <vfa-Trie--3>,
  "Coq의 정수 타입 Z": <vfa-Trie--3-1>,
  "N×N×N에서 N×N×logN으로": <vfa-Trie--3-2>,
  "N×N×logN에서 N×logN×logN으로": <vfa-Trie--3-3>,
  "트라이: 양의 이진수 위의 효율적인 조회 테이블": <vfa-Trie--4>,
  "N×logN×logN에서 N×logN으로": <vfa-Trie--4-1>,
  "트라이 테이블의 정확성 증명": <vfa-Trie--5>,
  "lookup과 insert 사이의 관계에 관한 보조정리": <vfa-Trie--5-1>,
  "positive와 nat 사이의 전단사": <vfa-Trie--5-2>,
  "트라이가 \"테이블\" ADT임을 증명하기": <vfa-Trie--5-3>,
  "온전성 검사": <vfa-Trie--5-4>,
  "결론": <vfa-Trie--6>,
)

#let tokens = (
  "positive": (body: [`Positive`], batchim: false),
  "nat": (body: [`Nat`], batchim: true),
  "N×N×N": (body: [`N*N*N`], batchim: true),
  "N×N×logN": (body: [`N*N*logN`], batchim: true),
  "N×logN×logN": (body: [`N*logN*logN`], batchim: true),
  "N×logN": (body: [`N*logN`], batchim: true),
  "Maps.v": (body: [#link(<vfa-Maps>)[Maps]], batchim: false),
  "Redblack.v": (body: [#link(<vfa-Redblack>)[Redblack]], batchim: true),
  "total_map": (body: [`TotalMap`], batchim: true),
  "trie_table": (body: [`TrieTable`], batchim: false),
  "A": (body: [`α`], batchim: false),
  "extensionality": (body: [`funext`], batchim: false),
  "1%positive": (body: [`(1 : Positive)`], batchim: false),
  "2%positive": (body: [`(2 : Positive)`], batchim: false),
  "0%nat": (body: [`(0 : Nat)`], batchim: true),
  "1%nat": (body: [`(1 : Nat)`], batchim: true),
)

#let parts = (
  // Trie
  // 함수형 프로그래밍의 logN 불이익
  "함수형 프로그래밍의 logN 불이익 1": [
이 문제를 피하는 한 가지 방법은 ML처럼 완전히 함수형은 아닌 언어의 명령형 기능(배열)을 쓰는 것입니다. 하지만 그건 진정한 함수형 프로그램이 아닙니다! 특히 _Verified Functional Algorithms_에서는 순수 함수형 프로그램이 지닌 _다루기 쉬운 증명 이론_에 기대어 프로그램이 올바름을 증명합니다. ML의 함수형이 아닌 기능을 쓰면 이런 방식의 증명은 통하지 않습니다. 대신 호어 논리 같은 것을 써야 할 텐데(_Software Foundations_ 2권의 #xlink(<plf-Hoare>)[Hoare] 장 참고), 그 방식은 순수 함수형 방식의 편리함에 _한참_ 못 미칩니다.
],
  "함수형 프로그래밍의 logN 불이익 2": [
또 다른 선택지는 명령형 프로그래밍을 염두에 두고 설계된 순수 함수형 프로그래밍 언어, 즉 IO 모나드를 갖춘 Haskell을 쓰는 것입니다. IO 모나드는 효율적인 임의 접근 배열에 대한 순수 함수형 인터페이스를 제공합니다. Lean에도 비슷한 길이 있습니다. Lean의 `Array`는 순수 함수형 인터페이스를 갖춘 배열인데, 갱신하려는 배열을 가리키는 참조가 하나뿐이면 실행 시에 배열을 복사하지 않고 제자리에서 갱신하므로 갱신 한 번에 상수 시간이 걸립니다. 둘 다 합리적인 접근법일 수 있지만 여기서는 다루지 않습니다.
],
  "함수형 프로그래밍의 logN 불이익 3": [
#link(<vfa-Extract>)[Extract] 장에서는 한 가지 접근법을 보였습니다. 바로 Lean의 실행 시스템이 효율적으로 구현해 둔 수를 쓰는 것입니다. `Nat`과 `Int`는 논리적으로는 `Nat.succ`를 쌓아 만드는 일진 표현(과 그 위에 세운 정수)이지만, 컴파일된 코드에서는 작은 수는 기계 정수로, 큰 수는 임의 정밀도 정수로 표현되고 그 연산은 런타임의 C 함수로 계산됩니다. 커널도 수 리터럴의 산술은 같은 방식으로 계산합니다. 장점은 크기 비교를 빠르게 할 수 있고, 오버플로가 없어서 "수학적인" 정수처럼 동작하며, 프로그램을 Lean 안에서 실행할 수 있다는 것입니다. 단점은 이 빠른 구현이 정의와 같다는 것을 Lean이 증명하지 않고 _믿는다_는 것입니다. 런타임이나 커널의 산술에 버그가 있다면 실행 결과도, 증명도 믿을 수 없게 됩니다. (`Int64` 같은 기계 정수는 더 빠르지만, 오버플로가 일어날 때 "수학적인" 정수처럼 동작하지 않으므로 덧셈, 곱셈, 뺄셈에 관해 추론하기가 까다롭습니다.)
],
  "함수형 프로그래밍의 logN 불이익 4": [
그러니 다른 접근법을 살펴봅시다. 바로 논리 안에서 직접 구성한 임의 정밀도 이진수를 쓰는 것으로, 덧셈, 뺄셈, 비교에 logN 시간이 걸립니다. 이렇게 만든 수는 정의대로 계산해도 빠르므로 따로 믿어야 할 구현이 없습니다. Rocq에서는 이것이 꽤 표준적인 접근법입니다.
],
  // 너어어어무 느린 간단한 프로그램
  "loop": [
```lean
namespace VFA.Trie

open scoped List
open scoped VFA.Perm
open VFA.Maps
```

```lean
namespace VerySlow

def loop (input : List Nat) (c : Nat) (table : TotalMap Bool) : Nat :=
  match input with
  | [] => c
  | a :: al => if table a
               then loop al (c + 1) table
               else loop al c (TotalMap.update table a true)

def collisions (input : List Nat) : Nat :=
  loop input 0 (TotalMap.empty false)

example : collisions [3, 1, 4, 1, 5, 9, 2, 6] = 1 := by rfl
```
],
  "너어어어무 느린 간단한 프로그램 1": [
이 프로그램을 `Nat`의 정의대로 계산하면 삼차 시간, 즉 O(N^3) 시간이 걸립니다. 중복이 거의 없거나 아예 없다고 가정해 봅시다. `loop`는 `N`번 반복하고, 반복할 때마다 `table` 조회를 한 번 하며, 대부분의 반복에서는 `TotalMap.update`도 합니다. `TotalMap.update`로 만든 맵은 함수를 한 겹씩 덧씌운 것이므로, 조회 한 번에 그때까지 한 갱신마다 비교를 한 번씩, 즉 많게는 `N`번의 비교를 합니다. `table`에 든 원소는 평균 N/2개뿐이므로 실제로는 조회 한 번에 비교를 `N`번이 아니라 `N/2`번 하겠지만, 점근적 분석에서는 상수 인자를 무시합니다.
],
  "너어어어무 느린 간단한 프로그램 2": [
여기까지만 보면 이차 시간, 즉 O(N^2) 알고리즘처럼 보입니다. 하지만 정의대로라면 자연수가 같은지 비교하는 데에도 O(N) 시간이 걸립니다. 코어 라이브러리는 `Nat`의 같음 비교를 다음과 같이 정의합니다. `TotalMap.update`의 `if x = x'`도 결국 이 함수로 계산됩니다.
],
  "너어어어무 느린 간단한 프로그램 3": code-role("recall")[```lean
@[extern "lean_nat_dec_eq"]
def Nat.beq : (@& Nat) → (@& Nat) → Bool
  | .zero,   .zero   => true
  | .zero,   .succ _ => false
  | .succ _, .zero   => false
  | .succ n, .succ m => Nat.beq n m
```],
  "너어어어무 느린 간단한 프로그램 4": [
`Nat`은 `Nat.zero`와 `Nat.succ`로 만드는 일진 표현이어서, 이 정의대로 계산하면 `Nat.succ` 생성자의 개수, 즉 표현하는 수에 비례하는 시간이 걸린다는 것을 기억하세요! 그런데 정의에 붙은 `@[extern "lean_nat_dec_eq"]` 속성(attribute)을 보세요. 컴파일된 코드에서는 이 정의 대신 Lean 런타임의 C 함수 `lean_nat_dec_eq`를 쓰라는 표시입니다. Lean은 실행 시에 `Nat`을 이진 표현으로, 즉 작은 수는 기계 정수로, 큰 수는 임의 정밀도 정수로 나타내므로, 이 비교에는 수의 비트 수에 비례하는 시간, 즉 O(logN) 시간만 걸립니다. 커널도 `rfl`이나 `decide`로 수 리터럴을 비교할 때 이 정의를 따라가지 않고 이진 표현으로 계산합니다. 그래서 Lean에서 위 프로그램은 실제로는 O(N^2 logN) 시간에 실행됩니다. 하지만 이것은 정의와 같다고 Lean이 _믿어 주는_ 구현 덕분이지, `Nat`의 정의가 빠르기 때문이 아닙니다.
],
  "너어어어무 느린 간단한 프로그램 5": ```lean
end VerySlow
```,
  // 효율적인 양수
  "효율적인 양수 1": [
우리는 더 잘할 수 있고, 더 잘_해야만_ 합니다. 수를 (일진이 아닌) 이진 표현으로 나타내면 덧셈이나 비교 같은 연산에 걸리는 시간이 비트 수에 선형, 즉 수의 값에 로그로 비례합니다. Lean의 런타임이 `Nat`에 해 주는 일이 바로 이것입니다. 여기서는 이런 이진수를 논리 안에서 직접 만들어 봅니다. Rocq 표준 라이브러리의 양수 타입 `positive`와 정수 타입 `Z`가 바로 이렇게 만들어져 있습니다.
],
  "효율적인 양수 2": ```lean
namespace Integers
```,
  "positive": ```lean
inductive Positive : Type where
  | xI : Positive → Positive
  | xO : Positive → Positive
  | xH : Positive

open Positive (xI xO xH)
```,
  "ten": ```lean
def ten : Positive := xO (xI (xO xH))
```,
  "positive2nat": [
```lean
def positive2nat (p : Positive) : Nat :=
  match p with
  | xI q => 1 + 2 * positive2nat q
  | xO q => 0 + 2 * positive2nat q
  | xH => 1

#eval positive2nat ten
```

#output(severity: "information", ```
10
```)
],
  "print_in_binary": [
```lean
def printInBinary (p : Positive) : List Nat :=
  match p with
  | xI q => printInBinary q ++ [1]
  | xO q => printInBinary q ++ [0]
  | xH => [1]

#eval printInBinary ten
```

#output(severity: "information", ```
[1, 0, 1, 0]
```)
],
  "효율적인 양수 3": [
```lean
scoped notation:max p:max "~1" => Positive.xI p
scoped notation:max p:max "~0" => Positive.xO p

#print ten
```

#output(severity: "information", ```
def VFA.Trie.Integers.ten : Positive :=
xH~0~1~0
```)
],
  "succ": ```lean
def succ (x : Positive) : Positive :=
  match x with
  | p~1 => (succ p)~0
  | p~0 => p~1
  | xH => xH~0
```,
  "addc": ```lean
def addc (carry : Bool) (x y : Positive) : Positive :=
  match carry, x, y with
  | false, p~1, q~1 => (addc true p q)~0
  | false, p~1, q~0 => (addc false p q)~1
  | false, p~1, xH => (succ p)~0
  | false, p~0, q~1 => (addc false p q)~1
  | false, p~0, q~0 => (addc false p q)~0
  | false, p~0, xH => p~1
  | false, xH, q~1 => (succ q)~0
  | false, xH, q~0 => q~1
  | false, xH, xH => xH~0
  | true, p~1, q~1 => (addc true p q)~1
  | true, p~1, q~0 => (addc true p q)~0
  | true, p~1, xH => (succ p)~1
  | true, p~0, q~1 => (addc true p q)~0
  | true, p~0, q~0 => (addc false p q)~1
  | true, p~0, xH => (succ p)~0
  | true, xH, q~1 => (succ q)~1
  | true, xH, q~0 => (succ q)~0
  | true, xH, xH => xH~1
termination_by structural x

def add (x y : Positive) : Positive := addc false x y
```,
  "효율적인 양수 4": [
`lia`가 수행하는 산술 추론은 코어 라이브러리가 `Nat`과 `Int`에 관해 증명해 둔 사실들과, 수 리터럴을 계산하는 커널의 내장 산술에 기대고 있습니다. 여기서 만드는 이진수와는 상관이 없으므로, `lia`를 써서 이진수에 관한 정리를 증명해도 순환 논증이 되지는 않습니다.
],
  "효율적인 양수 5": [
여기서 `lia`를 허용하는 것은 판에 박힌 산술 조작보다는 알고리즘과 그 정확성에 집중할 수 있게 하기 위해서입니다.
],
  "연습문제 succ_correct": body => exercise(stars: 2, name: "succ_correct", body),
  "succ_correct": ```lean
theorem succ_correct (p : Positive) :
    positive2nat (succ p) = positive2nat p + 1 := by
  sorry
```,
  "연습문제 addc_correct": body => exercise(stars: 3, name: "addc_correct", body),
  "addc_correct": ```lean
theorem addc_correct (c : Bool) (p q : Positive) :
    positive2nat (addc c p q)
    = (if c then 1 else 0) + positive2nat p + positive2nat q := by
  sorry

theorem add_correct (p q : Positive) :
    positive2nat (add p q) = positive2nat p + positive2nat q := by
  unfold add
  rw [addc_correct]
  simp
```,
  "효율적인 양수 6": [
Lean에도 실행 비용 모델이 없으므로 이것을 Lean에서 증명할 수는 없습니다. 하지만 비형식적으로는 증명할 수 있습니다. `addc`는 `p`에 대해 구조적으로 재귀적이라는 점에 주목하세요. 즉, 재귀 호출 횟수는 많아야 `p` 구조의 높이이고, 이는 `p`의 밑이 2인 로그(가장 가까운 정수로 올림한 값)와 같습니다. 마지막 호출은 `succ q`를 호출할 수도 있는데, 이 함수는 `q`에 대해 구조적으로 재귀적입니다. 하지만 이 `q` 인자는 원래의 `q`에서 `p`의 높이만큼 생성자를 벗겨 내고 남은 것입니다.
],
  "효율적인 양수 7": [
양수에 대한 비교 알고리즘을 구현할 때는 "작다 / 작지 않다"만이 아니라 "작다 / 같다 / 크다"까지 계산하면 재귀 함수를 구현하기가 더 쉽습니다. 이 선택지들을 표현하기 위해 귀납적 데이터 타입을 씁니다. (Lean의 코어 라이브러리에도 같은 역할을 하는 `Ordering`이 있지만, 여기서는 직접 정의합니다.)
],
  "comparison": ```lean
inductive Comparison : Type where
  | eq : Comparison
  | lt : Comparison
  | gt : Comparison
```,
  "연습문제 compare_correct": body => exercise(stars: 5, name: "compare_correct", body),
  "compare": ```lean
def compare (x y : Positive) : Comparison :=
  match x, y with
  | p~1, q~1 => compare p q
  | p~1, q~0 => (match compare p q with | .lt => .lt | _ => .gt)
  | _~1, xH => .gt
  -- 이 경우를 지우세요! 실제로 동작하는 경우들로 바꾸세요.
  | _, _ => .lt
termination_by structural x

theorem positive2nat_pos (p : Positive) : positive2nat p > 0 := by
  induction p <;> simp only [positive2nat] <;> lia

theorem compare_correct (x y : Positive) :
    match compare x y with
    | .lt => positive2nat x < positive2nat y
    | .eq => positive2nat x = positive2nat y
    | .gt => positive2nat x > positive2nat y := by
  induction x generalizing y <;> cases y <;> simp only [compare]
  all_goals sorry
```,
  "효율적인 양수 8": [
=== 양수로 만드는 정수 타입 `Z` <vfa-Trie--3-1>
],
  "효율적인 양수 9": [
정수 타입은 양수로부터 구성할 수 있습니다.
],
  "Z": ```lean
inductive Z : Type where
  | zero : Z
  | pos : Positive → Z
  | neg : Positive → Z
```,
  "효율적인 양수 10": ```lean
end Integers
```,
  "효율적인 양수 11": [
Lean의 코어 라이브러리에는 `Positive`나 `Z` 같은 타입이 없습니다. 그래서 이 장의 나머지 부분에서는 앞에서 만든 `Positive`를 라이브러리의 양수 타입처럼 씁니다. 그러려면 네임스페이스 `Integers`에서 몇 가지 이름을 열고, 몇 가지를 더 정의해 두어야 합니다. `posOfNat fuel m`은 `m`을 2로 나누어 가며 비트를 낮은 자리부터 만들어서 `m`을 양수로 바꿉니다. 재귀 호출마다 `m / 2`가 줄어든다는 것을 Lean에게 보이는 대신 #link(<vfa-Selection>)[Selection]에서처럼 연료 `fuel`을 씁니다. `ofSuccNat n`은 `n + 1`을 양수로 바꾸고, 마지막의 `OfNat` 인스턴스는 `10` 같은 수 리터럴을 `Positive`로 읽을 수 있게 해 줍니다. `0`에 대한 인스턴스는 없으므로 `(0 : Positive)`라고 쓰면 오류가 납니다. 한편 코어 라이브러리의 정수 타입은 `Int`입니다. `Int`는 양수가 아니라 `Nat`으로부터 구성되지만, `Nat`과 마찬가지로 실행 시에는 이진 표현의 임의 정밀도 정수로 계산됩니다.
],
  "효율적인 양수 12": [
```lean
open Integers (Positive positive2nat positive2nat_pos)
open Integers.Positive (xI xO xH)

-- `Nat`을 양수로 바꿉니다. `m`이 `1` 이상이고 `fuel` 이하일 때 올바르게 동작합니다.
def posOfNat (fuel m : Nat) : Positive :=
  match fuel with
  | 0 => xH
  | fuel + 1 =>
    if m ≤ 1 then xH
    else if m % 2 = 0 then xO (posOfNat fuel (m / 2))
    else xI (posOfNat fuel (m / 2))

-- `n`을 양수 `n + 1`로 바꿉니다.
def ofSuccNat (n : Nat) : Positive := posOfNat (n + 1) (n + 1)

-- `10` 같은 수 리터럴을 `Positive`로 읽을 수 있게 합니다.
instance (n : Nat) : OfNat Positive (n + 1) := ⟨ofSuccNat n⟩

#print Int
#check (Int.add : Int → Int → Int)
```

#output(severity: "information", ```
inductive Int : Type
number of parameters: 0
constructors:
Int.ofNat : Nat → Int
Int.negSucc : Nat → Int
```)

#output(severity: "information", ```
Int.add : Int → Int → Int
```)
],
  // N×N×N에서 N×N×logN으로
  "N×N×N에서 N×N×logN으로 1": [
아래 프로그램은 키와 카운터에 `Int`를 씁니다. 이 프로그램은 `(N^2)*(log N)` 시간에 실행됩니다. `loop`는 `N`번 반복하고, 테이블 조회는 `O(N)`번 비교를 하며, 비교 한 번에 `O(log N)` 시간이 걸립니다. 앞에서 보았듯이 Lean에서는 실행 시에 `Nat`도 이진 표현이므로 `VerySlow`도 사실 이만큼 빠릅니다. 그리고 `Nat`과 마찬가지로 이 속도는 `Int`의 연산을 계산하는 런타임 구현 덕분입니다.
],
  "total_mapz": ```lean
namespace RatherSlow

abbrev TotalMapZ (α : Type) : Type := Int → α

def empty {α : Type} (default : α) : TotalMapZ α := fun _ => default

def update {α : Type} (m : TotalMapZ α) (x : Int) (v : α) : TotalMapZ α :=
  fun x' => if x = x' then v else m x'

def loop (input : List Int) (c : Int) (table : TotalMapZ Bool) : Int :=
  match input with
  | [] => c
  | a :: al => if table a
               then loop al (c + 1) table
               else loop al c (update table a true)

def collisions (input : List Int) : Int := loop input 0 (empty false)

example : collisions [3, 1, 4, 1, 5, 9, 2, 6] = 1 := by rfl

end RatherSlow
```,
  // N×N×logN에서 N×logN×logN으로
  "N×N×logN에서 N×logN×logN으로 1": [
`Int` 타입의 키를 쓰는 균형 잡힌 이진 탐색 트리(레드-블랙 트리)를 쓸 수 있습니다. 그러면 `loop`는 `N`번 반복하고, 테이블 조회는 `O(logN)`번 비교를 하며, 비교 한 번에 `O(log N)` 시간이 걸립니다. 전체적으로 점근적 실행 시간은 `N*(logN)^2`입니다.
],
  // 트라이: 양의 이진수 위의 효율적인 조회 테이블
  "트라이: 양의 이진수 위의 효율적인 조회 테이블 1": [
```lean
#print Positive

example : (10 : Positive) = xO (xI (xO xH)) := by rfl
```

#output(severity: "information", ```
inductive VFA.Trie.Integers.Positive : Type
number of parameters: 0
constructors:
VFA.Trie.Integers.Positive.xI : Positive → Positive
VFA.Trie.Integers.Positive.xO : Positive → Positive
VFA.Trie.Integers.Positive.xH : Positive
```)
],
  "trie": [
```lean
inductive Trie (α : Type) : Type where
  | leaf : Trie α
  | node : Trie α → α → Trie α → Trie α

open Trie (leaf node)

attribute [pp_nodot] Trie.node

abbrev TrieTable (α : Type) : Type := α × Trie α

def empty {α : Type} (default : α) : TrieTable α :=
  (default, leaf)

def look {α : Type} (default : α) (i : Positive) (m : Trie α) : α :=
  match m with
  | leaf => default
  | node l x r =>
    match i with
    | xH => x
    | xO i' => look default i' l
    | xI i' => look default i' r

def lookup {α : Type} (i : Positive) (t : TrieTable α) : α :=
  look t.1 i t.2

def ins {α : Type} (default : α) (i : Positive) (a : α) (m : Trie α) : Trie α :=
  match m with
  | leaf =>
    match i with
    | xH => node leaf a leaf
    | xO i' => node (ins default i' a leaf) default leaf
    | xI i' => node leaf default (ins default i' a leaf)
  | node l o r =>
    match i with
    | xH => node l a r
    | xO i' => node (ins default i' a l) o r
    | xI i' => node l o (ins default i' a r)

def insert {α : Type} (i : Positive) (a : α) (t : TrieTable α) : TrieTable α :=
  (t.1, ins t.1 i a t.2)

def threeTen : TrieTable Bool :=
  insert 3 true (insert 10 true (empty false))

#reduce threeTen

#eval ([3, 1, 4, 1, 5] : List Positive).map (fun i => lookup i threeTen)
```

#output(severity: "information", ```
(false, node (node leaf false (node (node leaf true leaf) false leaf)) false (node leaf true leaf))
```)

#output(severity: "information", ```
[true, false, false, false, false]
```)
],
  // N×logN×logN에서 N×logN으로
  "collisions": ```lean
namespace FastEnough

def loop (input : List Positive) (c : Nat) (table : TrieTable Bool) : Nat :=
  match input with
  | [] => c
  | a :: al => if lookup a table
               then loop al (c + 1) table
               else loop al c (insert a true table)

def collisions (input : List Positive) : Nat := loop input 0 (empty false)

example : collisions [3, 1, 4, 1, 5, 9, 2, 6] = 1 := by rfl

end FastEnough
```,
  "N×logN×logN에서 N×logN으로 1": [
이 프로그램은 `O(N log N)` 시간이 걸립니다. 루프는 `N`번 반복하고, `lookup`은 `log N` 시간, `insert`는 `log N` 시간이 걸립니다. 자연수(일진 표현)로 계산하는 `c + 1`이 걱정될 수도 있지만, `Nat`의 덧셈은 둘째 인자에 대한 재귀로 정의되어 있으므로 `c + 1`은 정의대로 계산해도 한 단계 만에 `Nat.succ c`로 평가되며, `c`가 아무리 커도 상수 시간이 걸립니다. (실행 시에는 `Nat`이 이진 표현이므로, `c`가 기계 정수에 들어가는 동안에는 역시 상수 시간이 걸립니다.) `c`를 앞에서 만든 이진수로 나타낸다면 다음 수를 구하는 데 최악의 경우 `log N` 시간, 평균적으로는 상수 시간이 걸립니다.
],
  "연습문제 successor_of_Z_constant_time": body => exercise(stars: 2, name: "successor_of_Z_constant_time", manual: true, body),
  "manual_grade_for_successor_of_Z_constant_time": ```lean
/- 여기에 설명하세요
-/
```,
  // 트라이 테이블의 정확성 증명
  // lookup과 insert 사이의 관계에 관한 보조정리
  "연습문제 look_leaf": body => exercise(stars: 1, name: "look_leaf", body),
  "look_leaf": ```lean
theorem look_leaf {α : Type} (a : α) (j : Positive) : look a j leaf = a := by
  sorry
```,
  "연습문제 look_ins_same": body => exercise(stars: 2, name: "look_ins_same", body),
  "look_ins_same": ```lean
theorem look_ins_same {α : Type} (a : α) (k : Positive) (v : α) (t : Trie α) :
    look a k (ins a k v t) = v := by
  sorry
```,
  "연습문제 look_ins_other": body => exercise(stars: 3, name: "look_ins_other", body),
  "look_ins_other": ```lean
theorem look_ins_other {α : Type} (a : α) (j k : Positive) (v : α) (t : Trie α)
    (h : j ≠ k) :
    look a j (ins a k v t) = look a j t := by
  sorry
```,
  // positive와 nat 사이의 전단사
  "nat2pos": ```lean
-- 코어 라이브러리에는 `Positive`가 없으므로, `posOfNat`에 관한 보조정리 두 개를
-- 여기서 증명합니다. 이 증명은 읽지 않아도 됩니다!
theorem positive2nat_posOfNat (fuel m : Nat) (h₁ : 1 ≤ m) (h₂ : m ≤ fuel) :
    positive2nat (posOfNat fuel m) = m := by
  induction fuel generalizing m with
  | zero => lia
  | succ fuel ih =>
    simp only [posOfNat]
    split
    · simp only [positive2nat]; lia
    · split
      · simp only [positive2nat]; rw [ih (m / 2) (by lia) (by lia)]; lia
      · simp only [positive2nat]; rw [ih (m / 2) (by lia) (by lia)]; lia

theorem posOfNat_positive2nat (fuel : Nat) (p : Positive) (h : positive2nat p ≤ fuel) :
    posOfNat fuel (positive2nat p) = p := by
  induction p generalizing fuel with
  | xI q ih =>
    have hq := positive2nat_pos q
    cases fuel with
    | zero => simp only [positive2nat] at h; lia
    | succ fuel =>
      simp only [positive2nat] at h ⊢
      simp only [posOfNat]
      split
      · lia
      · split
        · lia
        · rw [show (1 + 2 * positive2nat q) / 2 = positive2nat q by lia, ih fuel (by lia)]
  | xO q ih =>
    have hq := positive2nat_pos q
    cases fuel with
    | zero => simp only [positive2nat] at h; lia
    | succ fuel =>
      simp only [positive2nat] at h ⊢
      simp only [posOfNat]
      split
      · lia
      · split
        · rw [show (0 + 2 * positive2nat q) / 2 = positive2nat q by lia, ih fuel (by lia)]
        · lia
  | xH =>
    cases fuel with
    | zero => simp only [positive2nat] at h; lia
    | succ fuel => simp [positive2nat, posOfNat]

def nat2pos (n : Nat) : Positive := ofSuccNat n

def pos2nat (n : Positive) : Nat := positive2nat n - 1

theorem pos2nat2pos (p : Positive) : nat2pos (pos2nat p) = p := by
  -- 이 증명은 읽지 않아도 됩니다!
  unfold nat2pos ofSuccNat pos2nat
  have hp := positive2nat_pos p
  rw [show positive2nat p - 1 + 1 = positive2nat p by lia]
  exact posOfNat_positive2nat _ p (Nat.le_refl _)

theorem nat2pos2nat (i : Nat) : pos2nat (nat2pos i) = i := by
  -- 이 증명은 읽지 않아도 됩니다!
  unfold nat2pos ofSuccNat pos2nat
  rw [positive2nat_posOfNat (i + 1) (i + 1) (by lia) (Nat.le_refl _)]
  lia
```,
  "연습문제 pos2nat_bijective": body => exercise(stars: 2, name: "pos2nat_bijective", body),
  "pos2nat_injective": ```lean
theorem pos2nat_injective (p q : Positive) (h : pos2nat p = pos2nat q) : p = q := by
  sorry

theorem nat2pos_injective (i j : Nat) (h : nat2pos i = nat2pos j) : i = j := by
  sorry
```,
  // 트라이가 "테이블" ADT임을 증명하기
  "is_trie": ```lean
def IsTrie {α : Type} (t : TrieTable α) : Prop :=
  sorry
```,
  "abstract": ```lean
def abstract {α : Type} (t : TrieTable α) (n : Nat) : α :=
  lookup (nat2pos n) t

def Abs {α : Type} (t : TrieTable α) (m : TotalMap α) : Prop :=
  abstract t = m
```,
  "연습문제 is_trie": body => exercise(stars: 2, name: "IsTrie", body),
  "empty_is_trie": ```lean
theorem empty_isTrie {α : Type} (default : α) : IsTrie (empty default) := by
  sorry

theorem insert_isTrie {α : Type} (i : Positive) (x : α) (t : TrieTable α)
    (h : IsTrie t) :
    IsTrie (insert i x t) := by
  sorry
```,
  "연습문제 empty_relate": body => exercise(stars: 2, name: "empty_relate", body),
  "empty_relate": ```lean
theorem empty_relate {α : Type} (default : α) :
    Abs (empty default) (TotalMap.empty default) := by
  sorry
```,
  "연습문제 lookup_relate": body => exercise(stars: 2, name: "lookup_relate", body),
  "lookup_relate": ```lean
theorem lookup_relate {α : Type} (i : Positive) (t : TrieTable α) (m : TotalMap α)
    (h : IsTrie t) (habs : Abs t m) :
    lookup i t = m (pos2nat i) := by
  sorry
```,
  "연습문제 insert_relate": body => exercise(stars: 3, name: "insert_relate", body),
  "트라이가 \"테이블\" ADT임을 증명하기 1": [
우리가 고른 추상화 관계에서는 이것이 간단하지 _않을_ 것입니다. 하지만 힘든 일은 `look_ins_same`과 `look_ins_other` 보조정리로 이미 해 두었습니다. 여기서는 귀납법이 필요 없습니다. 대신 여러 가지를 펼치고, `funext`로 외연성을 쓰고, `pos2nat k = j`인지에 대한 경우 분석에 이르면 됩니다. 이 경우 분석을 처리하려면 `bdestruct h : pos2nat k = j`처럼 `bdestruct`를 쓰세요. `pos2nat_injective`도 필요할 수 있습니다.
],
  "insert_relate": ```lean
theorem insert_relate {α : Type} (k : Positive) (v : α) (t : TrieTable α)
    (cts : TotalMap α) (h : IsTrie t) (habs : Abs t cts) :
    Abs (insert k v t) (TotalMap.update cts (pos2nat k) v) := by
  sorry
```,
  // 온전성 검사
  "Abs_three_ten": ```lean
example :
    Abs
      (insert 3 true (insert 10 true (empty false)))
      (TotalMap.update (TotalMap.update (TotalMap.empty false) (pos2nat 10) true)
        (pos2nat 3) true) := by
  try (apply insert_relate; (unfold IsTrie; trivial))
  try (apply insert_relate; (unfold IsTrie; trivial))
  try (apply empty_relate)
  -- IsTrie를 정의해서 제대로 동작하게 되면 아래의 sorry를 지우세요.
  sorry
```,
  // 결론
  "결론 1": [
양수 위의 이런 _트라이_는 Xavier Leroy와 Sandrine Blazy가 CompCert 컴파일러(2006)에서 도입했으며, 지금은 Rocq 표준 라이브러리에서 `PositiveMap` 모듈로 제공됩니다. `PositiveMap`의 핵심 구현은 이 장에서 보인 것과 똑같습니다. Lean의 코어 라이브러리에는 양수 위의 트라이가 없습니다. 그 대신 균형 잡힌 이진 탐색 트리로 구현한 `Std.TreeMap`과, 앞에서 말한 `Array`의 제자리 갱신을 이용하는 해시 테이블 `Std.HashMap`이 있습니다.
],
  "결론 2": ```lean
end VFA.Trie
```,
)

#trie(..side(ids, parts, tokens: tokens))

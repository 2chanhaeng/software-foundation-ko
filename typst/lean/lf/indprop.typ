// IndProp: 귀납적으로 정의된 명제: 이 판의 몫. 본문은 /common/lf/indprop.typ에 있고, 이 파일은 이 판의 레이블(ids),
// 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/lf/indprop.typ": indprop
#show: chapter

#let ids = (
  "IndProp": <lf-IndProp>,
  "귀납적으로 정의된 명제": <lf-IndProp--1>,
  "예: 콜라츠 추측": <lf-IndProp--1-1>,
  "예: 수를 비교하는 이항 관계": <lf-le-example>,
  "예: 추이 폐포": <lf-IndProp--1-3>,
  "예: 반사 추이 폐포": <lf-IndProp--1-4>,
  "예: 순열": <lf-IndProp--1-5>,
  "예: 짝수 (또다시)": <lf-IndProp--1-6>,
  "순열의 증거 구성하기": <lf-IndProp--1-7>,
  "증명에서 증거 사용하기": <lf-IndProp--2>,
  "증거 분해와 역전": <lf-IndProp--2-1>,
  "증거에 대한 귀납법": <lf-IndProp--2-2>,
  "여러 개의 귀납 가설": <lf-IndProp--2-3>,
  "귀납적 관계 연습하기": <lf-IndProp--3>,
  "추가 연습문제": <lf-IndProp--4>,
  "Logic": <lf-Logic>,
  "Basics": <lf-Basics>,
  "Induction": <lf-Induction>,
)

#let tokens = (
  "csf": (body: [`collatzStep`], batchim: true),
  "csf 12": (body: [`collatzStep 12`], batchim: false),
  "6": (body: [`6`], batchim: true),
  "csf 6": (body: [`collatzStep 6`], batchim: true),
  "3": (body: [`3`], batchim: true),
  "12, 6, 3, 10, 5, 16, 8, 4, 2, 1": (body: [`12, 6, 3, 10, 5, 16, 8, 4, 2, 1`], batchim: true),
  "19": [`19`],
  "19, 58, 29, 88, 44, 22, 11, 34, 17, 52, 26, 13, 40, 20, 10, 5, 16, 8, 4, 2, 1": (body: [`19, 58, 29, 88, 44, 22, 11, 34, 17, 52, 26, 13, 40, 20, 10, 5, 16, 8, 4, 2, 1`], batchim: true),
  "1": [`1`],
  "Collatz_holds_for": [`CollatzHoldsFor`],
  "Inductive": (body: [`inductive`], batchim: false),
  "div2 n": [`div2 n`],
  "(3 × n) + 1": [`(3 * n) + 1`],
  "X": (body: [`α`], batchim: false),
  "X → X → Prop": (body: [`α → α → Prop`], batchim: true),
  "nat": (body: [`Nat`], batchim: true),
  "le : nat → nat → Prop": (body: [`Le : Nat → Nat → Prop`], batchim: true),
  "S m": [`m + 1`],
  "leb": (body: [`Nat.ble`], batchim: true),
  "le": (body: [`Le`], batchim: false),
  "R": (body: [`r`], batchim: true),
  "Sage": (body: [`sage`], batchim: false),
  "Cleo": (body: [`cleo`], batchim: false),
  "Ridley": [`ridley`],
  "Moss": [`moss`],
  "parent_of": [`ParentOf`],
  "clos_trans": [`TransGen`],
  "clos_refl_trans": (body: [`ReflTransGen`], batchim: true),
  "cms": [`CollatzStepMulti`],
  "Collatz_holds_for (2)": [`CollatzHoldsFor`],
  "Perm3 [1;2;3] [3;2;1]": (body: [`Perm3 [1, 2, 3] [3, 2, 1]`], batchim: true),
  "even n = true": [`Nat.even n = true`],
  "even": (body: [`Nat.even`], batchim: true),
  "∃ k, n = double k": [`∃ k, n = Nat.double k`],
  "0": (body: [`0`], batchim: true),
  "S (S n)": [`n + 2`],
  "4": (body: [`4`], batchim: false),
  "ev_SS": (body: [`succ_succ`], batchim: false),
  "2": (body: [`2`], batchim: false),
  "ev_0": [`zero`],
  "list": [`List`],
  "Type": (body: [`Type`], batchim: true),
  "Prop": (body: [`Prop`], batchim: true),
  "ev": (body: [`Even`], batchim: true),
  "ev_0 (2)": (body: [`Even.zero`], batchim: false),
  "ev_SS (2)": (body: [`Even.succ_succ`], batchim: true),
  "S (S n) (2)": [`(n + 2)`],
  "ev n": (body: [`Even n`], batchim: true),
  "nil": (body: [`List.nil`], batchim: true),
  "cons": [`List.cons`],
  "list X": [`List α`],
  "Inductive list (X : Type) := ...": [`inductive List (α : Type) ...`],
  "Inductive ev : nat → Prop := ...": [`inductive Even : Nat → Prop ...`],
  "ev : nat → Prop": (body: [`Even : Nat → Prop`], batchim: true),
  "Perm3 [1;2;3] [3;2;1] (2)": [`Perm3 [1, 2, 3] [3, 2, 1]`],
  "E": (body: [`e`], batchim: false),
  "destruct": (body: [`cases`], batchim: false),
  "induction": (body: [`induction`], batchim: true),
  "n = O": [`n = 0`],
  "n = S n'": [`n = n' + 1`],
  "inversion": (body: [`inversion`], batchim: true),
  "n=0": (body: [`n = 0`], batchim: true),
  "ev_SS n' E'": [`Even.succ_succ n' h'`],
  "n = S (S n')": (body: [`n = n' + 2`], batchim: true),
  "E'": (body: [`h'`], batchim: true),
  "ev n'": [`Even n'`],
  "Perm3": [`Perm3`],
  "n < m": (body: [`n < m`], batchim: true),
  "nostutter": (body: [`NoStutter`], batchim: false),
  "disjoint, NoDup, ++": [`Disjoint`, `NoDup`, `++`],
)

#let parts = (
  // IndProp
  "IndProp 1": ```
import LF.Logic
import LF.CustomTactics
```,
  // 예: 콜라츠 추측
  "div2": [
진술 자체는 꽤 간단합니다. 먼저 수에 대한 함수 `collatzStep`을 다음과 같이 정의합니다.

```lean
def div2 (n : Nat) : Nat :=
  match n with
  | 0      => 0
  | 1      => 0
  | n' + 2 => div2 n' + 1

def collatzStep (n : Nat) : Nat :=
  bif n.even then div2 n
  else (3 * n) + 1
```
],
  "reaches1In": [
이 질문을 Lean으로 형식화하려면, 이런 수열이 `1`에 도달하기까지 걸리는 전체 단계 수를 계산하는 재귀 _함수_를 정의해 보려 할 수도 있습니다. 이 정의는 일반적인 프로그래밍 언어로는 얼마든지 쓸 수 있지만, Lean의 종료 검사기는 이 정의를 거부합니다. 재귀 호출의 인자인 `collatzStep n`이 `n`보다 "명백히 작지" 않기 때문입니다.

#code-role("error")[```lean
def reaches1In (n : Nat) : Nat :=
  bif n == 1 then 0
  else 1 + reaches1In (collatzStep n)
```]

#output(severity: "error", ```
fail to show termination for
  reaches1In
with errors
failed to infer structural recursion:
Cannot use parameter n:
  failed to eliminate recursive application
    reaches1In (collatzStep n)


failed to prove termination, possible solutions:
  - Use `have`-expressions to prove the remaining goals
  - Use `termination_by` to specify a different well-founded relation
  - Use `decreasing_by` to specify your own tactic for discharging this kind of goal
n : Nat
⊢ collatzStep n < n
```)
],
  "CollatzHoldsFor": [
또 다른 방법으로, "콜라츠 수열에서 결국 `1`에 도달한다"는 개념을 수에 대한 _재귀적으로 정의된 성질_ `CollatzHoldsFor : Nat → Prop`으로 표현해 볼 수도 있습니다. 이것 역시 종료 검사기가 거부합니다. 원칙적으로는 적절한 증명을 제시해서 `div2 n`이 `n`보다 작다는 것을 Lean에게 납득시킬 수 있습니다. 하지만 `(3 * n) + 1`이 `n`보다 작다고 납득시킬 수는 여전히 없습니다!

#code-role("error")[```lean
def CollatzHoldsFor (n : Nat) : Prop :=
  match n with
  | 0 => False
  | 1 => True
  | _ => bif n.even then CollatzHoldsFor (div2 n)
                   else CollatzHoldsFor ((3 * n) + 1)
```]

#output(severity: "error", ```
fail to show termination for
  CollatzHoldsFor
with errors
failed to infer structural recursion:
Cannot use parameter n:
  failed to eliminate recursive application
    CollatzHoldsFor (div2 n)


failed to prove termination, possible solutions:
  - Use `have`-expressions to prove the remaining goals
  - Use `termination_by` to specify a different well-founded relation
  - Use `decreasing_by` to specify your own tactic for discharging this kind of goal
n x✝ : Nat
⊢ div2 n < x✝
```)
],
  "예: 콜라츠 추측 1": [
#display(centered: true, ```
              ─────────────────── (one)
               CollatzHoldsFor 1

n.even = true     CollatzHoldsFor (div2 n)
─────────────────────────────────────────── (even)
               CollatzHoldsFor n

n.even = false    CollatzHoldsFor ((3 * n) + 1)
─────────────────────────────────────────────── (odd)
               CollatzHoldsFor n
```)

따라서 어떤 수 `n`이 콜라츠 수열에서 결국 `1`에 도달함을 증명하는 방법은 세 가지입니다.

- `n`이 `1`이다.
- `n`이 짝수이고 `div2 n`이 결국 `1`에 도달한다.
- `n`이 홀수이고 `(3 * n) + 1`이 결국 `1`에 도달한다.

이 규칙들로 (유한한) 유도를 구성하면 어떤 수가 `1`에 도달함을 증명할 수 있습니다. 예를 들어 다음은 `12`가 `1`에 도달함을 증명하는 유도입니다(짝수·홀수에 관한 전제는 생략했습니다).

#display(centered: true, ```
─────────────────────── (one)
  CollatzHoldsFor 1
─────────────────────── (even)
  CollatzHoldsFor 2
─────────────────────── (even)
  CollatzHoldsFor 4
─────────────────────── (even)
  CollatzHoldsFor 8
─────────────────────── (even)
  CollatzHoldsFor 16
─────────────────────── (odd)
  CollatzHoldsFor 5
─────────────────────── (even)
  CollatzHoldsFor 10
─────────────────────── (odd)
  CollatzHoldsFor 3
─────────────────────── (even)
  CollatzHoldsFor 6
─────────────────────── (even)
  CollatzHoldsFor 12
```)
],
  "Collatz_holds_for": ```lean
inductive CollatzHoldsFor : Nat → Prop where
  | one  : CollatzHoldsFor 1
  | even {n : Nat} (h₁ : n.even = true)
    (h₂ : CollatzHoldsFor (div2 n)) : CollatzHoldsFor n
  | odd  {n : Nat} (h₁ : n.even = false)
    (h₂ : CollatzHoldsFor ((3 * n) + 1)) : CollatzHoldsFor n
```,
  "Collatz_holds_for_12": [
이제 특정한 수에 대해서는 콜라츠 수열이 `1`에 도달함을 증명할 수 있습니다(이것이 어떻게 동작하는지는 이 장 뒷부분에서 더 자세히 살펴봅니다). 각 단계에서는 규칙 하나를 적용하고, 짝수 여부에 관한 불리언 전제를 `rfl`로 처리합니다. 그다음 재귀적인 전제는 커널이 축약해 줍니다. 예를 들어 `CollatzHoldsFor (div2 12)`는 `CollatzHoldsFor 6`이 되는 식입니다.

```lean
example : CollatzHoldsFor 12 := by
  apply CollatzHoldsFor.even;  rfl
  apply CollatzHoldsFor.even;  rfl
  apply CollatzHoldsFor.odd;   rfl
  apply CollatzHoldsFor.even;  rfl
  apply CollatzHoldsFor.odd;   rfl
  apply CollatzHoldsFor.even;  rfl
  apply CollatzHoldsFor.even;  rfl
  apply CollatzHoldsFor.even;  rfl
  apply CollatzHoldsFor.even;  rfl
  exact CollatzHoldsFor.one
```
],
  "collatz": [
```lean
def Collatz := ∀ n : Nat, n ≠ 0 → CollatzHoldsFor n
```

이 추측을 증명하는 데 성공한다면 정수론 학자로서 밝은 미래가 기다리고 있을 겁니다! 하지만 너무 오래 매달리지는 마세요. #link("https://en.wikipedia.org/wiki/Collatz_conjecture")[1937년부터 풀리지 않은 문제]니까요.
],
  // 예: 수를 비교하는 이항 관계
  "예: 수를 비교하는 이항 관계 1": [
#display(centered: true, ```
  ─────── (le_refl)
  Le n n

  Le n m
──────────── (le_step)
Le n (m + 1)
```)
],
  "le": ```lean
namespace LePlayground

inductive Le : Nat → Nat → Prop where
  | refl {n : Nat}                : Le n n
  | step {n m : Nat} (h : Le n m) : Le n (m + 1)

scoped infix:50 (priority := high) " ≤ " => Le
```,
  "le_3_5": ```lean
example : 3 ≤ 5 := by
  apply Le.step; apply Le.step; exact Le.refl

end LePlayground
```,
  // 예: 추이 폐포
  "clos_trans": [
#display(centered: true, ```
              r x y
         ─────────────── (t_step)
         TransGen r x y

TransGen r x y    TransGen r y z
──────────────────────────────────── (t_trans)
         TransGen r x z
```)

Lean으로는 다음과 같습니다.

```lean
inductive TransGen {α : Type} (r : α → α → Prop) : α → α → Prop where
  | step {x y : α} (h : r x y) : TransGen r x y
  | trans {x y z : α}
    (h₁ : TransGen r x y)
    (h₂ : TransGen r y z) :
    TransGen r x z
```

"Gen"은 "generated by"("…로 생성된")의 줄임말입니다. 즉 `TransGen r`은 `r`로 생성되는 가장 작은 추이적 관계를 뜻합니다.
],
  "Person": ```lean
inductive Person : Type where
  | sage
  | cleo
  | ridley
  | moss

inductive ParentOf : Person → Person → Prop where
  | sage_cleo : ParentOf .sage .cleo
  | sage_ridley : ParentOf .sage .ridley
  | cleo_moss : ParentOf .cleo .moss
```,
  "ancestor_of": [
```lean
def AncestorOf : Person → Person → Prop := TransGen ParentOf
```

다음은 `sage`가 `moss`의 조상임을 보이는 유도입니다.

#display(centered: true, ```
 ——————————————————— (sage_cleo) ——————————————————— (cleo_moss)
 ParentOf .sage .cleo            ParentOf .cleo .moss
————————————————————— (step)    ————————————————————— (step)
AncestorOf .sage .cleo          AncestorOf .cleo .moss
———————————————————————————————————————————————————— (trans)
                AncestorOf .sage .moss
```)

```lean
example : AncestorOf .sage .moss := by
  apply TransGen.trans
  · apply TransGen.step; apply ParentOf.sage_cleo
  · apply TransGen.step; apply ParentOf.cleo_moss
```

관계 `r`이 결정 가능하더라도 그 추이 폐포를 계산하는 일은 결정 불가능할 수 있습니다(예를 들어 아래에서 볼 `CollatzStep` 관계가 그런 경우인데, 그 폐포가 바로 `CollatzStepMulti`입니다). 그러므로 일반적으로 추이 폐포를 불리언 함수로 정의하리라고 기대할 수는 없습니다. 다행히 Lean에서는 추이 폐포를 귀납적 관계로 정의할 수 있습니다.

이항 관계의 추이 폐포는 일반적으로 1차 논리로 표현할 수 없습니다(#link(<lf-Logic>)[Logic] 장 참고). 그렇게 하려면 관계 자체에 대해 양화해야 하기 때문입니다. 하지만 Lean의 논리는 그보다 훨씬 강력해서(거기서 보았듯이 고차 논리입니다) 이런 귀납적 관계를 쉽게 정의할 수 있습니다.
],
  // 예: 반사 추이 폐포
  "clos_refl_trans": [
#display(centered: true, ```
                   r x y
         ——————————————————————— (step)
           ReflTransGen r x y

         ——————————————————————— (refl)
           ReflTransGen r x x

   ReflTransGen r x y    ReflTransGen r y z
—————————————————————————————————————————————— (trans)
           ReflTransGen r x z
```)

```lean
inductive ReflTransGen {α : Type} (r : α → α → Prop) : α → α → Prop where
  | step {x y : α} (h : r x y) : ReflTransGen r x y
  | refl {x : α} : ReflTransGen r x x
  | trans {x y z : α}
    (h₁ : ReflTransGen r x y)
    (h₂ : ReflTransGen r y z) :
    ReflTransGen r x z
```
],
  "cs": [
```lean
def CollatzStep (n m : Nat) : Prop := collatzStep n = m
```

이 콜라츠 단계 관계를 반사 추이 폐포 연산과 함께 사용하면, 수 `n`이 0번 이상의 콜라츠 단계를 거쳐 다른 수 `m`에 도달함을 표현하는 _콜라츠 다단계_ 관계를 정의할 수 있습니다.

```lean
def CollatzStepMulti (n m : Nat) : Prop := ReflTransGen CollatzStep n m
def Collatz' : Prop := ∀ (n : Nat), n ≠ 0 → CollatzStepMulti n 1
```
],
  "예: 반사 추이 폐포 1": [
#display(centered: true, ```
collatzStep 16 = 8          collatzStep 8 = 4          collatzStep 4 = 2          collatzStep 2 = 1
────────────────── (step)   ───────────────── (step)   ───────────────── (step)   ───────────────── (step)
CollatzStepMulti 16 8       CollatzStepMulti 8 4       CollatzStepMulti 4 2       CollatzStepMulti 2 1
──────────────────────────────────────────── (trans)   ─────────────────────────────────────────── (trans)
              CollatzStepMulti 16 4                                  CollatzStepMulti 4 1
              ───────────────────────────────────────────────────────────────────────── (trans)
                                     CollatzStepMulti 16 1
```)

#exercise(stars: 1, name: "EqvGen", optional: true, manual: true)[
`r`의 반사적이고 대칭적이며 추이적인 폐포를 정의하려면 위의 `ReflTransGen` 정의를 어떻게 고쳐야 할까요?

참고로, 관계의 반사적이고 대칭적이며 추이적인 폐포를 그 관계의 _동치 폐포_(equivalence closure)라고도 합니다.

```lean
--  여기를 채우세요
```
]
],
  // 예: 순열
  "예: 순열 1": [
#display(centered: true, ```
   ───────────────────────── (swap12)
   Perm3 [a, b, c] [b, a, c]

   ───────────────────────── (swap23)
   Perm3 [a, b, c] [a, c, b]

Perm3 l₁ l₂       Perm3 l₂ l₃
───────────────────────────── (trans)
         Perm3 l₁ l₃
```)
],
  "예: 순열 2": [
#display(centered: true, ```
───────────────────────── (swap12)  ─────────────────────── (swap23)
Perm3 [1, 2, 3] [2, 1, 3]            Perm3 [2, 1, 3] [2, 3, 1]
─────────────────────────────────────────────────────────────────(trans)    ───────────────────── (swap12)
Perm3 [1, 2, 3] [2, 3, 1]                                                    Perm3 [2, 3, 1] [3, 2, 1]
───────────────────────────────────────────────────────────────────────────────────────────────────────── (trans)
Perm3 [1, 2, 3] [3, 2, 1]
```)
],
  "Perm3": [
Lean에서는 `Perm3`을 다음과 같이 정의할 수 있습니다.

```lean
inductive Perm3 {α : Type} : List α → List α → Prop where
  | swap12 {x y z : α} : Perm3 [x, y, z] [y, x, z]
  | swap23 {x y z : α} : Perm3 [x, y, z] [x, z, y]
  | trans {l₁ l₂ l₃ : List α}
    (h₁₂ : Perm3 l₁ l₂)
    (h₂₃ : Perm3 l₂ l₃) :
    Perm3 l₁ l₃
```

#exercise(stars: 1, name: "perm", optional: true, manual: true)[
이 정의에 따르면 `[1, 2, 3]`은 자기 자신의 순열일까요?
]
],
  // 예: 짝수 (또다시)
  "예: 짝수 (또다시) 1": [
#display(centered: true, ```
  ────────── (zero)
    Even 0

    Even n
—————————————— (succ_succ)
  Even (n + 2)
```)
],
  "예: 짝수 (또다시) 2": [
#display(centered: true, ```
                 ──────── (zero)
                  Even 0
          ─────────────────────── (succ_succ)
          Even (.succ (.succ 0))
────────────────────────────────────────────── (succ_succ)
Even (.succ (.succ (.succ (.succ 0))))
```)
],
  "ev": ```lean
inductive Even : Nat → Prop where
  | zero : Even 0
  | succ_succ {n : Nat} (h : Even n) : Even (n + 2)
```,
  "list": [
#code-role("error")[```lean
inductive List (α : Type) : Type where
  | nil
  | cons (x : α) (l : List α)
```]

또는 (동치이지만 더 명시적으로)

#code-role("error")[```lean
inductive List (α : Type) : Type where
  | nil                       : List α
  | cons (x : α) (l : List α) : List α
```]
],
  "WrongEven": [
#code-role("error")[```lean
inductive WrongEven (n : Nat) : Prop where
  | zero : WrongEven 0
  | succ_succ (h : WrongEven n) : WrongEven (.succ (.succ n))
```]

#output(severity: "error", ```
Mismatched inductive type parameter in
  WrongEven 0
The provided argument
  0
is not definitionally equal to the expected parameter
  n

Note: The value of parameter `n` must be fixed throughout the inductive declaration. Consider making this parameter an index if it must vary.
```)
],
  "ev_4": [
```lean
#check (Even)
#check Even.zero
#check Even.succ_succ
```

#output(severity: "information", ```
Even : Nat → Prop
```)

#output(severity: "information", ```
Even.zero : Even 0
```)

#output(severity: "information", ```
Even.succ_succ {n : Nat} (h : Even n) : Even (n + 2)
```)

이 증거 생성자들은 "짝수임에 대한 기본 증거"로 생각할 수 있으며, 나중에 이미 증명된 정리처럼 사용할 수 있습니다. 특히 Lean의 `apply` 택틱과 `exact` 택틱에 생성자 이름을 주어 특정한 수에 대한 `Even`의 증거를 얻을 수 있고\...

```lean
namespace Even

example : Even 4 := by
  apply succ_succ; apply succ_succ; exact zero
```

\... 함수 적용 구문으로 여러 생성자를 조합할 수도 있으며\...

```lean
example : Even 4 := by
  exact succ_succ (succ_succ zero)
```

\... 앞에서 본 `constructor` 택틱으로 알맞은 귀납 생성자를 고를 수도 있습니다.

```lean
example : Even 4 := by
  constructor; constructor; constructor
```
],
  "ev_plus4": [
```lean
theorem plus4 (n : Nat) (h : Even n) : Even (4 + n) := by
  rw [Nat.add_comm]
  exact (succ_succ (succ_succ h))
```

#exercise(stars: 1, name: "double")[
```lean
theorem double (n : Nat) : Even n.double := by
  sorry
```
]

```lean
end Even
```
],
  // 순열의 증거 구성하기
  "Perm3_rev": [
```lean
namespace Perm3

theorem rev : Perm3 [1, 2, 3] [3, 2, 1] := by
  apply trans (l₂ := [2, 3, 1])
  · apply trans (l₂ := [2, 1, 3])
    · apply swap12
    · apply swap23
  · apply swap12
```

이번에도 함수 적용 구문으로 여러 생성자를 조합하는 동치인 방법을 쓸 수 있습니다. (Lean 타입 검사기는 문맥에서 분명하면 타입뿐 아니라 `Nat` 값과 `List` 값도 추론할 수 있다는 점에 유의하세요.)

```lean
theorem rev' : Perm3 [1, 2, 3] [3, 2, 1] := by
  exact (trans (trans swap12 swap23) swap12)
```

그러니 위에서 그린 비형식적 유도 트리는 형식적으로 일어나는 일과 그리 동떨어져 있지 않습니다. 형식적으로는 증거 생성자를 사용해 _증거 트리_를 만드는 것인데, 이는 `Nat`, `List`, 이진 트리 등 데이터 타입의 생성자로 만들던 유한한 트리와 비슷합니다.

#exercise(stars: 1, name: "Perm3")[
```lean
theorem ex1 : Perm3 [1, 2, 3] [2, 3, 1] := by
  sorry

theorem refl (α : Type) (a b c : α) : Perm3 [a, b, c] [a, b, c] := by
  sorry
```
]

```lean
end Perm3
```
],
  // 증명에서 증거 사용하기
  "증명에서 증거 사용하기 1": [
수가 짝수라는 증거를 _구성_하는 것 말고도, 그런 증거를 _분해_하여 그것이 어떻게 만들어졌을 수 있는지에 대해 추론할 수도 있습니다. 즉, #link(<lf-Logic>)[Logic] 장에서 말한 의미로 `Even`의 증거를 _도입_할 수도 있고 _제거_할 수도 있습니다.
],
  "증명에서 증거 사용하기 2": [
- `e = Even.zero`이고 `n = 0`이거나,
- `e = Even.succ_succ n' e'`이고 `n = n' + 2`입니다. 여기서 `e'`은 `Even n'`에 대한 증거입니다.
],
  // 증거 분해와 역전
  "ev_inversion": [
```lean
theorem Even.inversion (n : Nat) (h : Even n) :
    (n = 0) ∨ ∃ n', n = n' + 2 ∧ Even n' := by
  cases h with
  | zero => left; rfl
  | @succ_succ n h => right; exists n
```

이런 사실을 흔히 "역전 보조정리"라고 부릅니다. 주어진 정보를 "역전"하여 그것이 유도되었을 수 있는 서로 다른 모든 방식에 대해 추론할 수 있게 해 주기 때문입니다.

#exercise(stars: 1, name: "le_inversion")[
`Le`에 대해서도 비슷한 역전 보조정리를 증명해 봅시다.

```lean
namespace LePlayground

theorem le_inversion (n m : Nat) (h : n ≤ m) :
    (n = m) ∨ (∃ m', m = m' + 1 ∧ n ≤ m') := by
  sorry
```
]

```lean
end LePlayground
```

#quiz[
이 목표를 증명하려면 어떤 택틱이 필요할까요?

#display(```
∀ (n : Nat), Even n → n = 1 → true = false
```)

(A) `cases`
(B) `contradiction`
(C) `cases`와 `contradiction` 둘 다
(D) 이 택틱들만으로는 목표를 풀 수 없습니다.

#solution[
#code-role("unsaved")[```lean
example (n : Nat) (hEven : Even n) (h : n = 1) : true = false := by
  cases hEven with
  | zero => contradiction
  | succ_succ => injection h; contradiction
```]
]
]
],
  "evSS_ev": [
```lean
theorem Even.of_succ_succ (n : Nat) (h : Even (n + 2)) : Even n := by
  apply inversion at h
  obtain ⟨⟨⟩⟩ | ⟨n', ⟨h₁, h₂⟩⟩ := h
  injections h₁ heq
  subst heq
  exact h₂
```

역전 보조정리가 `Even`을 증명하는 두 방식에 대응하는 두 하위 목표를 만들어 낸다는 점을 눈여겨보세요. 첫 번째 하위 목표는 모순이므로 `contradiction`으로 해치웁니다. 두 번째 하위 목표에서는 `injections`와 `subst`를 사용합니다. `subst` 택틱은 등식 `x = t`를 받아 문맥의 가설들과 목표에서 `x`를 `t`로 바꾼 다음, 그 등식을 문맥에서 없앱니다.

우리는 이 공통 패턴을 뽑아낸 `inversion`이라는 편리한 택틱을 정의해 두었습니다. 덕분에 `inductive` 정의를 만들 때마다 역전 보조정리를 일일이 진술하고 증명하는 수고를 덜 수 있습니다. (`inversion`을 어떻게 구현했는지는 이 과정의 범위를 벗어납니다. Lean은 사용자가 자신만의 택틱을 작성하는 데 쓸 수 있는 #link("https://leanprover-community.github.io/lean4-metaprogramming-book/main/01_intro.html")[_메타프로그래밍_ 기능]을 제공하는데, 이 기능은 알고리즘으로 나타낼 수 있는 추론 단계라면 거의 무엇이든 구현할 수 있을 만큼 강력합니다.)

여기서 `inversion` 택틱은 (1) `n = 0`인 첫 번째 경우는 해당하지 않으며 (2) `Even.succ_succ` 경우에 나타나는 `n'`이 `n`과 같아야 한다는 것을 알아낼 수 있습니다.

```lean
example (n : Nat) (h : Even (n + 2)) : Even n := by
  inversion h; assumption
```
],
  "one_not_even": ```lean
example : ¬ Even 1 := by
  intro h; apply Even.inversion at h
  obtain ⟨⟨⟩⟩ | ⟨n', ⟨h₁, h₂⟩⟩ := h
  injections

example : ¬ Even 1 := by
  intro h; inversion h
```,
  "연습문제 inversion_practice": body => exercise(stars: 1, name: "inversion_practice", body),
  "Even.of_add_four": ```lean
theorem Even.of_add_four {n : Nat} (h : Even (n + 4)) : Even n := by
  sorry
```,
  "SSSSev__even": [
#exercise(stars: 1, name: "even5_nonsense")[
다음 결과를 `inversion`을 사용해 증명하세요.

```lean
theorem Even.even5_nonsense (h : Even 5) : 2 + 2 = 9 := by
  sorry
```
]

#link(<lf-Logic>)[Logic] 장에서 보았듯이 동등성(`Eq`)도 그 자체로 귀납적으로 정의된 명제임을 떠올려 봅시다. 그러므로 `inversion`은 동등성 명제에도 사용할 수 있습니다.

`inversion`을 사용해 #link(<lf-Tactics>)[Tactics] 장의 몇몇 정리를 다시 증명할 수 있습니다.

```lean
example (n m o : Nat) (h : [n, m] = [o, o]) : [n] = [m] := by
  inversion h; rfl

example (n : Nat) (h : n + 1 = 0) : 2 + 2 = 5 := by
  inversion h
```

우리가 사용하는 귀납적으로 정의된 명제에 대해서는 `inversion`이 `cases`와 거의 비슷하게 동작합니다. 즉, 가설이 속한 귀납 타입의 생성자들에 대해 경우 분석을 수행합니다. 하지만 인덱스가 있는 명제에 대해 경우 분석을 했더니 인덱스 사이에 _풀 수 없는_ 등식이 생기면, `cases`는 아예 실패하는 반면 `inversion`은 그런 등식을 문맥에 남겨 둡니다.

예를 들어 `cases`는 `h`에 대해 곧바로 실패합니다.

#code-role("error")[```lean
example (n : Nat) (h : Even (n * n)) :
  n * n = 0 ∨ ∃ m, n * n = m + 2 := by
  cases h
```]

#output(severity: "error", ```
Dependent elimination failed: Failed to solve equation
  n.mul n = 0
```)

반면 `inversion`은 등식들을 문맥에 남겨 두므로, 그 등식들을 바로 사용할 수 있습니다.

```lean
example (n : Nat) (h : Even (n * n)) :
  n * n = 0 ∨ ∃ m, n * n = m + 2 := by
  inversion h with
  | zero => left; assumption
  | succ_succ m' _ _ _ => right; exists m'
```

`inversion`을 이해하는 데 유용한 관점을 하나 소개합니다. 귀납적으로 정의된 가설 `h`에 대해 `inversion h`는 먼저 생성자마다 경우를 하나씩 만든 다음, `h`의 타입에 있는 인덱스를 이용해 불가능한 경우를 없애고 남은 경우들을 단순화합니다. 남은 경우들에서는 인덱스에 관한 등식을 풀어 어떤 식의 꼴을 확정하거나 어떤 변수를 치환합니다. 풀 수 없는 등식이 있으면 `inversion`은 그것을 문맥에 남겨 두고, 우리는 증명의 나머지 부분에서 그 등식을 사용할 수 있습니다.

#quiz[
이 목표를 증명하려면 `apply`나 `exact` 말고 어떤 택틱이 더 필요할까요?

#display(```
∀ n, Even (2 + n) → Even n
```)

(A) `inversion`
(B) `inversion`, `injections`
(C) `inversion`, `rw [Nat.add_comm]`
(D) `inversion`, `rw [Nat.add_comm]`, `injections`

#solution[
#code-role("unsaved")[```lean
example (n : Nat) (h : Even (2 + n)) : Even n := by
  rw [Nat.add_comm] at h
  inversion h with | _ h => exact h
```]
]
]
],
  // 증거에 대한 귀납법
  "증거에 대한 귀납법 1": [
위의 `Even.double` 연습문제를 이용하면, 새로운 짝수 개념이 앞의 두 개념으로부터 함의된다는 것을 쉽게 보일 수 있습니다. 사실 #link(<lf-Logic>)[Logic] 장의 `Nat.even_bool_prop`에 의해 앞의 두 개념이 서로 동치라는 것은 이미 알고 있습니다. `Nat.Even`, `Even`, `Nat.even`이 모두 일치함을 보이려면 다음 보조정리만 있으면 됩니다.

`n`에 대한 `cases`나 `induction`으로 진행해 볼 수도 있습니다. 하지만 전제에 `Even`이 언급되어 있으므로 이 전략은 가망이 없어 보입니다. (앞에서 지적했듯이) 귀납 가설이 `n - 1`(이것은 짝수가 _아닙니다_!)에 대해 말하게 되기 때문입니다. 그러니 `Even`에 대한 증거에 먼저 `inversion`을 시도해 보는 편이 나아 보입니다.

#code-role("error")[```lean
example (n : Nat) (h : Even n) : Nat.Even n := by
  inversion h with
  | zero => exists 0 -- 첫 번째 경우는 자명하게 풀립니다.
  | succ_succ n' h' =>
```]

안타깝게도 두 번째 경우는 더 어렵습니다. `∃ n₀, n' + 2 = double n₀`을 보여야 하는데, 쓸 수 있는 가정은 `Even n'`이 성립한다는 `h'`뿐입니다. 다시 말해, 여기서 필요한 것은 바로 지금 증명하려는 결과를 더 작은 증거 `h'`에 적용한 것입니다.
],
  "증거에 대한 귀납법 2": [
증거에 대한 `induction`의 동작은 데이터에 대한 동작과 같습니다. Lean은 그 증거를 만드는 데 쓰였을 수 있는 생성자마다 하위 목표를 하나씩 만들고, 해당 성질이 재귀적으로 나타나는 곳마다 귀납 가설을 하나씩 제공합니다.
],
  "ev_Even": [
```lean
theorem Even.nat_even (n : Nat) (h : Even n) : Nat.Even n := by
  induction h with
  | zero => exists 0 -- (`0 = double 0`은 `exists`가 마지막에 시도하는 `rfl`로 해결됩니다)
  | succ_succ h' ih =>
    let ⟨k, hk⟩ := ih
    exists k + 1; rw [Nat.double_succ, hk]
```

여기서 Lean이 `h`, 즉 `Even`의 정의 안에서 자기 자신이 재귀적으로 나타나는 유일한 곳에 대응하는 `ih`를 만들어 냈음을 볼 수 있습니다. `h'`이 `n'`을 언급하므로, 귀납 가설은 `n`이나 다른 수가 아니라 `n'`에 대해 말합니다.
],
  "ev_Even_iff": ```lean
theorem Even.iff_nat_even (n : Nat) : Even n ↔ Nat.Even n := by
  apply Iff.intro
  · intro h; exact nat_even _ h
  · intro ⟨k, hk⟩; rw [hk]; exact double k
```,
  "ev_sum": [
#exercise(stars: 2, name: "Even.add")[
```lean
theorem Even.add (n m : Nat) (hn : Even n) (hm : Even m) : Even (n + m) := by
  sorry
```
]

#exercise(stars: 3, name: "Even.of_add_left", level: "advanced")[
```lean
theorem Even.of_add_left (n m : Nat) (h : Even (n + m)) (hn : Even n) : Even m := by
  /- 힌트: 여기서 귀납법을 시도해 볼 만한 증거가 두 개 있습니다.
      하나가 통하지 않으면 다른 하나를 시도해 보세요. -/
  sorry
```
]

#exercise(stars: 3, name: "add_of_add_left", optional: true)[
이 연습문제는 귀납법이나 경우 분석 없이도 풀 수 있습니다. 하지만 영리한 `have` 하나와 지루한 재작성이 좀 필요합니다. 힌트: `(n + m) + (n + k)`는 짝수일까요?

```lean
theorem Even.add_of_add_left (n m k : Nat)
    (hₙₘ : Even (n + m))
    (hₙₖ : Even (n + k)) :
    Even (m + k) := by
  sorry
```
]

재귀적으로도, 귀납적으로도 특성화할 수 있는 명제의 또 다른 예로 #link(<lf-Logic>)[Logic] 장에서 정의한 술어 `List.In`이 있습니다. 다시 떠올려 보면, 앞에서 본 재귀적 정의는 다음과 같았습니다.

#code-role("recall")[```lean
def List.In {α : Type} (x : α) (xs : List α) : Prop :=
  match xs with
  | [] => False
  | x' :: xs' => x = x' ∨ In x xs'
```]

이 정의를 다음과 같이 귀납적으로 쓸 수도 있습니다.

```lean
inductive List.In' {α : Type} (x : α) : List α → Prop
  | head {l : List α} : In' x (x :: l)
  | tail {y : α} {l : List α} (h : In' x l) : In' x (y :: l)
```

사실 Lean이 이 명제를 정의하는 방식이 바로 이것입니다. Lean은 이를 `Membership.mem`이라고 부르고 `x ∈ l`로 씁니다. 그 부정 `¬ x ∈ l`은 `x ∉ l`로도 씁니다.

증거에 대한 귀납법을 제대로 이해했는지 확인하기에 좋은 연습문제는 이 두 정의가 동치임을 증명하는 것입니다.

#exercise(stars: 2, name: "in_mem")[
```lean
theorem List.in_iff_mem {α} (x : α) (l : List α) : List.In x l ↔ x ∈ l := by
  sorry
```
]

`∈`의 특성화 보조정리는 `List.mem_nil_iff`와 `List.mem_cons`입니다.
],
  // 여러 개의 귀납 가설
  "isDiagonal": [
#code-role("recall")[```lean
inductive ReflTransGen {α : Type} (r : α → α → Prop) : α → α → Prop where
  | step {x y : α} (h : r x y) : ReflTransGen r x y
  | refl {x : α} : ReflTransGen r x x
  | trans {x y z : α}
    (h₁ : ReflTransGen r x y)
    (h₂ : ReflTransGen r y z) :
    ReflTransGen r x z
```]

타입 `α` 위의 관계가 항등 관계를 세분한 것이면, 즉 `r x y`가 `x = y`를 함의하면, 그 관계를 _대각_ 관계(diagonal relation)라고 합시다.

```lean
def Diagonal {α : Type} (r : α → α → Prop) := ∀ {x y}, r x y → x = y
```
],
  "closure_of_diagonal_is_diagonal": [
```lean
theorem closure_of_diagonal_is_diagonal {α : Type} (r : α → α → Prop)
    (hDiag : Diagonal r) :
    Diagonal (ReflTransGen r) := by
  intro x y h
  induction h with
  | step hr => rw [hDiag hr]
  | refl => rfl
  | trans _ _ ihxy ihyz => rw [ihxy, ihyz]
```

여기서 흥미로운 일이 벌어집니다. 귀납 가설이 `ihxy`와 `ihyz` 두 개입니다! 생각해 보면 그리 이상한 일도 아닙니다. 지금은 `trans` 경우인데, 이 경우에는 재귀적인 구성 요소가 두 개, 즉 `x`를 `y`와 관계 짓는 `hxy`, 그리고 `y`를 `z`와 관계 짓는 `hyz`가 있습니다. 그러니 `hxy`에 대한 귀납 가설과 `hyz`에 대한 귀납 가설이 하나씩 필요할 법하고(실제로도 필요합니다), 여기서는 각각 `ihxy`와 `ihyz`라고 부릅니다. 일반적으로 Lean은 귀납법을 적용하는 타입의 각 생성자에 대해, 재귀적인 전제마다 귀납 가설을 하나씩 만들어 냅니다.
],
  "연습문제 Even'": body => exercise(stars: 4, name: "Even'", level: "advanced", optional: true, body),
  "ev'": ```lean
inductive Even' : Nat → Prop where
  | zero : Even' 0
  | two : Even' 2
  | add {n m : Nat} (h₁ : Even' n) (h₂ : Even' m) : Even' (n + m)
```,
  "Even'.iff_Even": ```lean
theorem Even'.iff_Even n : Even' n ↔ Even n := by
  sorry
```,
  "ev'_ev": none,
  "Perm3_symm": [
#code-role("recall")[```lean
inductive Perm3 {α : Type} : List α → List α → Prop where
  | swap12 {x y z : α} : Perm3 [x, y, z] [y, x, z]
  | swap23 {x y z : α} : Perm3 [x, y, z] [x, z, y]
  | trans {l₁ l₂ l₃ : List α}
    (h₁₂ : Perm3 l₁ l₂)
    (h₂₃ : Perm3 l₂ l₃) :
    Perm3 l₁ l₃
```]

```lean
namespace Perm3

theorem symm {α} (l₁ l₂ : List α)
    (h : Perm3 l₁ l₂) : Perm3 l₂ l₁ := by
  induction h with
  | swap12 => exact swap12
  | swap23 => exact swap23
  | trans _ _ ih₁₂ ih₂₃ =>
    exact trans ih₂₃ ih₁₂
```

여기서 잠시 짚고 넘어가자면, `at` 절을 받는 택틱 가운데 일부는 `at` 뒤에 여러 위치를 함께 나열하여 한꺼번에 대상으로 삼을 수 있으며, 여기에는 `⊢` 기호로 적는 목표도 포함됩니다. 예를 들어 `rw`와 `dsimp`가 모두 이를 지원합니다.

```lean
example (n m : Nat) (h : n + 0 = m) : n = m + 0 := by
  rw [Nat.add_zero] at h ⊢
  assumption
```

특정 대상을 나열하는 대신 `at *`라고 써서 _모든_ 가설과 목표를 대상으로 삼을 수도 있습니다. 다음 연습문제와 관련된 예를 하나 더 보겠습니다.

```lean
example (hIn : x ∈ [1, 2, 3]) : x ∈ [2, 1, 3] := by
  rw [List.mem_cons, List.mem_cons] at *
  exact or_left_comm.mp hIn
```

#exercise(stars: 2, name: "Perm3_In")[
이 증명에서 깊게 중첩된 `cases`와 씨름하고 있다면, `obtain` 택틱을 배운 #link(<lf-Logic>)[Logic] 장을 떠올려 보세요.

```lean
theorem In {α} (x : α) (l₁ l₂ : List α)
    (hPerm : Perm3 l₁ l₂) (hIn : x ∈ l₁) : x ∈ l₂ := by
  sorry
```
]

#exercise(stars: 1, name: "Perm3_NotIn", optional: true)[
```lean
theorem NotIn {α} (x : α) (l₁ l₂ : List α)
    (hPerm : Perm3 l₁ l₂) (hIn : x ∉ l₁) : x ∉ l₂ := by
  sorry
```
]

#exercise(stars: 2, name: "NotPerm3", optional: true)[
무언가가 순열이 _아님_을 증명하는 것은 꽤 까다롭습니다. `Perm3.In` 같은 위의 몇몇 보조정리가 이때 유용할 수 있습니다.

```lean
theorem Not : ¬ Perm3 [1, 2, 3] [1, 2, 4] := by
  sorry
```

```lean
end Perm3
```
]
],
  // 귀납적 관계 연습하기
  "test_le₁": [
```lean
namespace LePlayground
```

=== `Le`에 관한 더 많은 사실 <lf-IndProp--3-1>

이 장의 앞부분에서 본 #link(<lf-le-example>)[`Le` 관계]를 떠올려 봅시다. 아래에 모은 것은 `≤`, `<`, `≥` 관계에 관한 사실과 `Le`와 불리언 함수 `Nat.ble`의 관계에 관한 사실 여러 가지로, 이 과정의 뒷부분에서 필요하게 될 것들입니다. 이 증명들은 지난 몇 절에서 다룬 경우 분석과 귀납법 기법을 연습하기에 좋습니다.

==== `≤`에 관한 사실 <lf-IndProp--3-1-1>

#exercise(stars: 3, name: "le_facts")[
```lean
theorem le_trans (m n k : Nat) (h₁ : m ≤ n) (h₂ : n ≤ k) : m ≤ k := by
  sorry
```

```lean
theorem zero_le (n : Nat) : 0 ≤ n := by
  sorry
```

```lean
theorem succ_le_succ (n m : Nat) (h : n ≤ m) : n + 1 ≤ m + 1 := by
  sorry
```

```lean
theorem le_of_succ_le_succ (n m : Nat) (h : n + 1 ≤ m + 1) : n ≤ m := by
  sorry
```

```lean
theorem le_not_succ_le_self (n : Nat) : ¬ (n + 1 ≤ n) := by
  sorry
```

```lean
theorem le_add_right (n m : Nat) : n ≤ n + m := by
  sorry
```
]

#exercise(stars: 2, name: "le_facts1")[
```lean
theorem le_and_le_of_add_le (n₁ n₂ m : Nat) (h : n₁ + n₂ ≤ m) : n₁ ≤ m ∧ n₂ ≤ m := by
  sorry
```

```lean
theorem le_or_le_of_add_le_add (n m p q : Nat) (h : n + m ≤ p + q) : n ≤ p ∨ m ≤ q := by
  /- 힌트: `n`에 대한 귀납법으로 증명하는 것이 가장 쉬울 것입니다. -/
  sorry
```
]

#exercise(stars: 2, name: "plus_le_facts2")[
```lean
theorem add_le_add_left (n m p : Nat) (h : n ≤ m) : p + n ≤ p + m := by
  sorry
```

```lean
theorem add_le_add_right (n m p : Nat) (h : n ≤ m) : n + p ≤ m + p := by
  sorry
```

```lean
theorem le_add_right_of_le (n m p : Nat) (h : n ≤ m) : n ≤ m + p := by
  sorry
```
]

==== `<`와 `≥`에 관한 사실 <lf-IndProp--3-1-2>
],
  "lt": [
```lean
def Lt (n m : Nat) : Prop := Le (n + 1) m

scoped infix:50 (priority := high) " < " => Lt
```

`≥` 관계는 `≤`를 사용해 정의하므로, `rw`로 그 정의를 펼치면 두 관계 사이를 오갈 수 있습니다.

```lean
def Ge (m n : Nat) : Prop := Le n m

scoped infix:50 (priority := high) " ≥ " => Ge

example (m n : Nat) (h : m ≥ n) : n ≤ m := by
  rw [Ge] at h
  assumption
```

#exercise(stars: 3, name: "lt_facts", optional: true)[
```lean
theorem lt_not_lt_zero (n : Nat) : ¬ n < 0 := by
  intro h
  inversion h
```

```lean
theorem lt_or_ge (n m : Nat) : n < m ∨ n ≥ m := by
  sorry
```

```lean
theorem le_of_lt (n m : Nat) (h : n < m) : n ≤ m := by
  sorry
```

```lean
theorem lt_and_lt_of_add_lt (n₁ n₂ m : Nat) (h : n₁ + n₂ < m) : n₁ < m ∧ n₂ < m := by
  sorry
```
]

==== `Le`와 `Nat.ble`의 관계 <lf-IndProp--3-1-3>

`Le`와 `Nat.ble` 두 정의가 서로 동치라는 것을 떠올려 봅시다(#link(<lf-le-example>)[앞에서] 약속한 대로).

#exercise(stars: 4, name: "ble", optional: true)[
```lean
theorem le_of_ble_eq_true (n m : Nat) (h : Nat.ble n m = true) : n ≤ m := by
  sorry
```

```lean
theorem ble_eq_true_of_le n m (h : n ≤ m) : Nat.ble n m = true := by
  sorry
```

힌트: 다음 두 개는 `induction`을 쓰지 않고도 쉽게 증명할 수 있습니다.

```lean
theorem ble_eq (n m : Nat) : Nat.ble n m = true ↔ n ≤ m := by
  sorry
```

```lean
theorem ble_trans (n m k : Nat) :
    Nat.ble n m = true →
    Nat.ble m k = true →
    Nat.ble n k = true := by
  sorry
```
]

```lean
end LePlayground
```
],
  "연습문제 R_provability": body => exercise(stars: 3, name: "R_provability", manual: true, body),
  "R": [
```lean
namespace RProvability
```

```lean
inductive R : Nat → Nat → Nat → Prop where
  | c1                                               : R  0      0       0
  | c2 {m n k : Nat} (h : R  m       n       k)      : R (m + 1) n      (k + 1)
  | c3 {m n k : Nat} (h : R  m       n       k)      : R  m     (n + 1) (k + 1)
  | c4 {m n k : Nat} (h : R (m + 1) (n + 1) (k + 2)) : R  m      n       k
  | c5 {m n k : Nat} (h : R  m       n       k)      : R  n      m       k
```

1. 다음 명제 중 증명 가능한 것은 무엇일까요?

- `R 1 1 2`
- `R 2 2 6`

2. `R`의 정의에서 생성자 `c5`를 빼면 증명 가능한 명제들의 집합이 달라질까요? 답을 간단히(한 문장으로) 설명하세요.
3. `R`의 정의에서 생성자 `c4`를 빼면 증명 가능한 명제들의 집합이 달라질까요? 답을 간단히(한 문장으로) 설명하세요.
],
  "total_relation": [
#exercise(stars: 3, name: "R_fact", optional: true)[
위의 관계 `R`은 사실 익숙한 함수 하나를 인코딩한 것입니다. 어떤 함수인지 알아낸 다음, 이 동치를 Lean으로 진술하고 증명하세요.

```lean
def funR : Nat → Nat → Nat
  := sorry

theorem funR_iff_R {m n k : Nat} : funR m n = k ↔ R m n k := by
  sorry
```

```lean
end RProvability
```
]

#exercise(stars: 4, name: "subsequence", level: "advanced")[
첫 번째 리스트의 모든 원소가 두 번째 리스트에 같은 순서로 나타나면(사이사이에 다른 원소가 더 끼어 있어도 됩니다) 첫 번째 리스트를 두 번째 리스트의 _부분 수열_(subsequence)이라고 합니다. 예를 들어

#display(```
[1, 2, 3]
```)

은 다음 리스트들 각각의 부분 수열이지만

#display(```
[1, 2, 3]
[1, 1, 1, 2, 2, 3]
[1, 2, 7, 3]
[5, 6, 1, 9, 9, 2, 7, 3, 8]
```)

다음 리스트들 중 어느 것의 부분 수열도 _아닙니다_.

#display(```
[1, 2]
[1, 3]
[5, 6, 2, 1, 7, 3, 8].
```)

- 부분 수열이라는 것이 무슨 뜻인지 담아내는 `List Nat` 위의 귀납적 명제 `Subseq`를 정의하세요. 올바른 방법은 여러 가지입니다. 정의가 위의 긍정적인 예와 부정적인 예 모두에 대해 올바르게 동작하는지 확인해야 하지만, 이를 형식적으로 증명할 필요는 없습니다.
- 부분 수열 관계가 반사적임을, 즉 모든 리스트가 자기 자신의 부분 수열임을 나타내는 `Subseq.refl`을 증명하세요.
- 임의의 리스트 `l₁`, `l₂`, `l₃`에 대해 `l₁`이 `l₂`의 부분 수열이면 `l₁`은 `l₂ ++ l₃`의 부분 수열이기도 하다는 `Subseq.append`를 증명하세요.
- (더 어려움) 부분 수열 관계가 추이적임을, 즉 `l₁`이 `l₂`의 부분 수열이고 `l₂`가 `l₃`의 부분 수열이면 `l₁`은 `l₃`의 부분 수열임을 나타내는 `Subseq.trans`를 증명하세요.

```lean
inductive Subseq : List Nat → List Nat → Prop where
--  여기를 채우세요

namespace Subseq

theorem refl (l : List Nat) : Subseq l l := by
  sorry

theorem append (l₁ l₂ l₃ : List Nat)
    (h : Subseq l₁ l₂) : Subseq l₁ (l₂ ++ l₃) := by
  sorry
```

```lean
theorem trans (l₁ l₂ l₃ : List Nat)
    (h12 : Subseq l₁ l₂)
    (h23 : Subseq l₂ l₃) :
    Subseq l₁ l₃ := by
  /- 힌트: 무엇에 대해 귀납법을 하는지, 그리고 그 밖에 무엇을
     일반화해야 하는지 주의하세요... -/
  sorry

end Subseq
```
]

#exercise(stars: 2, name: "R_provability2", optional: true, manual: true)[
Lean에 다음과 같은 정의를 준다고 합시다.

```lean
namespace RProvability2

inductive R : Nat → List Nat → Prop where
  | c1                                            : R  0      []
  | c2 {n : Nat} {l : List Nat} (h : R  n      l) : R (n + 1) (n :: l)
  | c3 {n : Nat} {l : List Nat} (h : R (n + 1) l) : R  n      l
```

다음 명제 중 증명 가능한 것은 무엇일까요?

- `R 2 [1, 0]`
- `R 1 [1, 2, 1, 0]`
- `R 6 [3, 2, 1, 0]`

```lean
end RProvability2
```
]

#exercise(stars: 2, name: "total_relation", optional: true)[
모든 자연수 쌍 사이에서 성립하는 귀납적 이항 관계 `TotalRelation`을 정의하세요.

```lean
inductive TotalRelation : Nat → Nat → Prop where
  --  여기를 채우세요

theorem total_relation_is_total (n m : Nat) : TotalRelation n m := by
  sorry
```
]

#exercise(stars: 2, name: "empty_relation", optional: true)[
(수에 대해) 절대 성립하지 않는 귀납적 이항 관계 `EmptyRelation`을 정의하세요.

```lean
inductive EmptyRelation : Nat → Nat → Prop where
  --  여기를 채우세요
```

```lean
theorem empty_relation_is_empty (n m : Nat) : ¬ EmptyRelation n m := by
  sorry
```
]
],
  // 추가 연습문제
  "nostutter": none,
  "연습문제 nostutter_defn": body => exercise(stars: 3, name: "nostutter_defn", manual: true, body),
  "NoStutter": [
성질을 귀납적으로 정의하는 것은 이 과정에서 꼭 필요한 중요한 기술입니다. 이 연습문제는 아무 도움 없이 풀어 보세요.

리스트에 같은 원소가 연달아 반복되면 그 리스트가 "말을 더듬는다"(stutter)고 합시다. (이는 중복 원소가 없다는 것과는 다릅니다. 수열 `[1, 4, 1]`에는 원소 `1`이 두 번 나오지만 더듬지는 않습니다.) 성질 `NoStutter l`은 `l`이 더듬지 않는다는 뜻입니다. `NoStutter`의 귀납적 정의를 세우세요.

```lean
inductive NoStutter {α : Type} : List α → Prop where
 --  여기를 채우세요
```
],
  "추가 연습문제 1": [
```lean
example : NoStutter [3, 1, 4, 1, 5, 6] := by
  sorry
  /- 제안하는 증명입니다. 주석을 풀고 고쳐 써 보세요:
    constructor; intro contra; contradiction
    constructor; intro contra; contradiction
    constructor; intro contra; contradiction
    constructor; intro contra; contradiction
    constructor; intro contra; contradiction
    constructor
  -/

example : NoStutter (@List.nil Nat) := by
  sorry
  /- 제안하는 증명입니다. 주석을 풀고 고쳐 써 보세요:
    constructor
  -/

example :  NoStutter [5] := by
  sorry
  /- 제안하는 증명입니다. 주석을 풀고 고쳐 써 보세요:
    constructor
  -/
```

```lean
example : ¬ (NoStutter [3, 1, 1, 4]) := by
  sorry
  /- 제안하는 증명입니다. 주석을 풀고 고쳐 써 보세요:
    intro contra
    inversion contra with
    | cons contra =>
      inversion contra with
      | cons _ h _ => contradiction
  -/
```
],
  "test_nostutter_1": [
#exercise(stars: 4, name: "filter_challenge", level: "advanced")[
#link(<lf-Poly>)[Poly] 장에서 정의한 `filter`가 추상적인 명세에 들어맞음을 증명해 봅시다. 비형식적으로 말로 풀어 쓴 명세는 다음과 같습니다.

`l₁`과 `l₂`의 원소를 모두 똑같이, `l₁`과 `l₂`에서와 같은 순서로 포함하되 그 원소들이 서로 끼워 넣어져 있을 수도 있는 리스트 `l`을 `l₁`과 `l₂`의 "순서 보존 병합"(in-order merge)이라고 합니다. 예를 들어 다음 리스트는

#display(```
[1, 4, 6, 2, 3]
```)

다음 리스트와

#display(```
[1, 6, 2]
```)

다음 리스트의 순서 보존 병합입니다.

#display(```
[4, 3].
```)

이제 타입 `α`, 함수 `test : α → Bool`, 그리고 타입이 `List α`인 리스트 `l`이 있다고 합시다. 또한 `l`이 두 리스트 `l₁`과 `l₂`의 순서 보존 병합이며, `l₁`의 모든 항목은 `test`를 만족하고 `l₂`의 어떤 항목도 `test`를 만족하지 않는다고 합시다. 그러면 `filter test l = l₁`입니다.

먼저 한 리스트가 다른 두 리스트의 병합이라는 것이 무슨 뜻인지 정의하세요. `def`가 아니라 `inductive` 관계로 정의해야 합니다.

```lean
inductive Merge {α : Type} : List α → List α → List α → Prop where
--  여기를 채우세요

theorem merge_filter (α : Type) (test : α → Bool) (l l₁ l₂ : List α)
  (h : Merge l₁ l₂ l)
  (h₁ : l₁.allb test)
  (h₂ : l₂.allb (fun x => !test x)) :
  filter test l = l₁ := by
  sorry
```
]

#exercise(stars: 5, name: "filter_challenge_2", level: "advanced", optional: true)[
`filter`의 동작을 규정하는 또 다른 방법은 다음과 같습니다. `l`의 부분 수열 가운데 모든 원소에 대해 `test`가 `true`로 평가된다는 성질을 가진 것 중에서는 `filter test l`이 가장 깁니다. 이 주장을 형식화하고 증명하세요.
]
],
  "연습문제 palindromes": body => exercise(stars: 4, name: "palindromes", optional: true, body),
  "추가 연습문제 2": [
- 회문이라는 것이 무슨 뜻인지 담아내는 `List α` 위의 귀납적 명제 `Pal`을 정의하세요. (힌트: 경우가 세 개 필요합니다.)
- 다음을 진술하는 `pal_append_reverse`를 증명하세요.

#display(```
∀ l, Pal (l ++ l.reverse).
```)

- 다음을 진술하는 `pal_reverse`를 증명하세요.

#display(```
∀ l, Pal l → l = l.reverse.
```)
],
  "Pal": [
#display(```
∀ l, l = l.reverse → Pal l
```)

```lean
inductive Pal {α : Type} : List α → Prop where
--  여기를 채우세요
```

```lean
example : Pal ([] : List Nat) := by
  sorry
  /- 제안하는 증명입니다. 주석을 풀고 고쳐 써 보세요:
    constructor
  -/

example : Pal [1] := by
  sorry
  /- 제안하는 증명입니다. 주석을 풀고 고쳐 써 보세요:
    constructor
  -/

example : Pal [1, 2, 1] := by
  sorry
  /- 제안하는 증명입니다. 주석을 풀고 고쳐 써 보세요:
    apply Pal.cons_snoc (l := [2])
    constructor
  -/

example : Pal [1, 2, 3, 2, 1] := by
  sorry
  /- 제안하는 증명입니다. 주석을 풀고 고쳐 써 보세요:
    apply Pal.cons_snoc (l := [2, 3, 2])
    apply Pal.cons_snoc (l := [3])
    constructor
  -/
```

```lean
theorem pal_append_reverse (α : Type) (l : List α) :
    Pal (l ++ l.reverse) := by
  sorry
```

```lean
theorem pal_reverse {α : Type} {l : List α} (hp : Pal l) : l = l.reverse := by
  sorry
```
],
  "pal": none,
  "연습문제 NoDup": body => exercise(stars: 4, name: "NoDup", level: "advanced", optional: true, manual: true, body),
  "Disjoint": [
`∈` 성질을 사용해 명제 `Disjoint l₁ l₂`를 정의하세요. 이 명제는 `l₁`과 `l₂`가 공통 원소가 없는 (원소 타입이 `α`인) 리스트일 때 정확히 그때 증명 가능해야 합니다.

```lean
def Disjoint {α : Type} (l₁ l₂ : List α) : Prop :=
  sorry
```

다음으로 `∈` 성질을 사용해 귀납적 명제 `NoDup l`을 정의하세요. 이 명제는 `l`이 모든 원소가 서로 다른 (원소 타입이 `α`인) 리스트일 때 정확히 그때 증명 가능해야 합니다. 예를 들어 `NoDup ([1, 2, 3, 4] : List Nat)`과 `NoDup ([] : List Bool)`은 증명 가능해야 하고, `NoDup ([1, 2, 1] : List Nat)`과 `NoDup ([true, true] : List Bool)`은 증명 가능하지 않아야 합니다.

```lean
inductive NoDup {α : Type} : List α → Prop where
--  여기를 채우세요
```
],
  "manual_grade_for_NoDup_disjoint_etc": none,
  "연습문제 pigeonhole_principle": body => exercise(stars: 5, name: "pigeonhole_principle", level: "advanced", optional: true, body),
  "in_split": [
_비둘기집 원리_(pigeonhole principle)는 개수 세기에 관한 기본적인 사실을 말합니다. `n`개보다 많은 물건을 `n`개의 비둘기집에 나누어 넣으면, 어떤 비둘기집에는 적어도 두 개의 물건이 들어 있어야 한다는 것입니다. 흔히 그렇듯이, 수에 관한 이 겉보기에 자명한 사실을 증명하려면 자명하지 않은 장치가 필요한데, 이제 우리에게는 그만한 장치가 있습니다\...

먼저 쉽고 유용한 보조정리를 증명하세요.

```lean
theorem List.mem_split {α : Type} {x : α} {l : List α} (hin : x ∈ l) :
    ∃ l₁ l₂, l = l₁ ++ x :: l₂ := by
  sorry
```

이제 `Repeats l`이 `l`에 반복되는 원소가 적어도 하나 있음을 단언하도록 성질 `Repeats`를 정의하세요.

```lean
inductive Repeats {α : Type} : List α → Prop where
  --  여기를 채우세요
```
],
  "pigeonhole_principle": [
배중률을 사용해 `∈` 성질이 결정 가능함을, 즉 `∀ x l, (x ∈ l) ∨ ¬ (x ∈ l)`임을 보이면 이 증명이 훨씬 쉬워집니다. #link(<lf-Logic>)[Logic] 장에서 본 `by_cases` 택틱을 떠올려 보세요!

```lean
open LePlayground in
theorem pigeonhole_principle {α : Type} {l₁ l₂ : List α}
    (hin : ∀ x, x ∈ l₁ → x ∈ l₂)
    (hlen : l₂.length < l₁.length) :
    Repeats l₁ := by
  sorry
```
],
  "string": none,
)

#indprop(..side(ids, parts, tokens: tokens))

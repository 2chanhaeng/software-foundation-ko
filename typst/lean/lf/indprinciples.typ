// IndPrinciples: 귀납 원리: 이 판의 몫. 본문은 /common/lf/indprinciples.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/lf/indprinciples.typ": indprinciples
#show: chapter

#let ids = (
  "IndPrinciples": <lf-IndPrinciples>,
  "기초": <lf-IndPrinciples--1>,
  "다형성": <lf-IndPrinciples--2>,
  "귀납 가설": <lf-IndPrinciples--3>,
  "induction 택틱 더 알아보기": <lf-IndPrinciples--4>,
  "명제에 대한 귀납 원리": <lf-IndPrinciples--5>,
  "명제에 대한 귀납 원리의 또 다른 형태 (선택 사항)": <lf-IndPrinciples--6>,
  "귀납법에 의한 형식적 증명과 비형식적 증명": <lf-IndPrinciples--7>,
  "귀납적으로 정의된 집합에 대한 귀납법": <lf-IndPrinciples--7-1>,
  "귀납적으로 정의된 명제에 대한 귀납법": <lf-IndPrinciples--7-2>,
  "귀납법을 위한 명시적 증명 객체": <lf-IndPrinciples--8>,
  "Induction": <lf-Induction>,
  "IndProp": <lf-IndProp>,
)

#let tokens = (
  "Inductive": (body: [`inductive`], batchim: false),
  "t": (body: [`T`], batchim: false),
  "t_ind": (body: [`T.rec`], batchim: true),
  "nat_ind": (body: [`Nat.rec`], batchim: true),
  "x₁:a₁": (body: [`(x₁ : a₁)`], batchim: true, rieul: true),
  "xn:an": (body: [`(xn : an)`], batchim: true),
  "natlist": (body: [`NatList`], batchim: false),
  "booltree": (body: [`BoolTree`], batchim: false),
  "booltree_ind_type": (body: [`BoolTree.IndType`], batchim: true),
  "X": (body: [`α`], batchim: false),
  "list": (body: [`List`], batchim: false),
  "list X": (body: [`List α`], batchim: false),
  "list_ind": (body: [`List.rec`], batchim: true),
  "foo'": (body: [`Foo'`], batchim: true),
  "nat": (body: [`Nat`], batchim: true),
  "mul_0_r": (body: [`Nat.zero_mul`], batchim: true, rieul: true),
  "∀ n, n × 0 = 0": (body: [`∀ n, 0 * n = 0`], batchim: true),
  "P_m0r": (body: [`PZeroMul`], batchim: true, rieul: true),
  "O": (body: [`0`], batchim: true),
  "(S n')": (body: [`(n' + 1)`], batchim: true),
  "intros": (body: [`intro`], batchim: false),
  "plus": (body: [`Nat.add`], batchim: false),
  "mul_0_r''": (body: [`zero_mul''`], batchim: true),
  "Definition": (body: [`def`], batchim: false),
  "ev": (body: [`Even`], batchim: true),
  "ev_ind": (body: [`Even.rec`], batchim: true),
  "ev'": (body: [`Even'`], batchim: true),
  "even": (body: [`Even`], batchim: true),
  "ev_0": (body: [`Even.zero`], batchim: false),
  "S (S m)": (body: [`m + 2`], batchim: false),
  "ev_SS m E": (body: [`Even.succ_succ E`], batchim: false),
  "n:S": (body: [`n : S`], batchim: false),
  "length l'": (body: [`l'.length`], batchim: false),
  "le_n": (body: [`Nat.le.refl`], batchim: true, rieul: true),
  "le_S": (body: [`Nat.le.step`], batchim: true),
  "S o'": (body: [`o' + 1`], batchim: true),
)

#let parts = (
  // IndPrinciples
  "IndPrinciples 1": [
새로운 `inductive` 데이터 타입을 선언할 때마다 Lean은 그 타입에 대한 _귀납 원리_를 자동으로 만들어 냅니다. Lean에서 이 귀납 원리는 _재귀자(recursor)_라고 부르는 상수입니다. `T`가 귀납적으로 정의되어 있다면 그에 대응하는 재귀자의 이름은 `T.rec`입니다. 재귀자는 다른 정리와 마찬가지로 `#check`로 그 타입을 볼 수 있고 `apply`나 `exact`로 쓸 수 있습니다. 다만 증명을 거쳐 얻은 정리가 아니라, `inductive` 선언과 함께 Lean의 커널이 직접 받아들이는 원시 상수입니다. 이 차이는 이 장의 끝 무렵에 다시 살펴봅니다.
],
  // 기초
  "기초 1": [
```lean
namespace IndPrinciples

#check @Nat.rec
```

#output(severity: "information", ```
@Nat.rec : {motive : Nat → Sort u_1} → motive Nat.zero → ((n : Nat) → motive n → motive n.succ) → (t : Nat) → motive t
```)
],
  "기초 2": [
먼저 `motive`의 타입 `Nat → Sort u_1`을 봅시다. `Sort u_1`은 `Prop`일 수도 있고 `Type`일 수도 있다는 뜻입니다. Lean은 성질을 증명하는 데 쓰는 귀납 원리와 함수를 정의하는 데 쓰는 재귀 원리를 따로 만들지 않고, 둘 다 이 재귀자 하나로 나타냅니다. 이 장에서는 `motive`가 `Prop`으로 가는 경우, 곧 재귀자를 귀납 원리로 쓰는 경우만 다룹니다. 또 `Nat.zero`는 `0`이고 `n.succ`는 `n + 1`입니다.

이제 말로 풀어 보면 이렇습니다. `motive`가 자연수의 성질이라고 합시다(즉, 모든 `n`에 대해 `motive n`이 `Prop`입니다). 모든 `n`에 대해 `motive n`이 성립함을 보이려면 다음을 보이는 것으로 충분합니다.

- `Nat.zero`, 곧 `0`에 대해 `motive`가 성립한다.
- 임의의 `n`에 대해, `n`에 대해 `motive`가 성립하면 `n.succ`, 곧 `n + 1`에 대해서도 `motive`가 성립한다.
],
  "mul_0_r'": ```lean
theorem zero_mul' : ∀ n : Nat, 0 * n = 0 := by
  apply Nat.rec
  · -- n = 0
    rfl
  · -- n = n' + 1
    intro n' ih
    rw [Nat.mul_succ, ih]
```,
  "기초 3": [
첫째, 증명의 귀납 단계(`succ` 경우)에서 `induction`이 자동으로 해 주던 약간의 뒷정리(`intro`)를 손으로 직접 해야 합니다.
],
  "기초 4": [
둘째, `Nat.rec`을 적용하기 전에 `n`을 문맥으로 도입하지 않습니다. `Nat.rec`의 결론은 양화된 식이고, `apply`는 이 결론을 양화사까지 포함해 목표와 맞추어 보면서 `motive`가 무엇인지 알아내기 때문입니다. 여기서는 목표가 `∀ n : Nat, 0 * n = 0`이므로 `motive`는 `fun n => 0 * n = 0`이 됩니다. 반면 `induction` 택틱은 문맥에 있는 변수에 대해 동작하며, `motive`도 스스로 만들어 냅니다.
],
  "기초 5": [
셋째, `apply`를 쓸 때는 귀납 원리의 이름을 손으로 적어 줘야 했지만, `induction`은 그것을 스스로 알아냅니다. 덧붙이자면 `Nat`에 대해 `induction`이 쓰는 것은 `Nat.rec` 자체가 아니라, `Nat.zero`와 `n.succ` 대신 `0`과 `n + 1`로 진술된 그 변형 `Nat.recAux`입니다. 그래서 `induction`이 만드는 하위 목표에는 `0`과 `n + 1`이 나타나고, `apply Nat.rec`이 만드는 하위 목표에는 `Nat.zero`와 `n.succ`가 나타납니다.
],
  "연습문제 plus_one_r'": body => exercise(stars: 2, name: "one_add'", body),
  "plus_one_r'": ```lean
theorem one_add' : ∀ n : Nat, 1 + n = n + 1 := by
  sorry
```,
  "기초 6": [
이렇게 만들어진 원리들은 비슷한 패턴을 따릅니다. 생성자 `c₁` \... `cn`을 가진 타입 `T`를 정의하면, Lean은 다음과 같은 모양의 재귀자를 만들어 냅니다.
],
  "기초 7": code-role("display")[```lean
@T.rec : {motive : T → Sort u_1} →
  ... case for c₁ ... →
  ... case for c₂ ... → ...
  ... case for cn ... →
  (t : T) → motive t
```],
  "time": [
```lean
inductive Time : Type where
  | day
  | night

#check @Time.rec
```

#output(severity: "information", ```
@Time.rec : {motive : Time → Sort u_1} → motive Time.day → motive Time.night → (t : Time) → motive t
```)
],
  "연습문제 rgb": body => exercise(stars: 1, name: "RGB", optional: true, body),
  "rgb": ```lean
inductive RGB : Type where
  | red
  | green
  | blue

#check @RGB.rec
```,
  "natlist": [
```lean
inductive NatList : Type where
  | nil
  | cons (n : Nat) (l : NatList)

#check @NatList.rec
```

#output(severity: "information", ```
@NatList.rec : {motive : NatList → Sort u_1} →
  motive NatList.nil → ((n : Nat) → (l : NatList) → motive l → motive (NatList.cons n l)) → (t : NatList) → motive t
```)
],
  "기초 8": code-role("display")[```lean
"motive holds of c"
```],
  "기초 9": code-role("display")[```lean
"For all (x₁ : a₁) ... (xn : an),
    if [motive] holds of each of the arguments of type [T],
    then [motive] holds of [c x₁ ... xn]"
```],
  "기초 10": [
Lean에서는 이 설명이 그대로 들어맞습니다. 생성자의 인자가 모두 먼저 양화되고, 타입이 `T`인 인자마다 그 인자에 대해 `motive`가 성립한다는 가정이 그 뒤에 차례로 나옵니다.
],
  "natlist'": ```lean
inductive NatList' : Type where
  | nil
  | snoc (l : NatList') (n : Nat)
```,
  "기초 11": [
이번에는 `l`이 `n`보다 앞에 오지만, `snoc`에 대한 재귀자의 경우는 앞에서 본 `cons`의 경우와 같은 모양입니다. 귀납 가설 `motive l`은 여전히 두 인자 뒤에 나옵니다.
],
  "기초 12": [
```lean
#check @NatList'.rec
```

#output(severity: "information", ```
@NatList'.rec : {motive : NatList' → Sort u_1} →
  motive NatList'.nil → ((l : NatList') → (n : Nat) → motive l → motive (l.snoc n)) → (t : NatList') → motive t
```)
],
  "연습문제 booltree_ind": body => exercise(stars: 2, name: "BoolTree.rec", body),
  "booltree": ```lean
inductive BoolTree : Type where
  | empty
  | leaf (b : Bool)
  | branch (b : Bool) (t₁ t₂ : BoolTree)
```,
  "booltree_property_type": ```lean
namespace BoolTree

def PropertyType : Type := BoolTree → Prop

def BaseCase (P : PropertyType) : Prop := sorry

def LeafCase (P : PropertyType) : Prop := sorry

def BranchCase (P : PropertyType) : Prop := sorry

def IndType : Prop :=
  ∀ (P : PropertyType),
    BaseCase P →
    LeafCase P →
    BranchCase P →
    ∀ (b : BoolTree), P b
```,
  "기초 13": [
이제 다음 정리를 증명해서 답이 맞는지 확인하세요. 답이 맞다면 택틱 하나, 곧 `exact @BoolTree.rec`만으로 증명을 끝낼 수 있습니다. 자동으로 만들어진 재귀자 `BoolTree.rec`에서 `motive`를 `Prop`으로 가는 성질로 잡으면 방금 여러분이 정의한 것과 같은 타입이 되기 때문에 이렇게 할 수 있습니다. (`@`를 빼고 `exact BoolTree.rec`이라고 쓰면 Lean은 재귀자에 인자가 모자란다는 오류를 냅니다.)
],
  "booltree_ind_type_correct": ```lean
theorem indType_correct : IndType := by
  sorry

end BoolTree
```,
  "연습문제 toy_ind": body => exercise(stars: 2, name: "Toy.rec", body),
  "기초 14": code-role("display")[```lean
@Toy.rec : {motive : Toy → Sort u_1} →
  ((b : Bool) → motive (Toy.con1 b)) →
  ((n : Nat) → (t : Toy) → motive t → motive (Toy.con2 n t)) →
  (t : Toy) → motive t
```],
  "Toy": ```lean
inductive Toy : Type where
  --  여기를 채우세요
```,
  "기초 15": [
다음 정리를 증명해서 여러분의 정의가 올바름을 보이세요. `exists`로 `f`와 `g`를 여러분이 만든 두 생성자로 인스턴스화한 다음, 곧바로 `exact @Toy.rec`로 증명을 끝낼 수 있어야 합니다. 앞의 연습문제와 마찬가지로, 자동으로 만들어진 재귀자 `Toy.rec`에서 `motive`를 `Prop`으로 가는 성질로 잡으면 같은 타입이 되기 때문에 이렇게 할 수 있습니다.
],
  "Toy_correct": ```lean
theorem Toy.correct : ∃ (f : Bool → Toy) (g : Nat → Toy → Toy),
    ∀ P : Toy → Prop,
      (∀ b : Bool, P (f b)) →
      (∀ (n : Nat) (t : Toy), P t → P (g n t)) →
      ∀ t : Toy, P t := by
  sorry
```,
  // 다형성
  "list": code-role("recall")[```lean
inductive List (α : Type u) where
  | nil : List α
  | cons (head : α) (tail : List α) : List α
```],
  "다형성 1": [
```lean
#check @List.rec
```

#output(severity: "information", ```
@List.rec : {α : Type u_2} →
  {motive : List α → Sort u_1} →
    motive [] → ((head : α) → (tail : List α) → motive tail → motive (head :: tail)) → (t : List α) → motive t
```)
],
  "연습문제 tree": body => exercise(stars: 1, name: "Tree", optional: true, body),
  "tree": ```lean
inductive Tree (α : Type) : Type where
  | leaf (x : α)
  | node (t₁ t₂ : Tree α)

#check @Tree.rec
```,
  "연습문제 mytype": body => exercise(stars: 1, name: "MyType", optional: true, body),
  "다형성 2": code-role("display")[```lean
@MyType.rec : {α : Type} → {motive : MyType α → Sort u_1} →
  ((x : α) → motive (MyType.constr1 x)) →
  ((n : Nat) → motive (MyType.constr2 n)) →
  ((m : MyType α) → (n : Nat) → motive m → motive (MyType.constr3 m n)) →
  (t : MyType α) → motive t
```],
  "연습문제 foo": body => exercise(stars: 1, name: "Foo", optional: true, body),
  "다형성 3": code-role("display")[```lean
@Foo.rec : {α β : Type} → {motive : Foo α β → Sort u_1} →
  ((x : α) → motive (Foo.bar x)) →
  ((y : β) → motive (Foo.baz y)) →
  ((f₁ : Nat → Foo α β) → ((n : Nat) → motive (f₁ n)) → motive (Foo.quux f₁)) →
  (t : Foo α β) → motive t
```],
  "연습문제 foo'": body => exercise(stars: 1, name: "Foo'", optional: true, body),
  "foo'": ```lean
inductive Foo' (α : Type) : Type where
  | c₁ (l : List α) (f : Foo' α)
  | c₂
```,
  "다형성 4": code-role("display")[```lean
@Foo'.rec : {α : Type} → {motive : Foo' α → Sort u_1} →
  ((l : List α) → (f : Foo' α) →
        _______________________ →
        _______________________   ) →
  ___________________________________________ →
  (t : Foo' α) → ________________________
```],
  // 귀납 가설
  "귀납 가설 1": code-role("display")[```lean
∀ P : Nat → Prop,
  P 0 →
  (∀ n : Nat, P n → P (n + 1)) →
  ∀ n : Nat, P n
```],
  "P_m0r": ```lean
def PZeroMul (n : Nat) : Prop :=
  0 * n = 0
```,
  "P_m0r'": ```lean
def PZeroMul' : Nat → Prop :=
  fun (n : Nat) => 0 * n = 0
```,
  "mul_0_r''": ```lean
theorem zero_mul'' : ∀ n : Nat, PZeroMul n := by
  apply Nat.rec
  · -- n = 0
    rfl
  · -- n = n' + 1
    -- 이 시점의 증명 상태를 눈여겨보세요!
    intro n ih
    unfold PZeroMul at ih
    unfold PZeroMul
    rw [Nat.mul_succ, ih]
```,
  "귀납 가설 2": [
이렇게 이름을 따로 붙이는 단계는 평소 증명에서 하는 일은 아니지만, 한두 가지 예에서 명시적으로 해 보면 귀납 가설이 정확히 무엇인지 볼 수 있어서 유용합니다. `∀ n, PZeroMul n`을 `n`에 대한 귀납법으로(`induction`을 쓰든 `apply Nat.rec`을 쓰든) 증명하면, 첫 번째 하위 목표에서는 `PZeroMul 0`("0에 대해 `P`가 성립한다")을 증명해야 하고, 두 번째 하위 목표에서는 `∀ n', PZeroMul n' → PZeroMul (n' + 1)`(즉, "`n'`에 대해 `P`가 성립하면 `n' + 1`에 대해서도 성립한다", 더 멋지게 말하면 "`P`는 후자 함수 `Nat.succ`에 의해 보존된다")를 증명해야 합니다. (`apply Nat.rec`을 쓰면 하위 목표에 `0`과 `n' + 1` 대신 `Nat.zero`와 `n'.succ`가 나타나지만 뜻은 같습니다.) _귀납 가설_은 바로 이 뒤쪽 함의의 전제, 즉 `n'`에 대해 `P`가 성립한다는 가정이며, `n' + 1`에 대해 `P`가 성립함을 증명할 때 이 가정을 쓸 수 있습니다.
],
  // induction 택틱 더 알아보기
  "add_assoc'": ```lean
theorem add_assoc' : ∀ n m p : Nat, n + (m + p) = (n + m) + p := by
  -- ...먼저 세 변수를 모두 문맥으로 도입합니다.
  --    이는 "임의의 n, m,
  --    p를 생각해 보자..."라고 말하는 것과 같습니다.
  intro n m p
  -- ...이제 induction 택틱을 써서 _모든_ p에 대해
  --    P p(즉, n + (m + p) = (n + m) + p)를 증명하고,
  --    따라서 지금 문맥에 있는 특정한 p에 대해서도
  --    증명합니다.
  induction p with
  | zero => rfl
  | succ p' ih => rw [Nat.add_succ, Nat.add_succ, Nat.add_succ, ih]
```,
  "induction 택틱 더 알아보기 1": [
하지만 목표 안에서 양화된 변수에 `induction`을 바로 적용할 수는 없습니다. Lean의 `induction`은 문맥에 있는 변수에만 쓸 수 있으므로, 그런 변수는 먼저 `intro`로 문맥에 도입해야 합니다.
],
  "add_comm'": [
#code-role("error")[```lean
theorem add_comm' : ∀ n m : Nat, n + m = m + n := by
  induction n
```]

#output(severity: "error", ```
Unknown identifier `n`
```)

```lean
theorem add_comm' : ∀ n m : Nat, n + m = m + n := by
  intro n
  induction n with
  | zero =>
    intro m
    rw [Nat.zero_add, Nat.add_zero]
  | succ n' ih =>
    intro m
    rw [Nat.succ_add, ih, Nat.add_succ]
```
],
  "induction 택틱 더 알아보기 2": [
목표에서 다른 양화사들 _뒤에_ 양화된 변수에 대해 귀납법을 쓰려면, 그 앞의 양화사들이 속박하는 변수들까지 모두 `intro`로 문맥에 도입한 다음 `induction`을 해야 합니다.
],
  "add_comm''": ```lean
theorem add_comm'' : ∀ n m : Nat, n + m = m + n := by
  -- 이번에는 n 대신 m에 대해 귀납법을 써 봅시다...
  intro n m -- n과 m을 모두 직접 문맥에 도입해야 합니다
  induction m with
  | zero => rw [Nat.zero_add, Nat.add_zero]
  | succ m' ih => rw [Nat.add_succ, ih, Nat.succ_add]
```,
  "연습문제 plus_explicit_prop": body => exercise(stars: 1, name: "plus_explicit_prop", optional: true, body),
  "induction 택틱 더 알아보기 3": ```lean
--  여기를 채우세요
```,
  // 명제에 대한 귀납 원리
  "ev": [
```lean
#print Even
```

#output(severity: "information", ```
inductive Even : Nat → Prop
number of parameters: 0
constructors:
Even.zero : Even 0
Even.succ_succ : ∀ {n : Nat}, Even n → Even (n + 2)
```)

```lean
#check @Even.rec
```

#output(severity: "information", ```
@Even.rec : ∀ {motive : (a : Nat) → Even a → Prop},
  motive 0 Even.zero → (∀ {n : Nat} (h : Even n), motive n h → motive (n + 2) ⋯) → ∀ {a : Nat} (t : Even a), motive a t
```)
],
  "명제에 대한 귀납 원리 1": [
`Even.rec`의 `motive`는 수 `a`뿐 아니라 `a`가 짝수라는 증거 `t`도 인자로 받습니다. 이 점은 이 장 뒤쪽의 선택 절에서 다시 살펴보기로 하고, 지금은 증거를 무시하는 `motive`, 곧 어떤 성질 `P`에 대해 `fun n _ => P n`인 `motive`만 생각합시다. 그러면 `Even.rec`을 말로 풀어 이렇게 읽을 수 있습니다. `P`가 자연수의 성질이라고 합시다. `n`이 짝수일 때마다 `P n`이 성립함을 보이려면 다음을 보이는 것으로 충분합니다.

- `0`에 대해 `P`가 성립한다.
- 임의의 `n`에 대해, `n`이 짝수이고 `n`에 대해 `P`가 성립하면 `n + 2`에 대해서도 `P`가 성립한다.
],
  "ev'": ```lean
inductive Even' : Nat → Prop where
  | zero : Even' 0
  | two : Even' 2
  | add {n m : Nat} (h₁ : Even' n) (h₂ : Even' m) : Even' (n + m)

theorem even'_of_even : ∀ n : Nat, Even n → Even' n := by
  apply Even.rec
  · -- Even.zero
    apply Even'.zero
  · -- Even.succ_succ
    intro m hm ih
    apply Even'.add
    · apply ih
    · apply Even'.two
```,
  "명제에 대한 귀납 원리 2": [
`inductive` 정의를 정확히 어떤 형태로 쓰느냐에 따라 Lean이 만들어 내는 귀납 원리가 달라질 수 있습니다. (다만 Lean은 아래 `Le₁`의 첫 번째 인자처럼 모든 생성자에서 똑같은 변수로 쓰이는 인자를 알아서 매개변수로 바꾸어 줍니다. 여기서는 그 차이를 보기 위해 `set_option inductive.autoPromoteIndices false in`으로 이 기능을 끕니다.)
],
  "le₁": ```lean
set_option inductive.autoPromoteIndices false in
inductive Le₁ : Nat → Nat → Prop where
  | refl (n : Nat) : Le₁ n n
  | step (n m : Nat) (h : Le₁ n m) : Le₁ n (m + 1)

scoped infix:50 " ≤₁ " => Le₁
```,
  "le₂": ```lean
inductive Le₂ (n : Nat) : Nat → Prop where
  | refl : Le₂ n n
  | step (m : Nat) (h : Le₂ n m) : Le₂ n (m + 1)

scoped infix:50 " ≤₂ " => Le₂
```,
  "명제에 대한 귀납 원리 3": [
```lean
#check @Le₁.rec
#check @Le₂.rec
```

#output(severity: "information", ```
@Le₁.rec : ∀ {motive : (a a_1 : Nat) → a ≤₁ a_1 → Prop},
  (∀ (n : Nat), motive n n ⋯) →
    (∀ (n m : Nat) (h : n ≤₁ m), motive n m h → motive n (m + 1) ⋯) → ∀ {a a_1 : Nat} (t : a ≤₁ a_1), motive a a_1 t
```)

#output(severity: "information", ```
@Le₂.rec : ∀ {n : Nat} {motive : (a : Nat) → n ≤₂ a → Prop},
  motive n ⋯ → (∀ (m : Nat) (h : n ≤₂ m), motive m h → motive (m + 1) ⋯) → ∀ {a : Nat} (t : n ≤₂ a), motive a t
```)
],
  // 명제에 대한 귀납 원리의 또 다른 형태 (선택 사항)
  "명제에 대한 귀납 원리의 또 다른 형태 (선택 사항) 1": [
앞에서 본 것처럼, Lean이 `Even`에 대해 만들어 낸 귀납 원리 `Even.rec`은 자연수 `n`뿐 아니라 `n`이 짝수라는 증거에 대해서도 매개변수화되어 있습니다. `motive`를 `P`라고 부르고 생략된 증명 `⋯`을 풀어 쓰면 다음과 같습니다.
],
  "명제에 대한 귀납 원리의 또 다른 형태 (선택 사항) 2": code-role("display")[```lean
∀ {P : (n : Nat) → Even n → Prop},
  P 0 Even.zero →
  (∀ {m : Nat} (E : Even m),
    P m E → P (m + 2) (Even.succ_succ E)) →
  ∀ {n : Nat} (E : Even n), P n E
```],
  "명제에 대한 귀납 원리의 또 다른 형태 (선택 사항) 3": [
이는 우리가 보통 필요로 하거나 원하는 것보다 지나치게 유연합니다. 이 원리는 짝수라는 _증거_의 성질이 들어간 논리적 단언을 증명하는 방법을 제공하지만, 우리가 정말로 관심을 두는 것은 짝수인 _수_의 성질을 증명하는 일입니다. 우리가 관심 있는 것은 증거에 대한 단언이 아니라 수에 대한 단언입니다. 그럴 때는 증거를 무시하는 `P`를 고르면 됩니다. 그러면 `n`에 대해서만 매개변수화된 명제 `P`를 증명하는 귀납 원리, 그리고 그 결론이 모든 짝수 `n`에 대해 `P`를 확립하는 귀납 원리를 얻습니다.
],
  "명제에 대한 귀납 원리의 또 다른 형태 (선택 사항) 4": code-role("display")[```lean
∀ P : Nat → Prop,
  ... →
∀ n : Nat,
  Even n → P n
```],
  "명제에 대한 귀납 원리의 또 다른 형태 (선택 사항) 5": [
Lean은 이 단순한 원리를 따로 만들지 않고 더 일반적인 `Even.rec` 하나만 만들어 둡니다. 하지만 `induction` 택틱은 목표에 증거가 나타나지 않으면 증거를 무시하는 `motive`를 알아서 고르고, `apply Even.rec`도 앞의 `even'_of_even`에서처럼 목표로부터 그런 `motive`를 찾아내므로, 보통은 이 차이를 신경 쓸 일이 없습니다.
],
  // 귀납법에 의한 형식적 증명과 비형식적 증명
  // 귀납적으로 정의된 집합에 대한 귀납법
  "귀납적으로 정의된 집합에 대한 귀납법 1": [_정리_: 모든 타입 `α`, 리스트 `l : List α`, 수 `n`에 대해, `l.length = n`이면 `nth? l (n + 1) = none`입니다.],
  "귀납적으로 정의된 집합에 대한 귀납법 2": [_증명_: `l`에 대한 귀납법으로 증명합니다.],
  "귀납적으로 정의된 집합에 대한 귀납법 3": [`l = []`라고 합시다. 모든 수 `n`에 대해, `[].length = n`이면 `nth? [] (n + 1) = none`임을 보여야 합니다.],
  "귀납적으로 정의된 집합에 대한 귀납법 4": [이는 `nth?`의 정의로부터 곧바로 나옵니다.],
  "귀납적으로 정의된 집합에 대한 귀납법 5": [어떤 `x`와 `l'`에 대해 `l = x :: l'`이라고 합시다. 여기서 임의의 수 `n'`에 대해 `l'.length = n'`이면 `nth? l' (n' + 1) = none`입니다. 모든 `n`에 대해, `(x :: l').length = n`이면 `nth? (x :: l') (n + 1) = none`임을 보여야 합니다.],
  "귀납적으로 정의된 집합에 대한 귀납법 6": [`n`을 `l.length = n`인 수라고 합시다.],
  "귀납적으로 정의된 집합에 대한 귀납법 7": code-role("display")[```lean
l.length = (x :: l').length = l'.length + 1,
```],
  "귀납적으로 정의된 집합에 대한 귀납법 8": code-role("display")[```lean
nth? l' (l'.length + 1) = none.
```],
  // 귀납적으로 정의된 명제에 대한 귀납법
  // 귀납법을 위한 명시적 증명 객체
  "귀납법을 위한 명시적 증명 객체 1": [
`Nat`의 `inductive` 선언으로부터 Lean이 자동으로 만들어 주는 자연수에 대한 귀납 원리를 다시 떠올려 봅시다.
],
  "귀납법을 위한 명시적 증명 객체 2": [
```lean
#check @Nat.rec
```

#output(severity: "information", ```
@Nat.rec : {motive : Nat → Sort u_1} → motive Nat.zero → ((n : Nat) → motive n → motive n.succ) → (t : Nat) → motive t
```)
],
  "귀납법을 위한 명시적 증명 객체 3": [
이 귀납 원리에는 들여다볼 증명이 없습니다. 장의 처음에서 말했듯이 `Nat.rec`은 증명을 거쳐 얻은 보조정리가 아니라 `inductive` 선언과 함께 커널이 받아들이는 원시 상수이기 때문입니다. `#print`로 들여다보면 증명 항 대신 _계산 규칙_이 나옵니다\...
],
  "귀납법을 위한 명시적 증명 객체 4": [
```lean
#print Nat.rec
```

#output(severity: "information", ```
recursor Nat.rec.{u} {motive : Nat → Sort u} (zero : motive Nat.zero) (succ : (n : Nat) → motive n → motive n.succ)
  (t : Nat) : motive t
number of parameters: 0
number of motives: 1 (position 1)
number of minor premises: 2 (positions 2–3)
number of indices: 0
major premise position: 4
rules:
  Nat.rec zero succ Nat.zero
    ==> zero
  Nat.rec zero succ n.succ
    ==> succ n (Nat.rec zero succ n)
```)
],
  "귀납법을 위한 명시적 증명 객체 5": [
두 규칙은 `Nat.rec`을 `Nat.zero`에 적용하면 `zero`를 돌려주고, `n.succ`에 적용하면 `n`에 대한 결과에 `succ`를 적용한다고 말합니다. 그렇다면 이 규칙을 그대로 따르는 재귀 함수를 써서 같은 귀납 원리를 직접 증명할 수도 있습니다.
],
  "build_proof": ```lean
theorem build_proof (P : Nat → Prop) (evPO : P 0)
    (evPS : ∀ n : Nat, P n → P (n + 1)) (n : Nat) : P n :=
  match n with
  | 0 => evPO
  | k + 1 => evPS k (build_proof P evPO evPS k)

theorem nat_ind_tidy (P : Nat → Prop) (evPO : P 0)
    (evPS : ∀ n : Nat, P n → P (n + 1)) (n : Nat) : P n :=
  build_proof P evPO evPS n
```,
  "귀납법을 위한 명시적 증명 객체 6": [
`build_proof`는 다음과 같이 읽을 수 있습니다. 0에 대해 `P`가 성립한다는 증거 `evPO`와 `∀ n : Nat, P n → P (n + 1)`이라는 증거 `evPS`가 있다고 합시다. 그러면 `n`에 대해 패턴 매칭을 하는 재귀 함수 `build_proof`를 써서 임의의 자연수 `n`에 대해 `P`가 성립함을 증명할 수 있습니다.

- `n`이 0이면 `build_proof`는 `P n`이 성립함을 보이기 위해 `evPO`를 반환합니다.
- `n`이 `k + 1`이면 `build_proof`는 `k`에 대해 자기 자신을 재귀적으로 적용해 `P k`가 성립한다는 증거를 얻습니다. 그런 다음 그 증거에 `evPS`를 적용해 `P (k + 1)`이 성립함을 보입니다.
],
  "귀납법을 위한 명시적 증명 객체 7": [
Lean에서는 방향이 반대입니다. `Nat.rec`이 원시 상수이고, `build_proof`처럼 `match`와 재귀 호출로 쓴 정의는 정교화기가 `Nat.rec`을 바탕으로 한 항으로 옮깁니다. `#print build_proof`를 해 보면 재귀 호출 대신 `Nat.brecOn`이 나타나는데, `Nat.brecOn`은 `Nat.rec`으로 정의된 함수입니다.
],
  "귀납법을 위한 명시적 증명 객체 8": [
평소의 `induction` 택틱의 변형인 `induction` `...` `using` `...`을 쓰면 자동으로 만들어진 귀납 원리 대신 우리가 직접 작성한 귀납 원리를 사용할 수 있습니다. 이때 `with` 뒤에 쓰는 각 경우의 이름은 그 귀납 원리의 인자 이름입니다. `nat_ind_tidy`라면 `evPO`와 `evPS`입니다.
],
  "mul_0_r'''": ```lean
theorem zero_mul''' (n : Nat) : 0 * n = 0 := by
  induction n using nat_ind_tidy with
  | evPO => rfl
  | evPS n' ih => rw [Nat.mul_succ, ih]
```,
  "귀납법을 위한 명시적 증명 객체 9": [
`build_proof`처럼 귀납 원리를 직접 증명하는 이 방식을 응용하면 _비표준적인_ 귀납 원리를 증명하는 데도 도움을 받을 수 있습니다. 동기를 부여하는 예로, #link(<lf-IndProp>)[IndProp]에서 정의한 술어 `Even`과 #link(<lf-UsingLean>)[UsingLean]에서 정의한 함수 `Nat.even`을 직접 연결하는 다음 보조정리를 증명하고 싶다고 해 봅시다.
],
  "even_ev": code-role("error")[```lean
theorem even_of_even_eq_true (n : Nat) (h : n.even = true) : Even n := by
  induction n with
  | zero => apply Even.zero
  | succ n ih =>
    cases n with
    | zero =>
      dsimp [Nat.even] at h
      contradiction
    | succ n =>
      dsimp [Nat.even] at h
      apply Even.succ_succ
      -- 막혔습니다. 귀납 가설은 n + 1에 대한 것입니다.
```],
  "귀납법을 위한 명시적 증명 객체 10": [
`n`에 대한 표준적인 귀납법으로 이를 증명하려고 하면 `n + 2` 경우에서 실패합니다. 귀납 가설이 `n + 1`에 대해서만 무언가를 알려 주는데, 그것은 쓸모가 없기 때문입니다. 이 문제를 우회하는 방법은 여러 가지가 있습니다. 예를 들어 `n`에 대한 평범한 귀납법으로도 이를 증명할 _수는 있습니다_(직접 해 보세요!).
],
  "귀납법을 위한 명시적 증명 객체 11": [
`theorem even_of_even_eq_true' (n : Nat) : (n.even = true → Even n) ∧ ((n + 1).even = true → Even (n + 1))`.
],
  "nat_ind2": ```lean
theorem nat_ind2 (P : Nat → Prop) (P₀ : P 0) (P₁ : P 1)
    (PSS : ∀ n : Nat, P n → P (n + 2)) (n : Nat) : P n :=
  match n with
  | 0 => P₀
  | 1 => P₁
  | n' + 2 => PSS n' (nat_ind2 P P₀ P₁ PSS n')
```,
  "귀납법을 위한 명시적 증명 객체 12": ```lean
theorem even_of_even_eq_true (n : Nat) (h : n.even = true) : Even n := by
  induction n using nat_ind2 with
  | P₀ => apply Even.zero
  | P₁ =>
    dsimp [Nat.even] at h
    contradiction
  | PSS n' ih =>
    dsimp [Nat.even] at h
    apply Even.succ_succ
    apply ih
    apply h
```,
  "연습문제 t_tree": body => exercise(stars: 4, name: "TTree", body),
  "t_tree": ```lean
inductive TTree (α : Type) : Type where
  | leaf
  | branch : TTree α × α × TTree α → TTree α
```,
  "귀납법을 위한 명시적 증명 객체 13": [
`TTree`처럼 정의하려는 타입 자신이 다른 타입(여기서는 곱 타입) 안에 들어 있는 귀납 타입을 _중첩(nested)_ 귀납 타입이라고 합니다. 안타깝게도 Lean이 이런 타입에 대해 자동으로 만들어 내는 재귀자는 그대로 쓰기 어렵습니다. 하위 트리에 대한 귀납 가설이 들어 있기는 하지만, 곱 타입 안으로 따라 내려가느라 `motive`가 세 개나 필요하기 때문입니다.
],
  "귀납법을 위한 명시적 증명 객체 14": [
```lean
#check @TTree.rec
```

#output(severity: "information", ```
@TTree.rec : {α : Type} →
  {motive_1 : TTree α → Sort u_1} →
    {motive_2 : TTree α × α × TTree α → Sort u_1} →
      {motive_3 : α × TTree α → Sort u_1} →
        motive_1 TTree.leaf →
          ((a : TTree α × α × TTree α) → motive_2 a → motive_1 (TTree.branch a)) →
            ((fst : TTree α) → (snd : α × TTree α) → motive_1 fst → motive_3 snd → motive_2 (fst, snd)) →
              ((fst : α) → (snd : TTree α) → motive_1 snd → motive_3 (fst, snd)) → (t : TTree α) → motive_1 t
```)
],
  "reflect": [
```lean
def TTree.reflect {α : Type} (t : TTree α) : TTree α :=
  match t with
  | leaf => leaf
  | branch (l, v, r) => branch (reflect r, v, reflect l)
```

#code-role("error")[```lean
theorem TTree.reflect_involution {α : Type} :
    ∀ (t : TTree α), t.reflect.reflect = t := by
  intro t
  induction t
```]

#output(severity: "error", ```
The `induction` tactic does not support the type `IndPrinciples.TTree` because it is a nested inductive type

Hint: Consider using the `cases` tactic instead
```)

#code-role("error")[```lean
theorem TTree.reflect_involution {α : Type} :
    ∀ (t : TTree α), t.reflect.reflect = t := by
  intro t
  cases t with
  | leaf => rfl
  | branch p =>
    obtain ⟨l, v, r⟩ := p
    rw [reflect, reflect]
    -- l과 r에 대한 귀납 가설이 없습니다!
```]
],
  "귀납법을 위한 명시적 증명 객체 15": [
`induction`은 아예 쓸 수 없고, `cases`를 쓰면 `l`이나 `r`에 대한 귀납 가설이 없으므로 증명이 막힙니다. 따라서 우리만의 귀납 원리를 정의하고, 그것을 써서 증명을 완성해야 합니다.
],
  "better_t_tree_ind_type": ```lean
def TTree.BetterIndType : Prop := sorry
```,
  "better_t_tree_ind": ```lean
theorem TTree.better_ind : TTree.BetterIndType := sorry
```,
  "귀납법을 위한 명시적 증명 객체 16": [
마지막으로 정리를 증명하세요. `induction … using`이 "Expected resulting type of eliminator to be an application of one of its parameters (the motive)" 같은 오류를 내더라도 걱정하지 마세요. `induction` 택틱은 넘겨받는 정리의 모양에 까다롭지만, 그 모양의 무엇이 잘못되었는지 디버깅할 만한 정보는 별로 주지 않습니다. 이 장의 처음에서 보았듯이 대신 `apply`를 쓸 수 있습니다.
],
  "reflect_involution": ```lean
theorem TTree.reflect_involution {α : Type} :
    ∀ (t : TTree α), t.reflect.reflect = t := by
  sorry

end IndPrinciples
```,
  "귀납법을 위한 명시적 증명 객체 17": none,
)

#indprinciples(..side(ids, parts, tokens: tokens))

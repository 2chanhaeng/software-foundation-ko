// Equiv: 프로그램 동치: 이 판의 몫. 본문은 /common/plf/equiv.typ에 있고, 이 파일은 이 판의 레이블(ids),
// 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/plf/equiv.typ": equiv
#show: chapter

#let ids = (
  "Equiv": <plf-Equiv>,
  "행동 동치": <plf-Equiv--1>,
  "정의": <plf-Equiv--1-1>,
  "간단한 예": <plf-Equiv--1-2>,
  "행동 동치의 성질": <plf-Equiv--2>,
  "동치 관계로서의 행동 동치": <plf-Equiv--2-1>,
  "합동으로서의 행동 동치": <plf-Equiv--2-2>,
  "프로그램 변환": <plf-Equiv--3>,
  "상수 접기 변환": <plf-Equiv--3-1>,
  "상수 접기의 건전성": <plf-Equiv--3-2>,
  "(0 + n) 제거의 건전성 다시 보기": <plf-Equiv--3-3>,
  "동치가 아님을 증명하기": <plf-Equiv--4>,
  "확장 연습문제: 비결정적 Imp": <plf-Equiv--5>,
  "추가 연습문제": <plf-Equiv--6>,
)

#let tokens = (
  "X + 2": (body: [`X + 2`], batchim: false),
  "1 + X + 1": (body: [`1 + X + 1`], batchim: true),
  "X - X": (body: [`X - X`], batchim: false),
  "(X - 1) + 1": (body: [`(X - 1) + 1`], batchim: true),
  "aexp": (body: [`Aexp`], batchim: false),
  "bexp": (body: [`Bexp`], batchim: false),
  "skip": (body: [`skip`], batchim: true),
  "st =[ if b then c₁ else c₂ end ]=> st'": (body: [`st =[ imp {if (b) {c₁} else {c₂}} ]=> st'`], batchim: true),
  "st =[ c₁ ]=> st'": (body: [`st =[ c₁ ]=> st'`], batchim: true),
  "E_IfTrue": (body: [`Com.EvalR.ifTrue`], batchim: false),
  "E_IfFalse": [`Com.EvalR.ifFalse`],
  "beval st b = false": (body: [`b.eval st = false`], batchim: true),
  "st =[ c₂ ]=> st'": [`st =[ c₂ ]=> st'`],
  "<-": [`←`],
  "true": (body: [`true`], batchim: false),
  "st =[ while b do c end ]=> st'": (body: [`st =[ while (b) {c} ]=> st'`], batchim: true),
  "E_WhileFalse": (body: [`Com.EvalR.whileFalse`], batchim: false),
  "E_WhileTrue": (body: [`Com.EvalR.whileTrue`], batchim: false),
  "x !-> m x ; m": (body: [`x →ₜ m[x] ; m`], batchim: true),
  "aexps, bexps, com": [`Aexp`, `Bexp`, `Com`],
  "fold_constants_com_sound": [`Com.foldConstants_sound`],
  "while b do c end": (body: [`while (b) {c}`], batchim: false),
  "while b' do c' end": (body: [`while (b') {c'}`], batchim: false),
  "st =[ while b' do c' end ]=> st'": (body: [`st =[ while (b') {c'} ]=> st'`], batchim: false),
  "→) st =[ while b do c end ]=> st'": [`→`) `st =[ while (b) {c} ]=> st'`],
  "E_WhileFalse (2)": (body: [`Com.EvalR.whileFalse`], batchim: true),
  "beval st b = false (2)": (body: [`b.eval st = false`], batchim: false),
  "st = st'": (body: [`st = st'`], batchim: false),
  "beval st b' = false": (body: [`b'.eval st = false`], batchim: true),
  "beval st b = true": (body: [`b.eval st = true`], batchim: false),
  "st'0": [`st'₀`],
  "st =[ c ]=> st'0": (body: [`st =[ c ]=> st'₀`], batchim: true),
  "st'0 =[ while b do c end ]=> st'": (body: [`st'₀ =[ while (b) {c} ]=> st'`], batchim: false),
  "st'0 =[ while b' do c' end ]=> st'": [`st'₀ =[ while (b') {c'} ]=> st'`],
  "st =[ c' ]=> st'0": [`st =[ c' ]=> st'₀`],
  "beval st b' = true": [`b'.eval st = true`],
  "cequiv": [`Equiv`],
  "0 + X": (body: [`0 + X`], batchim: false),
  "fold_constants_aexp": (body: [`Aexp.foldConstants`], batchim: false),
  "BEq, BNeq, BLe": [`Bexp.eq`, `Bexp.neq`, `Bexp.le`, `Bexp.gt`],
  "bexp (2)": (body: [`Bexp`], batchim: false),
  "fold_constants_bexp": (body: [`Bexp.foldConstants`], batchim: false),
  "fold_constants_bexp b": (body: [`b.foldConstants`], batchim: false),
  "a₁ = a₂": [`a₁ = a₂`],
  "fold_constants_com": (body: [`Com.foldConstants`], batchim: false),
  "optimize_0plus_com": (body: [`Com.optimize0plus`], batchim: false),
  "0 + n": [`0 + n`],
  "var_not_used_in_aexp": (body: [`VarNotUsedInAexp`], batchim: false),
  "subst_equiv_property": [`SubstEquivProperty`],
  "HAVOC X": (body: [`havoc X`], batchim: true),
  "HAVOC X (2)": (body: [`havoc X`], batchim: false),
  "HAVOC": (body: [`havoc`], batchim: true),
  "ceval": [`Com.EvalR`],
  "assert": [`have`],
  "cequiv (2)": [`Equiv`],
  "functional_extensionality": (body: [`ext`], batchim: false),
  "cmin": (body: [`cMin`], batchim: true),
)

#let parts = (
  // Equiv
  "Equiv 1": [
```lean
open scoped HasEval MyGetElem Com
```

이 장에서는 #xlink(<lf-Imp>)[Imp]의 식과 명령에 대한 _행동 동치_(behavioral equivalence)라는 개념을 세워 나갑니다.

이 개념이 어떻게 쓰이는지 보여 주기 위해, 상수 접기 같은 프로그램 변환이 행동을 보존함을 검증합니다. 그 과정에서 두 프로그램이 동치가 _아님_을 증명하는 기법도 살펴봅니다. 마지막으로, Imp를 비결정적으로 만들면 동치가 무엇을 뜻하게 되는지 자세히 들여다보며 장을 마무리합니다.

*연습문제를 풀 때의 조언:*
],
  // 행동 동치
  "행동 동치 1": [
#xlink(<lf-Slang>)[Slang 장]에서 우리는 아주 단순한 프로그램 변환인 `optimize0plus` 함수의 정확성을 살펴보았습니다. 그때 다룬 프로그래밍 언어는 변수가 없는 첫 번째 버전의 산술식 언어였기 때문에, 그 설정에서는 프로그램 변환이 정확하다는 것이 무슨 뜻인지 정의하기가 아주 쉬웠습니다. 변환은 언제나 원래 프로그램과 같은 수로 평가되는 프로그램을 내놓아야 합니다.

완전한 Imp 언어, 특히 대입이 있는 언어에 대해 프로그램 변환의 정확성을 이야기하려면, 가변 상태의 역할을 고려해 더 정교한 정확성 개념을 세워야 합니다. 이를 _행동 동치_라고 부르겠습니다.

예를 들면 다음과 같습니다.
],
  // 정의
  "aequiv": [
행동 동치의 의미는 타입클래스 `Equiv`의 인스턴스로 표현하며, `≃` 표기법으로 나타냅니다.

```lean
class Equiv (α : Type) where
  equiv : α → α → Prop

infix:70 " ≃ " => Equiv.equiv -- `≃` 기호는 \simeq로 입력할 수 있습니다

instance : Equiv Aexp where
  equiv := fun a₁ a₂ =>
    ∀ (st : State), Aexp.eval st a₁ = Aexp.eval st a₂

instance : Equiv Bexp where
  equiv := fun b₁ b₂ =>
    ∀ (st : State), Bexp.eval st b₁ = Bexp.eval st b₂

@[simp]
theorem Aexp.equiv_def {a₁ a₂ : Aexp} :
    a₁ ≃ a₂ ↔ ∀ (st : State), a₁.eval st = a₂.eval st := by rfl

@[simp]
theorem Bexp.equiv_def {b₁ b₂ : Bexp} :
    b₁ ≃ b₂ ↔ ∀ (st : State), b₁.eval st = b₂.eval st := by rfl
```
],
  "aequiv_example": [
```lean
example : aexp { X - X } ≃ aexp { 0 } := by simp
```

```lean
example : bexp { X - X = 0 } ≃ bexp { true } := by simp
```
],
  "cequiv": [
대신 필요한 것은 이것입니다. 두 명령은, 어떤 시작 상태가 주어지든 (1) 둘 다 _발산_하거나(어떤 최종 상태에서도 종료하지 못하거나) (2) 둘 다 같은 최종 상태에서 종료하면 행동 동치입니다. 이를 간결하게 표현하면 "첫 번째 명령이 어떤 상태에서 종료하면 두 번째 명령도 그 상태에서 종료하고, 그 역도 마찬가지다"가 됩니다.

```lean
instance : Equiv Com where
  equiv := fun c₁ c₂ =>
    ∀ {st st' : State},
    (st =[ c₁ ]=> st') ↔ st =[ c₂ ]=> st'

@[simp]
theorem Com.equiv_def {c₁ c₂ : Com} : c₁ ≃ c₂ ↔
    ∀ {st st' : State},
      (st =[ c₁ ]=> st') ↔ (st =[ c₂ ]=> st') := by rfl
```

#quiz[
다음 두 프로그램은 동치일까요?

#display(```
X := 1;
Y := 2
```)

그리고

#display(```
Y := 2;
X := 1
```)

(A) 예    (B) 아니요    (C) 잘 모르겠음
]

#quiz[
이 두 프로그램은 어떨까요?

#display(```
X := 1;
Y := 2
```)

그리고

#display(```
X := 2;
Y := 1
```)

(A) 예    (B) 아니요    (C) 잘 모르겠음
]

#quiz[
이 두 프로그램은 어떨까요?

#display(```
while (1 ≤ X) {
  X := X + 1
}
```)

그리고

#display(```
while (2 ≤ X) {
  X := X + 1
}
```)

(A) 예    (B) 아니요    (C) 잘 모르겠음
]

#quiz[
이 두 프로그램은요?

#display(```
while (true) {
  while (false) { X := X + 1 }
}
```)

그리고

#display(```
while (false) {
  while (true) { X := X + 1 }
}
```)

(A) 예    (B) 아니요    (C) 잘 모르겠음
]
],
  // 간단한 예
  "간단한 예 1": ```lean
namespace Com
```,
  "skip_left": [
```lean
theorem skip_left {c : Com} : imp { skip; c } ≃ c := by
  rw [equiv_def]
  intro st st''
  constructor
  · intro h
    inversion h with
    | seq st' h1 h2 =>
      inversion h1
      exact h2
  · intro h
    exact EvalR.seq EvalR.skip h
```

#exercise(stars: 2, name: "skip_right")[
명령 _뒤에_ `skip`을 덧붙여도 동치인 프로그램이 됨을 증명하세요.

```lean
theorem skip_right {c : Com} : imp { c; skip } ≃ c := by
  sorry
```
]
],
  "if_true_simple": [
```lean
theorem if_true_simple {c₁ c₂ : Com} :
    imp {if (true) {c₁} else {c₂}} ≃ c₁ := by
  rw [equiv_def]
  intro st st'
  constructor
  · intro h
    inversion h with
    | ifTrue hb hc => exact hc
    | ifFalse hb hc => simp at hb
  · intro h
    apply EvalR.ifTrue _ h
    simp
```

물론 조건이 문자 그대로 `true`인 조건문을 쓰는 프로그래머는 없을 것입니다. (적어도 사람 프로그래머는 말이죠. 컴파일러나 매크로 전처리기는 내부적으로 늘 이런 일을 합니다!) 하지만 조건이 `true`와 _동치인_ 조건문은 쓸 수도 있습니다.

_정리_: `b`가 `true`와 동치이면, `if (b) {c₁} else {c₂}`는 `c₁`과 동치입니다.
_증명_:
],
  "간단한 예 2": [
`b`가 `true`와 동치, 즉 모든 `st`에 대해 `b.eval st = (bexp {true}).eval st`임을 떠올려 봅시다. `(bexp {true}).eval st = true`이므로, 특히 `b.eval st = true`라는 뜻입니다. 그런데 `Com.EvalR.ifFalse`는 `b.eval st = false`를 요구하므로 이는 모순입니다. 따라서 마지막 규칙은 `Com.EvalR.ifFalse`였을 수 없습니다.
],
  "간단한 예 3": [
`b`가 `true`와 동치이므로 `b.eval st = (bexp {true}).eval st = true`임을 압니다. 이를 `st =[ c₁ ]=> st'`이라는 가정과 함께 쓰면 `Com.EvalR.ifTrue`를 적용해 `st =[ imp {if (b) {c₁} else {c₂}} ]=> st'`을 유도할 수 있습니다.
],
  "if_true": [
```lean
theorem if_true {b : Bexp} {c₁ c₂ : Com} (hb : bexp {true} ≃ b ) :
    imp {if (b) {c₁} else {c₂}} ≃ c₁ := by
  rw [equiv_def]
  intro st st'
  constructor
  · intro h
    inversion h <;> simp_all
  · intro h
    apply EvalR.ifTrue _ h
    simp_all
```

#exercise(stars: 2, name: "if_false_equiv")[
```lean
theorem if_false {b : Bexp} {c₁ c₂ : Com} (hb : bexp {false} ≃ b) :
    imp {if (b) {c₁} else {c₂}} ≃ c₂ := by
  sorry
```
]

#exercise(stars: 3, name: "swap_if_branches")[
조건도 함께 부정한다면 `if`의 두 갈래를 맞바꿀 수 있음을 보이세요.

```lean
theorem swap_if_branches {b : Bexp} {c₁ c₂ : Com} :
    imp {if (b) {c₁} else {c₂}} ≃
    imp {if (¬ b) {c₂} else {c₁}} := by
  sorry
```
]

`while` 루프에 대해서도 비슷한 정리 한 쌍을 제시할 수 있습니다. 루프 조건이 `false`와 동치인 루프는 `skip`과 동치이고, 루프 조건이 `true`와 동치인 루프는 `while (true) {skip}`(또는 종료하지 않는 다른 어떤 프로그램)과 동치입니다.

이 중 첫 번째 사실은 쉽습니다.

```lean
theorem while_false {b : Bexp} {c : Com} (hb : b ≃ bexp {false}) :
    imp {while (b) {c}} ≃ imp {skip} := by
  rw [equiv_def]
  intro st st''
  constructor
  · intro h
    inversion h with
    | whileFalse => exact EvalR.skip
    | whileTrue st' hb' hc hloop =>
      simp_all
  · intro h
    inversion h
    apply EvalR.whileFalse
    simp_all
```

#exercise(stars: 2, name: "while_false_informal", level: "advanced", optional: true)[
`while_false`의 비형식적 증명을 쓰세요.
]
],
  "간단한 예 4": [
1. `b.eval st = true`이고,
2. `st =[ c ]=> st₀`이면서 `st₀ =[ while (b) {c} ]=> st'`인 어떤 `st₀`가 존재합니다.
3. 또한 `st₀ =[ while (b) {c} ]=> st'`이 모순으로 이어진다는 귀납 가설이 주어져 있습니다.

2와 3에 의해 모순을 얻습니다.
],
  "while_true_nonterm": [
```lean
theorem while_true_nonterm {b : Bexp} {c : Com} {st st' : State}
    (hb : b ≃ bexp {true}) :
    ¬ st =[ while (b) {c} ]=> st' := by
  intro contra
  generalize heq : (imp {while (b) {c}}) = com at contra
  induction contra with
  | whileFalse hb' =>
    injection heq with hbeq hceq
    subst hbeq
    simp_all -- hb와 hb'은 서로 모순입니다
  | whileTrue hb' hc' hwhile ih1 ih2 =>
    exact ih2 heq
  | skip | asgn | seq | ifTrue | ifFalse =>
    -- `heq`는 서로 다른 명령이 같다고 말합니다
    contradiction
```

#exercise(stars: 2, name: "while_true_nonterm_informal", optional: true)[
보조정리 `while_true_nonterm`이 무슨 뜻인지 말로 설명하세요.
]

#exercise(stars: 2, name: "while_true")[
다음 정리를 증명하세요. _힌트_: 여기서는 `while_true_nonterm`을 사용하는 것이 좋습니다.

```lean
theorem while_true {b : Bexp} {c : Com} (hb : b ≃ bexp {true}) :
    imp {while (b) {c}} ≃ imp {while (true) {skip}} := by
  sorry
```
]
],
  "loop_unrolling": [
```lean
theorem loop_unrolling {b : Bexp} {c : Com} :
    imp { while (b) {c} } ≃
    imp {
      if (b) {c} else {skip};
      while (b) {c}
    } := by
  rw [equiv_def]
  intro st st'
  constructor
  · intro h
    inversion h with
    | whileFalse hb =>
      apply EvalR.seq (st' := st)
      · exact EvalR.ifFalse hb EvalR.skip
      · exact EvalR.whileFalse hb
    | whileTrue stmid hb hc hloop =>
      apply EvalR.seq _ hloop
      exact EvalR.ifTrue hb hc
  · intro h
    inversion h with
    | seq stmid h1 h2 =>
      inversion h1 with
      | ifTrue hb hc =>
        exact EvalR.whileTrue hb hc h2
      | ifFalse hb hc =>
        inversion hc
        exact h2
```

#exercise(stars: 2, name: "seq_assoc", optional: true)[
```lean
theorem seq_assoc {c₁ c₂ c₃ : Com} :
  imp {~(imp {c₁; c₂}); c₃} ≃ imp {c₁; c₂; c₃} := by
    sorry
```
]
],
  "identity_assignment": [
```lean
theorem identity_assignment {x : Ident} :
    imp { x := ~(.id x) } ≃ imp { skip } := by
  rw [equiv_def]
  intro st st'
  constructor
  · intro h
    inversion h with
    | asgn n h =>
      subst h
      simp only [Aexp.eval_id, TotalMap.update_same]
      exact Com.EvalR.skip
  · intro h
    inversion h
    have h' : st =[ x := ~(.id x) ]=> x →ₜ st[x] ; st := by
      apply Com.EvalR.asgn
      simp
    simp_all [TotalMap.update_same]
```

#exercise(stars: 2, name: "assign_equiv")[
```lean
theorem assign_equiv {x : Ident} {a : Aexp} (ha : .id x ≃ a) :
    imp { skip } ≃ imp { x := a } := by
  sorry
```
]
],
  "연습문제 equiv_classes": body => exercise(stars: 2, name: "equiv_classes", optional: true, body),
  "progA": [
```
[ [progA, progB, progC, progD, progE, progF, progG, progH], [progI] ]
```

답은 아래의 `equiv_classes` 정의에 적으세요.

```lean
def progA : Com :=
  imp {
    while (X > 0) {
       X := X + 1
    }
  }

def progB : Com :=
  imp {
    if (X = 0) {
       X := X + 1;
       Y := 1
     } else {
       Y := 0
     };
     X := X - Y;
     Y := 0
  }

def progC : Com :=
  imp { skip }

def progD : Com :=
  imp {
    while (X ≠ 0) {
       X := (X * Y) + 1
    }
  }

def progE : Com :=
  imp { Y := 0 }

def progF : Com :=
  imp {
    Y := X + 1;
    while (X ≠ Y) {
      Y := X + 1
    }
  }

def progG : Com :=
  imp {
    while (true) {
      skip
    }
  }

def progH : Com :=
  imp {
    while (X ≠ X) {
      X := X + 1
    }
  }

def progI : Com :=
  imp {
    while (X ≠ Y) {
      X := Y + 1
    }
  }
```

```lean
def equiv_classes : List (List Com) := sorry
```
],
  "prog_a": none,
  // 동치 관계로서의 행동 동치
  "refl_aequiv": [
또한 각 반사성 보조정리에는 `@[refl]` 속성(attribute)을 붙입니다. 이렇게 하면 `rfl` 택틱이 `c = c`를 닫듯이 `c ≃ c` 같은 목표도 곧바로 닫을 수 있습니다. 같은 식으로 각 대칭성 보조정리에는 `@[symm]` 속성을 붙이는데, 그러면 `symm` 택틱이 `=`에 대해 하는 것과 똑같이 `≃`로 진술된 목표나 가설의 양변을 맞바꿀 수 있습니다.

```lean
end Com

@[refl]
theorem Aexp.equiv_refl (a : Aexp) : a ≃ a := by simp_all
@[symm]
theorem Aexp.equiv_symm {a₁ a₂ : Aexp} (h : a₁ ≃ a₂) :
    a₂ ≃ a₁ := by simp_all
theorem Aexp.equiv_trans {a₁ a₂ a₃ : Aexp} (h₁ : a₁ ≃ a₂)
    (h₂ : a₂ ≃ a₃) : a₁ ≃ a₃ := by simp_all

@[refl]
theorem Bexp.equiv_refl {b : Bexp} : b ≃ b := by simp_all
@[symm]
theorem Bexp.equiv_symm {b₁ b₂ : Bexp} (h : b₁ ≃ b₂) :
    b₂ ≃ b₁ := by simp_all
theorem Bexp.equiv_trans {b₁ b₂ b₃ : Bexp} (h₁ : b₁ ≃ b₂)
    (h₂ : b₂ ≃ b₃) : b₁ ≃ b₃ := by simp_all

@[refl]
theorem Com.equiv_refl {c : Com} : c ≃ c := by simp_all
@[symm]
theorem Com.equiv_symm {c₁ c₂ : Com} (h : c₁ ≃ c₂) :
    c₂ ≃ c₁ := by simp_all
theorem Com.equiv_trans {c₁ c₂ c₃ : Com} (h₁ : c₁ ≃ c₂)
    (h₂ : c₂ ≃ c₃) : c₁ ≃ c₃ := by simp_all
```

Lean의 표준 라이브러리에는 동치 관계를 나타내는 정의가 있는데, 짐작하듯이 이름은 `Equivalence`입니다. 어떤 관계가 `Equivalence`임을 보이려면 위의 세 가지 성질의 증명만 제공하면 됩니다.

```lean
theorem Com.equiv_equivalence : Equivalence (Equiv.equiv (α := Com)) where
  refl := @Com.equiv_refl
  symm := Com.equiv_symm
  trans := Com.equiv_trans
```
],
  // 합동으로서의 행동 동치
  "합동으로서의 행동 동치 1": [
#display(centered: true, ```
       a ≃ a'
----------------------
(x := a) ≃ (x := a')

      c₁ ≃ c₁'
      c₂ ≃ c₂'
----------------------
(c₁; c₂) ≃ (c₁'; c₂')
```)

\... 다른 형태의 명령에 대해서도 마찬가지입니다.
],
  "CAsgn_congruence": ```lean
theorem Com.congruence_asgn {x : Ident} {a a' : Aexp} (ha : a ≃ a') :
    imp {x := a} ≃ imp {x := a'} := by
  rw [equiv_def]
  intro st st'
  constructor <;>
  · intro h
    inversion h with
    | asgn n h =>
      subst h
      apply Com.EvalR.asgn
      simp_all
```,
  "합동으로서의 행동 동치 2": [
- (`←`) 비슷합니다.
],
  "CWhile_congruence": [
```lean
theorem Com.congruence_while {b b' : Bexp} {c c' : Com}
    (hb : b ≃ b') (hc : c ≃ c') :
    imp {while (b) {c}} ≃ imp {while (b') {c'}} := by
  rw [equiv_def]
  intro st st'
  constructor
  · intro h
    generalize heq : (imp {while (b) {c}}) = com at h
    induction h with
    | whileFalse hb' =>
      injection heq with hbeq hceq
      subst hbeq
      apply Com.EvalR.whileFalse
      rw [← hb]
      exact hb'
    | whileTrue hb' hc' hwhile _ ih2 =>
      injection heq with beq ceq
      subst beq ceq
      rw [hb] at hb'
      specialize ih2 (by rfl)
      apply Com.EvalR.whileTrue hb' _ ih2
      · rw [equiv_def] at hc
        exact hc.mp hc'
    | skip | asgn | seq | ifTrue | ifFalse =>
      contradiction
  · intro h
    generalize heq : (imp {while (b') {c'}}) = com at h
    induction h with
    | whileFalse hb' =>
      injection heq with hbeq hceq
      subst hbeq
      apply Com.EvalR.whileFalse
      rw [hb]
      exact hb'
    | whileTrue hb' hc' hwhile _ ih2 =>
      injection heq with beq ceq
      subst beq ceq
      rw [← hb] at hb'
      specialize ih2 (by rfl)
      apply Com.EvalR.whileTrue hb' _ ih2
      · rw [equiv_def] at hc
        exact hc.mpr hc'
    | skip | asgn | seq | ifTrue | ifFalse =>
      contradiction
```

#exercise(stars: 3, name: "Com.congruence_seq", optional: true)[
```lean
theorem Com.congruence_seq {c₁ c₁' c₂ c₂' : Com}
    (hc₁ : c₁ ≃ c₁') (hc₂ : c₂ ≃ c₂') :
    imp {c₁ ; c₂} ≃ imp {c₁' ; c₂'} := by
  sorry
```
]

#exercise(stars: 3, name: "Com.congruence_if")[
```lean
theorem Com.congruence_if {b b' : Bexp} {c₁ c₁' c₂ c₂' : Com}
   (hb : b ≃ b') (hc₁ : c₁ ≃ c₁') (hc₂ : c₂ ≃ c₂') :
    imp {if (b) {c₁} else {c₂}} ≃
    imp {if (b') {c₁'} else {c₂'}} := by
  sorry
```
]

예를 들어, 다음은 두 프로그램과 이 합동 정리들을 이용해 두 프로그램이 동치임을 보이는 증명입니다.

```lean
example :
    imp {X := 0; if (X = 0) {Y := 0} else {Y := 42}} ≃
    imp {X := 0; if (X = 0) {Y := X - X} else {Y := 42}} := by
  apply Com.congruence_seq
  · apply Com.equiv_refl
  · apply Com.congruence_if
    · apply Bexp.equiv_refl
    · apply Com.congruence_asgn
      simp
    · apply Com.equiv_refl
```
],
  "연습문제 not_congr": body => exercise(stars: 3, name: "not_congr", level: "advanced", optional: true, manual: true, body),
  "manual_grade_for_not_congr": none,
  // 프로그램 변환
  "atrans_sound": [
프로그램 변환이 원래 프로그램의 행동을 보존하면 그 변환은 _건전하다_고 합니다. `Aexp`, `Bexp`, `Com`은 모두 `Equiv` 타입클래스를 통해 `≃` 동치를 갖추고 있으므로, Imp 구문의 종류마다 건전성을 따로 적는 대신 한 번에 일반적인 형태로 진술할 수 있습니다.

```lean
def TransSound {T : Type} [Equiv T] (trans : T → T) : Prop :=
  ∀ (t : T), (trans t) ≃ t

@[simp]
theorem transSound_def {T : Type} [Equiv T] {trans : T → T} :
    TransSound trans ↔ ∀ (t : T), (trans t) ≃ t := by rfl
```
],
  // 상수 접기 변환
  "fold_constants_aexp": [
```lean
def Aexp.foldConstants (a : Aexp) : Aexp :=
  match a with
  | .num n => .num n
  | .id x => .id x
  | aexp { a₁ + a₂ } =>
    match a₁.foldConstants, a₂.foldConstants with
    | .num n₁, .num n₂ => .num (n₁ + n₂)
    | a₁', a₂' => aexp { a₁' + a₂' }
  | aexp { a₁ - a₂ } =>
    match a₁.foldConstants, a₂.foldConstants with
    | .num n₁, .num n₂ => .num (n₁ - n₂)
    | a₁', a₂' => aexp { a₁' - a₂' }
  | aexp { a₁ * a₂ } =>
    match a₁.foldConstants, a₂.foldConstants with
    | .num n₁, .num n₂ => .num (n₁ * n₂)
    | a₁', a₂' => aexp { a₁' * a₂' }

@[simp]
theorem Aexp.foldConstants_num (n : Nat) :
    (Aexp.num n).foldConstants = .num n := by rfl
@[simp]
theorem Aexp.foldConstants_id (x : Ident) :
    (Aexp.id x).foldConstants = .id x := by rfl

theorem Aexp.foldConstants_cases (a₁ a₂ : Aexp) :
    (∃ n₁ n₂, a₁.foldConstants = .num n₁ ∧
      a₂.foldConstants = .num n₂) ∨
    (aexp {a₁ + a₂}).foldConstants =
      (aexp {~a₁.foldConstants + ~a₂.foldConstants}) ∧
    (aexp {a₁ - a₂}).foldConstants =
      (aexp {~a₁.foldConstants - ~a₂.foldConstants}) ∧
    (aexp {a₁ * a₂}).foldConstants =
      (aexp {~a₁.foldConstants * ~a₂.foldConstants}) := by
  cases ha₁ : a₁.foldConstants with
  | num n₁ =>
    cases ha₂ : a₂.foldConstants with
    | num n₂ =>
      left
      exists n₁, n₂
    | _ =>
      simp [foldConstants, ha₁, ha₂]
  | _ =>
    simp [foldConstants, ha₁]
```

`Aexp.foldConstants_cases` 정리도 특성화 보조정리이지만, 지금까지 본 특성화 보조정리들이 언제나 등식이었던 것과는 다릅니다. 그 스타일을 지키려 했다면 다음과 같은 보조정리를 더 작성했을 수도 있습니다.

```lean
-- (실제로 simp 집합에 추가하고 싶지는 않음) @[simp]
theorem Aexp.foldConstants_add_num
  (h₁ : a₁.foldConstants = .num n₁)
  (h₂ : a₂.foldConstants = .num n₂) :
  (aexp{a₁ + a₂}).foldConstants = .num (n₁ + n₂) := by
  simp only [Aexp.foldConstants]
  simp [h₁, h₂]
-- @[simp]
theorem Aexp.foldConstants_add_other
  (h : ¬∃ n₁ n₂,
    a₁.foldConstants = .num n₁ ∧ a₂.foldConstants = .num n₂) :
  (aexp{ a₁ + a₂ }).foldConstants =
    aexp { ~a₁.foldConstants + ~a₂.foldConstants} := by sorry
-- 등등
```

이것들은 _조건부_ `simp` 보조정리입니다. 즉, 결론의 등식이 하나 이상의 가설에 의존합니다. 이 가설들 자체가 `Aexp.foldConstants`에 관한 것이어서, `simp`는 이 가설들을 재귀적으로 단순화해야 합니다. 그런데 이 가설들은 추상적인 `a₁`에 대해 "`a₁.foldConstants`가 수 리터럴과 같다" 같은 내용을 말하고 있고, `simp`는 이것을 더 단순화할 수 없습니다. `Aexp.foldConstants_add_num`의 증명에서 `simp only [Aexp.foldConstants]` 부분 바로 뒤의 상태를 보면 이를 확인할 수 있습니다. 목표에 `match`가 남는데, 증명은 이어서 이것을 따져 보아야 합니다.

`Aexp.foldConstants_cases` 정리는 복합 식에 흔히 나타나는 패턴을 포착해 이 문제를 덜어 줍니다. 임의의 `a₁`과 `a₂`에 대해 가능한 경우는 둘 중 하나입니다. 접기를 하면 둘 다 수 리터럴이 되는 경우에는 `a₁ + a₂`를 (그리고 `-`와 `*`도) 접으면 하나의 수 리터럴로 줄어들고, 적어도 하나는 그렇지 않은 경우에는 `a₁ + a₂` 등을 접으면 이미 접힌 피연산자들에 연산자를 다시 붙여 식을 재구성할 뿐입니다. 이 정리는 `cases`와 함께 써서 증명을 이 두 경우로 나누도록 만든 것입니다. 아래에서 `Aexp.foldConstants_sound`를 증명할 때 그 쓰임새를 보게 됩니다.

참고로 다음과 같은 것도 증명할 수 있습니다.

```lean
theorem Aexp.foldConstants_add_other_left (h : ¬∃ n₁, a₁.foldConstants = .num n₁) :
    aexp{ a₁ + a₂ }.foldConstants = aexp { ~a₁.foldConstants + ~a₂.foldConstants} := by
  rw [Aexp.foldConstants.eq_3]
  split
  next n₁ n₂ h₁ h₂ =>
    exfalso
    apply h
    exists n₁
  next h => rfl
```

```lean
example : (aexp { (1 + 2) * X }).foldConstants =
        (aexp { 3 * X }) := by rfl
```
],
  "fold_aexp_ex₂": ```lean
example : (aexp { X - ((0 * 6) + Y) }).foldConstants =
      (aexp { X - (0 + Y) }) := by rfl
```,
  "fold_constants_bexp": [
```lean
def Bexp.foldConstants (b : Bexp) : Bexp :=
  match b with
  | bexp { true } => bexp { true }
  | bexp { false } => bexp { false }
  | bexp { a₁ = a₂ } =>
    match a₁.foldConstants, a₂.foldConstants with
    | .num n₁, .num n₂ =>
      if n₁ = n₂ then bexp { true } else bexp { false }
    | a₁', a₂' => bexp { a₁' = a₂' }
  | bexp { a₁ ≠ a₂ } =>
    match a₁.foldConstants, a₂.foldConstants with
    | .num n₁, .num n₂ =>
      if n₁ ≠ n₂ then bexp { true } else bexp { false }
    | a₁', a₂' => bexp { a₁' ≠ a₂' }
  | bexp { a₁ ≤ a₂ } =>
    match a₁.foldConstants, a₂.foldConstants with
    | .num n₁, .num n₂ =>
      if n₁ ≤ n₂ then bexp { true } else bexp { false }
    | a₁', a₂' => bexp { a₁' ≤ a₂' }
  | bexp { a₁ > a₂ } =>
    match a₁.foldConstants, a₂.foldConstants with
    | .num n₁, .num n₂ =>
      if n₁ > n₂ then bexp { true } else bexp { false }
    | a₁', a₂' => bexp { a₁' > a₂' }
  | bexp { ¬ b₁ } =>
    match b₁.foldConstants with
    | bexp { true } => bexp { false }
    | bexp { false } => bexp { true }
    | b₁' => bexp { ¬ b₁' }
  | bexp { b₁ ∧ b₂ } =>
    match b₁.foldConstants, b₂.foldConstants with
    | bexp { true }, bexp { true } => bexp { true }
    | bexp { true }, bexp { false } => bexp { false }
    | bexp { false }, bexp { true } => bexp { false }
    | bexp { false }, bexp { false } => bexp { false }
    | b₁', b₂' => bexp { b₁' ∧ b₂' }

@[simp]
theorem Bexp.foldConstants_true :
    (bexp { true }).foldConstants = (bexp { true }) := by rfl
@[simp]
theorem Bexp.foldConstants_false :
    (bexp { false }).foldConstants = (bexp { false }) := by rfl

theorem Bexp.foldConstants_comp (a₁ a₂ : Aexp) :
    (∃ n₁ n₂, a₁.foldConstants = .num n₁ ∧
      a₂.foldConstants = .num n₂) ∨
    (bexp {a₁ = a₂}).foldConstants =
      (bexp {~a₁.foldConstants = ~a₂.foldConstants}) ∧
    (bexp {a₁ ≠ a₂}).foldConstants =
      (bexp {~a₁.foldConstants ≠ ~a₂.foldConstants}) ∧
    (bexp {a₁ ≤ a₂}).foldConstants =
      (bexp {~a₁.foldConstants ≤ ~a₂.foldConstants}) ∧
    (bexp {a₁ > a₂}).foldConstants =
      (bexp {~a₁.foldConstants > ~a₂.foldConstants}) := by
  cases ha₁ : a₁.foldConstants with
  | num n₁ =>
    cases ha₂ : a₂.foldConstants with
    | num n₂ =>
      left
      exists n₁, n₂
    | _ =>
      simp [foldConstants, ha₁, ha₂]
  | _ => simp [foldConstants, ha₁]

theorem Bexp.foldConstants_unary (b : Bexp) :
    (b.foldConstants = (bexp { true }) ∨
      b.foldConstants = (bexp { false })) ∨
    (bexp { ¬b }).foldConstants =
      (bexp { ¬~(b.foldConstants)}) := by
  cases hb : b.foldConstants with
  | bool b' =>
    simp_all
  | _ =>
    simp [foldConstants, hb]

theorem Bexp.foldConstants_binary (b₁ : Bexp) (b₂ : Bexp) :
    ((b₁.foldConstants = (bexp { true }) ∨
        b₁.foldConstants = (bexp { false })) ∧
      (b₂.foldConstants = (bexp { true }) ∨
        b₂.foldConstants = (bexp { false }))) ∨
    (bexp {b₁ ∧ b₂}).foldConstants =
      (bexp {~b₁.foldConstants ∧ ~b₂.foldConstants}) := by
  cases hb₁ : b₁.foldConstants with
  | bool b₁' =>
    cases hb₂ : b₂.foldConstants with
    | bool b₂' => simp_all
    | _ => simp [foldConstants, hb₁, hb₂]
  | _ => simp [foldConstants, hb₁]
```

```lean
example : (bexp { true ∧ ¬( false ∧ true) }).foldConstants =
      (bexp { true }) := by
  rfl
example : (bexp { (X = Y) ∧ ( 0 = (2 - (1 + 1))) }).foldConstants =
      (bexp { (X = Y) ∧ true }) := by
  rfl
```
],
  "fold_constants_com": ```lean
def Com.foldConstants (c : Com) : Com :=
  match c with
  | imp { skip } => imp { skip }
  | imp { x := a } => imp { x := ~a.foldConstants }
  | imp { c₁ ; c₂ } => imp { ~c₁.foldConstants ; ~c₂.foldConstants }
  | imp { if (b) { c₁ } else { c₂ }} =>
    match b.foldConstants with
    | bexp { true } => c₁.foldConstants
    | bexp { false } => c₂.foldConstants
    | b' =>
      imp { if (b') {~c₁.foldConstants} else { ~c₂.foldConstants} }
  | imp { while (b) {c}} =>
    match b.foldConstants with
    | bexp { true } => imp { while (true) { skip }}
    | bexp { false } => imp { skip }
    | b' => imp { while (b') {~c.foldConstants}}

example :
  (imp {
    X := 4 + 5;
    Y := X - 3;
    if ((X - Y) = (2 + 4)) {skip} else {Y := 0};
    if (0 ≤ (4 - (2 - 1))) {Y := 0} else {skip};
    while (Y = 0) {X := X+1}
  }).foldConstants =
  (imp {
    X := 9;
    Y := X - 3;
    if ((X - Y) = 6) {skip} else {Y := 0};
    Y := 0;
    while (Y = 0) {X := X+1}
  }) := by rfl
```,
  // 상수 접기의 건전성
  "fold_constants_aexp_sound": [
```lean
theorem Aexp.foldConstants_sound : TransSound Aexp.foldConstants := by
  intro a st
  induction a with
  | num n | id x => rfl
  | _ a₁ a₂ _ _ =>
    -- `plus`, `minus`, `mult` 경우는 귀납 가설과
    -- 다음 관찰로부터 나옵니다.
    -- `(aexp {a₁ + a₂}).eval st = a₁.eval st + a₂.eval st`
    -- `  = (Aexp.num (a₁.eval st + a₂.eval st)).eval st`
    -- (`minus`/`-`와 `mult`/`*`도 마찬가지).
    cases Aexp.foldConstants_cases a₁ a₂ with
    | inl h =>
      obtain ⟨n₁, n₂, h₁, h₂⟩ := h
      simp_all [foldConstants]
    | inr h =>
      simp_all
```

`fun_induction` 택틱을 쓰는 동등한 버전은 더 간단해 보입니다.

```lean
theorem Aexp.foldConstants_sound' :
    TransSound Aexp.foldConstants := by
  intro a st
  fun_induction Aexp.foldConstants <;> simp_all
```
],
  "연습문제 Bexp.fold_eq_informal": body => exercise(stars: 3, name: "Bexp.fold_eq_informal", optional: true, body),
  "상수 접기의 건전성 1": [
다음은 불리언 식 상수 접기의 건전성 논증 가운데 `eq` 경우에 대한 비형식적 증명입니다. 주의 깊게 읽고 뒤따르는 형식적 증명과 비교해 보세요. 그런 다음 형식적 증명의 `le`와 `gt` 경우를 (가능하면 `eq` 경우를 보지 말고) 채우세요.
],
  "Bexp.foldConstants_sound": [
```
  (bexp { a₁ = a₂ }).eval st = (bexp { a₁ = a₂ }).foldConstants.eval st
```

고려할 경우는 두 가지입니다.

먼저, 어떤 `n₁`과 `n₂`에 대해 `a₁.foldConstants = aexp { n₁ }`이고 `a₂.foldConstants = aexp { n₂ }`라고 합시다. 이 경우 다음을 얻습니다.

```
  (bexp { a₁ = a₂ }).foldConstants = if (n₁ = n₂) then bexp { true } else bexp { false }
```

그리고

```
  (bexp {a₁ = a₂}).eval st = a₁.eval st = a₂.eval st.
```

산술식에 대한 상수 접기의 건전성(`Aexp.foldConstants_sound`)에 의해 다음을 압니다.

```
           a₁.eval st
         = (a₁.foldConstants).eval st
         = (aexp { n₁ }).eval st
         = n₁
```

그리고

```
           a₂.eval st
         = (a₂.foldConstants).eval st
         = (aexp { n₂ }).eval st
         = n₂
```

따라서

```
          (bexp { a₁ = a₂ }).eval st
         = a₁.eval st = a₂.eval st
         = n₁ = n₂
```

또한 (`n₁ = n₂`인 경우와 `n₁ ≠ n₂`인 경우를 따로 생각해 보면) 다음도 쉽게 알 수 있습니다.

```
          (if n₁ = n₂ then (bexp { true }) else (bexp { false }) ).eval st
         = if n₁ = n₂ then bexp { true }.eval st else bexp { false }.eval st
         = if n₁ = n₂ then true else false
         = n₁ = n₂
```

그러므로 다음이 성립하고,

```
          (bexp { a₁ = a₂ }).eval st
         = n₁ = n₂
         = (if n₁ = n₂ then (bexp { true }) else (bexp { false }) ).eval st,
```

이것이 원하던 결과입니다.

그렇지 않다면 `a₁.foldConstants`와 `a₂.foldConstants` 중 하나는 상수가 아닙니다. 이 경우 다음을 보여야 합니다.

```
           (bexp { a₁ = a₂ }).eval st
         = (bexp { (a₁.foldConstants = a₂.foldConstants) }).eval st,
```

이는 `Bexp.eval`의 정의에 의해 다음을 보이는 것과 같습니다.

```
           a₁.eval st = a₂.eval st
        = (a₁.foldConstants).eval st = (a₂.foldConstants).eval st
```

그런데 산술식에 대한 상수 접기의 건전성(`Aexp.foldConstants_sound`)으로부터 다음을 얻으므로

```
         a₁.eval st = (a₁.foldConstants).eval st
         a₂.eval st = (a₂.foldConstants).eval st
```

이 경우가 완성됩니다.

```lean
theorem Bexp.foldConstants_sound :
    TransSound Bexp.foldConstants := by
  intro b st
  induction b with
  | bool b => cases b <;> rfl
  | eq a₁ a₂ =>
    have h₁ : Aexp.eval st a₁.foldConstants = Aexp.eval st a₁ :=
      Aexp.foldConstants_sound a₁ st
    have h₂ : Aexp.eval st a₂.foldConstants = Aexp.eval st a₂ :=
      Aexp.foldConstants_sound a₂ st
    cases Bexp.foldConstants_comp a₁ a₂ with
    | inl h =>
      -- 유일하게 흥미로운 경우: `a₁`과 `a₂`가 둘 다 접혀서
      -- 상수가 되는 경우
      obtain ⟨n₁, n₂, hn₁, hn₂⟩ := h
      by_cases n₁ = n₂ <;> simp_all [foldConstants]
    | inr h =>
      simp_all
  | neq a₁ a₂ =>
    have h₁ : Aexp.eval st a₁.foldConstants = Aexp.eval st a₁ :=
      Aexp.foldConstants_sound a₁ st
    have h₂ : Aexp.eval st a₂.foldConstants = Aexp.eval st a₂ :=
      Aexp.foldConstants_sound a₂ st
    cases Bexp.foldConstants_comp a₁ a₂ with
    | inl h =>
      obtain ⟨n₁, n₂, hn₁, hn₂⟩ := h
      by_cases n₁ = n₂ <;> simp_all [foldConstants]
    | inr h =>
      simp_all
  | le a₁ a₂ =>
    sorry
  | gt a₁ a₂ =>
    sorry
  | not b ih =>
    cases Bexp.foldConstants_unary b with
    | inl h =>
      rcases h with h | h <;> simp_all [foldConstants]
    | inr h =>
      simp_all
  | and b₁ b₂ ih₁ ih₂ =>
    cases Bexp.foldConstants_binary b₁ b₂ with
    | inl h =>
      obtain ⟨h₁ | h₁, h₂ | h₂⟩ := h <;> simp_all [foldConstants]
    | inr h =>
      simp_all
```
],
  "fold_constants_bexp_sound": [
#exercise(stars: 3, name: "Com.foldConstants_sound")[
다음 증명에서 `while` 경우를 완성하세요.

```lean
theorem Com.foldConstants_sound :
    TransSound Com.foldConstants := by
  intro c
  induction c with
  | skip =>
      simp [Com.foldConstants]
  | asgn x a =>
      apply Com.congruence_asgn
      apply Aexp.foldConstants_sound
  | seq c₁ c₂ ih₁ ih₂ =>
      apply Com.congruence_seq <;> assumption
  | cond b c₁ c₂ ih₁ ih₂ =>
      simp only [Com.foldConstants]
      have hb : b.foldConstants ≃ b := by
        apply Bexp.foldConstants_sound
      -- 최적화가 `if`를 없애지 않는다면, 결과는 `ih`와
      -- `Bexp.foldConstants_sound`로부터 쉽게
      -- 증명할 수 있습니다
      cases heq : b.foldConstants <;>
        try (apply Com.congruence_if <;> simp_all)
      · case cond.bool b =>
          cases b with
          | false =>
              apply Com.equiv_trans <;> try assumption
              symm; apply Com.if_false; simp_all
          | true =>
              apply Com.equiv_trans <;> try assumption
              symm; apply Com.if_true; simp_all
  | whileDo b c ih =>
      sorry
```
]
],
  // (0 + n) 제거의 건전성 다시 보기
  "optimize_0plus": none,
  "연습문제 optimize0plus_var": body => exercise(stars: 4, name: "optimize0plus_var", optional: true, body),
  "(0 + n) 제거의 건전성 다시 보기 1": [
#xlink(<lf-Slang>)[Slang] 장에 나온 `optimize0plus`의 정의를 떠올려 봅시다.

#display(```
def optimize0plus (a : Aexp) : Aexp :=
  match a with
  | num   n          => num n
  | plus  (num 0) e₂ => optimize0plus e₂
  | plus  e₁      e₂ => plus  (optimize0plus e₁) (optimize0plus e₂)
  | minus e₁      e₂ => minus (optimize0plus e₁) (optimize0plus e₂)
  | mult  e₁      e₂ => mult  (optimize0plus e₁) (optimize0plus e₂)
```)
],
  "optimize_0plus_aexp": [
```
Aexp.optimize0plus
Bexp.optimize0plus
Com.optimize0plus
```

```lean
def Aexp.optimize0plus (a : Aexp) : Aexp := sorry

def Bexp.optimize0plus (b : Bexp) : Bexp := sorry

def Com.optimize0plus (c : Com) : Com := sorry
```

```lean
theorem test_optimize0plus :
    Com.optimize0plus
       (imp { while (X ≠ 0) { X := 0 + X - 1 } }) =
    (imp { while (X ≠ 0) { X := X - 1 } }) := by
  sorry
```

`foldConstants`에 대해 했던 것처럼, 이 세 함수가 건전함을 증명하세요. `Com.optimize0plus`의 증명에서는 꼭 합동 보조정리를 사용하세요. 그렇지 않으면 증명이 _길어집니다_! `foldConstants`의 증명에서처럼 여기서도 `fun_induction` 택틱이 도움이 될 것입니다.

```lean
theorem Aexp.optimize0plus_sound :
    TransSound Aexp.optimize0plus := by
  sorry

theorem Bexp.optimize0plus_sound :
    TransSound Bexp.optimize0plus := by
  sorry

theorem Com.optimize0plus_sound :
    TransSound Com.optimize0plus := by
  sorry
```
],
  "optimizer": [
```lean
def optimizer (c : Com) := Com.optimize0plus (Com.foldConstants c)
```

이 최적화기가 건전함을 증명하세요.

```lean
theorem optimizer_sound : TransSound optimizer := by
  sorry
```
],
  "optimizer_sound": none,
  // 동치가 아님을 증명하기
  "동치가 아님을 증명하기 1": [
`c₁`이 다음 꼴의 명령이고

```
  X := a₁; Y := a₂
```

`c₂`가 다음 명령이라고 합시다.

```
       X := a₁; Y := a₂'
```

여기서 `a₂'`은 `a₂`에 나오는 모든 `X`를 `a₁`으로 치환해 만든 식입니다.
],
  "동치가 아님을 증명하기 2": ```
       c₁  =  (X := 42 + 53;
               Y := Y + X)
       c₂  =  (X := 42 + 53;
               Y := Y + (42 + 53))
```,
  "subst_aexp": ```lean
def Aexp.subst (x : Ident) (u : Aexp) (a : Aexp) : Aexp :=
  match a with
  | Aexp.num n       =>
      Aexp.num n
  | Aexp.id x'       =>
      if x = x' then u else Aexp.id x'
  | (aexp { a₁ + a₂ })  =>
      (aexp { ~(Aexp.subst x u a₁) + ~(Aexp.subst x u a₂) })
  | (aexp { a₁ - a₂ }) =>
      (aexp { ~(Aexp.subst x u a₁) - ~(Aexp.subst x u a₂) })
  | (aexp { a₁ * a₂ })  =>
      (aexp { ~(Aexp.subst x u a₁) * ~(Aexp.subst x u a₂) })

example :
  Aexp.subst X (aexp { 42 + 53 }) (aexp { Y + X })
  = (aexp { Y + (42 + 53) }) := by rfl
```,
  "subst_equiv_property": ```lean
def SubstEquivProperty : Prop := ∀ (x₁ x₂ : Ident) (a₁ a₂ : Aexp),
  (imp { x₁ := a₁; x₂ := a₂ }) ≃
  (imp { x₁ := a₁; x₂ := ~(Aexp.subst x₁ a₁ a₂) })
```,
  "subst_inequiv": [
```
  X := X + 1; Y := X
```

치환을 수행하면 다음을 얻는데,

```
  X := X + 1; Y := X + 1
```

이는 분명히 동치가 아닙니다.

```lean
theorem subst_inequiv : ¬ SubstEquivProperty := by
  rw [SubstEquivProperty]
  intro contra

  /- 반례는 다음과 같습니다. `SubstEquivProperty`가 성립한다고
     가정하면 다음 두 프로그램이 동치임을
     증명할 수 있고… -/
  let c₁ := imp {X := X + 1; Y := X}
  let c₂ := imp {X := X + 1; Y := X + 1}
  have h : c₁ ≃ c₂ := by
    apply contra
  clear contra

  /- … 그로부터 명령 `c₂`가 서로 다른 두 최종 상태에서
     종료할 수 있음을 보일 수 있습니다.
        st₁ = (Y →ₜ 1 ; X →ₜ 1)
        st₂ = (Y →ₜ 2 ; X →ₜ 1). -/
  let st₁ := Y →ₜ 1 ; X →ₜ 1
  let st₂ := Y →ₜ 2 ; X →ₜ 1
  have h₁ : ∅ =[ c₁ ]=> st₁ := by
    constructor <;> constructor <;> rfl
  have h₂ : ∅ =[ c₂ ]=> st₂ := by
    constructor <;> constructor <;> rfl

  -- 마지막으로, 평가가 결정적이라는 사실을 이용해
  -- 모순을 이끌어 냅니다.
  apply h.mp at h₁
  apply ceval_deterministic h₁ at h₂
  have contra : st₁[Y] = st₂[Y] := by rw [h₂]
  rw [TotalMap.update_eq, TotalMap.update_eq] at contra
  contradiction
```
],
  "연습문제 better_subst_equiv": body => exercise(stars: 4, name: "better_subst_equiv", optional: true, body),
  "var_not_used_in_aexp": [
```lean
inductive VarNotUsedInAexp (x : Ident) : Aexp → Prop where
  | num {n : Nat} : VarNotUsedInAexp x (Aexp.num n)
  | id {y : Ident} (h : x ≠ y) : VarNotUsedInAexp x (Aexp.id y)
  | plus {a₁ a₂ : Aexp}
      (h₁ : VarNotUsedInAexp x a₁)
      (h₂ : VarNotUsedInAexp x a₂) :
      VarNotUsedInAexp x ((aexp { a₁ + a₂ }))
  | minus {a₁ a₂ : Aexp}
      (h₁ : VarNotUsedInAexp x a₁)
      (h₂ : VarNotUsedInAexp x a₂) :
      VarNotUsedInAexp x ((aexp { a₁ - a₂ }))
  | mult {a₁ a₂ : Aexp}
      (h₁ : VarNotUsedInAexp x a₁)
      (h₂ : VarNotUsedInAexp x a₂) :
      VarNotUsedInAexp x ((aexp { a₁ * a₂ }))
```

```lean
theorem Aexp.eval_weakening {x : Ident} {st : State} {a : Aexp}
  {ni : Nat}
  (h : VarNotUsedInAexp x a) :
  a.eval (x →ₜ ni ; st) = a.eval st := by

  induction a with
  | num n => rfl
  | id y =>
      inversion h; simp only [Aexp.eval]
      apply TotalMap.update_neq; assumption
  | plus a₁ a₂ ih₁ ih₂
  | minus a₁ a₂ ih₁ ih₂
  | mult a₁ a₂ ih₁ ih₂ =>
      simp only [Aexp.eval]; inversion h;
      rw [ih₁, ih₂] <;> assumption
```
],
  "inequiv_exercise": [
#exercise(stars: 3, name: "inequiv_exercise")[
무한 루프가 `skip`과 동치가 아님을 증명하세요.

```lean
theorem inequiv_exercise :
  ¬ (imp { while (true) {skip} } ≃ imp { skip }) := by

  sorry
```
]
],
  // 확장 연습문제: 비결정적 Imp
  "확장 연습문제: 비결정적 Imp 1": [
(#xlink(<lf-Imp>)[Imp] 장의 정리 `ceval_deterministic`에서) 보았듯이 Imp의 평가 관계는 결정적입니다. 하지만 많은 실제 프로그래밍 언어에서 _비_결정성은 정의의 중요한 부분입니다. 예를 들어 (C와 그 친척 언어 같은) 많은 명령형 언어에서는 함수 인자를 평가하는 순서가 명시되어 있지 않습니다. 그래서 다음 프로그램 조각은

```
  x = 0;
  f(++x, x)
```

컴파일러가 순서를 어떻게 정하느냐에 따라 `f`를 인자 `(1, 0)`으로 호출할 수도 있고 `(1, 1)`로 호출할 수도 있습니다. 이는 프로그래머에게 조금 헷갈릴 수 있지만, 컴파일러 작성자에게는 유용한 자유를 줍니다.
],
  "확장 연습문제: 비결정적 Imp 2": [
#display(```
  havoc Y;
  Z := Y * 2
```)
],
  "확장 연습문제: 비결정적 Imp 3": [
어떤 의미에서 `havoc`을 수행한 변수는 C 같은 저수준 언어의 초기화되지 않은 변수에 대략 대응합니다. `havoc`을 수행한 뒤에 그 변수는 고정되어 있지만 임의인 수를 담고 있습니다. 언어 정의에 들어 있는 비결정성의 원천은 대부분, 바로 프로그래머가 어느 쪽이 선택되든 신경 쓰지 않기 때문에 존재합니다(그래서 더 빨리 실행될 쪽을 컴파일러가 고르도록 열어 두는 것이 좋습니다).
],
  "확장 연습문제: 비결정적 Imp 4": ```lean
namespace Himp
```,
  "com": [
```lean
inductive Com : Type where
  | skip : Com
  | asgn : Ident → Aexp → Com
  | seq : Com → Com → Com
  | cond : Bexp → Com → Com → Com
  | whileDo : Bexp → Com → Com
  | havoc : Ident → Com  --  <--- NEW
```

#details(summary: [표기법 구현: 명령, 매크로 규칙])[
```lean
namespace Com

/-- Havoc -/
syntax:max "havoc" ppHardSpace ident : imp_com

open Lean

scoped macro_rules
  | `(imp { $s }) => do
    let stx ← match s with
      | `(imp_com| skip) => ``(Com.skip)
      | `(imp_com| havoc $x:ident) => ``(Com.havoc $x)
      | `(imp_com| $x:ident) => ``(($x : Com))
      | `(imp_com| $c₁ ; $c₂) =>
        ``(Com.seq (imp {$c₁}) (imp {$c₂}))
      | `(imp_com| $x:ident := $a) =>
        ``(Com.asgn $x (aexp {$a}))
      | `(imp_com| if ($b) {$c₁} else {$c₂}) =>
        ``(Com.cond (bexp {$b}) (imp {$c₁}) (imp {$c₂}))
      | `(imp_com| while ($b) {$c}) =>
        ``(Com.whileDo (bexp {$b}) (imp {$c}))
      | `(imp_com| ~$c) => `(($c : Com))
      | _ => Macro.throwUnsupported
    return Imp.Elab.withSourceInfoOf s stx

end Com

open scoped Com

namespace Delab
open Lean PrettyPrinter Imp.Delab

@[app_unexpander Com.havoc]
def unexpandComHavoc : Unexpander
  | `($_ $x:ident) => `(imp { havoc $x:ident })
  | _ => throw ()

attribute [app_unexpander Com.skip] unexpandComSkip
attribute [app_unexpander Com.asgn] unexpandComAsgn
attribute [app_unexpander Com.seq] unexpandComSeq
attribute [app_unexpander Com.cond] unexpandComCond
attribute [app_unexpander Com.whileDo] unexpandComWhileDo

end Delab
```

```lean
/-- info: imp {havoc X} : Com -/
#guard_msgs in
#check imp { havoc X }
```
]
],
  "연습문제 himp_eval": body => exercise(stars: 2, name: "himp_eval", body),
  "ceval": [
```lean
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
      (hloop : Com.EvalR (imp {while (b) {c}}) st' st'') :
      EvalR (imp {while (b) {c}}) st st''
--  여기를 채우세요
```

#details(summary: [표기법 구현: 명령])[
```lean
open scoped HasEval

instance : HasEval Com State State where
  Eval := Com.EvalR

@[simp]
theorem Com.evalR_eq {c : Com} {st st' : State} :
    EvalR c st st' ↔ st =[ c ]=> st' := by rfl
```
]
],
  "havoc_example1": [
```lean
example : ∅ =[ havoc X ]=> (X →ₜ 0) := by
  sorry
```

```lean
example : ∅ =[ skip; havoc Z ]=> (Z →ₜ 42) := by
  sorry
```
],
  "Com.Equiv": ```lean
def Com.Equiv (c₁ c₂ : Com) : Prop :=
    ∀ {st st' : State},
      (st =[ c₁ ]=> st') ↔ (st =[ c₂ ]=> st')

instance : Equiv Com where
  equiv := Com.Equiv

@[simp]
theorem Com.equiv_notation {c₁ c₂ : Com} :
    c₁.Equiv c₂ ↔ c₁ ≃ c₂ := by rfl
@[simp]
theorem Com.equiv_def {c₁ c₂ : Com} : c₁ ≃ c₂ ↔
    ∀ {st st' : State},
      (st =[ c₁ ]=> st') ↔ (st =[ c₂ ]=> st') := by rfl
```,
  "확장 연습문제: 비결정적 Imp 5": none,
  "연습문제 havoc_swap": body => exercise(stars: 3, name: "havoc_swap", body),
  "pXY": ```lean
def pXY := imp { havoc X; havoc Y }

def pYX := imp { havoc Y; havoc X }
```,
  "pXY_cequiv_pYX": ```lean
theorem pXY_cequiv_pYX :
  (pXY ≃ pYX) ∨ ¬ (pXY ≃ pYX) := by
/- 힌트: 어느 시점에서 `TotalMap.update_permute`를 쓰고 싶을 수 있는데,
     그러면 아마 `X ≠ Y`가 가설로 남을 것입니다.
     이것은 `contradiction`으로 해결할 수 있습니다. -/
  sorry
```,
  "pXY_cequiv_pYX 2": none,
  "연습문제 havoc_copy": body => exercise(stars: 4, name: "havoc_copy", optional: true, body),
  "ptwice": ```lean
def ptwice :=
  (imp { havoc X; havoc Y })

def pcopy :=
  (imp { havoc X; Y := X })
```,
  "ptwice_equiv_pcopy": ```lean
theorem ptwice_equiv_pcopy :
  (ptwice ≃ pcopy) ∨ ¬(ptwice ≃ pcopy) := by

  sorry
```,
  "ptwice_cequiv_pcopy": [
여기서 사용하는 프로그램 동치의 정의는 영원히 루프를 돌 수도 있는 프로그램에 대해 미묘한 결과를 낳습니다. `Equiv`가 말하는 것은 동치인 두 프로그램의 가능한 _종료_ 결과들의 집합이 같다는 것입니다. 그런데 Himp처럼 비결정성이 있는 언어에서는 어떤 프로그램은 항상 종료하고, 어떤 프로그램은 항상 발산하며, 어떤 프로그램은 비결정적으로 어떤 실행에서는 종료하고 다른 실행에서는 발산할 수 있습니다. 다음 연습문제들 가운데 마지막 것인 `p₅_p₆_equiv`가 이 현상을 보여 줍니다.
],
  "연습문제 p₁_p₂_term": body => exercise(stars: 4, name: "p₁_p₂_term", level: "advanced", body),
  "p₁": ```lean
def p₁ : Com :=
  imp {
    while (¬ (X = 0)) {
       havoc Y;
       X := X + 1
    }
  }

def p₂ : Com :=
  imp {
    while (¬ (X = 0)) {
       skip
    }
  }

```,
  "p₁_may_diverge": [
```lean
theorem p₁_may_diverge (st st' : State) (h : st[X] ≠ 0) :
  ¬ (st =[ p₁ ]=> st') := by
  sorry
```

```lean
theorem p₂_may_diverge (st st' : State) (h : st[X] ≠ 0) :
  ¬ (st =[ p₂ ]=> st') := by
  sorry
```
],
  "p1_may_diverge": [
#exercise(stars: 4, name: "p₁_p₂_equiv", level: "advanced")[
이 두 보조정리를 사용해 `p₁`과 `p₂`가 실제로 동치임을 증명하세요.

```lean
theorem p₁_p₂_equiv : p₁ ≃ p₂ := by
  sorry
```
]
],
  "연습문제 p₃_p₄_inequiv": body => exercise(stars: 4, name: "p₃_p₄_inequiv", level: "advanced", body),
  "p₃": [
```lean
def p₃ : Com :=
  imp {
    Z := 1;
    while (X ≠ 0) {
      havoc X;
      havoc Z
    }
  }

def p₄ : Com :=
  imp {
    X := 0;
    Z := 1
  }
```

```lean
theorem p₃_p₄_inequiv : ¬ (p₃ ≃ p₄) := by
  sorry
```
],
  "p₄": none,
  "연습문제 p₅_p₆_equiv": body => exercise(stars: 5, name: "p₅_p₆_equiv", level: "advanced", optional: true, body),
  "p₅": [
```lean
def p₅ : Com :=
  imp {
    while (X ≠ 1) {
      havoc X
    }
  }

def p₆ : Com := imp { X := 1 }
```

```lean
theorem p₅_p₆_equiv : p₅ ≃ p₆ := by
  sorry
```
],
  "p₆": ```lean
end Himp
```,
  // 추가 연습문제
  "추가 연습문제 1": none,
  "연습문제 swap_noninterfering_assignments": body => exercise(stars: 3, name: "swap_noninterfering_assignments", optional: true, body),
  "swap_noninterfering_assignments": ```lean
theorem swap_noninterfering_assignments (l₁ l₂ : Ident) (a₁ a₂ : Aexp)
  (hl : l₁ ≠ l₂)
  (h₁ : VarNotUsedInAexp l₁ a₂)
  (h₂ : VarNotUsedInAexp l₂ a₁) :
  imp { l₁ := a₁; l₂ := a₂ } ≃ imp { l₂ := a₂; l₁ := a₁ } := by
    sorry
```,
  "swap_noninterfering_assignments 2": [
#exercise(stars: 4, name: "for_while_equiv", optional: true)[
이 연습문제는 #xlink(<lf-Imp>)[Imp] 장의 선택 연습문제 `add_for_loop`를 확장한 것입니다. 그 연습문제에서는 명령 언어에 C 스타일의 `for` 루프를 추가하라고 했습니다. 다음 명령이

```
for (c₁; b; c₂) {
  c₃
}
```

다음 명령과 동치임을 증명하세요.

```
c₁;
while (b) {
  c₃;
  c₂
}
```
]
],
  "연습문제 cApprox": body => exercise(stars: 4, name: "cApprox", level: "advanced", optional: true, body),
  "capprox": [
```lean
def Approx (c₁ c₂ : Com) : Prop := forall (st st' : State),
  (st =[ c₁ ]=> st') → (st =[ c₂ ]=> st')
```

예를 들어 다음 프로그램 `c₁`은

```
while (X ≠ 1) {
  X := X - 1
}
```

`c₂`, 즉 `X := 1`을 근사하지만, `c₂`는 `c₁`을 근사하지 않습니다. `X = 0`일 때 `c₁`은 종료하지 않지만 `c₂`는 종료하기 때문입니다. 두 프로그램이 양방향으로 서로를 근사하면 둘은 동치입니다.
],
  "c₃": [
```lean
def c₃ : Com := sorry
def c₄ : Com := sorry
```

```lean
theorem c₃_c₄_different : ¬ (Approx c₃ c₄) ∧ ¬ (Approx c₄ c₃) := by
  sorry
```
],
  "cmin": ```lean
def cMin : Com := sorry

theorem cMin_minimal (c : Com) : Approx cMin c := by
  sorry
```,
  "zprop": [
```lean
def zprop (c : Com) : Prop :=
  sorry
```

```lean
theorem zprop_preserving (c c' : Com) (hc : zprop c)
    (ha : Approx c c') : zprop c' := by
  sorry
```
],
  "zprop_preserving": none,
)

#equiv(..side(ids, parts, tokens: tokens))

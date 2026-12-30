// Repr: 표현 술어: 이 판의 몫. 본문은 /common/slf/repr.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/slf/repr.typ": repr-chapter
#show: chapter

#let ids = (
  "Repr": <slf-Repr>,
  "첫 번째 훑어보기": <slf-Repr--1>,
  "리스트 표현 술어": <slf-Repr--1-1>,
  "MList의 다른 특성화": <slf-Repr--1-2>,
  "두 가변 리스트의 제자리 연결": <slf-Repr--1-3>,
  "연결 리스트를 위한 스마트 생성자": <slf-Repr--1-4>,
  "리스트 복사 함수": <slf-Repr--1-5>,
  "리스트 길이 함수": <slf-Repr--1-6>,
  "리스트 길이 함수의 다른 구현": <slf-Repr--1-7>,
  "리스트 해제 함수": <slf-Repr--1-8>,
  "리스트 제자리 뒤집기 함수": <slf-Repr--1-9>,
  "더 자세히": <slf-Repr--2>,
  "리스트와 크기로 표현한 스택": <slf-Repr--2-1>,
  "트리 표현 술어 MTree의 형식화": <slf-Repr--2-2>,
  "MTree의 다른 특성화": <slf-Repr--2-3>,
  "MTree를 위한 추가 도구": <slf-Repr--2-4>,
  "트리의 깊은 복사": <slf-Repr--2-5>,
  "트리 항목의 합 계산": <slf-Repr--2-6>,
  "지역 상태를 가진 카운터 함수의 검증": <slf-Repr--2-7>,
  "선택 자료": <slf-Repr--3>,
  "고차 반복 연산자의 명세": <slf-Repr--3-1>,
  "가변 리스트에 대한 반복자의 명세": <slf-Repr--3-2>,
  "반복자를 사용한 가변 리스트의 길이 계산": <slf-Repr--3-3>,
  "연속 전달 스타일의 팩토리얼 함수": <slf-Repr--3-4>,
  "연속 전달 스타일의 제자리 연결 함수": <slf-Repr--3-5>,
  "역사적 배경": <slf-Repr--3-6>,
)

#let tokens = (
  "hprop": (body: [`HProp`], batchim: true),
  "triple": (body: [`Triple`], batchim: true, rieul: true),
  "(r:val)": (body: [`(r : Val)`], batchim: true, rieul: true),
  "(p:loc),": (body: [`(p : Loc),`], batchim: true),
  "val_loc": (body: [`Val.loc`], batchim: true),
  "\\∃": (body: [`\exists`], batchim: false),
  "(\\∃": (body: [`(\exists`], batchim: false),
  "∃": (body: [`\exists`], batchim: false),
  "⇒": (body: [`=>`], batchim: false),
  "nil": (body: [`[]`], batchim: false),
  "cons": (body: [`::`], batchim: true),
  "mnil()": (body: [`mnil ()`], batchim: true, rieul: true),
  "f()": (body: [`f ()`], batchim: false),
  "'x;": (body: [#raw("`x;")], batchim: true),
  "'q": (body: [#raw("`q")], batchim: false),
  "val_new_hrecord_2": (body: [`valNewHrecord2`], batchim: false),
  "get_and_free": (body: [`getAndFree`], batchim: false),
  "mrev_aux": (body: [`mrevAux`], batchim: false),
  "length L' + 1 = length (x :: L')": (body: [`L'.length + 1 = (x :: L').length`], batchim: false),
  "length (x :: L')": (body: [`(x :: L').length`], batchim: false),
  "length L' + 1": (body: [`L'.length + 1`], batchim: true, rieul: true),
  "length L": (body: [`L.length`], batchim: false),
  "Mlist q L": (body: [`MList L q`], batchim: false),
  "Mlist p (x::L)": (body: [`MList (x :: L) p`], batchim: false),
  "tree": (body: [`Tree`], batchim: false),
  "Leaf": (body: [`Tree.leaf`], batchim: false),
  "Node": (body: [`Tree.node`], batchim: false),
  "Mtree": (body: [`MTree`], batchim: false),
  "Mtree [Node n T₁ T₂] p": (body: [`MTree (.node n T₁ T₂) p`], batchim: false),
  "tree_sub T₁ T": (body: [`TreeSub T₁ T`], batchim: false),
  "induction_wf IH: tree_sub T": (body: [`induction_wf IH : TreeSub T`], batchim: false),
  "tree_sub": (body: [`TreeSub`], batchim: false),
  "tree_copy": (body: [`treeCopy`], batchim: false),
  "create_counter": (body: [`createCounter`], batchim: false),
  "create_counter()": (body: [`createCounter ()`], batchim: false),
  "repeat": (body: [`«repeat»`], batchim: false),
  "repeat n f": (body: [`«repeat» f n`], batchim: true),
  "repeat f n": (body: [`«repeat» f n`], batchim: true),
  "list val → hprop": (body: [`List Val → HProp`], batchim: true),
  "fun (K:list val) ⇒ ...": (body: [`fun (K : List Val) => ...`], batchim: false),
  "xapp (triple_miter (fun K ⇒ ...))": (body: [`xapp (triple_miter (fun K => ...))`], batchim: false),
  "mlength_using_miter": (body: [`mlengthUsingMiter`], batchim: false),
  "mlength_using_iter": (body: [`mlengthUsingMiter`], batchim: false),
  "xfun; intros f Hf": (body: [`xfun; intro f Hf`], batchim: false),
  "cps_facto_aux": (body: [`cpsFactoAux`], batchim: false),
  "cps_facto": (body: [`cpsFacto`], batchim: false),
  "cps_append_aux": (body: [`cpsAppendAux`], batchim: false),
  "cps_append": (body: [`cpsAppend`], batchim: false),
)

#let parts = (
  // Repr
  "Repr 1": [
```lean
-- Lean에는 Coq의 `Implicit Types`가 없으므로, 아래의 바인더는 모두 타입을 적습니다.
namespace SLF.Repr

open SLF.TLC SLF.LibSepFmap SLF.LibSepVar SLF.LibSepReference
open scoped SLF.LibSepSimpl
open SLF.LibSepReference.DemoPrograms
open SLF.Basic (getAndFree)
```

```lean
-- Coq판은 TLC 라이브러리의 택틱을 씁니다. 코어 Lean에 없는 것은 여기서 정의합니다.

/-- TLC의 `case_if`: 목표의 첫 `if`에 대해 경우를 나누고(`split`), 가설이 서로
    모순인 경우(`C : ↑p = ↑null`과 `¬ p = null` 같은)는 바로 없앱니다. -/
scoped macro "case_if" : tactic =>
  `(tactic| (split <;> try (first
    | contradiction
    | (injections; contradiction)
    | (subst_vars; contradiction)
    | (simp only [ne_eq, Classical.not_not, Val.loc.injEq] at *; contradiction))))

/-- TLC의 `rew_list`: 리스트 식을 정규화합니다(`length (x :: L)`를
    `length L + 1`로, `(L₁ ++ L₂) ++ L₃`을 `L₁ ++ (L₂ ++ L₃)`으로, …). -/
scoped macro "rew_list" : tactic =>
  `(tactic| (set_option linter.unusedSimpArgs false in
             simp -failIfUnchanged only [List.length_nil, List.length_cons,
               List.length_append, List.length_reverse, List.nil_append, List.append_nil,
               List.cons_append, List.singleton_append, List.append_assoc,
               List.reverse_nil, List.reverse_cons, List.reverse_append]))

/-- TLC의 `math_rewrite (E)`: 등식 `E`를 `math`로 증명하고 그 등식으로 고쳐
    씁니다. -/
scoped macro "math_rewrite " "(" E:term ")" : tactic =>
  `(tactic| rewrite [show $E by math])
```

```lean
/-- TLC의 `list_sub`: `ListSub L₁ L₂`는 `L₁`이 `L₂`의 (진) 꼬리임을
    단언합니다. -/
inductive ListSub {A : Type} : List A → List A → Prop where
  | cons (x : A) (L : List A) :
      ListSub L (x :: L)
  | tail (x : A) (L₁ L₂ : List A) :
      ListSub L₁ L₂ →
      ListSub L₁ (x :: L₂)

theorem list_sub_wf {A : Type} : WellFounded (@ListSub A) := by
  constructor; intro L
  induction L with
  | nil => constructor; intro L' H; cases H
  | cons x L IH =>
    constructor; intro L' H
    cases H with
    | cons => exact IH
    | tail _ _ _ H => exact IH.inv H

-- Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로 Coq의 `Hint Resolve`와
-- `Hint Constructors`는 그대로 옮기지 않습니다. 다만 이 장에서는 `macro_rules`를
-- 이용해 어느 정도 대체합니다.
-- `induction_wf IH : ListSub L`이 정초성을 스스로 찾게 합니다(Coq의
-- `Hint Resolve list_sub_wf : wf`).
scoped macro_rules
  | `(tactic| wf_auto) => `(tactic| exact list_sub_wf)

-- Coq의 `xapp`이 `eauto`로 푸는 부수 조건을 Lean의 `xapp`도 풀게 합니다.
-- `ListSub L (x :: L)`(Coq의 `Hint Constructors list_sub`)과, `xif`가 준 가설
-- `¬ ↑q = ↑null`로부터 얻는 `q ≠ null`입니다.
scoped macro_rules
  | `(tactic| xapp_side) => `(tactic| exact ListSub.cons _ _)

scoped macro_rules
  | `(tactic| xapp_side) => `(tactic| (intro E; exact absurd (congrArg Val.loc E) ‹_›))
```
],
  // 첫 번째 훑어보기
  "첫 번째 훑어보기 1": [
- `xpull`: `==>`의 좌변에서 순수 사실과 양화사를 추출합니다.
- `xchange E`: 결론이 `H₁ ==> H₂` 또는 `H₁ = H₂` 꼴인 보조정리 `E`를 활용합니다.
- `xchange <- E`: `E`가 결론이 `H₁ = H₂` 꼴인 보조정리일 때 함축 `H₂ ==> H₁`을 활용합니다.
- `xchanges`는 `xchange` 뒤에 `xsimpl`을 붙인 것의 약칭입니다.
- `xfun`: 함수 정의에 대해 추론합니다.
- `xtriple`: 추상 함수에 대한 명세를 확립합니다.
- `rintro`(Lean 택틱): `intro`와 비슷하지만 패턴을 받습니다. 특히 패턴 `rfl`은 등식 가설을 도입하자마자 그 등식으로 치환합니다.
- `rew_list`: 리스트 식을 정규화합니다. TLC 라이브러리의 같은 이름의 택틱을 본떠 이 장의 앞부분에서 정의합니다.
],
  "첫 번째 훑어보기 2": [
Coq판에서는 x-택틱 뒤에 별표 기호를 붙여 `eauto`를 호출하게 할 수 있지만, Lean판의 x-택틱에는 이 기능이 없습니다. x-택틱이 남기는 `↑p = ↑p` 같은 간단한 목표는 `rfl`이나 `math` 같은 택틱으로 직접 닫습니다. 연습문제는 모두 이런 식으로 풀 수 있습니다.
],
  // 리스트 표현 술어
  "head": ```lean
def head : Field := 0
def tail : Field := 1
```,
  "MList": ```lean
def MList (L : List Val) (p : Loc) : HProp :=
  match L with
  | [] => \[p = null]
  | x :: L' => \exists (q : Loc), (p ~~~> `{ head := x; tail := q }) \* (MList L' q)
```,
  // MList의 다른 특성화
  "MList_nil": ```lean
theorem MList_nil (p : Loc) :
    (MList [] p) = \[p = null] := by
  rfl

theorem MList_cons (p : Loc) (x : Val) (L' : List Val) :
    MList (x :: L') p =
    \exists (q : Loc), (p ~~~> `{ head := x; tail := q }) \* (MList L' q) := by
  rfl
```,
  "MList의 다른 특성화 1": [
아래에 보인 해당 보조정리는 `if p = null then X else Y` 구문을 사용해 진술되어 있습니다. 여기서 조건 `p = null`은 불리언 값이 아니라 명제이지만, 위치의 동등성은 결정 가능(decidable)하므로 Lean의 `if`는 이 명제에 따라 바로 분기할 수 있습니다. (Coq판은 이를 위해 고전 논리를 활용하는 TLC 라이브러리의 `If` 구문을 씁니다.) 조건이 참인지 거짓인지에 대한 경우 분석은 택틱 `case_if`로 편리하게 수행할 수 있습니다. 이 택틱은 TLC의 같은 이름의 택틱을 본떠 이 장의 앞부분에서 정의한 것으로, Lean의 `split`으로 경우를 나눈 뒤 가설끼리 모순되는 경우를 바로 없앱니다.
],
  "MList_if": ```lean
theorem MList_if (p : Loc) (L : List Val) :
        (MList L p)
    ==> (if p = null
          then \[L = []]
          else \exists (x : Val) (q : Loc) (L' : List Val), \[L = x :: L']
               \* (p ~~~> `{ head := x; tail := q }) \* (MList L' q)) := by
```,
  "MList의 다른 특성화 2": ```lean
  sorry
```,
  "MList의 다른 특성화 3": ```lean
attribute [irreducible] MList
```,
  // 두 가변 리스트의 제자리 연결
  "append": ```lean
-- 레코드 연산은 공리이므로 계산할 수 없는 정의가 됩니다.
noncomputable def append : Val :=
  <{ fix `f `p1 `p2 =>
       let `q1 = `p1`.tail in
       let `b = (`q1 = null) in
       if `b
         then `p1`.tail := `p2
         else `f `q1 `p2 }>
```,
  "triple_append": ```lean
theorem triple_append :
    ∀ (L₁ L₂ : List Val) (p₁ p₂ : Loc),
    p₁ ≠ null →
    Triple (append p₁ p₂)
      (MList L₁ p₁ \* MList L₂ p₂)
      (fun _ => MList (L₁ ++ L₂) p₁) := by
```,
  "두 가변 리스트의 제자리 연결 1": [
Lean의 `intro`는 보조정리 진술의 변수와 가설에 차례로 이름을 붙입니다. 여기서는 변수에 진술의 이름을 그대로 주고, 가설에 `N`이라는 이름을 붙입니다. (Coq판은 이미 이름이 붙은 변수를 건너뛰고 가설에만 이름을 붙이는 TLC 택틱 `introv`를 씁니다.)
],
  "두 가변 리스트의 제자리 연결 2": ```lean
  intro L₁ L₂ p₁ p₂ N
```,
  "두 가변 리스트의 제자리 연결 3": [
귀납 원리는 `L₁`의 꼬리에 대한 가설을 제공합니다. 술어 `ListSub L₁' L₁`은 어떤 `x`에 대해 `L₁`이 `x :: L₁'`로 분해됨을 단언합니다. `ListSub`는 TLC 라이브러리의 `list_sub`를 옮겨 이 장의 앞부분에서 정의한 것이며, TLC에서처럼 꼬리의 꼬리로 내려가는 경우도 생성자 `ListSub.tail`로 포함합니다.
],
  "두 가변 리스트의 제자리 연결 4": ```lean
  revert p₁; induction_wf IH : ListSub L₁; intro p₁ N; xwp
```,
  "두 가변 리스트의 제자리 연결 5": ```lean
  xchange (MList_if p₁); case_if
```,
  "두 가변 리스트의 제자리 연결 6": ```lean
  xpull
```,
  "두 가변 리스트의 제자리 연결 7": [
Lean의 `rintro` 택틱에 패턴 `rfl`을 주면 등식 가설을 도입하자마자 그 등식으로 치환합니다. 즉 `rintro rfl`은 `intro E; subst E`의 약칭입니다.
],
  "두 가변 리스트의 제자리 연결 8": ```lean
  rintro x q₁ L₁' rfl
```,
  "두 가변 리스트의 제자리 연결 9": ```lean
  xapp; xapp; xif <;> intro Cq₁
```,
  "두 가변 리스트의 제자리 연결 10": ```lean
  · xchange (MList_if q₁); case_if; xpull
    rintro rfl
```,
  "두 가변 리스트의 제자리 연결 11": ```lean
    xapp; xchange <- MList_cons
```,
  "두 가변 리스트의 제자리 연결 12": [
위에서 `xchange` 택틱은 연산을 마친 뒤 좌변이 우변과 일치하므로 목표를 해소합니다. 자세한 과정을 보려면 스크립트의 해당 줄을 `xapp; apply himpl_trans; xchange <- MList_cons; apply himpl_refl`로 바꿔 보세요.
],
  "두 가변 리스트의 제자리 연결 13": none,
  "두 가변 리스트의 제자리 연결 14": ```lean
  · xapp; xchange <- MList_cons
```,
  // 연결 리스트를 위한 스마트 생성자
  "mnil": ```lean
def mnil : Val :=
  <{ fun `u =>
       null }>
```,
  "triple_mnil": ```lean
theorem triple_mnil :
    Triple <{ mnil () }>
      \[]
      (funloc p => MList [] p) := by
  xwp
```,
  "연결 리스트를 위한 스마트 생성자 1": ```lean
  xval
```,
  "연결 리스트를 위한 스마트 생성자 2": ```lean
  have E := MList_nil null
```,
  "연결 리스트를 위한 스마트 생성자 3": ```lean
  xchange <- E
  · rfl
```,
  "연결 리스트를 위한 스마트 생성자 4": [
이 단계에서 `xsimpl` 택틱은 `p`를 `null`로 자동으로 인스턴스화할 수 있고, `rfl`은 남은 목표 `↑null = ↑null`이 성립함을 확인합니다.
],
  "연결 리스트를 위한 스마트 생성자 5": ```lean
  xsimpl; rfl
```,
  "연결 리스트를 위한 스마트 생성자 6": [
위의 증명은 `xchanges` 택틱을 사용하면 크게 줄일 수 있습니다. 이 택틱은 `xchange <- E` 뒤에 `xsimpl`을 붙인 것의 약칭입니다. `xchanges <- (MList_nil null)`이 남기는 목표 `null = null`과 `↑null = ↑null`은 `<;> rfl`로 한꺼번에 닫습니다.
],
  "triple_mnil'": ```lean
theorem triple_mnil' :
    Triple <{ mnil () }>
      \[]
      (funloc p => MList [] p) := by
  xwp; xval; xchanges <- (MList_nil null) <;> rfl

-- Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로 Coq의
-- `Hint Resolve … : triple`은 그대로 옮기지 않습니다. 다만 이 장에서는 속성
-- `triple`을 이용해 어느 정도 대체합니다.
attribute [triple] triple_mnil
```,
  "mcons": ```lean
noncomputable def mcons : Val :=
  <{ fun `x `q =>
       `{ head := `x; tail := `q } }>
```,
  "triple_mcons": ```lean
theorem triple_mcons (x : Val) (q : Loc) :
    Triple (mcons x q)
      \[]
      (funloc p => p ~~~> `{ head := x ; tail := q }) := by
```,
  "연결 리스트를 위한 스마트 생성자 7": ```lean
  xwp; xapp triple_new_hrecord_2 <;> try rfl
  xsimpl; intros; rfl
```,
  "triple_mcons'": ```lean
theorem triple_mcons' (L : List Val) (x : Val) (q : Loc) :
    Triple (mcons x q)
      (MList L q)
      (funloc p => MList (x :: L) p) := by
  xapp triple_mcons
  intro p; xchange <- MList_cons; xsimpl; rfl
```,
  "연결 리스트를 위한 스마트 생성자 8": [
실제로는 이 두 번째 명세가 첫 번째 명세보다 더 자주 유용하므로, 이 명세에 속성 `triple`을 붙여 `xapp`이 찾아 쓰게 합니다. 필요한 곳에서는 여전히 `xapp triple_mcons`를 호출하여 첫 번째 명세를 활용할 수 있습니다.
],
  "연결 리스트를 위한 스마트 생성자 9": ```lean
attribute [triple] triple_mcons'
```,
  // 리스트 복사 함수
  "mcopy": ```lean
noncomputable def mcopy : Val :=
  <{ fix `f `p =>
       let `b = (`p = null) in
       if `b
         then mnil ()
         else
           let `x = `p`.head in
           let `q = `p`.tail in
           let `q2 = (`f `q) in
           mcons `x `q2 }>
```,
  "triple_mcopy": ```lean
theorem triple_mcopy :
    ∀ (L : List Val) (p : Loc),
    Triple (mcopy p)
      (MList L p)
      (funloc p' => (MList L p) \* (MList L p')) := by
```,
  "리스트 복사 함수 1": ```lean
  intro L p; revert p; induction_wf IH : ListSub L
  xwp; xapp; xchange MList_if; xif
  · intro C
```,
  "리스트 복사 함수 2": [
`C`는 단순히 `p = null`이 아니라 사실은 `Val.loc p = Val.loc null`(목표에서는 `↑p = ↑null`로 표시됩니다)이라는 점에 유의하세요. `subst_vars`를 호출해도 이 등식으로는 아무것도 치환되지 않는 이유가 이 때문입니다. 필요하다면 `injection C`나 `cases C`를 사용해 이 등식을 활용하세요. 다만 이 증명에서는 그럴 필요가 없습니다.
],
  "리스트 복사 함수 3": ```lean
    case_if -- p ≠ null 인 경우를 자동으로 배제합니다
    xpull; intro E; subst L
    xapp; xsimpl
    · intros; rfl
    subst_vars; xchange <- MList_nil; rfl
  · intro C; case_if -- p = null 인 경우를 자동으로 배제합니다
    xpull; intro x q L' E; subst L
    xapp; xapp; xapp; intro q'
    xapp; intro p'
    xchange <- MList_cons; xsimpl; rfl
```,
  "리스트 복사 함수 4": [
Lean에 익숙한 사람이라면 같은 증명 스크립트를 다음과 같이 더 간결하게 작성할 것입니다. `rintro`에 새 이름 대신 패턴 `rfl`을 주면 즉석에서 치환하라는 뜻이 되고, `t₁ <;> t₂`는 `t₁`이 만든 모든 목표에 `t₂`를 적용한다는 것을 떠올려 봅시다.
],
  "triple_mcopy'": ```lean
theorem triple_mcopy' :
    ∀ (L : List Val) (p : Loc),
    Triple (mcopy p)
      (MList L p)
      (funloc p' => (MList L p) \* (MList L p')) := by
  intro L p; revert p; induction_wf IH : ListSub L
  xwp; xapp; xchange MList_if; xif <;> intro C <;> case_if <;> xpull
  · rintro rfl; xapp; xsimpl; intros; rfl; subst_vars; xchange <- MList_nil; rfl
  · rintro x q L' rfl; xapp; xapp; xapp; intro q'
    xapp; intro p'; xchange <- MList_cons; xsimpl; rfl
```,
  // 리스트 길이 함수
  "mlength": ```lean
noncomputable def mlength : Val :=
  <{ fix `f `p =>
       let `b = (`p = null) in
       if `b
         then 0
         else (let `q = `p`.tail in
               let `n = `f `q in
               `n + 1) }>
```,
  "연습문제 triple_mlength": body => exercise(stars: 3, name: "triple_mlength", body),
  "triple_mlength": ```lean
theorem triple_mlength :
    ∀ (L : List Val) (p : Loc),
    Triple (mlength p)
      (MList L p)
      (fun r => \[r = Val.int L.length] \* (MList L p)) := by
  sorry
```,
  // 리스트 길이 함수의 다른 구현
  "acclength": ```lean
noncomputable def acclength : Val :=
  <{ fix `f `c `p =>
       let `b = (`p <> null) in
       if `b then
         incr `c;
         let `q = `p`.tail in
         `f `c `q
       end }>

noncomputable def mlength' : Val :=
  <{ fun `p =>
       let `c = ref 0 in
       acclength `c `p;
       getAndFree `c }>
```,
  "연습문제 triple_mlength'": body => exercise(stars: 3, name: "triple_mlength'", body),
  "triple_mlength'": ```lean
--  여기를 채우세요

theorem triple_mlength' :
    ∀ (L : List Val) (p : Loc),
    Triple (mlength' p)
      (MList L p)
      (fun r => \[r = Val.int L.length] \* (MList L p)) := by
  sorry
```,
  // 리스트 해제 함수
  "mfree": ```lean
noncomputable def mfree : Val :=
  <{ fix `f `p =>
       let `b = (`p <> null) in
       if `b then
         let `q = `p`.tail in
         delete `p;
         `f `q
       end }>
```,
  "연습문제 Triple_mfree": body => exercise(stars: 3, name: "triple_mfree", body),
  "triple_mfree": ```lean
theorem triple_mfree :
    ∀ (L : List Val) (p : Loc),
    Triple (mfree p)
      (MList L p)
      (fun _ => \[]) := by
  sorry
```,
  // 리스트 제자리 뒤집기 함수
  "mrev_aux": ```lean
noncomputable def mrevAux : Val :=
  <{ fix `f `p1 `p2 =>
       let `b = (`p2 = null) in
       if `b
         then `p1
         else (
           let `p3 = `p2`.tail in
           `p2`.tail := `p1;
           `f `p2 `p3) }>

noncomputable def mrev : Val :=
  <{ fun `p =>
       mrevAux null `p }>
```,
  "연습문제 triple_mrev": body => exercise(stars: 4, name: "triple_mrev", optional: true, body),
  "triple_mrev": ```lean
--  여기를 채우세요

theorem triple_mrev :
    ∀ (L : List Val) (p : Loc),
    Triple (mrev p)
      (MList L p)
      (funloc q => MList L.reverse q) := by
  sorry
```,
  // 더 자세히
  // 리스트와 크기로 표현한 스택
  "리스트와 크기로 표현한 스택 1": ```lean
namespace SizedStack
```,
  "data": ```lean
def data : Field := 0
def size : Field := 1
```,
  "Stack": ```lean
def Stack (L : List Val) (s : Loc) : HProp :=
  \exists (p : Loc), s ~~~> `{ data := p; size := (L.length : Int) } \* (MList L p)
```,
  "create": ```lean
noncomputable def create : Val :=
  <{ fun `u =>
      `{ data := null; size := 0 } }>

theorem triple_create :
    Triple <{ create () }>
      \[]
      (funloc s => Stack [] s) := by
  xwp; xapp triple_new_hrecord_2 <;> try rfl
  intro s
  unfold Stack; xsimpl; rfl; xchange <- (MList_nil null); rfl
```,
  "sizeof": ```lean
noncomputable def sizeof : Val :=
  <{ fun `p =>
      `p`.size }>

theorem triple_sizeof (L : List Val) (s : Loc) :
    Triple (sizeof s)
      (Stack L s)
      (fun r => \[r = (L.length : Int)] \* Stack L s) := by
  xwp; unfold Stack; xpull; intro p; xapp; xsimpl; rfl
```,
  "push": ```lean
noncomputable def push : Val :=
  <{ fun `s `x =>
       let `p = `s`.data in
       let `p2 = mcons `x `p in
       `s`.data := `p2;
       let `n = `s`.size in
       let `n2 = `n + 1 in
       `s`.size := `n2 }>
```,
  "연습문제 triple_push": body => exercise(stars: 3, name: "triple_push", body),
  "triple_push": ```lean
theorem triple_push (L : List Val) (s : Loc) (x : Val) :
    Triple (push s x)
      (Stack L s)
      (fun _ => Stack (x :: L) s) := by
  sorry
```,
  "pop": ```lean
noncomputable def pop : Val :=
  <{ fun `s =>
       let `p = `s`.data in
       let `x = `p`.head in
       let `p2 = `p`.tail in
       delete `p;
       `s`.data := `p2;
       let `n = `s`.size in
       let `n2 = `n - 1 in
       `s`.size := `n2;
       `x }>
```,
  "연습문제 triple_pop": body => exercise(stars: 4, name: "triple_pop", body),
  "리스트와 크기로 표현한 스택 2": [
`pop` 연산에 대한 다음 명세를 증명하세요. 힌트: 위의 증명들에서처럼 `Stack`의 정의를 펼쳐야 하고, 어느 시점에서는 `L`에 대해 `cases`로 경우를 나누고 싶어질 것입니다.
],
  "triple_pop": ```lean
theorem triple_pop (L : List Val) (s : Loc) :
    L ≠ [] →
    Triple (pop s)
      (Stack L s)
      (fun x => \exists L', \[L = x :: L'] \* Stack L' s) := by
  sorry
```,
  "top": ```lean
noncomputable def top : Val :=
  <{ fun `s =>
       let `p = `s`.data in
       `p`.head }>
```,
  "연습문제 triple_top": body => exercise(stars: 2, name: "triple_top", optional: true, body),
  "triple_top": ```lean
theorem triple_top (L : List Val) (s : Loc) :
    L ≠ [] →
    Triple (top s)
      (Stack L s)
      (fun x => \exists L', \[L = x :: L'] \* Stack L s) := by
  sorry
```,
  "리스트와 크기로 표현한 스택 3": ```lean
end SizedStack
```,
  // 트리 표현 술어 MTree의 형식화
  "tree": ```lean
inductive Tree : Type where
  | leaf : Tree
  | node : Int → Tree → Tree → Tree
```,
  "item": ```lean
def item : Field := 0
def left : Field := 1
def right : Field := 2
```,
  "MTree": ```lean
def MTree (T : Tree) (p : Loc) : HProp :=
  match T with
  | .leaf => \[p = null]
  | .node n T₁ T₂ => \exists (p₁ p₂ : Loc),
         (p ~~~> `{ item := n; left := p₁; right := p₂ })
      \* (MTree T₁ p₁)
      \* (MTree T₂ p₂)
```,
  // MTree의 다른 특성화
  "MTree_Leaf": ```lean
theorem MTree_Leaf (p : Loc) :
    (MTree .leaf p) = \[p = null] := by
  rfl

theorem MTree_Node (p : Loc) (n : Int) (T₁ T₂ : Tree) :
    (MTree (.node n T₁ T₂) p) =
    \exists (p₁ p₂ : Loc),
         (p ~~~> `{ item := n; left := p₁; right := p₂ })
      \* (MTree T₁ p₁) \* (MTree T₂ p₂) := by
  rfl
```,
  "MTree_if": ```lean
theorem MTree_if (p : Loc) (T : Tree) :
        (MTree T p)
    ==> (if p = null
          then \[T = .leaf]
          else \exists (n : Int) (p₁ p₂ : Loc) (T₁ T₂ : Tree), \[T = .node n T₁ T₂]
               \* (p ~~~> `{ item := n; left := p₁; right := p₂ })
               \* (MTree T₁ p₁) \* (MTree T₂ p₂)) := by
  cases T with
  | leaf => xchange MTree_Leaf; intro M; case_if; xsimpl; rfl
  | node n T₁ T₂ =>
    xchange MTree_Node; intro p₁ p₂
    xchange hrecord_not_null; intro N; case_if; xsimpl; rfl
```,
  "MTree의 다른 특성화 1": ```lean
attribute [local irreducible] MTree
```,
  // MTree를 위한 추가 도구
  "tree_sub": ```lean
inductive TreeSub : Tree → Tree → Prop where
  | sub₁ (n : Int) (T₁ T₂ : Tree) :
      TreeSub T₁ (.node n T₁ T₂)
  | sub₂ (n : Int) (T₁ T₂ : Tree) :
      TreeSub T₂ (.node n T₁ T₂)

theorem tree_sub_wf : WellFounded TreeSub := by
  constructor; intro T
  induction T <;> constructor <;> intro T' H <;> cases H <;> assumption

scoped macro_rules
  | `(tactic| wf_auto) => `(tactic| exact tree_sub_wf)
```,
  "mnode": ```lean
noncomputable def mnode : Val :=
  valNewHrecord3 item left right
```,
  "triple_mnode": ```lean
theorem triple_mnode (n : Int) (p₁ p₂ : Loc) :
    Triple (mnode n p₁ p₂)
      \[]
      (funloc p => p ~~~> `{ item := n ; left := p₁ ; right := p₂ }) := by
  apply triple_new_hrecord_3 <;> rfl
```,
  "연습문제 triple_mnode'": body => exercise(stars: 2, name: "triple_mnode'", optional: true, body),
  "triple_mnode'": ```lean
theorem triple_mnode' (T₁ T₂ : Tree) (n : Int) (p₁ p₂ : Loc) :
    Triple (mnode n p₁ p₂)
      (MTree T₁ p₁ \* MTree T₂ p₂)
      (funloc p => MTree (.node n T₁ T₂) p) := by
  sorry

attribute [triple] triple_mnode'
```,
  // 트리의 깊은 복사
  "tree_copy": ```lean
noncomputable def treeCopy : Val :=
  <{ fix `f `p =>
       let `b = (`p = null) in
       if `b then null else (
         let `n = `p`.item in
         let `p1 = `p`.left in
         let `p2 = `p`.right in
         let `q1 = `f `p1 in
         let `q2 = `f `p2 in
         mnode `n `q1 `q2
      ) }>
```,
  "연습문제 triple_tree_copy": body => exercise(stars: 3, name: "triple_tree_copy", body),
  "triple_tree_copy": ```lean
theorem triple_tree_copy :
    ∀ (p : Loc) (T : Tree),
    Triple (treeCopy p)
      (MTree T p)
      (funloc q => (MTree T p) \* (MTree T q)) := by
  sorry
```,
  // 트리 항목의 합 계산
  "treeacc": ```lean
noncomputable def treeacc : Val :=
  <{ fix `f `c `p =>
       let `b = (`p <> null) in
       if `b then
         let `m = ! `c in
         let `x = `p`.item in
         let `m2 = `m + `x in
         `c := `m2;
         let `p1 = `p`.left in
         `f `c `p1;
         let `p2 = `p`.right in
         `f `c `p2
       end }>

noncomputable def mtreesum : Val :=
  <{ fun `p =>
       let `c = ref 0 in
       treeacc `c `p;
       getAndFree `c }>
```,
  "treesum": ```lean
def treesum (T : Tree) : Int :=
  match T with
  | .leaf => 0
  | .node n T₁ T₂ => n + treesum T₁ + treesum T₂
```,
  "연습문제 triple_mtreesum": body => exercise(stars: 4, name: "triple_mtreesum", optional: true, body),
  "triple_mtreesum": ```lean
--  여기를 채우세요

theorem triple_mtreesum :
    ∀ (T : Tree) (p : Loc),
    Triple (mtreesum p)
      (MTree T p)
      (fun r => \[r = treesum T] \* (MTree T p)) := by
  sorry
```,
  // 지역 상태를 가진 카운터 함수의 검증
  "create_counter": ```lean
def createCounter : Val :=
  <{ fun `u =>
       let `p = ref 0 in
       (fun_ `u => (incr `p; !`p)) }>
```,
  "CounterSpec": ```lean
def CounterSpec (f : Val) (p : Loc) : Prop :=
  ∀ (m : Int), Triple <{ f () }>
                 (p ~~> m)
                 (fun r => \[r = ↑(m + 1)] \* p ~~> (m + 1))
```,
  "triple_create_counter": ```lean
theorem triple_create_counter :
    Triple <{ createCounter () }>
      \[]
      (fun f => \exists p, (p ~~> 0) \* \[CounterSpec f p]) := by
```,
  "지역 상태를 가진 카운터 함수의 검증 1": ```lean
  xwp; xapp; intro p
  xfun; intro f Hf
  xsimpl
  · intro m
    -- 함수 f 호출에 대해 추론하려면 Hf를 활용하면 되는데, apply Hf를 호출하여
    -- 명시적으로 활용하거나 xapp을 호출하여 자동으로 활용할 수 있습니다.
    xapp
    xapp; xapp; rfl
```,
  "IsCounter": ```lean
def IsCounter (f : Val) (n : Int) : HProp :=
  \exists p, p ~~> n \* \[CounterSpec f p]
```,
  "triple_create_counter_abstract": ```lean
theorem triple_create_counter_abstract :
    Triple <{ createCounter () }>
      \[]
      (fun f => IsCounter f 0) := by
```,
  "지역 상태를 가진 카운터 함수의 검증 2": ```lean
  unfold IsCounter; apply triple_create_counter
```,
  "연습문제 triple_apply_counter_abstract": body => exercise(stars: 4, name: "triple_apply_counter_abstract", body),
  "triple_apply_counter_abstract": ```lean
theorem triple_apply_counter_abstract (f : Val) (n : Int) :
    Triple <{ f () }>
      (IsCounter f n)
      (fun r => \[r = ↑(n + 1)] \* (IsCounter f (n + 1))) := by
  sorry
```,
  "지역 상태를 가진 카운터 함수의 검증 3": ```lean
attribute [local irreducible] IsCounter
```,
  "test_counter": ```lean
def testCounter : Val :=
  <{ fun `u =>
       let `c1 = createCounter () in
       let `c2 = createCounter () in
       let `n1 = `c1 () in
       let `n2 = `c2 () in
       let `n3 = `c1 () in
       `n2 + `n3 }>
```,
  "연습문제 triple_test_counter": body => exercise(stars: 2, name: "triple_test_counter", optional: true, body),
  "triple_test_counter": ```lean
theorem triple_test_counter :
    Triple <{ testCounter () }>
      \[]
      (fun r => \[r = 3] \* (\exists (H : HProp), H)) := by
  sorry
```,
  // 선택 자료
  // 고차 반복 연산자의 명세
  "repeat": ```lean
def «repeat» : Val :=
  <{ fix `g `f `n =>
       let `b = (`n > 0) in
       if `b then
         `f ();
         let `n2 = `n - 1 in
         `g `f `n2
       end }>
```,
  "고차 반복 연산자의 명세 1": code-role("display")[```lean
n ≥ 0 →
Hypothesis_on_f →
Triple («repeat» f n)
  (I 0)
  (fun _ => I n)
```],
  "고차 반복 연산자의 명세 2": code-role("display")[```lean
∀ i,
0 ≤ i ∧ i < n →
Triple <{ f () }>
  (I i)
  (fun _ => I (i + 1))
```],
  "triple_repeat": ```lean
theorem triple_repeat (I : Int → HProp) (f : Val) (n : Int) :
    n ≥ 0 →
    (∀ i, 0 ≤ i ∧ i < n →
      Triple <{ f () }>
        (I i)
        (fun _ => I (i + 1))) →
    Triple («repeat» f n)
      (I 0)
      (fun _ => I n) := by
  intro Hn Hf
```,
  "고차 반복 연산자의 명세 3": code-role("display")[```lean
∀ m, 0 ≤ m ∧ m ≤ n →
Triple («repeat» f m)
  (I (n - m))
  (fun _ => I n)
```],
  "고차 반복 연산자의 명세 4": [
일반화된 명세가 `triple_repeat`의 진술을 함축함을 보이기 위해 Lean의 `suffices`를 사용합니다. `suffices G : P by tac`는 `P`를 가설 `G`로 삼아 원래 목표를 `tac`로 증명하게 한 뒤, `P`를 남은 목표로 남깁니다. 원래 목표의 `I 0`을 `I (n - n)`으로 바꾸는 데에는 `rewrite [show (0 : Int) = n - n by math]`를 씁니다.
],
  "고차 반복 연산자의 명세 5": ```lean
  suffices G : ∀ m, 0 ≤ m ∧ m ≤ n →
    Triple («repeat» f m)
      (I (n - m))
      (fun _ => I n) by
    rewrite [show (0 : Int) = n - n by math]; apply G; math
```,
  "고차 반복 연산자의 명세 6": ```lean
  intro m; induction_wf IH : (downto 0) m; intro Hm
  xwp; xapp; xif <;> intro C
```,
  "고차 반복 연산자의 명세 7": ```lean
  · xapp
    · math
    xapp
```,
  "고차 반복 연산자의 명세 8": ```lean
    xapp
    · math
    · math
```,
  "고차 반복 연산자의 명세 9": [
산술 등식 하나를 활용해야 합니다. 이를 위해 `math_rewrite`를 사용하는데, 이는 `math` 택틱으로 증명한 등식을 단언한 뒤 곧바로 그 등식으로 `rewrite`를 호출해 주는 편리한 택틱입니다. TLC 라이브러리의 같은 이름의 택틱을 본떠 이 장의 앞부분에서 정의했습니다.
],
  "고차 반복 연산자의 명세 10": ```lean
    math_rewrite (n - m + 1 = n - (m - 1)); xsimpl
```,
  "고차 반복 연산자의 명세 11": ```lean
  · xval; math_rewrite (n - m = n); xsimpl
```,
  // 가변 리스트에 대한 반복자의 명세
  "miter": ```lean
noncomputable def miter : Val :=
  <{ fix `g `f `p =>
       let `b = (`p <> null) in
       if `b then
         let `x = `p`.head in
         `f `x;
         let `q = `p`.tail in
         `g `f `q
       end }>
```,
  "연습문제 triple_miter": body => exercise(stars: 5, name: "triple_miter", body),
  "triple_miter": ```lean
theorem triple_miter (I : List Val → HProp) (L : List Val) (f : Val) (p : Loc) :
    (∀ (x : Val) (L₁ L₂ : List Val), L = L₁ ++ x :: L₂ →
      Triple <{ f x }>
        (I L₁)
        (fun _ => I (L₁ ++ [x]))) →
    Triple (miter f p)
      (MList L p \* I [])
      (fun _ => MList L p \* I L) := by
  sorry
```,
  // 반복자를 사용한 가변 리스트의 길이 계산
  "연습문제 triple_mlength_using_miter": body => exercise(stars: 4, name: "triple_mlength_using_miter", body),
  "mlength_using_miter": ```lean
noncomputable def mlengthUsingMiter : Val :=
  <{ fun `p =>
       let `c = ref 0 in
       let `f = (fun_ `x => incr `c) in
       miter `f `p;
       getAndFree `c }>

theorem triple_mlength_using_miter (p : Loc) (L : List Val) :
    Triple (mlengthUsingMiter p)
      (MList L p)
      (fun r => \[r = (L.length : Int)] \* MList L p) := by
  sorry
```,
  // 연속 전달 스타일의 팩토리얼 함수
  "cps_facto_aux": ```lean
def cpsFactoAux : Val :=
  <{ fix `f `n `k =>
       let `b = `n <= 1 in
       if `b
         then `k 1
         else let `k2 = (fun_ `r => let `r2 = `n * `r in `k `r2) in
              let `n2 = `n - 1 in
              `f `n2 `k2 }>

def cpsFacto : Val :=
  <{ fun `n =>
       let `k = (fun_ `r => `r) in
       cpsFactoAux `n `k }>

open SLF.Basic.Facto
```,
  "연습문제 triple_cps_facto_aux": body => exercise(stars: 4, name: "triple_cps_facto_aux", optional: true, body),
  "연속 전달 스타일의 팩토리얼 함수 1": [
`cpsFactoAux`를 검증하세요. 힌트: 귀납법을 준비하려면 늘 쓰던 패턴인 `induction_wf IH : (downto 0) n`을 사용하세요. 함수 정의에 대해 추론하려면 `xfun`을 사용하세요. 재귀 호출에 대해 추론하려면 귀납 가설 `IH`를 활용해야 하는데, 이 가설은 `Int → Int` 타입의 함수 `F`에 대해 전칭 양화되어 있습니다. 이를 활용하려면 `xapp (IH _ _ (F := fun a => ..))`처럼 이름 붙은 인자 `F := …`로 함수를 지정하세요. `_`로 남긴 명제 인자는 새 목표가 됩니다. 여기에 제공하는 함수는 코드에 나타나는 연속 `k₂`의 동작을 기술해야 합니다. 수학적 추론에는 `factorec`의 증명에서와 같은 패턴을 사용하여 `rewrite [facto_init n _]`와 `rewrite [facto_step n _]` 택틱을 적용하세요.
],
  "triple_cps_facto_aux": ```lean
theorem triple_cps_facto_aux :
    ∀ (n : Int) (k : Val) (F : Int → Int),
    n ≥ 0 →
    (∀ (a : Int), Triple <{ k a }> \[] (fun r => \[r = F a])) →
    Triple (cpsFactoAux n k)
      \[]
      (fun r => \[r = F (facto n)]) := by
  sorry
```,
  "연습문제 triple_cps_facto": body => exercise(stars: 2, name: "triple_cps_facto", optional: true, body),
  "연속 전달 스타일의 팩토리얼 함수 2": [
`cpsFacto`를 검증하세요. 힌트: `xapp (triple_cps_facto_aux n k F _)` 꼴의 구문을 사용하여 항등 연속의 동작을 기술하는 함수 `F`를 제공하세요.
],
  "triple_cps_facto": ```lean
theorem triple_cps_facto (n : Int) :
    n ≥ 0 →
    Triple (cpsFacto n)
      \[]
      (fun r => \[r = facto n]) := by
  sorry
```,
  // 연속 전달 스타일의 제자리 연결 함수
  "cps_append_aux": ```lean
noncomputable def cpsAppendAux : Val :=
  <{ fix `f `p1 `p2 `k =>
       let `b = (`p1 = null) in
       if `b
         then `k `p2
         else
           let `q1 = `p1`.tail in
           let `k2 = (fun_ `r => (`p1`.tail := `r; `k `p1)) in
           `f `q1 `p2 `k2 }>

noncomputable def cpsAppend : Val :=
  <{ fun `p1 `p2 =>
      let `f = (fun_ `r => `r) in
      cpsAppendAux `p1 `p2 `f }>
```,
  "triple_cps_append": code-role("display")[```lean
theorem triple_cps_append (L₁ L₂ : List Val) (p₁ p₂ : Loc) :
    Triple (cpsAppend p₁ p₂)
      (MList L₁ p₁ \* MList L₂ p₂)
      (funloc p₃ => MList (L₁ ++ L₂) p₃)
```],
  "연습문제 triple_cps_append_aux": body => exercise(stars: 5, name: "triple_cps_append_aux", optional: true, body),
  "연속 전달 스타일의 제자리 연결 함수 1": [
`cpsAppendAux`의 명세에는 연속 `k`의 동작을 기술하는 가설이 들어 있습니다. 이 함수에 대해서는, 그리고 더 일반적으로 CPS 형태의 코드에 대해서는 프레임 성질을 쉽게 활용할 수 없으므로, "상태의 나머지 부분"을 기술하기 위해 힙 술어 `H`에 대해 명시적으로 양화해야 합니다. 이 명세를 증명하세요. 힌트: `xapp (IH (H := H'))` 구문을 사용하면 귀납 가설 `IH`를 특정 힙 술어 `H'`에 대해 인스턴스화할 수 있습니다.
],
  "triple_cps_append_aux": ```lean
theorem triple_cps_append_aux :
    ∀ (H : HProp) (Q : Val → HProp) (L₁ L₂ : List Val) (p₁ p₂ : Loc) (k : Val),
    (∀ (p₃ : Loc), Triple <{ k p₃ }> (MList (L₁ ++ L₂) p₃ \* H) Q) →
    Triple (cpsAppendAux p₁ p₂ k)
      (MList L₁ p₁ \* MList L₂ p₂ \* H)
      Q := by
  sorry
```,
  "연습문제 triple_cps_append": body => exercise(stars: 3, name: "triple_cps_append", optional: true, body),
  "연속 전달 스타일의 제자리 연결 함수 2": [
`cpsAppend`를 검증하세요. 힌트: `triple_cps_append_aux H' Q'` 구문을 사용하여 보조 함수의 명세를 특정 사전 조건과 사후 조건으로 특수화하세요.
],
  "연속 전달 스타일의 제자리 연결 함수 3": ```lean
theorem triple_cps_append (L₁ L₂ : List Val) (p₁ p₂ : Loc) :
    Triple (cpsAppend p₁ p₂)
      (MList L₁ p₁ \* MList L₂ p₂)
      (funloc p₃ => MList (L₁ ++ L₂) p₃) := by
  sorry
```,
  // 역사적 배경
  "역사적 배경 1": ```lean
end SLF.Repr
```,
  // 이 장보다 나중에 이 판에 들어온 장으로 가는 링크
  "링크 slf-Basic": body => link(<slf-Basic>, body),
  "링크 slf-Preface": body => link(<slf-Preface>, body),
  "링크 slf-Records": body => link(<slf-Records>, body),
  "링크 slf-Affine": body => link(<slf-Affine>, body),
  "링크 slf-Bib-Reynolds-2000": body => link(<slf-Bib-Reynolds-2000>, body),
  "링크 slf-Bib-O_27_Hearn_2c_-Reynolds_2c__and_Yang_2001": body => link(<slf-Bib-O_27_Hearn_2c_-Reynolds_2c__and_Yang_2001>, body),
  "링크 slf-Bib-Ni_2c_-Shao_2006": body => link(<slf-Bib-Ni_2c_-Shao_2006>, body),
  "링크 slf-Bib-Chargu_e9_raud-2011": body => link(<slf-Bib-Chargu_e9_raud-2011>, body),
)

#repr-chapter(..side(ids, parts, tokens: tokens))

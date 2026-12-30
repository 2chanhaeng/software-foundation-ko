// Wand: 마법 지팡이와 그 밖의 연산자: 이 판의 몫. 본문은 /common/slf/wand.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/slf/wand.typ": wand
#show: chapter

#let ids = (
  "Wand": <slf-Wand>,
  "첫 번째 훑어보기": <slf-Wand--1>,
  "hforall 연산자의 정의": <slf-Wand--1-1>,
  "hor 연산자의 정의": <slf-Wand--1-2>,
  "hand 연산자의 정의": <slf-Wand--1-3>,
  "마법 지팡이 연산자의 정의: hwand": <slf-Wand--1-4>,
  "hwand의 정의": <slf-Wand--1-4-1>,
  "hwand의 특성 동치": <slf-Wand--1-4-2>,
  "hwand의 추가 성질": <slf-Wand--1-4-3>,
  "사후 조건용 마법 지팡이 연산자의 정의: qwand": <slf-Wand--1-5>,
  "xsimpl을 이용한 마법 지팡이 단순화": <slf-Wand--1-6>,
  "모든 분리 논리 연산자 요약": <slf-Wand--1-7>,
  "분기 프레임 규칙": <slf-Wand--1-8>,
  "더 자세한 내용": <slf-Wand--2>,
  "분기 프레임 규칙의 이점": <slf-Wand--2-1>,
  "그럴듯하지만 거짓인 마법 지팡이의 성질들": <slf-Wand--2-2>,
  "선택 사항": <slf-Wand--3>,
  "마법 지팡이의 여러 정의 사이의 동치": <slf-Wand--3-1>,
  "사후 조건용 마법 지팡이에 대한 동치 결과": <slf-Wand--3-2>,
  "역사적 배경": <slf-Wand--3-3>,
)

#let tokens = (
  "hprop": (body: [`HProp`], batchim: true),
  "\\−∗": (body: [`\-*`], batchim: false),
  "\\−−∗": (body: [`\--*`], batchim: false),
  "\\∀": (body: [`\forall`], batchim: false),
  "\\∃": (body: [`\exists`], batchim: false),
  "⇒": (body: [`=>`], batchim: false),
  "Fmap.disjoint": (body: [`Fmap.Disjoint`], batchim: false),
  "destruct": (body: [`cases`], batchim: false),
  "ref": (body: [`Prim.ref`], batchim: false),
  "(A * B) → C": (body: [`(A × B) → C`], batchim: false),
  "qwand H₁ H₂": (body: [`qwand Q₁ Q₂`], batchim: false),
)

#let parts = (
  // Wand
  "Wand 1": ```lean
-- Lean에는 Coq의 `Implicit Types`가 없으므로, 아래의 바인더는 모두 타입을 적습니다.
-- 이 장은 `hforall`, `hor`, `hand`, `hwand`, `qwand`와 그 성질을 모듈(Lean의
-- 네임스페이스) 안에서 다시 정의합니다. Coq에서는 나중에 `Import`한 모듈의 이름이
-- 앞의 이름을 가리지만, Lean에서는 연(`open`) 네임스페이스 두 곳에 같은 이름이
-- 있으면 모호해집니다. 그래서 `SLF.LibSepReference`를 열 때 이 장이 다시 정의하는
-- 이름을 숨기고(`hiding`), Coq에서 라이브러리의 것이 보이는 곳에서만 그 이름을
-- 다시 엽니다.
namespace SLF.Wand

open SLF.TLC SLF.LibSepFmap SLF.LibSepVar
open SLF.LibSepReference hiding hforall hforall_intro hforall_inv himpl_hforall_r
  himpl_hforall_l hforall_specialize triple_hforall hor himpl_hor_r_l himpl_hor_r_r
  himpl_hor_l hand himpl_hand_l_r himpl_hand_l_l himpl_hand_r hwand hwand_equiv
  himpl_hwand_r himpl_hwand_r_inv hwand_cancel himpl_hempty_hwand_same hwand_hempty_l
  hwand_hpure_l hwand_curry_eq hwand_inv qwand qwand_equiv qwand_cancel qwand_specialize
open scoped SLF.LibSepSimpl
-- Coq판의 `case_if`는 TLC의 택틱입니다. Lean에서는 `SLF.Repr`가 정의한 것을 씁니다.
open scoped SLF.Repr
```,
  // 첫 번째 훑어보기
  // hforall 연산자의 정의
  "hforall 연산자의 정의 1": ```lean
namespace Hforall
```,
  "hforall": ```lean
def hforall {A : Type} (J : A → HProp) : HProp :=
  fun h => ∀ x, J x h

-- `SLF.LibSepReference`의 `\forall`보다 우선하도록 우선순위를 높입니다.
scoped macro (priority := high) "\\forall" xs:Lean.explicitBinders ", " b:term:56 : term => do
  return ⟨← Lean.expandExplicitBinders ``hforall xs b⟩

-- 목표에서 `hforall fun x => H`를 `\forall x, H`로 보여 줍니다.
@[scoped app_unexpander hforall]
def unexpandHforall : Lean.PrettyPrinter.Unexpander
  | `($_ fun $x:ident => $b) => `(\forall $x:ident, $b)
  | `($_ fun ($x:ident : $t) => $b) => `(\forall ($x:ident : $t), $b)
  | _ => throw ()
```,
  "hforall_intro": ```lean
theorem hforall_intro {A : Type} (J : A → HProp) (h : Heap) :
    (∀ x, J x h) →
    (hforall J) h := by
  intro M; apply M

theorem hforall_inv {A : Type} (J : A → HProp) (h : Heap) :
    (hforall J) h →
    ∀ x, J x h := by
  intro M; apply M
```,
  "himpl_hforall_r": ```lean
theorem himpl_hforall_r {A : Type} (J : A → HProp) (H : HProp) :
    (∀ x, H ==> J x) →
    H ==> (\forall x, J x) := by
  intro M h K x; apply M; assumption
```,
  "hforall_specialize": ```lean
theorem hforall_specialize {A : Type} (v : A) (J : A → HProp) :
    (\forall x, J x) ==> (J v) := by
  intro h K; apply K
```,
  "himpl_hforall_l": ```lean
theorem himpl_hforall_l {A : Type} (v : A) (J : A → HProp) (H : HProp) :
    J v ==> H →
    (\forall x, J x) ==> H := by
  intro M; apply himpl_trans_r _ _ _ M; apply hforall_specialize
```,
  "triple_hforall": ```lean
theorem triple_hforall {A : Type} (v : A) (t : Trm) (J : A → HProp) (Q : Val → HProp) :
    Triple t (J v) Q →
    Triple t (\forall x, J x) Q := by
  intro M; apply triple_conseq _ _ _ _ _ M
  · apply hforall_specialize
  · apply qimpl_refl

end Hforall
```,
  // hor 연산자의 정의
  "hor 연산자의 정의 1": ```lean
namespace Hor
```,
  "hor'": ```lean
def hor' (H₁ H₂ : HProp) : HProp :=
  fun h => H₁ h ∨ H₂ h
```,
  "hor": ```lean
def hor (H₁ H₂ : HProp) : HProp :=
  \exists (b : Bool), if b then H₁ else H₂
```,
  "연습문제 hor_eq_hor'": body => exercise(stars: 3, name: "hor_eq_hor'", optional: true, body),
  "hor_eq_hor'": ```lean
theorem hor_eq_hor' :
    hor = hor' := by
  sorry
```,
  "himpl_hor_r_l": ```lean
theorem himpl_hor_r_l (H₁ H₂ : HProp) :
    H₁ ==> hor H₁ H₂ := by
  unfold hor; xsimpl true

theorem himpl_hor_r_r (H₁ H₂ : HProp) :
    H₂ ==> hor H₁ H₂ := by
  unfold hor; xsimpl false
```,
  "himpl_hor_r_l_trans": ```lean
theorem himpl_hor_r_l_trans (H₁ H₂ H₃ : HProp) :
    H₃ ==> H₁ →
    H₃ ==> hor H₁ H₂ := by
  intro W; refine himpl_trans _ _ _ W ?_; apply himpl_hor_r_l

theorem himpl_hor_r_r_trans (H₁ H₂ H₃ : HProp) :
    H₃ ==> H₂ →
    H₃ ==> hor H₁ H₂ := by
  intro W; refine himpl_trans _ _ _ W ?_; apply himpl_hor_r_r
```,
  "himpl_hor_l": ```lean
theorem himpl_hor_l (H₁ H₂ H₃ : HProp) :
    H₁ ==> H₃ →
    H₂ ==> H₃ →
    hor H₁ H₂ ==> H₃ := by
  intro M₁ M₂; unfold hor; apply himpl_hexists_l; intro b; case_if <;> assumption
```,
  "if_neg": ```lean
theorem if_neg (b : Bool) {A : Type} (X Y : A) :
    (if b then X else Y) = (if !b then Y else X) := by
  case_if <;> simp_all
```,
  "연습문제 hor_comm": body => exercise(stars: 2, name: "hor_comm", body),
  "hor_comm": ```lean
theorem hor_comm (H₁ H₂ : HProp) :
    hor H₁ H₂ = hor H₂ H₁ := by
  sorry
```,
  "hor 연산자의 정의 2": ```lean
namespace HorExample
open SLF.Repr
-- Coq의 `Implicit Types q : loc`: Lean에서는 바인더마다 타입을 적습니다.
```,
  "연습문제 hor_comm 2": body => exercise(stars: 4, name: "MList_using_hor", body),
  "MList_using_hor": ```lean
theorem MList_using_hor (L : List Val) (p : Loc) :
    MList L p =
      hor (\[L = [] ∧ p = null])
          (\exists (x : Val) (q : Loc) (L' : List Val), \[L = x :: L']
                        \* (p ~~~> `{ head := x; tail := q })
                        \* (MList L' q)) := by
  sorry
```,
  "hor 연산자의 정의 3": ```lean
end HorExample
end Hor
```,
  // hand 연산자의 정의
  "hand 연산자의 정의 1": ```lean
namespace Hand
open Hforall Hor
```,
  "hand 연산자의 정의 2": [
힙 술어 `hand` `H₁` `H₂`는 `H₁`을 만족하면서 동시에 `H₂`도 만족하는 하나의 힙을 기술합니다. 다시 말해, 힙 술어 `hand` `H₁` `H₂`는 논리곱 연산자 `P₁` `∧` `P₂`를 `Prop`에서 `HProp`으로 끌어올린 것입니다. 힙 술어 `hand`는 힙에 대한 함수로 직접 정의할 수도 있습니다.
],
  "hand'": ```lean
def hand' (H₁ H₂ : HProp) : HProp :=
  fun h => H₁ h ∧ H₂ h
```,
  "hand": ```lean
def hand (H₁ H₂ : HProp) : HProp :=
  \forall (b : Bool), if b then H₁ else H₂
```,
  "연습문제 hand_eq_hand'": body => exercise(stars: 2, name: "hand_eq_hand'", body),
  "hand_eq_hand'": ```lean
theorem hand_eq_hand' :
    hand = hand' := by
  sorry
```,
  "himpl_hand_l_r": ```lean
theorem himpl_hand_l_r (H₁ H₂ : HProp) :
    hand H₁ H₂ ==> H₁ := by
  unfold hand; apply himpl_hforall_l true; xsimpl

theorem himpl_hand_l_l (H₁ H₂ : HProp) :
    hand H₁ H₂ ==> H₂ := by
  unfold hand; apply himpl_hforall_l false; xsimpl

theorem himpl_hand_r (H₁ H₂ H₃ : HProp) :
    H₃ ==> H₁ →
    H₃ ==> H₂ →
    H₃ ==> hand H₁ H₂ := by
  intro M₁ M₂ h Hh b; case_if <;> solve_by_elim
```,
  "연습문제 hand_comm": body => exercise(stars: 1, name: "hand_comm", body),
  "hand 연산자의 정의 3": [
`hand`가 대칭적임을 증명하세요. 힌트: `hprop_op_comm`과 `rewrite [Hor.if_neg b]`를 사용하거나, `hand`에서 나오는 불리언 값에 대해 경우 분석을 하세요. 코어 Lean에도 `if_neg`라는 보조정리가 있으므로, 네임스페이스 `Hor`를 연 `Hand` 안에서는 이 장의 보조정리를 `Hor.if_neg`로 가리켜야 합니다. 또 `rewrite`는 패턴이 처음 나타나는 곳을 고쳐 쓰므로 인자 `b`로 어느 조건문을 고쳐 쓸지 정해 주는 편이 좋습니다.
],
  "hand_comm": ```lean
theorem hand_comm (H₁ H₂ : HProp) :
    hand H₁ H₂ = hand H₂ H₁ := by
  sorry
```,
  "hand 연산자의 정의 4": ```lean
end Hand
```,
  // 마법 지팡이 연산자의 정의: hwand
  "마법 지팡이 연산자의 정의: hwand 1": ```lean
namespace Hwand
```,
  // hwand의 정의
  "hwand의 정의 1": code-role("display")[```lean
H₁ \* (H₁ \-* H₂) ==> H₂
```],
  "hwand'": ```lean
def hwand' (H₁ H₂ : HProp) : HProp :=
  fun h => ∀ h', Fmap.Disjoint h h' → H₁ h' → H₂ (h \u h')
```,
  "hwand": ```lean
def hwand (H₁ H₂ : HProp) : HProp :=
  \exists H₀, H₀ \* \[ H₁ \* H₀ ==> H₂ ]

-- `SLF.LibSepReference`의 `\-*`보다 우선하도록 우선순위를 높입니다.
scoped infixr:56 (priority := high) " \\-* " => hwand
```,
  // hwand의 특성 동치
  "hwand_equiv": ```lean
theorem hwand_equiv (H₀ H₁ H₂ : HProp) :
    (H₀ ==> H₁ \-* H₂) ↔ (H₁ \* H₀ ==> H₂) := by
  unfold hwand; constructor <;> intro M
  · xchange M; intro H N; xchange N
  · xsimpl H₀; xchange M
```,
  "himpl_hwand_r": ```lean
theorem himpl_hwand_r (H₀ H₁ H₂ : HProp) :
    (H₁ \* H₀) ==> H₂ →
    H₀ ==> (H₁ \-* H₂) := by
  intro M; apply (hwand_equiv H₀ H₁ H₂).mpr; apply M
```,
  "himpl_hwand_r_inv": ```lean
theorem himpl_hwand_r_inv (H₀ H₁ H₂ : HProp) :
    H₀ ==> (H₁ \-* H₂) →
    (H₁ \* H₀) ==> H₂ := by
  intro M; apply (hwand_equiv H₀ H₁ H₂).mp; apply M
```,
  "hwand_cancel": ```lean
theorem hwand_cancel (H₁ H₂ : HProp) :
    H₁ \* (H₁ \-* H₂) ==> H₂ := by
  apply himpl_hwand_r_inv; apply himpl_refl

-- Coq의 `Arguments hwand_cancel : clear implicits.`: Lean에서는 `H₁`과 `H₂`가
-- 처음부터 명시적 인자입니다.
```,
  // hwand의 추가 성질
  "hwand_himpl": ```lean
theorem hwand_himpl (H₁ H₁' H₂ H₂' : HProp) :
    H₁' ==> H₁ →
    H₂ ==> H₂' →
    (H₁ \-* H₂) ==> (H₁' \-* H₂') := by
  intro M₁ M₂; apply himpl_hwand_r; xchange M₁
  xchange (hwand_cancel H₁ H₂); apply M₂
```,
  "hwand_trans_elim": ```lean
theorem hwand_trans_elim (H₁ H₂ H₃ : HProp) :
    (H₁ \-* H₂) \* (H₂ \-* H₃) ==> (H₁ \-* H₃) := by
  apply himpl_hwand_r; xchange (hwand_cancel H₁ H₂)
```,
  "himpl_hempty_hwand_same": ```lean
theorem himpl_hempty_hwand_same (H : HProp) :
    \[] ==> (H \-* H) := by
  apply himpl_hwand_r; xsimpl
```,
  "hwand_hempty_l": ```lean
theorem hwand_hempty_l (H : HProp) :
    (\[] \-* H) = H := by
  unfold hwand; xsimpl
  · intro H₀ M; xchange M
  · xsimpl
```,
  "연습문제 hwand_hpure_l": body => exercise(stars: 2, name: "hwand_hpure_l", body),
  "hwand_hpure_l": ```lean
theorem hwand_hpure_l (P : Prop) (H : HProp) :
    P →
    (\[P] \-* H) = H := by
  sorry
```,
  "himpl_hwand_hpure_r": ```lean
theorem himpl_hwand_hpure_r (H₁ H₂ : HProp) (P : Prop) :
    (P → H₁ ==> H₂) →
    H₁ ==> (\[P] \-* H₂) := by
  intro M; apply himpl_hwand_r; xsimpl; apply M
```,
  "연습문제 himpl_hwand_hpure_lr": body => exercise(stars: 2, name: "himpl_hwand_hpure_lr", optional: true, body),
  "himpl_hwand_hpure_lr": ```lean
theorem himpl_hwand_hpure_lr (P₁ P₂ : Prop) :
    \[P₁ → P₂] ==> (\[P₁] \-* \[P₂]) := by
  sorry
```,
  "hwand_curry_eq": ```lean
theorem hwand_curry_eq (H₁ H₂ H₃ : HProp) :
    (H₁ \* H₂) \-* H₃ = H₁ \-* (H₂ \-* H₃) := by
  apply himpl_antisym
  · apply himpl_hwand_r; apply himpl_hwand_r
    xchange (hwand_cancel (H₁ \* H₂) H₃)
  · apply himpl_hwand_r; xchange (hwand_cancel H₁ (H₂ \-* H₃))
    xchange (hwand_cancel H₂ H₃)
```,
  "hstar_hwand": ```lean
theorem hstar_hwand (H₁ H₂ H₃ : HProp) :
    (H₁ \-* H₂) \* H₃ ==> H₁ \-* (H₂ \* H₃) := by
  apply himpl_hwand_r; xsimpl; xchange (hwand_cancel H₁ H₂)
```,
  "연습문제 himpl_hwand_hstar_same_r": body => exercise(stars: 1, name: "himpl_hwand_hstar_same_r", body),
  "himpl_hwand_hstar_same_r": ```lean
theorem himpl_hwand_hstar_same_r (H₁ H₂ : HProp) :
    H₁ ==> (H₂ \-* (H₂ \* H₁)) := by
  sorry
```,
  "연습문제 hwand_cancel_part": body => exercise(stars: 2, name: "hwand_cancel_part", body),
  "hwand_cancel_part": ```lean
theorem hwand_cancel_part (H₁ H₂ H₃ : HProp) :
    H₁ \* ((H₁ \* H₂) \-* H₃) ==> (H₂ \-* H₃) := by
  sorry
```,
  "연습문제 hwand_frame": body => exercise(stars: 3, name: "hwand_frame", optional: true, body),
  "hwand_frame": ```lean
theorem hwand_frame (H₁ H₂ H₃ : HProp) :
    H₁ \-* H₂ ==> (H₁ \* H₃) \-* (H₂ \* H₃) := by
  sorry
```,
  "연습문제 hwand_inv": body => exercise(stars: 3, name: "hwand_inv", optional: true, body),
  "hwand_inv": ```lean
theorem hwand_inv (h₁ h₂ : Heap) (H₁ H₂ : HProp) :
    (H₁ \-* H₂) h₂ →
    H₁ h₁ →
    Fmap.Disjoint h₁ h₂ →
    H₂ (h₁ \u h₂) := by
  sorry
```,
  "hwand의 추가 성질 1": ```lean
end Hwand
```,
  // 사후 조건용 마법 지팡이 연산자의 정의: qwand
  "사후 조건용 마법 지팡이 연산자의 정의: qwand 1": ```lean
namespace Qwand
open Hwand
-- Coq의 `Qwand`는 `Hforall`을 가져오지 않으므로 라이브러리의 `hforall`의 성질이
-- 보입니다.
open SLF.LibSepReference (hforall_intro hforall_inv himpl_hforall_r himpl_hforall_l
  hforall_specialize)
```,
  "qwand'": ```lean
def qwand' (Q₁ Q₂ : Val → HProp) : HProp :=
  \exists H₀, H₀ \* \[ Q₁ \*+ H₀ ===> Q₂ ]
```,
  "qwand": ```lean
def qwand (Q₁ Q₂ : Val → HProp) : HProp :=
  \forall v, (Q₁ v) \-* (Q₂ v)

-- `SLF.LibSepReference`의 `\--*`보다 우선하도록 우선순위를 높입니다.
scoped infixr:56 (priority := high) " \\--* " => qwand
```,
  "qwand_specialize": ```lean
theorem qwand_specialize (v : Val) (Q₁ Q₂ : Val → HProp) :
    (Q₁ \--* Q₂) ==> (Q₁ v \-* Q₂ v) := by
  unfold qwand; apply himpl_hforall_l v; xsimpl
```,
  "qwand_equiv": ```lean
theorem qwand_equiv (H : HProp) (Q₁ Q₂ : Val → HProp) :
        H ==> (Q₁ \--* Q₂)
    ↔ (Q₁ \*+ H) ===> Q₂ := by
  constructor <;> intro M
  · intro x; xchange M; xchange (qwand_specialize x)
    xchange (hwand_cancel (Q₁ x))
  · apply himpl_hforall_r; intro x; apply himpl_hwand_r
    xchange (M x)
```,
  "qwand_cancel": ```lean
theorem qwand_cancel (Q₁ Q₂ : Val → HProp) :
    Q₁ \*+ (Q₁ \--* Q₂) ===> Q₂ := by
  rewrite [← qwand_equiv]; apply qimpl_refl
```,
  "qwand_himpl": ```lean
theorem qwand_himpl (Q₁ Q₁' Q₂ Q₂' : Val → HProp) :
    Q₁' ===> Q₁ →
    Q₂ ===> Q₂' →
    (Q₁ \--* Q₂) ==> (Q₁' \--* Q₂') := by
  intro M₁ M₂; rewrite [qwand_equiv]; intro x
  xchange (qwand_specialize x); xchange M₁
  xchange (hwand_cancel (Q₁ x)); xchange M₂
```,
  "hstar_qwand": ```lean
theorem hstar_qwand (Q₁ Q₂ : Val → HProp) (H : HProp) :
    (Q₁ \--* Q₂) \* H ==> Q₁ \--* (Q₂ \*+ H) := by
  rewrite [qwand_equiv]; xchange (@qwand_cancel Q₁)
```,
  "연습문제 himpl_qwand_hstar_same_r": body => exercise(stars: 1, name: "himpl_qwand_hstar_same_r", body),
  "himpl_qwand_hstar_same_r": ```lean
theorem himpl_qwand_hstar_same_r (H : HProp) (Q : Val → HProp) :
    H ==> Q \--* (Q \*+ H) := by
  sorry
```,
  "연습문제 qwand_cancel_part": body => exercise(stars: 2, name: "qwand_cancel_part", optional: true, body),
  "qwand_cancel_part": ```lean
theorem qwand_cancel_part (H : HProp) (Q₁ Q₂ : Val → HProp) :
    H \* ((Q₁ \*+ H) \--* Q₂) ==> (Q₁ \--* Q₂) := by
  sorry
```,
  "사후 조건용 마법 지팡이 연산자의 정의: qwand 2": ```lean
end Qwand
```,
  // xsimpl을 이용한 마법 지팡이 단순화
  "xsimpl을 이용한 마법 지팡이 단순화 1": ```lean
namespace XsimplDemo
```,
  "xsimpl_demo_hwand_cancel": [
#code-role("error")[```lean
theorem xsimpl_demo_hwand_cancel (H₁ H₂ H₃ H₄ H₅ : HProp) :
    H₁ \* (H₂ \-* H₃) \* H₄ \* H₂ ==> H₅ := by
  xsimpl
```]

#output(severity: "error", ```
unsolved goals
H₁ H₂ H₃ H₄ H₅ : HProp
⊢ H₄ \* H₁ \* H₃ ==> H₅
```)
],
  "xsimpl_demo_hwand_cancel_partial": [
#code-role("error")[```lean
theorem xsimpl_demo_hwand_cancel_partial (H₁ H₂ H₃ H₄ H₅ H₆ : HProp) :
    ((H₁ \* H₂ \* H₃) \-* H₄) \* H₅ \* H₂ ==> H₆ := by
  xsimpl
```]

#output(severity: "error", ```
unsolved goals
H₁ H₂ H₃ H₄ H₅ H₆ : HProp
⊢ H₅ \* (H₁ \* H₃ \-* H₄) ==> H₆
```)
],
  "xsimpl_demo_himpl_hwand_r": [
#code-role("error")[```lean
theorem xsimpl_demo_himpl_hwand_r (H₁ H₂ H₃ H₄ H₅ : HProp) :
    H₁ \* H₂ ==> H₁ \* (H₃ \-* (H₄ \* H₅)) := by
  xsimpl
```]

#output(severity: "error", ```
unsolved goals
H₁ H₂ H₃ H₄ H₅ : HProp
⊢ H₃ \* H₂ ==> H₄ \* H₅
```)
],
  "xsimpl_demo_hwand_iter": ```lean
theorem xsimpl_demo_hwand_iter (H₁ H₂ H₃ H₄ H₅ : HProp) :
    H₄ \* H₃ ==> H₅ →
    H₂ \* (H₁ \-* H₃) \* H₄ \* (H₂ \-* H₁) ==> H₅ := by
  intro M; xsimpl; apply M
```,
  "xsimpl_demo_hwand_iter_2": ```lean
theorem xsimpl_demo_hwand_iter_2 (H₁ H₂ H₃ H₄ H₅ : HProp) :
    H₁ \* H₂ \* ((H₁ \* H₃) \-* (H₄ \-* H₅)) \* H₄ ==> ((H₂ \-* H₃) \-* H₅) := by
  xsimpl
```,
  "xsimpl_demo_qwand_cancel": [
#code-role("error")[```lean
theorem xsimpl_demo_qwand_cancel (v : Val) (Q₁ Q₂ : Val → HProp) (H₁ H₂ : HProp) :
    (Q₁ \--* Q₂) \* H₁ \* (Q₁ v) ==> H₂ := by
  xsimpl
```]

#output(severity: "error", ```
unsolved goals
v : Val
Q₁ Q₂ : Val → HProp
H₁ H₂ : HProp
⊢ H₁ \* Q₂ v ==> H₂
```)
],
  "xsimpl_hwand_frame": ```lean
theorem xsimpl_hwand_frame (H₁ H₂ H₃ : HProp) :
    (H₁ \-* H₂) ==> ((H₁ \* H₃) \-* (H₂ \* H₃)) := by
  -- `xsimpl`은 첫 단계로 목표를 다음과 같이 바꿉니다.
  -- `(H₁ \-* H₂) \* (H₁ \* H₃) ==> (H₂ \* H₃)`
  xsimpl

end XsimplDemo
```,
  // 모든 분리 논리 연산자 요약
  "모든 분리 논리 연산자 요약 1": ```lean
namespace SummaryHprop
```,
  "hempty": ```lean
def hempty : HProp :=
  fun h => (h = Fmap.empty)

def hsingle (p : Loc) (v : Val) : HProp :=
  fun h => (h = Fmap.single p v)

def hstar (H₁ H₂ : HProp) : HProp :=
  fun h => ∃ h₁ h₂, H₁ h₁
                 ∧ H₂ h₂
                 ∧ Fmap.Disjoint h₁ h₂
                 ∧ h = Fmap.union h₁ h₂

def hexists {A : Type} (J : A → HProp) : HProp :=
  fun h => ∃ x, J x h

def hforall {A : Type} (J : A → HProp) : HProp :=
  fun h => ∀ x, J x h
```,
  "hpure": ```lean
namespace ReaminingOperatorsDerived

def hpure (P : Prop) : HProp :=
  \exists (_ : P), \[]

def hand (H₁ H₂ : HProp) : HProp :=
  \forall (b : Bool), if b then H₁ else H₂

def hor (H₁ H₂ : HProp) : HProp :=
  \exists (b : Bool), if b then H₁ else H₂

def hwand (H₁ H₂ : HProp) : HProp :=
  \exists H₀, H₀ \* \[ (H₁ \* H₀) ==> H₂ ]

def qwand (Q₁ Q₂ : Val → HProp) : HProp :=
  \forall v, (Q₁ v) \-* (Q₂ v)

end ReaminingOperatorsDerived
```,
  "모든 분리 논리 연산자 요약 2": ```lean
namespace ReaminingOperatorsDirect

def hpure (P : Prop) : HProp :=
  fun h => (h = Fmap.empty) ∧ P

def hor (H₁ H₂ : HProp) : HProp :=
  fun h => H₁ h ∨ H₂ h

def hand (H₁ H₂ : HProp) : HProp :=
  fun h => H₁ h ∧ H₂ h

def hwand (H₁ H₂ : HProp) : HProp :=
  fun h => ∀ h', Fmap.Disjoint h h' → H₁ h' → H₂ (h \u h')

def qwand (Q₁ Q₂ : Val → HProp) : HProp :=
  fun h => ∀ v h', Fmap.Disjoint h h' → Q₁ v h' → Q₂ v (h \u h')

end ReaminingOperatorsDirect

end SummaryHprop
```,
  // 분기 프레임 규칙
  "분기 프레임 규칙 1": ```lean
namespace RamifiedFrame
open Hwand Qwand
```,
  "triple_conseq_frame": ```lean
axiom triple_conseq_frame (H₂ H₁ : HProp) (Q₁ : Val → HProp) (t : Trm) (H : HProp)
    (Q : Val → HProp) :
  Triple t H₁ Q₁ →
  H ==> H₁ \* H₂ →
  Q₁ \*+ H₂ ===> Q →
  Triple t H Q
```,
  "분기 프레임 규칙 2": [
이 규칙에는 실용적인 문제가 있는데, 뒤에서 구체적인 예를 통해 자세히 설명하겠습니다. 하지만 큰 틀에서 보면, 이 문제는 규칙을 적용할 때 `H₂`를 인스턴스화해야 한다는 사실에서 비롯됩니다. `H₂`를 손으로 제공하는 것은 실용적이지 않으므로 이를 추론해 내야 합니다. `H₂`의 값은 `H`에서 `H₁`을 뺀 것으로 계산할 수 있습니다. 그렇게 얻은 값은 마지막 전제에서 `Q₁` `\*+` `H₂`를 구성하는 데 활용할 수 있습니다. 이렇게 `H₂`를 통해 한 하위 목표에서 다른 하위 목표로 정보를 전달하는 것은 `H₂`에 대해 "메타 변수(metavariable)"(Lean의 단일화 변수, `?H₂`처럼 물음표가 붙습니다)를 도입하면 가능합니다. 하지만 이 방법은 `H`에 존재 양화사가 들어 있는 경우에는 잘 작동하지 않습니다. 그런 존재 양화사는 보통 `xsimpl` 택틱이 함축 `H` `==>` `H₁` `\*` `H₂`에서 먼저 추출해 내기 때문입니다. 그런데 이렇게 존재 양화된 변수들은 `H₂`의 스코프 안에 있지 않으므로, `H₂`에 연관된 메타 변수의 인스턴스화는 대개 실패합니다.
],
  "triple_ramified_frame": ```lean
theorem triple_ramified_frame (H₁ : HProp) (Q₁ : Val → HProp) (t : Trm) (H : HProp)
    (Q : Val → HProp) :
    Triple t H₁ Q₁ →
    H ==> H₁ \* (Q₁ \--* Q) →
    Triple t H Q := by
  intro M W; apply triple_conseq_frame (Q₁ \--* Q) _ _ _ _ _ M
  · apply W
  · apply qwand_cancel
```,
  "triple_conseq_frame_of_ramified_frame": ```lean
theorem triple_conseq_frame_of_ramified_frame (H₂ H₁ : HProp) (Q₁ : Val → HProp) (t : Trm)
    (H : HProp) (Q : Val → HProp) :
    Triple t H₁ Q₁ →
    H ==> H₁ \* H₂ →
    Q₁ \*+ H₂ ===> Q →
    Triple t H Q := by
  intro M WH WQ; apply triple_ramified_frame _ _ _ _ _ M
  xchange WH; xsimpl; rewrite [qwand_equiv]; apply WQ
```,
  // 더 자세한 내용
  // 분기 프레임 규칙의 이점
  "분기 프레임 규칙의 이점 1": [
앞에서 우리는 귀결-프레임 규칙이 실제로 증명을 수행하는 데 그다지 적합하지 않다는 주장을 간략히 제시했습니다. 규칙 속의 힙 술어 `H₂`를 인스턴스화하기 위해 메타 변수를 다루는 데 문제가 있기 때문이었습니다. 이 점으로 돌아가 구체적인 예를 통해 문제를 깊이 있게 설명하고, 분기 프레임 규칙이 그 예를 어떻게 매끄럽게 처리하는지 보여 드리겠습니다.
],
  "triple_conseq_frame'": ```lean
axiom triple_conseq_frame' (H₂ H₁ : HProp) (Q₁ : Val → HProp) (t : Trm) (H : HProp)
    (Q : Val → HProp) :
  Triple t H₁ Q₁ →
  H ==> H₁ \* H₂ →
  Q₁ \*+ H₂ ===> Q →
  Triple t H Q
```,
  "분기 프레임 규칙의 이점 2": [
이 규칙의 실용적인 주의점 하나는 `H`와 `H₁`의 차이에 해당하는 `H₂`를 결정해야 한다는 것입니다. 실제로 `H₂`를 명시적으로 제공하는 일은 극도로 지루합니다. 대안은 `H₂`를 메타 변수로 남겨 두고, `xsimpl` 택틱을 `H` `==>` `H₁` `\*` `H₂`에 적용하면 `H₂`가 올바르게 인스턴스화되리라는 사실에 기대는 것입니다. 이 방법은 단순한 경우에는 통하지만, 특히 `H`에 존재 양화사가 들어 있는 경우에는 실패합니다.
],
  "triple_ref": ```lean
axiom triple_ref (v : Val) :
  Triple (Prim.ref v)
    \[]
    (funloc p => p ~~> v)
```,
  "triple_ref_extended": [
#code-role("error")[```lean
theorem triple_ref_extended (v : Val) :
    Triple (Prim.ref v)
      (\exists l' v', l' ~~> v')
      (funloc p => p ~~> v \* \exists l' v', l' ~~> v') := by
  apply triple_conseq_frame
  -- 두 번째와 세 번째 하위 목표에 나타나는 메타 변수 `?H₂`를 살펴보세요
  · apply triple_ref
  · -- 여기서 이론적으로는 `?H₂`가 좌변으로 인스턴스화되어야 합니다.
    -- 하지만 `xsimpl`의 전략은 먼저 좌변에서 양화사를 추출하는 것입니다.
    -- 그 뒤에는 `?H₂`의 인스턴스화가 실패하는데, 좌변에 메타 변수 `?H₂`가
    -- 도입되던 시점의 스코프에서는 정의되지 않은 변수가 들어 있기 때문입니다.
    xsimpl
```]

#output(severity: "error", ```
unsolved goals
case a
v : Val
⊢ ∀ (l' : Loc) (v' : Val), l' ~~> v' ==> ?H₂
```)
],
  "분기 프레임 규칙의 이점 3": none,
  "triple_ref_extended'": ```lean
theorem triple_ref_extended' (v : Val) :
    Triple (Prim.ref v)
      (\exists l' v', l' ~~> v')
      (funloc p => p ~~> v \* \exists l' v', l' ~~> v') := by
  apply triple_ramified_frame
  · apply triple_ref
  · xsimpl
    -- 여기서도 `xsimpl`의 전략은 좌변에서 존재 양화된 변수들을 끄집어냅니다.
    -- 하지만 여기서는 잘 작동하는데, 나머지 추론이 같은 하위 목표 안에서,
    -- 즉 확장된 Lean 문맥의 스코프 안에서 이루어지기 때문입니다.
    intro l' v'
    -- 증명 의무는 `(l' ~~> v') ==> (Q₁ \--* Q₂)` 꼴이며, 이는 보조정리
    -- `qwand_equiv`에 따라 `Q₁ \*+ (l' ~~> v') ===> Q₂`와 동치입니다.
    rewrite [qwand_equiv] -- `apply (qwand_equiv _ _ _).mpr`와 같음
    intro x; xsimpl; intro _ E; exact E

end RamifiedFrame
```,
  // 그럴듯하지만 거짓인 마법 지팡이의 성질들
  "그럴듯하지만 거짓인 마법 지팡이의 성질들 1": ```lean
namespace HwandFalse
open Hwand
```,
  "himpl_hwand_same_hempty_counterexample": ```lean
theorem himpl_hwand_same_hempty_counterexample :
    ¬ (∀ H, (H \-* H) ==> \[]) := by
  rewrite [Classical.not_forall] -- "not forall"을 "exists not"으로 재작성
  exists \[False]; intro M
  have ⟨h, Hh⟩ := @Fmap.exists_not_empty Val _
  have K := M h (by
    apply himpl_hwand_r (fun h => h ≠ Fmap.empty) <;> try assumption
    xsimpl)
  have := hempty_inv _ K; contradiction
```,
  "not_himpl_hwand_r_inv_reciprocal": ```lean
theorem not_himpl_hwand_r_inv_reciprocal : ∃ H₁ H₂,
    ¬ (H₂ ==> H₁ \* (H₁ \-* H₂)) := by
  exists \[False], \[]; intro N; have K := N (Fmap.empty : Heap) (by apply hempty_intro)
  rewrite [hstar_hpure_l] at K; cases K; assumption
```,
  "그럴듯하지만 거짓인 마법 지팡이의 성질들 2": ```lean
end HwandFalse
```,
  // 선택 사항
  // 마법 지팡이의 여러 정의 사이의 동치
  "마법 지팡이의 여러 정의 사이의 동치 1": ```lean
namespace HwandEquiv
-- Coq의 `Implicit Type op : hprop→hprop→hprop`: Lean에서는 바인더마다 타입을 적습니다.
```,
  "마법 지팡이의 여러 정의 사이의 동치 2": [
다음에서는 지금까지 제시한 `hwand` `H₁` `H₂`의 네 가지 특성화가 동치임을 증명합니다.
],
  "hwand_characterization_1": ```lean
def hwand_characterization_1 (op : HProp → HProp → HProp) :=
  op = (fun H₁ H₂ =>
         (fun h => ∀ h', Fmap.Disjoint h h' → H₁ h' → H₂ (h' \u h)))

def hwand_characterization_2 (op : HProp → HProp → HProp) :=
  op = (fun H₁ H₂ => \exists H₀, H₀ \* \[ H₁ \* H₀ ==> H₂ ])

def hwand_characterization_3 (op : HProp → HProp → HProp) :=
  ∀ H₀ H₁ H₂, (H₀ ==> op H₁ H₂) ↔ (H₁ \* H₀ ==> H₂)

def hwand_characterization_4 (op : HProp → HProp → HProp) :=
     (∀ H₀ H₁ H₂, (H₁ \* H₀ ==> H₂) → (H₀ ==> op H₁ H₂))
  ∧ (∀ H₁ H₂, (H₁ \* (op H₁ H₂) ==> H₂))
```,
  "hwand_characterization_1_eq_2": ```lean
theorem hwand_characterization_1_eq_2 :
    hwand_characterization_1 = hwand_characterization_2 := by
  funext op; apply propext
  unfold hwand_characterization_1 hwand_characterization_2
  have K : ∀ A B, A = B → (op = A ↔ op = B) := by
    intro A B E; constructor <;> intro <;> subst_vars <;> rfl
  apply K; clear K
  funext H₁ H₂ h; apply propext; constructor <;> intro M
  · apply hexists_intro (· = h); rewrite [hstar_hpure_r]; constructor
    · rfl
    · intro h₃ K₃; rewrite [hstar_comm] at K₃
      obtain ⟨h₁, h₂, K₁, K₂, D, U⟩ := hstar_inv _ _ _ K₃; subst h₁ h₃
      rewrite [Fmap.union_comm_of_disjoint _ _ D]; apply M _ D K₂
  · -- 이 방향은 `hwand_inv`의 증명을 그대로 재현합니다.
    intro h₁ D K₁; obtain ⟨H₀, M⟩ := hexists_inv _ _ M
    obtain ⟨h₀, h₂, K₀, K₂, D', U⟩ := hstar_inv _ _ _ M
    obtain ⟨N, E⟩ := hpure_inv _ _ K₂; subst h h₂
    rewrite [Fmap.union_empty_r] at *
    apply N; apply hstar_intro _ _ _ _ K₁ K₀; apply Fmap.disjoint_sym _ _ D

theorem hwand_characterization_2_eq_3 :
    hwand_characterization_2 = hwand_characterization_3 := by
  funext op; apply propext
  unfold hwand_characterization_2 hwand_characterization_3; constructor <;> intro K
  · subst K; intro H₀ H₁ H₂ -- `apply hwand_equiv`
    constructor <;> intro M
    · xchange M; intro H₃ N; xchange N
    · xsimpl H₀; xchange M
  · funext H₁ H₂; apply himpl_antisym
    · have ⟨M, _⟩ := K (op H₁ H₂) H₁ H₂; xsimpl (op H₁ H₂)
      apply M; apply himpl_refl
    · xsimpl; intro H₀ M; rewrite [K]; apply M

theorem hwand_characterization_3_eq_4 :
    hwand_characterization_3 = hwand_characterization_4 := by
  funext op; apply propext
  unfold hwand_characterization_3 hwand_characterization_4; constructor <;> intro K
  · constructor
    · intro H₀ H₁ H₂ M; apply (K _ _ _).mpr; apply M
    · intro H₁ H₂; apply (K _ H₁ H₂).mp; apply himpl_refl
  · obtain ⟨K₁, K₂⟩ := K; intro H₀ H₁ H₂; constructor
    · intro M; xchange M; xchange (K₂ H₁ H₂)
    · intro M; apply K₁; apply M

end HwandEquiv
```,
  // 사후 조건용 마법 지팡이에 대한 동치 결과
  "사후 조건용 마법 지팡이에 대한 동치 결과 1": ```lean
namespace QwandEquiv
-- Coq의 `Implicit Type op : (val→hprop)->(val→hprop)->hprop`: Lean에서는 바인더마다
-- 타입을 적습니다.
-- Coq의 `QwandEquiv`는 이 장의 모듈을 가져오지 않으므로 라이브러리의 이름이
-- 보입니다.
open SLF.LibSepReference (qwand qwand_cancel hwand_equiv himpl_hforall_r)
```,
  "qwand_characterization_1": ```lean
def qwand_characterization_1 (op : (Val → HProp) → (Val → HProp) → HProp) :=
  op = (fun Q₁ Q₂ => (fun h => ∀ v h', Fmap.Disjoint h h' →
                                            Q₁ v h' → Q₂ v (h \u h')))

def qwand_characterization_2 (op : (Val → HProp) → (Val → HProp) → HProp) :=
  op = (fun Q₁ Q₂ => \exists H₀, H₀ \* \[ Q₁ \*+ H₀ ===> Q₂ ])

def qwand_characterization_3 (op : (Val → HProp) → (Val → HProp) → HProp) :=
  op = (fun Q₁ Q₂ => \forall v, (Q₁ v) \-* (Q₂ v))

def qwand_characterization_4 (op : (Val → HProp) → (Val → HProp) → HProp) :=
  ∀ H₀ Q₁ Q₂, (H₀ ==> op Q₁ Q₂) ↔ (Q₁ \*+ H₀ ===> Q₂)

def qwand_characterization_5 (op : (Val → HProp) → (Val → HProp) → HProp) :=
     (∀ H₀ Q₁ Q₂, (Q₁ \*+ H₀ ===> Q₂) → (H₀ ==> op Q₁ Q₂))
  ∧ (∀ Q₁ Q₂, (Q₁ \*+ (op Q₁ Q₂) ===> Q₂))
```,
  "qwand_characterization_2_eq_3": ```lean
theorem hwand_characterization_1_eq_2 :
    qwand_characterization_1 = qwand_characterization_2 := by
  funext op; apply propext
  unfold qwand_characterization_1 qwand_characterization_2
  have K : ∀ A B, A = B → (op = A ↔ op = B) := by
    intro A B E; constructor <;> intro <;> subst_vars <;> rfl
  apply K; clear K
  funext Q₁ Q₂ h; apply propext; constructor <;> intro M
  · apply hexists_intro (· = h); rewrite [hstar_hpure_r]; constructor
    · rfl
    · intro v h₃ K₃; rewrite [hstar_comm] at K₃
      obtain ⟨h₁, h₂, K₁, K₂, D, U⟩ := hstar_inv _ _ _ K₃; subst h₁ h₃; apply M _ _ D K₂
  · intro v h₁ D K₁; obtain ⟨H₀, M⟩ := hexists_inv _ _ M
    obtain ⟨h₀, h₂, K₀, K₂, D', U⟩ := hstar_inv _ _ _ M
    obtain ⟨N, E⟩ := hpure_inv _ _ K₂; subst h h₂
    rewrite [Fmap.union_empty_r] at *
    apply N; rewrite [hstar_comm]; apply hstar_intro _ _ _ _ K₀ K₁ D

theorem qwand_characterization_2_eq_3 :
    qwand_characterization_2 = qwand_characterization_3 := by
  funext op; apply propext
  unfold qwand_characterization_2 qwand_characterization_3
  have K : ∀ A B, A = B → (op = A ↔ op = B) := by
    intro A B E; constructor <;> intro <;> subst_vars <;> rfl
  apply K; clear K
  funext Q₁ Q₂; apply himpl_antisym
  · xpull; intro H₀ M; apply himpl_hforall_r; intro v
    rewrite [hwand_equiv]; xchange M
  · xsimpl (qwand Q₁ Q₂); apply qwand_cancel

theorem qwand_characterization_2_eq_4 :
    qwand_characterization_2 = qwand_characterization_4 := by
  funext op; apply propext
  unfold qwand_characterization_2 qwand_characterization_4; constructor <;> intro K
  · subst K; intro H₀ Q₁ Q₂; constructor <;> intro M
    · xchange M; intro v H₃ N; xchange N
    · xsimpl H₀; xchange M
  · funext H₁ H₂; apply himpl_antisym
    · have ⟨M, _⟩ := K (op H₁ H₂) H₁ H₂; xsimpl (op H₁ H₂)
      apply M; apply himpl_refl
    · xsimpl; intro H₀ M; rewrite [K]; apply M

theorem qwand_characterization_4_eq_5 :
    qwand_characterization_4 = qwand_characterization_5 := by
  funext op; apply propext
  unfold qwand_characterization_4 qwand_characterization_5; constructor <;> intro K
  · constructor
    · intro H₀ Q₁ Q₂ M; apply (K _ _ _).mpr; apply M
    · intro Q₁ Q₂; apply (K _ Q₁ Q₂).mp; apply himpl_refl
  · obtain ⟨K₁, K₂⟩ := K; intro H₀ Q₁ Q₂; constructor
    · intro M; xchange M; xchange (K₂ Q₁ Q₂)
    · intro M; apply K₁; apply M

end QwandEquiv
```,
  // 역사적 배경
  "역사적 배경 1": ```lean
end SLF.Wand
```,
  // 이 장보다 나중에 이 판에 들어온 장으로 가는 링크
  "링크 slf-WPgen": body => link(<slf-WPgen>, body),
  "링크 slf-Himpl": body => link(<slf-Himpl>, body),
  "링크 slf-Repr": body => link(<slf-Repr>, body),
  "링크 slf-Bib-Krishnaswami_2c_-Birkedal_2c__and_Aldrich_2010": body => link(<slf-Bib-Krishnaswami_2c_-Birkedal_2c__and_Aldrich_2010>, body),
  "링크 slf-Bib-Hobor-and_Villard_2013": body => link(<slf-Bib-Hobor-and_Villard_2013>, body),
)

#wand(..side(ids, parts, tokens: tokens))

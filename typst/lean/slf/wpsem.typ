// WPsem: 최약 사전 조건의 의미론: 이 판의 몫. 본문은 /common/slf/wpsem.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/slf/wpsem.typ": wpsem
#show: chapter

#let ids = (
  "WPsem": <slf-WPsem>,
  "첫 번째 훑어보기": <slf-WPsem--1>,
  "최약 사전 조건의 정의": <slf-WPsem--1-1>,
  "최약 사전 조건 스타일의 구조 규칙": <slf-WPsem--1-2>,
  "프레임 규칙": <slf-WPsem--1-2-1>,
  "귀결 규칙": <slf-WPsem--1-2-2>,
  "추출 규칙": <slf-WPsem--1-2-3>,
  "분기 프레임 규칙": <slf-WPsem--1-2-4>,
  "최약 사전 조건 스타일의 항에 대한 추론 규칙": <slf-WPsem--1-3>,
  "값": <slf-WPsem--1-3-1>,
  "순차": <slf-WPsem--1-3-2>,
  "let 바인딩": <slf-WPsem--1-3-3>,
  "함수": <slf-WPsem--1-3-4>,
  "조건문": <slf-WPsem--1-3-5>,
  "함수 적용에 대한 규칙": <slf-WPsem--1-3-6>,
  "더 자세히": <slf-WPsem--2>,
  "결합된 구조 규칙": <slf-WPsem--2-1>,
  "선택 사항": <slf-WPsem--3>,
  "삼중쌍으로부터 유도한 최약 사전 조건, 첫 번째 방법": <slf-WPsem--3-1>,
  "삼중쌍으로부터 유도한 최약 사전 조건, 두 번째 방법": <slf-WPsem--3-2>,
  "wp의 동치인 특성화": <slf-WPsem--3-3>,
  "텍사스 삼중쌍": <slf-WPsem--3-4>,
  "1. 예제": <slf-WPsem--3-4-1>,
  "2. 일반적인 패턴": <slf-WPsem--3-4-2>,
  "3. 추가 예제": <slf-WPsem--3-4-3>,
  "4. 연습문제": <slf-WPsem--3-4-4>,
  "역사적 배경": <slf-WPsem--3-5>,
)

#let tokens = (
  "triple": (body: [`Triple`], batchim: true, rieul: true),
  "(triple": (body: [`(Triple`], batchim: true, rieul: true),
  "\\[triple": (body: [`\[Triple`], batchim: true, rieul: true),
  "eval": (body: [`Eval`], batchim: true, rieul: true),
  "eval_if": (body: [`Eval.if`], batchim: false),
  "hprop": (body: [`HProp`], batchim: true),
  "heap": (body: [`Heap`], batchim: true),
  "heap→Prop": (body: [`Heap → Prop`], batchim: true),
  "\\∃": (body: [`\exists`], batchim: false),
  "∃": (body: [`\exists`], batchim: false),
  "(\\∀": (body: [`(\forall`], batchim: true, rieul: true),
  "\\−∗": (body: [`\-*`], batchim: false),
  "\\−−∗": (body: [`\--*`], batchim: false),
  "⇒": (body: [`=>`], batchim: false),
  "trm_seq": (body: [`Trm.seq`], batchim: true),
  "trm_let": (body: [`Trm.let`], batchim: true),
  "trm_fun": (body: [`Trm.fun`], batchim: true),
  "val_fun": (body: [`Val.fun`], batchim: true),
  "(val_fun": (body: [`(Val.fun`], batchim: true),
  "val_loc": (body: [`Val.loc`], batchim: true),
  "val_ref": (body: [`Prim.ref`], batchim: false),
  "(val_ref": (body: [`(Prim.ref`], batchim: false),
  "triple_if": (body: [`Trm.if`], batchim: false),
  "wk_weakest": (body: [`wp_weakest`], batchim: false),
  "Hprop.v": (body: [`SLF.Basic`], batchim: true),
)

#let parts = (
  // WPsem
  "WPsem 1": ```lean
-- Lean에는 Coq의 `Implicit Types`가 없으므로, 아래의 바인더는 모두 타입을 적습니다.
-- `SLF.Rules`는 가져오기만 하고 열지 않습니다. 이 장에 필요한 규칙은 모두
-- `SLF.LibSepReference`에도 있고, 이 장이 다시 진술하기 때문입니다.
namespace SLF.WPsem

open SLF.TLC SLF.LibSepFmap SLF.LibSepVar SLF.LibSepReference
open scoped SLF.LibSepSimpl
```,
  // 첫 번째 훑어보기
  // 최약 사전 조건의 정의
  "triple": code-role("recall")[```lean
def Triple (t : Trm) (H : HProp) (Q : Val → HProp) : Prop :=
  ∀ s, H s → Eval s t Q
```],
  "wp": ```lean
def wp (t : Trm) (Q : Val → HProp) : HProp :=
  fun s => Eval s t Q
```,
  "wp_equiv": ```lean
theorem wp_equiv (t : Trm) (H : HProp) (Q : Val → HProp) :
    (H ==> wp t Q) ↔ (Triple t H Q) := by
  constructor
  · intro M s Hs; exact M s Hs
  · intro M s Hs; exact M s Hs
```,
  "wp_pre": ```lean
theorem wp_pre (t : Trm) (Q : Val → HProp) :
    Triple t (wp t Q) Q := by
  rewrite [← wp_equiv]; apply himpl_refl
```,
  "wp_weakest": ```lean
theorem wp_weakest (t : Trm) (H : HProp) (Q : Val → HProp) :
    Triple t H Q →
    H ==> wp t Q := by
  intro M; rewrite [wp_equiv]; exact M
```,
  // 최약 사전 조건 스타일의 구조 규칙
  // 프레임 규칙
  "wp_frame": ```lean
theorem wp_frame (t : Trm) (H : HProp) (Q : Val → HProp) :
    (wp t Q) \* H ==> wp t (Q \*+ H) := by
```,
  "프레임 규칙 1": ```lean
  unfold wp; intro h HF
  obtain ⟨h₁, h₂, M₁, M₂, MD, MU⟩ := hstar_inv _ _ _ HF
  subst MU; apply eval_conseq
  · exact eval_frame _ _ _ _ M₁ MD
  · xsimpl; rintro h' rfl; exact M₂
```,
  "프레임 규칙 2": code-role("display")[```lean
Triple t H₁ Q →
Triple t (H₁ \* H) (Q \*+ H)
```],
  "wp_frame_trans": ```lean
theorem wp_frame_trans (t : Trm) (H₁ : HProp) (Q : Val → HProp) (H : HProp) :
    H₁ ==> wp t Q →
    (H₁ \* H) ==> wp t (Q \*+ H) := by
```,
  "프레임 규칙 3": ```lean
  intro M; xchange M; apply wp_frame
```,
  // 귀결 규칙
  "wp_conseq": ```lean
theorem wp_conseq (t : Trm) (Q₁ Q₂ : Val → HProp) :
    Q₁ ===> Q₂ →
    wp t Q₁ ==> wp t Q₂ := by
  unfold wp; intro M s Hs; exact eval_conseq _ _ _ _ Hs M
```,
  "귀결 규칙 1": code-role("display")[```lean
Triple t H₁ Q₁ →
H₂ ==> H₁ →
Q₁ ===> Q₂ →
Triple t H₂ Q₂
```],
  "wp_conseq_trans": ```lean
theorem wp_conseq_trans (t : Trm) (H₁ H₂ : HProp) (Q₁ Q₂ : Val → HProp) :
    H₁ ==> wp t Q₁ →
    H₂ ==> H₁ →
    Q₁ ===> Q₂ →
    H₂ ==> wp t Q₂ := by
```,
  "귀결 규칙 2": ```lean
  intro M WH WQ; xchange WH; xchange M; apply wp_conseq _ _ _ WQ
```,
  // 추출 규칙
  "triple_hpure": ```lean
axiom triple_hpure (t : Trm) (P : Prop) (H : HProp) (Q : Val → HProp) :
  (P → Triple t H Q) →
  Triple t (\[P] \* H) Q
```,
  "triple_hpure_with_wp": ```lean
theorem triple_hpure_with_wp (t : Trm) (H : HProp) (Q : Val → HProp) (P : Prop) :
    (P → (H ==> wp t Q)) →
    (\[P] \* H) ==> wp t Q := by
```,
  "추출 규칙 1": [
#code-role("display")[```lean
(P → (H ==> H')) →
(\[P] \* H) ==> H'
```]

```lean
  intro M; exact himpl_hstar_hpure_l _ _ _ M
```
],
  // 분기 프레임 규칙
  "triple_ramified_frame": ```lean
axiom triple_ramified_frame (H₁ : HProp) (Q₁ : Val → HProp) (t : Trm) (H : HProp)
    (Q : Val → HProp) :
  Triple t H₁ Q₁ →
  H ==> H₁ \* (Q₁ \--* Q) →
  Triple t H Q
```,
  "wp_ramified": ```lean
theorem wp_ramified (t : Trm) (Q₁ Q₂ : Val → HProp) :
    (wp t Q₁) \* (Q₁ \--* Q₂) ==> (wp t Q₂) := by
  apply wp_conseq_frame; apply qwand_cancel
```,
  "wp_ramified_trans": ```lean
theorem wp_ramified_trans (t : Trm) (H : HProp) (Q₁ Q₂ : Val → HProp) :
    H ==> (wp t Q₁) \* (Q₁ \--* Q₂) →
    H ==> (wp t Q₂) := by
  intro M; xchange M; apply wp_ramified
```,
  "연습문제 wp_conseq_of_wp_ramified": body => exercise(stars: 3, name: "wp_conseq_of_wp_ramified", body),
  "wp_conseq_of_wp_ramified": ```lean
theorem wp_conseq_of_wp_ramified (t : Trm) (Q₁ Q₂ : Val → HProp) :
    Q₁ ===> Q₂ →
    wp t Q₁ ==> wp t Q₂ := by
  sorry
```,
  "연습문제 wp_frame_of_wp_ramified": body => exercise(stars: 2, name: "wp_frame_of_wp_ramified", body),
  "wp_frame_of_wp_ramified": ```lean
theorem wp_frame_of_wp_ramified (t : Trm) (H : HProp) (Q : Val → HProp) :
    (wp t Q) \* H ==> wp t (Q \*+ H) := by
  sorry
```,
  // 최약 사전 조건 스타일의 항에 대한 추론 규칙
  // 값
  "triple_val": ```lean
axiom triple_val (v : Val) (H : HProp) (Q : Val → HProp) :
  H ==> Q v →
  Triple (Trm.val v) H Q
```,
  "값 1": code-role("display")[```lean
H ==> Q v →
H ==> wp (Trm.val v) Q
```],
  "wp_val": ```lean
theorem wp_val (v : Val) (Q : Val → HProp) :
    Q v ==> wp (Trm.val v) Q := by
  unfold wp; intro h K; exact Eval.val K
```,
  // 순차
  "triple_seq": ```lean
axiom triple_seq (t₁ t₂ : Trm) (H : HProp) (Q : Val → HProp) (H₁ : HProp) :
  Triple t₁ H (fun _ => H₁) →
  Triple t₂ H₁ Q →
  Triple (Trm.seq t₁ t₂) H Q
```,
  "순차 1": code-role("display")[```lean
H ==> (wp t₁) (fun _ => H₁) →
H₁ ==> (wp t₂) Q →
H ==> wp (Trm.seq t₁ t₂) Q
```],
  "wp_seq": ```lean
theorem wp_seq (t₁ t₂ : Trm) (Q : Val → HProp) :
    wp t₁ (fun _ => wp t₂ Q) ==> wp (Trm.seq t₁ t₂) Q := by
  unfold wp; intro h K; exact Eval.seq K fun _ _ K' => K'
```,
  // let 바인딩
  "triple_let": ```lean
axiom triple_let (x : Var) (t₁ t₂ : Trm) (Q₁ : Val → HProp) (H : HProp) (Q : Val → HProp) :
  Triple t₁ H Q₁ →
  (∀ v₁, Triple (subst x v₁ t₂) (Q₁ v₁) Q) →
  Triple (Trm.let x t₁ t₂) H Q
```,
  "wp_let": ```lean
theorem wp_let (x : Var) (t₁ t₂ : Trm) (Q : Val → HProp) :
    wp t₁ (fun v₁ => wp (subst x v₁ t₂) Q) ==> wp (Trm.let x t₁ t₂) Q := by
  unfold wp; intro h K; exact Eval.let K fun _ _ K' => K'
```,
  // 함수
  "triple_fun": ```lean
axiom triple_fun (x : Var) (t₁ : Trm) (H : HProp) (Q : Val → HProp) :
  H ==> Q (Val.fun x t₁) →
  Triple (Trm.fun x t₁) H Q
```,
  "wp_fun": ```lean
theorem wp_fun (x : Var) (t : Trm) (Q : Val → HProp) :
    Q (Val.fun x t) ==> wp (Trm.fun x t) Q := by
  unfold wp; intro h K; exact Eval.fun K
```,
  "wp_fix": ```lean
theorem wp_fix (f x : Var) (t : Trm) (Q : Val → HProp) :
    Q (Val.fix f x t) ==> wp (Trm.fix f x t) Q := by
  unfold wp; intro h K; exact Eval.fix K
```,
  // 조건문
  "triple_if": ```lean
axiom triple_if (b : Bool) (t₁ t₂ : Trm) (H : HProp) (Q : Val → HProp) :
  Triple (if b then t₁ else t₂) H Q →
  Triple (Trm.if (Val.bool b) t₁ t₂) H Q
```,
  "조건문 1": code-role("display")[```lean
H ==> wp (if b then t₁ else t₂) Q →
H ==> wp (Trm.if (Val.bool b) t₁ t₂) Q
```],
  "조건문 2": code-role("display")[```lean
wp (if b then t₁ else t₂) Q ==> wp (Trm.if (Val.bool b) t₁ t₂) Q
```],
  "wp_if": ```lean
theorem wp_if (b : Bool) (t₁ t₂ : Trm) (Q : Val → HProp) :
    wp (if b then t₁ else t₂) Q ==> wp (Trm.if (Val.bool b) t₁ t₂) Q := by
  unfold wp; intro h K; exact Eval.if K
```,
  "연습문제 wp_if'": body => exercise(stars: 1, name: "wp_if'", optional: true, body),
  "wp_if'": ```lean
theorem wp_if' (b : Bool) (t₁ t₂ : Trm) (Q : Val → HProp) :
    (if b then (wp t₁ Q) else (wp t₂ Q)) ==> wp (Trm.if b t₁ t₂) Q := by
  sorry
```,
  // 함수 적용에 대한 규칙
  "triple_app_fun": ```lean
axiom triple_app_fun (x : Var) (v₁ v₂ : Val) (t₁ : Trm) (H : HProp) (Q : Val → HProp) :
  v₁ = Val.fun x t₁ →
  Triple (subst x v₂ t₁) H Q →
  Triple (Trm.app v₁ v₂) H Q
```,
  "wp_app_fun": ```lean
theorem wp_app_fun (x : Var) (v₁ v₂ : Val) (t₁ : Trm) (Q : Val → HProp) :
    v₁ = Val.fun x t₁ →
    wp (subst x v₂ t₁) Q ==> wp (Trm.app v₁ v₂) Q := by
  unfold wp; intro E h K; exact Eval.appFun E K
```,
  "wp_app_fix": ```lean
theorem wp_app_fix (f x : Var) (v₁ v₂ : Val) (t₁ : Trm) (Q : Val → HProp) :
    v₁ = Val.fix f x t₁ →
    wp (subst x v₂ (subst f v₁ t₁)) Q ==> wp (Trm.app v₁ v₂) Q := by
  unfold wp; intro E h K; exact Eval.appFix E K
```,
  // 더 자세히
  // 결합된 구조 규칙
  "triple_conseq_frame": ```lean
axiom triple_conseq_frame (H₂ H₁ : HProp) (Q₁ : Val → HProp) (t : Trm) (H : HProp)
    (Q : Val → HProp) :
  Triple t H₁ Q₁ →
  H ==> H₁ \* H₂ →
  Q₁ \*+ H₂ ===> Q →
  Triple t H Q
```,
  "연습문제 wp_conseq_frame_trans": body => exercise(stars: 2, name: "wp_conseq_frame_trans", body),
  "wp_conseq_frame_trans": ```lean
theorem wp_conseq_frame_trans (t : Trm) (H H₁ H₂ : HProp) (Q₁ Q : Val → HProp) :
    H₁ ==> wp t Q₁ →
    H ==> H₁ \* H₂ →
    Q₁ \*+ H₂ ===> Q →
    H ==> wp t Q := by
  sorry
```,
  "연습문제 wp_conseq_frame": body => exercise(stars: 2, name: "wp_conseq_frame", body),
  "wp_conseq_frame": ```lean
theorem wp_conseq_frame (t : Trm) (H : HProp) (Q₁ Q₂ : Val → HProp) :
    Q₁ \*+ H ===> Q₂ →
    (wp t Q₁) \* H ==> (wp t Q₂) := by
  sorry
```,
  "결합된 구조 규칙 1": code-role("display")[```lean
theorem wp_ramified (t : Trm) (Q₁ Q₂ : Val → HProp) :
    (wp t Q₁) \* (Q₁ \--* Q₂) ==> (wp t Q₂)
```],
  // 선택 사항
  // 삼중쌍으로부터 유도한 최약 사전 조건, 첫 번째 방법
  "삼중쌍으로부터 유도한 최약 사전 조건, 첫 번째 방법 1": ```lean
namespace WpFromTriple
```,
  "wp_1": ```lean
def wp_1 (t : Trm) (Q : Val → HProp) : HProp :=
  \exists (H : HProp), H \* \[Triple t H Q]
```,
  "연습문제 wp_equiv_1": body => exercise(stars: 3, name: "wp_equiv_1", body),
  "wp_equiv_1": ```lean
theorem wp_equiv_1 (t : Trm) (H : HProp) (Q : Val → HProp) :
    (H ==> wp_1 t Q) ↔ (Triple t H Q) := by
  sorry
```,
  "삼중쌍으로부터 유도한 최약 사전 조건, 첫 번째 방법 2": ```lean
end WpFromTriple
```,
  // 삼중쌍으로부터 유도한 최약 사전 조건, 두 번째 방법
  "삼중쌍으로부터 유도한 최약 사전 조건, 두 번째 방법 1": ```lean
namespace WpFromTriple2
```,
  "wp_2": ```lean
def wp_2 (t : Trm) (Q : Val → HProp) : HProp :=
  fun (h : Heap) => Triple t (fun h' => (h' = h)) Q
```,
  "연습문제 wp_equiv_2": body => exercise(stars: 4, name: "wp_equiv_2", optional: true, body),
  "wp_equiv_2": ```lean
theorem wp_equiv_2 (t : Trm) (H : HProp) (Q : Val → HProp) :
    (H ==> wp_2 t Q) ↔ (Triple t H Q) := by
  sorry
```,
  "삼중쌍으로부터 유도한 최약 사전 조건, 두 번째 방법 2": ```lean
end WpFromTriple2
```,
  // wp의 동치인 특성화
  "wp_unique": ```lean
theorem wp_unique (wp₁ wp₂ : Trm → (Val → HProp) → HProp) :
    (∀ t H Q, (Triple t H Q) ↔ (H ==> wp₁ t Q)) →
    (∀ t H Q, (Triple t H Q) ↔ (H ==> wp₂ t Q)) →
    wp₁ = wp₂ := by
  intro M₁ M₂; funext t Q; apply himpl_antisym
  · rewrite [← M₂, M₁]; exact himpl_refl _
  · rewrite [← M₁, M₂]; exact himpl_refl _
```,
  "연습문제 wp_equiv_iff_wp_pre_and_wp_weakest": body => exercise(stars: 2, name: "wp_equiv_iff_wp_pre_and_wp_weakest", body),
  "wp_equiv_iff_wp_pre_and_wp_weakest": ```lean
theorem wp_equiv_iff_wp_pre_and_wp_weakest (wp' : Trm → (Val → HProp) → HProp) :
    (   (∀ t Q, Triple t (wp' t Q) Q) -- wp_pre
     ∧ (∀ t H Q, Triple t H Q → H ==> wp' t Q)) -- wp_weakest
    ↔
    (∀ t H Q, H ==> wp' t Q ↔ Triple t H Q) := by -- wp_equiv
  sorry
```,
  // 텍사스 삼중쌍
  "텍사스 삼중쌍 1": ```lean
namespace TexanTriples
```,
  // 1. 예제
  "triple_ref": ```lean
axiom triple_ref (v : Val) :
  Triple (Prim.ref v)
    \[]
    (funloc p => p ~~> v)
```,
  "wp_ref": ```lean
axiom wp_ref (Q : Val → HProp) (v : Val) :
  \[] \* (\forall p, p ~~> v \-* Q (Val.loc p)) ==> wp (Prim.ref v) Q
```,
  "wp_ref_0": ```lean
theorem wp_ref_0 (v : Val) :
    \[] ==> wp (Prim.ref v) (funloc p => p ~~> v) := by
  rewrite [wp_equiv]; apply triple_ref
```,
  "wp_ref_1": ```lean
theorem wp_ref_1 (Q : Val → HProp) (v : Val) :
    ((funloc p => p ~~> v) \--* Q) ==> wp (Prim.ref v) Q := by
  xchange (wp_ref_0 v); apply wp_ramified
```,
  "wp_ref_2": ```lean
theorem wp_ref_2 (Q : Val → HProp) (v : Val) :
    (\forall r,     (\exists p, \[r = Val.loc p] \* p ~~> v) \-* Q r)
                ==> wp (Prim.ref v) Q := by
  refine himpl_trans _ _ _ ?_ (wp_ref_1 _ _); xsimpl
```,
  "wp_ref_3": ```lean
theorem wp_ref_3 (Q : Val → HProp) (v : Val) :
    (\forall p, (p ~~> v) \-* Q (Val.loc p)) ==> wp (Prim.ref v) Q := by
  refine himpl_trans_r _ _ _ (wp_ref_2 _ _) ?_; xsimpl; rintro _ p rfl
  xchange (hforall_specialize p)
```,
  // 2. 일반적인 패턴
  "texan_triple_equiv": ```lean
theorem texan_triple_equiv (t : Trm) (H : HProp) (A : Type) (Hof : Val → A → HProp)
    (vof : A → Val) :
      (Triple t H (fun r => \exists x, \[r = vof x] \* Hof r x))
    ↔ (∀ Q, H \* (\forall x, Hof (vof x) x \-* Q (vof x)) ==> wp t Q) := by
  rewrite [← wp_equiv]; constructor <;> intro M
  · intro Q; xchange M; apply wp_ramified_trans
    xsimpl; rintro r x rfl
    xchange (hforall_specialize x)
  · apply himpl_trans_r _ _ _ (M _); xsimpl; exact fun _ => rfl
```,
  // 3. 추가 예제
  "3. 추가 예제 1": ```lean
section WpSpecRef
```,
  "wp_get": ```lean
theorem wp_get (v : Val) (p : Loc) (Q : Val → HProp) :
    (p ~~> v) \* (p ~~> v \-* Q v) ==> wp (Prim.get p) Q := by
  rewrite [wp_equiv]; apply triple_conseq_frame
  · apply triple_get v
  · apply himpl_refl
  · xsimpl; rintro _ rfl; exact himpl_refl _

theorem wp_set (v w : Val) (p : Loc) (Q : Val → HProp) :
    (p ~~> v) \* (\forall r, p ~~> w \-* Q r) ==> wp (Prim.set p w) Q := by
  rewrite [wp_equiv]; apply triple_conseq_frame
  · apply triple_set v
  · apply himpl_refl
  · intro r; xchange (hforall_specialize r); xsimpl

theorem wp_free (v : Val) (p : Loc) (Q : Val → HProp) :
    (p ~~> v) \* (\forall r, Q r) ==> wp (Prim.free p) Q := by
  rewrite [wp_equiv]; apply triple_conseq_frame
  · apply triple_free _ v
  · apply himpl_refl
  · intro r; xchange (hforall_specialize r)
```,
  "triple_set'": ```lean
axiom triple_set' (w : Val) (p : Loc) (v : Val) :
  Triple (Prim.set p w)
    (p ~~> v)
    (fun r => \[r = Val.unit] \* p ~~> w)

theorem wp_set' (v w : Val) (p : Loc) (Q : Val → HProp) :
    (p ~~> v) \* (p ~~> w \-* Q Val.unit) ==> wp (Prim.set p w) Q := by
  rewrite [wp_equiv]; apply triple_conseq_frame
  · apply triple_set' _ _ v
  · apply himpl_refl
  · xsimpl; rintro _ rfl; exact himpl_refl _

axiom triple_free' (p : Loc) (v : Val) :
  Triple (Prim.free p)
    (p ~~> v)
    (fun r => \[r = Val.unit])

theorem wp_free' (v _ : Val) (p : Loc) (Q : Val → HProp) :
    (p ~~> v) \* (Q Val.unit) ==> wp (Prim.free p) Q := by
  rewrite [wp_equiv]; apply triple_conseq_frame
  · apply triple_free' _ v
  · apply himpl_refl
  · xsimpl; rintro _ rfl; exact himpl_refl _

end WpSpecRef
```,
  // 4. 연습문제
  "incr": ```lean
axiom incr : Val

axiom triple_incr (p : Loc) (n : Int) :
  Triple (incr p)
    (p ~~> n)
    (fun v => \[v = Val.unit] \* (p ~~> (n+1)))
```,
  "연습문제 wp_incr": body => exercise(stars: 3, name: "wp_incr", body),
  "4. 연습문제 1": ```lean
--  여기를 채우세요
```,
  "4. 연습문제 2": ```lean
end TexanTriples
```,
  // 역사적 배경
  "역사적 배경 1": ```lean
end SLF.WPsem
```,
  // 이 장보다 나중에 이 판에 들어온 장으로 가는 링크
  "링크 slf-Triples": body => link(<slf-Triples>, body),
  "링크 slf-Bib-Dijstra-1975": body => link(<slf-Bib-Dijstra-1975>, body),
)

#wpsem(..side(ids, parts, tokens: tokens))

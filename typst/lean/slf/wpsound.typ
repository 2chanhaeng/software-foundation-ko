// WPsound: 최약 사전 조건 생성기의 건전성: 이 판의 몫. 본문은 /common/slf/wpsound.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/slf/wpsound.typ": wpsound
#show: chapter

#let ids = (
  "WPsound": <slf-WPsound>,
  "더 자세한 내용": <slf-WPsound--1>,
  "술어 formula_sound의 정의": <slf-WPsound--1-1>,
  "순차의 경우의 건전성": <slf-WPsound--1-2>,
  "나머지 항 구성 요소에 대한 건전성": <slf-WPsound--1-3>,
  "술어 변환기 mkstruct의 건전성": <slf-WPsound--1-4>,
  "반복 치환의 성질을 담은 보조정리": <slf-WPsound--1-5>,
  "wpgen 건전성 증명의 주 귀납법": <slf-WPsound--1-6>,
  "닫힌 항에 대한 wpgen 건전성의 진술": <slf-WPsound--1-7>,
  "선택 사항": <slf-WPsound--2>,
  "반복 치환의 성질에 대한 증명": <slf-WPsound--2-1>,
)

#let tokens = (
  "formula_sound": (body: [`FormulaSound`], batchim: false),
  "trm_seq": (body: [`Trm.seq`], batchim: true),
  "(trm_seq": (body: [`(Trm.seq`], batchim: true),
  "wpgen_seq": (body: [`wpgenSeq`], batchim: true),
  "(wpgen_seq": (body: [`(wpgenSeq`], batchim: true),
  "nil": (body: [`[]`], batchim: false),
  "(x,v)::E": (body: [`(x, v) :: E`], batchim: false),
  "wpgen_sound_seq": (body: [`wpgen_seq_sound`], batchim: false),
)

#let parts = (
  // WPsound
  "WPsound 1": ```lean
-- Lean에는 Coq의 `Implicit Types`가 없으므로, 아래의 바인더는 모두 타입을 적습니다.
-- Coq의 `Import WPgenRec`: `SLF.WPgen.WPgenRec`을 열어, 함수 본문 안으로도 재귀하는
-- `wpgen`(과 `wpgenFun`, `wpgenFix`)을 씁니다. `SLF.WPgen`의 `wpgen`은 가립니다.
-- `LibSepReference`에서는 `WPsem`과 `WPgen`이 다시 정의한 이름을 가립니다.
namespace SLF.WPsound

open SLF.TLC SLF.LibSepFmap SLF.LibSepVar
open SLF.LibSepReference hiding wp wp_app_fix wp_app_fun wp_conseq wp_conseq_frame wp_equiv
  wp_fix wp_frame wp_fun wp_if wp_let wp_ramified wp_ramified_trans wp_seq wp_val Ctx lookup
  rem isubst Formula mkstruct mkstruct_frame mkstruct_conseq mkstruct_erase mkstruct_monotone
  wpgen wpgenSeq wpgenVal wpgenLet wpgenIf wpgenFail wpgenVar wpgenApp wpgenFun wpgenFix
  xstruct_lemma xval_lemma xlet_lemma xseq_lemma xapp_lemma xfun_spec_lemma xfun_nospec_lemma
open SLF.WPsem (wp wp_equiv wp_val wp_fun wp_fix wp_seq wp_let wp_conseq wp_conseq_frame
  wp_ramified wp_app_fun wp_app_fix)
open SLF.WPgen hiding wpgen triple_app_fun_from_wpgen
open SLF.WPgen.WPgenRec
open scoped SLF.LibSepSimpl
```,
  // 더 자세한 내용
  // 술어 formula_sound의 정의
  "wpgen_sound": code-role("display")[```lean
axiom wpgen_sound (E : Ctx) (t : Trm) (Q : Val → HProp) :
  wpgen E t Q ==> wp (isubst E t) Q
```],
  "formula_sound": ```lean
def FormulaSound (t : Trm) (F : Formula) : Prop :=
  ∀ Q, F Q ==> wp t Q
```,
  "술어 formula_sound의 정의 1": code-role("display")[```lean
axiom wpgen_sound (E : Ctx) (t : Trm) :
  FormulaSound (isubst E t) (wpgen E t)
```],
  // 순차의 경우의 건전성
  "wpgen_sound_seq_1": ```lean
axiom wpgen_sound_seq_1 (E : Ctx) (t₁ t₂ : Trm) :
  FormulaSound (isubst E (Trm.seq t₁ t₂))
               (wpgen E (Trm.seq t₁ t₂))
```,
  "wpgen_sound_seq_2": ```lean
axiom wpgen_sound_seq_2 (E : Ctx) (t₁ t₂ : Trm) :
  FormulaSound (Trm.seq (isubst E t₁) (isubst E t₂))
               (wpgenSeq (wpgen E t₁) (wpgen E t₂))
```,
  "wpgen_sound_seq_3": ```lean
axiom wpgen_sound_seq_3 (E : Ctx) (t₁ t₂ : Trm) :
  FormulaSound (isubst E t₁) (wpgen E t₁) →
  FormulaSound (isubst E t₂) (wpgen E t₂) →
  FormulaSound (Trm.seq (isubst E t₁) (isubst E t₂))
               (wpgenSeq (wpgen E t₁) (wpgen E t₂))
```,
  "wpgen_seq_sound": ```lean
theorem wpgen_seq_sound (t₁' t₂' : Trm) (F₁ F₂ : Formula) :
    FormulaSound t₁' F₁ →
    FormulaSound t₂' F₂ →
    FormulaSound (Trm.seq t₁' t₂') (wpgenSeq F₁ F₂) := by
```,
  "순차의 경우의 건전성 1": ```lean
  intro S₁ S₂
  -- 건전성 진술을 드러냅니다
  unfold FormulaSound
  -- 사후 조건 Q를 하나 생각합니다
  intro Q
  -- wpgenSeq F₁ F₂를 드러냅니다. 이는 F₁ (fun _ => F₂ Q)로 정의되어 있습니다.
  unfold wpgenSeq
  -- 함축의 추이성에 의해
  apply himpl_trans
  -- 순차에 대한 wp 스타일 추론 규칙을 적용합니다:
  --   wp t₁ (fun _ => wp t₂ Q) ==> wp (Trm.seq t₁ t₂) Q.
  rotate_left; · apply wp_seq
  -- 귀납 가설을 활용해 마무리합니다
  · apply himpl_trans
    · apply S₁
    · apply wp_conseq; intro v; apply S₂
```,
  // 나머지 항 구성 요소에 대한 건전성
  "wpgen_val_sound": ```lean
theorem wpgen_val_sound (v : Val) :
    FormulaSound (Trm.val v) (wpgenVal v) := by
  intro Q; unfold wpgenVal; apply wp_val

theorem wpgen_let_sound (F₁ : Formula) (F2of : Val → Formula) (x : Var) (t₁ t₂ : Trm) :
    FormulaSound t₁ F₁ →
    (∀ v, FormulaSound (subst x v t₂) (F2of v)) →
    FormulaSound (Trm.let x t₁ t₂) (wpgenLet F₁ F2of) := by
  intro S₁ S₂ Q; unfold wpgenLet; refine himpl_trans_r _ _ _ (wp_let _ _ _ _) ?_
  refine himpl_trans _ _ _ (S₁ _) ?_; apply wp_conseq; intro v; apply S₂

theorem wpgen_if_sound (F₁ F₂ : Formula) (t₀ t₁ t₂ : Trm) :
    FormulaSound t₁ F₁ →
    FormulaSound t₂ F₂ →
    FormulaSound (Trm.if t₀ t₁ t₂) (wpgenIf t₀ F₁ F₂) := by
  intro S₁ S₂ Q; unfold wpgenIf; xpull; rintro b rfl
  refine himpl_trans_r _ _ _ (wp_if _ _ _ _) ?_; split
  · apply S₁
  · apply S₂

theorem wpgen_app_sound (t : Trm) :
    FormulaSound t (wpgenApp t) := by
  intro Q; unfold wpgenApp; xpull; intro H M; rw [wp_equiv]; exact M

theorem wpgen_fail_sound (t : Trm) :
    FormulaSound t wpgenFail := by
  intro Q; unfold wpgenFail; xpull

theorem wpgen_fun_sound (x : Var) (t₁ : Trm) (Fof : Val → Formula) :
    (∀ vx, FormulaSound (subst x vx t₁) (Fof vx)) →
    FormulaSound (Trm.fun x t₁) (wpgenFun Fof) := by
  intro M Q; unfold wpgenFun; apply himpl_hforall_l (Val.fun x t₁)
  xchange hwand_hpure_l
  · intro vx Q'; apply himpl_trans_r
    · apply wp_app_fun; rfl
    · apply M
  · apply wp_fun

theorem wpgen_fix_sound (f x : Var) (t₁ : Trm) (Fof : Val → Val → Formula) :
    (∀ vf vx, FormulaSound (subst x vx (subst f vf t₁)) (Fof vf vx)) →
    FormulaSound (Trm.fix f x t₁) (wpgenFix Fof) := by
  intro M Q; unfold wpgenFix
  apply himpl_hforall_l (Val.fix f x t₁); xchange hwand_hpure_l
  · intro vx Q'; apply himpl_trans_r
    · apply wp_app_fix; rfl
    · apply M
  · apply wp_fix
```,
  "wpgen_fun_val_sound": ```lean
theorem wpgen_fun_val_sound (x : Var) (t : Trm) :
    FormulaSound (Trm.fun x t) (wpgenVal (Val.fun x t)) := by
  intro Q; unfold wpgenVal; apply wp_fun

theorem wpgen_fix_val_sound (f x : Var) (t : Trm) :
    FormulaSound (Trm.fix f x t) (wpgenVal (Val.fix f x t)) := by
  intro Q; unfold wpgenVal; apply wp_fix
```,
  // 술어 변환기 mkstruct의 건전성
  "mkstruct_sound": code-role("display")[```lean
theorem mkstruct_sound (t : Trm) (F : Formula) :
    FormulaSound t F →
    FormulaSound t (mkstruct F)
```],
  "mkstruct_wp": ```lean
theorem mkstruct_wp (t : Trm) :
    mkstruct (wp t) = (wp t) := by
  funext Q; apply himpl_antisym
  · unfold mkstruct; xpull; intro Q'; apply wp_conseq_frame; xsimpl
  · apply mkstruct_erase
```,
  "술어 변환기 mkstruct의 건전성 1": ```lean
theorem mkstruct_sound (t : Trm) (F : Formula) :
    FormulaSound t F →
    FormulaSound t (mkstruct F) := by
  intro M; unfold FormulaSound; intro Q
  rw [← mkstruct_wp]; apply mkstruct_monotone; apply M
```,
  "mkstruct_sound'": ```lean
theorem mkstruct_sound' (t : Trm) (F : Formula) :
    FormulaSound t F →
    FormulaSound t (mkstruct F) := by
  intro M; unfold FormulaSound
  -- 사후 조건 Q를 하나 생각합니다
  intro Q
  -- mkstruct의 정의를 드러냅니다
  unfold mkstruct
  -- mkstruct의 정의에서 양화된 Q'를 꺼냅니다
  xsimpl; intro Q'
  -- ∀ Q, F Q ==> wp t Q에 대한 가정을 활용합니다
  xchange (M Q')
  -- wp에 대한 구조 규칙을 써서 마무리합니다.
  apply wp_ramified
```,
  "연습문제 mkstruct_idempotent": body => exercise(stars: 3, name: "mkstruct_idempotent", body),
  "mkstruct_idempotent": ```lean
theorem mkstruct_idempotent (F : Formula) :
    mkstruct (mkstruct F) = mkstruct F := by
  funext Q; apply himpl_antisym
  · sorry
  · sorry
```,
  // 반복 치환의 성질을 담은 보조정리
  "isubst_nil": ```lean
axiom isubst_nil (t : Trm) :
  isubst [] t = t
```,
  "isubst_rem": [
```lean
axiom isubst_rem (x : Var) (v : Val) (E : Ctx) (t : Trm) :
  isubst ((x, v) :: E) t = subst x v (isubst (rem x E) t)
```

```lean
-- Coq의 증명은 아래에서 `LibSepReference`의 `isubst_rem_2`를 씁니다. 그 보조정리는
-- 라이브러리의 `isubst`에 대한 것이지만, Coq는 정의가 같은 `WPgen`의 `isubst`로
-- 변환해 줍니다. Lean은 정의가 같아도 서로 다른 두 상수를 같다고 보지 않으므로,
-- 두 정의가 같음을 증명한 뒤 `WPgen`의 `isubst`에 대해 다시 진술합니다.
theorem lookup_eq_lib (x : Var) (E : Ctx) :
    lookup x E = LibSepReference.lookup x E := by
  induction E with
  | nil => rfl
  | cons yv E IH => obtain ⟨y, v⟩ := yv; simp only [lookup, LibSepReference.lookup, IH]

theorem rem_eq_lib (x : Var) (E : Ctx) :
    rem x E = LibSepReference.rem x E := by
  induction E with
  | nil => rfl
  | cons yv E IH => obtain ⟨y, v⟩ := yv; simp only [rem, LibSepReference.rem, IH]

theorem isubst_eq_lib (E : Ctx) (t : Trm) :
    isubst E t = LibSepReference.isubst E t := by
  induction t using Trm.ind' generalizing E with
  | var x =>
    simp only [isubst, LibSepReference.isubst, lookup_eq_lib]
    cases LibSepReference.lookup x E <;> rfl
  | _ => simp only [isubst, LibSepReference.isubst, rem_eq_lib, *]

theorem isubst_rem_2 (f x : Var) (vf vx : Val) (E : Ctx) (t : Trm) :
    isubst ((f, vf) :: (x, vx) :: E) t =
      subst x vx (subst f vf (isubst (rem x (rem f E)) t)) := by
  simp only [isubst_eq_lib, rem_eq_lib]; exact LibSepReference.isubst_rem_2 f x vf vx E t
```
],
  // wpgen 건전성 증명의 주 귀납법
  "wpgen_sound_induct": ```lean
theorem wpgen_sound_induct (E : Ctx) (t : Trm) :
    FormulaSound (isubst E t) (wpgen E t) := by
  induction t using Trm.ind' generalizing E <;> simp only [wpgen, isubst] <;>
    apply mkstruct_sound -- 모든 경우에 공통
  · apply wpgen_val_sound
  · rename_i x; unfold wpgenVar
    cases EQ : lookup x E with
    | some v => apply wpgen_val_sound
    | none => apply wpgen_fail_sound
  · rename_i x t IHt; apply wpgen_fun_sound
    · intro vx; rw [← isubst_rem]; apply IHt
  · rename_i f x t IHt; intro IH; refine wpgen_fix_sound _ _ _ _ ?_ IH
    · intro vf vx; rw [← isubst_rem_2]; apply IHt
  · apply wpgen_app_sound
  · rename_i IHt1 IHt2; apply wpgen_seq_sound
    · apply IHt1
    · apply IHt2
  · rename_i x _ _ IHt1 IHt2; apply wpgen_let_sound
    · apply IHt1
    · intro v; rw [← isubst_rem]; apply IHt2
  · rename_i IHt2 IHt3; apply wpgen_if_sound
    · apply IHt2
    · apply IHt3
```,
  // 닫힌 항에 대한 wpgen 건전성의 진술
  "닫힌 항에 대한 wpgen 건전성의 진술 1": ```lean
theorem wpgen_sound (t : Trm) (Q : Val → HProp) :
    wpgen [] t Q ==> wp t Q := by
  -- Coq 원문의 증명은 여기서 `wpgen_sound`(라이브러리의 같은 이름 보조정리)를
  -- 쓰지만, 뜻한 것은 위에서 증명한 `wpgen_sound_induct`입니다.
  intro h M; have N := wpgen_sound_induct [] t; rw [isubst_nil] at N; exact N Q h M
```,
  "triple_of_wpgen": ```lean
theorem triple_of_wpgen (t : Trm) (H : HProp) (Q : Val → HProp) :
    H ==> wpgen [] t Q →
    Triple t H Q := by
  intro M; rw [← wp_equiv]; xchange M; apply wpgen_sound
```,
  "닫힌 항에 대한 wpgen 건전성의 진술 2": [
보조정리 `triple_app_fun_from_wpgen`은 택틱 `xwp` 구현의 핵심입니다. 이 보조정리는 `triple_of_wpgen`을 함수 적용에 대한 삼중쌍을 세우는 데 맞게 특수화한 버전입니다. 본질적으로 이 보조정리는 규칙 `triple_app_fun`을 다시 표현한 것이지만, 함수 본문에 대해 `wpgen`의 평가를 일으킨다는 점이 다릅니다.
],
  "triple_app_fun_from_wpgen": ```lean
theorem triple_app_fun_from_wpgen (v₁ v₂ : Val) (x : Var) (t₁ : Trm) (H : HProp)
    (Q : Val → HProp) :
    v₁ = Val.fun x t₁ →
    H ==> wpgen [(x, v₂)] t₁ Q →
    Triple (Trm.app v₁ v₂) H Q := by
  intro M₁ M₂; apply triple_app_fun _ _ _ _ _ _ M₁
  rw [show subst x v₂ t₁ = isubst [(x, v₂)] t₁ by
    rw [isubst_rem, rem, isubst_nil]]
  rw [← wp_equiv]; xchange M₂; apply wpgen_sound_induct
```,
  "triple_app_fix_from_wpgen": ```lean
theorem triple_app_fix_from_wpgen (v₁ v₂ : Val) (f x : Var) (t₁ : Trm) (H : HProp)
    (Q : Val → HProp) :
    v₁ = Val.fix f x t₁ →
    H ==> wpgen [(f, v₁), (x, v₂)] t₁ Q →
    Triple (Trm.app v₁ v₂) H Q := by
  intro M₁ M₂; apply triple_app_fix _ _ _ _ _ _ _ M₁
  rw [show subst x v₂ (subst f v₁ t₁) = isubst [(f, v₁), (x, v₂)] t₁ by
    rw [isubst_rem_2, rem, rem, isubst_nil]]
  rw [← wp_equiv]; xchange M₂; apply wpgen_sound_induct
```,
  // 선택 사항
  // 반복 치환의 성질에 대한 증명
  "반복 치환의 성질에 대한 증명 1": ```lean
-- Coq의 `Open Scope liblist_scope`와 `Implicit Types E : ctx`에 해당하는 것은
-- 없습니다.
namespace IsubstProp
```,
  "반복 치환의 성질에 대한 증명 2": code-role("display")[```lean
isubst [] t = t
subst x v (isubst (rem x E) t) = isubst ((x, v) :: E) t
```],
  "반복 치환의 성질에 대한 증명 3": [
첫 번째 보조정리는 귀납법으로 간단히 증명됩니다. 각 경우는 `simp_all`이 `isubst`, `rem`, `lookup`의 정의를 펼치고 귀납 가설로 다시 써서 닫습니다.
],
  "반복 치환의 성질에 대한 증명 4": ```lean
theorem isubst_nil (t : Trm) :
    isubst [] t = t := by
  induction t using Trm.ind' <;> simp_all [isubst, rem, lookup]
```,
  "반복 치환의 성질에 대한 증명 5": [
시작하기 전에, 변수 동등성에 대한 경우 분석을 도와주는 택틱 `case_var`를 설명하고, 바인딩 하나를 제거한 문맥에서 조회한 결과를 기술하는 보조 보조정리를 증명합니다. 이 택틱은 `SLF.LibSepVar`에 다음과 같이 매크로로 정의되어 있습니다. `var_eq`를 명제의 등식으로 바꾼 뒤 목표의 `if`를 모두 경우 분석하고, 가설끼리 모순인 경우를 지웁니다.
],
  "반복 치환의 성질에 대한 증명 6": code-role("display")[```lean
scoped syntax (name := caseVar) "case_var" : tactic

macro_rules
  | `(tactic| case_var) =>
    `(tactic| (simp -failIfUnchanged only [var_eq_spec, decide_eq_true_eq, ↓reduceIte] at *
               repeat' split
               all_goals try contradiction))
```],
  "반복 치환의 성질에 대한 증명 7": [
택틱 `case_var`에는 별표 변형이 없습니다. 아래의 증명은 `case_var` 다음에 `rfl`이나 `simp_all` 같은 택틱을 이어 붙여, 경우 분석 뒤에 남는 목표를 닫습니다.
],
  "subst_eq_isubst_one": ```lean
theorem subst_eq_isubst_one (x : Var) (v : Val) (t : Trm) :
    subst x v t = isubst [(x, v)] t := by
  induction t using Trm.ind' with
  | val v' => rfl
  | var y => simp only [subst, isubst, lookup]; case_var <;> simp_all
  | «fun» y t₁ IH =>
    simp only [subst, isubst, rem]; congr 1; case_var
    · rw [isubst_nil]
    · exact IH
  | fix f y t₁ IH =>
    simp only [subst, isubst, rem]; congr 1
    case_var <;> (try case_var) <;> (try simp only [rem]) <;> (try case_var) <;>
      (try rw [isubst_nil]) <;> (try exact IH)
  | app t₁ t₂ IH₁ IH₂ => simp only [subst, isubst, IH₁, IH₂]
  | seq t₁ t₂ IH₁ IH₂ => simp only [subst, isubst, IH₁, IH₂]
  | «let» y t₁ t₂ IH₁ IH₂ =>
    simp only [subst, isubst, rem, IH₁]; congr 1; case_var
    · rw [isubst_nil]
    · exact IH₂
  | «if» t₀ t₁ t₂ IH₀ IH₁ IH₂ => simp only [subst, isubst, IH₀, IH₁, IH₂]
```,
  "lookup_rem": ```lean
theorem lookup_rem (x y : Var) (E : Ctx) :
    lookup x (rem y E) = if var_eq x y then none else lookup x E := by
  induction E with
  | nil => simp only [rem, lookup]; case_var <;> rfl
  | cons zv E' IH =>
    obtain ⟨z, v⟩ := zv
    simp only [rem, lookup]; case_var <;> (try simp only [lookup]) <;> case_var <;> simp_all
```,
  "rem_app": ```lean
theorem rem_app (x : Var) (E₁ E₂ : Ctx) :
    rem x (E₁ ++ E₂) = rem x E₁ ++ rem x E₂ := by
  induction E₁ with
  | nil => rfl
  | cons yw E₁' IH =>
    obtain ⟨y, w⟩ := yw
    simp only [List.cons_append, rem]; case_var <;> simp only [IH, List.cons_append]
```,
  "ctx_equiv": ```lean
def CtxEquiv (E₁ E₂ : Ctx) : Prop :=
  ∀ x, lookup x E₁ = lookup x E₂
```,
  "ctx_equiv_rem": ```lean
theorem ctx_equiv_rem (x : Var) (E₁ E₂ : Ctx) :
    CtxEquiv E₁ E₂ →
    CtxEquiv (rem x E₁) (rem x E₂) := by
  intro M; unfold CtxEquiv; intro y
  rw [lookup_rem, lookup_rem]; case_var <;> first | rfl | exact M y
```,
  "isubst_ctx_equiv": ```lean
theorem isubst_ctx_equiv (t : Trm) (E₁ E₂ : Ctx) :
    CtxEquiv E₁ E₂ →
    isubst E₁ t = isubst E₂ t := by
  induction t using Trm.ind' generalizing E₁ E₂ <;> intro EQ <;> simp only [isubst] <;>
    try (congr 1 <;> solve_by_elim [ctx_equiv_rem])
```,
  "ctx_disjoint": ```lean
def CtxDisjoint (E₁ E₂ : Ctx) : Prop :=
  ∀ x v₁ v₂, lookup x E₁ = some v₁ → lookup x E₂ = some v₂ → False
```,
  "ctx_disjoint_rem": ```lean
theorem ctx_disjoint_rem (x : Var) (E₁ E₂ : Ctx) :
    CtxDisjoint E₁ E₂ →
    CtxDisjoint (rem x E₁) (rem x E₂) := by
  intro D y v₁ v₂ K₁ K₂; rw [lookup_rem] at K₁ K₂
  split at K₁ <;> split at K₂ <;> try contradiction
  exact D _ _ _ K₁ K₂
```,
  "lookup_app": ```lean
theorem lookup_app (x : Var) (E₁ E₂ : Ctx) :
    lookup x (E₁ ++ E₂) = match lookup x E₁ with
                          | none => lookup x E₂
                          | some v => some v := by
  induction E₁ with
  | nil => rfl
  | cons yw E₁' IH =>
    obtain ⟨y, w⟩ := yw
    simp only [List.cons_append, lookup]; case_var <;> simp_all
```,
  "isubst_app": [
```lean
theorem isubst_app (t : Trm) (E₁ E₂ : Ctx) :
    isubst (E₁ ++ E₂) t = isubst E₂ (isubst E₁ t) := by
  induction t using Trm.ind' generalizing E₁ E₂ with
  | val v => rfl
  | var x =>
    simp only [isubst]; rw [lookup_app]
    cases K₁ : lookup x E₁ <;> cases K₂ : lookup x E₂ <;> simp only [isubst, K₂]
  | «fun» x t₁ IH => simp only [isubst, rem_app, IH]
  | fix f x t₁ IH => simp only [isubst, rem_app, IH]
  | app t₁ t₂ IH₁ IH₂ => simp only [isubst, IH₁, IH₂]
  | seq t₁ t₂ IH₁ IH₂ => simp only [isubst, IH₁, IH₂]
  | «let» x t₁ t₂ IH₁ IH₂ => simp only [isubst, rem_app, IH₁, IH₂]
  | «if» t₀ t₁ t₂ IH₀ IH₁ IH₂ => simp only [isubst, IH₀, IH₁, IH₂]
```

```lean
-- Coq의 `isubst_app_swap`은 `LibSepReference`의 `ctx_disjoint_equiv_app`을 씁니다.
-- Lean에서는 그 보조정리가 라이브러리의 `lookup`에 대한 것이라 이 장의 정의에는
-- 쓸 수 없으므로, 같은 증명으로 이 장의 정의에 대해 증명합니다.
theorem ctx_disjoint_equiv_app (E₁ E₂ : Ctx) :
    CtxDisjoint E₁ E₂ →
    CtxEquiv (E₁ ++ E₂) (E₂ ++ E₁) := by
  intro D x; rw [lookup_app, lookup_app]
  cases K₁ : lookup x E₁ <;> cases K₂ : lookup x E₂
  all_goals first | rfl | exact (D _ _ _ K₁ K₂).elim
```
],
  "isubst_app_swap": ```lean
theorem isubst_app_swap (t : Trm) (E₁ E₂ : Ctx) :
    CtxDisjoint E₁ E₂ →
    isubst (E₁ ++ E₂) t = isubst (E₂ ++ E₁) t := by
  intro D; apply isubst_ctx_equiv; apply ctx_disjoint_equiv_app; exact D
```,
  "반복 치환의 성질에 대한 증명 8": ```lean
theorem isubst_rem (x : Var) (v : Val) (E : Ctx) (t : Trm) :
    isubst ((x, v) :: E) t = subst x v (isubst (rem x E) t) := by
  rw [subst_eq_isubst_one, ← isubst_app]
  rw [isubst_app_swap]
  · apply isubst_ctx_equiv; intro y; simp only [List.cons_append, List.nil_append, lookup]
    case_var <;> try rfl
    rw [lookup_rem]; case_var <;> rfl
  · intro y v₁ v₂ K₁ K₂; simp only [lookup] at K₂; split at K₂ <;> try contradiction
    · rw [lookup_rem] at K₁; simp_all
```,
  "isubst_rem_2": ```lean
theorem isubst_rem_2 (f x : Var) (vf vx : Val) (E : Ctx) (t : Trm) :
    isubst ((f, vf) :: (x, vx) :: E) t =
      subst x vx (subst f vf (isubst (rem x (rem f E)) t)) := by
  rw [subst_eq_isubst_one, subst_eq_isubst_one, ← isubst_app, ← isubst_app]
  rw [isubst_app_swap]
  · apply isubst_ctx_equiv; intro y; simp only [List.cons_append, List.nil_append, lookup]
    rw [lookup_rem, lookup_rem]; case_var <;> rfl
  · intro y v₁ v₂ K₁ K₂; simp only [List.cons_append, List.nil_append, lookup] at K₂
    rw [lookup_rem, lookup_rem] at K₁; split at K₁ <;> split at K₂ <;> simp_all

end IsubstProp

end SLF.WPsound
```,
)

#wpsound(..side(ids, parts, tokens: tokens))

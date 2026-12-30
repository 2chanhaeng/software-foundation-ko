// Rules: 항 구성 요소에 대한 추론 규칙: 이 판의 몫. 본문은 /common/slf/rules.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/slf/rules.typ": rules
#show: chapter

#let ids = (
  "Rules": <slf-Rules>,
  "첫 번째 훑어보기": <slf-Rules--1>,
  "항 생성자에 대한 규칙": <slf-Rules--1-1>,
  "순차": <slf-Rules--1-1-1>,
  "let 바인딩": <slf-Rules--1-1-2>,
  "조건문": <slf-Rules--1-1-3>,
  "값": <slf-Rules--1-1-4>,
  "함수 정의": <slf-Rules--1-1-5>,
  "함수 호출": <slf-Rules--1-1-6>,
  "기본 산술 연산": <slf-Rules--1-2>,
  "덧셈": <slf-Rules--1-2-1>,
  "나눗셈": <slf-Rules--1-2-2>,
  "난수 생성": <slf-Rules--1-2-3>,
  "힙을 조작하는 기본 연산": <slf-Rules--1-3>,
  "할당": <slf-Rules--1-3-1>,
  "해제": <slf-Rules--1-3-2>,
  "읽기": <slf-Rules--1-3-3>,
  "쓰기": <slf-Rules--1-3-4>,
  "추론 규칙을 사용한 프로그램 검증": <slf-Rules--1-4>,
  "incr의 증명": <slf-Rules--1-4-1>,
  "succ_using_incr의 증명": <slf-Rules--1-4-2>,
  "더 자세히": <slf-Rules--2>,
  "의미가 같은 항에 대한 삼중쌍": <slf-Rules--2-1>,
  "let-프레임 결합 규칙": <slf-Rules--2-2>,
  "선택 사항": <slf-Rules--3>,
  "순수 사전 조건을 위한 또 다른 명세 스타일": <slf-Rules--3-1>,
  "결과 값을 위한 또 다른 명세 스타일": <slf-Rules--3-2>,
  "factorec의 증명": <slf-Rules--3-2-1>,
  "역사적 배경": <slf-Rules--3-3>,
  "Hprop": <slf-Hprop>,
  "Basic": <slf-Basic>,
)

#let tokens = (
  "triple": (body: [`Triple`], batchim: true, rieul: true),
  "eval": (body: [`Eval`], batchim: true, rieul: true),
  "eval_seq": (body: [`Eval.seq`], batchim: true),
  "eval_if": (body: [`Eval.if`], batchim: false),
  "eval_fun": (body: [`Eval.fun`], batchim: true),
  "eval_like": (body: [`EvalLike`], batchim: false),
  "case_if": (body: [`split`], batchim: true),
  "val": (body: [`Val`], batchim: true, rieul: true),
  "∀ (v:val)": (body: [`∀ (v : Val)`], batchim: true, rieul: true),
  "(r:val)": (body: [`(r : Val)`], batchim: true, rieul: true),
  "(p:loc),": (body: [`(p : Loc),`], batchim: true),
  "\\∃": (body: [`\exists`], batchim: false),
  "⇒": (body: [`=>`], batchim: false),
  "intros": (body: [`intro`], batchim: false),
  "simpl": (body: [`simp [subst, var_eq]`], batchim: false),
  "applys": (body: [`apply`], batchim: false),
  "val_fun": (body: [`Val.fun`], batchim: true),
  "(val_fun": (body: [`(Val.fun`], batchim: true),
  "trm_fun": (body: [`Trm.fun`], batchim: true),
  "(trm_fun": (body: [`(Trm.fun`], batchim: true),
  "val_fix": (body: [`Val.fix`], batchim: false),
  "trm_fix": (body: [`Trm.fix`], batchim: false),
  "trm_app": (body: [`Trm.app`], batchim: true),
  "(trm_app": (body: [`(Trm.app`], batchim: true),
  "trm_var": (body: [`Trm.var`], batchim: false),
  "trm_let": (body: [`Trm.let`], batchim: true),
  "(trm_let": (body: [`(Trm.let`], batchim: true),
  "val_int": (body: [`Val.int`], batchim: false),
  "val_div": (body: [`Prim.div`], batchim: false),
  "val_rand": (body: [`Prim.rand`], batchim: false),
  "(val_rand": (body: [`(Prim.rand`], batchim: false),
  "val_ref": (body: [`Prim.ref`], batchim: false),
  "val_free": (body: [`Prim.free`], batchim: false),
  "val_get": (body: [`Prim.get`], batchim: true),
  "val_set": (body: [`Prim.set`], batchim: true),
  "val_loc": (body: [`Val.loc`], batchim: true),
  "val_unit": (body: [`Val.unit`], batchim: true),
  "mlist_length": (body: [`mlistLength`], batchim: false),
  "succ_using_incr": (body: [`succUsingIncr`], batchim: false),
  "0 ≤ n₁ < n": (body: [`0 ≤ n₁ ∧ n₁ < n`], batchim: true),
  "∀ n₁, 0 ≤ n₁ < n → Q n₁ s": (body: [`∀ n₁, 0 ≤ n₁ ∧ n₁ < n → Q n₁ s`], batchim: false),
  "Q s n₁": (body: [`Q n₁ s`], batchim: false),
  "xwp. xapp. xapp. xapp. xsimpl.": (body: [`xwp; xapp; xapp; xapp; xsimpl`], batchim: true, rieul: true),
  "fun r ⇒ \\[r = n] \\* p ~~> n": (body: [`fun r => \[r = ↑n] \* p ~~> ↑n`], batchim: true),
  "n' = n": (body: [`n' = ↑n`], batchim: true),
  "m' = n + 1": (body: [`m' = ↑(n + 1)`], batchim: true, rieul: true),
  "repeat_incr": (body: [`factorec`], batchim: true),
)

#let parts = (
  // Rules
  "Rules 1": ```lean
-- Lean에는 Coq의 `Implicit Types`가 없으므로, 아래의 바인더는 모두 타입을 적습니다.
-- `SLF.Basic`은 가져오기만 하고 열지 않습니다(Coq의 `Require Basic`).
namespace SLF.Rules

open SLF.TLC SLF.LibSepFmap SLF.LibSepVar SLF.LibSepReference
open scoped SLF.LibSepSimpl
```,
  // 첫 번째 훑어보기
  "triple": code-role("recall")[```lean
def Triple (t : Trm) (H : HProp) (Q : Val → HProp) : Prop :=
  ∀ s, H s → Eval s t Q
```],
  // 항 생성자에 대한 규칙
  // 순차
  "triple_seq": ```lean
theorem triple_seq (t₁ t₂ : Trm) (H : HProp) (Q : Val → HProp) (H₁ : HProp) :
    Triple t₁ H (fun _ => H₁) →
    Triple t₂ H₁ Q →
    Triple (Trm.seq t₁ t₂) H Q := by
```,
  "연습문제 triple_seq": body => exercise(stars: 2, name: "triple_seq", body),
  "순차 1": ```lean
  sorry
```,
  // let 바인딩
  "triple_let": ```lean
theorem triple_let (x : Var) (t₁ t₂ : Trm) (Q₁ : Val → HProp) (H : HProp) (Q : Val → HProp) :
    Triple t₁ H Q₁ →
    (∀ v₁, Triple (subst x v₁ t₂) (Q₁ v₁) Q) →
    Triple (Trm.let x t₁ t₂) H Q := by
  intro M₁ M₂ s Hs; exact Eval.let (M₁ s Hs) M₂
```,
  // 조건문
  "triple_if_case": ```lean
theorem triple_if_case (b : Bool) (t₁ t₂ : Trm) (H : HProp) (Q : Val → HProp) :
    (b = true → Triple t₁ H Q) →
    (b = false → Triple t₂ H Q) →
    Triple (Trm.if (Val.bool b) t₁ t₂) H Q := by
```,
  "연습문제 triple_if_case": body => exercise(stars: 2, name: "triple_if_case", body),
  "조건문 1": ```lean
  sorry
```,
  "triple_if": ```lean
theorem triple_if (b : Bool) (t₁ t₂ : Trm) (H : HProp) (Q : Val → HProp) :
    Triple (if b then t₁ else t₂) H Q →
    Triple (Trm.if b t₁ t₂) H Q := by
  intro M s Hs; exact Eval.if (M s Hs)
```,
  // 값
  "triple_val": ```lean
theorem triple_val (v : Val) (H : HProp) (Q : Val → HProp) :
    H ==> Q v →
    Triple (Trm.val v) H Q := by
  intro M s Hs; exact Eval.val (M s Hs)
```,
  "연습문제 triple_val_minimal": body => exercise(stars: 1, name: "triple_val_minimal", body),
  "triple_val_minimal": ```lean
theorem triple_val_minimal (v : Val) :
    Triple (Trm.val v) \[] (fun r => \[r = v]) := by
  sorry
```,
  "연습문제 triple_val'": body => exercise(stars: 2, name: "triple_val'", body),
  "triple_val'": ```lean
theorem triple_val' (v : Val) (H : HProp) (Q : Val → HProp) :
    H ==> Q v →
    Triple (Trm.val v) H Q := by
  sorry
```,
  "연습문제 triple_let_val": body => exercise(stars: 4, name: "triple_let_val", body),
  "triple_let_val": [
#code-role("display")[```lean
theorem triple_let_val (x : Var) (v₁ : Val) (t₂ : Trm) (H : HProp) (Q : Val → HProp) :
    ... →
    Triple (Trm.let x v₁ t₂) H Q
```]

```lean
--  여기를 채우세요
```
],
  // 함수 정의
  "함수 정의 1": ```
---------------------------------------------------
{\[]} (Trm.fun x t₁) {fun r => \[r = Val.fun x t₁]}
```,
  "triple_fun": ```lean
theorem triple_fun (x : Var) (t₁ : Trm) (H : HProp) (Q : Val → HProp) :
    H ==> Q (Val.fun x t₁) →
    Triple (Trm.fun x t₁) H Q := by
  intro M s Hs; exact Eval.fun (M s Hs)
```,
  "triple_fix": ```lean
theorem triple_fix (f x : Var) (t₁ : Trm) (H : HProp) (Q : Val → HProp) :
    H ==> Q (Val.fix f x t₁) →
    Triple (Trm.fix f x t₁) H Q := by
  intro M s Hs; exact Eval.fix (M s Hs)
```,
  // 함수 호출
  "함수 호출 1": ```
v₁ = Val.fun x t₁     {H} (subst x v₂ t₁) {Q}
---------------------------------------------
           {H} (Trm.app v₁ v₂) {Q}
```,
  "triple_app_fun": ```lean
theorem triple_app_fun (x : Var) (v₁ v₂ : Val) (t₁ : Trm) (H : HProp) (Q : Val → HProp) :
    v₁ = Val.fun x t₁ →
    Triple (subst x v₂ t₁) H Q →
    Triple (Trm.app v₁ v₂) H Q := by
  intro E M s Hs; exact Eval.appFun E (M s Hs)
```,
  "triple_app_fix": ```lean
theorem triple_app_fix (v₁ v₂ : Val) (f x : Var) (t₁ : Trm) (H : HProp) (Q : Val → HProp) :
    v₁ = Val.fix f x t₁ →
    Triple (subst x v₂ (subst f v₁ t₁)) H Q →
    Triple (Trm.app v₁ v₂) H Q := by
  intro E M s Hs; exact Eval.appFix E (M s Hs)
```,
  // 기본 산술 연산
  // 덧셈
  "덧셈 1": [
`Prim.add n₁ n₂` 형태의 항을 생각해 봅시다. 강제 변환을 펼치면 이 항은 `Trm.app (Trm.app (Trm.val (Val.prim Prim.add)) (Trm.val (Val.int n₁))) (Trm.val (Val.int n₂))`를 줄여 쓴 것입니다. 여기서 `Val.prim`, `Trm.val`, `Val.int`는 모두 Lean이 자동으로 끼워 넣는 강제 변환입니다.
],
  "eval_add": ```lean
axiom eval_add (s : Heap) (n₁ n₂ : Int) (Q : Val → HProp) :
  Q (Val.int (n₁ + n₂)) s →
  Eval s (Prim.add (Val.int n₁) (Val.int n₂)) Q
```,
  "triple_add": ```lean
theorem triple_add (n₁ n₂ : Int) :
    Triple (Prim.add n₁ n₂)
      \[]
      (fun r => \[r = Val.int (n₁ + n₂)]) := by
  intro s Hs; apply eval_add; obtain rfl := hempty_inv _ Hs
  apply hpure_intro; rfl
```,
  "triple_add'": ```lean
theorem triple_add' (H : HProp) (Q : Val → HProp) (n₁ n₂ : Int) :
    H ==> Q (Val.int (n₁ + n₂)) →
    Triple (Prim.add n₁ n₂) H Q := by
  intro M; apply triple_conseq_frame
  · apply triple_add
  · xsimpl
  · xpull; rintro _ rfl; exact M
```,
  // 나눗셈
  "eval_div": ```lean
axiom eval_div (s : Heap) (n₁ n₂ : Int) (Q : Val → HProp) :
  n₂ ≠ 0 →
  Q (Val.int (Int.tdiv n₁ n₂)) s →
  Eval s (Prim.div (Val.int n₁) (Val.int n₂)) Q

theorem triple_div (n₁ n₂ : Int) :
    n₂ ≠ 0 →
    Triple (Prim.div n₁ n₂)
      \[]
      (fun r => \[r = Val.int (Int.tdiv n₁ n₂)]) := by
  intro Hn₂ s Hs; apply eval_div _ _ _ _ Hn₂; obtain rfl := hempty_inv _ Hs
  apply hpure_intro; rfl
```,
  // 난수 생성
  "eval_rand": ```lean
axiom eval_rand (s : Heap) (n : Int) (Q : Val → HProp) :
  n > 0 →
  (∀ n₁, 0 ≤ n₁ ∧ n₁ < n → Q n₁ s) →
  Eval s (Prim.rand (Val.int n)) Q
```,
  "연습문제 triple_rand": body => exercise(stars: 2, name: "triple_rand", body),
  "triple_rand": ```lean
theorem triple_rand (n : Int) :
    n > 0 →
    Triple (Prim.rand n)
      \[]
      (fun r => \[∃ n₁, r = Val.int n₁ ∧ 0 ≤ n₁ ∧ n₁ < n]) := by
  sorry
```,
  // 힙을 조작하는 기본 연산
  // 할당
  "triple_ref": ```lean
theorem triple_ref (v : Val) :
    Triple (Prim.ref v)
      \[]
      (fun r => \exists p, \[r = Val.loc p] \* p ~~> v) := by
  intro s₁ K; apply Eval.ref; intro p _
  obtain rfl := hempty_inv _ K; rewrite [Fmap.update_empty]
  apply hexists_intro p; rewrite [hstar_hpure_l]; refine ⟨rfl, ?_⟩
  apply hsingle_intro
```,
  "triple_ref'": ```lean
theorem triple_ref' (v : Val) :
    Triple (Prim.ref v)
      \[]
      (funloc p => p ~~> v) := by
  apply triple_ref
```,
  // 해제
  "연습문제 triple_free'": body => exercise(stars: 2, name: "triple_free'", body),
  "triple_free'": ```lean
theorem triple_free' (p : Loc) (v : Val) :
    Triple (Prim.free (Val.loc p))
      (p ~~> v)
      (fun r => \[r = Val.unit]) := by
  sorry
```,
  "triple_free": ```lean
theorem triple_free (p : Loc) (v : Val) :
    Triple (Prim.free (Val.loc p))
      (p ~~> v)
      (fun _ => \[]) := by
  apply triple_conseq _ _ _ _ _ (triple_free' p v) <;> xsimpl
```,
  // 읽기
  "triple_get": ```lean
theorem triple_get (v : Val) (p : Loc) :
    Triple (Prim.get p)
      (p ~~> v)
      (fun r => \[r = v] \* (p ~~> v)) := by
  intro s K; obtain rfl := hsingle_inv _ _ _ K; apply Eval.get
  · exact Fmap.indom_single _ _
  · rewrite [hstar_hpure_l]; refine ⟨?_, hsingle_intro _ _⟩; rw [Fmap.read_single]
```,
  // 쓰기
  "연습문제 triple_set": body => exercise(stars: 2, name: "triple_set", body),
  "triple_set": ```lean
theorem triple_set (w : Val) (p : Loc) (v : Val) :
    Triple (Prim.set (Val.loc p) v)
      (p ~~> w)
      (fun r => \[r = Val.unit] \* (p ~~> v)) := by
  sorry
```,
  // 추론 규칙을 사용한 프로그램 검증
  "추론 규칙을 사용한 프로그램 검증 1": ```lean
-- Coq의 `Export ProgramSyntax`에 해당하는 것은 필요 없습니다. 프로그램 구문은
-- `open SLF.LibSepReference`로 이미 쓸 수 있습니다.
namespace ExamplePrograms
```,
  // incr의 증명
  "incr": ```lean
def incr : Val :=
  Val.fun "p" (
    Trm.let "n" (Trm.app Prim.get (Trm.var "p")) (
    Trm.let "m" (Trm.app (Trm.app Prim.add
                             (Trm.var "n")) (Val.int 1)) (
    Trm.app (Trm.app Prim.set (Trm.var "p")) (Trm.var "m"))))
```,
  "incr'": ```lean
def incr' : Val :=
  <{ fun `p =>
       let `n = ! `p in
       let `m = `n + 1 in
       `p := `m }>
```,
  "incr_eq_incr'": ```lean
theorem incr_eq_incr' :
    incr = incr' := by
  rfl
```,
  "triple_incr": ```lean
theorem triple_incr (p : Loc) (n : Int) :
    Triple (Trm.app incr p)
      (p ~~> n)
      (fun _ => p ~~> (n + 1)) := by
```,
  "incr의 증명 1": [
증명 스크립트를 한 단계씩 실행하면 Lean 용어로 "메타 변수(metavariable)"라고 하는 자리표시자가 들어 있는 중간 증명 의무들이 표시됩니다. 메타 변수의 이름에는 `?Q₁`처럼 물음표가 앞에 붙습니다. 이런 자리표시자는 보통 `apply`가 도입합니다. 적용한 보조정리의 인자 가운데 목표와 맞대어 보아도 정해지지 않는 것이 메타 변수가 되며, 이 메타 변수는 대개 하위 목표를 풀 때 인스턴스화됩니다.
],
  "incr의 증명 2": none,
  "incr의 증명 3": ```lean
  apply triple_app_fun
```,
  "incr의 증명 4": ```lean
  · rfl
```,
  "incr의 증명 5": ```lean
  simp [subst, var_eq]
```,
  "incr의 증명 6": [
`let n = ..`에 대해 추론합니다. 이때 `!p`의 사후 조건을 나타내는 메타 변수 `?Q₁`이 도입된다는 점을 눈여겨보세요.
],
  "incr의 증명 7": ```lean
  apply triple_let
```,
  "incr의 증명 8": ```lean
  · apply triple_get
```,
  "incr의 증명 9": ```lean
  intro n'
```,
  "incr의 증명 10": ```lean
  simp [subst, var_eq]
```,
  "incr의 증명 11": ```lean
  apply triple_hpure; rintro rfl
```,
  "incr의 증명 12": [
`let m = ..`에 대해 추론합니다. 또 다른 메타 변수 `?Q₁`이 도입되는 것을 눈여겨보세요.
],
  "incr의 증명 13": ```lean
  apply triple_let
```,
  "incr의 증명 14": ```lean
  · apply triple_conseq_frame
```,
  "incr의 증명 15": ```lean
    · apply triple_add
    · xsimpl
    · xsimpl
```,
  "incr의 증명 16": ```lean
  intro m'; simp [subst, var_eq]
```,
  "incr의 증명 17": ```lean
  apply triple_hpure; rintro rfl
```,
  "incr의 증명 18": ```lean
  apply triple_conseq_frame
  · apply triple_set n
  · xsimpl
  · xsimpl
```,
  // succ_using_incr의 증명
  "succ_using_incr": ```lean
def succUsingIncr : Val :=
  <{ fun `n =>
       let `r = ref `n in
       incr `r;
       let `x = ! `r in
       free `r;
       `x }>
```,
  "triple_succ_using_incr": ```lean
theorem triple_succ_using_incr (n : Int) :
    Triple (Trm.app succUsingIncr n)
      \[]
      (fun v => \[v = Val.int (n + 1)]) := by
```,
  "연습문제 triple_succ_using_incr": body => exercise(stars: 4, name: "triple_succ_using_incr", body),
  "succ_using_incr의 증명 1": ```lean
  sorry
```,
  "succ_using_incr의 증명 2": ```lean
end ExamplePrograms
```,
  // 더 자세히
  // 의미가 같은 항에 대한 삼중쌍
  "의미가 같은 항에 대한 삼중쌍 1": ```lean
namespace ProofsSameSemantics
```,
  "eval_like": ```lean
def EvalLike (t₁ t₂ : Trm) : Prop :=
  ∀ s Q, Eval s t₁ Q → Eval s t₂ Q
```,
  "연습문제 eval_like_eta_expansion": body => exercise(stars: 1, name: "triple_eval_like", body),
  "triple_eval_like": ```lean
theorem triple_eval_like (t₁ t₂ : Trm) (H : HProp) (Q : Val → HProp) :
    EvalLike t₁ t₂ →
    Triple t₁ H Q →
    Triple t₂ H Q := by
  sorry
```,
  "eval_like_eta_reduction": ```lean
theorem eval_like_eta_reduction (t : Trm) (x : Var) :
    EvalLike t (Trm.let x t x) := by
  intro _ _ R; apply Eval.let R
  simp only [subst]; rewrite [var_eq_spec]; simp only [decide_true, ↓reduceIte]
  intro _ _ Hv; exact Eval.val Hv
```,
  "연습문제 eval_like_eta_expansion 2": body => exercise(stars: 4, name: "eval_like_eta_expansion", optional: true, body),
  "eval_like_eta_expansion": ```lean
theorem eval_like_eta_expansion (t : Trm) (x : Var) :
    EvalLike (Trm.let x t x) t := by
  sorry
```,
  "연습문제 eta_same_triples": body => exercise(stars: 2, name: "eta_same_triples", body),
  "eta_same_triples": ```lean
theorem eta_same_triples (t : Trm) (x : Var) (H : HProp) (Q : Val → HProp) :
    Triple t H Q ↔ Triple (Trm.let x t x) H Q := by
  sorry
```,
  "의미가 같은 항에 대한 삼중쌍 2": ```lean
theorem triple_app_fun (x : Var) (v₁ v₂ : Val) (t₁ : Trm) (H : HProp) (Q : Val → HProp) :
    v₁ = Val.fun x t₁ →
    Triple (subst x v₂ t₁) H Q →
    Triple (Trm.app v₁ v₂) H Q := by
  intro E M₁; refine triple_eval_like _ _ _ _ ?_ M₁
  intro _ _ R; exact Eval.appFun E R
```,
  "연습문제 triple_trm_seq_assoc": body => exercise(stars: 3, name: "triple_trm_seq_assoc", optional: true, body),
  "triple_trm_seq_assoc": ```lean
theorem triple_trm_seq_assoc (t₁ t₂ t₃ : Trm) (H : HProp) (Q : Val → HProp) :
    Triple (Trm.seq (Trm.seq t₁ t₂) t₃) H Q →
    Triple (Trm.seq t₁ (Trm.seq t₂ t₃)) H Q := by
  sorry
```,
  "의미가 같은 항에 대한 삼중쌍 3": ```lean
end ProofsSameSemantics
```,
  // let-프레임 결합 규칙
  "let-프레임 결합 규칙 1": ```lean
namespace LetFrame
```,
  "let-프레임 결합 규칙 2": ```lean
axiom triple_let (x : Var) (t₁ t₂ : Trm) (Q₁ : Val → HProp) (H : HProp) (Q : Val → HProp) :
  Triple t₁ H Q₁ →
  (∀ v₁, Triple (subst x v₁ t₂) (Q₁ v₁) Q) →
  Triple (Trm.let x t₁ t₂) H Q
```,
  "triple_let_frame": ```lean
theorem triple_let_frame (x : Var) (t₁ t₂ : Trm) (Q₁ : Val → HProp) (H H₁ H₂ : HProp)
    (Q : Val → HProp) :
    Triple t₁ H₁ Q₁ →
    H ==> H₁ \* H₂ →
    (∀ v₁, Triple (subst x v₁ t₂) (Q₁ v₁ \* H₂) Q) →
    Triple (Trm.let x t₁ t₂) H Q := by
```,
  "연습문제 triple_let_frame": body => exercise(stars: 3, name: "triple_let_frame", body),
  "let-프레임 결합 규칙 3": ```lean
  sorry
```,
  "let-프레임 결합 규칙 4": ```lean
end LetFrame
```,
  // 선택 사항
  // 순수 사전 조건을 위한 또 다른 명세 스타일
  "순수 사전 조건을 위한 또 다른 명세 스타일 1": ```lean
namespace DivSpec
```,
  "triple_div": ```lean
axiom triple_div (n₁ n₂ : Int) :
  n₂ ≠ 0 →
  Triple (Prim.div n₁ n₂)
    \[]
    (fun r => \[r = Val.int (Int.tdiv n₁ n₂)])
```,
  "triple_div'": ```lean
axiom triple_div' (n₁ n₂ : Int) :
  Triple (Prim.div n₁ n₂)
    \[n₂ ≠ 0]
    (fun r => \[r = Val.int (Int.tdiv n₁ n₂)])
```,
  "triple_div'_from_triple_div": ```lean
theorem triple_div'_from_triple_div (n₁ n₂ : Int) :
    Triple (Prim.div n₁ n₂)
      \[n₂ ≠ 0]
      (fun r => \[r = Val.int (Int.tdiv n₁ n₂)]) := by
  apply triple_hpure'; apply triple_div
```,
  "연습문제 triple_div_from_triple_div'": body => exercise(stars: 2, name: "triple_div_from_triple_div'", body),
  "triple_div_from_triple_div'": ```lean
theorem triple_div_from_triple_div' (n₁ n₂ : Int) :
    n₂ ≠ 0 →
    Triple (Prim.div n₁ n₂)
      \[]
      (fun r => \[r = Val.int (Int.tdiv n₁ n₂)]) := by
  sorry
```,
  "순수 사전 조건을 위한 또 다른 명세 스타일 2": ```lean
end DivSpec
```,
  // 결과 값을 위한 또 다른 명세 스타일
  "결과 값을 위한 또 다른 명세 스타일 1": ```lean
namespace MatchStyle
```,
  "결과 값을 위한 또 다른 명세 스타일 2": ```lean
axiom triple_ref (v : Val) :
  Triple (Prim.ref v)
    \[]
    (fun r => \exists p, \[r = Val.loc p] \* p ~~> v)
```,
  "결과 값을 위한 또 다른 명세 스타일 3": ```lean
axiom triple_ref' (v : Val) :
  Triple (Prim.ref v)
    \[]
    (fun r => match r with
              | Val.loc p => (p ~~> v)
              | _ => \[False])
```,
  "결과 값을 위한 또 다른 명세 스타일 4": ```lean
end MatchStyle
```,
  // factorec의 증명
  "factorec의 증명 1": ```lean
-- Coq의 `Export ProgramSyntax`는 필요 없고, `Import Basic.Facto`는
-- `open SLF.Basic.Facto`입니다.
namespace ExamplePrograms2

open SLF.Basic.Facto
```,
  "triple_hpure'": ```lean
axiom triple_hpure' (t : Trm) (P : Prop) (Q : Val → HProp) :
  (P → Triple t \[] Q) →
  Triple t \[P] Q
```,
  "factorec": ```lean
def factorec : Val :=
  <{ fix `f `n =>
       let `b = (`n <= 1) in
       if `b
         then 1
         else let `x = `n - 1 in
              let `y = `f `x in
              `n * `y }>
```,
  "연습문제 triple_factorec": body => exercise(stars: 4, name: "triple_factorec", body),
  "factorec의 증명 2": [
함수 `factorec`을 검증하세요. 힌트: 재귀 함수에 대해 추론하려면 `triple_app_fix`를 활용하세요. `triple_hpure`의 따름정리인 `triple_hpure'`을 사용하세요. 관련된 기본 연산의 동작에 대해 추론하려면 `triple_le`, `triple_sub`, `triple_mul`을 활용하세요. 조건문에 대해 추론하려면 `apply triple_if`에 이어 `split`을 활용하세요. 두 경우의 가정에 `C`라는 이름을 붙이려면 `next C => ...`를 쓰면 됩니다. 또는 `triple_if_case`를 사용한다면, 예를 들어 가정 `C : decide (m ≤ 1) = true`를 `m ≤ 1`로 단순화하기 위해 택틱 `simp at C`를 사용해야 합니다.
],
  "triple_factorec": ```lean
theorem triple_factorec :
    ∀ (n : Int),
    n ≥ 0 →
    Triple (factorec n)
      \[]
      (fun r => \[r = facto n]) := by
  sorry
```,
  "factorec의 증명 3": ```lean
end ExamplePrograms2
```,
  // 역사적 배경
  "역사적 배경 1": ```lean
end SLF.Rules
```,
  // 이 장보다 나중에 이 판에 들어온 장으로 가는 링크
  "링크 slf-Triples": body => link(<slf-Triples>, body),
  "링크 slf-Affine": body => link(<slf-Affine>, body),
  "링크 slf-Bib-Gordon-1989": body => link(<slf-Bib-Gordon-1989>, body),
  "링크 slf-Bib-Yu_2c_-Hamid_2c__and_Shao_2003": body => link(<slf-Bib-Yu_2c_-Hamid_2c__and_Shao_2003>, body),
  "링크 slf-Bib-Weber-2004": body => link(<slf-Bib-Weber-2004>, body),
  "링크 slf-Preface": body => link(<slf-Preface>, body),
)

#rules(..side(ids, parts, tokens: tokens))

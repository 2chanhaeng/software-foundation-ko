// Affine: 아핀 분리 논리: 이 판의 몫. 본문은 /common/slf/affine.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/slf/affine.typ": affine
#show: chapter

#let ids = (
  "Affine": <slf-Affine>,
  "첫 번째 훑어보기": <slf-Affine--1>,
  "폐기 규칙의 필요성": <slf-Affine--1-1>,
  "폐기 규칙의 진술": <slf-Affine--1-2>,
  "수거 가능한 술어의 세밀한 제어": <slf-Affine--1-3>,
  "heap_affine과 haffine의 공리화": <slf-Affine--1-3-1>,
  "heap_affine의 정의와 성질": <slf-Affine--1-3-2>,
  "아핀 탑 힙 술어: GC": <slf-Affine--1-4>,
  "아핀 탑 술어의 정의": <slf-Affine--1-4-1>,
  "아핀 탑 술어의 성질": <slf-Affine--1-4-2>,
  "heap_affine의 인스턴스화 예": <slf-Affine--1-5>,
  "완전한 아핀 논리를 위한 heap_affine의 인스턴스화": <slf-Affine--1-5-1>,
  "완전한 선형 논리를 위한 heap_affine의 인스턴스화": <slf-Affine--1-5-2>,
  "부분적 아핀 분리 논리의 정의": <slf-Affine--1-6>,
  "삼중쌍 정의의 개선": <slf-Affine--1-6-1>,
  "기존 규칙의 건전성": <slf-Affine--1-6-2>,
  "폐기 규칙의 건전성": <slf-Affine--1-6-3>,
  "결합된 구조 규칙": <slf-Affine--1-6-4>,
  "더 자세히": <slf-Affine--2>,
  "WP 스타일의 폐기 규칙": <slf-Affine--2-1>,
  "부분적 아핀 분리 논리를 위한 WP의 정의": <slf-Affine--2-1-1>,
  "증명에서 폐기 규칙 활용하기": <slf-Affine--2-1-2>,
  "아핀 분리 논리에서의 증명 예": <slf-Affine--2-1-3>,
  "mkstruct의 수정된 정의": <slf-Affine--2-2>,
  "xaffine 택틱과 GC에 대한 xsimpl의 동작": <slf-Affine--2-3>,
  "폐기 규칙 적용을 위한 택틱": <slf-Affine--2-4>,
  "선택 자료": <slf-Affine--3>,
  "양화사에 대한 haffine 분배의 다른 진술": <slf-Affine--3-1>,
  "GC-Pre 규칙에서 GC-Post 규칙 유도하기": <slf-Affine--3-2>,
  "역사적 배경": <slf-Affine--3-3>,
  "Basic": <slf-Basic>,
  "Rules": <slf-Rules>,
  "Wand": <slf-Wand>,
  "WPsem": <slf-WPsem>,
  "slf-Bib-Gu_e9_neau_2c_-Jourdan_2c__Chargu_e9_raud_2c__and_Pottier_2019": <slf-Bib-Gu_e9_neau_2c_-Jourdan_2c__Chargu_e9_raud_2c__and_Pottier_2019>,
)

#let tokens = (
  "succ_using_incr_attempt": (body: [`succUsingIncrAttempt`], batchim: false),
  "succ_using_incr": (body: [`succUsingIncr`], batchim: false),
  "\\∃": (body: [`\exists`], batchim: false),
  "∃": (body: [`\exists`], batchim: false),
  "\\∀": (body: [`\forall`], batchim: true, rieul: true),
  "(x:A),": (body: [`(x : A),`], batchim: false),
  "(h:heap)": (body: [`(h : Heap)`], batchim: true),
  "(H:hprop),": (body: [`(H : HProp),`], batchim: true),
  "⇒": (body: [`=>`], batchim: false),
  "Inhab A": (body: [`Inhabited A`], batchim: false),
  "triple": (body: [`Triple`], batchim: true, rieul: true),
  "triple_htop_post": (body: [`triple_hgc_post`], batchim: false),
  "triple_haffine_hpost": (body: [`triple_haffine_post`], batchim: false),
  "triple_haffine_hpre": (body: [`triple_haffine_pre`], batchim: false),
  "eval s t Q": (body: [`Eval s t Q`], batchim: false),
  "eval s t (Q \\*+ \\GC)": (body: [`Eval s t (Q \*+ \GC)`], batchim: false),
)

#let parts = (
  // Affine
  "Affine 1": ```lean
-- Lean에는 Coq의 `Implicit Types`가 없으므로, 아래의 바인더는 모두 타입을 적습니다.
-- Coq처럼 `SLF.Rules`는 가져오기만(`import`) 하고 열지 않습니다. 이 장이 정의하는
-- `haffine`, `hgc`, `htop`, … 은 `SLF.Affine` 네임스페이스의 이름이므로, 이 장
-- 안에서는 연 `SLF.LibSepReference`의 같은 이름을 가립니다.
namespace SLF.Affine

open SLF.TLC SLF.LibSepFmap SLF.LibSepVar SLF.LibSepReference
open scoped SLF.LibSepSimpl
```,
  // 첫 번째 훑어보기
  // 폐기 규칙의 필요성
  "폐기 규칙의 필요성 1": ```lean
namespace MotivatingExample
-- Coq의 `Export DemoPrograms`: 라이브러리의 데모 프로그램 `incr`와 그 명세를 엽니다.
open SLF.LibSepReference.DemoPrograms
```,
  "succ_using_incr": ```lean
def succUsingIncr :=
  <{ fun `n =>
       let `p = ref `n in
       incr `p;
       ! `p }>
```,
  "triple_succ_using_incr": ```lean
theorem triple_succ_using_incr (n : Int) :
    Triple (succUsingIncr n)
      \[]
      (fun r => \[r = ↑(n + 1)] \* \exists p, (p ~~> (n + 1))) := by
  xwp; xapp; intro p; xapp; xapp; xsimpl
  · rfl
```,
  "triple_succ_using_incr'": [
#code-role("error", expect: "unsolved goals")[```lean
theorem triple_succ_using_incr' (n : Int) :
    Triple (succUsingIncr n)
      \[]
      (fun r => \[r = ↑(n + 1)]) := by
  xwp; xapp; intro p; xapp; xapp; xsimpl
  · rfl -- 여기서 막힘
```]

#output(severity: "error", ```
unsolved goals
n : Int
p : Loc
⊢ p ~~> ↑(n + 1) ==> \[]
```)
],
  "폐기 규칙의 필요성 2": ```lean
end MotivatingExample
```,
  // 폐기 규칙의 진술
  "triple_hany_post": ```lean
section
-- 이 규칙은 지금의 (선형) `Triple`에 대해서는 성립하지 않으므로, 공리가 아니라
-- 절(section)의 변수로 가정합니다.
variable (triple_hany_post : ∀ (t : Trm) (H H' : HProp) (Q : Val → HProp),
  Triple t H (Q \*+ H') →
  Triple t H Q)
```,
  "폐기 규칙의 진술 1": [
`triple_hany_post` 규칙을 사용하면, 남은 사후 조건을 언급하는 명세로부터 동기 예제에 대해 원하는 명세를 유도할 수 있음을 보여 봅시다. 이 규칙은 지금까지 써 온 (선형) `Triple`에 대해서는 성립하지 않으므로, 위에서는 공리로 선언하지 않고 절(`section`)의 변수(`variable`)로 가정했습니다. 아래 정리는 `include triple_hany_post in`으로 이 가정을 받아들이므로, 이 가정이 정리의 전제로 붙습니다. 이 장의 나머지에서도, 지금의 정의에 대해 성립한다고 보장할 수 없는 규칙이나 서로 모순되는 가정은 이렇게 변수로 둡니다.
],
  "폐기 규칙의 진술 2": ```lean
namespace MotivatingExampleSolved
open MotivatingExample

include triple_hany_post in
theorem triple_succ_using_incr' (n : Int) :
    Triple (succUsingIncr n)
      \[]
      (fun r => \[r = ↑(n + 1)]) := by
  apply triple_hany_post; apply triple_succ_using_incr

end MotivatingExampleSolved
end
```,
  "triple_hany_pre": ```lean
section
variable (triple_hany_pre : ∀ (t : Trm) (H H' : HProp) (Q : Val → HProp),
  Triple t H Q →
  Triple t (H \* H') Q)
end
```,
  // 수거 가능한 술어의 세밀한 제어
  // heap_affine과 haffine의 공리화
  "haffine": ```lean
namespace Preview

axiom haffine : HProp → Prop

axiom triple_haffine_post (t : Trm) (H H' : HProp) (Q : Val → HProp) :
  haffine H' →
  Triple t H (Q \*+ H') →
  Triple t H Q

axiom triple_haffine_pre (t : Trm) (H H' : HProp) (Q : Val → HProp) :
  haffine H' →
  Triple t H Q →
  Triple t (H \* H') Q

end Preview
```,
  "heap_affine": ```lean
axiom heap_affine : Heap → Prop
```,
  "heap_affine_empty": ```lean
axiom heap_affine_empty :
  heap_affine Fmap.empty

axiom heap_affine_union (h₁ h₂ : Heap) :
  heap_affine h₁ →
  heap_affine h₂ →
  Fmap.Disjoint h₁ h₂ →
  heap_affine (Fmap.union h₁ h₂)
```,
  // heap_affine의 정의와 성질
  "heap_affine의 정의와 성질 1": ```lean
def haffine (H : HProp) : Prop :=
  ∀ h, H h → heap_affine h
```,
  "haffine_hempty": ```lean
theorem haffine_hempty :
    haffine \[] := by
  intro h K; have E := hempty_inv _ K; subst E; apply heap_affine_empty

theorem haffine_hpure (P : Prop) :
    haffine \[P] := by
  intro h K; obtain ⟨HP, M⟩ := hpure_inv _ _ K
  subst M; apply heap_affine_empty

theorem haffine_hstar (H₁ H₂ : HProp) :
    haffine H₁ →
    haffine H₂ →
    haffine (H₁ \* H₂) := by
  intro M₁ M₂ h K; obtain ⟨h₁, h₂, K₁, K₂, D, U⟩ := hstar_inv _ _ _ K
  subst U; exact heap_affine_union _ _ (M₁ _ K₁) (M₂ _ K₂) D

theorem haffine_hexists {A : Type} (J : A → HProp) :
    (∀ x, haffine (J x)) →
    haffine (\exists x, (J x)) := by
  intro F₁ h K; obtain ⟨x, Hx⟩ := hexists_inv _ _ K; exact F₁ x h Hx

theorem haffine_hforall' {A : Type} (J : A → HProp) :
    (∃ x, haffine (J x)) →
    haffine (\forall x, (J x)) := by
  intro ⟨x, Hx⟩ h M; have N := hforall_inv _ _ M; exact Hx h (N x)
```,
  "haffine_hforall": ```lean
theorem haffine_hforall {A : Type} [Inhabited A] (J : A → HProp) :
    (∀ x, haffine (J x)) →
    haffine (\forall x, (J x)) := by
  intro M; apply haffine_hforall'; refine ⟨default, ?_⟩; apply M
```,
  "haffine_hstar_hpure_l": ```lean
theorem haffine_hstar_hpure_l (P : Prop) (H : HProp) :
    (P → haffine H) →
    haffine (\[P] \* H) := by
  intro M h K; rw [hstar_hpure_l] at K; exact M K.1 h K.2
```,
  // 아핀 탑 힙 술어: GC
  // 아핀 탑 술어의 정의
  "hgc": ```lean
def hgc : HProp :=
  \exists H, \[haffine H] \* H

-- Coq의 `Declare Scope`와 `Open Scope`: 이 장의 표기법 `\GC`를 `scoped`로 선언합니다.
-- 연 `SLF.LibSepReference`도 (라이브러리의 `hgc`에 대해) `\GC`를 선언하므로,
-- 우선순위를 높여 이 장 안에서는 이 장의 `hgc`를 뜻하게 합니다.
scoped notation (priority := high) "\\GC" => hgc
```,
  "연습문제 triple_frame": body => exercise(stars: 2, name: "hgc_intro", body),
  "hgc_intro": ```lean
theorem hgc_intro (h : Heap) :
    heap_affine h →
    \GC h := by
  sorry
```,
  "연습문제 hgc_inv": body => exercise(stars: 2, name: "hgc_inv", optional: true, body),
  "hgc_inv": ```lean
theorem hgc_inv (h : Heap) :
    \GC h →
    heap_affine h := by
  sorry
```,
  "hgc_eq_heap_affine": ```lean
theorem hgc_eq_heap_affine :
    hgc = heap_affine := by
  apply himpl_antisym
  · intro h M; exact hgc_inv _ M
  · intro h M; exact hgc_intro _ M
```,
  // 아핀 탑 술어의 성질
  "hstar_hgc_hgc": ```lean
theorem hstar_hgc_hgc :
    (\GC \* \GC) = \GC := by
  unfold hgc; apply himpl_antisym
  · xpull; intro H₁ K₁ H₂ K₂; xsimpl (H₁ \* H₂); exact haffine_hstar _ _ K₁ K₂
  · xpull; intro H K; xsimpl H \[]
    · exact K
    · apply haffine_hempty
```,
  "haffine_hgc": ```lean
theorem haffine_hgc :
    haffine \GC := by
  apply haffine_hexists; intro H; apply haffine_hstar_hpure_l; exact id
```,
  "himpl_hgc_r": ```lean
theorem himpl_hgc_r (H : HProp) :
    haffine H →
    H ==> \GC := by
  intro M h K; apply hgc_intro; exact M h K
```,
  "hempty_himpl_hgc": ```lean
theorem hempty_himpl_hgc :
    \[] ==> \GC := by
  apply himpl_hgc_r; apply haffine_hempty
```,
  "연습문제 himpl_hgc_absorb": body => exercise(stars: 3, name: "himpl_hgc_absorb_r", body),
  "himpl_hgc_absorb_r": ```lean
theorem himpl_hgc_absorb_r (H : HProp) :
    haffine H →
    \GC \* H ==> \GC := by
  sorry
```,
  "triple_hgc_post": ```lean
section
variable (triple_hgc_post : ∀ (t : Trm) (H : HProp) (Q : Val → HProp),
  Triple t H (Q \*+ \GC) →
  Triple t H Q)
end
```,
  // heap_affine의 인스턴스화 예
  // 완전한 아핀 논리를 위한 heap_affine의 인스턴스화
  "완전한 아핀 논리를 위한 heap_affine의 인스턴스화 1": ```lean
namespace FullyAffineLogic
```,
  "완전한 아핀 논리를 위한 heap_affine의 인스턴스화 2": [
완전한 아핀 논리를 구성하려면, 모든 힙에 대해 성립하도록 `heap_affine`을 정의합니다. `heap_affine`은 이미 추상적인 술어로 선언했으므로, 그 정의는 등식 `heap_affine_def`로 가정합니다. 뒤에서 보일 완전한 선형 논리는 이와 모순되는 정의를 가정하므로, 이 가정은 공리가 아니라 네임스페이스 `FullyAffineLogic`의 변수로 둡니다. 이 가정을 쓰는 정리는 저마다 `include heap_affine_def in`으로 그것을 받아들이고, 다른 증명에서 그 정리를 쓸 때는 `haffine_equiv heap_affine_def`처럼 가정을 인자로 넘깁니다.
],
  "heap_affine_def": ```lean
variable (heap_affine_def : ∀ (h : Heap), heap_affine h = True)
```,
  "heap_affine_union": ```lean
include heap_affine_def in
theorem heap_affine_empty :
    heap_affine Fmap.empty := by
  rw [heap_affine_def]; trivial

include heap_affine_def in
theorem heap_affine_union (h₁ h₂ : Heap) :
    heap_affine h₁ →
    heap_affine h₂ →
    Fmap.Disjoint h₁ h₂ →
    heap_affine (Fmap.union h₁ h₂) := by
  intros; rw [heap_affine_def]; trivial
```,
  "haffine_equiv": ```lean
include heap_affine_def in
theorem haffine_equiv (H : HProp) :
    (haffine H) ↔ True := by
  constructor
  · intro _; trivial
  · intro _; unfold haffine; intros; rw [heap_affine_def]; trivial
```,
  "htop": ```lean
def htop : HProp :=
  \exists H, H

include heap_affine_def in
theorem hgc_eq_htop : hgc = htop := by
  unfold hgc htop; apply himpl_antisym
  · xsimpl
  · xsimpl; intros; rw [haffine_equiv heap_affine_def]; trivial

end FullyAffineLogic
```,
  // 완전한 선형 논리를 위한 heap_affine의 인스턴스화
  "완전한 선형 논리를 위한 heap_affine의 인스턴스화 1": ```lean
namespace FullyLinearLogic
```,
  "완전한 선형 논리를 위한 heap_affine의 인스턴스화 2": [
완전한 선형 논리를 구성하려면, 빈 힙에 대해서만 성립하도록 `heap_affine`을 정의합니다. 이번에도 그 정의는 네임스페이스 `FullyLinearLogic`의 변수로 가정합니다.
],
  "완전한 선형 논리를 위한 heap_affine의 인스턴스화 3": ```lean
variable (heap_affine_def : ∀ (h : Heap), heap_affine h = (h = Fmap.empty))
```,
  "완전한 선형 논리를 위한 heap_affine의 인스턴스화 4": ```lean
include heap_affine_def in
theorem heap_affine_empty :
    heap_affine Fmap.empty := by
  rw [heap_affine_def]

include heap_affine_def in
theorem heap_affine_union (h₁ h₂ : Heap) :
    heap_affine h₁ →
    heap_affine h₂ →
    Fmap.Disjoint h₁ h₂ →
    heap_affine (Fmap.union h₁ h₂) := by
  intro K₁ K₂ D; rw [heap_affine_def] at *
  subst K₁ K₂; rw [Fmap.union_empty_r]
```,
  "완전한 선형 논리를 위한 heap_affine의 인스턴스화 5": ```lean
include heap_affine_def in
theorem haffine_equiv (H : HProp) :
    haffine H ↔ (H ==> \[]) := by
  unfold haffine; constructor
  · intro M h K; replace M := M h K; rw [heap_affine_def] at M
    subst M; apply hempty_intro
  · intro M h K; replace M := M h K; rw [heap_affine_def]
    exact hempty_inv _ M
```,
  "hgc_eq_hempty": ```lean
include heap_affine_def in
theorem hgc_eq_hempty : hgc = hempty := by
  unfold hgc; apply himpl_antisym
  · xpull; intro H N; rw [haffine_equiv heap_affine_def] at N; exact N
  · xsimpl \[]; apply haffine_hempty

end FullyLinearLogic
```,
  // 부분적 아핀 분리 논리의 정의
  // 삼중쌍 정의의 개선
  "삼중쌍 정의의 개선 1": ```lean
namespace NewTriples
```,
  "triple": code-role("recall")[```lean
def Triple (t : Trm) (H : HProp) (Q : Val → HProp) : Prop :=
  ∀ s, H s → Eval s t Q
```],
  "삼중쌍 정의의 개선 2": ```lean
def Triple (t : Trm) (H : HProp) (Q : Val → HProp) : Prop :=
  ∀ s, H s → Eval s t (Q \*+ \GC)
```,
  // 기존 규칙의 건전성
  "기존 규칙의 건전성 1": [
`Triple`의 정의에 `\GC`가 추가된 것을 반영하도록 분리 논리 규칙들의 건전성 증명을 갱신해 봅시다. 모든 규칙은 이전과 거의 같은 증명 스크립트로 증명되며, 다만 `xsimpl`이 함축의 양쪽에 나타나는 `\GC`를 상쇄하기 위해 추가 작업을 할 수도 있습니다. 여기서 `\GC`는 이 장에서 정의한 `hgc`이므로, `xsimpl`에게는 다른 힙 술어와 마찬가지로 하나의 원자일 뿐입니다.
],
  "triple_conseq": ```lean
theorem triple_conseq (t : Trm) (H' : HProp) (Q' : Val → HProp) (H : HProp)
    (Q : Val → HProp) :
    Triple t H' Q' →
    H ==> H' →
    Q' ===> Q →
    Triple t H Q := by
  unfold Triple; intro M MH MQ s HF
  apply eval_conseq _ _ _ _ (M s (MH s HF)); xsimpl; exact MQ

theorem triple_frame (t : Trm) (H : HProp) (Q : Val → HProp) (H' : HProp) :
    Triple t H Q →
    Triple t (H \* H') (Q \*+ H') := by
  intro M h HF; obtain ⟨h₁, h₂, M₁, M₂, MD, MU⟩ := hstar_inv _ _ _ HF
  subst MU; replace M := M _ M₁; apply eval_conseq
  · exact eval_frame _ _ _ _ M MD
  · xsimpl; intro h' E; subst E; exact M₂

theorem triple_hpure (t : Trm) (P : Prop) (H : HProp) (Q : Val → HProp) :
    (P → Triple t H Q) →
    Triple t (\[P] \* H) Q := by
  intro M h K; obtain ⟨h₁, h₂, M₁, M₂, D, U⟩ := hstar_inv _ _ _ K
  obtain ⟨HP, E⟩ := hpure_inv _ _ M₁
  subst E U; rw [Fmap.union_empty_l]; exact M HP _ M₂

theorem triple_hexists (t : Trm) {A : Type} (J : A → HProp) (Q : Val → HProp) :
    (∀ (x : A), Triple t (J x) Q) →
    Triple t (hexists J) Q := by
  intro M h K; obtain ⟨x, K⟩ := hexists_inv _ _ K; exact M x h K
```,
  "triple_seq": ```lean
theorem triple_seq (t₁ t₂ : Trm) (H : HProp) (Q : Val → HProp) (H₁ : HProp) :
    Triple t₁ H (fun _ => H₁) →
    Triple t₂ H₁ Q →
    Triple (Trm.seq t₁ t₂) H Q := by
```,
  "기존 규칙의 건전성 2": ```lean
  unfold Triple; intro M₁ M₂ s Hs; apply Eval.seq
  · exact M₁ _ Hs
  · intro v₁ s₂ Hs₂; obtain ⟨h₁, h₂, N₁, N₂, D, E⟩ := hstar_inv _ _ _ Hs₂; subst E
    apply eval_conseq
    · exact eval_frame _ _ _ _ (M₂ _ N₁) D
```,
  "기존 규칙의 건전성 3": ```lean
    have R : (· = h₂) ==> \GC := by
      intro _ E; subst E; exact N₂
    xchange R
    xchange hstar_hgc_hgc; xsimpl
```,
  // 폐기 규칙의 건전성
  "연습문제 triple_hgc_post": body => exercise(stars: 3, name: "triple_hgc_post", body),
  "폐기 규칙의 건전성 1": ```lean
theorem triple_hgc_post (t : Trm) (H : HProp) (Q : Val → HProp) :
    Triple t H (Q \*+ \GC) →
    Triple t H Q := by
  sorry
```,
  "연습문제 triple_haffine_post": body => exercise(stars: 1, name: "triple_haffine_post", body),
  "triple_haffine_post": ```lean
theorem triple_haffine_post (t : Trm) (H H' : HProp) (Q : Val → HProp) :
    haffine H' →
    Triple t H (Q \*+ H') →
    Triple t H Q := by
  sorry
```,
  "연습문제 triple_hgc_post_from_triple_haffine_post": body => exercise(stars: 1, name: "triple_hgc_post_from_triple_haffine_post", optional: true, body),
  "triple_hgc_post_from_triple_haffine_post": ```lean
theorem triple_hgc_post_from_triple_haffine_post (t : Trm) (H : HProp) (Q : Val → HProp) :
    Triple t H (Q \*+ \GC) →
    Triple t H Q := by
  sorry
```,
  "연습문제 triple_haffine_pre": body => exercise(stars: 1, name: "triple_haffine_pre", optional: true, body),
  "triple_haffine_pre": ```lean
theorem triple_haffine_pre (t : Trm) (H H' : HProp) (Q : Val → HProp) :
    haffine H' →
    Triple t H Q →
    Triple t (H \* H') Q := by
  sorry
```,
  // 결합된 구조 규칙
  "연습문제 triple_conseq_frame_hgc": body => exercise(stars: 2, name: "triple_conseq_frame_hgc", optional: true, body),
  "triple_conseq_frame_hgc": ```lean
theorem triple_conseq_frame_hgc (H₂ H₁ : HProp) (Q₁ : Val → HProp) (t : Trm) (H : HProp)
    (Q : Val → HProp) :
    Triple t H₁ Q₁ →
    H ==> H₁ \* H₂ →
    Q₁ \*+ H₂ ===> Q \*+ \GC →
    Triple t H Q := by
  sorry
```,
  "연습문제 triple_ramified_frame_hgc": body => exercise(stars: 1, name: "triple_ramified_frame_hgc", optional: true, body),
  "triple_ramified_frame_hgc": ```lean
theorem triple_ramified_frame_hgc (H₁ : HProp) (Q₁ : Val → HProp) (t : Trm) (H : HProp)
    (Q : Val → HProp) :
    Triple t H₁ Q₁ →
    H ==> H₁ \* (Q₁ \--* (Q \*+ \GC)) →
    Triple t H Q := by
  sorry
```,
  // 더 자세히
  // WP 스타일의 폐기 규칙
  // 부분적 아핀 분리 논리를 위한 WP의 정의
  "wp": ```lean
def wp (t : Trm) (Q : Val → HProp) : HProp :=
  fun s => Eval s t (Q \*+ \GC)
```,
  "wp_equiv": ```lean
theorem wp_equiv (t : Trm) (H : HProp) (Q : Val → HProp) :
    (H ==> wp t Q) ↔ (Triple t H Q) := by
  constructor <;> intro M s Hs <;> exact M s Hs
```,
  "wp_conseq": ```lean
theorem wp_conseq (t : Trm) (Q₁ Q₂ : Val → HProp) :
    Q₁ ===> Q₂ →
    wp t Q₁ ==> wp t Q₂ := by
  unfold wp; intro M s Hs; apply eval_conseq _ _ _ _ Hs; xsimpl; exact M

theorem wp_frame (t : Trm) (H : HProp) (Q : Val → HProp) :
    (wp t Q) \* H ==> wp t (Q \*+ H) := by
  unfold wp; intro h HF
  obtain ⟨h₁, h₂, M₁, M₂, MD, MU⟩ := hstar_inv _ _ _ HF
  subst MU; apply eval_conseq
  · exact eval_frame _ _ _ _ M₁ MD
  · xsimpl; intro h' E; subst E; exact M₂
```,
  "연습문제 wp_hgc_post": body => exercise(stars: 1, name: "wp_hgc_post", optional: true, body),
  "wp_hgc_post": ```lean
theorem wp_hgc_post (t : Trm) (Q : Val → HProp) :
    wp t (Q \*+ \GC) ==> wp t Q := by
  sorry
```,
  "연습문제 wp_haffine_pre": body => exercise(stars: 3, name: "wp_haffine_pre", optional: true, body),
  "wp_haffine_pre": ```lean
theorem wp_haffine_pre (t : Trm) (H : HProp) (Q : Val → HProp) :
    haffine H →
    (wp t Q) \* H ==> wp t Q := by
  sorry
```,
  "연습문제 wp_haffine_pre 2": body => exercise(stars: 3, name: "wp_ramified", optional: true, body),
  "wp_ramified": ```lean
theorem wp_ramified (Q₁ Q₂ : Val → HProp) (t : Trm) :
    (wp t Q₁) \* (Q₁ \--* (Q₂ \*+ \GC)) ==> (wp t Q₂) := by
  sorry
```,
  // 증명에서 폐기 규칙 활용하기
  "xwp_lemma": ```lean
-- 라이브러리의 `xwp_lemma_fun`과 같은 진술을, 새 `Triple`에 대한 공리로 둡니다.
axiom xwp_lemma (v₁ v₂ : Val) (x : Var) (t₁ : Trm) (H : HProp) (Q : Val → HProp) :
  v₁ = Val.fun x t₁ →
  H ==> wpgen ((x, v₂) :: []) t₁ Q →
  Triple (Trm.app v₁ v₂) H Q
```,
  "xwp_lemma'": ```lean
theorem xwp_lemma' (v₁ v₂ : Val) (x : Var) (t₁ : Trm) (H : HProp) (Q : Val → HProp) :
    v₁ = Val.fun x t₁ →
    H ==> wpgen ((x, v₂) :: []) t₁ (Q \*+ \GC) →
    Triple (Trm.app v₁ v₂) H Q := by
  intro E M; apply triple_hgc_post; exact xwp_lemma _ _ _ _ _ _ E M
```,
  "증명에서 폐기 규칙 활용하기 1": ```lean
-- Coq의 `Tactic Notation "xwp"`: 라이브러리의 택틱 `xwp`에 규칙을 더합니다. 나중에
-- 더한 규칙이 먼저 시도되므로, `NewTriples` 안에서 `xwp`는 `xwp_lemma'`을 적용하고
-- `xwp_simpl`(Coq의 `simpl; unfold wpgen_var; simpl`)로 `wpgen`을 계산합니다.
scoped macro_rules
  | `(tactic| xwp) =>
    `(tactic| (intros; refine xwp_lemma' _ _ _ _ _ _ rfl ?_; xwp_simpl))
```,
  // 아핀 분리 논리에서의 증명 예
  "아핀 분리 논리에서의 증명 예 1": ```lean
namespace MotivatingExampleWithUpdatedXwp
open MotivatingExample
```,
  "아핀 분리 논리에서의 증명 예 2": [
완전한 아핀 논리를 가정합니다. 이 가정은 `heap_affine`이 모든 힙에 대해 성립한다고 못 박으므로, 공리로 두지 않고 네임스페이스 `MotivatingExampleWithUpdatedXwp`의 변수로 둡니다.
],
  "haffine_hany": ```lean
variable (haffine_hany : ∀ (H : HProp), haffine H)
```,
  "아핀 분리 논리에서의 증명 예 3": ```lean
include haffine_hany in
theorem triple_succ_using_incr (n : Int) :
    Triple (succUsingIncr n)
      \[]
      (fun r => \[r = ↑(n + 1)]) := by
  xwp; xapp; intro r; xapp; xapp; xsimpl
  · rfl
  -- 남은 참조를 \GC 술어에 흡수시키는 일만 남았습니다
  apply himpl_hgc_r; apply haffine_hany
```,
  "아핀 분리 논리에서의 증명 예 4": ```lean
end MotivatingExampleWithUpdatedXwp
```,
  // mkstruct의 수정된 정의
  "mkstruct": code-role("recall")[```lean
def mkstruct (F : Formula) : Formula :=
  fun Q => \exists Q', (F Q') \* (Q' \--* Q)
```],
  "mkstruct의 수정된 정의 1": ```lean
def mkstruct (F : Formula) : Formula :=
  fun Q => \exists Q', F Q' \* (Q' \--* (Q \*+ \GC))
```,
  "mkstruct_hgc": ```lean
theorem mkstruct_hgc (Q : Val → HProp) (F : Formula) :
    mkstruct F (Q \*+ \GC) ==> mkstruct F Q := by
  unfold mkstruct; rw (occs := .pos [3]) [← hstar_hgc_hgc]; xsimpl
```,
  "mkstruct_erase": ```lean
theorem mkstruct_erase (F : Formula) (Q : Val → HProp) :
    F Q ==> mkstruct F Q := by
  unfold mkstruct; xsimpl Q; apply himpl_hgc_r; apply haffine_hempty

theorem mkstruct_conseq (F : Formula) (Q₁ Q₂ : Val → HProp) :
    Q₁ ===> Q₂ →
    mkstruct F Q₁ ==> mkstruct F Q₂ := by
  intro WQ; unfold mkstruct; xpull; intro Q'; xsimpl Q'; xchange WQ

theorem mkstruct_frame (F : Formula) (H : HProp) (Q : Val → HProp) :
    (mkstruct F Q) \* H ==> mkstruct F (Q \*+ H) := by
  unfold mkstruct; xpull; intro Q'; xsimpl Q'

theorem mkstruct_monotone (F₁ F₂ : Formula) (Q : Val → HProp) :
    (∀ Q, F₁ Q ==> F₂ Q) →
    mkstruct F₁ Q ==> mkstruct F₂ Q := by
  intro WF; unfold mkstruct; xpull; intro Q'; xchange WF; xsimpl Q'
```,
  "연습문제 mkstruct_haffine_post": body => exercise(stars: 2, name: "mkstruct_haffine_post", optional: true, body),
  "mkstruct_haffine_post": ```lean
theorem mkstruct_haffine_post (H : HProp) (Q : Val → HProp) (F : Formula) :
    haffine H →
    mkstruct F (Q \*+ H) ==> mkstruct F Q := by
  sorry
```,
  "연습문제 mkstruct_haffine_pre": body => exercise(stars: 2, name: "mkstruct_haffine_pre", optional: true, body),
  "mkstruct_haffine_pre": ```lean
theorem mkstruct_haffine_pre (H : HProp) (Q : Val → HProp) (F : Formula) :
    haffine H →
    (mkstruct F Q) \* H ==> mkstruct F Q := by
  sorry
```,
  "mkstruct의 수정된 정의 2": ```lean
end NewTriples
```,
  // xaffine 택틱과 GC에 대한 xsimpl의 동작
  "xaffine 택틱과 GC에 대한 xsimpl의 동작 1": ```lean
namespace Xaffine
```,
  "xaffine 택틱과 GC에 대한 xsimpl의 동작 2": [
`xaffine` 택틱은 `haffine H` 형태의 목표에 적용됩니다. 이 택틱은 `haffine`에 연관된 모든 분배 규칙을 사용해 목표를 단순화하고, 마지막에는 `solve_by_elim`으로 문맥의 가정을 써서 남은 목표를 닫아 봅니다. Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로 Coq 판처럼 `eauto with haffine`으로 힌트를 끌어올 수는 없습니다. 다만 이 장에서는 `macro_rules`를 이용해 어느 정도 대체합니다. 현재 쓰고 있는 분리 논리 설정에서 `haffine`의 정의에 특화된 지식은 `xaffine`에 `macro_rules`로 규칙을 더하여 활용할 수 있습니다. 실제로 `SLF.LibSepReference`는 자기의 `haffine`이 모든 힙 술어에 대해 성립한다는 보조정리 `haffine_hany`를 쓰는 규칙을 더해 두었고, 이 장의 `xaffine`도 그렇게 더한 규칙입니다.
],
  "xaffine_demo": [
```lean
-- Coq의 `Create HintDb haffine`과 `eauto with haffine`: Lean에서 힌트
-- 데이터베이스에 해당하는 레이블 속성은 그것을 선언한 파일 안에서는 쓸 수 없으므로,
-- 마지막 단계는 `solve_by_elim`으로 문맥의 가정을 써서 목표를 닫아 봅니다.
-- `xaffine`은 `SLF.LibSepSimpl`의 구문이고, `scoped macro_rules`로 이 장의 규칙을
-- 더합니다(Coq의 `Tactic Notation`). 이 규칙은 `Xaffine`을 여는 곳에서 쓰입니다.
scoped macro_rules
  | `(tactic| xaffine) =>
    `(tactic| repeat' (first
        | apply haffine_hempty
        | apply haffine_hpure
        | apply haffine_hstar
        | (apply haffine_hexists; intro)
        | (apply haffine_hforall; intro)
        | apply haffine_hgc
        | solve_by_elim))
```

#code-role("error", expect: "unsolved goals")[```lean
theorem xaffine_demo (H₁ H₂ H₃ : HProp) :
    haffine H₁ →
    haffine H₃ →
    haffine (H₁ \* H₂ \* H₃) := by
  intro K₁ KJ; xaffine -- haffine H₂ 가 남음
```]

#output(severity: "error", ```
unsolved goals
case a.a
H₁ H₂ H₃ : HProp
K₁ : haffine H₁
KJ : haffine H₃
⊢ haffine H₂
```)

```lean
end Xaffine

namespace XsimplExtended
-- Coq의 `Import LibSepReference` 대신, `xsimpl`이 이 장의 `hgc`와 `haffine`을 쓰게
-- 하는 인스턴스를 선언합니다. 라이브러리의 인스턴스와 같되, `hgc`, `haffine`과 그
-- 성질 셋(`haffine_hempty`, `himpl_hgc_r`, `hstar_hgc_hgc`)만 이 장의 것입니다.
open Xaffine

scoped instance (priority := high) : SLF.LibSepSimpl.XsimplParams HProp where
  himpl := himpl
  hempty := hempty
  hstar := hstar
  hpure := hpure
  htop := htop
  hgc := hgc
  hwand := hwand
  qwand := qwand
  hexists := @hexists.{1}
  hforall := @hforall.{1}
  haffine := haffine
  himpl_refl := himpl_refl
  himpl_trans := himpl_trans
  himpl_antisym := himpl_antisym
  hstar_hempty_l := hstar_hempty_l
  hstar_hempty_r := hstar_hempty_r
  hstar_comm := hstar_comm
  hstar_assoc := hstar_assoc
  himpl_frame_lr := himpl_frame_lr
  himpl_hstar_trans_l := himpl_hstar_trans_l
  himpl_hempty_hpure := himpl_hempty_hpure
  himpl_hstar_hpure_l := himpl_hstar_hpure_l
  himpl_hexists_l := fun _ => himpl_hexists_l
  himpl_hexists_r := fun _ => himpl_hexists_r
  hstar_hexists := fun _ => hstar_hexists
  himpl_hforall_r := fun _ => himpl_hforall_r
  hstar_hforall := fun H _ => hstar_hforall H
  hwand_equiv := hwand_equiv
  hwand_curry_eq := hwand_curry_eq
  hwand_hempty_l := hwand_hempty_l
  qwand_equiv := fun H _ => qwand_equiv H
  hwand_cancel := hwand_cancel
  qwand_specialize := fun _ => qwand_specialize
  himpl_htop_r := himpl_htop_r
  hstar_htop_htop := hstar_htop_htop
  haffine_hempty := haffine_hempty
  himpl_hgc_r := himpl_hgc_r
  hstar_hgc_hgc := hstar_hgc_hgc
```
],
  "xaffine 택틱과 GC에 대한 xsimpl의 동작 3": [
`xsimpl` 택틱은 보조정리 `himpl_hgc_r`를 사용해 `H ==> \GC` 형태의 목표를 `haffine H`로 단순화하는 기능을 갖추고 있습니다. 이때 `xsimpl`이 쓰는 `\GC`와 `haffine`은 `XsimplParams` 인스턴스가 정합니다. 라이브러리의 인스턴스는 라이브러리의 `hgc`와 `haffine`을 쓰는데, 라이브러리의 `haffine`은 모든 힙 술어에 대해 성립하므로 그 `xaffine`이 이런 목표를 모두 닫아 버립니다. 그래서 위에서는 이 장의 `hgc`와 `haffine`을 쓰는 인스턴스를 `scoped`로 선언하여, `XsimplExtended`를 여는 곳에서는 `xsimpl`이 이 장의 `\GC`를 다루게 했습니다. 예를 들어 `xsimpl`은 목표 `H₁ \* H₂ ==> H₂ \* \GC`를 `haffine H₁` 하나로 단순화할 수 있습니다.
],
  "xsimpl_xgc_demo": [
#code-role("error", expect: "unsolved goals")[```lean
theorem xsimpl_xgc_demo (H₁ H₂ : HProp) :
    H₁ \* H₂ ==> H₂ \* \GC := by
  xsimpl -- haffine H₁ 이 남음
```]

#output(severity: "error", ```
unsolved goals
case a
H₁ H₂ : HProp
⊢ haffine H₁
```)
],
  "xsimpl_xaffine_demo": ```lean
theorem xsimpl_xaffine_demo (H₁ H₂ : HProp) :
    haffine H₁ →
    H₁ \* H₂ ==> H₂ \* \GC := by
  intro K₁; xsimpl

end XsimplExtended
```,
  // 폐기 규칙 적용을 위한 택틱
  "폐기 규칙 적용을 위한 택틱 1": ```lean
-- Coq의 `Module XGC. Import LibSepReference.`: 라이브러리의 `mkstruct`에는 `\GC`가
-- 없어 아래의 성질이 성립하지 않으므로, 이 절은 `NewTriples` 안에 두어 그 `mkstruct`를
-- 씁니다. `xsimpl`과 `xaffine`은 위의 두 절에서 확장한 것을 씁니다.
namespace NewTriples.XGC
open Xaffine XsimplExtended
```,
  "폐기 규칙 적용을 위한 택틱 2": [
이 절에서는 폐기 택틱 `xgc`, `xgc_keep`, `xgc_post`를 소개합니다. 이 택틱들의 구현은 아래에 다시 적은 `mkstruct`의 폐기 성질을 활용합니다. 라이브러리의 `mkstruct`에는 `\GC`가 없어 이 성질이 성립하지 않으므로, 이 절은 `NewTriples` 안에 두어 앞에서 정의한 `mkstruct`와 그 성질 `mkstruct_hgc`를 씁니다. 아래 블록은 그 진술을 다시 적고, 그것이 `NewTriples.mkstruct_hgc`의 진술과 같은지 검사합니다.
],
  "폐기 규칙 적용을 위한 택틱 3": code-role("recall-statement")[```lean
mkstruct_hgc : ∀ (Q : Val → HProp) (F : Formula),
  mkstruct F (Q \*+ \GC) ==> mkstruct F Q
```],
  "xgc_lemma": [
```lean
theorem xgc_lemma (H₁ H₂ H : HProp) (F : Formula) (Q : Val → HProp) :
    H ==> H₁ \* H₂ →
    haffine H₁ →
    H₂ ==> mkstruct F Q →
    H ==> mkstruct F Q := by
  intro WH K M; xchange WH; xchange M
  refine himpl_trans _ _ _ (mkstruct_frame _ _ _) ?_
  refine himpl_trans_r _ _ _ (mkstruct_hgc _ _) ?_
  apply mkstruct_conseq; xsimpl

open Lean Elab Tactic in
/-- 보조정리 `lem`을 적용하고, 새 목표 가운데 첫째에 `xsimpl`을, 둘째에 `xaffine`을
    적용합니다(Coq의 `eapply lem; [ xsimpl | xaffine | ]`). -/
def xgcApply (lem : Term) : TacticM Unit := do
  let gs ← (← getMainGoal).apply (← elabTerm lem none) { newGoals := .nonDependentOnly }
  let wh :: k :: rest := gs | throwError "xgc: unexpected goals"
  setGoals [wh]; evalTactic (← `(tactic| xsimpl))
  let r₁ ← getUnsolvedGoals
  setGoals [k]; evalTactic (← `(tactic| xaffine))
  let r₂ ← getUnsolvedGoals
  setGoals (r₁ ++ r₂ ++ (← rest.filterM fun g => return !(← g.isAssigned)))

scoped elab "xgc " H:term:max : tactic => do
  xgcApply (← `(xgc_lemma $H))
```

#code-role("error", expect: "unsolved goals")[```lean
theorem xgc_demo (H₁ H₂ H₃ : HProp) (F : Formula) (Q : Val → HProp) :
    haffine H₂ →
    (H₁ \* H₂ \* H₃) ==> mkstruct F Q := by
  intro K₂; xgc H₂ -- H₂ 를 지움
```]

#output(severity: "error", ```
unsolved goals
case a
H₁ H₂ H₃ : HProp
F : Formula
Q : Val → HProp
K₂ : haffine H₂
⊢ H₃ \* H₁ ==> mkstruct F Q
```)
],
  "xgc_keep_demo": [
```lean
scoped elab "xgc_keep " H:term:max : tactic => do
  xgcApply (← `(xgc_lemma _ $H))
```

#code-role("error", expect: "unsolved goals")[```lean
theorem xgc_keep_demo (H₁ H₂ H₃ : HProp) (F : Formula) (Q : Val → HProp) :
    haffine H₁ →
    haffine H₃ →
    (H₁ \* H₂ \* H₃) ==> mkstruct F Q := by
  intro K₁ K₃; xgc_keep H₂
```]

#output(severity: "error", ```
unsolved goals
case a
H₁ H₂ H₃ : HProp
F : Formula
Q : Val → HProp
K₁ : haffine H₁
K₃ : haffine H₃
⊢ H₂ ==> mkstruct F Q
```)
],
  "xgc_post_lemma": ```lean
theorem xgc_post_lemma (H : HProp) (Q : Val → HProp) (F : Formula) :
    H ==> mkstruct F (Q \*+ \GC) →
    H ==> mkstruct F Q := by
  intro M; xchange M; apply mkstruct_hgc

scoped macro "xgc_post" : tactic =>
  `(tactic| apply xgc_post_lemma)
```,
  "폐기 규칙 적용을 위한 택틱 4": ```lean
-- Coq 원문의 첫 가정은 `haffine H₁`이지만, 사후 조건에서 버리는 것은 `H₂`와 `H₃`이므로
-- `haffine H₂`로 고칩니다(`haffine H₁`로는 마지막 `xsimpl`이 `haffine H₂`를 남깁니다).
theorem xgc_keep_demo (H₁ H₂ H₃ : HProp) (F : Formula) (Q : Val → HProp) :
    haffine H₂ →
    haffine H₃ →
    H₁ ==> mkstruct F ((Q \*+ H₂) \*+ H₃) →
    H₁ ==> mkstruct F Q := by
  intro K₂ K₃ M
  xgc_post -- 사후 조건 Q 에 \GC 를 추가
  xchange M; apply mkstruct_conseq
  xsimpl

end NewTriples.XGC
```,
  // 선택 자료
  // 양화사에 대한 haffine 분배의 다른 진술
  "양화사에 대한 haffine 분배의 다른 진술 1": ```lean
namespace HaffineQuantifiers
```,
  "haffine_hexists": [
#code-role("recall-statement")[```lean
haffine_hexists : ∀ {A : Type} (J : A → HProp),
  (∀ x, haffine (J x)) →
  haffine (\exists x, (J x))
```]

#code-role("recall-statement")[```lean
haffine_hforall : ∀ {A : Type} [Inhabited A] (J : A → HProp),
  (∀ x, haffine (J x)) →
  haffine (\forall x, (J x))
```]
],
  "haffine_post": ```lean
def haffine_post {A : Type} (J : A → HProp) : Prop :=
  ∀ x, haffine (J x)
```,
  "양화사에 대한 haffine 분배의 다른 진술 2": ```lean
theorem haffine_hexists {A : Type} (J : A → HProp) :
    haffine_post J →
    haffine (hexists J) := by
  intro F₁ h K; obtain ⟨x, Hx⟩ := hexists_inv _ _ K; exact F₁ x h Hx

theorem haffine_hforall {A : Type} [Inhabited A] (J : A → HProp) :
    haffine_post J →
    haffine (hforall J) := by
  intro F₁ h Hx; have N := hforall_inv _ _ Hx; exact F₁ default h (N default)

end HaffineQuantifiers
```,
  // GC-Pre 규칙에서 GC-Post 규칙 유도하기
  "GC-Pre 규칙에서 GC-Post 규칙 유도하기 1": ```lean
-- Coq의 `Import Rules ProofsSameSemantics`: `SLF.Rules`의 규칙은 연
-- `SLF.LibSepReference`의 같은 이름과 겹치므로 `Rules.triple_let`처럼 이름을 한정해
-- 씁니다. `eta_same_triples`는 아래에서 다시 선언합니다.
namespace FromPreToPostGC
```,
  "GC-Pre 규칙에서 GC-Post 규칙 유도하기 2": [
앞에서 우리는 프레임 규칙을 한 번 적용하는 것만으로 `triple_hgc_pre`를 `triple_hgc_post`로부터 유도할 수 있음을 증명했습니다. 그리고 거꾸로 규칙 `triple_hgc_post`도 `triple_hgc_pre`로부터 유도할 수 있지만 증명은 조금 더 복잡하다고 적었습니다. 이제 그 증명을 소개하겠습니다. 구체적으로, `triple_hgc_pre`를 가정하고 결과 `triple_hgc_post`를 증명해 봅시다. 여기서 `Triple`은 라이브러리의 (선형) 삼중쌍이므로, 앞에서처럼 두 규칙을 공리가 아니라 절의 변수로 둡니다.
],
  "triple_hgc_pre": ```lean
variable (triple_hgc_pre : ∀ (t : Trm) (H : HProp) (Q : Val → HProp),
  Triple t H Q →
  Triple t (H \* \GC) Q)

variable (triple_hgc_post : ∀ (t : Trm) (H : HProp) (Q : Val → HProp),
  Triple t H (Q \*+ \GC) →
  Triple t H Q)
```,
  "eta_same_triples": ```lean
-- Rules 장의 `eta_same_triples`는 연습문제이므로, Coq처럼 여기서 공리로 다시 선언합니다.
axiom eta_same_triples (t : Trm) (x : Var) (H : HProp) (Q : Val → HProp) :
  Triple t H Q ↔ Triple (Trm.let x t x) H Q
```,
  "triple_hgc_post_from_hgc_pre": ```lean
include triple_hgc_pre in
theorem triple_hgc_post_from_hgc_pre (t : Trm) (H : HProp) (Q : Val → HProp) :
    Triple t H (Q \*+ \GC) →
    Triple t H Q := by
  intro M; rw [eta_same_triples t "x"]; apply Rules.triple_let
  · apply M
  · intro v; simp [subst, var_eq]; apply triple_hgc_pre; apply Rules.triple_val
    exact himpl_refl _

end FromPreToPostGC
```,
  // 역사적 배경
  "역사적 배경 1": ```lean
end SLF.Affine
```,
)

#affine(..side(ids, parts, tokens: tokens))

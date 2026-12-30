// LibSepSimpl: 부록 - 함축 단순화 택틱: 이 판의 몫. 본문은 /common/slf/libsepsimpl.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/slf/libsepsimpl.typ": libsepsimpl
#show: chapter

#let ids = (
  "LibSepSimpl": <slf-LibSepSimpl>,
  "분리 논리 함축을 위한 펑터": <slf-LibSepSimpl--1>,
  "펑터의 가정": <slf-LibSepSimpl--2>,
  "연산자": <slf-LibSepSimpl--2-1>,
  "표기법": <slf-LibSepSimpl--2-2>,
  "펑터가 가정하는 성질": <slf-LibSepSimpl--2-3>,
  "펑터의 본문": <slf-LibSepSimpl--3>,
  "himpl의 성질": <slf-LibSepSimpl--3-1>,
  "qimpl의 성질": <slf-LibSepSimpl--3-2>,
  "hstar의 성질": <slf-LibSepSimpl--3-3>,
  "표현 술어": <slf-LibSepSimpl--3-4>,
  "hstar로 이루어진 식을 정규화하는 rew_heap 택틱": <slf-LibSepSimpl--3-5>,
  "xpull과 xsimpl이 사용하는 보조 택틱": <slf-LibSepSimpl--3-6>,
  "힙 함축을 위한 xsimpl 택틱과 xpull 택틱": <slf-LibSepSimpl--3-7>,
  "xaffine 임시 정의": <slf-LibSepSimpl--3-7-1>,
  "xsimpl 같은 택틱을 위한 힌트": <slf-LibSepSimpl--3-7-2>,
  "반복된 hstar를 뒤집는 보조정리 hstars_reorder_..": <slf-LibSepSimpl--3-7-3>,
  "깊숙이 있는 가설을 꺼내는 보조정리 hstars_pick_...": <slf-LibSepSimpl--3-7-4>,
  "xsimpl 택틱에 대한 문서": <slf-LibSepSimpl--3-7-5>,
  "xsimpl이 사용하는 보조정리를 세우기 위한 기본 상쇄 택틱": <slf-LibSepSimpl--3-7-6>,
  "전이 보조정리": <slf-LibSepSimpl--3-7-7>,
  "상쇄할 가설을 고르는 보조정리": <slf-LibSepSimpl--3-7-8>,
  "택틱의 시작과 종료": <slf-LibSepSimpl--3-7-9>,
  "단계에 쓰이는 보조 함수": <slf-LibSepSimpl--3-7-10>,
  "택틱의 단계": <slf-LibSepSimpl--3-7-11>,
  "택틱 표기법": <slf-LibSepSimpl--3-7-12>,
  "xchange 택틱": <slf-LibSepSimpl--3-7-13>,
  "데모": <slf-LibSepSimpl--4>,
  "rew_heap 데모": <slf-LibSepSimpl--4-1>,
  "hstars 데모": <slf-LibSepSimpl--4-2>,
  "xsimpl_hint 데모": <slf-LibSepSimpl--4-3>,
  "hstars_pick 데모": <slf-LibSepSimpl--4-4>,
  "hstars_simpl 데모": <slf-LibSepSimpl--4-5>,
  "xsimpl_pick 데모": <slf-LibSepSimpl--4-6>,
  "xpull과 xsimpl 데모": <slf-LibSepSimpl--4-7>,
  "xchange 데모": <slf-LibSepSimpl--4-8>,
)

#let tokens = (
  "H₁ \\−∗ H₂": (body: [`H₁ \-* H₂`], batchim: false),
  "Q₁ \\−−∗ Q₂": (body: [`Q₁ \--* Q₂`], batchim: false),
  "\\∃ Y, x ~> R Y": (body: [`\exists Y, x ~> R Y`], batchim: false),
  "\\∃ p, (r ~> Ref p) \\* (p ~> Ref 3)": (body: [`\exists p, (r ~> Ref p) \* (p ~> Ref 3)`], batchim: true),
  "p ~> (fun _ ⇒ _)": (body: [`p ~> (fun _ => _)`], batchim: false),
)

#let parts = (
  // LibSepSimpl
  "LibSepSimpl 1": ```lean
namespace SLF.LibSepSimpl

open Lean Meta Elab Tactic
open SLF.TLC
```,
  "LibSepSimpl 2": [
== 분리 논리 함축을 위한 타입 클래스 <slf-LibSepSimpl--1>
],
  "LibSepSimpl 3": [
이 파일은 함축 관계를 단순화하는 택틱을 제공합니다. 이 택틱은 여러 변형의 분리 논리에서 쓸 수 있다는 점에서 어느 정도 범용적입니다. 그래서 힙 술어의 추상적인 정의를 기준으로 택틱을 구현하려고 타입 클래스 `XsimplOps`와 `XsimplParams`를 사용합니다. 택틱은 Lean의 메타 프로그램(`TacticM`)으로 작성되어 있습니다.
],
  "LibSepSimpl 4": [
이 파일은 `XsimplParams`의 인스턴스가 있는 모든 분리 논리 변형에서 성립하는 여러 보조정리를 제공합니다. 또한 다음과 같은 핵심 택틱도 제공합니다.
],
  "LibSepSimpl 5": [
== 타입 클래스의 가정 <slf-LibSepSimpl--2>
],
  "LibSepSimpl 6": ```lean
-- Coq의 모듈 타입 `XsimplParams`는 Lean의 타입 클래스로 옮깁니다.
-- 연산자는 `XsimplOps`에, 성질은 이를 확장하는 `XsimplParams`에 둡니다.
-- 클래스의 매개변수 `hprop`이 Coq의 `Parameter hprop : Type`에 해당합니다.
class XsimplOps (hprop : Type) where
```,
  // 연산자
  "hprop": ```lean
  himpl : hprop → hprop → Prop
```,
  "hempty": ```lean
  hempty : hprop
  hstar : hprop → hprop → hprop
  hpure : Prop → hprop
  htop : hprop
  hgc : hprop
  hwand : hprop → hprop → hprop
  qwand : {A : Type} → (A → hprop) → (A → hprop) → hprop
  hexists : {A : Type} → (A → hprop) → hprop
  hforall : {A : Type} → (A → hprop) → hprop
```,
  "haffine": ```lean
  haffine : hprop → Prop

-- 클래스 안에는 정의를 둘 수 없으므로 `qimpl`은 클래스 다음에 정의합니다.
def qimpl {hprop : Type} [XsimplOps hprop] {A : Type} (Q1 Q2 : A → hprop) : Prop :=
  ∀ r, XsimplOps.himpl (Q1 r) (Q2 r)
```,
  // 표기법
  "표기법 1": ```lean
-- 표기법은 `XsimplOps` 이름공간에 `scoped`로 선언합니다.
-- `open XsimplOps`를 하면 연산자 이름과 표기법을 함께 쓸 수 있습니다.
-- 우선순위는 Coq와 반대 방향(클수록 강하게 묶음)이지만 상대적인 순서는 같습니다.
namespace XsimplOps

scoped infix:55 " ==> " => himpl
scoped infix:55 " ===> " => qimpl
scoped notation "\\[]" => hempty
scoped notation "\\[" P "]" => hpure P
scoped notation "\\Top" => htop
scoped notation "\\GC" => hgc
scoped infixr:57 " \\* " => hstar
scoped notation:58 Q:59 " \\*+ " H:59 => fun x => hstar (Q x) H
scoped infixr:56 " \\-* " => hwand
scoped infixr:56 " \\--* " => qwand
scoped macro "\\exists" xs:explicitBinders ", " b:term:56 : term => do
  return ⟨← expandExplicitBinders ``hexists xs b⟩
scoped macro "\\forall" xs:explicitBinders ", " b:term:56 : term => do
  return ⟨← expandExplicitBinders ``hforall xs b⟩

-- 목표를 보여 줄 때 `hexists fun x => H` 대신 `\exists x, H`로 보이게 합니다.
@[scoped app_unexpander hexists]
def unexpandHexists : Lean.PrettyPrinter.Unexpander
  | `($_ fun $x:ident => $b) => `(\exists $x:ident, $b)
  | `($_ fun ($x:ident : $t) => $b) => `(\exists ($x:ident : $t), $b)
  | _ => throw ()

@[scoped app_unexpander hforall]
def unexpandHforall : Lean.PrettyPrinter.Unexpander
  | `($_ fun $x:ident => $b) => `(\forall $x:ident, $b)
  | `($_ fun ($x:ident : $t) => $b) => `(\forall ($x:ident : $t), $b)
  | _ => throw ()

end XsimplOps

open XsimplOps
```,
  "표기법 2": [
=== `XsimplParams`가 가정하는 성질 <slf-LibSepSimpl--2-3>
],
  "표기법 3": ```lean
-- Coq의 `Implicit Types`에 해당하는 것은 Lean에 없으므로, 각 성질의 변수에
-- 타입을 직접 적습니다.
class XsimplParams (hprop : Type) extends XsimplOps hprop where
```,
  "himpl_refl": ```lean
  himpl_refl : ∀ (H : hprop),
    H ==> H
  himpl_trans : ∀ (H2 H1 H3 : hprop),
    (H1 ==> H2) →
    (H2 ==> H3) →
    (H1 ==> H3)
  himpl_antisym : ∀ (H1 H2 : hprop),
    (H1 ==> H2) →
    (H2 ==> H1) →
    (H1 = H2)
```,
  "hstar_hempty_l": ```lean
  hstar_hempty_l : ∀ (H : hprop),
    \[] \* H = H
  hstar_hempty_r : ∀ (H : hprop),
    H \* \[] = H
  hstar_comm : ∀ (H1 H2 : hprop),
    H1 \* H2 = H2 \* H1
  hstar_assoc : ∀ (H1 H2 H3 : hprop),
    (H1 \* H2) \* H3 = H1 \* (H2 \* H3)
```,
  "himpl_frame_lr": ```lean
  himpl_frame_lr : ∀ (H1 H1' H2 H2' : hprop),
    H1 ==> H1' →
    H2 ==> H2' →
    (H1 \* H2) ==> (H1' \* H2')
  himpl_hstar_trans_l : ∀ (H1 H2 H3 H4 : hprop),
    H1 ==> H2 →
    H2 \* H3 ==> H4 →
    H1 \* H3 ==> H4
```,
  "himpl_hempty_hpure": ```lean
  himpl_hempty_hpure : ∀ (P : Prop),
    P →
    (\[] : hprop) ==> \[P]
  himpl_hstar_hpure_l : ∀ (P : Prop) (H H' : hprop),
    (P → H ==> H') →
    (\[P] \* H) ==> H'
```,
  "himpl_hexists_l": ```lean
  himpl_hexists_l : ∀ (A : Type) (H : hprop) (J : A → hprop),
    (∀ x, J x ==> H) →
    (hexists J) ==> H
  himpl_hexists_r : ∀ (A : Type) (x : A) (H : hprop) (J : A → hprop),
    (H ==> J x) →
    H ==> (hexists J)
  hstar_hexists : ∀ (A : Type) (J : A → hprop) (H : hprop),
    (hexists J) \* H = hexists (fun x => (J x) \* H)
```,
  "himpl_hforall_r": ```lean
  himpl_hforall_r : ∀ (A : Type) (J : A → hprop) (H : hprop),
    (∀ x, H ==> J x) →
    H ==> (hforall J)
  hstar_hforall : ∀ (H : hprop) (A : Type) (J : A → hprop),
    (hforall J) \* H ==> hforall (J \*+ H)
```,
  "hwand_equiv": ```lean
  hwand_equiv : ∀ (H0 H1 H2 : hprop),
    (H0 ==> H1 \-* H2) ↔ (H1 \* H0 ==> H2)
  hwand_curry_eq : ∀ (H1 H2 H3 : hprop),
    (H1 \* H2) \-* H3 = H1 \-* (H2 \-* H3)
  hwand_hempty_l : ∀ (H : hprop),
    (\[] \-* H) = H
```,
  "qwand_equiv": ```lean
  qwand_equiv : ∀ (H : hprop) (A : Type) (Q1 Q2 : A → hprop),
    H ==> (Q1 \--* Q2) ↔ (Q1 \*+ H) ===> Q2
  hwand_cancel : ∀ (H1 H2 : hprop),
    H1 \* (H1 \-* H2) ==> H2
  qwand_specialize : ∀ (A : Type) (x : A) (Q1 Q2 : A → hprop),
    (Q1 \--* Q2) ==> (Q1 x \-* Q2 x)
```,
  "himpl_htop_r": ```lean
  himpl_htop_r : ∀ (H : hprop),
    H ==> \Top
  hstar_htop_htop :
    (\Top \* \Top : hprop) = \Top
```,
  "haffine_hempty": ```lean
  haffine_hempty :
    haffine (\[] : hprop)
  himpl_hgc_r : ∀ (H : hprop),
    haffine H →
    H ==> \GC
  hstar_hgc_hgc :
    (\GC \* \GC : hprop) = \GC
```,
  "표기법 4": [
== 타입 클래스에서 얻는 것 <slf-LibSepSimpl--3>
],
  "표기법 5": [
`XsimplParams`의 인스턴스가 있으면 아래에 진술된 보조정리가 모두 성립하고, 아래에 정의된 택틱을 모두 사용할 수 있습니다. 보조정리는 `variable {hprop : Type} [XsimplParams hprop]` 아래에서 일반적으로 진술됩니다.
],
  "표기법 6": ```lean
-- Coq의 펑터 `XsimplSetup`의 본문은, `XsimplParams` 인스턴스를 가정하는
-- 절(section)로 옮깁니다. 이 절의 보조정리와 택틱은 그 인스턴스를 가진 모든
-- 분리 논리에서 쓸 수 있습니다.
section XsimplSetup

open XsimplParams

variable {hprop : Type} [XsimplParams hprop]
```,
  // himpl의 성질
  "himpl_of_eq": ```lean
theorem himpl_of_eq (H1 H2 : hprop) :
    H1 = H2 →
    H1 ==> H2 := by
  intro h; subst h; apply himpl_refl

theorem himpl_of_eq_sym (H1 H2 : hprop) :
    H1 = H2 →
    H2 ==> H1 := by
  intro h; subst h; apply himpl_refl

theorem himpl_hstar_trans_l (H1 H2 H3 H4 : hprop) :
    H1 ==> H2 →
    H2 \* H3 ==> H4 →
    H1 \* H3 ==> H4 := by
  intro M1 M2
  apply himpl_trans _ _ _ _ M2
  exact himpl_frame_lr _ _ _ _ M1 (himpl_refl _)
```,
  // qimpl의 성질
  "qimpl_refl": ```lean
theorem qimpl_refl {A : Type} (Q : A → hprop) :
    Q ===> Q := by
  intro r; apply himpl_refl

theorem qimpl_trans {A : Type} (Q2 Q1 Q3 : A → hprop) :
    (Q1 ===> Q2) →
    (Q2 ===> Q3) →
    (Q1 ===> Q3) := by
  intro M1 M2 v
  exact himpl_trans _ _ _ (M1 v) (M2 v)

theorem qimpl_antisym {A : Type} (Q1 Q2 : A → hprop) :
    (Q1 ===> Q2) →
    (Q2 ===> Q1) →
    (Q1 = Q2) := by
  intro M1 M2
  funext v
  exact himpl_antisym _ _ (M1 v) (M2 v)
```,
  // hstar의 성질
  "hstar_comm_assoc": ```lean
theorem hstar_comm_assoc (H1 H2 H3 : hprop) :
    H1 \* H2 \* H3 = H2 \* H1 \* H3 := by
  rw [← hstar_assoc, hstar_comm H1 H2, hstar_assoc]
```,
  // 표현 술어
  "repr": ```lean
def repr {A : Type} (S : A → hprop) (x : A) : hprop :=
  S x

namespace XsimplOps
scoped notation:60 x:61 " ~> " S:61 => repr S x
end XsimplOps

omit [XsimplParams hprop] in
theorem repr_eq {A : Type} (S : A → hprop) (x : A) :
    (x ~> S) = (S x) := by
  rfl
```,
  "Id": ```lean
-- 코어의 `Id`(항등 모나드)와 이름이 같지만, 이 장의 이름공간 안에서는
-- 이 정의가 우선합니다.
def Id {A : Type} (X : A) (x : A) : hprop :=
  \[ X = x ]
```,
  "xrepr_clean_core": ```lean
-- `xrepr_clean`: 목표에서 `p ~> (fun x => …)` 꼴을 찾아 화살표를 펼치고
-- 베타 축약합니다.
def xreprClean (g : MVarId) : MetaM MVarId := g.withContext do
  let target ← instantiateMVars (← g.getType)
  let target' ← Meta.transform target (post := fun e => do
    if e.isAppOfArity ``repr 4 then
      let S := e.getArg! 2
      if S.isLambda then
        return .done (S.beta #[e.getArg! 3])
    return .done e)
  if target' == target then
    return g
  g.replaceTargetDefEq target'

scoped elab "xrepr_clean" : tactic => do
  liftMetaTactic fun g => return [← xreprClean g]

theorem repr_id {A : Type} (x X : A) :
    (x ~> Id X) = (\[X = x] : hprop) := by
  unfold Id; xrepr_clean; rfl
```,
  // hstar로 이루어진 식을 정규화하는 rew_heap 택틱
  "star_post_empty": ```lean
theorem star_post_empty {B : Type} (Q : B → hprop) :
    Q \*+ \[] = Q := by
  funext x; rw [hstar_hempty_r]

-- Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로 Coq의
-- `Hint Rewrite … : rew_heap`과 `autorewrite`는 `simp only`로 옮깁니다.
-- Coq의 `in H`, `in *`는 Lean에서 `at h`, `at *`입니다.
-- Coq의 `autorewrite`처럼, 고쳐 쓸 것이 없어도 실패하지 않습니다.
scoped macro "rew_heap" : tactic =>
  `(tactic| simp -failIfUnchanged only [hstar_hempty_l, hstar_hempty_r, hstar_assoc,
      star_post_empty, hwand_hempty_l])
scoped macro "rew_heap" " at " h:ident : tactic =>
  `(tactic| simp -failIfUnchanged only [hstar_hempty_l, hstar_hempty_r, hstar_assoc,
      star_post_empty, hwand_hempty_l] at $h:ident)
scoped macro "rew_heap" " at " "*" : tactic =>
  `(tactic| simp -failIfUnchanged only [hstar_hempty_l, hstar_hempty_r, hstar_assoc,
      star_post_empty, hwand_hempty_l] at *)

scoped macro "rew_heap_assoc" : tactic =>
  `(tactic| simp -failIfUnchanged only [hstar_assoc])

end XsimplSetup

/-! 여기서부터는 택틱을 구현하는 메타 프로그램입니다. 아래 함수들은 힙 술어를
    `XsimplOps`의 연산자(일반형)로 쓰든, 인스턴스가 정한 구체적인 정의(구체형,
    예: `LibSepReference.hstar`)로 쓰든 똑같이 알아봅니다. -/

/-- 택틱이 알아보는 연산자의 종류 -/
inductive HeapOp where
  | hempty | hstar | hpure | htop | hgc | hwand | qwand | hexists | hforall
  deriving BEq, Inhabited, Repr

/-- 각 연산자가 받는 인자의 개수(구체형 기준; 일반형은 `hprop`과 인스턴스를
    더 받습니다) -/
def HeapOp.arity : HeapOp → Nat
  | .hempty => 0 | .hstar => 2 | .hpure => 1 | .htop => 0 | .hgc => 0
  | .hwand => 2 | .qwand => 3 | .hexists => 2 | .hforall => 2

def HeapOp.fieldName : HeapOp → Name
  | .hempty => ``XsimplOps.hempty | .hstar => ``XsimplOps.hstar
  | .hpure => ``XsimplOps.hpure | .htop => ``XsimplOps.htop
  | .hgc => ``XsimplOps.hgc | .hwand => ``XsimplOps.hwand
  | .qwand => ``XsimplOps.qwand | .hexists => ``XsimplOps.hexists
  | .hforall => ``XsimplOps.hforall

def HEAP_OPS : Array HeapOp :=
  #[.hempty, .hstar, .hpure, .htop, .hgc, .hwand, .qwand, .hexists, .hforall]

/-- 한 분리 논리 인스턴스에 대한 정보: 힙 술어 타입, `XsimplParams` 인스턴스,
    그리고 각 연산자의 구체적인 상수 이름 -/
structure XCtx where
  hprop : Expr
  inst : Expr
  heads : Array (HeapOp × Name)
  himplHead : Option Name

/-- 클래스 필드 `field`를 인스턴스로 펼쳤을 때 나오는 상수의 이름 -/
def concreteHead (field : Name) (hprop ops : Expr) : MetaM (Option Name) := do
  let f ← mkAppOptM field #[some hprop, some ops]
  forallTelescopeReducing (← inferType f) fun xs _ => do
    let some e ← unfoldProjInst? (mkAppN f xs) | return none
    match e.headBeta.getAppFn with
    | .const n _ => return some n
    | _ => return none

def XCtx.ofHProp (hprop : Expr) : MetaM XCtx := do
  let inst ← synthInstance (← mkAppM ``XsimplParams #[hprop])
  let ops ← mkAppOptM ``XsimplParams.toXsimplOps #[some hprop, some inst]
  let mut heads := #[]
  for op in HEAP_OPS do
    if let some n ← concreteHead op.fieldName hprop ops then
      heads := heads.push (op, n)
  let himplHead ← concreteHead ``XsimplOps.himpl hprop ops
  return { hprop, inst, heads, himplHead }

/-- `e`가 연산자의 적용이면 그 종류와 (구체형 기준) 인자를 돌려줍니다. -/
def XCtx.view (c : XCtx) (e : Expr) : MetaM (Option (HeapOp × Array Expr)) := do
  let e ← instantiateMVars e
  let .const n _ := e.getAppFn | return none
  let args := e.getAppArgs
  let found : Option (HeapOp × Array Expr) :=
    match HEAP_OPS.find? (·.fieldName == n) with
    | some op =>
      if args.size == op.arity + 2 then some (op, args.extract 2 args.size) else none
    | none =>
      match c.heads.find? (·.2 == n) with
      | some (op, _) => if args.size == op.arity then some (op, args) else none
      | none => none
  -- `\exists`, `\forall`, `\--*`는 `Type`에 대한 것만 다룹니다.
  match found with
  | some (op, as) =>
    if op == .hexists || op == .hforall || op == .qwand then
      unless (← isDefEq (← inferType as[0]!) (mkSort Level.one)) do return none
    return some (op, as)
  | none => return none

def XCtx.isOp (c : XCtx) (op : HeapOp) (e : Expr) : MetaM Bool := do
  match ← c.view e with
  | some (op', _) => return op' == op
  | none => return false

/-- 일반형 연산자의 적용을 만듭니다. -/
def XCtx.mkOp (c : XCtx) (op : HeapOp) (args : Array Expr) : MetaM Expr := do
  let ops ← mkAppOptM ``XsimplParams.toXsimplOps #[some c.hprop, some c.inst]
  return mkAppN (← mkAppOptM op.fieldName #[some c.hprop, some ops]) args

/-- 인스턴스의 필드를 펼쳐 일반형 연산자를 구체형으로 바꾸고, 베타 축약합니다. -/
def concretize (e : Expr) : MetaM Expr := do
  let e ← instantiateMVars e
  Meta.transform e (post := fun e => do
    let e := e.headBeta
    let .const n _ := e.getAppFn | return .done e
    unless n.getPrefix == ``XsimplOps do return .done e
    match ← unfoldProjInst? e with
    | some e' => return .done e'.headBeta
    | none => return .done e)

def concretizeGoal (g : MVarId) : MetaM MVarId := g.withContext do
  let t ← instantiateMVars (← g.getType)
  let t' ← concretize t
  if t' == t then return g
  g.replaceTargetDefEq t'

/-- 목표의 맨 바깥 주석(`Expr.mdata`)을 벗깁니다. `have`나 `intro x ⟨a, b⟩`
    뒤의 목표는 `noImplicitLambda` 주석에 싸여 있어, 목표의 모양을 보는 택틱이
    그대로 읽으면 알아보지 못합니다. 택틱은 목표를 보기 전에 이것을 부릅니다. -/
def cleanGoal (g : MVarId) : MetaM MVarId := g.withContext do
  let t ← instantiateMVars (← g.getType)
  let t' := t.cleanupAnnotations
  if t' == t then return g
  g.replaceTargetDefEq t'

/-- 주 목표에 `cleanGoal`을 적용합니다. -/
def cleanMainGoal : TacticM Unit := do
  replaceMainGoal [← cleanGoal (← getMainGoal)]

/-- `e`를 `H1 \* … \* Hn \* \[]`로 보고 원소들을 돌려줍니다. 마지막이 `\[]`가
    아니면 그 마지막 원소도 목록에 들어가고 두 번째 값이 `false`입니다. -/
partial def XCtx.hstars (c : XCtx) (e : Expr) : MetaM (Array Expr × Bool) := do
  match ← c.view e with
  | some (.hstar, #[h, rest]) =>
    let (hs, b) ← c.hstars rest
    return (#[h] ++ hs, b)
  | some (.hempty, _) => return (#[], true)
  | _ => return (#[← instantiateMVars e], false)
```,
  // xpull과 xsimpl이 사용하는 보조 택틱
  "remove_empty_heaps_from": ```lean
/-- `remove_empty_heaps_from`: `H`에서 `H1 \* \[]` 꼴의 부분식을 찾아,
    목표 전체를 `hstar_hempty_r H1`로 고쳐 씁니다. 목표의 메타변수는 그대로
    둡니다(Coq의 `set`에 해당). -/
def rewriteNoAssign (g : MVarId) (eq : Expr) : MetaM MVarId := g.withContext do
  let eqType ← concretize (← inferType eq)
  let some (α, lhs, rhs) := eqType.eq? | throwError "rewriteNoAssign: not an equality"
  let eq ← mkExpectedTypeHint eq eqType
  let target ← instantiateMVars (← g.getType)
  let abst ← withNewMCtxDepth <| kabstract target lhs
  unless abst.hasLooseBVars do
    throwError "rewriteNoAssign: pattern not found{indentExpr lhs}"
  let motive := Lean.mkLambda `x .default α abst
  let eNew := abst.instantiate1 rhs
  g.replaceTargetEq eNew (← mkCongrArg motive eq)

def XCtx.findHstarHempty (c : XCtx) (e : Expr) : MetaM (Option Expr) := do
  let e ← instantiateMVars e
  let found ← IO.mkRef (none : Option Expr)
  Meta.forEachExpr' e fun sub => do
    if (← found.get).isSome then return false
    if let some (.hstar, #[h1, h2]) ← c.view sub then
      if ← c.isOp .hempty h2 then
        found.set (some h1)
        return false
    return true
  found.get

def XCtx.removeEmptyHeapsFrom (c : XCtx) (g : MVarId) (H : Expr) : MetaM (Option MVarId) :=
    g.withContext do
  let some h1 ← c.findHstarHempty H | return none
  let eq ← mkAppOptM ``XsimplParams.hstar_hempty_r #[some c.hprop, some c.inst, some h1]
  return some (← rewriteNoAssign g eq)

/-- 목표가 `H1 ==> H2`(일반형이나 구체형)이면 `H1`, `H2`를 돌려줍니다. -/
def XCtx.himpl? (c : XCtx) (e : Expr) : MetaM (Option (Expr × Expr)) := do
  let e := (← instantiateMVars e).cleanupAnnotations
  if e.isAppOfArity ``XsimplOps.himpl 4 then
    return some (e.getArg! 2, e.getArg! 3)
  if let some n := c.himplHead then
    if e.isAppOfArity n 2 then return some (e.getArg! 0, e.getArg! 1)
  return none

partial def XCtx.removeEmptyHeapsSide (c : XCtx) (left : Bool) (g : MVarId) : MetaM MVarId := do
  let some (h1, h2) ← c.himpl? (← g.getType) | return g
  match ← c.removeEmptyHeapsFrom g (if left then h1 else h2) with
  | some g' => c.removeEmptyHeapsSide left g'
  | none => return g

partial def XCtx.removeEmptyHeapsHaffine (c : XCtx) (g : MVarId) : MetaM MVarId := do
  let t := (← instantiateMVars (← g.getType)).cleanupAnnotations
  let some H := (do
      if t.isAppOfArity ``XsimplOps.haffine 3 then some (t.getArg! 2) else none)
    | return g
  match ← c.removeEmptyHeapsFrom g H with
  | some g' => c.removeEmptyHeapsHaffine g'
  | none => return g
```,
  // 힙 함축을 위한 xsimpl 택틱과 xpull 택틱
  // xaffine 임시 정의
  "xaffine_core": ```lean
-- `xaffine`: `haffine H` 꼴의 목표를 풀어 봅니다. 풀지 못하면 목표를 그대로
-- 둡니다. 구체적인 논리에서는 `macro_rules`로 규칙을 덧붙입니다(Coq의
-- `xaffine_core ::=`).
scoped syntax (name := xaffineTac) "xaffine" : tactic

macro_rules
  | `(tactic| xaffine) =>
    `(tactic| try first | assumption | apply XsimplParams.haffine_hempty)
```,
  // xsimpl 같은 택틱을 위한 힌트
  "Xsimpl_hint": ```lean
/-- `xsimpl`에 줄 힌트(존재 한정 변수를 무엇으로 정할지)의 목록을 담는 가설의
    타입 -/
inductive XsimplHint : List Boxer → Type where
  | hint (L : List Boxer) : XsimplHint L

/-- `xsimpl_hint_put [x₁, …, xₙ]`: 힌트 목록을 가설 `Hint`로 맥락에 넣습니다
    (Coq의 `xsimpl_hint_put (>> x₁ … xₙ)`). -/
scoped elab "xsimpl_hint_put " "[" xs:term,* "]" : tactic => withMainContext do
  let mut L := mkApp (mkConst ``List.nil [Level.one]) (mkConst ``Boxer)
  for x in xs.getElems.reverse do
    let v ← Term.elabTerm x none
    Term.synthesizeSyntheticMVarsNoPostponing
    let v ← instantiateMVars v
    L := mkApp3 (mkConst ``List.cons [Level.one]) (mkConst ``Boxer)
      (← mkAppM ``Boxer.boxer #[v]) L
  let g ← getMainGoal
  let g ← g.assert `Hint (← mkAppM ``XsimplHint #[L]) (← mkAppM ``XsimplHint.hint #[L])
  let (_, g) ← g.intro1P
  replaceMainGoal [g]

/-- 맥락의 힌트 가설을 찾습니다. -/
def findHintDecl? : MetaM (Option LocalDecl) := do
  for decl in (← getLCtx) do
    if (← instantiateMVars decl.type).isAppOfArity ``XsimplHint 1 then
      return some decl
  return none

/-- `xsimpl_hint_next`: 힌트 목록의 첫 값을 꺼냅니다. 나머지 목록은 다시
    가설로 넣습니다. -/
def xsimplHintNext? : TacticM (Option Expr) := withMainContext do
  let some decl ← findHintDecl? | return none
  let L ← whnfD (← instantiateMVars decl.type).appArg!
  unless L.isAppOfArity ``List.cons 3 do return none
  let x ← whnfD (L.getArg! 1)
  unless x.isAppOfArity ``Boxer.boxer 2 do return none
  let rest := L.getArg! 2
  let g ← (← getMainGoal).clear decl.fvarId
  let g ← g.assert `Hint (← mkAppM ``XsimplHint #[rest]) (← mkAppM ``XsimplHint.hint #[rest])
  let (_, g) ← g.intro1P
  replaceMainGoal [g]
  return some (x.getArg! 1)

/-- `xsimpl_hint_next x => tac`: 힌트 목록의 첫 값을 `x`로 받아 `tac`을
    실행합니다(Coq의 `xsimpl_hint_next ltac:(fun x => tac)`). -/
scoped elab "xsimpl_hint_next " x:ident " => " tac:tactic : tactic => do
  let some v ← xsimplHintNext? | throwError "xsimpl_hint_next: no hint"
  let g ← getMainGoal
  let g ← g.define x.getId (← inferType v) v
  let (_, g) ← g.intro1P
  replaceMainGoal [g]
  evalTactic tac

def xsimplHintRemove : TacticM Unit := withMainContext do
  if let some decl ← findHintDecl? then
    replaceMainGoal [← (← getMainGoal).clear decl.fvarId]

scoped elab "xsimpl_hint_remove" : tactic => xsimplHintRemove

section XsimplSetup

open XsimplParams

variable {hprop : Type} [XsimplParams hprop]
```,
  // 반복된 hstar를 뒤집는 보조정리 hstars_reorder_..
  "반복된 hstar를 뒤집는 보조정리 hstars_reorder_.. 1": [
`hstars_flip`은 `H₁ \* .. \* Hn \* \[] = ?H` 꼴의 목표에 적용되며, `H`를 `Hn \* ... \* H₁ \* \[]`로 인스턴스화합니다. 지원하는 최대 항수인 9를 넘어 `n > 9`이면, 이 택틱은 `H`를 원래의 좌변과 단일화합니다. 실제 일은 메타 함수 `hstarsFlip`이 합니다.
],
  "hstars_flip_0": ```lean
theorem hstars_flip_0 :
    (\[] : hprop) = \[] := by
  rfl

theorem hstars_flip_1 (H1 : hprop) :
    H1 \* \[] = H1 \* \[] := by
  rfl

theorem hstars_flip_2 (H1 H2 : hprop) :
    H1 \* H2 \* \[] = H2 \* H1 \* \[] := by
  rew_heap; rw [hstar_comm H2]

theorem hstars_flip_3 (H1 H2 H3 : hprop) :
    H1 \* H2 \* H3 \* \[] = H3 \* H2 \* H1 \* \[] := by
  rw [← hstars_flip_2 H1]; rew_heap; rw [hstar_comm H3]; rew_heap

theorem hstars_flip_4 (H1 H2 H3 H4 : hprop) :
    H1 \* H2 \* H3 \* H4 \* \[] = H4 \* H3 \* H2 \* H1 \* \[] := by
  rw [← hstars_flip_3 H1]; rew_heap; rw [hstar_comm H4]; rew_heap

theorem hstars_flip_5 (H1 H2 H3 H4 H5 : hprop) :
    H1 \* H2 \* H3 \* H4 \* H5 \* \[] = H5 \* H4 \* H3 \* H2 \* H1 \* \[] := by
  rw [← hstars_flip_4 H1]; rew_heap; rw [hstar_comm H5]; rew_heap

theorem hstars_flip_6 (H1 H2 H3 H4 H5 H6 : hprop) :
    H1 \* H2 \* H3 \* H4 \* H5 \* H6 \* \[]
  = H6 \* H5 \* H4 \* H3 \* H2 \* H1 \* \[] := by
  rw [← hstars_flip_5 H1]; rew_heap; rw [hstar_comm H6]; rew_heap

theorem hstars_flip_7 (H1 H2 H3 H4 H5 H6 H7 : hprop) :
    H1 \* H2 \* H3 \* H4 \* H5 \* H6 \* H7 \* \[]
  = H7 \* H6 \* H5 \* H4 \* H3 \* H2 \* H1 \* \[] := by
  rw [← hstars_flip_6 H1]; rew_heap; rw [hstar_comm H7]; rew_heap

theorem hstars_flip_8 (H1 H2 H3 H4 H5 H6 H7 H8 : hprop) :
    H1 \* H2 \* H3 \* H4 \* H5 \* H6 \* H7 \* H8 \* \[]
  = H8 \* H7 \* H6 \* H5 \* H4 \* H3 \* H2 \* H1 \* \[] := by
  rw [← hstars_flip_7 H1]; rew_heap; rw [hstar_comm H8]; rew_heap

theorem hstars_flip_9 (H1 H2 H3 H4 H5 H6 H7 H8 H9 : hprop) :
    H1 \* H2 \* H3 \* H4 \* H5 \* H6 \* H7 \* H8 \* H9 \* \[]
  = H9 \* H8 \* H7 \* H6 \* H5 \* H4 \* H3 \* H2 \* H1 \* \[] := by
  rw [← hstars_flip_8 H1]; rew_heap; rw [hstar_comm H9]; rew_heap

end XsimplSetup

/-- `hstars_flip_lemma n`: 원소가 `n`개인 `\*` 목록을 뒤집는 보조정리 -/
def hstarsFlipLemma : Nat → Name
  | 0 => ``hstars_flip_0 | 1 => ``hstars_flip_1 | 2 => ``hstars_flip_2
  | 3 => ``hstars_flip_3 | 4 => ``hstars_flip_4 | 5 => ``hstars_flip_5
  | 6 => ``hstars_flip_6 | 7 => ``hstars_flip_7 | 8 => ``hstars_flip_8
  | 9 => ``hstars_flip_9
  | _ => ``hstars_flip_1 -- 지원하지 않음

/-- `hstars_flip`: `H1 \* … \* Hn \* \[] = ?H` 꼴의 목표를 풀면서 `?H`를
    `Hn \* … \* H1 \* \[]`로 정합니다. 원소가 9개를 넘으면 `?H`를 원래의
    좌변과 단일화합니다. -/
def hstarsFlip (c : XCtx) (g : MVarId) : MetaM Unit := g.withContext do
  let some (_, lhs, rhs) := (← instantiateMVars (← g.getType)).cleanupAnnotations.eq?
    | throwError "hstars_flip"
  let (hs, _) ← c.hstars lhs
  if hs.size > 9 then
    unless ← isDefEq rhs lhs do throwError "hstars_flip"
    g.assign (← mkEqRefl lhs)
    return
  let pf ← mkAppOptM (hstarsFlipLemma hs.size)
    (#[some c.hprop, some c.inst] ++ hs.map some)
  unless ← isDefEq (← g.getType) (← inferType pf) do throwError "hstars_flip: arity"
  g.assign pf

/-- `hstars_flip`: `H1 \* … \* Hn \* \[] = ?H` 꼴의 목표를 풉니다. -/
scoped elab "hstars_flip" : tactic => withMainContext do
  let g ← getMainGoal
  let t := (← instantiateMVars (← g.getType)).cleanupAnnotations
  unless t.isAppOfArity ``Eq 3 do throwError "hstars_flip: not an equality"
  hstarsFlip (← XCtx.ofHProp (t.getArg! 0)) g
  replaceMainGoal []
```,
  // 깊숙이 있는 가설을 꺼내는 보조정리 hstars_pick_...
  "깊숙이 있는 가설을 꺼내는 보조정리 hstars_pick_... 1": [
`hstarsSearch c Hs test`는 `H₁ \* ... \* Hn \* \[]` 또는 `H₁ \* ... \* Hn` 꼴의 식 `Hs`에 적용됩니다. 이 함수는 `test`가 성공할 때까지 각 `Hi`에 대해 차례로 `test (.nth i) Hi`를 호출합니다. 끝에 `\[]` 없이 `Hn`에 이르는 특별한 경우에는 호출이 `test (.last n) Hn` 꼴이 되는데, 여기서 `HstarsIdx.last`는 이 경우를 구별하는 태그입니다.
],
  "hstars_last": ```lean
/-- Coq의 `hstars_last`: `hstars_search`가 마지막 원소(뒤에 `\[]`가 없는
    것)를 가리킬 때 쓰는 꼬리표. Lean에서는 위치를 다음 타입으로 나타냅니다. -/
inductive HstarsIdx where
  | nth (i : Nat)
  | last (i : Nat)
  deriving Inhabited, Repr

/-- `hstars_search Hs test`: `Hs`(`H1 \* … \* Hn \* \[]` 또는
    `H1 \* … \* Hn`)의 각 `Hi`에 대해 차례로 `test i Hi`를 실행해, 처음으로
    성공한 결과를 돌려줍니다. -/
partial def hstarsSearch {α : Type} (c : XCtx) (Hs : Expr)
    (test : HstarsIdx → Expr → TacticM α) : TacticM α := do
  let rec aux (i : Nat) (Hs : Expr) : TacticM α := do
    match ← c.view Hs with
    | some (.hstar, #[H, Hs']) =>
      try test (.nth i) H catch _ => aux (i + 1) Hs'
    | _ => test (.last i) (← instantiateMVars Hs)
  aux 1 Hs

section XsimplSetup

open XsimplParams

variable {hprop : Type} [XsimplParams hprop]
```,
  "hstars_pick_1": ```lean
theorem hstars_pick_1 (H1 H : hprop) :
    H1 \* H = H1 \* H := by
  rfl

theorem hstars_pick_2 (H1 H2 H : hprop) :
    H1 \* H2 \* H = H2 \* H1 \* H := by
  rw [hstar_comm_assoc H1]

theorem hstars_pick_3 (H1 H2 H3 H : hprop) :
    H1 \* H2 \* H3 \* H = H3 \* H1 \* H2 \* H := by
  rw [hstar_comm_assoc H2]; apply hstars_pick_2

theorem hstars_pick_4 (H1 H2 H3 H4 H : hprop) :
    H1 \* H2 \* H3 \* H4 \* H = H4 \* H1 \* H2 \* H3 \* H := by
  rw [hstar_comm_assoc H3]; apply hstars_pick_3

theorem hstars_pick_5 (H1 H2 H3 H4 H5 H : hprop) :
    H1 \* H2 \* H3 \* H4 \* H5 \* H = H5 \* H1 \* H2 \* H3 \* H4 \* H := by
  rw [hstar_comm_assoc H4]; apply hstars_pick_4

theorem hstars_pick_6 (H1 H2 H3 H4 H5 H6 H : hprop) :
    H1 \* H2 \* H3 \* H4 \* H5 \* H6 \* H
  = H6 \* H1 \* H2 \* H3 \* H4 \* H5 \* H := by
  rw [hstar_comm_assoc H5]; apply hstars_pick_5

theorem hstars_pick_7 (H1 H2 H3 H4 H5 H6 H7 H : hprop) :
    H1 \* H2 \* H3 \* H4 \* H5 \* H6 \* H7 \* H
  = H7 \* H1 \* H2 \* H3 \* H4 \* H5 \* H6 \* H := by
  rw [hstar_comm_assoc H6]; apply hstars_pick_6

theorem hstars_pick_8 (H1 H2 H3 H4 H5 H6 H7 H8 H : hprop) :
    H1 \* H2 \* H3 \* H4 \* H5 \* H6 \* H7 \* H8 \* H
  = H8 \* H1 \* H2 \* H3 \* H4 \* H5 \* H6 \* H7 \* H := by
  rw [hstar_comm_assoc H7]; apply hstars_pick_7

theorem hstars_pick_9 (H1 H2 H3 H4 H5 H6 H7 H8 H9 H : hprop) :
    H1 \* H2 \* H3 \* H4 \* H5 \* H6 \* H7 \* H8 \* H9 \* H
  = H9 \* H1 \* H2 \* H3 \* H4 \* H5 \* H6 \* H7 \* H8 \* H := by
  rw [hstar_comm_assoc H8]; apply hstars_pick_8

omit [XsimplParams hprop] in
theorem hstars_pick_last_1 (H1 : hprop) :
    H1 = H1 := by
  rfl

theorem hstars_pick_last_2 (H1 H2 : hprop) :
    H1 \* H2 = H2 \* H1 := by
  rw [hstar_comm]

theorem hstars_pick_last_3 (H1 H2 H3 : hprop) :
    H1 \* H2 \* H3 = H3 \* H1 \* H2 := by
  rw [hstar_comm H2]; apply hstars_pick_2

theorem hstars_pick_last_4 (H1 H2 H3 H4 : hprop) :
    H1 \* H2 \* H3 \* H4 = H4 \* H1 \* H2 \* H3 := by
  rw [hstar_comm H3]; apply hstars_pick_3

theorem hstars_pick_last_5 (H1 H2 H3 H4 H5 : hprop) :
    H1 \* H2 \* H3 \* H4 \* H5 = H5 \* H1 \* H2 \* H3 \* H4 := by
  rw [hstar_comm H4]; apply hstars_pick_4

theorem hstars_pick_last_6 (H1 H2 H3 H4 H5 H6 : hprop) :
    H1 \* H2 \* H3 \* H4 \* H5 \* H6
  = H6 \* H1 \* H2 \* H3 \* H4 \* H5 := by
  rw [hstar_comm H5]; apply hstars_pick_5

theorem hstars_pick_last_7 (H1 H2 H3 H4 H5 H6 H7 : hprop) :
    H1 \* H2 \* H3 \* H4 \* H5 \* H6 \* H7
  = H7 \* H1 \* H2 \* H3 \* H4 \* H5 \* H6 := by
  rw [hstar_comm H6]; apply hstars_pick_6

theorem hstars_pick_last_8 (H1 H2 H3 H4 H5 H6 H7 H8 : hprop) :
    H1 \* H2 \* H3 \* H4 \* H5 \* H6 \* H7 \* H8
  = H8 \* H1 \* H2 \* H3 \* H4 \* H5 \* H6 \* H7 := by
  rw [hstar_comm H7]; apply hstars_pick_7

theorem hstars_pick_last_9 (H1 H2 H3 H4 H5 H6 H7 H8 H9 : hprop) :
    H1 \* H2 \* H3 \* H4 \* H5 \* H6 \* H7 \* H8 \* H9
  = H9 \* H1 \* H2 \* H3 \* H4 \* H5 \* H6 \* H7 \* H8 := by
  rw [hstar_comm H8]; apply hstars_pick_8

end XsimplSetup

/-- `hstars_pick_lemma i`: `i`번째 원소를 맨 앞으로 옮기는 보조정리 -/
def hstarsPickLemma : HstarsIdx → MetaM Name
  | .last j => match j with
    | 1 => pure ``hstars_pick_last_1 | 2 => pure ``hstars_pick_last_2
    | 3 => pure ``hstars_pick_last_3 | 4 => pure ``hstars_pick_last_4
    | 5 => pure ``hstars_pick_last_5 | 6 => pure ``hstars_pick_last_6
    | 7 => pure ``hstars_pick_last_7 | 8 => pure ``hstars_pick_last_8
    | 9 => pure ``hstars_pick_last_9
    | _ => throwError "hstars_pick supports only arity up to 9"
  | .nth j => match j with
    | 1 => pure ``hstars_pick_1 | 2 => pure ``hstars_pick_2
    | 3 => pure ``hstars_pick_3 | 4 => pure ``hstars_pick_4
    | 5 => pure ``hstars_pick_5 | 6 => pure ``hstars_pick_6
    | 7 => pure ``hstars_pick_7 | 8 => pure ``hstars_pick_8
    | 9 => pure ``hstars_pick_9
    | _ => throwError "hstars_pick supports only arity up to 9"

/-- `Hs`에 `hstars_pick_lemma i`를 적용한 증명(`Hs = …`)을 만듭니다. -/
def XCtx.hstarsPickProof (c : XCtx) (Hs : Expr) (i : HstarsIdx) : MetaM Expr := do
  let name ← hstarsPickLemma i
  let n := match i with | .nth j => j | .last j => j
  -- 앞의 원소 `n`개(마지막 경우에는 `n - 1`개와 마지막 원소)와 나머지
  let mut args := #[]
  let mut rest := Hs
  for _ in [0:n] do
    match ← c.view rest with
    | some (.hstar, #[H, Hs']) => args := args.push H; rest := Hs'
    | _ => args := args.push rest; rest := rest
  match i with
  | .nth _ => args := args.push rest
  | .last _ => pure ()
  mkAppOptM name (#[some c.hprop, some c.inst] ++ args.map some)

/-- 목표 `lhs = ?rhs`를 `hstars_pick_lemma i`로 풉니다. -/
def XCtx.applyPick (c : XCtx) (g : MVarId) (Hs : Expr) (i : HstarsIdx) : MetaM Unit :=
    g.withContext do
  let pf ← c.hstarsPickProof Hs i
  unless ← isDefEq (← g.getType) (← inferType pf) do
    throwError "hstars_pick: cannot apply"
  g.assign pf

section XsimplSetup

open XsimplParams

variable {hprop : Type} [XsimplParams hprop]
```,
  // xsimpl 택틱에 대한 문서
  "Xsimpl": ```lean
/-- `Xsimpl (Hla, Hlw, Hlt) (Hra, Hrg, Hrt)`는 함축
    `Hla \* Hlw \* Hlt ==> Hra \* Hrg \* Hrt`로 해석됩니다. -/
def Xsimpl (HL HR : hprop × hprop × hprop) : Prop :=
  let (Hla, Hlw, Hlt) := HL
  let (Hra, Hrg, Hrt) := HR
  Hla \* Hlw \* Hlt ==> Hra \* Hrg \* Hrt
```,
  "protect": ```lean
def protect {A : Sort u} (X : A) : A := X
```,
  "Xsimpl_trans_l": ```lean
theorem Xsimpl_trans_l (Hla1 Hlw1 Hlt1 Hla2 Hlw2 Hlt2 : hprop)
    (HR : hprop × hprop × hprop) :
    Xsimpl (Hla2, Hlw2, Hlt2) HR →
    Hla1 \* Hlw1 \* Hlt1 ==> Hla2 \* Hlw2 \* Hlt2 →
    Xsimpl (Hla1, Hlw1, Hlt1) HR := by
  intro M1 E
  obtain ⟨Hra, Hrg, Hrt⟩ := HR
  simp only [Xsimpl] at *
  exact himpl_trans _ _ _ E M1

theorem Xsimpl_trans_r (Hra1 Hrg1 Hrt1 Hra2 Hrg2 Hrt2 : hprop)
    (HL : hprop × hprop × hprop) :
    Xsimpl HL (Hra2, Hrg2, Hrt2) →
    Hra2 \* Hrg2 \* Hrt2 ==> Hra1 \* Hrg1 \* Hrt1 →
    Xsimpl HL (Hra1, Hrg1, Hrt1) := by
  intro M1 E
  obtain ⟨Hla, Hlw, Hlt⟩ := HL
  simp only [Xsimpl] at *
  exact himpl_trans _ _ _ M1 E

theorem Xsimpl_trans (Hla1 Hlw1 Hlt1 Hla2 Hlw2 Hlt2 Hra1 Hrg1 Hrt1 Hra2 Hrg2 Hrt2 : hprop) :
    Xsimpl (Hla2, Hlw2, Hlt2) (Hra2, Hrg2, Hrt2) →
    (Hla2 \* Hlw2 \* Hlt2 ==> Hra2 \* Hrg2 \* Hrt2 →
     Hla1 \* Hlw1 \* Hlt1 ==> Hra1 \* Hrg1 \* Hrt1) →
    Xsimpl (Hla1, Hlw1, Hlt1) (Hra1, Hrg1, Hrt1) := by
  intro M1 E
  simp only [Xsimpl] at *
  exact E M1
```,
  // xsimpl이 사용하는 보조정리를 세우기 위한 기본 상쇄 택틱
  "hstars_simpl_start": ```lean
theorem hstars_simpl_start (H1 H2 : hprop) :
    H1 \* \[] ==> \[] \* H2 \* \[] →
    H1 ==> H2 := by
  intro M; rew_heap at M; exact M

theorem hstars_simpl_keep (H1 Ha H Ht : hprop) :
    H1 ==> (H \* Ha) \* Ht →
    H1 ==> Ha \* H \* Ht := by
  intro M; rew_heap at M; rw [hstar_comm_assoc]; exact M

theorem hstars_simpl_cancel (H1 Ha H Ht : hprop) :
    H1 ==> Ha \* Ht →
    H \* H1 ==> Ha \* H \* Ht := by
  intro M; rw [hstar_comm_assoc]; exact himpl_frame_lr _ _ _ _ (himpl_refl _) M

theorem hstars_simpl_pick_lemma (H1 H1' H2 : hprop) :
    H1 = H1' →
    H1' ==> H2 →
    H1 ==> H2 := by
  intro M; subst M; exact id

end XsimplSetup

/-- 일반형 보조정리 `lem`을 목표에 적용합니다(Coq의 `eapply`). 남은 전제 가운데
    명제인 것을 새 목표로 돌려주며, 새 목표는 구체형으로 바꾸어 둡니다. 명제가
    아닌 전제(존재 한정의 증인 등)는 메타변수로 남습니다. -/
def XCtx.applyGen (c : XCtx) (g : MVarId) (lem : Name)
    (args : Array (Option Expr) := #[]) : MetaM (List MVarId) := g.withContext do
  let f ← mkAppOptM lem (#[some c.hprop, some c.inst] ++ args)
  let ty ← instantiateMVars (← inferType f)
  let (mvs, _, concl) ← forallMetaTelescope ty
  unless ← isDefEq concl (← g.getType) do
    throwError "cannot apply `{lem}` to{indentExpr (← g.getType)}"
  g.assign (mkAppN f mvs)
  let tag ← g.getTag
  let mut out := #[]
  for mv in mvs do
    let id := mv.mvarId!
    unless ← id.isAssigned do
      if ← isProp (← inferType mv) then
        id.setTag tag
        out := out.push (← concretizeGoal id)
  return out.toList

/-- 타입 `ty`가 힙 술어의 타입이거나 `A → hprop` 꼴이면 그 맥락을 만듭니다.
    (`hprop` 자체가 함수 타입일 수 있으므로 먼저 그대로 시도합니다.) -/
def XCtx.ofType? (ty : Expr) : MetaM (Option XCtx) := do
  if let some c ← observing? (XCtx.ofHProp ty) then return some c
  let ty' ← whnfR ty
  if ty'.isForall && !ty'.bindingBody!.hasLooseBVars then
    if let some c ← observing? (XCtx.ofHProp ty'.bindingBody!) then return some c
  return none

/-- 목표의 힙 술어 타입에서 `XCtx`를 만듭니다. -/
def XCtx.ofGoal (g : MVarId) : MetaM XCtx := g.withContext do
  let t := (← instantiateMVars (← g.getType)).cleanupAnnotations
  if t.isAppOf ``Xsimpl || t.isAppOf ``XsimplOps.himpl || t.isAppOf ``XsimplOps.haffine
      || t.isAppOf ``qimpl then
    return ← XCtx.ofHProp (t.getArg! 0)
  if t.isAppOfArity ``Eq 3 then
    if let some c ← XCtx.ofType? (t.getArg! 0) then return c
  for a in t.getAppArgs.reverse do
    if let some c ← XCtx.ofType? (← inferType a) then
      return c
  throwError "cannot find the type of heap predicates in{indentExpr t}"

/-- `hstars_simpl`: `H1 ==> H2`에서 양변에 똑같이 나타나는 항목을 상쇄합니다.
    `xsimpl`이 쓰는 보조정리를 증명하는 데 씁니다. -/
def hstarsSimplStart : TacticM Unit := withMainContext do
  cleanMainGoal
  let g ← getMainGoal
  let c ← XCtx.ofGoal g
  replaceMainGoal (← c.applyGen g ``hstars_simpl_start)
  evalTactic (← `(tactic| rew_heap_assoc))

def hstarsSimplStep : TacticM Unit := withMainContext do
  let g ← getMainGoal
  let c ← XCtx.ofGoal g
  let some (Hl, rhs) ← c.himpl? (← g.getType) | throwError "hstars_simpl_step"
  let some (.hstar, #[_, R]) ← c.view rhs | throwError "hstars_simpl_step"
  let some (.hstar, #[H, _]) ← c.view R | throwError "hstars_simpl_step"
  let H ← instantiateMVars H
  try
    hstarsSearch c Hl fun i H' => do
      unless H' == H do throwError "no match"
      let g ← getMainGoal
      let [e, m] ← c.applyGen g ``hstars_simpl_pick_lemma | throwError "pick"
      c.applyPick e Hl i
      let m ← concretizeGoal m
      replaceMainGoal (← c.applyGen m ``hstars_simpl_cancel)
  catch _ =>
    replaceMainGoal (← c.applyGen (← getMainGoal) ``hstars_simpl_keep)

def hstarsSimplPost : TacticM Unit := do
  evalTactic (← `(tactic|
    (simp -failIfUnchanged only [XsimplParams.hstar_hempty_l,
       XsimplParams.hstar_hempty_r, XsimplParams.hstar_assoc, star_post_empty,
       XsimplParams.hwand_hempty_l]
     try apply XsimplParams.himpl_refl)))

/-- `t`를 실패할 때까지 주 목표에 반복합니다(Coq의 `repeat`). -/
partial def repeatMain (t : TacticM Unit) : TacticM Unit := do
  if ← tryTactic t then repeatMain t

scoped elab "hstars_simpl" : tactic => focus do
  hstarsSimplStart
  repeatMain hstarsSimplStep
  hstarsSimplPost

scoped elab "hstars_simpl_start" : tactic => focus hstarsSimplStart
scoped elab "hstars_simpl_step" : tactic => focus hstarsSimplStep
scoped elab "hstars_simpl_post" : tactic => focus hstarsSimplPost

section XsimplSetup

open XsimplParams

variable {hprop : Type} [XsimplParams hprop]
```,
  // 전이 보조정리
  "xpull_protect": ```lean
theorem xpull_protect (H1 H2 : hprop) :
    H1 ==> protect H2 →
    H1 ==> H2 := by
  exact id

theorem xsimpl_start (H1 H2 : hprop) :
    Xsimpl (\[], \[], (H1 \* \[])) (\[], \[], (H2 \* \[])) →
    H1 ==> H2 := by
  intro M; simp only [Xsimpl] at M; rew_heap at M; exact M
-- 참고: 이 보조정리를 적용한 뒤 `hstar_assoc`로 고쳐 쓰기를 반복합니다.
```,
  "xsimpl_l_start": ```lean
-- Coq의 `introv M`과 `destruct HR as [[Hra Hrg] Hrt]`, `unfolds Xsimpl`
set_option hygiene false in
scoped macro "xsimpl_l_start " M:ident : tactic =>
  `(tactic| (intro $M:ident; obtain ⟨Hra, Hrg, Hrt⟩ := HR; simp only [Xsimpl] at *))

set_option hygiene false in
scoped macro "xsimpl_l_start' " M:ident : tactic =>
  `(tactic| (xsimpl_l_start $M; refine himpl_trans _ _ _ ?_ $M; hstars_simpl))

theorem xsimpl_l_hempty (Hla Hlw Hlt : hprop) (HR : hprop × hprop × hprop) :
    Xsimpl (Hla, Hlw, Hlt) HR →
    Xsimpl (Hla, Hlw, (\[] \* Hlt)) HR := by
  xsimpl_l_start' M

theorem xsimpl_l_hpure (P : Prop) (Hla Hlw Hlt : hprop) (HR : hprop × hprop × hprop) :
    (P → Xsimpl (Hla, Hlw, Hlt) HR) →
    Xsimpl (Hla, Hlw, (\[P] \* Hlt)) HR := by
  xsimpl_l_start M
  rw [hstars_pick_3]; exact himpl_hstar_hpure_l _ _ _ M

theorem xsimpl_l_hexists {A : Type} (J : A → hprop) (Hla Hlw Hlt : hprop)
    (HR : hprop × hprop × hprop) :
    (∀ x, Xsimpl (Hla, Hlw, (J x \* Hlt)) HR) →
    Xsimpl (Hla, Hlw, (hexists J \* Hlt)) HR := by
  xsimpl_l_start M
  rw [hstars_pick_3, hstar_hexists]
  apply himpl_hexists_l; intro x
  rw [← hstars_pick_3]; exact M x

theorem xsimpl_l_acc_wand (H Hla Hlw Hlt : hprop) (HR : hprop × hprop × hprop) :
    Xsimpl (Hla, (H \* Hlw), Hlt) HR →
    Xsimpl (Hla, Hlw, (H \* Hlt)) HR := by
  xsimpl_l_start' M

theorem xsimpl_l_acc_other (H Hla Hlw Hlt : hprop) (HR : hprop × hprop × hprop) :
    Xsimpl ((H \* Hla), Hlw, Hlt) HR →
    Xsimpl (Hla, Hlw, (H \* Hlt)) HR := by
  xsimpl_l_start' M
```,
  "xsimpl_l_cancel_hwand_hempty": ```lean
theorem xsimpl_l_cancel_hwand_hempty (H2 Hla Hlw Hlt : hprop) (HR : hprop × hprop × hprop) :
    Xsimpl (Hla, Hlw, (H2 \* Hlt)) HR →
    Xsimpl (Hla, ((\[] \-* H2) \* Hlw), Hlt) HR := by
  xsimpl_l_start' M

theorem xsimpl_l_cancel_hwand (H1 H2 Hla Hlw Hlt : hprop) (HR : hprop × hprop × hprop) :
    Xsimpl (\[], Hlw, (Hla \* H2 \* Hlt)) HR →
    Xsimpl ((H1 \* Hla), ((H1 \-* H2) \* Hlw), Hlt) HR := by
  xsimpl_l_start' M; apply hwand_cancel

theorem xsimpl_l_cancel_qwand {A : Type} (x : A) (Q1 Q2 : A → hprop) (Hla Hlw Hlt : hprop)
    (HR : hprop × hprop × hprop) :
    Xsimpl (\[], Hlw, (Hla \* Q2 x \* Hlt)) HR →
    Xsimpl ((Q1 x \* Hla), ((Q1 \--* Q2) \* Hlw), Hlt) HR := by
  xsimpl_l_start' M
  rw [hstar_comm]; apply himpl_hstar_trans_l
  · apply qwand_specialize _ x
  · rw [hstar_comm]; apply hwand_cancel

theorem xsimpl_l_keep_wand (H Hla Hlw Hlt : hprop) (HR : hprop × hprop × hprop) :
    Xsimpl ((H \* Hla), Hlw, Hlt) HR →
    Xsimpl (Hla, (H \* Hlw), Hlt) HR := by
  xsimpl_l_start' M

theorem xsimpl_l_hwand_reorder (H1 H1' H2 Hla Hlw Hlt : hprop) (HR : hprop × hprop × hprop) :
    H1 = H1' →
    Xsimpl (Hla, ((H1' \-* H2) \* Hlw), Hlt) HR →
    Xsimpl (Hla, ((H1 \-* H2) \* Hlw), Hlt) HR := by
  intro E; subst E; exact id

theorem xsimpl_l_cancel_hwand_hstar (H1 H2 H3 Hla Hlw Hlt : hprop)
    (HR : hprop × hprop × hprop) :
    Xsimpl (Hla, Hlw, ((H2 \-* H3) \* Hlt)) HR →
    Xsimpl ((H1 \* Hla), (((H1 \* H2) \-* H3) \* Hlw), Hlt) HR := by
  xsimpl_l_start' M; rw [hwand_curry_eq]; apply hwand_cancel

theorem xsimpl_l_cancel_hwand_hstar_hempty (H2 H3 Hla Hlw Hlt : hprop)
    (HR : hprop × hprop × hprop) :
    Xsimpl (Hla, Hlw, ((H2 \-* H3) \* Hlt)) HR →
    Xsimpl (Hla, (((\[] \* H2) \-* H3) \* Hlw), Hlt) HR := by
  xsimpl_l_start' M
```,
  "xsimpl_r_start": ```lean
set_option hygiene false in
scoped macro "xsimpl_r_start " M:ident : tactic =>
  `(tactic| (intro $M:ident; obtain ⟨Hla, Hlw, Hlt⟩ := HL; simp only [Xsimpl] at *))

set_option hygiene false in
scoped macro "xsimpl_r_start' " M:ident : tactic =>
  `(tactic| (xsimpl_r_start $M; refine himpl_trans _ _ _ $M ?_; hstars_simpl))

theorem xsimpl_r_hempty (Hra Hrg Hrt : hprop) (HL : hprop × hprop × hprop) :
    Xsimpl HL (Hra, Hrg, Hrt) →
    Xsimpl HL (Hra, Hrg, (\[] \* Hrt)) := by
  xsimpl_r_start' M

theorem xsimpl_r_hwand_same (H Hra Hrg Hrt : hprop) (HL : hprop × hprop × hprop) :
    Xsimpl HL (Hra, Hrg, Hrt) →
    Xsimpl HL (Hra, Hrg, ((H \-* H) \* Hrt)) := by
  xsimpl_r_start' M; rw [hwand_equiv]; rew_heap; apply himpl_refl

theorem xsimpl_r_hpure (P : Prop) (Hra Hrg Hrt : hprop) (HL : hprop × hprop × hprop) :
    P →
    Xsimpl HL (Hra, Hrg, Hrt) →
    Xsimpl HL (Hra, Hrg, (\[P] \* Hrt)) := by
  intro HP; xsimpl_r_start' M; exact himpl_hempty_hpure _ HP

theorem xsimpl_r_hexists {A : Type} (x : A) (J : A → hprop) (Hra Hrg Hrt : hprop)
    (HL : hprop × hprop × hprop) :
    Xsimpl HL (Hra, Hrg, (J x \* Hrt)) →
    Xsimpl HL (Hra, Hrg, (hexists J \* Hrt)) := by
  xsimpl_r_start' M; exact himpl_hexists_r _ x _ _ (himpl_refl _)

theorem xsimpl_r_id {A : Type} (x X : A) (Hra Hrg Hrt : hprop) (HL : hprop × hprop × hprop) :
    (X = x) →
    Xsimpl HL (Hra, Hrg, Hrt) →
    Xsimpl HL (Hra, Hrg, (x ~> Id X \* Hrt)) := by
  intro E; subst E; xsimpl_r_start' M; rw [repr_id]
  exact himpl_hempty_hpure _ rfl

theorem xsimpl_r_id_unify {A : Type} (x : A) (Hra Hrg Hrt : hprop) (HL : hprop × hprop × hprop) :
    Xsimpl HL (Hra, Hrg, Hrt) →
    Xsimpl HL (Hra, Hrg, (x ~> Id x \* Hrt)) := by
  intro M; exact xsimpl_r_id x x Hra Hrg Hrt HL rfl M

theorem xsimpl_r_keep (H Hra Hrg Hrt : hprop) (HL : hprop × hprop × hprop) :
    Xsimpl HL ((H \* Hra), Hrg, Hrt) →
    Xsimpl HL (Hra, Hrg, (H \* Hrt)) := by
  xsimpl_r_start' M
```,
  "xsimpl_r_hgc_or_htop": ```lean
-- `H`는 `\GC`나 `\Top`이어야 함
theorem xsimpl_r_hgc_or_htop (H Hra Hrg Hrt : hprop) (HL : hprop × hprop × hprop) :
    Xsimpl HL (Hra, (H \* Hrg), Hrt) →
    Xsimpl HL (Hra, Hrg, (H \* Hrt)) := by
  xsimpl_r_start' M

theorem xsimpl_r_htop_replace_hgc (Hra Hrg Hrt : hprop) (HL : hprop × hprop × hprop) :
    Xsimpl HL (Hra, (\Top \* Hrg), Hrt) →
    Xsimpl HL (Hra, (\GC \* Hrg), (\Top \* Hrt)) := by
  xsimpl_r_start' M; apply himpl_hgc_r; xaffine

theorem xsimpl_r_hgc_drop (Hra Hrg Hrt : hprop) (HL : hprop × hprop × hprop) :
    Xsimpl HL (Hra, Hrg, Hrt) →
    Xsimpl HL (Hra, Hrg, (\GC \* Hrt)) := by
  xsimpl_r_start' M; apply himpl_hgc_r; xaffine

theorem xsimpl_r_htop_drop (Hra Hrg Hrt : hprop) (HL : hprop × hprop × hprop) :
    Xsimpl HL (Hra, Hrg, Hrt) →
    Xsimpl HL (Hra, Hrg, (\Top \* Hrt)) := by
  xsimpl_r_start' M; apply himpl_htop_r
```,
  "xsimpl_lr_start": ```lean
set_option hygiene false in
scoped macro "xsimpl_lr_start " M:ident : tactic =>
  `(tactic| (intro $M:ident; simp only [Xsimpl] at *; rew_heap at *))

set_option hygiene false in
scoped macro "xsimpl_lr_start' " M:ident : tactic =>
  `(tactic| (xsimpl_lr_start $M; hstars_simpl;
             try (refine himpl_trans _ _ _ $M ?_; hstars_simpl)))

theorem xsimpl_lr_cancel_same (H Hla Hlw Hlt Hra Hrg Hrt : hprop) :
    Xsimpl (Hla, Hlw, Hlt) (Hra, Hrg, Hrt) →
    Xsimpl ((H \* Hla), Hlw, Hlt) (Hra, Hrg, (H \* Hrt)) := by
  xsimpl_lr_start' M

theorem xsimpl_lr_cancel_htop (H Hla Hlw Hlt Hra Hrg Hrt : hprop) :
    Xsimpl (Hla, Hlw, Hlt) (Hra, (\Top \* Hrg), Hrt) →
    Xsimpl ((H \* Hla), Hlw, Hlt) (Hra, (\Top \* Hrg), Hrt) := by
  xsimpl_lr_start M
  rw [hstar_comm_assoc Hra] at *
  rw [← hstar_htop_htop]; rew_heap
  exact himpl_frame_lr _ _ _ _ (himpl_htop_r _) M

theorem xsimpl_lr_cancel_hgc (Hla Hlw Hlt Hra Hrg Hrt : hprop) :
    Xsimpl (Hla, Hlw, Hlt) (Hra, (\GC \* Hrg), Hrt) →
    Xsimpl ((\GC \* Hla), Hlw, Hlt) (Hra, (\GC \* Hrg), Hrt) := by
  xsimpl_lr_start M
  rw [hstar_comm_assoc Hra]
  conv => rhs; rw [← hstar_hgc_hgc]
  rew_heap
  apply himpl_frame_lr _ _ _ _ (himpl_refl _)
  refine himpl_trans _ _ _ M ?_; hstars_simpl

theorem xsimpl_lr_cancel_eq (H1 H2 Hla Hlw Hlt Hra Hrg Hrt : hprop) :
    (H1 = H2) →
    Xsimpl (Hla, Hlw, Hlt) (Hra, Hrg, Hrt) →
    Xsimpl ((H1 \* Hla), Hlw, Hlt) (Hra, Hrg, (H2 \* Hrt)) := by
  intro E; subst E; apply xsimpl_lr_cancel_same

theorem xsimpl_lr_cancel_eq_repr {A : Type} (p : A) (E1 E2 : A → hprop)
    (Hla Hlw Hlt Hra Hrg Hrt : hprop) :
    E1 = E2 →
    Xsimpl (Hla, Hlw, Hlt) (Hra, Hrg, Hrt) →
    Xsimpl (((p ~> E1) \* Hla), Hlw, Hlt) (Hra, Hrg, ((p ~> E2) \* Hrt)) := by
  intro M; subst M; apply xsimpl_lr_cancel_same

theorem xsimpl_lr_hwand (H1 H2 Hla : hprop) :
    Xsimpl (\[], \[], (H1 \* Hla)) (\[], \[], H2 \* \[]) →
    Xsimpl (Hla, \[], \[]) ((H1 \-* H2) \* \[], \[], \[]) := by
  xsimpl_lr_start' M
  rw [hwand_equiv]
  refine himpl_trans _ _ _ ?_ M; hstars_simpl

theorem xsimpl_lr_hwand_hfalse (Hla H1 : hprop) :
    Xsimpl (Hla, \[], \[]) ((\[False] \-* H1) \* \[], \[], \[]) := by
  simp only [Xsimpl]; rew_heap
  rw [hwand_equiv]
  apply himpl_hstar_hpure_l; intro h; exact h.elim

theorem xsimpl_lr_qwand {A : Type} (Q1 Q2 : A → hprop) (Hla : hprop) :
    (∀ x, Xsimpl (\[], \[], (Q1 x \* Hla)) (\[], \[], Q2 x \* \[])) →
    Xsimpl (Hla, \[], \[]) ((Q1 \--* Q2) \* \[], \[], \[]) := by
  xsimpl_lr_start M
  rw [qwand_equiv]; intro x
  have M := M x; rew_heap at M; exact M

theorem xsimpl_lr_qwand_unit (Q1 Q2 : Unit → hprop) (Hla : hprop) :
    Xsimpl (\[], \[], (Q1 () \* Hla)) (\[], \[], (Q2 () \* \[])) →
    Xsimpl (Hla, \[], \[]) ((Q1 \--* Q2) \* \[], \[], \[]) := by
  intro M; apply xsimpl_lr_qwand; intro x; cases x; exact M

theorem xsimpl_lr_hforall {A : Type} (J : A → hprop) (Hla : hprop) :
    (∀ x, Xsimpl (\[], \[], Hla) (\[], \[], J x \* \[])) →
    Xsimpl (Hla, \[], \[]) ((hforall J) \* \[], \[], \[]) := by
  xsimpl_lr_start M
  apply himpl_hforall_r; intro x
  have M := M x; rew_heap at M; exact M

theorem himpl_lr_refl (Hla : hprop) :
    Xsimpl (Hla, \[], \[]) (Hla, \[], \[]) := by
  simp only [Xsimpl]; hstars_simpl

theorem himpl_lr_qwand_unify {A : Type} (Q : A → hprop) (Hla : hprop) :
    Xsimpl (Hla, \[], \[]) ((Q \--* (Q \*+ Hla)) \* \[], \[], \[]) := by
  simp only [Xsimpl]; hstars_simpl; rw [qwand_equiv]; exact qimpl_refl _

theorem himpl_lr_htop (Hla Hrg : hprop) :
    Xsimpl (\[], \[], \[]) (\[], Hrg, \[]) →
    Xsimpl (Hla, \[], \[]) (\[], (\Top \* Hrg), \[]) := by
  xsimpl_lr_start M
  rw [← hstar_hempty_l Hla]
  apply himpl_hstar_trans_l _ _ _ _ M; hstars_simpl; apply himpl_htop_r

theorem himpl_lr_hgc (Hla Hrg : hprop) :
    haffine Hla →
    Xsimpl (\[], \[], \[]) (\[], Hrg, \[]) →
    Xsimpl (Hla, \[], \[]) (\[], (\GC \* Hrg), \[]) := by
  intro N; xsimpl_lr_start M
  rw [← hstar_hempty_l Hla]
  apply himpl_hstar_trans_l _ _ _ _ M; hstars_simpl; exact himpl_hgc_r _ N

theorem xsimpl_lr_exit_nogc (Hla Hra : hprop) :
    Hla ==> Hra →
    Xsimpl (Hla, \[], \[]) (Hra, \[], \[]) := by
  intro M; simp only [Xsimpl]; hstars_simpl; exact M

theorem xsimpl_lr_exit (Hla Hra Hrg : hprop) :
    Hla ==> Hra \* Hrg →
    Xsimpl (Hla, \[], \[]) (Hra, Hrg, \[]) := by
  intro M; simp only [Xsimpl]; hstars_simpl; rw [hstar_comm]; exact M
```,
  "xsimpl_flip_acc_l": ```lean
theorem xsimpl_flip_acc_l (Hla Hra Hla' Hrg : hprop) :
    Hla = Hla' →
    Xsimpl (Hla', \[], \[]) (Hra, Hrg, \[]) →
    Xsimpl (Hla, \[], \[]) (Hra, Hrg, \[]) := by
  intro E1; subst E1; exact id

theorem xsimpl_flip_acc_r (Hla Hra Hra' Hrg : hprop) :
    Hra = Hra' →
    Xsimpl (Hla, \[], \[]) (Hra', Hrg, \[]) →
    Xsimpl (Hla, \[], \[]) (Hra, Hrg, \[]) := by
  intro E1; subst E1; exact id

end XsimplSetup

/-- 주 목표가 `Xsimpl (Hla, Hlw, Hlt) (Hra, Hrg, Hrt)`일 때 그 성분들 -/
structure XGoal where
  c : XCtx
  hla : Expr
  hlw : Expr
  hlt : Expr
  hra : Expr
  hrg : Expr
  hrt : Expr

def triple? (e : Expr) : Option (Expr × Expr × Expr) :=
  if e.isAppOfArity ``Prod.mk 4 && (e.getArg! 3).isAppOfArity ``Prod.mk 4 then
    some (e.getArg! 2, (e.getArg! 3).getArg! 2, (e.getArg! 3).getArg! 3)
  else none

def getXGoal : TacticM XGoal := withMainContext do
  let t := (← instantiateMVars (← (← getMainGoal).getType)).cleanupAnnotations
  unless t.isAppOfArity ``Xsimpl 4 do throwError "not an `Xsimpl` goal"
  let some (hla, hlw, hlt) := triple? (t.getArg! 2) | throwError "not an `Xsimpl` goal"
  let some (hra, hrg, hrt) := triple? (t.getArg! 3) | throwError "not an `Xsimpl` goal"
  let c ← XCtx.ofHProp (t.getArg! 0)
  return { c, hla, hlw, hlt, hra, hrg, hrt }

/-- 주 목표에 일반형 보조정리를 적용합니다. -/
def applyMain (c : XCtx) (lem : Name) (args : Array (Option Expr) := #[]) : TacticM Unit :=
  withMainContext do
    replaceMainGoal (← c.applyGen (← getMainGoal) lem args)

/-- 주 목표에서 변수나 가설 하나를 도입합니다. -/
def introMain (n : Name) : TacticM Unit := withMainContext do
  let (_, g) ← (← getMainGoal).intro n
  replaceMainGoal [← concretizeGoal g]

/-- 주 목표를 등식 증명 `eq`로 고쳐 씁니다. -/
def rewriteMain (eq : Expr) : TacticM Unit := withMainContext do
  replaceMainGoal [← rewriteNoAssign (← getMainGoal) eq]

/-- 람다식의 매개변수 이름(없으면 `x`) -/
def binderNameOf (J : Expr) : Name :=
  if J.isLambda then J.bindingName! else `x

/-- 대안들을 차례로 시도해 처음 성공한 것을 택합니다(Ltac의 `first`와
    `match`의 되추적). 실패한 대안의 효과는 되돌립니다. -/
def firstAlt : List (TacticM Unit) → TacticM Unit
  | [] => throwError "no alternative applies"
  | t :: ts => try t catch _ => firstAlt ts

def guardM (b : Bool) : TacticM Unit := unless b do throwError "guard"

section XsimplSetup

open XsimplParams

variable {hprop : Type} [XsimplParams hprop]
```,
  // 상쇄할 가설을 고르는 보조정리
  "xsimpl_pick_lemma": ```lean
theorem xsimpl_pick_lemma (Hla1 Hla2 Hlw Hlt : hprop) (HR : hprop × hprop × hprop) :
    Hla1 = Hla2 →
    Xsimpl (Hla2, Hlw, Hlt) HR →
    Xsimpl (Hla1, Hlw, Hlt) HR := by
  intro M; subst M; exact id

end XsimplSetup

/-- `xsimpl_pick i`: `Hla`의 `i`번째 원소를 맨 앞으로 옮깁니다. -/
def xsimplPick (i : HstarsIdx) : TacticM Unit := withMainContext do
  let x ← getXGoal
  let [e, m] ← x.c.applyGen (← getMainGoal) ``xsimpl_pick_lemma | throwError "xsimpl_pick"
  x.c.applyPick e x.hla i
  replaceMainGoal [← concretizeGoal m]

scoped elab "xsimpl_pick " i:num : tactic => focus <| xsimplPick (.nth i.getNat)

/-- 목표의 힙 술어 타입으로 항을 elaborate합니다. -/
def elabHProp (stx : Syntax) : TacticM Expr := withMainContext do
  let x ← getXGoal
  let e ← Term.elabTermEnsuringType stx x.c.hprop
  Term.synthesizeSyntheticMVarsNoPostponing
  instantiateMVars e
```,
  "xsimpl_pick_st": ```lean
/-- `xsimpl_pick_st f`: `Hla`에서 `f Hi`가 참인 첫 `Hi`를 맨 앞으로 옮깁니다. -/
def xsimplPickSt (f : Expr → TacticM Bool) : TacticM Unit := do
  let x ← getXGoal
  hstarsSearch x.c x.hla fun i H => do
    unless ← f H do throwError "xsimpl_pick_st"
    xsimplPick i
```,
  "xsimpl_pick_syntactically": ```lean
/-- `xsimpl_pick_syntactically H`: 구문적으로 같은지만 봅니다. -/
def xsimplPickSyntactically (H : Expr) : TacticM Unit := do
  let H ← instantiateMVars H
  xsimplPickSt fun H' => return H' == H

scoped elab "xsimpl_pick_syntactically " H:term:max : tactic => do
  xsimplPickSyntactically (← concretize (← elabHProp H))
```,
  "xsimpl_pick_unifiable": ```lean
/-- `H`와 `Hla`의 원소 `H'`를 단일화합니다. Coq의 `unify`는 `Global Opaque`인
    상수(`qwand` 등)도 펼치지만(`TransparentState.full`), Lean의 `[irreducible]`은
    기본 투명도의 `isDefEq`를 막습니다. 그래서 기본 투명도로 맞지 않으면 모든
    정의를 펼쳐(`.all`) 다시 시도하고, 그렇게 맞은 원소는 목표에서 `H`로 바꿔
    적어(정의상 같습니다) 뒤따르는 보조정리가 기본 투명도로 맞게 합니다. -/
def unifyHlaItem (H H' : Expr) : TacticM Bool := withMainContext do
  if ← isDefEq H H' then return true
  unless ← withTransparency .all (isDefEq H H') do return false
  let g ← getMainGoal
  let x ← getXGoal
  let H ← instantiateMVars H
  let H' ← instantiateMVars H'
  let hla := (← instantiateMVars x.hla).replace fun e => if e == H' then some H else none
  let t := (← instantiateMVars (← g.getType)).cleanupAnnotations
  let l := t.getArg! 2
  let l := mkAppN l.getAppFn (l.getAppArgs.set! 2 hla)
  replaceMainGoal [← g.replaceTargetDefEq (mkAppN t.getAppFn (t.getAppArgs.set! 2 l))]
  return true

/-- `xsimpl_pick_unifiable H`: `H`와 단일화(unify)되는 첫 원소를 찾습니다. -/
def xsimplPickUnifiable (H : Expr) : TacticM Unit := do
  let x ← getXGoal
  hstarsSearch x.c x.hla fun i H' => do
    unless ← unifyHlaItem H H' do throwError "xsimpl_pick_unifiable"
    xsimplPick i

scoped elab "xsimpl_pick_unifiable " H:term:max : tactic => do
  xsimplPickUnifiable (← concretize (← elabHProp H))
```,
  "xsimpl_pick_same": ```lean
/-- `xsimpl_pick_same H`: `xsimpl`이 기본으로 쓰는 쪽 -/
def xsimplPickSame (H : Expr) : TacticM Unit :=
  xsimplPickUnifiable H

scoped elab "xsimpl_pick_same " H:term:max : tactic => do
  xsimplPickSame (← concretize (← elabHProp H))
```,
  "xsimpl_pick_applied": ```lean
/-- `xsimpl_pick_applied Q`: `Q _` 꼴의 첫 원소를 찾습니다. -/
def xsimplPickApplied (Q : Expr) : TacticM Unit := do
  let Q ← instantiateMVars Q
  xsimplPickSt fun H' => return H'.isApp && H'.appFn! == Q

scoped elab "xsimpl_pick_applied " Q:term:max : tactic => withMainContext do
  let Q ← Term.elabTerm Q none
  Term.synthesizeSyntheticMVarsNoPostponing
  xsimplPickApplied (← concretize Q)
```,
  "repr_get_predicate": ```lean
/-- `repr_get_predicate H`: `p ~> R _ … _`에서 `R`을 꺼냅니다. -/
def reprGetPredicate (H : Expr) : MetaM (Option Expr) := do
  let H ← instantiateMVars H
  if H.isAppOfArity ``repr 4 then return some (H.getArg! 2).getAppFn
  return none
```,
  "xsimpl_pick_repr": ```lean
/-- `xsimpl_pick_repr H`: `H`가 `p ~> R _`일 때 같은 `p`와 `R`의 원소를
    찾습니다. -/
def xsimplPickRepr (H : Expr) : TacticM Unit := do
  let H ← instantiateMVars H
  unless H.isAppOfArity ``repr 4 do throwError "xsimpl_pick_repr"
  let p := H.getArg! 3
  let some R ← reprGetPredicate H | throwError "xsimpl_pick_repr"
  xsimplPickSt fun H' => do
    unless H'.isAppOfArity ``repr 4 && H'.getArg! 3 == p do return false
    return (← reprGetPredicate H') == some R
```,
  // 택틱의 시작과 종료
  "xsimpl_handle_qimpl": ```lean
-- Coq의 `Opaque Xsimpl`
attribute [irreducible] Xsimpl

/-- 목표가 `qimpl`(일반형이나, 이름이 `qimpl`인 구체형)이면 그 두 인자 -/
def qimpl? (t : Expr) : Option (Expr × Expr) :=
  match t.getAppFn with
  | .const n _ =>
    if n == ``qimpl || n.componentsRev.head? == some `qimpl then
      let args := t.getAppArgs
      if args.size ≥ 2 then some (args[args.size - 2]!, args[args.size - 1]!) else none
    else none
  | _ => none

def xsimplHandleQimpl : TacticM Unit := withMainContext do
  cleanMainGoal
  let g ← getMainGoal
  let t ← instantiateMVars (← g.getType)
  if let some (_, Q2) := qimpl? t then
    if Q2.isMVar then
      let c ← XCtx.ofGoal g
      replaceMainGoal (← c.applyGen g ``qimpl_refl)
    else
      let (r, g') ← g.intro `r
      let isUnit ← g'.withContext do
        return (← whnfR (← inferType (mkFVar r))).isConstOf ``Unit
      if isUnit then
        let gs ← g'.cases r
        replaceMainGoal (gs.toList.map (·.mvarId))
      else
        replaceMainGoal [g']
    return
  let c ← XCtx.ofGoal g
  if let some (_, H2) ← c.himpl? t then
    if H2.isMVar then
      replaceMainGoal (← c.applyGen g ``XsimplParams.himpl_refl)
    return
  if t.isAppOfArity ``Eq 3 then
    if !(← isDefEq (t.getArg! 0) c.hprop) then
      evalTactic (← `(tactic| funext x))
      let g ← getMainGoal
      replaceMainGoal (← c.applyGen g ``XsimplParams.himpl_antisym)
    else
      replaceMainGoal (← c.applyGen g ``XsimplParams.himpl_antisym)
    return
  throwError "not a goal for xsimpl/xpull"

/-- 주 목표 각각에 `t`를 실행합니다(Ltac의 `t1; t2`에서 `t2` 쪽). -/
def onAllGoals (t : TacticM Unit) : TacticM Unit := do
  let gs ← getGoals
  let mut acc := #[]
  for g in gs do
    if ← g.isAssigned then continue
    setGoals [g]
    t
    acc := acc ++ (← getGoals)
  setGoals acc.toList

def xsimplIntro : TacticM Unit := withMainContext do
  let g ← getMainGoal
  let c ← XCtx.ofGoal g
  replaceMainGoal (← c.applyGen g ``xsimpl_start)

def xpullStart : TacticM Unit := do
  markMain
  evalTactic (← `(tactic| intros))
  xsimplHandleQimpl
  onAllGoals do
    let g ← getMainGoal
    let c ← XCtx.ofGoal g
    replaceMainGoal (← c.applyGen g ``xpull_protect)
    xsimplIntro

def xsimplStart : TacticM Unit := do
  markMain
  evalTactic (← `(tactic| intros))
  xsimplHandleQimpl
  onAllGoals xsimplIntro

/-- `xsimpl_clean`: 양변에서 `\* \[]`를 지우고 힌트 가설을 버립니다. -/
def xsimplClean : TacticM Unit := withMainContext do
  let g ← getMainGoal
  match ← observing? (XCtx.ofGoal g) with
  | some c =>
    let g ← c.removeEmptyHeapsSide false g
    let g ← c.removeEmptyHeapsSide true g
    replaceMainGoal [g]
  | none => pure ()
  xsimplHintRemove

/-- `xsimpl_generalize`: 모순인 목표를 닫고(`tryfalse`), 표시 뒤에 도입된
    가설을 목표로 되돌립니다. 명제가 아니고 목표가 의존하지 않는 가설은
    버립니다. -/
def xsimplGeneralize : TacticM Unit := do
  evalTactic (← `(tactic| try contradiction))
  onAllGoals do
    replaceMainGoal [← genUntilMarkCore true (← getMainGoal)]

def xsimplPost : TacticM Unit := onAllGoals do
  xsimplClean
  xsimplGeneralize

def xpullPost : TacticM Unit := onAllGoals do
  xsimplClean
  let g ← getMainGoal
  replaceMainGoal [← g.withContext (g.deltaTarget (· == ``protect))]
  xsimplGeneralize
```,
  // 단계에 쓰이는 보조 함수
  "단계에 쓰이는 보조 함수 1": [
`xsimpl_lr_cancel_eq_repr_post`는 `E₁`과 `E₂`가 같은 머리 기호, 즉 같은 표현 술어 `R`을 공유하는 경우에 `p ~> E₁`을 `p ~> E₂`와 상쇄하면서 생기는 `E₁ = E₂` 꼴의 목표를 단순화하기 위한 것입니다.
],
  "xsimpl_lr_cancel_eq_repr_post": ```lean
/-- `xsimpl_lr_cancel_eq_repr_post`: `p ~> E1`과 `p ~> E2`를 상쇄할 때 생기는
    `E1 = E2`를 단순화합니다. 나중에 레코드에 맞게 다듬어집니다. -/
scoped syntax (name := xsimplLrCancelEqReprPost) "xsimpl_lr_cancel_eq_repr_post" : tactic

macro_rules
  | `(tactic| xsimpl_lr_cancel_eq_repr_post) => `(tactic| (try congr 1) <;> try rfl)
```,
  "단계에 쓰이는 보조 함수 2": [
`xsimplRHexistsApply`는 `xsimpl_r_hexists`를 적용하는 함수로, 존재 양화의 인스턴스화를 지정하는 힌트가 있으면 그것을 활용합니다(위의 힌트 절을 참고하세요). `xsimpl x₁ … xₙ`의 인자는 이 단계에 와서야 존재 양화사가 기대하는 타입으로 elaborate되고, elaborate되지 않으면 다음 존재 양화사에 쓰입니다.
],
  "xsimpl_r_hexists_apply": ```lean
/-- `xsimpl`의 설정: 마법 지팡이를 상쇄할지, 그리고 아직 쓰지 않은 힌트
    (`_`는 `none`)의 목록 -/
structure XsimplCfg where
  cancelWands : Bool := true
  hints : IO.Ref (List (Option Syntax))

def XsimplCfg.default : IO XsimplCfg := do
  return { hints := ← IO.mkRef [] }

/-- `xsimpl_r_hexists_apply`: 우변의 `\exists x, J x`에서 `x`를 정합니다.
    힌트가 있고 그 타입이 맞으면 힌트를 쓰고, 아니면 메타변수를 둡니다.
    힌트는 `xsimpl x₁ x₂ …`의 인자이거나 `Hint` 가설에 든 값입니다. -/
def xsimplRHexistsApply (cfg : XsimplCfg) : TacticM Unit := withMainContext do
  let x ← getXGoal
  let c := x.c
  let some (.hstar, #[H, _]) ← c.view x.hrt | throwError "xsimpl_r_hexists_apply"
  let some (.hexists, #[A, J]) ← c.view H | throwError "xsimpl_r_hexists_apply"
  let plain : TacticM Unit := do
    let w ← mkFreshExprMVar A (userName := binderNameOf J)
    applyMain c ``xsimpl_r_hexists #[none, some w]
  let hints ← cfg.hints.get
  match hints with
  | some stx :: rest =>
    cfg.hints.set rest
    try
      let w ← Term.elabTermEnsuringType stx A
      Term.synthesizeSyntheticMVarsNoPostponing
      applyMain c ``xsimpl_r_hexists #[none, some w]
    catch _ =>
      cfg.hints.set hints
      plain
  | none :: rest =>
    cfg.hints.set rest
    plain
  | [] =>
    let fromHyp : TacticM Unit := do
      let s ← saveState
      let some w ← xsimplHintNext? | throwError "no hint"
      unless ← Lean.Elab.Tactic.withMainContext (isDefEq (← inferType w) A) do
        s.restore; throwError "hint type"
      applyMain c ``xsimpl_r_hexists #[none, some w]
    fromHyp <|> plain
```,
  "단계에 쓰이는 보조 함수 3": [
`xsimpl_hook`은 특정 종류의 힙 술어(예를 들어 `hsingle`)의 상쇄를 처리하도록 다른 장에서 `macro_rules`나 `elab_rules`로 규칙을 덧붙일 수 있는 택틱입니다. 규칙은 목표 `Xsimpl …`의 우변 맨 앞 항목을 보고 판단합니다. 기본 규칙은 실패합니다.
],
  "xsimpl_hook": ```lean
/-- `xsimpl_hook`: 특정한 꼴의 힙 술어(예: `hsingle`)를 상쇄하도록 다른 장에서
    `elab_rules`로 확장합니다. 기본으로는 실패합니다. -/
scoped syntax (name := xsimplHook) "xsimpl_hook" : tactic

macro_rules
  | `(tactic| xsimpl_hook) => `(tactic| fail "xsimpl_hook")
```,
  // 택틱의 단계
  "xsimpl_hwand_hstars_l": ```lean
def xsimplHwandHstarsL : TacticM Unit := withMainContext do
  let x ← getXGoal
  let c := x.c
  let some (.hstar, #[W, _]) ← c.view x.hlw | throwError "xsimpl_hwand_hstars_l"
  let some (.hwand, #[H1s, _]) ← c.view W | throwError "xsimpl_hwand_hstars_l"
  hstarsSearch c H1s fun i H => do
    let [e, m] ← c.applyGen (← getMainGoal) ``xsimpl_l_hwand_reorder
      | throwError "xsimpl_hwand_hstars_l"
    c.applyPick e H1s i
    replaceMainGoal [← concretizeGoal m]
    if ← c.isOp .hempty H then
      applyMain c ``xsimpl_l_cancel_hwand_hstar_hempty
    else
      xsimplPickSame H
      applyMain c ``xsimpl_l_cancel_hwand_hstar

def xsimplStepL (cfg : XsimplCfg) : TacticM Unit := withMainContext do
  let x ← getXGoal
  let c := x.c
  match ← c.view x.hlt with
  | some (.hstar, #[H, Hlt]) =>
    match ← c.view H with
    | some (.hempty, _) => applyMain c ``xsimpl_l_hempty
    | some (.hpure, _) => applyMain c ``xsimpl_l_hpure; introMain `H
    | some (.hstar, #[H1, H2]) =>
      rewriteMain (← mkAppOptM ``XsimplParams.hstar_assoc
        #[some c.hprop, some c.inst, some H1, some H2, some Hlt])
    | some (.hexists, #[_, J]) => applyMain c ``xsimpl_l_hexists; introMain (binderNameOf J)
    | some (.hwand, _) => applyMain c ``xsimpl_l_acc_wand
    | some (.qwand, _) => applyMain c ``xsimpl_l_acc_wand
    | _ => applyMain c ``xsimpl_l_acc_other
  | _ =>
    guardM (← c.isOp .hempty x.hlt)
    let some (.hstar, #[W, _]) ← c.view x.hlw | throwError "xsimpl_step_l"
    let keep := applyMain c ``xsimpl_l_keep_wand
    match ← c.view W with
    | some (.hwand, #[H1, _]) =>
      let cancelOrKeep : TacticM Unit :=
        if cfg.cancelWands then
          firstAlt [do xsimplPickSame H1; applyMain c ``xsimpl_l_cancel_hwand, keep]
        else keep
      match ← c.view H1 with
      | some (.hempty, _) => applyMain c ``xsimpl_l_cancel_hwand_hempty
      | some (.hstar, _) => firstAlt [xsimplHwandHstarsL, cancelOrKeep]
      | _ => cancelOrKeep
    | some (.qwand, #[_, Q1, _]) =>
      if cfg.cancelWands then
        firstAlt [do xsimplPickApplied Q1; applyMain c ``xsimpl_l_cancel_qwand, keep]
      else keep
    | _ => throwError "xsimpl_step_l"

/-- `repeat (xsimpl_pick_same H; apply L)` -/
partial def xsimplHgcOrHtopCancel (item : Expr) (lem : Name) : TacticM Unit := do
  let ok ← tryTactic do
    let x ← getXGoal
    xsimplPickSame item
    applyMain x.c lem
  if ok then xsimplHgcOrHtopCancel item lem

def xsimplHgcOrHtopStep : TacticM Unit := withMainContext do
  let x ← getXGoal
  let c := x.c
  let some (.hstar, #[H, _]) ← c.view x.hrt | throwError "xsimpl_hgc_or_htop_step"
  let isGC ← c.isOp .hgc H
  let isTop ← c.isOp .htop H
  let gc ← concretize (← c.mkOp .hgc #[])
  let top ← concretize (← c.mkOp .htop #[])
  let (rg, _) ← c.hstars x.hrg
  let rgEmpty ← c.isOp .hempty x.hrg
  let rgIs (op : HeapOp) : TacticM Bool := do
    return rg.size == 1 && (← c.isOp .hempty (← c.hstars x.hrg).1.back!) == false
      && (← c.isOp op rg[0]!) && (← c.hstars x.hrg).2
  if rgEmpty && isGC then
    applyMain c ``xsimpl_r_hgc_or_htop
    xsimplHgcOrHtopCancel gc ``xsimpl_lr_cancel_hgc
  else if rgEmpty && isTop then
    applyMain c ``xsimpl_r_hgc_or_htop
    xsimplHgcOrHtopCancel gc ``xsimpl_lr_cancel_htop
    xsimplHgcOrHtopCancel top ``xsimpl_lr_cancel_htop
  else if (← rgIs .hgc) && isTop then
    applyMain c ``xsimpl_r_htop_replace_hgc
    xsimplHgcOrHtopCancel top ``xsimpl_lr_cancel_htop
  else if (← rgIs .hgc) && isGC then
    applyMain c ``xsimpl_r_hgc_drop
  else if (← rgIs .htop) && isGC then
    applyMain c ``xsimpl_r_hgc_drop
  else if (← rgIs .htop) && isTop then
    applyMain c ``xsimpl_r_htop_drop
  else
    throwError "xsimpl_hgc_or_htop_step"

def xsimplCancelSame (H : Expr) : TacticM Unit := do
  let x ← getXGoal
  xsimplPickSame H
  applyMain x.c ``xsimpl_lr_cancel_same

/-- `eapply L; [ xsimpl_lr_cancel_eq_repr_post | ]` -/
def applyCancelEq (c : XCtx) (lem : Name) : TacticM Unit := withMainContext do
  let gs ← c.applyGen (← getMainGoal) lem
  match gs with
  | e :: rest =>
    setGoals [e]
    evalTactic (← `(tactic| xsimpl_lr_cancel_eq_repr_post))
    let es ← getGoals
    setGoals (es ++ rest)
  | [] => setGoals []

def xsimplStepR : TacticM Unit := withMainContext do
  let x ← getXGoal
  let c := x.c
  guardM ((← c.isOp .hempty x.hlw) && (← c.isOp .hempty x.hlt))
  let some (.hstar, #[H, Hrt]) ← c.view x.hrt | throwError "xsimpl_step_r"
  let H ← instantiateMVars H
  let v ← c.view H
  firstAlt [
    evalTactic (← `(tactic| xsimpl_hook)),
    do guardM (v matches some (.hempty, _)); applyMain c ``xsimpl_r_hempty,
    do guardM (v matches some (.hpure, _)); applyMain c ``xsimpl_r_hpure,
    do
      let some (.hstar, #[H1, H2]) := v | throwError "no"
      rewriteMain (← mkAppOptM ``XsimplParams.hstar_assoc
        #[some c.hprop, some c.inst, some H1, some H2, some Hrt]),
    do
      let some (.hwand, #[H0, H0']) := v | throwError "no"
      -- `P`에 모순이 들어 있을 수 있으므로 `\[P] \-* …`는 상쇄하지 않음
      guardM !(← c.isOp .hpure H0)
      guardM ((← instantiateMVars H0') == (← instantiateMVars H0))
      applyMain c ``xsimpl_r_hwand_same,
    do guardM (v matches some (.hexists, _)); xsimplRHexistsApply (← XsimplCfg.default),
    do guardM (v matches some (.hgc, _)); xsimplHgcOrHtopStep,
    do guardM (v matches some (.htop, _)); xsimplHgcOrHtopStep,
    do guardM (H.isAppOf ``protect); applyMain c ``xsimpl_r_keep,
    do guardM !H.isMVar; xsimplCancelSame H,
    do
      guardM (H.isAppOfArity ``repr 4)
      xsimplPickRepr H
      applyCancelEq c ``xsimpl_lr_cancel_eq_repr,
    do
      guardM (H.isAppOfArity ``repr 4 && (H.getArg! 2).isAppOfArity ``Id 4)
      guardM !(← instantiateMVars (H.getArg! 3)).hasMVar
      applyMain c ``xsimpl_r_id,
    do
      guardM (H.isAppOfArity ``repr 4)
      let E ← instantiateMVars (H.getArg! 2)
      guardM !(← instantiateMVars (H.getArg! 3)).hasMVar
      guardM (E.isApp && E.appFn!.isMVar && E.appArg!.isMVar)
      applyMain c ``xsimpl_r_id_unify,
    applyMain c ``xsimpl_r_keep ]

def xsimplFlipAccL : TacticM Unit := withMainContext do
  let x ← getXGoal
  let [e, m] ← x.c.applyGen (← getMainGoal) ``xsimpl_flip_acc_l | throwError "xsimpl_flip_acc_l"
  hstarsFlip x.c e
  replaceMainGoal [← concretizeGoal m]

def xsimplFlipAccR : TacticM Unit := withMainContext do
  let x ← getXGoal
  let [e, m] ← x.c.applyGen (← getMainGoal) ``xsimpl_flip_acc_r | throwError "xsimpl_flip_acc_r"
  hstarsFlip x.c e
  replaceMainGoal [← concretizeGoal m]

def xsimplFlipAccLR : TacticM Unit := do
  xsimplFlipAccL
  xsimplFlipAccR

/-- 목표 전체에서 `H \* \[]`를 모두 `H`로 고쳐 씁니다(Coq의 `rew_heap` 대신). -/
partial def XCtx.removeEmptyHeapsAll (c : XCtx) (g : MVarId) : MetaM MVarId := do
  match ← c.removeEmptyHeapsFrom g (← instantiateMVars (← g.getType)) with
  | some g' => c.removeEmptyHeapsAll g'
  | none => return g

def xsimplStepLR : TacticM Unit := withMainContext do
  let x ← getXGoal
  let c := x.c
  guardM ((← c.isOp .hempty x.hlw) && (← c.isOp .hempty x.hlt) && (← c.isOp .hempty x.hrt))
  let hrgEmpty ← c.isOp .hempty x.hrg
  let hrgHead : Option HeapOp ← do
    match ← c.view x.hrg with
    | some (.hstar, #[G, _]) => pure ((← c.view G).map (·.1))
    | _ => pure none
  firstAlt [
    do
      guardM hrgEmpty
      firstAlt [
        do
          let some (.hstar, #[H1, T]) ← c.view x.hra | throwError "no"
          guardM (← c.isOp .hempty T)
          let H1 ← instantiateMVars H1
          let v ← c.view H1
          firstAlt [
            do
              guardM H1.isMVar
              replaceMainGoal [← c.removeEmptyHeapsAll (← getMainGoal)]
              applyMain c ``himpl_lr_refl,
            do
              let some (.qwand, #[_, _, Q2]) := v | throwError "no"
              guardM (← instantiateMVars Q2).isMVar
              applyMain c ``himpl_lr_qwand_unify,
            do
              let some (.hwand, #[P, _]) := v | throwError "no"
              let some (.hpure, #[F]) ← c.view P | throwError "no"
              guardM ((← instantiateMVars F).isConstOf ``False)
              applyMain c ``xsimpl_lr_hwand_hfalse,
            do
              guardM (v matches some (.hwand, _))
              xsimplFlipAccL; applyMain c ``xsimpl_lr_hwand,
            do
              let some (.qwand, #[A, _, _]) := v | throwError "no"
              xsimplFlipAccL
              if (← whnfR A).isConstOf ``Unit then
                applyMain c ``xsimpl_lr_qwand_unit
              else
                applyMain c ``xsimpl_lr_qwand; introMain `x,
            do
              let some (.hforall, #[_, J]) := v | throwError "no"
              xsimplFlipAccL; applyMain c ``xsimpl_lr_hforall; introMain (binderNameOf J) ],
        do guardM (← c.isOp .hempty x.hra); applyMain c ``himpl_lr_refl,
        do xsimplFlipAccLR; applyMain c ``xsimpl_lr_exit_nogc ],
    do guardM (hrgHead == some .htop); applyMain c ``himpl_lr_htop,
    do
      guardM (hrgHead == some .hgc)
      let gs ← c.applyGen (← getMainGoal) ``himpl_lr_hgc
      match gs with
      | a :: rest =>
        let a ← c.removeEmptyHeapsHaffine a
        setGoals [a]
        evalTactic (← `(tactic| xaffine))
        setGoals ((← getGoals) ++ rest)
      | [] => pure (),
    do xsimplFlipAccLR; applyMain c ``xsimpl_lr_exit ]

def xsimplStep (cfg : XsimplCfg) : TacticM Unit :=
  firstAlt [xsimplStepL cfg, xsimplStepR' cfg, xsimplStepLR]
where
  xsimplStepR' (cfg : XsimplCfg) : TacticM Unit := do
    -- 존재 한정 단계는 이 실행의 힌트를 씁니다.
    let x ← getXGoal
    match ← x.c.view x.hrt with
    | some (.hstar, #[H, _]) =>
      if (← x.c.view H) matches some (.hexists, _) then
        firstAlt [evalTactic (← `(tactic| xsimpl_hook)), xsimplRHexistsApply cfg]
      else xsimplStepR
    | _ => xsimplStepR
```,
  // 택틱 표기법
  "xpull_core": ```lean
/-- Coq의 `repeat`: 목표에 `t`를 실패할 때까지 반복하고, 생긴 목표마다
    다시 반복합니다. 한 번 실행에서 너무 많이 반복하면 멈춥니다. -/
partial def repeatAll (fuel : IO.Ref Nat) (t : TacticM Unit) : TacticM Unit :=
  onAllGoals do
    let n ← fuel.get
    if n == 0 then throwError "xsimpl: too many steps"
    fuel.set (n - 1)
    if ← tryTactic t then repeatAll fuel t

def xpullCore : TacticM Unit := do
  let cfg ← XsimplCfg.default
  xpullStart
  repeatAll (← IO.mkRef 100000) (xsimplStep cfg)
  xpullPost

scoped elab "xpull" : tactic => focus xpullCore

def xsimplCoreMode (cfg : XsimplCfg) : TacticM Unit := do
  xsimplStart
  repeatAll (← IO.mkRef 100000) (xsimplStep cfg)
  xsimplPost

/-- 마법 지팡이를 상쇄함 -/
def xsimplCore (hints : List (Option Syntax) := []) : TacticM Unit := do
  xsimplCoreMode { cancelWands := true, hints := ← IO.mkRef hints }

/-- 마법 지팡이를 상쇄하지 않음 -/
def xsimplNoCancelWand : TacticM Unit := do
  xsimplCoreMode { cancelWands := false, hints := ← IO.mkRef [] }

/-- `xsimpl x₁ … xₙ`: 우변의 존재 한정 변수를 왼쪽부터 차례로 `x₁`, …,
    `xₙ`으로 정합니다. 타입이 맞지 않는 힌트는 다음 존재 한정 변수에 씁니다.
    `_`는 그 변수를 메타변수로 남깁니다. -/
scoped syntax (name := xsimplTac) "xsimpl" (ppSpace colGt term:max)* : tactic

elab_rules : tactic
  | `(tactic| xsimpl $xs*) =>
    focus <| xsimplCore (xs.toList.map fun x => if x.raw.isOfKind ``Lean.Parser.Term.hole then none
      else some x.raw)

scoped elab "xsimpl_no_cancel_wand" : tactic => focus xsimplNoCancelWand

section XsimplSetup

open XsimplParams

variable {hprop : Type} [XsimplParams hprop]
```,
  // xchange 택틱
  "xchange_lemma": ```lean
theorem xchange_lemma (H1 H2 H3 H4 : hprop) :
    H1 ==> H2 →
    H3 ==> H1 \* (H2 \-* protect H4) →
    H3 ==> H4 := by
  intro M1 M2
  refine himpl_trans _ _ _ M2 ?_
  apply himpl_hstar_trans_l _ _ _ _ M1
  apply hwand_cancel

end XsimplSetup

/-- `xchange`의 수식어: 없음, `->`(등식을 함축으로), `<-`(등식을 거꾸로) -/
inductive XchangeModifier where
  | plain | eq | eqSym

/-- `L`을 인자를 모두 메타변수로 채워 적용하고(TLC의 `forwards`), 그 결과로
    `H1 ==> H2` 꼴의 함축을 만듭니다. 명제인 인자는 새 목표가 됩니다. -/
def xchangeBuildEntailment (c : XCtx) (modifier : XchangeModifier) (L : Syntax) :
    TacticM (Expr × List MVarId) := withMainContext do
  let K ← Term.elabTerm L none
  Term.synthesizeSyntheticMVarsNoPostponing
  let K ← instantiateMVars K
  let (mvs, _, ty) ← forallMetaTelescope (← instantiateMVars (← inferType K))
  let K := mkAppN K mvs
  let mut side := #[]
  for mv in mvs do
    if ← isProp (← inferType mv) then side := side.push mv.mvarId!
  let M ← match modifier with
    | .plain =>
      if ty.isAppOfArity ``Eq 3 then
        mkAppOptM ``himpl_of_eq #[some c.hprop, some c.inst, none, none, some K]
      else pure K
    | .eq => mkAppOptM ``himpl_of_eq #[some c.hprop, some c.inst, none, none, some K]
    | .eqSym => mkAppOptM ``himpl_of_eq_sym #[some c.hprop, some c.inst, none, none, some K]
  return (M, side.toList)

/-- Coq의 `eapply M`처럼, 필요하면 `M`의 타입의 정의(`qimpl` 등)를 펼쳐
    인자를 메타변수로 채워 가며 목표 `g`에 맞춥니다. -/
partial def eapplyUnfolding (g : MVarId) (fuel : Nat) (M ty : Expr) : MetaM Unit := do
  if ← isDefEq (← g.getType) ty then
    g.assign M
    return
  if fuel == 0 then
    throwError "xchange: the lemma is not an entailment{indentExpr (← inferType M)}"
  let ty ← whnfCore ty
  if let .forallE _ d b _ := ty then
    let a ← mkFreshExprMVar d
    eapplyUnfolding g (fuel - 1) (mkApp M a) (b.instantiate1 a)
  else
    match ← unfoldDefinition? ty with
    | some ty' => eapplyUnfolding g (fuel - 1) M ty'
    | none => throwError "xchange: the lemma is not an entailment{indentExpr (← inferType M)}"

/-- `xchange_apply M`: `eapply xchange_lemma; [eapply M | ]` -/
def xchangeApply (c : XCtx) (M : Expr) : TacticM Unit := withMainContext do
  let [m1, m2] ← c.applyGen (← getMainGoal) ``xchange_lemma | throwError "xchange"
  eapplyUnfolding m1 8 M (← instantiateMVars (← inferType M))
  replaceMainGoal [← concretizeGoal m2]

def xchangePerform (modifier : XchangeModifier) (L : Syntax) (cont : TacticM Unit) :
    TacticM Unit := withMainContext do
  let g ← getMainGoal
  let c ← XCtx.ofGoal g
  let (M, side) ← xchangeBuildEntailment c modifier L
  xchangeApply c M
  cont
  -- TLC의 `forwards`(`assert`)처럼 `L`의 전제가 먼저, 주 목표가 그 뒤에 옵니다.
  let gs ← getGoals
  setGoals ((← side.filterM fun g => return !(← g.isAssigned)) ++ gs)

def xchangeCore (modifier : XchangeModifier) (L : Syntax) (cont : TacticM Unit) :
    TacticM Unit := do
  markMain
  evalTactic (← `(tactic| intros))
  cleanMainGoal
  withMainContext do
    let g ← getMainGoal
    let t ← instantiateMVars (← g.getType)
    if (qimpl? t).isSome then
      let (_, g) ← g.intro `r
      replaceMainGoal [g]
  xchangePerform modifier L cont
  onAllGoals genUntilMark
```,
  "xchange_hidden": ```lean
def xchange_hidden {P : Sort u} (e : P) : P := e

/-- `xchange`가 전제를 찾지 못했을 때 목표에 보이는 표시 -/
@[app_unexpander xchange_hidden]
def unexpandXchangeHidden : Lean.PrettyPrinter.Unexpander
  | `($_ $e) => `($(mkIdent `__XCHANGE_FAILED_TO_MATCH_PRECONDITION__) $e)
  | _ => throw ()

def xchangeReportError : TacticM Unit := withMainContext do
  let g ← getMainGoal
  let t ← instantiateMVars (← g.getType)
  let c ← XCtx.ofGoal g
  let found ← IO.mkRef (none : Option Expr)
  Meta.forEachExpr' t fun sub => do
    if (← found.get).isSome then return false
    if let some (.hwand, #[_, H2]) ← c.view sub then
      if (← instantiateMVars H2).isAppOf ``protect then
        found.set (some sub)
        return false
    return true
  let some sub ← found.get | throwError "no failure"
  let hidden ← mkAppM ``xchange_hidden #[sub]
  let t' ← withNewMCtxDepth (kabstract t sub)
  replaceMainGoal [← g.replaceTargetDefEq (t'.instantiate1 hidden)]

def unfoldProtectAndRefl : TacticM Unit := withMainContext do
  let g ← getMainGoal
  let g ← g.withContext (g.deltaTarget (· == ``protect))
  replaceMainGoal [g]
  discard <| tryTactic do
    let g ← getMainGoal
    let c ← XCtx.ofGoal g
    let gs ← c.applyGen g ``XsimplParams.himpl_refl
    unless gs.isEmpty do throwError "not closed"
    replaceMainGoal []

def xchangeXpullCont : TacticM Unit := do
  xsimplCore
  onAllGoals (firstAlt [xchangeReportError, unfoldProtectAndRefl])

def xchangeXsimplCont : TacticM Unit := do
  onAllGoals do
    let g ← getMainGoal
    replaceMainGoal [← g.withContext (g.deltaTarget (· == ``protect))]
  xsimplCore
  onAllGoals (discard <| tryTactic do
    let g ← getMainGoal
    let c ← XCtx.ofGoal g
    let gs ← c.applyGen g ``XsimplParams.himpl_refl
    unless gs.isEmpty do throwError "not closed"
    replaceMainGoal [])

syntax xchangeModifier := " -> " <|> " <- "

def XchangeModifier.ofSyntax : Option (TSyntax ``xchangeModifier) → XchangeModifier
  | Option.none => .plain
  -- `" -> " <|> " <- "`의 낱말은 `token.«…»` 노드 안에 있습니다.
  | some m => if m.raw[0][0].getAtomVal == "->" || m.raw[0].getAtomVal == "->" then .eq
              else .eqSym

scoped syntax (name := xchangeNosimplTac) "xchange_nosimpl" (xchangeModifier)? term : tactic
scoped syntax (name := xchangeTac) "xchange" (xchangeModifier)? term,+ : tactic
scoped syntax (name := xchangesTac) "xchanges" (xchangeModifier)? term : tactic

elab_rules : tactic
  | `(tactic| xchange_nosimpl $[$m]? $e) =>
    focus <| xchangeCore (.ofSyntax m) e (pure ())
  | `(tactic| xchanges $[$m]? $e) =>
    focus <| xchangeCore (.ofSyntax m) e xchangeXsimplCont
  | `(tactic| xchange $[$m]? $es,*) => focus do
    let es := es.getElems
    xchangeCore (.ofSyntax m) es[0]! xchangeXpullCont
    for e in es[1:] do
      onAllGoals (discard <| tryTactic (xchangeCore .plain e xchangeXpullCont))

section XsimplSetup

open XsimplParams

variable {hprop : Type} [XsimplParams hprop]
```,
  // 데모
  // rew_heap 데모
  "rew_heap_demo_with_evar": [
#code-role("error", expect: "unsolved goals")[```lean
-- `rew_heap` 데모
example (H1 H2 H3 : hprop) (M : ∀ H, H1 \* (H \* H2) \* \[] = H3 → True) : True := by
  apply M
  rw [hstar_assoc]; rw [hstar_assoc]
```]

#code-role("error", expect: "unsolved goals")[```lean
example (H1 H2 H3 : hprop) (M : ∀ H, H1 \* (H \* H2) \* \[] = H3 → True) : True := by
  apply M
  rew_heap_assoc
```]

#code-role("error", expect: "unsolved goals")[```lean
example (H1 H2 H3 : hprop) (M : ∀ H, H1 \* (H \* H2) \* \[] = H3 → True) : True := by
  apply M
  rew_heap
```]
],
  // hstars 데모
  "hstars_flip_demo": [
#code-role("error", expect: "unsolved goals")[```lean
-- `hstars` 데모
example (H1 H2 H3 H4 : hprop)
    (M : ∀ H, H1 \* H2 \* H3 \* H4 \* \[] = H → H = H → True) : True := by
  apply M
  hstars_flip
```]

#code-role("error", expect: "unsolved goals")[```lean
example (M : ∀ H : hprop, \[] = H → H = H → True) : True := by
  apply M
  hstars_flip
```]
],
  // xsimpl_hint 데모
  "xsimpl_demo_hints": code-role("error", expect: "unsolved goals")[```lean
-- `xsimpl_hint` 데모
example : ∃ n, n = 3 := by
  xsimpl_hint_put [3, true]
  xsimpl_hint_next x => refine ⟨x, ?_⟩
  xsimpl_hint_remove
```],
  // hstars_pick 데모
  "demo_hstars_pick_1": [
#code-role("error", expect: "unsolved goals")[```lean
-- `hstars_pick` 데모
example (H1 H2 H3 H4 Hresult : hprop)
    (M : ∀ H, H1 \* H2 \* H3 \* H4 = H → H = Hresult → True) : True := by
  apply M
  apply hstars_pick_3
```]

#code-role("error", expect: "unsolved goals")[```lean
example (H1 H2 H3 H4 Hresult : hprop)
    (M : ∀ H, H1 \* H2 \* H3 \* H4 = H → H = Hresult → True) : True := by
  apply M
  apply hstars_pick_last_4
```]
],
  // hstars_simpl 데모
  "demo_hstars_simpl_1": [
```lean
-- `hstars_simpl` 데모
example (H1 H2 H3 H4 H5 : hprop) :
    H2 ==> H5 →
    H1 \* H2 \* H3 \* H4 ==> H4 \* H5 \* H3 \* H1 := by
  intro M
  hstars_simpl_start
  hstars_simpl_step
  hstars_simpl_step
  hstars_simpl_step
  hstars_simpl_step
  hstars_simpl_post
  exact M

theorem demo_hstars_simpl_1 (H1 H2 H3 H4 H5 : hprop) :
    H2 ==> H5 →
    H1 \* H2 \* H3 \* H4 ==> H4 \* H5 \* H3 \* H1 := by
  intro M
  hstars_simpl
  exact M
```

#code-role("error", expect: "unsolved goals")[```lean
example (H1 H2 H3 H4 H5 : hprop)
    (M : ∀ H, H \* H2 \* H3 \* H4 ==> H4 \* H5 \* H3 \* H1 → True) : True := by
  apply M
  hstars_simpl
```]
],
  // xsimpl_pick 데모
  "xsimpl_pick_demo": code-role("error", expect: "unsolved goals")[```lean
-- `xsimpl_pick` 데모
example (Q : Bool → hprop) (P : Prop) (H1 H2 H3 Hlw Hlt Hra Hrg Hrt : hprop)
    (M : ∀ HX HY,
      Xsimpl ((H1 \* H2 \* H3 \* Q true \* (\[P] \-* HX) \* HY \* \[]), Hlw, Hlt)
             (Hra, Hrg, Hrt) → True) : True := by
  apply M
  refine xsimpl_pick_lemma _ _ _ _ _ (hstars_pick_2 _ _ _) ?_
  xsimpl_pick 2
  xsimpl_pick_same H3
  xsimpl_pick_applied Q
  xsimpl_pick_same H2
  xsimpl_pick_unifiable H3
  xsimpl_pick_unifiable \[True]
  xsimpl_pick_unifiable (\[P] \-* H1)
```],
  // xpull과 xsimpl 데모
  "xpull_demo": [
```lean
end XsimplSetup

-- `xpull`과 `xsimpl` 데모
scoped elab "xpull0" : tactic => focus xpullStart
scoped elab "xsimpl0" : tactic => focus xsimplStart
scoped elab "xsimpl1" : tactic => focus do xsimplStep (← XsimplCfg.default)
scoped elab "xsimpl2" : tactic => focus xsimplPost
scoped elab "xsimpll" : tactic => focus do xsimplStepL (← XsimplCfg.default)
scoped elab "xsimplr" : tactic => focus xsimplStepR
scoped elab "xsimpllr" : tactic => focus xsimplStepLR

/-- `Xsimpl (Hla, Hlw, Hlt) (Hra, Hrg, Hrt)`를 보여 주는 표기 -/
local syntax:69 "HSIMPL" ppIndent(ppLine term:max ppLine term:max ppLine term:max)
  ppLine "=====>" ppIndent(ppLine term:max ppLine term:max ppLine term:max) : term

local macro_rules
  | `(HSIMPL $a $b $c =====> $d $e $f) => `(Xsimpl ($a, $b, $c) ($d, $e, $f))

@[local app_unexpander Xsimpl]
def unexpandXsimpl : Lean.PrettyPrinter.Unexpander
  | `($_ ($a, $b, $c) ($d, $e, $f)) => `(HSIMPL $a $b $c =====> $d $e $f)
  | _ => throw ()

section XsimplSetup

open XsimplParams

variable {hprop : Type} [XsimplParams hprop]
```

#code-role("error", expect: "unsolved goals")[```lean
example (H1 H2 H3 H : hprop) :
    (H1 \* \[] \* (H2 \* \exists (y : Int) (z : Int) (n : Nat), \[y = y + z + n]) \* H3) ==> H := by
  xpull0; xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1
  xsimpl1; xsimpl1; xsimpl2
```]

#code-role("error", expect: "unsolved goals")[```lean
example (H1 H2 H3 H : hprop) :
    (H1 \* \[] \* (H2 \* \exists (y : Int) (z : Int) (n : Nat), \[y = y + z + n]) \* H3) ==> H := by
  xpull; intros
```]

#code-role("error", expect: "unsolved goals")[```lean
example (H1 H2 H3 H4 H5 : hprop) :
    H1 \* H2 \* H3 \* H4 ==> H4 \* H3 \* H5 \* H2 := by
  xpull
```]

#code-role("error", expect: "unsolved goals")[```lean
example (H1 H2 H3 H4 H5 : hprop) :
    H1 \* H2 \* H3 \* H4 ==> H4 \* H3 \* H5 \* H2 := by
  xsimpl0; xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1
  xsimpl1; xsimpl1; xsimpl1; xsimpl1
```]

#code-role("error", expect: "unsolved goals")[```lean
example (H1 H2 H3 H4 H5 : hprop) :
    H1 \* H2 \* H3 \* H4 ==> H4 \* H3 \* H5 \* H2 := by
  xsimpl
```]

#code-role("error", expect: "unsolved goals")[```lean
example (H1 H2 H3 H4 H5 H6 H7 : hprop) :
    H1 \* H2 \* H3 \* H4 ==> H5 \* H3 \* H6 \* H7 := by
  xsimpl
```]

```lean
example (H1 H2 H3 H4 H5 : hprop) :
    H1 \* H2 \* H3 \* H4 \* H5 ==> H3 \* H1 \* H2 \* \Top := by
  xsimpl0; xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1
  xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1
  xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1

example (H1 H2 H3 H4 H5 : hprop) :
    H1 \* H2 \* H3 \* H4 \* H5 ==> H3 \* H1 \* H2 \* \Top := by
  xsimpl

example (H1 : hprop) (Q : Int → hprop) :
    Q 4 ==> Q 3 →
    H1 \* Q 4 ==> \exists x, Q x \* H1 := by
  intro W
  xsimpl_hint_put [(3 : Int)]
  xsimpl0; xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1
  xsimpl1; xsimpl1; xsimpl2; exact W

theorem xsimpl_demo_hint (H1 : hprop) (Q : Int → hprop) :
    Q 4 ==> Q 3 →
    H1 \* Q 4 ==> \exists x, Q x \* H1 := by
  intro W
  xsimpl 3
  exact W

example (H1 H2 : hprop) :
    haffine H2 →
    H1 \* H2 ==> H1 \* \GC := by
  intros; xsimpl0; xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1
  xsimpl1; xsimpl1; xsimpl1

example (H1 H2 : hprop) :
    haffine H2 →
    H1 \* H2 ==> H1 \* \GC := by
  intros; xsimpl

example (H1 H2 : hprop) :
    (∀ H, H1 \* H2 ==> H → True) → True := by
  intro M; apply M; xsimpl

example (H1 : hprop) :
    (∀ H, H1 ==> H1 \* H → True) → True := by
  intro M; apply M; xsimpl0; xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1

example (H1 : hprop) :
    (∀ H, H1 ==> H1 \* H → True) → True := by
  intro M; apply M; xsimpl

example (H1 H2 : hprop) :
    H1 \* H2 \* \Top ==> H1 \* \Top := by
  xsimpl0; xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1
  xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1

example (H1 H2 : hprop) :
    H1 \* H2 \* \Top ==> H1 \* \Top := by
  xsimpl

example (H1 H2 : hprop) :
    H1 \* H2 \* \Top ==> H1 \* \Top \* \Top := by
  xsimpl

theorem xsimpl_demo_hgc_multiple (H1 H2 : hprop) :
    haffine H2 →
    H1 \* H2 \* \GC ==> H1 \* \GC \* \GC := by
  intros; xsimpl

example (H1 H2 H3 H4 : hprop) :
    (H1 \-* (H2 \-* H3)) \* H1 \* H4 ==> (H2 \-* (H3 \* H4)) := by
  xsimpl0; xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1
  xsimpl1; xsimpl1; xsimpl1
  xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1
  xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1
  xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1

theorem xsimpl_demo_hwand (H1 H2 H3 H4 : hprop) :
    (H1 \-* (H2 \-* H3)) \* H1 \* H4 ==> (H2 \-* (H3 \* H4)) := by
  xsimpl

theorem xsimpl_demo_qwand {A : Type} (x : A) (Q1 Q2 : A → hprop) (H1 : hprop) :
    H1 \* (H1 \-* (Q1 \--* Q2)) \* (Q1 x) ==> (Q2 x) := by
  xsimpl

theorem xsimpl_demo_hwand_r (H1 H2 H3 : hprop) :
    H1 \* H2 ==> H1 \* (H3 \-* (H2 \* H3)) := by
  xsimpl

theorem xsimpl_demo_qwand_r {A : Type} (Q1 : A → hprop) (H1 H2 : hprop) :
    H1 \* H2 ==> H1 \* (Q1 \--* (Q1 \*+ H2)) := by
  xsimpl

theorem xsimpl_demo_hwand_multiple_1 (H1 H2 H3 H4 H5 : hprop) :
    H1 \-* H4 ==> H5 →
    (H2 \* ((H1 \* H2 \* H3) \-* H4)) \* H3 ==> H5 := by
  intro M; xsimpl; exact M

theorem xsimpl_demo_hwand_multiple_2 (H1 H2 H3 H4 H5 : hprop) :
    (H1 \* H2 \* ((H1 \* H3) \-* (H4 \-* H5))) \* (H2 \-* H3) \* H4 ==> H5 := by
  xsimpl
```

#code-role("error", expect: "unsolved goals")[```lean
example (H1 H2 H3 : hprop) :
    (\[] \-* H1) \* H2 ==> H3 := by
  xsimpl
```]

#code-role("error", expect: "unsolved goals")[```lean
example (H0 H1 H2 H3 : hprop) :
    ((H0 \* \[]) \-* \[] \-* H1) \* H2 ==> H3 := by
  xsimpl; rew_heap
-- xsimpl은 안쪽의 \[] \-* H1을 단순화하지 않음. 알려진 한계입니다.
```]

```lean
example (H1 H2 H3 H4 H5 : hprop) :
    H1 \* H2 \* ((H1 \* H3) \-* (H4 \-* H5)) \* H4 ==> ((H2 \-* H3) \-* H5) := by
  xsimpl0; xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1
  xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1
  xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1
  xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1
  xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1

theorem xsimpl_demo_hwand_iter (H1 H2 H3 H4 H5 : hprop) :
    H1 \* H2 \* ((H1 \* H3) \-* (H4 \-* H5)) \* H4 ==> ((H2 \-* H3) \-* H5) := by
  xsimpl

example (p q : Int) (R : Int → Int → hprop) :
    p ~> R 3 \* q ~> R 4 ==> \exists n m, p ~> R n \* q ~> R m := by
  xsimpl0; xsimpl1; xsimpl1; xsimpl1; xsimpl1
  xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1

theorem xsimpl_demo_repr_1 (p q : Int) (R : Int → Int → hprop) :
    p ~> R 3 \* q ~> R 4 ==> \exists n m, p ~> R n \* q ~> R m := by
  xsimpl

theorem xsimpl_demo_repr_2 (p : Int) (R R' : Int → Int → hprop) :
    R = R' →
    p ~> R' 3 ==> \exists n, p ~> R n := by
  intro E; xsimpl; subst R'; xsimpl

example (p : Int) (R : Int → Int → hprop) :
    let R' := R
    p ~> R' 3 ==> \exists n, p ~> R n := by
  intro R'; xsimpl0; xsimpl1; xsimpl1; xsimpl1; xsimpl1

theorem xsimpl_demo_repr_3 (p : Int) (R : Int → Int → hprop) :
    let R' := R
    p ~> R' 3 ==> \exists n, p ~> R n := by
  intro R'; xsimpl

theorem xsimpl_demo_repr_4 (p n m : Int) (R : Int → Int → hprop) :
    n = m + 0 →
    p ~> R n ==> p ~> R m := by
  intros; xsimpl; math
```

#code-role("error", expect: "unsolved goals")[```lean
example (H1 H2 : hprop) :
    H1 ==> H2 \* \GC \* \GC := by
  xsimpl
```]

#code-role("error", expect: "unsolved goals")[```lean
example (H1 H2 : hprop) :
    H1 ==> H2 \* \GC \* \Top \* \Top \* \GC := by
  xsimpl0; xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1; xsimpl1
  xsimpl1; xsimpl1; xsimpl1; xsimpl2
```]

#code-role("error", expect: "unsolved goals")[```lean
example (H1 H2 : hprop) :
    H1 ==> H2 \* \GC \* \Top \* \Top \* \GC := by
  xsimpl
```]

#code-role("error", expect: "unsolved goals")[```lean
example (H1 H2 H3 : hprop) :
    H1 \* H2 \* \Top \* \GC \* \Top ==> H3 \* \GC \* \GC := by
  xsimpl
-- 우변의 \Top이나 \GC를 하나로 합치려는 시도는 전혀 하지 않는다는 점에
-- 유의하세요. 이들은 좌변에서 상쇄될 때만 처리됩니다.
```]

#code-role("error", expect: "unsolved goals")[```lean
example (H1 H2 : hprop) :
    H1 \* H2 \* \GC \* \GC ==> H2 \* \GC \* \GC \* \GC := by
  xsimpl; xaffine
```]

```lean
example (H1 H2 : hprop) :
    H1 \* H2 \* \GC ==> H2 \* \GC \* \Top \* \Top \* \GC := by
  xsimpl
```
],
  // xchange 데모
  "xchange_demo_1": [
#code-role("error", expect: "unsolved goals")[```lean
-- `xchange` 데모
example (H1 H2 H3 H4 H5 H6 : hprop) :
    H1 ==> H2 \* H3 →
    H1 \* H4 ==> (H5 \-* H6) := by
  intro M; xchange_nosimpl M; xsimpl
```]

#code-role("error", expect: "unsolved goals")[```lean
example (H1 H2 H3 H4 H5 H6 : hprop) :
    H1 ==> H2 \* H3 →
    H1 \* H4 ==> (H5 \-* H6) := by
  intro M; xchange M; xsimpl
```]

#code-role("error", expect: "unsolved goals")[```lean
example (H1 H2 H3 H4 H5 H6 : hprop) :
    H1 ==> H2 \* H3 →
    H1 \* H4 ==> (H5 \-* H6) := by
  intro M; xchanges M
```]

```lean
example {A : Type} (Q : A → hprop) (H1 H2 H3 : hprop) :
    H1 ==> \exists x, Q x \* (H2 \-* H3) →
    H1 \* H2 ==> \exists x, Q x \* H3 := by
  intro M; xchange_nosimpl M; xsimpl; unfold protect; xsimpl

example {A : Type} (Q : A → hprop) (H1 H2 H3 : hprop) :
    H1 ==> \exists x, Q x \* (H2 \-* H3) →
    H1 \* H2 ==> \exists x, Q x \* H3 := by
  intro M; xchange M; xsimpl

theorem xchange_demo_2 {A : Type} (Q : A → hprop) (H1 H2 H3 : hprop) :
    H1 ==> \exists x, Q x \* (H2 \-* H3) →
    H1 \* H2 ==> \exists x, Q x \* H3 := by
  intro M; xchanges M

theorem xchange_demo_4 {A : Type} (Q1 Q2 : A → hprop) (H : hprop) :
    Q1 ===> Q2 →
    Q1 \*+ H ===> Q2 \*+ H := by
  intro M; xchanges M

example (H1 H2 : hprop) :
    H1 ==> \[False] →
    H1 \* H2 ==> \[False] := by
  intro M; xchange_nosimpl M; xsimpl0; xsimpl1; xsimpl1; xsimpl1
  xsimpl1; xsimpl1; xsimpl1; xsimpl1

theorem xsimpl_demo_hfalse (H1 H2 : hprop) :
    H1 ==> \[False] →
    H1 \* H2 ==> \[False] := by
  intro M; xchange M

theorem xchange_demo_hforall_l
    (hforall_specialize : ∀ {A : Type} (x : A) (J : A → hprop), (hforall J) ==> (J x))
    (Q : Int → hprop) (H1 : hprop) :
    (\forall x, Q x) \* H1 ==> Q 2 \* \Top := by
  xchange hforall_specialize (2 : Int); xsimpl

end XsimplSetup

end SLF.LibSepSimpl
```
],
)

#libsepsimpl(..side(ids, parts, tokens: tokens))

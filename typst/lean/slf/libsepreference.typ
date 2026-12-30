// LibSepReference: 부록 - 전체 구성: 이 판의 몫. 본문은 /common/slf/libsepreference.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/slf/libsepreference.typ": libsepreference
#show: chapter

#let ids = (
  "LibSepReference": <slf-LibSepReference>,
  "임포트": <slf-LibSepReference--1>,
  "외연성 공리": <slf-LibSepReference--1-1>,
  "변수": <slf-LibSepReference--1-2>,
  "유한 맵": <slf-LibSepReference--1-3>,
  "소스 언어": <slf-LibSepReference--2>,
  "구문": <slf-LibSepReference--2-1>,
  "Rocq 조정": <slf-LibSepReference--2-2>,
  "값과 치환": <slf-LibSepReference--2-3>,
  "작은 걸음 의미론": <slf-LibSepReference--2-4>,
  "기본 연산의 옴니 큰 걸음 의미론": <slf-LibSepReference--2-5>,
  "옴니 큰 걸음 의미론": <slf-LibSepReference--2-6>,
  "힙 술어": <slf-LibSepReference--3>,
  "Hprop과 함축": <slf-LibSepReference--3-1>,
  "힙 술어의 정의": <slf-LibSepReference--3-2>,
  "분리 논리 연산자의 기본 성질": <slf-LibSepReference--3-3>,
  "자동화를 위한 택틱": <slf-LibSepReference--3-3-1>,
  "himpl과 qimpl의 성질": <slf-LibSepReference--3-3-2>,
  "hempty의 성질": <slf-LibSepReference--3-3-3>,
  "hstar의 성질": <slf-LibSepReference--3-3-4>,
  "hpure의 성질": <slf-LibSepReference--3-3-5>,
  "hexists의 성질": <slf-LibSepReference--3-3-6>,
  "hforall의 성질": <slf-LibSepReference--3-3-7>,
  "hwand의 성질": <slf-LibSepReference--3-3-8>,
  "qwand의 성질": <slf-LibSepReference--3-3-9>,
  "htop의 성질": <slf-LibSepReference--3-3-10>,
  "hsingle의 성질": <slf-LibSepReference--3-3-11>,
  "haffine과 hgc의 정의와 성질": <slf-LibSepReference--3-3-12>,
  "xsimpl을 얻기 위한 펑터 인스턴스화": <slf-LibSepReference--3-3-13>,
  "haffine의 성질": <slf-LibSepReference--3-4>,
  "추론 규칙": <slf-LibSepReference--4>,
  "분리 논리 삼중쌍의 정의": <slf-LibSepReference--4-1>,
  "작은 걸음 의미론에 대한 삼중쌍의 건전성": <slf-LibSepReference--4-2>,
  "eval 술어의 구조적 성질": <slf-LibSepReference--4-3>,
  "구조 규칙": <slf-LibSepReference--4-4>,
  "항에 대한 규칙": <slf-LibSepReference--4-5>,
  "힙을 조작하는 기본 연산에 대한 규칙": <slf-LibSepReference--4-6>,
  "그 밖의 기본 연산에 대한 규칙": <slf-LibSepReference--4-7>,
  "wp에 대한 구조 규칙": <slf-LibSepReference--4-7-1>,
  "항에 대한 최약 사전 조건 스타일의 추론 규칙": <slf-LibSepReference--4-7-2>,
  "WP 생성기": <slf-LibSepReference--5>,
  "바인딩의 리스트로서의 문맥 정의": <slf-LibSepReference--5-1>,
  "다중 치환": <slf-LibSepReference--5-2>,
  "다중 치환의 정의": <slf-LibSepReference--5-2-1>,
  "다중 치환의 성질": <slf-LibSepReference--5-2-2>,
  "wpgen의 정의": <slf-LibSepReference--5-3>,
  "mkstruct의 정의": <slf-LibSepReference--5-3-1>,
  "wpgen을 위한 보조 정의": <slf-LibSepReference--5-3-2>,
  "wpgen의 재귀적 정의": <slf-LibSepReference--5-3-3>,
  "wpgen의 건전성": <slf-LibSepReference--5-3-4>,
  "실용적인 증명": <slf-LibSepReference--6>,
  "wpgen 식을 다루는 택틱을 위한 보조정리": <slf-LibSepReference--6-1>,
  "wpgen 식을 다루는 택틱": <slf-LibSepReference--6-2>,
  "xapp을 위한 추가 도구": <slf-LibSepReference--6-3>,
  "삼중쌍과 wpgen을 위한 표기법": <slf-LibSepReference--6-4>,
  "구체적인 항을 위한 표기법": <slf-LibSepReference--6-5>,
  "구체적인 프로그램을 위한 스코프, 강제 변환, 표기법": <slf-LibSepReference--6-6>,
  "추가 분리 논리 연산자": <slf-LibSepReference--7>,
  "논리합: hor의 정의와 성질": <slf-LibSepReference--7-1>,
  "논리곱: hand의 정의와 성질": <slf-LibSepReference--7-2>,
  "N항 함수로의 일반화": <slf-LibSepReference--8>,
  "N항 함수와 적용을 위한 스마트 생성자": <slf-LibSepReference--8-1>,
  "N항 구성 요소에 대한 평가 규칙": <slf-LibSepReference--8-2>,
  "N항 함수와 적용을 위한 도구": <slf-LibSepReference--8-3>,
  "택틱 xwp의 구현": <slf-LibSepReference--8-4>,
  "배열 연산의 명세": <slf-LibSepReference--8-5>,
  "레코드 연산의 명세": <slf-LibSepReference--8-6>,
  "레코드의 표현": <slf-LibSepReference--8-6-1>,
  "레코드 필드 읽기 연산": <slf-LibSepReference--8-6-2>,
  "레코드 필드 쓰기 연산": <slf-LibSepReference--8-6-3>,
  "레코드 할당": <slf-LibSepReference--8-6-4>,
  "레코드 해제": <slf-LibSepReference--8-6-5>,
  "레코드 접근 연산을 지원하도록 xapp 확장하기": <slf-LibSepReference--8-6-6>,
  "레코드 등식을 단순화하도록 xsimpl 확장하기": <slf-LibSepReference--8-6-7>,
  "데모 프로그램": <slf-LibSepReference--9>,
  "incr의 정의와 검증": <slf-LibSepReference--9-1>,
  "감소 함수": <slf-LibSepReference--9-2>,
  "mysucc의 정의와 검증": <slf-LibSepReference--9-3>,
  "myrec의 정의와 검증": <slf-LibSepReference--9-4>,
  "myfun의 정의와 검증": <slf-LibSepReference--9-5>,
  "인자가 여러 개인 함수의 데모": <slf-LibSepReference--9-6>,
)

#let tokens = (
  "LibSepVar.v": (body: [`LibSepVar.lean`], batchim: true),
  "var": (body: [`Var`], batchim: false),
  "string": (body: [`String`], batchim: true),
  "int": (body: [`Int`], batchim: false),
  "bool": (body: [`Bool`], batchim: true, rieul: true),
  "val_uninit": (body: [`Val.uninit`], batchim: true),
  "val_error": (body: [`Val.error`], batchim: false),
  "heap": (body: [`Heap`], batchim: true),
  "trm_is_val": (body: [`TrmIsVal`], batchim: true, rieul: true),
  "step": (body: [`Step`], batchim: true),
  "steps": (body: [`Steps`], batchim: false),
  "reducible": (body: [`Reducible`], batchim: true, rieul: true),
  "notstuck": (body: [`NotStuck`], batchim: true),
  "evalunop": (body: [`EvalUnop`], batchim: true),
  "redupop": (body: [`EvalBinop`], batchim: true),
  "P:val→Prop": (body: [`P : Val → Prop`], batchim: true),
  "val→heap→Prop": (body: [`Val → Heap → Prop`], batchim: true),
  "eval": (body: [`Eval`], batchim: true, rieul: true),
  "eval_unop": (body: [`Eval.unop`], batchim: true),
  "eval_binop": (body: [`Eval.binop`], batchim: true),
  "eval_like": (body: [`EvalLike`], batchim: false),
  "hprop": (body: [`HProp`], batchim: true),
  "\\∃ x, H": (body: [`\exists x, H`], batchim: false),
  "\\∀ x, H": (body: [`\forall x, H`], batchim: false),
  "H₁ \\−∗ H₂": (body: [`H₁ \-* H₂`], batchim: false),
  "Q₁ \\−−∗ Q₂": (body: [`Q₁ \--* Q₂`], batchim: false),
  "dowto": (body: [`downto`], batchim: false),
  "val_int": (body: [`Val.int`], batchim: false),
  "haffine_any": (body: [`haffine_hany`], batchim: false),
  "triple": (body: [`Triple`], batchim: true, rieul: true),
  "terminates": (body: [`Terminates`], batchim: false),
  "safe": (body: [`Safe`], batchim: false),
  "correct": (body: [`Correct`], batchim: false),
  "seval": (body: [`SEval`], batchim: true, rieul: true),
  "ctx_disjoint": (body: [`CtxDisjoint`], batchim: false),
  "ctx_equiv": (body: [`CtxEquiv`], batchim: false),
  "trm_fix": (body: [`Trm.fix`], batchim: false),
  "formula": (body: [`Formula`], batchim: false),
  "formula_sound": (body: [`FormulaSound`], batchim: false),
  "xsimpl_no_cancel_wand tt": (body: [`xsimpl_no_cancel_wand`], batchim: false),
  "(r:val),": (body: [`(r : Val),`], batchim: true, rieul: true),
  "Vars.x": (body: [`DefinitionsForVariables.x`], batchim: false),
  "simpl": (body: [`simp only`], batchim: false),
  "trm_apps": (body: [`trmApps`], batchim: false),
  "trm_funs": (body: [`trmFuns`], batchim: false),
  "(trm_funs": (body: [`(trmFuns`], batchim: false),
  "val_funs": (body: [`valFuns`], batchim: false),
  "trm_fixs": (body: [`trmFixs`], batchim: false),
  "val_fixs": (body: [`valFixs`], batchim: false),
  "var_funs": (body: [`VarFuns`], batchim: false),
  "trms_vals": (body: [`trmsVals`], batchim: false),
  "trm_val": (body: [`Trm.val`], batchim: true, rieul: true),
  "val_fix": (body: [`Val.fix`], batchim: false),
  "var_funs_exec": (body: [`varFunsExec`], batchim: true),
  "trms_to_vals": (body: [`trmsToVals`], batchim: false),
  "hrecord_fields": (body: [`HrecordFields`], batchim: false),
  "val_get_field": (body: [`valGetField`], batchim: false),
  "val_set_field": (body: [`valSetField`], batchim: false),
  "val_alloc_hrecord": (body: [`valAllocHrecord`], batchim: false),
  "val_dealloc_hrecord": (body: [`valDeallocHrecord`], batchim: false),
)

#let parts = (
  // LibSepReference
  "LibSepReference 1": ```lean
-- 이 장의 이름은 모두 이름공간 `SLF.LibSepReference`에 둡니다. Coq의
-- `Module Fmap := LibSepFmap`처럼, 유한 맵의 연산은 `Fmap.union`처럼
-- `Fmap.` 접두사를 붙여 씁니다.
namespace SLF.LibSepReference

open Lean Meta Elab Tactic
open SLF.TLC SLF.LibSepFmap SLF.LibSepVar
open SLF.LibSepFmap.NotationForFmapDisjoint
open scoped SLF.LibSepSimpl
```,
  // 임포트
  // 외연성 공리
  "외연성 공리 1": [
Lean에는 함수 외연성(`funext`)과 명제 외연성(`propext`)이 기본으로 들어 있으므로, 이 장은 외연성 공리를 따로 두지 않습니다.
],
  "functional_extensionality": none,
  // 변수
  // 유한 맵
  "유한 맵 1": [
머리말에서 여는 `LibSepFmap.lean` 파일은 유한 맵의 형식화를 이름공간 `Fmap` 아래에 제공합니다. 이 맵들은 의미론에서 힙을 표현하는 데 쓰입니다. 이 라이브러리는 서로소임을 보이는 증명을 자동화하는 `fmap_disjoint` 택틱과, 결합법칙과 교환법칙을 무시하고 힙 사이의 등식을 증명하는 `fmap_eq` 택틱을 제공합니다. 이 두 택틱이 없다면 유한 맵이 관련된 증명은 훨씬 더 지루하고 깨지기 쉬울 것입니다.
],
  // 소스 언어
  // 구문
  "prim": ```lean
inductive Prim : Type where
  | ref : Prim
  | get : Prim
  | set : Prim
  | free : Prim
  | neg : Prim
  | opp : Prim
  | eq : Prim
  | add : Prim
  | neq : Prim
  | sub : Prim
  | mul : Prim
  | div : Prim
  | mod : Prim
  | rand : Prim
  | le : Prim
  | lt : Prim
  | ge : Prim
  | gt : Prim
  | ptrAdd : Prim
  deriving DecidableEq
```,
  "loc": ```lean
abbrev Loc : Type := Nat
```,
  "null": ```lean
def null : Loc := 0
```,
  "val": ```lean
mutual

inductive Val : Type where
  | unit : Val
  | bool : Bool → Val
  | int : Int → Val
  | loc : Loc → Val
  | prim : Prim → Val
  | «fun» : Var → Trm → Val
  | fix : Var → Var → Trm → Val
  | uninit : Val
  | error : Val
```,
  "구문 1": ```lean
inductive Trm : Type where
  | val : Val → Trm
  | var : Var → Trm
  | «fun» : Var → Trm → Trm
  | fix : Var → Var → Trm → Trm
  | app : Trm → Trm → Trm
  | seq : Trm → Trm → Trm
  | «let» : Var → Trm → Trm → Trm
  | «if» : Trm → Trm → Trm → Trm

end

deriving instance DecidableEq for Val

-- Lean의 `induction`은 상호 귀납 타입을 받지 않으므로, 항에 대한 귀납법을
-- 따로 만들어 둡니다(값 쪽의 동기는 `True`). `induction t using Trm.ind'`로 씁니다.
@[elab_as_elim]
theorem Trm.ind' {motive : Trm → Prop}
    (val : ∀ v, motive (Trm.val v))
    (var : ∀ x, motive (Trm.var x))
    («fun» : ∀ x t₁, motive t₁ → motive (Trm.fun x t₁))
    (fix : ∀ f x t₁, motive t₁ → motive (Trm.fix f x t₁))
    (app : ∀ t₁ t₂, motive t₁ → motive t₂ → motive (Trm.app t₁ t₂))
    (seq : ∀ t₁ t₂, motive t₁ → motive t₂ → motive (Trm.seq t₁ t₂))
    («let» : ∀ x t₁ t₂, motive t₁ → motive t₂ → motive (Trm.let x t₁ t₂))
    («if» : ∀ t₀ t₁ t₂, motive t₀ → motive t₁ → motive t₂ → motive (Trm.if t₀ t₁ t₂))
    (t : Trm) : motive t :=
  Trm.rec (motive_1 := fun _ => True) (motive_2 := motive)
    trivial (fun _ => trivial) (fun _ => trivial) (fun _ => trivial) (fun _ => trivial)
    (fun _ _ _ => trivial) (fun _ _ _ _ => trivial) trivial trivial
    (fun v _ => val v) var «fun» fix app seq «let» «if» t
```,
  "heap": ```lean
abbrev Heap : Type := Fmap Loc Val
```,
  // Rocq 조정
  "Rocq 조정 1": ```lean
scoped infixr:65 " \\u " => Fmap.union
```,
  "Rocq 조정 2": none,
  "Rocq 조정 3": none,
  "Inhab_val": ```lean
instance : Inhabited Val := ⟨Val.unit⟩

instance : Inhabited Trm := ⟨Trm.val Val.unit⟩
```,
  "Rocq 조정 4": ```lean
instance : Coe Bool Val := ⟨Val.bool⟩
instance : Coe Int Val := ⟨Val.int⟩
instance : Coe Loc Val := ⟨Val.loc⟩
instance : Coe Prim Val := ⟨Val.prim⟩

instance : Coe Val Trm := ⟨Trm.val⟩
instance : Coe Var Trm := ⟨Trm.var⟩
instance : CoeFun Trm (fun _ => Trm → Trm) := ⟨Trm.app⟩

-- Lean은 강제 변환을 `Coe`에서 `CoeFun`으로 이어 붙이지 않으므로, 값과
-- 기본 연산을 함수처럼 적용하는 강제 변환을 따로 둡니다.
instance : CoeFun Val (fun _ => Trm → Trm) := ⟨fun v => Trm.app (Trm.val v)⟩
instance : CoeFun Prim (fun _ => Trm → Trm) := ⟨fun op => Trm.app (Trm.val (Val.prim op))⟩

-- 정수 리터럴을 값으로 쓸 수 있게 합니다: `(3 : Val)`은 `Val.int 3`입니다.
instance {n : Nat} : OfNat Val n := ⟨Val.int n⟩

attribute [coe] Val.bool Val.int Val.loc Val.prim Trm.val Trm.var
```,
  // 값과 치환
  "trm_is_val": ```lean
def TrmIsVal (t : Trm) : Prop :=
  match t with
  | Trm.val _ => True
  | _ => False
```,
  "subst": ```lean
-- Coq의 지역 정의 `aux`와 `if_y_eq`는 풀어서 씁니다. 그래야 Lean이 구조적
-- 재귀임을 알아봅니다.
def subst (y : Var) (v' : Val) (t : Trm) : Trm :=
  match t with
  | Trm.val v => Trm.val v
  | Trm.var x => if var_eq x y then Trm.val v' else t
  | Trm.fun x t₁ => Trm.fun x (if var_eq x y then t₁ else subst y v' t₁)
  | Trm.fix f x t₁ =>
      Trm.fix f x (if var_eq f y then t₁ else if var_eq x y then t₁ else subst y v' t₁)
  | Trm.app t₁ t₂ => Trm.app (subst y v' t₁) (subst y v' t₂)
  | Trm.seq t₁ t₂ => Trm.seq (subst y v' t₁) (subst y v' t₂)
  | Trm.let x t₁ t₂ => Trm.let x (subst y v' t₁) (if var_eq x y then t₂ else subst y v' t₂)
  | Trm.if t₀ t₁ t₂ => Trm.if (subst y v' t₀) (subst y v' t₁) (subst y v' t₂)
```,
  // 작은 걸음 의미론
  "step": ```lean
-- 규칙의 이름은 생성자 이름이 됩니다: Coq의 `step_seq_ctx`는 `Step.seqCtx`,
-- `step_app_fun`은 `Step.appFun`입니다. 결론에서 정해지는 인자는 암묵적입니다.
inductive Step : Heap → Trm → Heap → Trm → Prop where

  -- 문맥 규칙
  | seqCtx {s₁ s₂ : Heap} {t₁ t₁' t₂ : Trm} :
      Step s₁ t₁ s₂ t₁' →
      Step s₁ (Trm.seq t₁ t₂) s₂ (Trm.seq t₁' t₂)
  | letCtx {s₁ s₂ : Heap} {x : Var} {t₁ t₁' t₂ : Trm} :
      Step s₁ t₁ s₂ t₁' →
      Step s₁ (Trm.let x t₁ t₂) s₂ (Trm.let x t₁' t₂)
  | appArg1 {s₁ s₂ : Heap} {t₁ t₁' t₂ : Trm} :
      Step s₁ t₁ s₂ t₁' →
      Step s₁ (Trm.app t₁ t₂) s₂ (Trm.app t₁' t₂)
  | appArg2 {s₁ s₂ : Heap} {v₁ : Val} {t₂ t₂' : Trm} :
      Step s₁ t₂ s₂ t₂' →
      Step s₁ (Trm.app v₁ t₂) s₂ (Trm.app v₁ t₂')

  -- 축약
  | «fun» {s : Heap} {x : Var} {t₁ : Trm} :
      Step s (Trm.fun x t₁) s (Val.fun x t₁)
  | fix {s : Heap} {f x : Var} {t₁ : Trm} :
      Step s (Trm.fix f x t₁) s (Val.fix f x t₁)
  | appFun {s : Heap} {v₁ v₂ : Val} {x : Var} {t₁ : Trm} :
      v₁ = Val.fun x t₁ →
      Step s (Trm.app v₁ v₂) s (subst x v₂ t₁)
  | appFix {s : Heap} {v₁ v₂ : Val} {f x : Var} {t₁ : Trm} :
      v₁ = Val.fix f x t₁ →
      Step s (Trm.app v₁ v₂) s (subst x v₂ (subst f v₁ t₁))
  | «if» {s : Heap} {b : Bool} {t₁ t₂ : Trm} :
      Step s (Trm.if (Val.bool b) t₁ t₂) s (if b then t₁ else t₂)
  | seq {s : Heap} {t₂ : Trm} {v₁ : Val} :
      Step s (Trm.seq v₁ t₂) s t₂
  | «let» {s : Heap} {x : Var} {t₂ : Trm} {v₁ : Val} :
      Step s (Trm.let x v₁ t₂) s (subst x v₁ t₂)

  -- 단항 연산
  | neg {s : Heap} {b : Bool} :
      Step s (Prim.neg (Val.bool b)) s (Val.bool (!b))
  | opp {s : Heap} {n : Int} :
      Step s (Prim.opp (Val.int n)) s (Val.int (- n))
  | rand {s : Heap} {n n₁ : Int} :
      0 ≤ n₁ ∧ n₁ < n →
      Step s (Prim.rand (Val.int n)) s (Val.int n₁)

  -- 이항 연산
  | eq {s : Heap} {v₁ v₂ : Val} :
      Step s (Prim.eq v₁ v₂) s (Val.bool (decide (v₁ = v₂)))
  | neq {s : Heap} {v₁ v₂ : Val} :
      Step s (Prim.neq v₁ v₂) s (Val.bool (decide (v₁ ≠ v₂)))
  | add {s : Heap} {n₁ n₂ : Int} :
      Step s (Prim.add (Val.int n₁) (Val.int n₂)) s (Val.int (n₁ + n₂))
  | sub {s : Heap} {n₁ n₂ : Int} :
      Step s (Prim.sub (Val.int n₁) (Val.int n₂)) s (Val.int (n₁ - n₂))
  | mul {s : Heap} {n₁ n₂ : Int} :
      Step s (Prim.mul (Val.int n₁) (Val.int n₂)) s (Val.int (n₁ * n₂))
  | div {s : Heap} {n₁ n₂ : Int} :
      n₂ ≠ 0 →
      Step s (Prim.div (Val.int n₁) (Val.int n₂)) s (Val.int (Int.tdiv n₁ n₂))
  | mod {s : Heap} {n₁ n₂ : Int} :
      n₂ ≠ 0 →
      Step s (Prim.mod (Val.int n₁) (Val.int n₂)) s (Val.int (Int.tmod n₁ n₂))
  | le {s : Heap} {n₁ n₂ : Int} :
      Step s (Prim.le (Val.int n₁) (Val.int n₂)) s (Val.bool (decide (n₁ ≤ n₂)))
  | lt {s : Heap} {n₁ n₂ : Int} :
      Step s (Prim.lt (Val.int n₁) (Val.int n₂)) s (Val.bool (decide (n₁ < n₂)))
  | ge {s : Heap} {n₁ n₂ : Int} :
      Step s (Prim.ge (Val.int n₁) (Val.int n₂)) s (Val.bool (decide (n₁ ≥ n₂)))
  | gt {s : Heap} {n₁ n₂ : Int} :
      Step s (Prim.gt (Val.int n₁) (Val.int n₂)) s (Val.bool (decide (n₁ > n₂)))
  | ptrAdd {s : Heap} {p₁ p₂ : Loc} {n : Int} :
      (p₂ : Int) = p₁ + n →
      Step s (Prim.ptrAdd (Val.loc p₁) (Val.int n)) s (Val.loc p₂)

  -- 힙 연산
  | ref {s : Heap} {v : Val} {p : Loc} :
      ¬ Fmap.Indom s p →
      Step s (Prim.ref v) (Fmap.update s p v) (Val.loc p)
  | get {s : Heap} {p : Loc} :
      Fmap.Indom s p →
      Step s (Prim.get (Val.loc p)) s (Trm.val (Fmap.read s p))
  | set {s : Heap} {p : Loc} {v : Val} :
      Fmap.Indom s p →
      Step s (Prim.set (Val.loc p) v) (Fmap.update s p v) Val.unit
  | free {s : Heap} {p : Loc} :
      Fmap.Indom s p →
      Step s (Prim.free (Val.loc p)) (Fmap.remove s p) Val.unit
```,
  "steps": ```lean
inductive Steps : Heap → Trm → Heap → Trm → Prop where
  | refl {s : Heap} {t : Trm} :
      Steps s t s t
  | step {s₁ s₂ s₃ : Heap} {t₁ t₂ t₃ : Trm} :
      Step s₁ t₁ s₂ t₂ →
      Steps s₂ t₂ s₃ t₃ →
      Steps s₁ t₁ s₃ t₃

theorem steps_of_step (s₁ s₂ : Heap) (t₁ t₂ : Trm) :
    Step s₁ t₁ s₂ t₂ →
    Steps s₁ t₁ s₂ t₂ := by
  intro M; exact Steps.step M Steps.refl

theorem steps_trans (s₁ s₂ s₃ : Heap) (t₁ t₂ t₃ : Trm) :
    Steps s₁ t₁ s₂ t₂ →
    Steps s₂ t₂ s₃ t₃ →
    Steps s₁ t₁ s₃ t₃ := by
  intro M₁
  induction M₁ with
  | refl => intro M₂; exact M₂
  | step R _ IH => intro M₂; exact Steps.step R (IH M₂)
```,
  "reducible": ```lean
def Reducible (s : Heap) (t : Trm) : Prop :=
  ∃ s' t', Step s t s' t'
```,
  "notstuck": ```lean
def NotStuck (s : Heap) (t : Trm) : Prop :=
  TrmIsVal t ∨ Reducible s t
```,
  // 기본 연산의 옴니 큰 걸음 의미론
  "evalunop": ```lean
inductive EvalUnop : Prim → Val → (Val → Prop) → Prop where
  | neg {b₁ : Bool} :
      EvalUnop Prim.neg (Val.bool b₁) (· = Val.bool (!b₁))
  | opp {n₁ : Int} :
      EvalUnop Prim.opp (Val.int n₁) (· = Val.int (- n₁))
  | rand {n : Int} :
      n > 0 →
      EvalUnop Prim.rand (Val.int n) (fun r => ∃ n₁, r = Val.int n₁ ∧ 0 ≤ n₁ ∧ n₁ < n)
```,
  "evalbinop": ```lean
inductive EvalBinop : Val → Val → Val → (Val → Prop) → Prop where
  | eq {v₁ v₂ : Val} :
      EvalBinop Prim.eq v₁ v₂ (· = Val.bool (decide (v₁ = v₂)))
  | neq {v₁ v₂ : Val} :
      EvalBinop Prim.neq v₁ v₂ (· = Val.bool (decide (v₁ ≠ v₂)))
  | add {n₁ n₂ : Int} :
      EvalBinop Prim.add (Val.int n₁) (Val.int n₂) (· = Val.int (n₁ + n₂))
  | sub {n₁ n₂ : Int} :
      EvalBinop Prim.sub (Val.int n₁) (Val.int n₂) (· = Val.int (n₁ - n₂))
  | mul {n₁ n₂ : Int} :
      EvalBinop Prim.mul (Val.int n₁) (Val.int n₂) (· = Val.int (n₁ * n₂))
  | div {n₁ n₂ : Int} :
      n₂ ≠ 0 →
      EvalBinop Prim.div (Val.int n₁) (Val.int n₂) (· = Val.int (Int.tdiv n₁ n₂))
  | mod {n₁ n₂ : Int} :
      n₂ ≠ 0 →
      EvalBinop Prim.mod (Val.int n₁) (Val.int n₂) (· = Val.int (Int.tmod n₁ n₂))
  | le {n₁ n₂ : Int} :
      EvalBinop Prim.le (Val.int n₁) (Val.int n₂) (· = Val.bool (decide (n₁ ≤ n₂)))
  | lt {n₁ n₂ : Int} :
      EvalBinop Prim.lt (Val.int n₁) (Val.int n₂) (· = Val.bool (decide (n₁ < n₂)))
  | ge {n₁ n₂ : Int} :
      EvalBinop Prim.ge (Val.int n₁) (Val.int n₂) (· = Val.bool (decide (n₁ ≥ n₂)))
  | gt {n₁ n₂ : Int} :
      EvalBinop Prim.gt (Val.int n₁) (Val.int n₂) (· = Val.bool (decide (n₁ > n₂)))
  | ptrAdd {p₁ p₂ : Loc} {n : Int} :
      (p₂ : Int) = p₁ + n →
      EvalBinop Prim.ptrAdd (Val.loc p₁) (Val.int n) (· = Val.loc p₂)
```,
  // 옴니 큰 걸음 의미론
  "옴니 큰 걸음 의미론 1": ```lean
section Eval
```,
  "purepost": ```lean
def purepost (s : Heap) (P : Val → Prop) : Val → Heap → Prop :=
  fun v s' => P v ∧ s' = s

def PurepostIn (s : Heap) (P : Val → Prop) (Q : Val → Heap → Prop) : Prop :=
  -- purepost S P ===> Q 와 동치
  ∀ v, P v → Q v s
```,
  "eval": ```lean
inductive Eval : Heap → Trm → (Val → Heap → Prop) → Prop where
  | val {s : Heap} {v : Val} {Q : Val → Heap → Prop} :
      Q v s →
      Eval s (Trm.val v) Q
  | «fun» {s : Heap} {x : Var} {t₁ : Trm} {Q : Val → Heap → Prop} :
      Q (Val.fun x t₁) s →
      Eval s (Trm.fun x t₁) Q
  | fix {s : Heap} {f x : Var} {t₁ : Trm} {Q : Val → Heap → Prop} :
      Q (Val.fix f x t₁) s →
      Eval s (Trm.fix f x t₁) Q
  | appArg1 {s₁ : Heap} {t₁ t₂ : Trm} {Q₁ Q : Val → Heap → Prop} :
      ¬ TrmIsVal t₁ →
      Eval s₁ t₁ Q₁ →
      (∀ v₁ s₂, Q₁ v₁ s₂ → Eval s₂ (Trm.app v₁ t₂) Q) →
      Eval s₁ (Trm.app t₁ t₂) Q
  | appArg2 {s₁ : Heap} {v₁ : Val} {t₂ : Trm} {Q₁ Q : Val → Heap → Prop} :
      ¬ TrmIsVal t₂ →
      Eval s₁ t₂ Q₁ →
      (∀ v₂ s₂, Q₁ v₂ s₂ → Eval s₂ (Trm.app v₁ v₂) Q) →
      Eval s₁ (Trm.app v₁ t₂) Q
  | appFun {s₁ : Heap} {v₁ v₂ : Val} {x : Var} {t₁ : Trm} {Q : Val → Heap → Prop} :
      v₁ = Val.fun x t₁ →
      Eval s₁ (subst x v₂ t₁) Q →
      Eval s₁ (Trm.app v₁ v₂) Q
  | appFix {s : Heap} {v₁ v₂ : Val} {f x : Var} {t₁ : Trm} {Q : Val → Heap → Prop} :
      v₁ = Val.fix f x t₁ →
      Eval s (subst x v₂ (subst f v₁ t₁)) Q →
      Eval s (Trm.app v₁ v₂) Q
  | seq {Q₁ : Val → Heap → Prop} {s : Heap} {t₁ t₂ : Trm} {Q : Val → Heap → Prop} :
      Eval s t₁ Q₁ →
      (∀ v₁ s₂, Q₁ v₁ s₂ → Eval s₂ t₂ Q) →
      Eval s (Trm.seq t₁ t₂) Q
  | «let» {Q₁ : Val → Heap → Prop} {s : Heap} {x : Var} {t₁ t₂ : Trm}
      {Q : Val → Heap → Prop} :
      Eval s t₁ Q₁ →
      (∀ v₁ s₂, Q₁ v₁ s₂ → Eval s₂ (subst x v₁ t₂) Q) →
      Eval s (Trm.let x t₁ t₂) Q
  | «if» {s : Heap} {b : Bool} {t₁ t₂ : Trm} {Q : Val → Heap → Prop} :
      Eval s (if b then t₁ else t₂) Q →
      Eval s (Trm.if (Val.bool b) t₁ t₂) Q
  | unop {op : Prim} {s : Heap} {v₁ : Val} {P : Val → Prop} {Q : Val → Heap → Prop} :
      EvalUnop op v₁ P →
      PurepostIn s P Q →
      Eval s (op v₁) Q
  | binop {op : Val} {s : Heap} {v₁ v₂ : Val} {P : Val → Prop} {Q : Val → Heap → Prop} :
      EvalBinop op v₁ v₂ P →
      PurepostIn s P Q →
      Eval s (op v₁ v₂) Q
  | ref {s : Heap} {v : Val} {Q : Val → Heap → Prop} :
      (∀ p, ¬ Fmap.Indom s p →
          Q (Val.loc p) (Fmap.update s p v)) →
      Eval s (Prim.ref v) Q
  | get {s : Heap} {p : Loc} {Q : Val → Heap → Prop} :
      Fmap.Indom s p →
      Q (Fmap.read s p) s →
      Eval s (Prim.get (Val.loc p)) Q
  | set {s : Heap} {p : Loc} {v : Val} {Q : Val → Heap → Prop} :
      Fmap.Indom s p →
      Q Val.unit (Fmap.update s p v) →
      Eval s (Prim.set (Val.loc p) v) Q
  | free {s : Heap} {p : Loc} {Q : Val → Heap → Prop} :
      Fmap.Indom s p →
      Q Val.unit (Fmap.remove s p) →
      Eval s (Prim.free (Val.loc p)) Q
```,
  "eval_val_minimal": ```lean
theorem eval_val_minimal (s : Heap) (v : Val) :
    Eval s (Trm.val v) (fun v' s' => (v' = v) ∧ (s' = s)) := by
  exact Eval.val ⟨rfl, rfl⟩
```,
  "eval_add": ```lean
theorem eval_add (s : Heap) (n₁ n₂ : Int) (Q : Val → Heap → Prop) :
    Q (Val.int (n₁ + n₂)) s →
    Eval s (Prim.add (Val.int n₁) (Val.int n₂)) Q := by
  intro M
  apply Eval.binop EvalBinop.add
  intro _ E; subst E; exact M

theorem eval_div (s : Heap) (n₁ n₂ : Int) (Q : Val → Heap → Prop) :
    n₂ ≠ 0 →
    Q (Val.int (Int.tdiv n₁ n₂)) s →
    Eval s (Prim.div (Val.int n₁) (Val.int n₂)) Q := by
  intro N M
  apply Eval.binop (EvalBinop.div N)
  intro _ E; subst E; exact M

theorem eval_rand (s : Heap) (n : Int) (Q : Val → Heap → Prop) :
    n > 0 →
    (∀ n₁, 0 ≤ n₁ ∧ n₁ < n → Q (Val.int n₁) s) →
    Eval s (Prim.rand (Val.int n)) Q := by
  intro N M
  apply Eval.unop (EvalUnop.rand N)
  intro _ ⟨n₁, E, K⟩; subst E; exact M n₁ K
```,
  "eval_app_arg1'": ```lean
theorem eval_app_arg1' (s₁ : Heap) (t₁ t₂ : Trm) (Q₁ Q : Val → Heap → Prop) :
    Eval s₁ t₁ Q₁ →
    (∀ v₁ s₂, Q₁ v₁ s₂ → Eval s₂ (Trm.app v₁ t₂) Q) →
    Eval s₁ (Trm.app t₁ t₂) Q := by
  intro M₁ M₂
  by_cases C₁ : TrmIsVal t₁
  · cases t₁ <;> simp only [TrmIsVal] at C₁
    cases M₁ with
    | val K => exact M₂ _ _ K
  · exact Eval.appArg1 C₁ M₁ M₂

theorem eval_app_arg2' (s₁ : Heap) (v₁ : Val) (t₂ : Trm) (Q₁ Q : Val → Heap → Prop) :
    Eval s₁ t₂ Q₁ →
    (∀ v₂ s₂, Eval s₂ (Trm.app v₁ v₂) Q) →
    Eval s₁ (Trm.app v₁ t₂) Q := by
  intro M₁ M₂
  by_cases C₁ : TrmIsVal t₂
  · cases t₂ <;> simp only [TrmIsVal] at C₁
    cases M₁ with
    | val _ => exact M₂ _ _
  · exact Eval.appArg2 C₁ M₁ (fun v₂ s₂ _ => M₂ v₂ s₂)
```,
  "eval_like": ```lean
def EvalLike (t₁ t₂ : Trm) : Prop :=
  ∀ s Q, Eval s t₁ Q → Eval s t₂ Q

end Eval
```,
  // 힙 술어
  "힙 술어 1": [
다음으로 힙 술어를 정의하고 그 성질들을 확립합니다. 이 성질들로 #link(<slf-LibSepSimpl>)[LibSepSimpl] 장의 타입 클래스 `XsimplParams`의 인스턴스를 만들면, 그 장에서 정의한 택틱 `xsimpl`을 이 장의 힙 술어에 쓸 수 있습니다.
],
  "힙 술어 2": none,
  // Hprop과 함축
  "Hprop과 함축 1": none,
  "hprop": ```lean
abbrev HProp : Type := Heap → Prop
```,
  "Hprop과 함축 2": none,
  "Hprop과 함축 3": none,
  "himpl": ```lean
def himpl (H₁ H₂ : HProp) : Prop :=
  ∀ h, H₁ h → H₂ h

scoped infix:55 " ==> " => himpl
```,
  "qimpl": ```lean
def qimpl {A : Type} (Q₁ Q₂ : A → HProp) : Prop :=
  ∀ (v : A), Q₁ v ==> Q₂ v

scoped infix:55 " ===> " => qimpl
```,
  // 힙 술어의 정의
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

-- `hpure`가 명제 위의 존재 한정을 쓰므로 `A`는 `Sort u`입니다.
def hexists {A : Sort u} (J : A → HProp) : HProp :=
  fun h => ∃ x, J x h

def hforall {A : Sort u} (J : A → HProp) : HProp :=
  fun h => ∀ x, J x h

scoped notation "\\[]" => hempty

/-- `val% v`: `v`를 값(`Val`)으로 elaborate합니다. 정수 리터럴은 `Val.int`가
    되고, 다른 항은 먼저 그 자신의 타입으로 elaborate한 다음 `Val`로 강제
    변환합니다. 그래서 `n : Int`일 때 `p ~~> (n + 1)`이 `Int` 위의 덧셈이
    됩니다. -/
scoped syntax:max "val% " term:max : term

elab_rules : term
  | `(val% $v) => do
    let VAL := mkConst ``Val
    match v with
    | `($n:num) => return mkApp (mkConst ``Val.int) (← Term.elabTerm (← `(($n : Int))) none)
    | `(_) | `(?$_) => Term.elabTerm v VAL
    | _ => Term.ensureHasType VAL (← Term.elabTerm v none)

scoped notation:60 p:61 " ~~> " v:61 => hsingle p (val% v)

-- 목표에서 `hsingle p v`를 `p ~~> v`로 보여 줍니다(`val%` 때문에 자동으로는 되지
-- 않습니다).
@[scoped app_unexpander hsingle]
def unexpandHsingle : Lean.PrettyPrinter.Unexpander
  | `($_ $p $v) => `($p ~~> $v)
  | _ => throw ()

scoped infixr:57 " \\* " => hstar

scoped macro "\\exists" xs:explicitBinders ", " b:term:56 : term => do
  return ⟨← expandExplicitBinders ``hexists xs b⟩

scoped macro "\\forall" xs:explicitBinders ", " b:term:56 : term => do
  return ⟨← expandExplicitBinders ``hforall xs b⟩

-- 목표에서 `hexists fun x => H`를 `\exists x, H`로 보여 줍니다.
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
```,
  "hpure": ```lean
def hpure (P : Prop) : HProp :=
  \exists (_ : P), \[]

def htop : HProp :=
  \exists (H : HProp), H

def hwand (H₁ H₂ : HProp) : HProp :=
  \exists H₀, H₀ \* hpure ((H₁ \* H₀) ==> H₂)

def qwand {A : Type} (Q₁ Q₂ : A → HProp) : HProp :=
  \forall x, hwand (Q₁ x) (Q₂ x)

scoped notation "\\[" P "]" => hpure P

scoped notation "\\Top" => htop

scoped notation:58 Q:59 " \\*+ " H:59 => fun x => hstar (Q x) H

scoped infixr:56 " \\-* " => hwand

scoped infixr:56 " \\--* " => qwand
```,
  // 분리 논리 연산자의 기본 성질
  // 자동화를 위한 택틱
  "자동화를 위한 택틱 1": [
`h₁ = h₂` 꼴의 목표는 `fmap_eq`로 풉니다. `fmap_eq`는 결합법칙과 교환법칙을 무시하고 동등성을 증명합니다. Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로, 아래의 증명은 이 택틱을 직접 호출합니다.
],
  "자동화를 위한 택틱 2": none,
  "자동화를 위한 택틱 3": [
`Fmap.Disjoint h₁ h₂` 꼴의 목표는 택틱 `fmap_disjoint`로 풉니다. 이 택틱은 본질적으로 서로소에 관한 모든 목표와 가설을 정규화하고, 모든 논리곱을 쪼갠 뒤, `LibSepFmap.lean`의 서로소 보조정리들로 목표를 닫습니다. 아래의 `fmap_disjoint_pre`는 그 가운데 정규화와 쪼개기만 수행합니다.
],
  "자동화를 위한 택틱 4": ```lean
-- Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로 Coq의
-- `Hint Extern … fmap_disjoint_pre`는 옮기지 않습니다. 서로소성 목표는
-- 증명에서 `fmap_disjoint`로 직접 풉니다.
scoped macro "fmap_disjoint_pre" : tactic =>
  `(tactic| (subst_vars; rew_disjoint; jauto_set))
```,
  // himpl과 qimpl의 성질
  "himpl_refl": ```lean
-- Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로 Coq의 `Hint Resolve`는
-- 옮기지 않습니다.
theorem himpl_refl (H : HProp) :
    H ==> H := by
  intro h M; exact M

theorem himpl_trans (H₂ H₁ H₃ : HProp) :
    (H₁ ==> H₂) →
    (H₂ ==> H₃) →
    (H₁ ==> H₃) := by
  intro M₁ M₂ h K; exact M₂ h (M₁ h K)

theorem himpl_trans_r (H₂ H₁ H₃ : HProp) :
    H₂ ==> H₃ →
    H₁ ==> H₂ →
    H₁ ==> H₃ := by
  intro M₁ M₂; exact himpl_trans _ _ _ M₂ M₁

theorem himpl_antisym (H₁ H₂ : HProp) :
    (H₁ ==> H₂) →
    (H₂ ==> H₁) →
    (H₁ = H₂) := by
  intro M₁ M₂
  funext h
  exact propext ⟨M₁ h, M₂ h⟩

theorem hprop_op_comm (op : HProp → HProp → HProp) :
    (∀ H₁ H₂, op H₁ H₂ ==> op H₂ H₁) →
    (∀ H₁ H₂, op H₁ H₂ = op H₂ H₁) := by
  intro M H₁ H₂; exact himpl_antisym _ _ (M _ _) (M _ _)

theorem qimpl_refl {A : Type} (Q : A → HProp) :
    Q ===> Q := by
  intro v; exact himpl_refl _
```,
  // hempty의 성질
  "hempty_intro": ```lean
theorem hempty_intro :
    \[] Fmap.empty := by
  rfl

theorem hempty_inv (h : Heap) :
    \[] h →
    h = Fmap.empty := by
  intro M; exact M
```,
  // hstar의 성질
  "hstar_intro": ```lean
theorem hstar_intro (H₁ H₂ : HProp) (h₁ h₂ : Heap) :
    H₁ h₁ →
    H₂ h₂ →
    Fmap.Disjoint h₁ h₂ →
    (H₁ \* H₂) (Fmap.union h₁ h₂) := by
  intro M₁ M₂ D; exact ⟨h₁, h₂, M₁, M₂, D, rfl⟩

theorem hstar_inv (H₁ H₂ : HProp) (h : Heap) :
    (H₁ \* H₂) h →
    ∃ h₁ h₂, H₁ h₁ ∧ H₂ h₂ ∧ Fmap.Disjoint h₁ h₂ ∧ h = Fmap.union h₁ h₂ := by
  intro M; exact M

theorem hstar_comm (H₁ H₂ : HProp) :
    H₁ \* H₂ = H₂ \* H₁ := by
  apply hprop_op_comm
  intro H₁ H₂ h ⟨h₁, h₂, M₁, M₂, D, U⟩
  rw [Fmap.union_comm_of_disjoint _ _ D] at U
  exact ⟨h₂, h₁, M₂, M₁, Fmap.disjoint_sym _ _ D, U⟩

theorem hstar_assoc (H₁ H₂ H₃ : HProp) :
    (H₁ \* H₂) \* H₃ = H₁ \* (H₂ \* H₃) := by
  apply himpl_antisym <;> intro h
  · intro ⟨h', h₃, ⟨h₁, h₂, M₃, M₄, D', U'⟩, M₂, D, U⟩
    subst h'
    refine ⟨h₁, h₂ \+ h₃, M₃, hstar_intro _ _ _ _ M₄ M₂ ?_, ?_, ?_⟩
    · fmap_disjoint
    · fmap_disjoint
    · fmap_eq
  · intro ⟨h₁, h', M₁, ⟨h₂, h₃, M₃, M₄, D', U'⟩, D, U⟩
    subst h'
    refine ⟨h₁ \+ h₂, h₃, hstar_intro _ _ _ _ M₁ M₃ ?_, M₄, ?_, ?_⟩
    · fmap_disjoint
    · fmap_disjoint
    · fmap_eq

theorem hstar_hempty_l (H : HProp) :
    \[] \* H = H := by
  apply himpl_antisym <;> intro h
  · intro ⟨h₁, h₂, M₁, M₂, _, U⟩
    have E := hempty_inv _ M₁
    subst E U
    rw [Fmap.union_empty_l]; exact M₂
  · intro M
    refine ⟨Fmap.empty, h, hempty_intro, M, Fmap.disjoint_empty_l _, ?_⟩
    rw [Fmap.union_empty_l]

theorem hstar_hempty_r (H : HProp) :
    H \* \[] = H := by
  rw [hstar_comm]; exact hstar_hempty_l H

theorem hstar_hexists {A : Sort u} (J : A → HProp) (H : HProp) :
    (hexists J) \* H = hexists (fun x => (J x) \* H) := by
  apply himpl_antisym <;> intro h
  · intro ⟨h₁, h₂, ⟨x, M₁⟩, M₂, D, U⟩
    exact ⟨x, h₁, h₂, M₁, M₂, D, U⟩
  · intro ⟨x, h₁, h₂, M₁, M₂, D, U⟩
    exact ⟨h₁, h₂, ⟨x, M₁⟩, M₂, D, U⟩

theorem hstar_hforall (H : HProp) {A : Sort u} (J : A → HProp) :
    (hforall J) \* H ==> hforall (J \*+ H) := by
  intro h ⟨h₁, h₂, M₁, M₂, D, U⟩ x
  exact ⟨h₁, h₂, M₁ x, M₂, D, U⟩

theorem himpl_frame_l (H₂ H₁ H₁' : HProp) :
    H₁ ==> H₁' →
    (H₁ \* H₂) ==> (H₁' \* H₂) := by
  intro W h ⟨h₁, h₂, M₁, M₂, D, U⟩
  exact ⟨h₁, h₂, W h₁ M₁, M₂, D, U⟩

theorem himpl_frame_r (H₁ H₂ H₂' : HProp) :
    H₂ ==> H₂' →
    (H₁ \* H₂) ==> (H₁ \* H₂') := by
  intro M
  rw [hstar_comm H₁, hstar_comm H₁]
  exact himpl_frame_l _ _ _ M

theorem himpl_frame_lr (H₁ H₁' H₂ H₂' : HProp) :
    H₁ ==> H₁' →
    H₂ ==> H₂' →
    (H₁ \* H₂) ==> (H₁' \* H₂') := by
  intro M₁ M₂
  exact himpl_trans _ _ _ (himpl_frame_l _ _ _ M₁) (himpl_frame_r _ _ _ M₂)

theorem himpl_hstar_trans_l (H₁ H₂ H₃ H₄ : HProp) :
    H₁ ==> H₂ →
    H₂ \* H₃ ==> H₄ →
    H₁ \* H₃ ==> H₄ := by
  intro M₁ M₂
  exact himpl_trans_r _ _ _ M₂ (himpl_frame_l _ _ _ M₁)

theorem himpl_hstar_trans_r (H₁ H₂ H₃ H₄ : HProp) :
    H₁ ==> H₂ →
    H₃ \* H₂ ==> H₄ →
    H₃ \* H₁ ==> H₄ := by
  intro M₁ M₂
  exact himpl_trans_r _ _ _ M₂ (himpl_frame_r _ _ _ M₁)
```,
  // hpure의 성질
  "hpure_intro": ```lean
theorem hpure_intro (P : Prop) :
    P →
    \[P] Fmap.empty := by
  intro M; exact ⟨M, rfl⟩

theorem hpure_inv (P : Prop) (h : Heap) :
    \[P] h →
    P ∧ h = Fmap.empty := by
  intro ⟨p, M⟩; exact ⟨p, M⟩

theorem hstar_hpure_l (P : Prop) (H : HProp) (h : Heap) :
    (\[P] \* H) h = (P ∧ H h) := by
  apply propext
  unfold hpure
  rw [hstar_hexists]
  simp only [hstar_hempty_l]
  exact ⟨fun ⟨p, M⟩ => ⟨p, M⟩, fun ⟨p, M⟩ => ⟨p, M⟩⟩

theorem hstar_hpure_r (P : Prop) (H : HProp) (h : Heap) :
    (H \* \[P]) h = (H h ∧ P) := by
  rw [hstar_comm, hstar_hpure_l]
  exact propext And.comm

theorem himpl_hstar_hpure_r (P : Prop) (H H' : HProp) :
    P →
    (H ==> H') →
    H ==> (\[P] \* H') := by
  intro HP W h K
  rw [hstar_hpure_l]; exact ⟨HP, W h K⟩

theorem hpure_inv_hempty (P : Prop) (h : Heap) :
    \[P] h →
    P ∧ \[] h := by
  intro M
  rw [← hstar_hpure_l, hstar_hempty_r]; exact M

theorem hpure_intro_hempty (P : Prop) (h : Heap) :
    \[] h →
    P →
    \[P] h := by
  intro M N
  rw [← hstar_hempty_l \[P], hstar_hpure_r]; exact ⟨M, N⟩

theorem himpl_hempty_hpure (P : Prop) :
    P →
    \[] ==> \[P] := by
  intro HP h Hh; exact hpure_intro_hempty _ _ Hh HP

theorem himpl_hstar_hpure_l (P : Prop) (H H' : HProp) :
    (P → H ==> H') →
    (\[P] \* H) ==> H' := by
  intro W h Hh
  rw [hstar_hpure_l] at Hh
  exact W Hh.1 h Hh.2

theorem hempty_eq_hpure_true :
    \[] = \[True] := by
  apply himpl_antisym <;> intro h M
  · exact hpure_intro_hempty _ _ M trivial
  · exact (hpure_inv_hempty _ _ M).2

theorem hfalse_hstar_any (H : HProp) :
    \[False] \* H = \[False] := by
  apply himpl_antisym <;> intro h <;> rw [hstar_hpure_l] <;> intro M
  · exact M.1.elim
  · exact (hpure_inv_hempty _ _ M).1.elim
```,
  // hexists의 성질
  "hexists_intro": ```lean
theorem hexists_intro {A : Sort u} (x : A) (J : A → HProp) (h : Heap) :
    J x h →
    (hexists J) h := by
  intro M; exact ⟨x, M⟩

theorem hexists_inv {A : Sort u} (J : A → HProp) (h : Heap) :
    (hexists J) h →
    ∃ x, J x h := by
  intro ⟨x, M⟩; exact ⟨x, M⟩

theorem himpl_hexists_l {A : Sort u} (H : HProp) (J : A → HProp) :
    (∀ x, J x ==> H) →
    (hexists J) ==> H := by
  intro W h ⟨x, Hh⟩; exact W x h Hh

theorem himpl_hexists_r {A : Sort u} (x : A) (H : HProp) (J : A → HProp) :
    (H ==> J x) →
    H ==> (hexists J) := by
  intro W h K; exact ⟨x, W h K⟩

theorem himpl_hexists {A : Type} (J₁ J₂ : A → HProp) :
    J₁ ===> J₂ →
    hexists J₁ ==> hexists J₂ := by
  intro W
  apply himpl_hexists_l
  intro x
  exact himpl_hexists_r x _ _ (W x)
```,
  // hforall의 성질
  "hforall_intro": ```lean
theorem hforall_intro {A : Sort u} (J : A → HProp) (h : Heap) :
    (∀ x, J x h) →
    (hforall J) h := by
  intro M; exact M

theorem hforall_inv {A : Sort u} (J : A → HProp) (h : Heap) :
    (hforall J) h →
    ∀ x, J x h := by
  intro M; exact M

theorem himpl_hforall_r {A : Sort u} (J : A → HProp) (H : HProp) :
    (∀ x, H ==> J x) →
    H ==> (hforall J) := by
  intro M h Hh x; exact M x h Hh

theorem himpl_hforall_l {A : Sort u} (x : A) (J : A → HProp) (H : HProp) :
    (J x ==> H) →
    (hforall J) ==> H := by
  intro M h Hh; exact M h (Hh x)

theorem hforall_specialize {A : Sort u} (x : A) (J : A → HProp) :
    (hforall J) ==> (J x) := by
  exact himpl_hforall_l x _ _ (himpl_refl _)

theorem himpl_hforall {A : Type} (J₁ J₂ : A → HProp) :
    J₁ ===> J₂ →
    hforall J₁ ==> hforall J₂ := by
  intro W
  apply himpl_hforall_r
  intro x
  exact himpl_hforall_l x _ _ (W x)
```,
  // hwand의 성질
  "hwand_equiv": ```lean
theorem hwand_equiv (H₀ H₁ H₂ : HProp) :
    (H₀ ==> H₁ \-* H₂) ↔ (H₁ \* H₀ ==> H₂) := by
  unfold hwand
  constructor
  · intro M
    rw [hstar_comm]
    refine himpl_hstar_trans_l _ _ _ _ M ?_
    rw [hstar_hexists]
    apply himpl_hexists_l
    intro H
    rw [hstar_comm H, hstar_assoc, hstar_comm H H₁]
    exact himpl_hstar_hpure_l _ _ _ id
  · intro M
    apply himpl_hexists_r H₀
    conv => lhs; rw [← hstar_hempty_r H₀]
    apply himpl_frame_r
    exact himpl_hempty_hpure _ M

theorem himpl_hwand_r (H₁ H₂ H₃ : HProp) :
    H₂ \* H₁ ==> H₃ →
    H₁ ==> (H₂ \-* H₃) := by
  intro M; rw [hwand_equiv]; exact M

theorem himpl_hwand_r_inv (H₁ H₂ H₃ : HProp) :
    H₁ ==> (H₂ \-* H₃) →
    H₂ \* H₁ ==> H₃ := by
  intro M; rw [← hwand_equiv]; exact M

theorem hwand_cancel (H₁ H₂ : HProp) :
    H₁ \* (H₁ \-* H₂) ==> H₂ := by
  apply himpl_hwand_r_inv; exact himpl_refl _

theorem himpl_hempty_hwand_same (H : HProp) :
    \[] ==> (H \-* H) := by
  apply himpl_hwand_r; rw [hstar_hempty_r]; exact himpl_refl _

theorem hwand_hempty_l (H : HProp) :
    (\[] \-* H) = H := by
  apply himpl_antisym
  · conv => lhs; rw [← hstar_hempty_l (\[] \-* H)]
    exact hwand_cancel _ _
  · rw [hwand_equiv, hstar_hempty_l]; exact himpl_refl _

theorem hwand_hpure_l (P : Prop) (H : HProp) :
    P →
    (\[P] \-* H) = H := by
  intro HP
  apply himpl_antisym
  · have K := hwand_cancel \[P] H
    apply himpl_trans_r _ _ _ K
    exact himpl_hstar_hpure_r _ _ _ HP (himpl_refl _)
  · rw [hwand_equiv]
    exact himpl_hstar_hpure_l _ _ _ (fun _ => himpl_refl _)

theorem hwand_curry (H₁ H₂ H₃ : HProp) :
    (H₁ \* H₂) \-* H₃ ==> H₁ \-* (H₂ \-* H₃) := by
  apply himpl_hwand_r; apply himpl_hwand_r
  rw [← hstar_assoc, hstar_comm H₁ H₂]
  exact hwand_cancel _ _

theorem hwand_uncurry (H₁ H₂ H₃ : HProp) :
    H₁ \-* (H₂ \-* H₃) ==> (H₁ \* H₂) \-* H₃ := by
  rw [hwand_equiv, hstar_comm H₁ H₂, hstar_assoc]
  apply himpl_hstar_trans_r
  · exact hwand_cancel _ _
  · exact hwand_cancel _ _

theorem hwand_curry_eq (H₁ H₂ H₃ : HProp) :
    (H₁ \* H₂) \-* H₃ = H₁ \-* (H₂ \-* H₃) := by
  apply himpl_antisym
  · exact hwand_curry _ _ _
  · exact hwand_uncurry _ _ _

theorem hwand_inv (h₁ h₂ : Heap) (H₁ H₂ : HProp) :
    (H₁ \-* H₂) h₂ →
    H₁ h₁ →
    Fmap.Disjoint h₁ h₂ →
    H₂ (h₁ \u h₂) := by
  intro M₂ M₁ D
  unfold hwand at M₂
  obtain ⟨H₀, M₃⟩ := hexists_inv _ _ M₂
  obtain ⟨h₀, h₃, P₁, P₃, _, U⟩ := hstar_inv _ _ _ M₃
  obtain ⟨P₄, E₃⟩ := hpure_inv _ _ P₃
  subst h₂ h₃
  rw [Fmap.union_empty_r] at D ⊢
  exact P₄ _ (hstar_intro _ _ _ _ M₁ P₁ D)
```,
  // qwand의 성질
  "qwand_equiv": ```lean
theorem qwand_equiv (H : HProp) {A : Type} (Q₁ Q₂ : A → HProp) :
    H ==> (Q₁ \--* Q₂) ↔ (Q₁ \*+ H) ===> Q₂ := by
  unfold qwand
  constructor
  · intro M x
    show Q₁ x \* H ==> Q₂ x
    rw [hstar_comm]
    refine himpl_hstar_trans_l _ _ _ _ M ?_
    apply himpl_trans
    · exact hstar_hforall _ _
    · apply himpl_hforall_l x
      rw [hstar_comm]
      exact hwand_cancel _ _
  · intro M
    apply himpl_hforall_r
    intro x
    rw [hwand_equiv]
    exact M x

theorem qwand_cancel {A : Type} (Q₁ Q₂ : A → HProp) :
    Q₁ \*+ (Q₁ \--* Q₂) ===> Q₂ := by
  rw [← qwand_equiv]; exact himpl_refl _

theorem himpl_qwand_r {A : Type} (Q₁ Q₂ : A → HProp) (H : HProp) :
    Q₁ \*+ H ===> Q₂ →
    H ==> (Q₁ \--* Q₂) := by
  intro M; rw [qwand_equiv]; exact M

theorem qwand_specialize {A : Type} (x : A) (Q₁ Q₂ : A → HProp) :
    (Q₁ \--* Q₂) ==> (Q₁ x \-* Q₂ x) := by
  exact himpl_hforall_l x _ _ (himpl_refl _)
```,
  // htop의 성질
  "htop_intro": ```lean
theorem htop_intro (h : Heap) :
    \Top h := by
  exact ⟨(· = h), rfl⟩

theorem himpl_htop_r (H : HProp) :
    H ==> \Top := by
  intro h _; exact htop_intro h

theorem htop_eq :
    \Top = (\exists H, H) := by
  rfl

theorem hstar_htop_htop :
    \Top \* \Top = \Top := by
  apply himpl_antisym
  · exact himpl_htop_r _
  · conv => lhs; rw [← hstar_hempty_r \Top]
    apply himpl_frame_r
    exact himpl_htop_r _
```,
  // hsingle의 성질
  "hsingle_intro": ```lean
theorem hsingle_intro (p : Loc) (v : Val) :
    (p ~~> v) (Fmap.single p v) := by
  rfl

theorem hsingle_inv (p : Loc) (v : Val) (h : Heap) :
    (p ~~> v) h →
    h = Fmap.single p v := by
  intro M; exact M

theorem hstar_hsingle_same_loc (p : Loc) (w₁ w₂ : Val) :
    (p ~~> w₁) \* (p ~~> w₂) ==> \[False] := by
  intro h ⟨h₁, h₂, E₁, E₂, D, _⟩
  exfalso
  unfold hsingle at E₁ E₂
  subst E₁ E₂
  exact Fmap.disjoint_single_single_same_inv _ _ _ D
```,
  // haffine과 hgc의 정의와 성질
  "haffine": ```lean
def haffine (_ : HProp) : Prop :=
  True

theorem haffine_hany (H : HProp) :
    haffine H := by
  unfold haffine; trivial

theorem haffine_hempty :
    haffine \[] := by
  exact haffine_hany _

def hgc : HProp := -- \exists H, \[haffine H] \* H 와 동치
  htop

scoped notation "\\GC" => hgc

theorem haffine_hgc :
    haffine \GC := by
  exact haffine_hany _

theorem himpl_hgc_r (H : HProp) :
    haffine H →
    H ==> \GC := by
  intro _; exact himpl_htop_r _

theorem hstar_hgc_hgc :
    \GC \* \GC = \GC := by
  exact hstar_htop_htop
```,
  "haffine과 hgc의 정의와 성질 1": [
==== `xsimpl`을 얻기 위한 타입 클래스 인스턴스 <slf-LibSepReference--3-3-13>
],
  "haffine과 hgc의 정의와 성질 2": none,
  "haffine과 hgc의 정의와 성질 3": [
이제 `xsimpl`을 쓰는 데 필요한 타입 클래스 `XsimplParams`의 인스턴스를 만들 준비가 되었습니다. `xsimpl`의 사용 예는 #link(<slf-Himpl>)[Himpl] 장에 나와 있습니다.
],
  "haffine과 hgc의 정의와 성질 4": ```lean
-- Coq의 `Module Export HS := LibSepSimpl.XsimplSetup(SepSimplArgs)`:
-- 위의 정의와 성질로 `XsimplParams`의 인스턴스를 만듭니다. 이제 `xsimpl`,
-- `xpull`, `xchange` 같은 택틱을 이 장의 힙 술어에 쓸 수 있습니다.
instance : SLF.LibSepSimpl.XsimplParams HProp where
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

-- 다음 장들이 이름으로 쓰는 일반 보조정리를 이 장의 힙 술어로 다시 진술합니다.
-- 증명은 `SLF.LibSepSimpl`의 일반형 보조정리입니다.
theorem himpl_of_eq (H₁ H₂ : HProp) :
    H₁ = H₂ →
    H₁ ==> H₂ :=
  SLF.LibSepSimpl.himpl_of_eq H₁ H₂

theorem himpl_of_eq_sym (H₁ H₂ : HProp) :
    H₁ = H₂ →
    H₂ ==> H₁ :=
  SLF.LibSepSimpl.himpl_of_eq_sym H₁ H₂

theorem qimpl_trans {A : Type} (Q₂ Q₁ Q₃ : A → HProp) :
    (Q₁ ===> Q₂) →
    (Q₂ ===> Q₃) →
    (Q₁ ===> Q₃) :=
  SLF.LibSepSimpl.qimpl_trans Q₂ Q₁ Q₃

theorem qimpl_antisym {A : Type} (Q₁ Q₂ : A → HProp) :
    (Q₁ ===> Q₂) →
    (Q₂ ===> Q₁) →
    (Q₁ = Q₂) :=
  SLF.LibSepSimpl.qimpl_antisym Q₁ Q₂

theorem hstar_comm_assoc (H₁ H₂ H₃ : HProp) :
    H₁ \* H₂ \* H₃ = H₂ \* H₁ \* H₃ :=
  SLF.LibSepSimpl.hstar_comm_assoc H₁ H₂ H₃

theorem star_post_empty {B : Type} (Q : B → HProp) :
    Q \*+ \[] = Q :=
  SLF.LibSepSimpl.star_post_empty Q

theorem xchange_lemma (H₁ H₂ H₃ H₄ : HProp) :
    H₁ ==> H₂ →
    H₃ ==> H₁ \* (H₂ \-* SLF.LibSepSimpl.protect H₄) →
    H₃ ==> H₄ :=
  SLF.LibSepSimpl.xchange_lemma H₁ H₂ H₃ H₄

-- `x ~> S`(표현 술어)도 이 장의 이름공간에서 쓸 수 있게 합니다.
scoped notation:60 x:61 " ~> " S:61 => SLF.LibSepSimpl.repr (hprop := HProp) S x

-- `rew_heap`이 이 장의 힙 술어에서도 일하도록, 구체형 보조정리로 규칙을
-- 덧붙입니다(일반형 규칙보다 먼저 시도됩니다).
macro_rules
  | `(tactic| rew_heap) =>
    `(tactic| simp -failIfUnchanged only [hstar_hempty_l, hstar_hempty_r, hstar_assoc,
        star_post_empty, hwand_hempty_l])
macro_rules
  | `(tactic| rew_heap at $h:ident) =>
    `(tactic| simp -failIfUnchanged only [hstar_hempty_l, hstar_hempty_r, hstar_assoc,
        star_post_empty, hwand_hempty_l] at $h:ident)
macro_rules
  | `(tactic| rew_heap at *) =>
    `(tactic| simp -failIfUnchanged only [hstar_hempty_l, hstar_hempty_r, hstar_assoc,
        star_post_empty, hwand_hempty_l] at *)
```,
  "haffine과 hgc의 정의와 성질 5": ```lean
-- Coq의 `Global Opaque`: 이제부터 정의를 펼치지 않고 위의 보조정리로만
-- 다룹니다. 꼭 펼쳐야 하면 `unfold`를 씁니다.
attribute [irreducible] hempty hpure hstar hsingle hexists hforall
  hwand qwand htop hgc haffine
```,
  "haffine과 hgc의 정의와 성질 6": [
메타 함수 `xsimplHookHsingle p`는 `xsimpl`의 일부로 동작합니다. 아래의 명세는 #link(<slf-LibSepSimpl>)[LibSepSimpl] 장에서 설명하는 `xsimpl`의 불변식들을 염두에 두어야만 이해할 수 있습니다. 이 함수는 `Xsimpl (Hla, Hlw, Hlt) HR` 꼴의 목표에 대해 호출되며, 여기서 `Hla`는 `H₁ \* .. \* Hn \* \[]` 꼴입니다. `xsimplHookHsingle p`는 `Hi`들 가운데에서 `p ~~> v'` 꼴의 힙 술어를 찾습니다. 하나를 찾으면 그 `Hi`를 맨 앞, 즉 `H₁` 바로 앞으로 옮깁니다. 그런 다음 그것을 `HR`에 나타나는 `p ~~> v`와 상쇄합니다. 찾지 못하면 이 함수는 실패합니다.
],
  "xsimpl_hook_hsingle": ```lean
/-- Coq의 `xsimpl_hook_hsingle p`: 좌변에서 `p ~~> _`를 골라 우변의
    `p ~~> _`와 상쇄하고, 두 값이 같다는 목표를 남깁니다. 위치는 Coq의 Ltac
    패턴 `hsingle p ?v'`처럼 메타 변수를 할당하지 않고 비교합니다
    (`withNewMCtxDepth`): 우변의 위치가 아직 정해지지 않은 메타 변수이면 이
    규칙은 아무것도 고르지 않고, `xsimpl`의 일반적인 상쇄가 값까지 맞는 항목을
    찾습니다. -/
def xsimplHookHsingle (p : Expr) : TacticM Unit := do
  let x ← SLF.LibSepSimpl.getXGoal
  SLF.LibSepSimpl.xsimplPickSt fun H' => do
    let H' ← instantiateMVars H'
    if H'.isAppOfArity ``hsingle 2 then
      withNewMCtxDepth (withReducible (isDefEq (H'.getArg! 0) p))
    else
      return false
  SLF.LibSepSimpl.applyCancelEq x.c ``SLF.LibSepSimpl.xsimpl_lr_cancel_eq
```,
  "xsimpl_hook": ```lean
-- Coq의 `Ltac xsimpl_hook H ::= …`: `xsimpl_hook`에 규칙을 덧붙입니다.
-- 우변 누적기의 첫 항목이 `p ~~> v`이면 위의 함수를 부릅니다.
elab_rules : tactic
  | `(tactic| xsimpl_hook) => do
    let x ← SLF.LibSepSimpl.getXGoal
    let some (.hstar, #[H, _]) ← x.c.view x.hrt | throwError "xsimpl_hook"
    let H ← instantiateMVars H
    unless H.isAppOfArity ``hsingle 2 do throwError "xsimpl_hook"
    xsimplHookHsingle (H.getArg! 0)
```,
  "math_0": ```lean
-- Coq의 `Ltac math_0 ::= …`: `math`가 `downto`, `upto`를 펼치고 `Val.int`의
-- 단사성을 쓰도록 규칙을 덧붙입니다. `lia`는 `Loc` 타입의 등식을 `Nat`의
-- 등식으로 알아보지 못하므로 먼저 `Loc`을 펼칩니다. Coq의 `lia`처럼 곱을 다항식으로
-- 정규화하도록(`x * (i + 1) = (i + 1) * x`) `lia`에 `+ring`을 줍니다. `focus`는
-- 전처리가 목표를 닫았을 때 `math`가 다음 목표로 넘어가지 않게 합니다.
macro_rules
  | `(tactic| math) =>
    `(tactic| focus
               ((try dsimp only [Loc] at *) <;>
                (simp -failIfUnchanged only [SLF.TLC.downto, SLF.TLC.upto, Val.int.injEq] at *)
                <;> lia +ring))
```,
  // haffine의 성질
  "haffine_hempty": ```lean
-- Coq는 여기서 `haffine_hempty`와 `haffine_hgc`를 한 번 더 증명하지만, Lean에서는
-- 같은 이름을 다시 정의할 수 없으므로 블록 48의 것을 그대로 씁니다.
theorem haffine_hpure (P : Prop) :
    haffine \[P] := by
  exact haffine_hany _

theorem haffine_hstar (H₁ H₂ : HProp) :
    haffine H₁ →
    haffine H₂ →
    haffine (H₁ \* H₂) := by
  intro _ _; exact haffine_hany _

theorem haffine_hexists {A : Sort u} (J : A → HProp) :
    (∀ x, haffine (J x)) →
    haffine (\exists x, (J x)) := by
  intro _; exact haffine_hany _

theorem haffine_hforall {A : Sort u} [Inhabited A] (J : A → HProp) :
    (∀ x, haffine (J x)) →
    haffine (\forall x, (J x)) := by
  intro _; exact haffine_hany _

theorem haffine_hstar_hpure (P : Prop) (H : HProp) :
    (P → haffine H) →
    haffine (\[P] \* H) := by
  intro _; exact haffine_hany _
```,
  "xaffine_core": ```lean
-- Coq의 `Ltac xaffine_core tt ::= …`: `xaffine`에 규칙을 덧붙입니다.
macro_rules
  | `(tactic| xaffine) =>
    `(tactic| repeat (first
        | apply haffine_hempty
        | apply haffine_hpure
        | apply haffine_hstar
        | (apply haffine_hexists; intro)
        | (apply haffine_hforall; intro)
        | apply haffine_hgc
        | apply haffine_hany))
```,
  // 추론 규칙
  "추론 규칙 1": none,
  // 분리 논리 삼중쌍의 정의
  "triple": ```lean
def Triple (t : Trm) (H : HProp) (Q : Val → HProp) : Prop :=
  ∀ s, H s → Eval s t Q
```,
  "분리 논리 삼중쌍의 정의 1": [
포인터를 반환하는 함수의 사후 조건을 위한 편리한 표기법을 도입합니다. `funloc p => H`는 `fun (r : Val) => \exists (p : Loc), \[r = Val.loc p] \* H`의 줄임말입니다.
],
  "분리 논리 삼중쌍의 정의 2": ```lean
-- `funloc p => H`는 `fun r => \exists p, \[r = Val.loc p] \* H`의 줄임말입니다.
scoped macro "funloc " p:ident " => " H:term : term =>
  `(fun (r : Val) => \exists $p:ident, \[r = Val.loc $p] \* $H)
```,
  // 작은 걸음 의미론에 대한 삼중쌍의 건전성
  "terminates": ```lean
inductive Terminates : Heap → Trm → Prop where
  | step {s : Heap} {t : Trm} :
      (∀ s' t', Step s t s' t' → Terminates s' t') →
      Terminates s t
```,
  "safe": ```lean
def Safe (s : Heap) (t : Trm) : Prop :=
  ∀ s' t', Steps s t s' t' → NotStuck s' t'
```,
  "correct": ```lean
def Correct (s : Heap) (t : Trm) (Q : Val → HProp) : Prop :=
  ∀ s' (v : Val), Steps s t s' v → Q v s'
```,
  "seval": ```lean
inductive SEval : Heap → Trm → (Val → HProp) → Prop where
  | val {s : Heap} {v : Val} {Q : Val → HProp} :
      Q v s →
      SEval s v Q
  | step {s : Heap} {t : Trm} {Q : Val → HProp} :
      Reducible s t → -- (∃ s' t', Step s t s' t')
      (∀ s' t', Step s t s' t' → SEval s' t' Q) →
      SEval s t Q
```,
  "seval_terminates": ```lean
theorem seval_terminates (s : Heap) (t : Trm) (Q : Val → HProp) :
    SEval s t Q →
    Terminates s t := by
  intro M
  induction M with
  | val _ => exact Terminates.step (fun _ _ R => by cases R)
  | step _ _ IH => exact Terminates.step IH

theorem seval_safe (s : Heap) (t : Trm) (Q : Val → HProp) :
    SEval s t Q →
    Safe s t := by
  intro M s' t' R
  induction R with
  | refl =>
    cases M with
    | val _ => exact Or.inl True.intro
    | step K _ => exact Or.inr K
  | step S _ IHR =>
    cases M with
    | val _ => cases S
    | step _ K => exact IHR (K _ _ S)

theorem seval_correct (s : Heap) (t : Trm) (Q : Val → HProp) :
    SEval s t Q →
    Correct s t Q := by
  intro M
  induction M with
  | val K =>
    intro s' v R
    cases R with
    | refl => exact K
    | step S _ => cases S
  | step K _ IH =>
    intro s' v R
    cases R with
    | refl => obtain ⟨_, _, R⟩ := K; cases R
    | step S R' => exact IH _ _ S _ _ R'
```,
  "false_step": ```lean
/-- Coq의 `false_step`: 값이 한 걸음 간다는 가설이나, 기본 연산을 값에 적용한
    항이 한 걸음 간다는 가설을 거꾸로 따져 목표를 닫습니다. 닫지 못하면
    실패합니다. -/
scoped macro "false_step" : tactic =>
  `(tactic| solve
    | repeat' (first
        | contradiction
        | cases ‹Step _ (Trm.val _) _ _›
        | cases ‹Step _ (Trm.app (Trm.val (Val.prim _)) (Trm.val _)) _ _›))
```,
  "seval_fun": ```lean
theorem seval_fun (s : Heap) (x : Var) (t₁ : Trm) (Q : Val → HProp) :
    Q (Val.fun x t₁) s →
    SEval s (Trm.fun x t₁) Q := by
  intro M
  apply SEval.step
  · exact ⟨_, _, Step.fun⟩
  · intro s' t' R
    cases R
    exact SEval.val M

theorem seval_fix (s : Heap) (f x : Var) (t₁ : Trm) (Q : Val → HProp) :
    Q (Val.fix f x t₁) s →
    SEval s (Trm.fix f x t₁) Q := by
  intro M
  apply SEval.step
  · exact ⟨_, _, Step.fix⟩
  · intro s' t' R
    cases R
    exact SEval.val M

theorem seval_app_fun (s : Heap) (x : Var) (v₁ v₂ : Val) (t₁ : Trm) (Q : Val → HProp) :
    v₁ = Val.fun x t₁ →
    SEval s (subst x v₂ t₁) Q →
    SEval s (Trm.app v₁ v₂) Q := by
  intro E M
  apply SEval.step
  · exact ⟨_, _, Step.appFun E⟩
  · intro s' t' R
    subst E
    cases R with
    | appFun E' => cases E'; exact M
    | _ => false_step

theorem seval_app_fix (s : Heap) (f x : Var) (v₁ v₂ : Val) (t₁ : Trm) (Q : Val → HProp) :
    v₁ = Val.fix f x t₁ →
    SEval s (subst x v₂ (subst f v₁ t₁)) Q →
    SEval s (Trm.app v₁ v₂) Q := by
  intro E M
  apply SEval.step
  · exact ⟨_, _, Step.appFix E⟩
  · intro s' t' R
    subst E
    cases R with
    | appFix E' => cases E'; exact M
    | _ => false_step

theorem seval_seq (s : Heap) (t₁ t₂ : Trm) (Q₁ Q : Val → HProp) :
    SEval s t₁ Q₁ →
    (∀ s₁ v₁, Q₁ v₁ s₁ → SEval s₁ t₂ Q) →
    SEval s (Trm.seq t₁ t₂) Q := by
  intro M₁ M₂
  induction M₁ with
  | val K =>
    apply SEval.step
    · exact ⟨_, _, Step.seq⟩
    · intro s' t' R
      cases R with
      | seqCtx R' => cases R'
      | seq => exact M₂ _ _ K
  | step K _ IH =>
    obtain ⟨s', t', RE⟩ := K
    apply SEval.step
    · exact ⟨_, _, Step.seqCtx RE⟩
    · intro s'' t'' R
      cases R with
      | seqCtx R' => exact IH _ _ R' M₂
      | seq => cases RE

theorem seval_let (s : Heap) (x : Var) (t₁ t₂ : Trm) (Q₁ Q : Val → HProp) :
    SEval s t₁ Q₁ →
    (∀ s₁ v₁, Q₁ v₁ s₁ → SEval s₁ (subst x v₁ t₂) Q) →
    SEval s (Trm.let x t₁ t₂) Q := by
  intro M₁ M₂
  induction M₁ with
  | val K =>
    apply SEval.step
    · exact ⟨_, _, Step.let⟩
    · intro s' t' R
      cases R with
      | letCtx R' => cases R'
      | «let» => exact M₂ _ _ K
  | step K _ IH =>
    obtain ⟨s', t', RE⟩ := K
    apply SEval.step
    · exact ⟨_, _, Step.letCtx RE⟩
    · intro s'' t'' R
      cases R with
      | letCtx R' => exact IH _ _ R' M₂
      | «let» => cases RE

theorem seval_app_arg1 (t₁ t₂ : Trm) (Q₁ : Val → HProp) (s₁ : Heap) (Q : Val → HProp) :
    SEval s₁ t₁ Q₁ →
    (∀ v₁ s₂, Q₁ v₁ s₂ → SEval s₂ (v₁ t₂) Q) →
    SEval s₁ (t₁ t₂) Q := by
  intro M₁ M₂
  induction M₁ with
  | val K => exact M₂ _ _ K
  | step K _ IH =>
    obtain ⟨s', t', RE⟩ := K
    apply SEval.step
    · exact ⟨_, _, Step.appArg1 RE⟩
    · intro s'' t'' R
      cases R with
      | appArg1 R' => exact IH _ _ R' M₂
      | _ => false_step

theorem seval_app_arg2 (v₁ : Val) (t₂ : Trm) (Q₁ : Val → HProp) (s₁ : Heap) (Q : Val → HProp) :
    SEval s₁ t₂ Q₁ →
    (∀ v₂ s₂, Q₁ v₂ s₂ → SEval s₂ (v₁ v₂) Q) →
    SEval s₁ (v₁ t₂) Q := by
  intro M₁ M₂
  induction M₁ with
  | val K => exact M₂ _ _ K
  | step K _ IH =>
    obtain ⟨s', t', RE⟩ := K
    apply SEval.step
    · exact ⟨_, _, Step.appArg2 RE⟩
    · intro s'' t'' R
      cases R with
      | appArg2 R' => exact IH _ _ R' M₂
      | _ => false_step

theorem seval_if (s : Heap) (b : Bool) (t₁ t₂ : Trm) (Q : Val → HProp) :
    SEval s (if b then t₁ else t₂) Q →
    SEval s (Trm.if b t₁ t₂) Q := by
  intro M
  apply SEval.step
  · exact ⟨_, _, Step.if⟩
  · intro s' t' R
    cases R
    exact M

theorem seval_of_eval (s : Heap) (t : Trm) (Q : Val → HProp) :
    Eval s t Q →
    SEval s t Q := by
  intro M
  induction M with
  | val K => exact SEval.val K
  | «fun» K => exact seval_fun _ _ _ _ K
  | fix K => exact seval_fix _ _ _ _ _ K
  | appArg1 _ _ _ IH₁ IH₂ => exact seval_app_arg1 _ _ _ _ _ IH₁ IH₂
  | appArg2 _ _ _ IH₁ IH₂ => exact seval_app_arg2 _ _ _ _ _ IH₁ IH₂
  | appFun E _ IH => exact seval_app_fun _ _ _ _ _ _ E IH
  | appFix E _ IH => exact seval_app_fix _ _ _ _ _ _ _ E IH
  | seq _ _ IH₁ IH₂ => exact seval_seq _ _ _ _ _ IH₁ (fun s₁ v₁ K => IH₂ v₁ s₁ K)
  | «let» _ _ IH₁ IH₂ => exact seval_let _ _ _ _ _ _ IH₁ (fun s₁ v₁ K => IH₂ v₁ s₁ K)
  | «if» _ IH => exact seval_if _ _ _ _ _ IH
  | unop HE K =>
    apply SEval.step
    · cases HE with
      | neg => exact ⟨_, _, Step.neg⟩
      | opp => exact ⟨_, _, Step.opp⟩
      | rand N => exact ⟨_, _, Step.rand (n₁ := 0) ⟨Int.le_refl 0, N⟩⟩
    · intro s' t' R
      cases R <;> (try false_step) <;> cases HE
      all_goals (apply SEval.val; apply K; first | rfl | exact ⟨_, rfl, ‹_›⟩)
  | binop HE K =>
    apply SEval.step
    · cases HE
      all_goals first
        | exact ⟨_, _, Step.eq⟩ | exact ⟨_, _, Step.neq⟩
        | exact ⟨_, _, Step.add⟩ | exact ⟨_, _, Step.sub⟩ | exact ⟨_, _, Step.mul⟩
        | exact ⟨_, _, Step.div ‹_›⟩ | exact ⟨_, _, Step.mod ‹_›⟩
        | exact ⟨_, _, Step.le⟩ | exact ⟨_, _, Step.lt⟩
        | exact ⟨_, _, Step.ge⟩ | exact ⟨_, _, Step.gt⟩
        | exact ⟨_, _, Step.ptrAdd ‹_›⟩
    · intro s' t' R
      cases R
      all_goals (try cases ‹Step _ (Trm.app (Trm.val _) (Trm.val _)) _ _›)
      all_goals (try cases ‹Step _ (Trm.val _) _ _›)
      all_goals (try subst_vars)
      all_goals cases HE
      all_goals (apply SEval.val; apply K; first | rfl | (congr 1; math))
  | @ref s₀ v₀ _ K =>
    apply SEval.step
    · obtain ⟨p, D, _⟩ := Fmap.exists_fresh null s₀
      exact ⟨_, _, Step.ref (v := v₀) D⟩
    · intro s' t' R
      cases R with
      | ref D => exact SEval.val (K _ D)
      | _ => false_step
  | get D K =>
    apply SEval.step
    · exact ⟨_, _, Step.get D⟩
    · intro s' t' R
      cases R with
      | get _ => exact SEval.val K
      | _ => false_step
  | set D K =>
    apply SEval.step
    · exact ⟨_, _, Step.set D⟩
    · intro s' t' R
      cases R with
      | set _ => exact SEval.val K
      | _ =>
        all_goals (try cases ‹Step _ (Trm.app (Trm.val _) (Trm.val _)) _ _›)
        all_goals false_step
  | free D K =>
    apply SEval.step
    · exact ⟨_, _, Step.free D⟩
    · intro s' t' R
      cases R with
      | free _ => exact SEval.val K
      | _ => false_step
```,
  "triple_sound": ```lean
theorem triple_sound (t : Trm) (H : HProp) (Q : Val → HProp) :
    Triple t H Q →
    ∀ s, H s → Terminates s t ∧ Safe s t ∧ Correct s t Q := by
  intro M s Hs
  have M' := seval_of_eval _ _ _ (M s Hs)
  exact ⟨seval_terminates _ _ _ M', seval_safe _ _ _ M', seval_correct _ _ _ M'⟩
```,
  // eval 술어의 구조적 성질
  "eval 술어의 구조적 성질 1": ```lean
-- Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로 Coq의
-- `Hint Constructors eval`은 옮기지 않습니다. 아래 증명은 생성자를 직접
-- 적용합니다.
section EvalProp
```,
  "eval_conseq": ```lean
theorem eval_conseq (s : Heap) (t : Trm) (Q₁ Q₂ : Val → HProp) :
    Eval s t Q₁ →
    Q₁ ===> Q₂ →
    Eval s t Q₂ := by
  intro M W
  have W' : ∀ v h, Q₁ v h → Q₂ v h := fun v h K => W v h K
  clear W
  induction M with
  | val K => exact Eval.val (W' _ _ K)
  | «fun» K => exact Eval.fun (W' _ _ K)
  | fix K => exact Eval.fix (W' _ _ K)
  | appArg1 C M₁ _ _ IH₂ => exact Eval.appArg1 C M₁ (fun v₁ s₂ K => IH₂ v₁ s₂ K W')
  | appArg2 C M₁ _ _ IH₂ => exact Eval.appArg2 C M₁ (fun v₂ s₂ K => IH₂ v₂ s₂ K W')
  | appFun E _ IH => exact Eval.appFun E (IH W')
  | appFix E _ IH => exact Eval.appFix E (IH W')
  | seq M₁ _ _ IH₂ => exact Eval.seq M₁ (fun v₁ s₂ K => IH₂ v₁ s₂ K W')
  | «let» M₁ _ _ IH₂ => exact Eval.let M₁ (fun v₁ s₂ K => IH₂ v₁ s₂ K W')
  | «if» _ IH => exact Eval.if (IH W')
  | unop HE K => exact Eval.unop HE (fun v Hv => W' _ _ (K v Hv))
  | binop HE K => exact Eval.binop HE (fun v Hv => W' _ _ (K v Hv))
  | ref K => exact Eval.ref (fun p D => W' _ _ (K p D))
  | get D K => exact Eval.get D (W' _ _ K)
  | set D K => exact Eval.set D (W' _ _ K)
  | free D K => exact Eval.free D (W' _ _ K)
```,
  "eval_frame": ```lean
theorem eval_frame (h₁ h₂ : Heap) (t : Trm) (Q : Val → HProp) :
    Eval h₁ t Q →
    Fmap.Disjoint h₁ h₂ →
    Eval (h₁ \u h₂) t (Q \*+ (· = h₂)) := by
  intro M HD
  induction M generalizing h₂ with
  | val K => exact Eval.val (hstar_intro _ _ _ _ K rfl HD)
  | «fun» K => exact Eval.fun (hstar_intro _ _ _ _ K rfl HD)
  | fix K => exact Eval.fix (hstar_intro _ _ _ _ K rfl HD)
  | appArg1 C _ _ IH₁ IH₂ =>
    refine Eval.appArg1 C (IH₁ h₂ HD) ?_
    intro v₁ s₂ HK
    obtain ⟨h₁', h₂', K₁', K₂', KD, KU⟩ := hstar_inv _ _ _ HK
    have E : h₂' = h₂ := K₂'
    subst E KU
    exact IH₂ _ _ K₁' _ KD
  | appArg2 C _ _ IH₁ IH₂ =>
    refine Eval.appArg2 C (IH₁ h₂ HD) ?_
    intro v₂ s₂ HK
    obtain ⟨h₁', h₂', K₁', K₂', KD, KU⟩ := hstar_inv _ _ _ HK
    have E : h₂' = h₂ := K₂'
    subst E KU
    exact IH₂ _ _ K₁' _ KD
  | appFun E _ IH => exact Eval.appFun E (IH h₂ HD)
  | appFix E _ IH => exact Eval.appFix E (IH h₂ HD)
  | seq _ _ IH₁ IH₂ =>
    refine Eval.seq (IH₁ h₂ HD) ?_
    intro v₁ s₂ HK
    obtain ⟨h₁', h₂', K₁', K₂', KD, KU⟩ := hstar_inv _ _ _ HK
    have E : h₂' = h₂ := K₂'
    subst E KU
    exact IH₂ _ _ K₁' _ KD
  | «let» _ _ IH₁ IH₂ =>
    refine Eval.let (IH₁ h₂ HD) ?_
    intro v₁ s₂ HK
    obtain ⟨h₁', h₂', K₁', K₂', KD, KU⟩ := hstar_inv _ _ _ HK
    have E : h₂' = h₂ := K₂'
    subst E KU
    exact IH₂ _ _ K₁' _ KD
  | «if» _ IH => exact Eval.if (IH h₂ HD)
  | unop HE K => exact Eval.unop HE (fun v Hv => hstar_intro _ _ _ _ (K v Hv) rfl HD)
  | binop HE K => exact Eval.binop HE (fun v Hv => hstar_intro _ _ _ _ (K v Hv) rfl HD)
  | ref K =>
    apply Eval.ref
    intro p Hp
    rw [Fmap.indom_union_eq, not_or] at Hp
    obtain ⟨Hp₁, Hp₂⟩ := Hp
    rw [Fmap.update_union_not_r _ _ _ _ Hp₂]
    exact hstar_intro _ _ _ _ (K p Hp₁) rfl (Fmap.disjoint_update_not_r _ _ _ _ HD Hp₂)
  | get D K =>
    apply Eval.get
    · rw [Fmap.indom_union_eq]; exact Or.inl D
    · rw [Fmap.read_union_l _ _ _ D]; exact hstar_intro _ _ _ _ K rfl HD
  | set D K =>
    apply Eval.set
    · rw [Fmap.indom_union_eq]; exact Or.inl D
    · rw [Fmap.update_union_l _ _ _ _ D]
      exact hstar_intro _ _ _ _ K rfl (Fmap.disjoint_update_l _ _ _ _ HD D)
  | free D K =>
    apply Eval.free
    · rw [Fmap.indom_union_eq]; exact Or.inl D
    · rw [Fmap.remove_disjoint_union_l _ _ _ D HD]
      exact hstar_intro _ _ _ _ K rfl (Fmap.disjoint_remove_l _ _ _ HD)

end EvalProp
```,
  // 구조 규칙
  "triple_conseq": ```lean
theorem triple_conseq (t : Trm) (H' : HProp) (Q' : Val → HProp) (H : HProp) (Q : Val → HProp) :
    Triple t H' Q' →
    H ==> H' →
    Q' ===> Q →
    Triple t H Q := by
  intro M MH MQ s HF
  exact eval_conseq _ _ _ _ (M s (MH s HF)) MQ

theorem triple_frame (t : Trm) (H : HProp) (Q : Val → HProp) (H' : HProp) :
    Triple t H Q →
    Triple t (H \* H') (Q \*+ H') := by
  intro M h HF
  obtain ⟨h₁, h₂, M₁, M₂, MD, MU⟩ := hstar_inv _ _ _ HF
  subst MU
  apply eval_conseq _ _ _ _ (eval_frame _ _ _ _ (M _ M₁) MD)
  xsimpl
  intro h' E
  subst E
  exact M₂
```,
  "triple_hpure": ```lean
theorem triple_hpure (t : Trm) (P : Prop) (H : HProp) (Q : Val → HProp) :
    (P → Triple t H Q) →
    Triple t (\[P] \* H) Q := by
  intro M h HF
  rw [hstar_hpure_l] at HF
  exact M HF.1 h HF.2

theorem triple_hexists (t : Trm) {A : Type} (J : A → HProp) (Q : Val → HProp) :
    (∀ (x : A), Triple t (J x) Q) →
    Triple t (hexists J) Q := by
  intro M h Hh
  obtain ⟨x, Hh⟩ := hexists_inv _ _ Hh
  exact M x h Hh

theorem triple_hforall (t : Trm) {A : Type} (x : A) (J : A → HProp) (Q : Val → HProp) :
    Triple t (J x) Q →
    Triple t (hforall J) Q := by
  intro M
  exact triple_conseq _ _ _ _ _ M (hforall_specialize _ _) (qimpl_refl _)

theorem triple_hwand_hpure_l (t : Trm) (P : Prop) (H : HProp) (Q : Val → HProp) :
    P →
    Triple t H Q →
    Triple t (\[P] \-* H) Q := by
  intro HP M
  refine triple_conseq _ _ _ _ _ M ?_ (qimpl_refl _)
  rw [hwand_hpure_l _ _ HP]
  exact himpl_refl _
```,
  "triple_hpure'": ```lean
axiom triple_hpure' (t : Trm) (P : Prop) (Q : Val → HProp) :
    (P → Triple t \[] Q) →
    Triple t \[P] Q
```,
  "triple_named_heap": ```lean
theorem triple_named_heap (t : Trm) (H : HProp) (Q : Val → HProp) :
    (∀ h, H h → Triple t (· = h) Q) →
    Triple t H Q := by
  intro M s Hs
  exact M s Hs s rfl
```,
  "triple_conseq_frame": ```lean
theorem triple_conseq_frame (H₂ H₁ : HProp) (Q₁ : Val → HProp) (t : Trm) (H : HProp)
    (Q : Val → HProp) :
    Triple t H₁ Q₁ →
    H ==> H₁ \* H₂ →
    Q₁ \*+ H₂ ===> Q →
    Triple t H Q := by
  intro M WH WQ
  exact triple_conseq _ _ _ _ _ (triple_frame _ _ _ _ M) WH WQ

theorem triple_ramified_frame (H₁ : HProp) (Q₁ : Val → HProp) (t : Trm) (H : HProp)
    (Q : Val → HProp) :
    Triple t H₁ Q₁ →
    H ==> H₁ \* (Q₁ \--* Q) →
    Triple t H Q := by
  intro M W
  apply triple_conseq_frame (Q₁ \--* Q) _ _ _ _ _ M W
  rw [← qwand_equiv]
  exact himpl_refl _
```,
  // 항에 대한 규칙
  "triple_eval_like": ```lean
theorem triple_eval_like (t₁ t₂ : Trm) (H : HProp) (Q : Val → HProp) :
    EvalLike t₁ t₂ →
    Triple t₁ H Q →
    Triple t₂ H Q := by
  intro E M₁ s Hs
  exact E _ _ (M₁ s Hs)

theorem triple_val (v : Val) (H : HProp) (Q : Val → HProp) :
    H ==> Q v →
    Triple (Trm.val v) H Q := by
  intro M s Hs
  exact Eval.val (M s Hs)

theorem triple_val_minimal (v : Val) :
    Triple (Trm.val v) \[] (fun r => \[r = v]) := by
  apply triple_val
  xsimpl
  rfl

theorem triple_fun (x : Var) (t₁ : Trm) (H : HProp) (Q : Val → HProp) :
    H ==> Q (Val.fun x t₁) →
    Triple (Trm.fun x t₁) H Q := by
  intro M s Hs
  exact Eval.fun (M s Hs)

theorem triple_fix (f x : Var) (t₁ : Trm) (H : HProp) (Q : Val → HProp) :
    H ==> Q (Val.fix f x t₁) →
    Triple (Trm.fix f x t₁) H Q := by
  intro M s Hs
  exact Eval.fix (M s Hs)

theorem triple_seq (t₁ t₂ : Trm) (H : HProp) (Q : Val → HProp) (H₁ : HProp) :
    Triple t₁ H (fun _ => H₁) →
    Triple t₂ H₁ Q →
    Triple (Trm.seq t₁ t₂) H Q := by
  intro M₁ M₂ s Hs
  exact Eval.seq (M₁ s Hs) (fun _ s₂ K => M₂ s₂ K)

theorem triple_let (x : Var) (t₁ t₂ : Trm) (Q₁ : Val → HProp) (H : HProp) (Q : Val → HProp) :
    Triple t₁ H Q₁ →
    (∀ v₁, Triple (subst x v₁ t₂) (Q₁ v₁) Q) →
    Triple (Trm.let x t₁ t₂) H Q := by
  intro M₁ M₂ s Hs
  exact Eval.let (M₁ s Hs) (fun v₁ s₂ K => M₂ v₁ s₂ K)

theorem triple_let_val (x : Var) (v₁ : Val) (t₂ : Trm) (H : HProp) (Q : Val → HProp) :
    Triple (subst x v₁ t₂) H Q →
    Triple (Trm.let x v₁ t₂) H Q := by
  intro M
  apply triple_let _ _ _ (fun v => \[v = v₁] \* H)
  · apply triple_val
    xsimpl
    rfl
  · intro v
    apply triple_hpure
    intro E
    subst E
    exact M

theorem triple_if (b : Bool) (t₁ t₂ : Trm) (H : HProp) (Q : Val → HProp) :
    Triple (if b then t₁ else t₂) H Q →
    Triple (Trm.if b t₁ t₂) H Q := by
  intro M s Hs
  exact Eval.if (M s Hs)

theorem triple_app_fun (x : Var) (v₁ v₂ : Val) (t₁ : Trm) (H : HProp) (Q : Val → HProp) :
    v₁ = Val.fun x t₁ →
    Triple (subst x v₂ t₁) H Q →
    Triple (Trm.app v₁ v₂) H Q := by
  intro E M s Hs
  exact Eval.appFun E (M s Hs)

theorem triple_app_fun_direct (x : Var) (v₂ : Val) (t₁ : Trm) (H : HProp) (Q : Val → HProp) :
    Triple (subst x v₂ t₁) H Q →
    Triple (Trm.app (Val.fun x t₁) v₂) H Q := by
  intro M
  exact triple_app_fun _ _ _ _ _ _ rfl M

theorem triple_app_fix (v₁ v₂ : Val) (f x : Var) (t₁ : Trm) (H : HProp) (Q : Val → HProp) :
    v₁ = Val.fix f x t₁ →
    Triple (subst x v₂ (subst f v₁ t₁)) H Q →
    Triple (Trm.app v₁ v₂) H Q := by
  intro E M s Hs
  exact Eval.appFix E (M s Hs)

theorem triple_app_fix_direct (v₂ : Val) (f x : Var) (t₁ : Trm) (H : HProp) (Q : Val → HProp) :
    f ≠ x →
    Triple (subst x v₂ (subst f (Val.fix f x t₁) t₁)) H Q →
    Triple (Trm.app (Val.fix f x t₁) v₂) H Q := by
  intro _ M
  exact triple_app_fix _ _ _ _ _ _ _ rfl M
```,
  // 힙을 조작하는 기본 연산에 대한 규칙
  "triple_ref": ```lean
theorem triple_ref (v : Val) :
    Triple (Prim.ref v)
      \[]
      (fun r => \exists p, \[r = Val.loc p] \* p ~~> v) := by
  intro s₁ K
  apply Eval.ref
  intro p _
  rw [hempty_inv _ K, Fmap.update_empty]
  apply hexists_intro p
  rw [hstar_hpure_l]
  exact ⟨rfl, hsingle_intro _ _⟩

theorem triple_get (v : Val) (p : Loc) :
    Triple (Prim.get p)
      (p ~~> v)
      (fun r => \[r = v] \* (p ~~> v)) := by
  intro s K
  rw [hsingle_inv _ _ _ K]
  apply Eval.get
  · exact Fmap.indom_single _ _
  · rw [hstar_hpure_l, Fmap.read_single]
    exact ⟨rfl, hsingle_intro _ _⟩

theorem triple_set (w : Val) (p : Loc) (v : Val) :
    Triple (Prim.set (Val.loc p) v)
      (p ~~> w)
      (fun r => \[r = Val.unit] \* (p ~~> v)) := by
  intro s₁ K
  rw [hsingle_inv _ _ _ K]
  apply Eval.set
  · exact Fmap.indom_single _ _
  · rw [hstar_hpure_l, Fmap.update_single]
    exact ⟨rfl, hsingle_intro _ _⟩

theorem triple_free' (p : Loc) (v : Val) :
    Triple (Prim.free (Val.loc p))
      (p ~~> v)
      (fun r => \[r = Val.unit]) := by
  intro s₁ K
  rw [hsingle_inv _ _ _ K]
  apply Eval.free
  · exact Fmap.indom_single _ _
  · rw [Fmap.remove_single]
    exact hpure_intro _ rfl

theorem triple_free (p : Loc) (v : Val) :
    Triple (Prim.free (Val.loc p))
      (p ~~> v)
      (fun _ => \[]) := by
  apply triple_conseq _ _ _ _ _ (triple_free' p v)
  · xsimpl
  · xsimpl
```,
  // 그 밖의 기본 연산에 대한 규칙
  "triple_unop'": ```lean
theorem triple_unop' (op : Prim) (v₁ : Val) (P : Val → Prop) (Q : Val → HProp) : -- 폐기 예정?
    EvalUnop op v₁ P →
    (∀ v, P v → Q v Fmap.empty) → -- purepostin heap_empty P Q
    Triple (op v₁) \[] Q := by
  intro M R s Hs
  rw [hempty_inv _ Hs]
  exact Eval.unop M R

theorem triple_binop' (op v₁ v₂ : Val) (P : Val → Prop) (Q : Val → HProp) : -- 폐기 예정?
    EvalBinop op v₁ v₂ P →
    (∀ v, P v → Q v Fmap.empty) →
    Triple (op v₁ v₂) \[] Q := by
  intro M R s Hs
  rw [hempty_inv _ Hs]
  exact Eval.binop M R

theorem triple_unop (op : Prim) (v₁ : Val) (P : Val → Prop) :
    EvalUnop op v₁ P →
    Triple (op v₁) \[] (fun r => \[P r]) := by
  intro M s Hs
  rw [hempty_inv _ Hs]
  apply eval_conseq _ _ (fun v s => P v ∧ s = Fmap.empty)
  · exact Eval.unop M (fun v Hv => ⟨Hv, rfl⟩)
  · intro v s ⟨K, E⟩
    rw [E]
    exact hpure_intro _ K

theorem triple_binop (op v₁ v₂ : Val) (P : Val → Prop) :
    EvalBinop op v₁ v₂ P →
    Triple (op v₁ v₂) \[] (fun r => \[P r]) := by
  intro M s Hs
  rw [hempty_inv _ Hs]
  apply eval_conseq _ _ (fun v s => P v ∧ s = Fmap.empty)
  · exact Eval.binop M (fun v Hv => ⟨Hv, rfl⟩)
  · intro v s ⟨K, E⟩
    rw [E]
    exact hpure_intro _ K

theorem triple_add (n₁ n₂ : Int) :
    Triple (Prim.add n₁ n₂)
      \[]
      (fun r => \[r = Val.int (n₁ + n₂)]) := by
  exact triple_binop _ _ _ _ EvalBinop.add

theorem triple_div (n₁ n₂ : Int) :
    n₂ ≠ 0 →
    Triple (Prim.div n₁ n₂)
      \[]
      (fun r => \[r = Val.int (Int.tdiv n₁ n₂)]) := by
  intro N
  exact triple_binop _ _ _ _ (EvalBinop.div N)

theorem triple_rand (n : Int) :
    n > 0 →
    Triple (Prim.rand n)
      \[]
      (fun r => \[∃ n₁, r = Val.int n₁ ∧ 0 ≤ n₁ ∧ n₁ < n]) := by
  intro N
  exact triple_unop _ _ _ (EvalUnop.rand N)

theorem triple_neg (b₁ : Bool) :
    Triple (Prim.neg b₁)
      \[]
      (fun r => \[r = Val.bool (!b₁)]) := by
  exact triple_unop _ _ _ EvalUnop.neg

theorem triple_opp (n₁ : Int) :
    Triple (Prim.opp n₁)
      \[]
      (fun r => \[r = Val.int (- n₁)]) := by
  exact triple_unop _ _ _ EvalUnop.opp

theorem triple_eq (v₁ v₂ : Val) :
    Triple (Prim.eq v₁ v₂)
      \[]
      (fun r => \[r = Val.bool (decide (v₁ = v₂))]) := by
  exact triple_binop _ _ _ _ EvalBinop.eq

theorem triple_neq (v₁ v₂ : Val) :
    Triple (Prim.neq v₁ v₂)
      \[]
      (fun r => \[r = Val.bool (decide (v₁ ≠ v₂))]) := by
  exact triple_binop _ _ _ _ EvalBinop.neq

theorem triple_sub (n₁ n₂ : Int) :
    Triple (Prim.sub n₁ n₂)
      \[]
      (fun r => \[r = Val.int (n₁ - n₂)]) := by
  exact triple_binop _ _ _ _ EvalBinop.sub

theorem triple_mul (n₁ n₂ : Int) :
    Triple (Prim.mul n₁ n₂)
      \[]
      (fun r => \[r = Val.int (n₁ * n₂)]) := by
  exact triple_binop _ _ _ _ EvalBinop.mul

theorem triple_mod (n₁ n₂ : Int) :
    n₂ ≠ 0 →
    Triple (Prim.mod n₁ n₂)
      \[]
      (fun r => \[r = Val.int (Int.tmod n₁ n₂)]) := by
  intro N
  exact triple_binop _ _ _ _ (EvalBinop.mod N)

theorem triple_le (n₁ n₂ : Int) :
    Triple (Prim.le n₁ n₂)
      \[]
      (fun r => \[r = Val.bool (decide (n₁ ≤ n₂))]) := by
  exact triple_binop _ _ _ _ EvalBinop.le

theorem triple_lt (n₁ n₂ : Int) :
    Triple (Prim.lt n₁ n₂)
      \[]
      (fun r => \[r = Val.bool (decide (n₁ < n₂))]) := by
  exact triple_binop _ _ _ _ EvalBinop.lt

theorem triple_ge (n₁ n₂ : Int) :
    Triple (Prim.ge n₁ n₂)
      \[]
      (fun r => \[r = Val.bool (decide (n₁ ≥ n₂))]) := by
  exact triple_binop _ _ _ _ EvalBinop.ge

theorem triple_gt (n₁ n₂ : Int) :
    Triple (Prim.gt n₁ n₂)
      \[]
      (fun r => \[r = Val.bool (decide (n₁ > n₂))]) := by
  exact triple_binop _ _ _ _ EvalBinop.gt

theorem triple_ptr_add (p : Loc) (n : Int) :
    p + n ≥ 0 →
    Triple (Prim.ptrAdd p n)
      \[]
      (fun r => \[r = Val.loc (Int.natAbs (p + n))]) := by
  intro N
  apply triple_binop _ _ _ _ (EvalBinop.ptrAdd _)
  exact Int.natAbs_of_nonneg N

-- `f : Nat`를 `Int`로 적어 두어야 `Val.int`가 됩니다(그냥 두면 `Val.loc`).
theorem triple_ptr_add_nat (p : Loc) (f : Nat) :
    Triple (Prim.ptrAdd p (f : Int))
      \[]
      (fun r => \[r = Val.loc (p + f)]) := by
  apply triple_conseq _ _ _ _ _ (triple_ptr_add p f (by omega))
  · xsimpl
  · xsimpl
    intro r E
    subst E
    congr 1
```,
  // wp에 대한 구조 규칙
  "wp": ```lean
def wp (t : Trm) (Q : Val → HProp) : HProp :=
  fun s => Eval s t Q
```,
  "wp_equiv": ```lean
theorem wp_equiv (t : Trm) (H : HProp) (Q : Val → HProp) :
    (H ==> wp t Q) ↔ (Triple t H Q) := by
  exact Iff.rfl
```,
  "wp_conseq": ```lean
theorem wp_conseq (t : Trm) (Q₁ Q₂ : Val → HProp) :
    Q₁ ===> Q₂ →
    wp t Q₁ ==> wp t Q₂ := by
  unfold wp
  intro M s Hs
  exact eval_conseq _ _ _ _ Hs M
```,
  "wp_frame": ```lean
theorem wp_frame (t : Trm) (H : HProp) (Q : Val → HProp) :
    (wp t Q) \* H ==> wp t (Q \*+ H) := by
  unfold wp
  intro h HF
  obtain ⟨h₁, h₂, M₁, M₂, MD, MU⟩ := hstar_inv _ _ _ HF
  subst MU
  apply eval_conseq _ _ _ _ (eval_frame _ _ _ _ M₁ MD)
  xsimpl
  intro h' E
  subst E
  exact M₂
```,
  "wp_ramified": ```lean
theorem wp_ramified (t : Trm) (Q₁ Q₂ : Val → HProp) :
    (wp t Q₁) \* (Q₁ \--* Q₂) ==> (wp t Q₂) := by
  refine himpl_trans _ _ _ (wp_frame _ _ _) ?_
  apply wp_conseq
  xsimpl

theorem wp_conseq_frame (t : Trm) (H : HProp) (Q₁ Q₂ : Val → HProp) :
    Q₁ \*+ H ===> Q₂ →
    (wp t Q₁) \* H ==> (wp t Q₂) := by
  intro M
  rw [← qwand_equiv] at M
  xchange M
  exact wp_ramified _ _ _

theorem wp_ramified_trans (t : Trm) (H : HProp) (Q₁ Q₂ : Val → HProp) :
    H ==> (wp t Q₁) \* (Q₁ \--* Q₂) →
    H ==> (wp t Q₂) := by
  intro M
  xchange M
  exact wp_ramified _ _ _
```,
  // 항에 대한 최약 사전 조건 스타일의 추론 규칙
  "wp_eval_like": ```lean
theorem wp_eval_like (t₁ t₂ : Trm) (Q : Val → HProp) :
    EvalLike t₁ t₂ →
    wp t₁ Q ==> wp t₂ Q := by
  intro E s Hs
  exact E _ _ Hs

theorem wp_val (v : Val) (Q : Val → HProp) :
    Q v ==> wp (Trm.val v) Q := by
  unfold wp
  intro h K
  exact Eval.val K

theorem wp_fun (x : Var) (t : Trm) (Q : Val → HProp) :
    Q (Val.fun x t) ==> wp (Trm.fun x t) Q := by
  unfold wp
  intro h K
  exact Eval.fun K

theorem wp_fix (f x : Var) (t : Trm) (Q : Val → HProp) :
    Q (Val.fix f x t) ==> wp (Trm.fix f x t) Q := by
  unfold wp
  intro h K
  exact Eval.fix K

theorem wp_app_fun (x : Var) (v₁ v₂ : Val) (t₁ : Trm) (Q : Val → HProp) :
    v₁ = Val.fun x t₁ →
    wp (subst x v₂ t₁) Q ==> wp (Trm.app v₁ v₂) Q := by
  unfold wp
  intro E h K
  exact Eval.appFun E K

theorem wp_app_fix (f x : Var) (v₁ v₂ : Val) (t₁ : Trm) (Q : Val → HProp) :
    v₁ = Val.fix f x t₁ →
    wp (subst x v₂ (subst f v₁ t₁)) Q ==> wp (Trm.app v₁ v₂) Q := by
  unfold wp
  intro E h K
  exact Eval.appFix E K

theorem wp_seq (t₁ t₂ : Trm) (Q : Val → HProp) :
    wp t₁ (fun _ => wp t₂ Q) ==> wp (Trm.seq t₁ t₂) Q := by
  unfold wp
  intro h K
  exact Eval.seq K (fun _ _ K₂ => K₂)

theorem wp_let (x : Var) (t₁ t₂ : Trm) (Q : Val → HProp) :
    wp t₁ (fun v => wp (subst x v t₂) Q) ==> wp (Trm.let x t₁ t₂) Q := by
  unfold wp
  intro h K
  exact Eval.let K (fun _ _ K₂ => K₂)

theorem wp_if (b : Bool) (t₁ t₂ : Trm) (Q : Val → HProp) :
    wp (if b then t₁ else t₂) Q ==> wp (Trm.if b t₁ t₂) Q := by
  unfold wp
  intro h K
  exact Eval.if K

theorem wp_if_case (b : Bool) (t₁ t₂ : Trm) (Q : Val → HProp) :
    (if b then wp t₁ Q else wp t₂ Q) ==> wp (Trm.if b t₁ t₂) Q := by
  refine himpl_trans_r _ _ _ (wp_if _ _ _ _) ?_
  cases b <;> exact himpl_refl _
```,
  // WP 생성기
  // 바인딩의 리스트로서의 문맥 정의
  "바인딩의 리스트로서의 문맥 정의 1": none,
  "ctx": ```lean
abbrev Ctx : Type := List (Var × Val)
```,
  "lookup": ```lean
def lookup (x : Var) (E : Ctx) : Option Val :=
  match E with
  | [] => none
  | (y, v) :: E₁ => if var_eq x y
                     then some v
                     else lookup x E₁
```,
  "rem": ```lean
def rem (x : Var) (E : Ctx) : Ctx :=
  match E with
  | [] => []
  | (y, v) :: E₁ =>
      let E₁' := rem x E₁
      if var_eq x y then E₁' else (y, v) :: E₁'
```,
  "ctx_disjoint": ```lean
def CtxDisjoint (E₁ E₂ : Ctx) : Prop :=
  ∀ x v₁ v₂, lookup x E₁ = some v₁ → lookup x E₂ = some v₂ → False
```,
  "ctx_equiv": ```lean
def CtxEquiv (E₁ E₂ : Ctx) : Prop :=
  ∀ x, lookup x E₁ = lookup x E₂
```,
  "lookup_app": ```lean
section CtxOps

theorem lookup_app (E₁ E₂ : Ctx) (x : Var) :
    lookup x (E₁ ++ E₂) = match lookup x E₁ with
                           | none => lookup x E₂
                           | some v => some v := by
  induction E₁ with
  | nil => rfl
  | cons yw E₁' IH =>
    obtain ⟨y, w⟩ := yw
    simp only [List.cons_append, lookup]
    by_cases h : var_eq x y = true
    · simp [h]
    · simp [h, IH]

theorem lookup_rem (x y : Var) (E : Ctx) :
    lookup x (rem y E) = if x = y then none else lookup x E := by
  induction E with
  | nil => simp [rem, lookup]
  | cons zv E' IH =>
    obtain ⟨z, v⟩ := zv
    simp only [rem, lookup]
    by_cases h₁ : y = z <;> by_cases h₂ : x = z <;> simp_all [var_eq_spec, lookup]
    exact fun h => h₁ h.symm

theorem rem_app (x : Var) (E₁ E₂ : Ctx) :
    rem x (E₁ ++ E₂) = rem x E₁ ++ rem x E₂ := by
  induction E₁ with
  | nil => rfl
  | cons yw E₁' IH =>
    obtain ⟨y, w⟩ := yw
    simp only [List.cons_append, rem]
    by_cases h : var_eq x y = true <;> simp [h, IH]

theorem ctx_equiv_rem (x : Var) (E₁ E₂ : Ctx) :
    CtxEquiv E₁ E₂ →
    CtxEquiv (rem x E₁) (rem x E₂) := by
  intro M y
  rw [lookup_rem, lookup_rem, M y]

theorem ctx_disjoint_rem (x : Var) (E₁ E₂ : Ctx) :
    CtxDisjoint E₁ E₂ →
    CtxDisjoint (rem x E₁) (rem x E₂) := by
  intro D y v₁ v₂ K₁ K₂
  rw [lookup_rem] at K₁ K₂
  by_cases h : y = x
  · simp [h] at K₁
  · simp only [h, ite_false] at K₁ K₂
    exact D _ _ _ K₁ K₂

theorem ctx_disjoint_equiv_app (E₁ E₂ : Ctx) :
    CtxDisjoint E₁ E₂ →
    CtxEquiv (E₁ ++ E₂) (E₂ ++ E₁) := by
  intro D x
  rw [lookup_app, lookup_app]
  cases K₁ : lookup x E₁ <;> cases K₂ : lookup x E₂
  all_goals first | rfl | exact (D _ _ _ K₁ K₂).elim

end CtxOps
```,
  // 다중 치환
  // 다중 치환의 정의
  "isubst": ```lean
def isubst (E : Ctx) (t : Trm) : Trm :=
  match t with
  | Trm.val v =>
       v
  | Trm.var x =>
       match lookup x E with
       | none => t
       | some v => v
  | Trm.fun x t₁ =>
       Trm.fun x (isubst (rem x E) t₁)
  | Trm.fix f x t₁ =>
       Trm.fix f x (isubst (rem x (rem f E)) t₁)
  | Trm.if t₀ t₁ t₂ =>
       Trm.if (isubst E t₀) (isubst E t₁) (isubst E t₂)
  | Trm.seq t₁ t₂ =>
       Trm.seq (isubst E t₁) (isubst E t₂)
  | Trm.let x t₁ t₂ =>
       Trm.let x (isubst E t₁) (isubst (rem x E) t₂)
  | Trm.app t₁ t₂ =>
       Trm.app (isubst E t₁) (isubst E t₂)
```,
  // 다중 치환의 성질
  "다중 치환의 성질 1": code-role("display")[```lean
--     isubst [] t = t
-- 그리고
--     isubst ((x, v) :: E) t = subst x v (isubst (rem x E) t)
```],
  "isubst_nil": ```lean
theorem isubst_nil (t : Trm) :
    isubst [] t = t := by
  induction t using Trm.ind' <;> simp_all [isubst, rem, lookup]
```,
  "subst_eq_isubst_one": ```lean
theorem subst_eq_isubst_one (x : Var) (v : Val) (t : Trm) :
    subst x v t = isubst ((x, v) :: []) t := by
  induction t using Trm.ind' with
  | val v' => rfl
  | var y =>
    simp only [subst, isubst, lookup]
    by_cases h : var_eq y x = true <;> simp [h]
  | «fun» y t₁ IH =>
    simp only [subst, isubst, rem]
    by_cases h : var_eq y x = true <;> simp [h, IH, isubst_nil]
  | fix f y t₁ IH =>
    simp only [subst, isubst, rem]
    by_cases h₁ : var_eq f x = true <;> by_cases h₂ : var_eq y x = true <;>
      simp [h₁, h₂, IH, isubst_nil, rem]
  | app t₁ t₂ IH₁ IH₂ => simp only [subst, isubst, IH₁, IH₂]
  | seq t₁ t₂ IH₁ IH₂ => simp only [subst, isubst, IH₁, IH₂]
  | «let» y t₁ t₂ IH₁ IH₂ =>
    simp only [subst, isubst, rem]
    by_cases h : var_eq y x = true <;> simp [h, IH₁, IH₂, isubst_nil]
  | «if» t₀ t₁ t₂ IH₀ IH₁ IH₂ => simp only [subst, isubst, IH₀, IH₁, IH₂]
```,
  "isubst_ctx_equiv": ```lean
theorem isubst_ctx_equiv (t : Trm) (E₁ E₂ : Ctx) :
    CtxEquiv E₁ E₂ →
    isubst E₁ t = isubst E₂ t := by
  induction t using Trm.ind' generalizing E₁ E₂ with
  | val v => intro _; rfl
  | var x => intro EQ; simp only [isubst, EQ x]
  | «fun» x t₁ IH =>
    intro EQ; simp only [isubst, IH _ _ (ctx_equiv_rem _ _ _ EQ)]
  | fix f x t₁ IH =>
    intro EQ
    simp only [isubst, IH _ _ (ctx_equiv_rem _ _ _ (ctx_equiv_rem _ _ _ EQ))]
  | app t₁ t₂ IH₁ IH₂ => intro EQ; simp only [isubst, IH₁ _ _ EQ, IH₂ _ _ EQ]
  | seq t₁ t₂ IH₁ IH₂ => intro EQ; simp only [isubst, IH₁ _ _ EQ, IH₂ _ _ EQ]
  | «let» x t₁ t₂ IH₁ IH₂ =>
    intro EQ; simp only [isubst, IH₁ _ _ EQ, IH₂ _ _ (ctx_equiv_rem _ _ _ EQ)]
  | «if» t₀ t₁ t₂ IH₀ IH₁ IH₂ =>
    intro EQ; simp only [isubst, IH₀ _ _ EQ, IH₁ _ _ EQ, IH₂ _ _ EQ]
```,
  "isubst_app": ```lean
theorem isubst_app (t : Trm) (E₁ E₂ : Ctx) :
    isubst (E₁ ++ E₂) t = isubst E₂ (isubst E₁ t) := by
  induction t using Trm.ind' generalizing E₁ E₂ with
  | val v => rfl
  | var x =>
    simp only [isubst, lookup_app]
    cases K₁ : lookup x E₁ <;> cases K₂ : lookup x E₂ <;> simp [isubst, K₂]
  | «fun» x t₁ IH => simp only [isubst, rem_app, IH]
  | fix f x t₁ IH => simp only [isubst, rem_app, IH]
  | app t₁ t₂ IH₁ IH₂ => simp only [isubst, IH₁, IH₂]
  | seq t₁ t₂ IH₁ IH₂ => simp only [isubst, IH₁, IH₂]
  | «let» x t₁ t₂ IH₁ IH₂ => simp only [isubst, rem_app, IH₁, IH₂]
  | «if» t₀ t₁ t₂ IH₀ IH₁ IH₂ => simp only [isubst, IH₀, IH₁, IH₂]
```,
  "isubst_cons": ```lean
theorem isubst_cons (x : Var) (v : Val) (xvs : Ctx) (t : Trm) :
    isubst ((x, v) :: xvs) t = isubst xvs (subst x v t) := by
  rw [← List.singleton_append, isubst_app, ← subst_eq_isubst_one]
```,
  "isubst_app_swap": ```lean
theorem isubst_app_swap (t : Trm) (E₁ E₂ : Ctx) :
    CtxDisjoint E₁ E₂ →
    isubst (E₁ ++ E₂) t = isubst (E₂ ++ E₁) t := by
  intro D
  exact isubst_ctx_equiv _ _ _ (ctx_disjoint_equiv_app _ _ D)
```,
  "isubst_rem": ```lean
theorem isubst_rem (x : Var) (v : Val) (E : Ctx) (t : Trm) :
    isubst ((x, v) :: E) t = subst x v (isubst (rem x E) t) := by
  rw [subst_eq_isubst_one, ← isubst_app, isubst_app_swap]
  · apply isubst_ctx_equiv
    intro y
    simp only [List.cons_append, List.nil_append, lookup, lookup_rem]
    by_cases h : y = x <;> simp [h, var_eq_spec]
  · intro y v₁ v₂ K₁ K₂
    simp only [lookup, lookup_rem] at K₁ K₂
    by_cases h : y = x <;> simp_all [var_eq_spec]
```,
  "isubst_rem_2": ```lean
theorem isubst_rem_2 (f x : Var) (vf vx : Val) (E : Ctx) (t : Trm) :
    isubst ((f, vf) :: (x, vx) :: E) t =
      subst x vx (subst f vf (isubst (rem x (rem f E)) t)) := by
  rw [subst_eq_isubst_one, subst_eq_isubst_one, ← isubst_app, ← isubst_app, isubst_app_swap]
  · apply isubst_ctx_equiv
    intro y
    simp only [List.cons_append, List.nil_append, lookup, lookup_rem]
    by_cases h₁ : y = f <;> by_cases h₂ : y = x <;> simp [h₁, h₂, var_eq_spec]
  · intro y v₁ v₂ K₁ K₂
    simp only [List.cons_append, List.nil_append, lookup, lookup_rem] at K₁ K₂
    by_cases h₁ : y = f <;> by_cases h₂ : y = x <;> simp_all [var_eq_spec]
```,
  // wpgen의 정의
  // mkstruct의 정의
  "formula": ```lean
abbrev Formula : Type := (Val → HProp) → HProp

-- Coq의 `Implicit Type F : formula`에 해당하는 것은 없습니다.
```,
  "mkstruct": ```lean
def mkstruct (F : Formula) : Formula :=
  fun Q => \exists Q', F Q' \* (Q' \--* Q)

theorem mkstruct_ramified (Q₁ Q₂ : Val → HProp) (F : Formula) :
    (mkstruct F Q₁) \* (Q₁ \--* Q₂) ==> (mkstruct F Q₂) := by
  unfold mkstruct
  xsimpl

theorem mkstruct_erase (Q : Val → HProp) (F : Formula) :
    F Q ==> mkstruct F Q := by
  unfold mkstruct
  xsimpl

theorem mkstruct_conseq (F : Formula) (Q₁ Q₂ : Val → HProp) :
    Q₁ ===> Q₂ →
    mkstruct F Q₁ ==> mkstruct F Q₂ := by
  intro WQ
  unfold mkstruct
  xpull
  intro Q
  xsimpl Q
  xchanges WQ

theorem mkstruct_frame (F : Formula) (H : HProp) (Q : Val → HProp) :
    (mkstruct F Q) \* H ==> mkstruct F (Q \*+ H) := by
  unfold mkstruct
  xpull
  intro Q'
  xsimpl Q'

theorem mkstruct_monotone (F₁ F₂ : Formula) (Q : Val → HProp) :
    (∀ Q, F₁ Q ==> F₂ Q) →
    mkstruct F₁ Q ==> mkstruct F₂ Q := by
  intro WF
  unfold mkstruct
  xpull
  intro Q'
  xchange WF
  xsimpl Q'
```,
  // wpgen을 위한 보조 정의
  "wpgen_fail": ```lean
def wpgenFail : Formula := fun _ =>
  \[False]

def wpgenVal (v : Val) : Formula := fun Q =>
  Q v

def wpgenFun (Fof : Val → Formula) : Formula := fun Q =>
  \forall (vf : Val), \[∀ (vx : Val) Q', Fof vx Q' ==> wp (Trm.app vf vx) Q'] \-* Q vf

def wpgenFix (Fof : Val → Val → Formula) : Formula := fun Q =>
  \forall (vf : Val), \[∀ (vx : Val) Q', Fof vf vx Q' ==> wp (Trm.app vf vx) Q'] \-* Q vf

def wpgenVar (E : Ctx) (x : Var) : Formula :=
  match lookup x E with
  | none => wpgenFail
  | some v => wpgenVal v

def wpgenSeq (F₁ F₂ : Formula) : Formula := fun Q =>
  F₁ (fun _ => F₂ Q)

def wpgenLet (F₁ : Formula) (F2of : Val → Formula) : Formula := fun Q =>
  F₁ (fun v => F2of v Q)

def wpgenIf (t : Trm) (F₁ F₂ : Formula) : Formula := fun Q =>
  \exists (b : Bool), \[t = Trm.val (Val.bool b)] \* (if b then F₁ Q else F₂ Q)

def wpgenIfTrm (F₀ F₁ F₂ : Formula) : Formula :=
  wpgenLet F₀ (fun v => mkstruct (wpgenIf v F₁ F₂))

def wpgenApp (t : Trm) : Formula := fun Q =>
  \exists H, H \* \[Triple t H Q]
```,
  // wpgen의 재귀적 정의
  "wpgen": ```lean
def wpgen (E : Ctx) (t : Trm) : Formula :=
  mkstruct (match t with
  | Trm.val v => wpgenVal v
  | Trm.var x => wpgenVar E x
  | Trm.fun x t₁ => wpgenFun (fun v => wpgen ((x, v) :: E) t₁)
  | Trm.fix f x t₁ => wpgenFix (fun vf v => wpgen ((f, vf) :: (x, v) :: E) t₁)
  | Trm.if t₀ t₁ t₂ => wpgenIf (isubst E t₀) (wpgen E t₁) (wpgen E t₂)
  | Trm.seq t₁ t₂ => wpgenSeq (wpgen E t₁) (wpgen E t₂)
  | Trm.let x t₁ t₂ => wpgenLet (wpgen E t₁) (fun v => wpgen ((x, v) :: E) t₂)
  | Trm.app _ _ => wpgenApp (isubst E t))
```,
  // wpgen의 건전성
  "formula_sound": ```lean
def FormulaSound (t : Trm) (F : Formula) : Prop :=
  ∀ Q, F Q ==> wp t Q

theorem wp_sound (t : Trm) :
    FormulaSound t (wp t) := by
  intro Q; exact himpl_refl _
```,
  "mkstruct_wp": ```lean
theorem mkstruct_wp (t : Trm) :
    mkstruct (wp t) = (wp t) := by
  funext Q
  apply himpl_antisym
  · unfold mkstruct
    xpull
    intro Q'
    exact wp_ramified _ _ _
  · exact mkstruct_erase _ _

theorem mkstruct_sound (t : Trm) (F : Formula) :
    FormulaSound t F →
    FormulaSound t (mkstruct F) := by
  intro M Q'
  rw [← mkstruct_wp]
  exact mkstruct_monotone _ _ _ M
```,
  "wpgen_fail_sound": ```lean
theorem wpgen_fail_sound (t : Trm) :
    FormulaSound t wpgenFail := by
  intro Q
  unfold wpgenFail
  xpull

theorem wpgen_val_sound (v : Val) :
    FormulaSound (Trm.val v) (wpgenVal v) := by
  intro Q
  unfold wpgenVal
  exact wp_val _ _

theorem wpgen_fun_sound (x : Var) (t₁ : Trm) (Fof : Val → Formula) :
    (∀ vx, FormulaSound (subst x vx t₁) (Fof vx)) →
    FormulaSound (Trm.fun x t₁) (wpgenFun Fof) := by
  intro M Q
  unfold wpgenFun
  refine himpl_hforall_l (Val.fun x t₁) _ _ ?_
  xchange hwand_hpure_l
  · intro vx Q'
    exact himpl_trans_r _ _ _ (wp_app_fun _ _ _ _ _ rfl) (M vx Q')
  · exact wp_fun _ _ _

theorem wpgen_fix_sound (f x : Var) (t₁ : Trm) (Fof : Val → Val → Formula) :
    (∀ vf vx, FormulaSound (subst x vx (subst f vf t₁)) (Fof vf vx)) →
    FormulaSound (Trm.fix f x t₁) (wpgenFix Fof) := by
  intro M Q
  unfold wpgenFix
  refine himpl_hforall_l (Val.fix f x t₁) _ _ ?_
  xchange hwand_hpure_l
  · intro vx Q'
    exact himpl_trans_r _ _ _ (wp_app_fix _ _ _ _ _ _ rfl) (M _ vx Q')
  · exact wp_fix _ _ _ _

theorem wpgen_seq_sound (F₁ F₂ : Formula) (t₁ t₂ : Trm) :
    FormulaSound t₁ F₁ →
    FormulaSound t₂ F₂ →
    FormulaSound (Trm.seq t₁ t₂) (wpgenSeq F₁ F₂) := by
  intro S₁ S₂ Q
  unfold wpgenSeq
  refine himpl_trans_r _ _ _ (wp_seq _ _ _) ?_
  refine himpl_trans _ _ _ (S₁ _) ?_
  apply wp_conseq
  intro v
  exact S₂ _

theorem wpgen_let_sound (F₁ : Formula) (F2of : Val → Formula) (x : Var) (t₁ t₂ : Trm) :
    FormulaSound t₁ F₁ →
    (∀ v, FormulaSound (subst x v t₂) (F2of v)) →
    FormulaSound (Trm.let x t₁ t₂) (wpgenLet F₁ F2of) := by
  intro S₁ S₂ Q
  unfold wpgenLet
  refine himpl_trans_r _ _ _ (wp_let _ _ _ _) ?_
  refine himpl_trans _ _ _ (S₁ _) ?_
  apply wp_conseq
  intro v
  exact S₂ _ _

theorem wpgen_if_sound (F₁ F₂ : Formula) (t₀ t₁ t₂ : Trm) :
    FormulaSound t₁ F₁ →
    FormulaSound t₂ F₂ →
    FormulaSound (Trm.if t₀ t₁ t₂) (wpgenIf t₀ F₁ F₂) := by
  intro S₁ S₂ Q
  unfold wpgenIf
  xpull
  intro b E
  subst E
  refine himpl_trans_r _ _ _ (wp_if _ _ _ _) ?_
  cases b
  · exact S₂ Q
  · exact S₁ Q

theorem wpgen_app_sound (t : Trm) :
    FormulaSound t (wpgenApp t) := by
  intro Q
  unfold wpgenApp
  xpull
  intro H M
  rw [wp_equiv]
  exact M
```,
  "wpgen_sound": ```lean
theorem wpgen_sound (E : Ctx) (t : Trm) :
    FormulaSound (isubst E t) (wpgen E t) := by
  induction t using Trm.ind' generalizing E with
  | val v =>
    apply mkstruct_sound
    exact wpgen_val_sound _
  | var x =>
    apply mkstruct_sound
    simp only [isubst, wpgenVar]
    cases lookup x E with
    | some v => exact wpgen_val_sound _
    | none => exact wpgen_fail_sound _
  | «fun» x t₁ IH =>
    apply mkstruct_sound
    apply wpgen_fun_sound
    intro vx
    rw [← isubst_rem]
    exact IH _
  | fix f x t₁ IH =>
    apply mkstruct_sound
    apply wpgen_fix_sound
    intro vf vx
    rw [← isubst_rem_2]
    exact IH _
  | app t₁ t₂ _ _ =>
    apply mkstruct_sound
    exact wpgen_app_sound _
  | seq t₁ t₂ IH₁ IH₂ =>
    apply mkstruct_sound
    exact wpgen_seq_sound _ _ _ _ (IH₁ _) (IH₂ _)
  | «let» x t₁ t₂ IH₁ IH₂ =>
    apply mkstruct_sound
    apply wpgen_let_sound _ _ _ _ _ (IH₁ _)
    intro v
    rw [← isubst_rem]
    exact IH₂ _
  | «if» t₀ t₁ t₂ _ IH₁ IH₂ =>
    apply mkstruct_sound
    exact wpgen_if_sound _ _ _ _ _ (IH₁ _) (IH₂ _)

theorem himpl_wpgen_wp (t : Trm) (Q : Val → HProp) :
    wpgen [] t Q ==> wp t Q := by
  have N := wpgen_sound [] t
  rw [isubst_nil] at N
  exact N Q
```,
  "triple_of_wpgen": ```lean
theorem triple_of_wpgen (t : Trm) (H : HProp) (Q : Val → HProp) :
    H ==> wpgen [] t Q →
    Triple t H Q := by
  intro M
  rw [← wp_equiv]
  xchange M
  exact himpl_wpgen_wp _ _
```,
  // 실용적인 증명
  // wpgen 식을 다루는 택틱을 위한 보조정리
  "xstruct_lemma": ```lean
theorem xstruct_lemma (F : Formula) (H : HProp) (Q : Val → HProp) :
    H ==> F Q →
    H ==> mkstruct F Q := by
  intro M
  xchange M
  exact mkstruct_erase _ _

theorem xval_lemma (v : Val) (H : HProp) (Q : Val → HProp) :
    H ==> Q v →
    H ==> wpgenVal v Q := by
  intro M; exact M

theorem xlet_lemma (H : HProp) (F₁ : Formula) (F2of : Val → Formula) (Q : Val → HProp) :
    H ==> F₁ (fun v => F2of v Q) →
    H ==> wpgenLet F₁ F2of Q := by
  intro M; xchange M

theorem xseq_lemma (H : HProp) (F₁ F₂ : Formula) (Q : Val → HProp) :
    H ==> F₁ (fun _ => F₂ Q) →
    H ==> wpgenSeq F₁ F₂ Q := by
  intro M; xchange M

theorem xif_lemma (b : Bool) (H : HProp) (F₁ F₂ : Formula) (Q : Val → HProp) :
    (b = true → H ==> F₁ Q) →
    (b = false → H ==> F₂ Q) →
    H ==> wpgenIf b F₁ F₂ Q := by
  intro M₁ M₂
  unfold wpgenIf
  xsimpl b
  · rfl
  · cases b
    · exact M₂ rfl
    · exact M₁ rfl

theorem xapp_lemma (t : Trm) (Q₁ : Val → HProp) (H₁ H : HProp) (Q : Val → HProp) :
    Triple t H₁ Q₁ →
    H ==> H₁ \* (Q₁ \--* SLF.LibSepSimpl.protect Q) →
    H ==> wpgenApp t Q := by
  intro M W
  unfold wpgenApp
  xsimpl
  exact triple_ramified_frame _ _ _ _ _ M W

theorem xfun_spec_lemma (S : Val → Prop) (H : HProp) (Q : Val → HProp) (Fof : Val → Formula) :
    (∀ (vf : Val),
      (∀ (vx : Val) H' Q', (H' ==> Fof vx Q') → Triple (Trm.app vf vx) H' Q') →
      S vf) →
    (∀ vf, S vf → (H ==> Q vf)) →
    H ==> wpgenFun Fof Q := by
  intro M₁ M₂
  unfold wpgenFun
  xsimpl
  intro vf N
  apply M₂
  apply M₁
  intro vx H' Q' K
  rw [← wp_equiv]
  xchange K
  exact N _ _

theorem xfun_nospec_lemma (H : HProp) (Q : Val → HProp) (Fof : Val → Formula) :
    (∀ (vf : Val),
       (∀ (vx : Val) H' Q', (H' ==> Fof vx Q') → Triple (Trm.app vf vx) H' Q') →
       (H ==> Q vf)) →
    H ==> wpgenFun Fof Q := by
  intro M
  unfold wpgenFun
  xsimpl
  intro vf N
  apply M
  intro vx H' Q' K
  rw [← wp_equiv]
  xchange K
  exact N _ _

theorem xfix_spec_lemma (S : Val → Prop) (H : HProp) (Q : Val → HProp)
    (Fof : Val → Val → Formula) :
    (∀ (vf : Val),
      (∀ (vx : Val) H' Q', (H' ==> Fof vf vx Q') → Triple (Trm.app vf vx) H' Q') →
      S vf) →
    (∀ vf, S vf → (H ==> Q vf)) →
    H ==> wpgenFix Fof Q := by
  intro M₁ M₂
  unfold wpgenFix
  xsimpl
  intro vf N
  apply M₂
  apply M₁
  intro vx H' Q' K
  rw [← wp_equiv]
  xchange K
  exact N _ _

theorem xfix_nospec_lemma (H : HProp) (Q : Val → HProp) (Fof : Val → Val → Formula) :
    (∀ (vf : Val),
       (∀ (vx : Val) H' Q', (H' ==> Fof vf vx Q') → Triple (Trm.app vf vx) H' Q') →
       (H ==> Q vf)) →
    H ==> wpgenFix Fof Q := by
  intro M
  unfold wpgenFix
  xsimpl
  intro vf N
  apply M
  intro vx H' Q' K
  rw [← wp_equiv]
  xchange K
  exact N _ _

theorem xwp_lemma_fun (v₁ v₂ : Val) (x : Var) (t : Trm) (H : HProp) (Q : Val → HProp) :
    v₁ = Val.fun x t →
    H ==> wpgen ((x, v₂) :: []) t Q →
    Triple (Trm.app v₁ v₂) H Q := by
  intro M₁ M₂
  rw [← wp_equiv]
  xchange M₂
  xchange (wpgen_sound ((x, v₂) :: []) t Q)
  rw [← subst_eq_isubst_one]
  exact wp_app_fun _ _ _ _ _ M₁

theorem xwp_lemma_fix (v₁ v₂ : Val) (f x : Var) (t : Trm) (H : HProp) (Q : Val → HProp) :
    v₁ = Val.fix f x t →
    f ≠ x →
    H ==> wpgen ((f, v₁) :: (x, v₂) :: []) t Q →
    Triple (Trm.app v₁ v₂) H Q := by
  intro M₁ _ M₂
  rw [← wp_equiv]
  xchange M₂
  xchange (wpgen_sound (((f, v₁) :: []) ++ (x, v₂) :: []) t Q)
  rw [isubst_app, ← subst_eq_isubst_one, ← subst_eq_isubst_one]
  exact wp_app_fix _ _ _ _ _ _ M₁

theorem xtriple_lemma (t : Trm) (H : HProp) (Q : Val → HProp) :
    H ==> mkstruct (wpgenApp t) Q →
    Triple t H Q := by
  intro M
  rw [← wp_equiv]
  xchange M
  unfold mkstruct wpgenApp
  xpull
  intro Q' H' N
  rw [← wp_equiv] at N
  xchange N
  exact wp_ramified _ _ _
```,
  // wpgen 식을 다루는 택틱
  "wpgen 식을 다루는 택틱 1": [
`xapp`이 찾아 쓰는 명세의 모음. Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로 Coq 판처럼 명세를 `Hint Resolve … : triple`로 등록할 수는 없습니다. 다만 이 장에서는 레이블 속성 `@[triple]`을 이용해 어느 정도 대체합니다. 명세에 속성 `@[triple]`을 붙여 등록합니다.
],
  "wpgen 식을 다루는 택틱 2": ```lean
-- Coq의 `Hint Resolve … : triple`: `xapp`가 찾아 쓸 명세를 라벨 속성 `@[triple]`
-- (`SLF.TLC`에 선언)로 표시합니다. 다른 장에서도 `attribute [triple] 정리`로
-- 명세를 덧붙일 수 있습니다.
attribute [triple] triple_get triple_set triple_ref triple_free

attribute [triple] triple_add triple_div triple_neg triple_opp triple_eq
   triple_neq triple_sub triple_mul triple_mod triple_le triple_lt
   triple_ge triple_gt triple_ptr_add triple_ptr_add_nat
```,
  "wpgen 식을 다루는 택틱 3": ```lean
/-- 주 목표의 β-redex를 줄이고 맨 바깥 주석(`have` 뒤의 `mdata`)을 벗깁니다.
    Coq의 `apply`는 `(fun v => …) n` 같은 꼴을 목표에 남기지 않으므로, x-택틱은
    목표를 보기 전에 이것을 부릅니다. -/
def betaMainGoal : TacticM Unit := withMainContext do
  let g ← getMainGoal
  let t ← instantiateMVars (← g.getType)
  let t' := (← Core.betaReduce t).cleanupAnnotations
  unless t' == t do replaceMainGoal [← g.replaceTargetDefEq t']

/-- 목표가 `H ==> X`(구체형 `himpl`)이면 `X` -/
def goalRhs? : TacticM (Option Expr) := withMainContext do
  betaMainGoal
  let t ← instantiateMVars (← getMainTarget)
  let t := t.consumeMData
  return if t.isAppOfArity ``himpl 2 then some t.appArg! else none

scoped macro "xstruct" : tactic =>
  `(tactic| refine xstruct_lemma _ _ _ ?_)
```,
  "wpgen 식을 다루는 택틱 4": ```lean
/-- 목표가 `H ==> mkstruct F Q` 꼴이면 `xstruct`를 적용합니다. -/
scoped elab "xstruct_if_needed" : tactic => do
  if let some X ← goalRhs? then
    if X.isAppOfArity ``mkstruct 2 then
      evalTactic (← `(tactic| xstruct))

scoped macro "xval" : tactic =>
  `(tactic| (xstruct_if_needed; refine xval_lemma _ _ _ ?_))

scoped macro "xlet" : tactic =>
  `(tactic| (xstruct_if_needed; refine xlet_lemma _ _ _ _ ?_))

scoped macro "xseq" : tactic =>
  `(tactic| (xstruct_if_needed; refine xseq_lemma _ _ _ _ ?_))

/-- 목표가 `H ==> mkstruct (wpgenSeq …) Q`이면 `xseq`를,
    `H ==> mkstruct (wpgenLet …) Q`이면 `xlet`을 적용합니다. -/
scoped elab "xseq_xlet_if_needed" : tactic => do
  if let some X ← goalRhs? then
    if X.isAppOfArity ``mkstruct 2 then
      let F := X.getArg! 0
      if F.isAppOfArity ``wpgenSeq 2 then
        evalTactic (← `(tactic| xseq))
      else if F.isAppOfArity ``wpgenLet 2 then
        evalTactic (← `(tactic| xlet))

/-- TLC의 `rew_bool_eq`: `decide P = true`와 `decide P = false`를 `P`와 `¬ P`로
    고쳐 씁니다. -/
scoped macro "rew_bool_eq" : tactic =>
  `(tactic| simp -failIfUnchanged only [decide_eq_true_eq, decide_eq_false_iff_not])

scoped macro "xif" : tactic =>
  `(tactic| (xseq_xlet_if_needed; xstruct_if_needed;
             refine xif_lemma _ _ _ _ _ ?_ ?_ <;> rew_bool_eq))
```,
  "wpgen 식을 다루는 택틱 5": ```lean
/-- 목표가 `Val → P`(`P`는 결과값에 기대지 않음)이면 결과값을 버리고 도입합니다. -/
scoped elab "xapp_try_clear_unit_result" : tactic => withMainContext do
  betaMainGoal
  let t ← whnfR (← instantiateMVars (← getMainTarget))
  if let .forallE _ d b _ := t then
    if d.isConstOf ``Val && !b.hasLooseBVars then
      evalTactic (← `(tactic| (intro r; clear r)))

scoped macro "xtriple" : tactic =>
  `(tactic| (intros; refine xtriple_lemma _ _ _ ?_))

/-- 목표가 `Triple t H Q`이면 `xtriple_lemma`를 적용합니다. -/
scoped elab "xtriple_if_needed" : tactic => withMainContext do
  betaMainGoal
  let t ← instantiateMVars (← getMainTarget)
  if t.consumeMData.isAppOfArity ``Triple 3 then
    evalTactic (← `(tactic| refine xtriple_lemma _ _ _ ?_))
```,
  "xapp_simpl_lemma": ```lean
theorem xapp_simpl_lemma (F : Formula) (H : HProp) (Q : Val → HProp) :
    H ==> F Q →
    H ==> F Q \* (Q \--* SLF.LibSepSimpl.protect Q) := by
  intro M
  xchange M
  xsimpl

/-- 모든 목표의 β-redex를 줄입니다(`betaMainGoal` 참고). -/
def betaGoals : TacticM Unit := do
  let gs ← getGoals
  setGoals (← gs.mapM fun g => do
    if ← g.isAssigned then return g
    g.withContext do
      g.replaceTargetDefEq (← Core.betaReduce (← instantiateMVars (← g.getType))))

/-- Coq의 `xapp_simpl`: 우변이 아직 정해지지 않은 명세이거나 `xfun`이 준 명세
    (`F ?Q₁ \* (?Q₁ \--* protect Q)`, `xappApplySpec`이 그 전제를 `himpl_refl`로
    닫은 경우)이면 `xapp_simpl_lemma`를, 아니면 `xsimpl_no_cancel_wand`를 씁니다. -/
scoped elab "xapp_simpl" : tactic => withMainContext do
  let viaLemma : TacticM Unit := do
    let some X ← goalRhs? | throwError "xapp_simpl"
    unless X.isAppOfArity ``hstar 2 do throwError "xapp_simpl"
    let H₁ ← instantiateMVars (X.getArg! 0)
    let W ← instantiateMVars (X.getArg! 1)
    let fromXfun := W.isAppOfArity ``qwand 3 && H₁.isApp && H₁.appArg!.isMVar
      && H₁.appArg! == W.getArg! 1
    unless H₁.getAppFn.isMVar || fromXfun do throwError "xapp_simpl"
    -- Coq의 `eapply`처럼, 정해지지 않은 `F`는 목표가 아닌 메타변수로 남깁니다.
    let g ← getMainGoal
    let tag ← g.getTag
    let gs ← g.apply (← mkConstWithFreshMVarLevels ``xapp_simpl_lemma)
    gs.forM (·.setTag tag)
    replaceMainGoal (← gs.filterM fun g => do isProp (← g.getType))
  try viaLemma
  catch _ =>
    evalTactic (← `(tactic|
      (xsimpl_no_cancel_wand
       all_goals (try unfold SLF.LibSepSimpl.protect)
       all_goals xapp_try_clear_unit_result)))
    betaGoals

scoped macro "xapp_pre" : tactic =>
  `(tactic| (xtriple_if_needed; xseq_xlet_if_needed; xstruct_if_needed))
```,
  "wpgen 식을 다루는 택틱 6": [
`xapp_nosubst E`는 `xapp E`의 핵심을 구현합니다. 인자 `E`가 언제나 삼중쌍이라면 `xapp_lemma`를 `E`로 적용한 뒤 `xapp_simpl`을 실행하는 것으로 충분할 것입니다. 하지만 `E`는 양화사가 포함된 명세일 수도 있습니다. 이런 양화사들은 먼저 인스턴스화해야 합니다. Lean에서는 `apply`가 이 일을 합니다. 양화된 변수는 단일화로 정해지는 메타 변수가 되고, 단일화로 정해지지 않는 전제는 Coq에서처럼 주 목표들 앞에 새 목표로 남습니다.
],
  "wpgen 식을 다루는 택틱 7": ```lean
/-- 목표 `H ==> wpgenApp t Q`에 `xapp_lemma`를 적용하고, 명세 목표
    `Triple t ?H₁ ?Q₁`과 함축 목표 `H ==> ?H₁ \* (?Q₁ \--* protect Q)`를 돌려줍니다.
    `?H₁`, `?Q₁`은 목표가 아닌 메타변수로 남습니다. -/
def xappLemmaGoals : TacticM (MVarId × MVarId) := withMainContext do
  let g ← getMainGoal
  let tag ← g.getTag
  let gs ← g.apply (← mkConstWithFreshMVarLevels ``xapp_lemma)
    { newGoals := .nonDependentOnly }
  gs.forM (·.setTag tag)
  let mut tri := none
  let mut imp := none
  for g' in gs do
    let ty ← instantiateMVars (← g'.getType)
    if ty.consumeMData.isAppOfArity ``Triple 3 then tri := some g'
    else if ty.consumeMData.isAppOfArity ``himpl 2 then imp := some g'
  match tri, imp with
  | some a, some b => return (a, b)
  | _, _ => throwError "xapp: the goal is not of the form `H ==> wpgenApp t Q`"

/-- 명세 `e`를 목표 `Triple t ?H₁ ?Q₁`에 적용합니다. 명제 인자는 새 목표로
    돌려주고, 값 인자는 메타변수로 남겨 나중의 상쇄에서 정해지게 합니다
    (Coq의 `eapply`). -/
def applySpec (g : MVarId) (e : Expr) : MetaM (List MVarId) := do
  let tag ← g.getTag
  let gs ← g.apply e { newGoals := .all, allowSynthFailures := true }
  gs.forM (·.setTag tag)
  gs.filterM fun g' => do
    if ← g'.isAssigned then return false
    isProp (← g'.getType)

/-- `xapp_side`: `xapp`가 명세의 부수 조건을 가설로 풀지 못했을 때 써 보는 전술.
    기본 규칙은 실패합니다. 장이 `macro_rules`로 규칙을 덧붙입니다(Coq의
    `Hint Extern 1 (_ >= _) => math : triple`). -/
scoped syntax (name := xappSide) "xapp_side" : tactic

macro_rules
  | `(tactic| xapp_side) => `(tactic| fail "xapp_side")

/-- Coq의 `xapp_apply_spec`: 먼저 `@[triple]` 명세와 가설 가운데 부수 조건까지
    (가설이나 `himpl_refl`이나 `xapp_side`로) 모두 풀리는 것을 찾고, 없으면 가설 하나를
    `eapply`합니다. -/
def xappApplySpec (g : MVarId) : TacticM (List MVarId) := g.withContext do
  let hyps := ((← getLCtx).foldl (fun acc d =>
    if d.isImplementationDetail then acc else d.toExpr :: acc) [])
  let lemmas ← (← Lean.labelled `triple).toList.mapM fun n => mkConstWithFreshMVarLevels n
  let side ← `(tactic| xapp_side)
  let closeAll (gs : List MVarId) : TacticM Bool := do
    for g' in gs do
      if (← observing? g'.assumption).isSome then continue
      -- Coq의 `#[global] Hint Resolve himpl_refl`: `xfun`이 준 명세의 전제
      -- `?H' ==> F ?Q'`를 닫습니다.
      if (← observing? (g'.apply (← mkConstWithFreshMVarLevels ``himpl_refl))).isSome then
        continue
      let rest ← try Lean.Elab.Tactic.run g' (evalTactic side) catch _ => pure [g']
      unless rest.isEmpty do return false
    return true
  -- `solve [ eauto with triple ]`
  for e in hyps ++ lemmas do
    let s ← saveState
    try
      let gs ← applySpec g e
      if ← closeAll gs then return []
      s.restore
    catch _ => s.restore
  -- `match goal with H : _ |- _ => eapply H end`
  for e in hyps do
    let s ← saveState
    try
      return ← applySpec g e
    catch _ => s.restore
  throwError "xapp: no specification found for{indentExpr (← g.getType)}"

/-- `xapp_nosubst E`: 명세 `E`로 함수 호출 하나를 처리합니다. 남는 함축은
    `xapp_simpl`로 단순화합니다. Coq처럼 `E`의 부수 조건이 먼저, 남은 함축이
    그 뒤에 목표로 남습니다. -/
scoped syntax (name := xappNosubstTac) "xapp_nosubst" (ppSpace colGt term)? : tactic

elab_rules : tactic
  | `(tactic| xapp_nosubst $E:term) => do
  evalTactic (← `(tactic| xapp_pre))
  let (tri, imp) ← xappLemmaGoals
  let side ← tri.withContext do
    let e ← Term.elabTerm E none
    Term.synthesizeSyntheticMVarsNoPostponing
    applySpec tri (← instantiateMVars e)
  setGoals [imp]
  evalTactic (← `(tactic| xapp_simpl))
  setGoals (side ++ (← getGoals))
```,
  "wpgen 식을 다루는 택틱 8": [
`xapp_apply_spec`은 인자 없이 호출된 `xapp`의 핵심을 구현합니다. 이 택틱은 명세 삼중쌍을 속성 `@[triple]`이 붙은 보조정리들 가운데에서 찾거나, 문맥에서 귀납 가설을 찾아봄으로써 알아냅니다. 주의 사항: #link(<slf-WPgen>)[WPgen] 장에서 설명했듯이, 여기서 사용하는 `xapp_apply_spec`의 단순한 구현은 명세에 문맥의 가설로 바로 풀 수 없는 전제가 포함되어 있으면 그 명세를 쓰지 않습니다. 그런 경우에는 명세 `E`를 명시적으로 제공하여 택틱 `xapp E`를 호출해야 합니다. CFML 2.0에서는 더 복잡한 기법을 써서 이 제약을 극복합니다.
],
  "wpgen 식을 다루는 택틱 9": ```lean
/-- `xapp_apply_spec`: 목표 `Triple t ?H₁ ?Q₁`을 `@[triple]` 명세나 가설로 풉니다
    (`xappApplySpec`). -/
scoped elab "xapp_apply_spec" : tactic => do
  replaceMainGoal (← xappApplySpec (← getMainGoal))
```,
  "xapp_nosubst_for_records": ```lean
/-- `xapp_nosubst_for_records`: 레코드 연산을 위한 `xapp`의 대안. 기본으로는
    실패하며, 레코드 절이 `macro_rules`로 규칙을 덧붙입니다. -/
scoped syntax (name := xappNosubstForRecords) "xapp_nosubst_for_records" : tactic

macro_rules
  | `(tactic| xapp_nosubst_for_records) => `(tactic| fail "xapp_nosubst_for_records")
```,
  "wpgen 식을 다루는 택틱 10": ```lean
/-- `xapp_nosubst`: 함수 호출 하나를 `@[triple]` 명세나 가설로 처리합니다.
    명세의 부수 조건이 먼저, 남은 함축이 그 뒤에 목표로 남습니다. -/
elab_rules : tactic
  | `(tactic| xapp_nosubst) => do
  evalTactic (← `(tactic| xapp_pre))
  let s ← saveState
  try
    let (tri, imp) ← xappLemmaGoals
    let side ← xappApplySpec tri
    setGoals [imp]
    evalTactic (← `(tactic| xapp_simpl))
    setGoals (side ++ (← getGoals))
  catch ex =>
    s.restore
    try evalTactic (← `(tactic| xapp_nosubst_for_records))
    catch _ => throw ex
```,
  "wpgen 식을 다루는 택틱 11": ```lean
/-- 목표가 `∀ r, r = v → …`이면 `r`을 `v`로 바꿉니다. `∀ r x, r = v → …`이면
    `x`를 남겨 둔 채 같은 일을 합니다. -/
scoped elab "xapp_try_subst" : tactic => withMainContext do
  let t ← whnfR (← instantiateMVars (← getMainTarget))
  let .forallE _ d b _ := t | return
  unless d.isConstOf ``Val do return
  if let .forallE _ e _ _ := b then
    if e.isAppOfArity ``Eq 3 && e.getArg! 1 == .bvar 0 then
      evalTactic (← `(tactic| (intro r _; subst r)))
      return
  if let .forallE n _ b' _ := b then
    if let .forallE _ e _ _ := b' then
      if e.isAppOfArity ``Eq 3 && e.getArg! 1 == .bvar 1 then
        let y := mkIdent n
        evalTactic (← `(tactic| (intro r $y:ident _; subst r; revert $y:ident)))

scoped syntax (name := xappTac) "xapp" (ppSpace colGt term)? : tactic

macro_rules
  | `(tactic| xapp $E:term) => `(tactic| (xapp_nosubst $E; all_goals xapp_try_subst))
  | `(tactic| xapp) => `(tactic| (xapp_nosubst; all_goals xapp_try_subst))

scoped macro "xapp_view" : tactic =>
  `(tactic| (xseq_xlet_if_needed; xstruct_if_needed; refine xapp_lemma _ _ _ _ _ ?_ ?_))
```,
  "wpgen 식을 다루는 택틱 12": [
`xapp`은 본질적으로 `xapp_view`를 실행한 뒤 첫째 목표에 `xapp_apply_spec`을, 둘째 목표에 `xapp_simpl`을 적용하는 것과 동치입니다.
],
  "wpgen 식을 다루는 택틱 13": ```lean
scoped syntax (name := xfunTac) "xfun" (ppSpace colGt term:max)? : tactic

macro_rules
  | `(tactic| xfun $S:term) =>
    `(tactic| (xseq_xlet_if_needed; xstruct_if_needed;
               first
               | refine xfun_spec_lemma $S _ _ _ ?_ ?_
               | refine xfix_spec_lemma $S _ _ _ ?_ ?_))
  | `(tactic| xfun) =>
    `(tactic| (xseq_xlet_if_needed; xstruct_if_needed;
               first
               | refine xfun_nospec_lemma _ _ _ ?_
               | refine xfix_nospec_lemma _ _ _ ?_))
```,
  "wpgen 식을 다루는 택틱 14": ```lean
-- `xvars`: `DefinitionsForVariables`의 변수 이름을 펼칩니다.
open SLF.LibSepVar.DefinitionsForVariables in
scoped macro "xvars" : tactic => `(tactic| libsepvar_unfold)
```,
  "xwp_simpl": ```lean
-- Coq의 `cbn … iota zeta; simpl`: `wpgen`과 그것이 쓰는 함수를 펼치고, 변수 이름의
-- 비교(문자열 비교)를 계산합니다.
scoped macro "xwp_simpl" : tactic =>
  `(tactic| (xvars;
             set_option linter.unusedSimpArgs false in
             simp -failIfUnchanged only [wpgen, wpgenVar, isubst, lookup, rem, var_eq,
               String.reduceEq, ↓reduceIte, Bool.false_eq_true, List.zip_cons_cons,
               List.zip_nil_left, List.zip_nil_right]))
```,
  "wpgen 식을 다루는 택틱 15": ```lean
scoped macro "xwp_arity_one_only" : tactic =>
  `(tactic| (intros
             first
             | refine xwp_lemma_fun _ _ _ _ _ _ rfl ?_
             | refine xwp_lemma_fix _ _ _ _ _ _ _ rfl (by decide) ?_
             xwp_simpl))
```,
  // xapp을 위한 추가 도구
  "xapp을 위한 추가 도구 1": [
TLC의 `auto_star`에 해당하는 것이 Lean에는 없으므로, 이 장은 `xapp*`와 `xapp* E`를 제공하지 않습니다. 대신 `xapp`이나 `xapp E` 뒤에 남은 목표를 닫는 택틱을 직접 씁니다.
],
  "xapp을 위한 추가 도구 2": none,
  "xapp을 위한 추가 도구 3": ```lean
/-- `xapp_debug`: `xapp`가 어디서 실패하는지 보여 줍니다. -/
scoped elab "xapp_debug" : tactic => do
  evalTactic (← `(tactic| xapp_pre))
  logInfo m!"============= goal after [xapp_pre] ==============\n{← getMainTarget}"
  let (tri, imp) ← xappLemmaGoals
  logInfo m!"============= triple for [xapp_apply_spec] ==============\n{← tri.getType}"
  let s ← saveState
  try
    discard <| xappApplySpec tri
  catch _ =>
    s.restore
    logInfo m!"=====================================================\n\
      ===> [xapp_apply_spec] failed!\n\
      ===> no @[triple] specification or hypothesis applies\n\
      ===> try [xapp_view; apply myspec] or [xapp myspec]."
    setGoals [tri, imp]
    return
  logInfo m!"============= entailment for [xapp_simpl] ==============\n{← imp.getType}"
  setGoals [imp]
  evalTactic (← `(tactic| xapp_simpl))
```,
  // 삼중쌍과 wpgen을 위한 표기법
  "삼중쌍과 wpgen을 위한 표기법 1": none,
  "삼중쌍과 wpgen을 위한 표기법 2": ```lean
-- `wp`는 특성 공식의 표기 범주이고, `trm`은 객체 언어 항의 표기 범주입니다(블록
-- 132). `App`과 `If_`가 항을 담으므로 두 범주를 여기서 함께 선언합니다.
-- `behavior := both`는 `end`, `fun` 같은 낱말을 이 범주 안에서 키워드로 읽게 합니다.
declare_syntax_cat trm (behavior := both)
declare_syntax_cat trmBinder
declare_syntax_cat wp (behavior := both)

/-- `PRE H CODE F POST Q`는 `H ==> mkstruct F Q`입니다. -/
scoped syntax:8 "PRE" ppHardSpace term:max ppDedent(ppLine "CODE") ppHardSpace wp:max
  ppDedent(ppLine "POST") ppHardSpace term:max : term

/-- `‵ F`는 `mkstruct F`입니다. Coq의 `` ` ``는 Lean에서 이름 리터럴을 여는 글자라
    기호가 될 수 없으므로, 생김새가 비슷한 `‵`(U+2035)를 씁니다. -/
scoped syntax:90 "‵" term:90 : term
```,
  "삼중쌍과 wpgen을 위한 표기법 3": ```lean
scoped syntax "<[ " wp " ]>" : term

syntax:max "‵" wp:90 : wp
syntax:max "(" wp ")" : wp
syntax:max "{" term "}" : wp
syntax:max ident : wp
syntax:31 &"Fail" : wp
syntax:31 &"Val " trm:max : wp
syntax:31 &"Let " ident " := " wp:0 " in" ppDedent(ppLine wp:0) : wp
syntax:32 &"Seq " wp:0 " ;" ppDedent(ppLine wp:0) : wp
syntax:32 &"App " trm:max (ppSpace trm:max)* : wp
syntax:31 &"If_ " trm:max " Then" ppLine wp:0 ppDedent(ppLine " Else") ppLine wp:0 : wp
syntax:31 &"Fun " ident " =>" ppSpace wp:0 : wp
syntax:31 &"Fix " ident ppSpace ident " =>" ppSpace wp:0 : wp
```,
  // 구체적인 항을 위한 표기법
  "구체적인 항을 위한 표기법 1": [
항을 위한 문법 범주 `trm`은 위에서 `wp`와 함께 `declare_syntax_cat`으로 선언했습니다. 항은 `<{ … }>` 안에 적습니다. 변수는 #raw("`x") 꼴로 적습니다(Lean의 이름 리터럴 문법을 빌린 것입니다). 변수를 쓰는 자리에는 문자열 `"x"`도 됩니다. `DefinitionsForVariables`를 열었다면 따옴표 없이 `x`로 적어도 됩니다.
],
  "구체적인 항을 위한 표기법 2": none,
  "구체적인 항을 위한 표기법 3": ```lean
-- 변수는 `` `x ``(Lean 이름 리터럴)로 씁니다. Coq의 `'x`는 Lean의 토큰이 될 수
-- 없기 때문입니다. `x`처럼 식별자를 쓰면 그 Lean 값(`Var`, `Val`, `Trm`)이 그대로
-- 들어갑니다.
scoped syntax "<{" ppHardSpace trm ppHardSpace "}>" : term

syntax ident : trmBinder
syntax name : trmBinder
syntax "{" term "}" : trmBinder

syntax:max "(" trm ")" : trm
syntax:max (priority := high) &"begin " trm " end" : trm
syntax:max "{" term "}" : trm
syntax:max ident : trm
syntax:max name : trm
syntax:max num : trm
syntax:max str : trm

syntax:70 trm:70 ppSpace trm:71 : trm

-- 줄바꿈은 Coq의 `'[v' … ']'` 상자를 흉내 냅니다: `let … in`과 `;` 다음에서 늘 줄을
-- 바꾸고, 다음 항을 같은 열에 둡니다.
syntax:31 "if " trm:0 " then" ppLine trm:0 ppDedent(ppLine "else") ppLine trm:0 : trm
syntax:31 "if " trm:0 " then" ppLine trm:0 ppDedent(ppLine "end") : trm
syntax:32 trm:33 ";" ppDedent(ppLine trm:0) : trm
syntax:31 "let " trmBinder " = " trm:0 " in" ppDedent(ppLine trm:0) : trm
syntax:31 "let " trmBinder (ppSpace trmBinder)+ " = " trm:0 " in" ppDedent(ppLine trm:0) : trm
syntax:31 "let " "rec " trmBinder (ppSpace trmBinder)+ " = " trm:0 " in" ppDedent(ppLine trm:0) :
  trm
syntax:31 "fun" (ppSpace trmBinder)+ " =>" ppSpace trm:0 : trm
syntax:31 (priority := high) &"fix" ppSpace trmBinder (ppSpace trmBinder)+ " =>" ppSpace trm:0 : trm
syntax:31 (priority := high) &"fun_" (ppSpace trmBinder)+ " =>" ppSpace trm:0 : trm
syntax:31 (priority := high) &"fix_" ppSpace trmBinder (ppSpace trmBinder)+ " =>" ppSpace trm:0 :
  trm
syntax:max "(" ")" : trm

/-- `` `x ``를 문자열 `"x"`로 -/
def quoteVarName (n : TSyntax `name) : TSyntax `term :=
  Syntax.mkStrLit n.getName.toString

syntax "trm_binder% " trmBinder : term
macro_rules
  | `(trm_binder% $x:ident) => `(($x : Var))
  | `(trm_binder% $x:name) => `(($(quoteVarName x) : Var))
  | `(trm_binder% { $t }) => `(($t : Var))

macro_rules
  | `(<{ ( $t ) }>) => `(<{ $t }>)
  | `(<{ begin $t end }>) => `(<{ $t }>)
  | `(<{ { $t } }>) => `($t)
  | `(<{ $x:ident }>) => `($x)
  | `(<{ $x:name }>) => `(Trm.var $(quoteVarName x))
  | `(<{ $n:num }>) => `(Val.int $n)
  | `(<{ $s:str }>) => `(Trm.var $s)
  | `(<{ $t₁ $t₂ }>) => `(Trm.app <{ $t₁ }> <{ $t₂ }>)
  | `(<{ if $t₀ then $t₁ else $t₂ }>) => `(Trm.if <{ $t₀ }> <{ $t₁ }> <{ $t₂ }>)
  | `(<{ if $t₀ then $t₁ end }>) => `(Trm.if <{ $t₀ }> <{ $t₁ }> (Trm.val Val.unit))
  | `(<{ $t₁ ; $t₂ }>) => `(Trm.seq <{ $t₁ }> <{ $t₂ }>)
  | `(<{ let $x = $t₁ in $t₂ }>) => `(Trm.let (trm_binder% $x) <{ $t₁ }> <{ $t₂ }>)
  | `(<{ let $f $xs* = $t₁ in $t₂ }>) =>
    `(Trm.let (trm_binder% $f) <{ fun_ $xs* => $t₁ }> <{ $t₂ }>)
  | `(<{ let rec $f $x = $t₁ in $t₂ }>) =>
    `(Trm.let (trm_binder% $f) (Trm.fix (trm_binder% $f) (trm_binder% $x) <{ $t₁ }>) <{ $t₂ }>)
  | `(<{ let rec $f $x $xs* = $t₁ in $t₂ }>) =>
    `(Trm.let (trm_binder% $f) (Trm.fix (trm_binder% $f) (trm_binder% $x) <{ fun_ $xs* => $t₁ }>)
        <{ $t₂ }>)
  | `(<{ fun $x => $t }>) => `(Val.fun (trm_binder% $x) <{ $t }>)
  | `(<{ fun $x $xs* => $t }>) => `(Val.fun (trm_binder% $x) <{ fun_ $xs* => $t }>)
  | `(<{ fix $f $x => $t }>) => `(Val.fix (trm_binder% $f) (trm_binder% $x) <{ $t }>)
  | `(<{ fix $f $x $xs* => $t }>) =>
    `(Val.fix (trm_binder% $f) (trm_binder% $x) <{ fun_ $xs* => $t }>)
  | `(<{ fun_ $x => $t }>) => `(Trm.fun (trm_binder% $x) <{ $t }>)
  | `(<{ fun_ $x $xs* => $t }>) => `(Trm.fun (trm_binder% $x) <{ fun_ $xs* => $t }>)
  | `(<{ fix_ $f $x => $t }>) => `(Trm.fix (trm_binder% $f) (trm_binder% $x) <{ $t }>)
  | `(<{ fix_ $f $x $xs* => $t }>) =>
    `(Trm.fix (trm_binder% $f) (trm_binder% $x) <{ fun_ $xs* => $t }>)
  | `(<{ () }>) => `(Trm.val Val.unit)
```,
  "test_app1": [
```lean
syntax:max (priority := high) &"ref" : trm
syntax:max (priority := high) &"free" : trm
syntax:max (priority := high) &"not" : trm
syntax:max "!" trm:max : trm
syntax:33 trm:34 " := " trm:34 : trm
syntax:42 trm:42 " + " trm:43 : trm
syntax:43 "-" trm:43 : trm
syntax:42 trm:42 " - " trm:43 : trm
syntax:43 trm:43 " * " trm:44 : trm
syntax:43 trm:43 " / " trm:44 : trm
syntax:43 trm:43 &" mod " trm:44 : trm
syntax:42 trm:42 " = " trm:43 : trm
syntax:42 trm:42 " <> " trm:43 : trm
syntax:40 trm:41 " <= " trm:41 : trm
syntax:40 trm:41 " < " trm:41 : trm
syntax:40 trm:41 " >= " trm:41 : trm
syntax:40 trm:41 " > " trm:41 : trm

/-- 원시 연산 `op`를 인자 `t₁`, `t₂`에 적용한 항 -/
def primApp2 (op : Prim) (t₁ t₂ : Trm) : Trm :=
  Trm.app (Trm.app (Trm.val (Val.prim op)) t₁) t₂

macro_rules
  | `(<{ ref }>) => `(Trm.val (Val.prim Prim.ref))
  | `(<{ free }>) => `(Trm.val (Val.prim Prim.free))
  | `(<{ not }>) => `(Trm.val (Val.prim Prim.neg))
  | `(<{ ! $t }>) => `(Trm.app (Trm.val (Val.prim Prim.get)) <{ $t }>)
  | `(<{ $t₁ := $t₂ }>) => `(Trm.app (Trm.app (Trm.val (Val.prim Prim.set)) <{ $t₁ }>) <{ $t₂ }>)
  | `(<{ $t₁ + $t₂ }>) => `(Trm.app (Trm.app (Trm.val (Val.prim Prim.add)) <{ $t₁ }>) <{ $t₂ }>)
  | `(<{ - $t }>) => `(Trm.app (Trm.val (Val.prim Prim.opp)) <{ $t }>)
  | `(<{ $t₁ - $t₂ }>) => `(Trm.app (Trm.app (Trm.val (Val.prim Prim.sub)) <{ $t₁ }>) <{ $t₂ }>)
  | `(<{ $t₁ * $t₂ }>) => `(Trm.app (Trm.app (Trm.val (Val.prim Prim.mul)) <{ $t₁ }>) <{ $t₂ }>)
  | `(<{ $t₁ / $t₂ }>) => `(Trm.app (Trm.app (Trm.val (Val.prim Prim.div)) <{ $t₁ }>) <{ $t₂ }>)
  | `(<{ $t₁ mod $t₂ }>) => `(Trm.app (Trm.app (Trm.val (Val.prim Prim.mod)) <{ $t₁ }>) <{ $t₂ }>)
  | `(<{ $t₁ = $t₂ }>) => `(Trm.app (Trm.app (Trm.val (Val.prim Prim.eq)) <{ $t₁ }>) <{ $t₂ }>)
  | `(<{ $t₁ <> $t₂ }>) => `(Trm.app (Trm.app (Trm.val (Val.prim Prim.neq)) <{ $t₁ }>) <{ $t₂ }>)
  | `(<{ $t₁ <= $t₂ }>) => `(Trm.app (Trm.app (Trm.val (Val.prim Prim.le)) <{ $t₁ }>) <{ $t₂ }>)
  | `(<{ $t₁ < $t₂ }>) => `(Trm.app (Trm.app (Trm.val (Val.prim Prim.lt)) <{ $t₁ }>) <{ $t₂ }>)
  | `(<{ $t₁ >= $t₂ }>) => `(Trm.app (Trm.app (Trm.val (Val.prim Prim.ge)) <{ $t₁ }>) <{ $t₂ }>)
  | `(<{ $t₁ > $t₂ }>) => `(Trm.app (Trm.app (Trm.val (Val.prim Prim.gt)) <{ $t₁ }>) <{ $t₂ }>)

-- `wp` 표기의 펼침(블록 129-130)
macro_rules
  | `(PRE $H CODE $F POST $Q) => `($H ==> mkstruct <[ $F ]> $Q)
  | `(‵ $F) => `(mkstruct $F)
  | `(<[ ( $F ) ]>) => `(<[ $F ]>)
  | `(<[ { $t } ]>) => `($t)
  | `(<[ $x:ident ]>) => `($x)
  | `(<[ ‵ $F ]>) => `(mkstruct <[ $F ]>)
  | `(<[ Fail ]>) => `(wpgenFail)
  | `(<[ Val $v ]>) => `(wpgenVal <{ $v }>)
  | `(<[ Let $x := $F₁ in $F₂ ]>) => `(wpgenLet <[ $F₁ ]> (fun ($x : Val) => <[ $F₂ ]>))
  | `(<[ Seq $F₁ ; $F₂ ]>) => `(wpgenSeq <[ $F₁ ]> <[ $F₂ ]>)
  | `(<[ App $t $ts* ]>) => do
    let t₀ ← `(<{ $t }>)
    let r ← ts.foldlM (fun acc tᵢ => `(Trm.app $acc <{ $tᵢ }>)) t₀
    `(wpgenApp $r)
  | `(<[ If_ $v Then $F₁ Else $F₂ ]>) => `(wpgenIf <{ $v }> <[ $F₁ ]> <[ $F₂ ]>)
  | `(<[ Fun $x => $F ]>) => `(wpgenFun (fun ($x : Val) => <[ $F ]>))
  | `(<[ Fix $f $x => $F ]>) => `(wpgenFix (fun ($f : Val) ($x : Val) => <[ $F ]>))
```

```lean
-- 항과 특성 공식을 위의 표기로 보여 주는 delaborator. Coq의 표기는 읽기와 쓰기에
-- 함께 쓰이지만, Lean에서는 쓰기(매크로)와 보이기(delaborator)를 따로 정의합니다.
-- 괄호는 아래의 범주 괄호기(parenthesizer)가 우선순위에 따라 넣습니다.
section Delab
open Lean PrettyPrinter Delaborator SubExpr Parenthesizer

@[category_parenthesizer trm]
def trm.parenthesizer : CategoryParenthesizer | prec => do
  maybeParenthesize `trm true (fun stx => Unhygienic.run `(trm| ($(⟨stx⟩)))) prec <|
    parenthesizeCategoryCore `trm prec

@[category_parenthesizer wp]
def wp.parenthesizer : CategoryParenthesizer | prec => do
  maybeParenthesize `wp false (fun stx => Unhygienic.run `(wp| ($(⟨stx⟩)))) prec <|
    parenthesizeCategoryCore `wp prec

/-- 문자열 `s`가 이름 리터럴로 쓸 수 있는 꼴이면 `` `s `` -/
def varNameLit? (s : String) : Option (TSyntax `name) :=
  if !s.isEmpty && isIdFirst s.front && s.all isIdRest then
    some ⟨Syntax.mkNameLit ("`" ++ s)⟩
  else none

/-- 그 밖의 Lean 항: 식별자나 수는 그대로, 나머지는 `{ … }`로 -/
def delabTrmLeaf : DelabM (TSyntax `trm) := do
  match ← delab with
  | `($x:ident) => `(trm| $x:ident)
  | `($n:num) => `(trm| $n:num)
  | t => `(trm| {$t})

/-- 변수 이름(`Var`)을 묶는 자리 -/
def delabBinder : DelabM (TSyntax `trmBinder) := do
  if let .lit (.strVal s) := (← getExpr).consumeMData then
    if let some n := varNameLit? s then return ← `(trmBinder| $n:name)
  match ← delab with
  | `($x:ident) => `(trmBinder| $x:ident)
  | t => `(trmBinder| {$t})

/-- `Trm.val (Val.prim op)`이면 `op`의 이름 -/
def primOfTrm? (e : Expr) : Option Name :=
  let e := e.consumeMData
  if e.isAppOfArity ``Trm.val 1 then
    let v := e.appArg!.consumeMData
    if v.isAppOfArity ``Val.prim 1 then v.appArg!.consumeMData.constName? else none
  else none

/-- 원시 연산을 인자에 적용한 항(`Trm.app op a` 또는 `Trm.app (Trm.app op a) b`)인가 -/
def isPrimApp (t : Expr) : Bool :=
  let f := (t.getArg! 0).consumeMData
  (primOfTrm? f).isSome || (f.isAppOfArity ``Trm.app 2 && (primOfTrm? (f.getArg! 0)).isSome)

/-- `Trm.val Val.unit`인가 -/
def isUnitTrm (e : Expr) : Bool :=
  let e := e.consumeMData
  e.isAppOfArity ``Trm.val 1 && e.appArg!.consumeMData.isConstOf ``Val.unit

mutual

/-- `Trm` 값의 표기 -/
partial def delabTrmAt : DelabM (TSyntax `trm) := do
  let e := (← getExpr).consumeMData
  let n := e.getAppNumArgs
  match e.getAppFn.constName? with
  | some ``Trm.val => if n == 1 then withAppArg delabValAt else delabTrmLeaf
  | some ``Trm.var =>
    if n != 1 then delabTrmLeaf else withAppArg do
      if let .lit (.strVal s) := (← getExpr).consumeMData then
        if let some x := varNameLit? s then return ← `(trm| $x:name)
      delabTrmLeaf
  | some ``Trm.app => if n == 2 then delabTrmApp else delabTrmLeaf
  | some ``Trm.seq =>
    if n != 2 then delabTrmLeaf else
    let t₁ ← withNaryArg 0 delabTrmAt
    let t₂ ← withNaryArg 1 delabTrmAt
    `(trm| $t₁; $t₂)
  | some ``Trm.let =>
    if n != 3 then delabTrmLeaf else
    let x ← withNaryArg 0 delabBinder
    let t₂ ← withNaryArg 2 delabTrmAt
    let e₁ := (e.getArg! 1).consumeMData
    -- `let f x₁ … = t₁ in t₂`와 `let rec f x₁ … = t₁ in t₂`(Coq의 `val_scope` 표기)
    if e₁.isAppOfArity ``Trm.fun 2 then
      let (xs, t₁) ← withNaryArg 1 delabFunChain
      `(trm| let $x $xs* = $t₁ in $t₂)
    else if e₁.isAppOfArity ``Trm.fix 3 && e₁.getArg! 0 == e.getArg! 0 then
      let y ← withNaryArg 1 (withNaryArg 1 delabBinder)
      let (xs, t₁) ← withNaryArg 1 (withNaryArg 2 delabFunChain)
      `(trm| let rec $x $(#[y] ++ xs)* = $t₁ in $t₂)
    else
      let t₁ ← withNaryArg 1 delabTrmAt
      `(trm| let $x = $t₁ in $t₂)
  | some ``Trm.if =>
    if n != 3 then delabTrmLeaf else
    let t₀ ← withNaryArg 0 delabTrmAt
    let t₁ ← withNaryArg 1 delabTrmAt
    if isUnitTrm e.appArg! then `(trm| if $t₀ then $t₁ end) else
    let t₂ ← withNaryArg 2 delabTrmAt
    `(trm| if $t₀ then $t₁ else $t₂)
  | some ``Trm.fun =>
    if n != 2 then delabTrmLeaf else
    let (xs, t) ← delabFunChain
    `(trm| fun_ $xs* => $t)
  | some ``Trm.fix =>
    if n != 3 then delabTrmLeaf else
    let f ← withNaryArg 0 delabBinder
    let x ← withNaryArg 1 delabBinder
    let (xs, t) ← withNaryArg 2 delabFunChain
    `(trm| fix_ $f $(#[x] ++ xs)* => $t)
  | _ => delabTrmLeaf

/-- `Trm.fun x₁ (Trm.fun x₂ … t)`의 변수들과 몸통 -/
partial def delabFunChain : DelabM (Array (TSyntax `trmBinder) × TSyntax `trm) := do
  let e := (← getExpr).consumeMData
  if e.isAppOfArity ``Trm.fun 2 then
    let x ← withNaryArg 0 delabBinder
    let (xs, t) ← withNaryArg 1 delabFunChain
    return (#[x] ++ xs, t)
  else
    return (#[], ← delabTrmAt)

/-- 함수 적용: 원시 연산은 중위·전위 표기로 -/
partial def delabTrmApp : DelabM (TSyntax `trm) := do
  let e := (← getExpr).consumeMData
  let f := (e.getArg! 0).consumeMData
  if f.isAppOfArity ``Trm.app 2 then
    if let some op := primOfTrm? (f.getArg! 0) then
      let a ← withNaryArg 0 (withNaryArg 1 delabTrmAt)
      let b ← withNaryArg 1 delabTrmAt
      match op with
      | ``Prim.set => return ← `(trm| $a := $b)
      | ``Prim.add => return ← `(trm| $a + $b)
      | ``Prim.sub => return ← `(trm| $a - $b)
      | ``Prim.mul => return ← `(trm| $a * $b)
      | ``Prim.div => return ← `(trm| $a / $b)
      | ``Prim.mod => return ← `(trm| $a mod $b)
      | ``Prim.eq => return ← `(trm| $a = $b)
      | ``Prim.neq => return ← `(trm| $a <> $b)
      | ``Prim.le => return ← `(trm| $a <= $b)
      | ``Prim.lt => return ← `(trm| $a < $b)
      | ``Prim.ge => return ← `(trm| $a >= $b)
      | ``Prim.gt => return ← `(trm| $a > $b)
      | _ => pure ()
  match primOfTrm? f with
  | some ``Prim.get => let a ← withAppArg delabTrmAt; `(trm| !$a)
  | some ``Prim.opp => let a ← withAppArg delabTrmAt; `(trm| -$a)
  | _ =>
    let t₁ ← withNaryArg 0 delabTrmAt
    let t₂ ← withNaryArg 1 delabTrmAt
    `(trm| $t₁ $t₂)

/-- `Val` 값의 표기 -/
partial def delabValAt : DelabM (TSyntax `trm) := do
  let e := (← getExpr).consumeMData
  let n := e.getAppNumArgs
  match e.getAppFn.constName? with
  | some ``Val.unit => if n == 0 then `(trm| ()) else delabTrmLeaf
  | some ``Val.int | some ``Val.loc | some ``Val.bool =>
    if n == 1 then withAppArg delabTrmLeaf else delabTrmLeaf
  | some ``Val.prim =>
    match (n, e.appArg!.consumeMData.constName?) with
    | (1, some ``Prim.ref) => `(trm| ref)
    | (1, some ``Prim.free) => `(trm| free)
    | (1, some ``Prim.neg) => `(trm| not)
    | _ => delabTrmLeaf
  | some ``Val.fun =>
    if n != 2 then delabTrmLeaf else
    let x ← withNaryArg 0 delabBinder
    let (xs, t) ← withNaryArg 1 delabFunChain
    `(trm| fun $(#[x] ++ xs)* => $t)
  | some ``Val.fix =>
    if n != 3 then delabTrmLeaf else
    let f ← withNaryArg 0 delabBinder
    let x ← withNaryArg 1 delabBinder
    let (xs, t) ← withNaryArg 2 delabFunChain
    `(trm| fix $f $(#[x] ++ xs)* => $t)
  | _ => delabTrmLeaf

end

/-- 항의 생성자 `Trm.app`, `Trm.seq`, …를 `<{ … }>`로 보여 줍니다. 변수와 값 하나만인
    항(`Trm.var`, `Trm.val`)은 강제 변환 `↑`로 그대로 둡니다. -/
@[delab app.SLF.LibSepReference.Trm.app, delab app.SLF.LibSepReference.Trm.seq,
  delab app.SLF.LibSepReference.Trm.let, delab app.SLF.LibSepReference.Trm.if,
  delab app.SLF.LibSepReference.Trm.fun, delab app.SLF.LibSepReference.Trm.fix]
def delabTrmNotation : Delab := whenPPOption getPPNotation do
  let e ← getExpr
  let arity : Nat := match e.getAppFn.constName? with
    | some ``Trm.app | some ``Trm.seq | some ``Trm.fun => 2
    | some ``Trm.let | some ``Trm.if | some ``Trm.fix => 3
    | _ => 0
  unless arity != 0 && e.getAppNumArgs == arity do failure
  `(<{ $(← delabTrmAt) }>)

/-- 함수 값 `Val.fun`, `Val.fix`를 `<{ fun … }>`, `<{ fix … }>`로 보여 줍니다. -/
@[delab app.SLF.LibSepReference.Val.fun, delab app.SLF.LibSepReference.Val.fix]
def delabValNotation : Delab := whenPPOption getPPNotation do
  let e ← getExpr
  let arity : Nat := if e.isAppOf ``Val.fun then 2 else 3
  unless e.getAppNumArgs == arity do failure
  `(<{ $(← delabValAt) }>)

/-- 특성 공식의 표기 -/
partial def delabWpAt : DelabM (TSyntax `wp) := do
  let e := (← getExpr).consumeMData
  let n := e.getAppNumArgs
  let fallback : DelabM (TSyntax `wp) := do
    match ← delab with
    | `($x:ident) => `(wp| $x:ident)
    | t => `(wp| {$t})
  match e.getAppFn.constName?, n with
  | some ``mkstruct, 1 => let F ← withAppArg delabWpAt; `(wp| ‵ $F)
  | some ``wpgenFail, 0 => `(wp| Fail)
  | some ``wpgenVal, 1 => let v ← withAppArg delabValAt; `(wp| Val $v)
  | some ``wpgenLet, 2 =>
    unless e.appArg!.consumeMData.isLambda do return ← fallback
    let F₁ ← withNaryArg 0 delabWpAt
    let (x, F₂) ← withNaryArg 1 <| withBindingBodyUnusedName fun x => do
      return (x, ← delabWpAt)
    `(wp| Let $(⟨x⟩):ident := $F₁ in $F₂)
  | some ``wpgenSeq, 2 =>
    let F₁ ← withNaryArg 0 delabWpAt
    let F₂ ← withNaryArg 1 delabWpAt
    `(wp| Seq $F₁ ; $F₂)
  | some ``wpgenApp, 1 => withAppArg do
    -- 원시 연산이 아닌 적용은 `App f a₁ … aₙ`으로 펼쳐 보입니다.
    let rec spine (acc : Array (TSyntax `trm)) : DelabM (Array (TSyntax `trm)) := do
      let t := (← getExpr).consumeMData
      if t.isAppOfArity ``Trm.app 2 && !isPrimApp t then
        let a ← withNaryArg 1 delabTrmAt
        withNaryArg 0 (spine (#[a] ++ acc))
      else
        return #[← delabTrmAt] ++ acc
    let ts ← spine #[]
    `(wp| App $(ts[0]!) $(ts.extract 1 ts.size)*)
  | some ``wpgenIf, 3 =>
    let v ← withNaryArg 0 delabTrmAt
    let F₁ ← withNaryArg 1 delabWpAt
    let F₂ ← withNaryArg 2 delabWpAt
    `(wp| If_ $v Then $F₁ Else $F₂)
  | some ``wpgenFun, 1 =>
    unless e.appArg!.consumeMData.isLambda do return ← fallback
    let (x, F) ← withAppArg <| withBindingBodyUnusedName fun x => do
      return (x, ← delabWpAt)
    `(wp| Fun $(⟨x⟩):ident => $F)
  | some ``wpgenFix, 1 =>
    let G := e.appArg!.consumeMData
    unless G.isLambda && G.bindingBody!.isLambda do return ← fallback
    let (f, x, F) ← withAppArg <| withBindingBodyUnusedName fun f =>
      withBindingBodyUnusedName fun x => do return (f, x, ← delabWpAt)
    `(wp| Fix $(⟨f⟩):ident $(⟨x⟩):ident => $F)
  | _, _ => fallback

/-- `H ==> mkstruct F Q`를 `PRE H CODE F POST Q`로 보여 줍니다. -/
@[delab app.SLF.LibSepReference.himpl]
def delabPreCodePost : Delab := whenPPOption getPPNotation do
  let e ← getExpr
  guard (e.getAppNumArgs == 2)
  let X := e.appArg!.consumeMData
  guard (X.isAppOfArity ``mkstruct 2)
  let H ← withNaryArg 0 delab
  let F ← withNaryArg 1 (withNaryArg 0 delabWpAt)
  let Q ← withNaryArg 1 (withNaryArg 1 delab)
  `(PRE $H CODE $F POST $Q)

end Delab
```

```lean
-- Coq의 `TestingNotation`(주석 속 시험)을 검사로 옮깁니다. 표기가 기대한 항으로
-- 펼쳐지고, 그 항이 같은 표기로 다시 보이는지 확인합니다.
namespace TestingNotation

def testApp1 (t₁ t₂ : Trm) : Trm :=
  <{ t₁ t₂ }>

def testApp2 (t₁ t₂ t₃ : Trm) : Trm :=
  <{ t₁ t₂ t₃ }>

def testFun1 (x₁ : Var) (t : Trm) : Val :=
  <{ fun x₁ => t }>

def testFun2 (x₁ x₂ : Var) (t : Trm) : Val :=
  <{ fun x₁ x₂ => t }>

def testFun3 (x₁ x₂ x₃ : Var) (t : Trm) : Val :=
  <{ fun x₁ x₂ x₃ => t }>

def testFix1 (f x₁ : Var) (t : Trm) : Val :=
  <{ fun f x₁ => t }>

def testFix2 (f x₁ x₂ : Var) (t : Trm) : Val :=
  <{ fun f x₁ x₂ => t }>

def testFix3 (f x₁ x₂ x₃ : Var) (t : Trm) : Val :=
  <{ fun f x₁ x₂ x₃ => t }>

def testTrmfun1 (f x₁ : Var) : Trm :=
  <{ fun_ f x₁ => x₁ }>

def testTrmfun2 (f x₁ x₂ : Var) : Trm :=
  <{ fun_ f x₁ x₂ => x₁ }>

def testTrmfun3 (f x₁ x₂ x₃ : Var) : Trm :=
  <{ fun_ f x₁ x₂ x₃ => x₁ }>

def testTrmfix1 (f x₁ : Var) (t : Trm) : Trm :=
  <{ fix_ f x₁ => t }>

def testTrmfix2 (f x₁ x₂ : Var) (t : Trm) : Trm :=
  <{ fix_ f x₁ x₂ => t }>

def testTrmfix3 (f x₁ x₂ x₃ : Var) (t : Trm) : Trm :=
  <{ fix_ f x₁ x₂ x₃ => t }>

def testLetfun1 (f x₁ : Var) (t : Trm) : Trm :=
  <{ let f x₁ = x₁ in t }>

def testLetfun2 (f x₁ x₂ : Var) (t : Trm) : Trm :=
  <{ let f x₁ x₂ = x₁ in t }>

def testLetfun3 (f x₁ x₂ x₃ : Var) (t : Trm) : Trm :=
  <{ let f x₁ x₂ x₃ = x₁ in t }>

def testLetfix1 (f x₁ : Var) (t : Trm) : Trm :=
  <{ let rec f x₁ = x₁ in t }>

def testLetfix2 (f x₁ x₂ : Var) (t : Trm) : Trm :=
  <{ let rec f x₁ x₂ = x₁ in t }>

def testLetfix3 (f x₁ x₂ x₃ : Var) (t : Trm) : Trm :=
  <{ let rec f x₁ x₂ x₃ = x₁ in t }>

#print testApp1
#print testApp2
#print testTrmfix3
#print testFun3
```

#output(severity: "information", ```
def SLF.LibSepReference.TestingNotation.testApp1 : Trm → Trm → Trm :=
fun t₁ t₂ => <{ t₁ t₂ }>
```)

#output(severity: "information", ```
def SLF.LibSepReference.TestingNotation.testApp2 : Trm → Trm → Trm → Trm :=
fun t₁ t₂ t₃ => <{ t₁ t₂ t₃ }>
```)

#output(severity: "information", ```
def SLF.LibSepReference.TestingNotation.testTrmfix3 : Var → Var → Var → Var → Trm → Trm :=
fun f x₁ x₂ x₃ t => <{ fix_ f x₁ x₂ x₃ => t }>
```)

#output(severity: "information", ```
def SLF.LibSepReference.TestingNotation.testFun3 : Var → Var → Var → Trm → Val :=
fun x₁ x₂ x₃ t => <{ fun x₁ x₂ x₃ => t }>
```)

```lean
end TestingNotation
```
],
  "구체적인 항을 위한 표기법 4": [
=== 구체적인 프로그램을 위한 스코프, 강제 변환, 표기법 <slf-LibSepReference--6-6>

원문의 이 절은 구체적인 프로그램을 쓸 때 여는 Coq 모듈 `ProgramSyntax`를 정의합니다. 이 모듈은 변수의 표기법을 내보내고, 표기법 스코프를 열고, 문자열을 변수로 바꾸는 강제 변환을 선언합니다. Lean에서는 이 모듈이 필요 없습니다. `open SLF.LibSepReference`가 이 장의 표기법을 모두 가져오고, `Var`가 곧 `String`이므로 강제 변환도 필요 없으며, Coq의 `Import Vars`는 `open SLF.LibSepVar.DefinitionsForVariables`에 해당하기 때문입니다.
],
  "구체적인 항을 위한 표기법 5": none,
  // 추가 분리 논리 연산자
  // 논리합: hor의 정의와 성질
  "hor": ```lean
def hor (H₁ H₂ : HProp) : HProp :=
  \exists (b : Bool), if b then H₁ else H₂

theorem hor_sym (H₁ H₂ : HProp) :
    hor H₁ H₂ = hor H₂ H₁ := by
  unfold hor
  apply himpl_antisym
  · apply himpl_hexists_l; intro b
    apply himpl_hexists_r (!b); cases b <;> exact himpl_refl _
  · apply himpl_hexists_l; intro b
    apply himpl_hexists_r (!b); cases b <;> exact himpl_refl _

theorem himpl_hor_r_l (H₁ H₂ : HProp) :
    H₁ ==> hor H₁ H₂ := by
  unfold hor; exact himpl_hexists_r true _ _ (himpl_refl _)

theorem himpl_hor_r_r (H₁ H₂ : HProp) :
    H₂ ==> hor H₁ H₂ := by
  unfold hor; exact himpl_hexists_r false _ _ (himpl_refl _)

theorem himpl_hor_l (H₁ H₂ H₃ : HProp) :
    H₁ ==> H₃ →
    H₂ ==> H₃ →
    hor H₁ H₂ ==> H₃ := by
  intro M₁ M₂
  unfold hor
  apply himpl_hexists_l; intro b
  cases b
  · exact M₂
  · exact M₁

theorem triple_hor (t : Trm) (H₁ H₂ : HProp) (Q : Val → HProp) :
    Triple t H₁ Q →
    Triple t H₂ Q →
    Triple t (hor H₁ H₂) Q := by
  intro M₁ M₂
  unfold hor
  apply triple_hexists
  intro b
  cases b
  · exact M₂
  · exact M₁
```,
  // 논리곱: hand의 정의와 성질
  "hand": ```lean
def hand (H₁ H₂ : HProp) : HProp :=
  \forall (b : Bool), if b then H₁ else H₂

theorem hand_sym (H₁ H₂ : HProp) :
    hand H₁ H₂ = hand H₂ H₁ := by
  unfold hand
  apply himpl_antisym
  · apply himpl_hforall_r; intro b
    apply himpl_hforall_l (!b); cases b <;> exact himpl_refl _
  · apply himpl_hforall_r; intro b
    apply himpl_hforall_l (!b); cases b <;> exact himpl_refl _

theorem himpl_hand_l_r (H₁ H₂ : HProp) :
    hand H₁ H₂ ==> H₁ := by
  unfold hand; exact himpl_hforall_l true _ _ (himpl_refl _)

theorem himpl_hand_l_l (H₁ H₂ : HProp) :
    hand H₁ H₂ ==> H₂ := by
  unfold hand; exact himpl_hforall_l false _ _ (himpl_refl _)

theorem himpl_hand_r (H₁ H₂ H₃ : HProp) :
    H₁ ==> H₂ →
    H₁ ==> H₃ →
    H₁ ==> hand H₂ H₃ := by
  intro M₁ M₂
  unfold hand
  apply himpl_hforall_r; intro b
  cases b
  · exact M₂
  · exact M₁

theorem triple_hand_l (t : Trm) (H₁ H₂ : HProp) (Q : Val → HProp) :
    Triple t H₁ Q →
    Triple t (hand H₁ H₂) Q := by
  intro M₁
  unfold hand
  exact triple_hforall _ true _ _ M₁

theorem triple_hand_r (t : Trm) (H₁ H₂ : HProp) (Q : Val → HProp) :
    Triple t H₂ Q →
    Triple t (hand H₁ H₂) Q := by
  intro M₁
  unfold hand
  exact triple_hforall _ false _ _ M₁
```,
  // N항 함수로의 일반화
  // N항 함수와 적용을 위한 스마트 생성자
  "vars": ```lean
-- 변수 목록의 타입 `Vars`는 `SLF.LibSepVar`의 것을 그대로 씁니다.
abbrev Vals : Type := List Val
abbrev Trms : Type := List Trm
```,
  "trm_apps": ```lean
def trmApps (f : Trm) (ts : Trms) : Trm :=
  match ts with
  | [] => f
  | tᵢ :: ts' => trmApps (Trm.app f tᵢ) ts'
```,
  "trm_funs": ```lean
def trmFuns (xs : Vars) (t : Trm) : Trm :=
  match xs with
  | [] => t
  | x₁ :: xs' => Trm.fun x₁ (trmFuns xs' t)
```,
  "val_funs": ```lean
def valFuns (xs : Vars) (t : Trm) : Val :=
  match xs with
  | [] => default
  | x₁ :: xs' => Val.fun x₁ (trmFuns xs' t)
```,
  "trm_fixs": ```lean
def trmFixs (f : Var) (xs : Vars) (t : Trm) : Trm :=
  match xs with
  | [] => default
  | x₁ :: xs' => Trm.fix f x₁ (trmFuns xs' t)
```,
  "val_fixs": ```lean
def valFixs (f : Var) (xs : Vars) (t : Trm) : Val :=
  match xs with
  | [] => default
  | x₁ :: xs' => Val.fix f x₁ (trmFuns xs' t)
```,
  "var_funs": ```lean
def VarFuns (xs : Vars) (n : Nat) : Prop :=
     xs.Nodup
  ∧ xs.length = n
  ∧ xs ≠ []

instance (xs : Vars) (n : Nat) : Decidable (VarFuns xs n) := by
  unfold VarFuns; infer_instance
```,
  "trms_vals_nil": ```lean
@[coe] def trmsVals (vs : Vals) : Trms :=
  vs.map Trm.val

instance : Coe Vals Trms := ⟨trmsVals⟩

-- Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로 Coq의
-- `Hint Rewrite … : rew_listx`는 그대로 옮기지 않습니다. 다만 이 장에서는
-- `@[simp]` 속성을 이용해 어느 정도 대체합니다.
@[simp] theorem trms_vals_nil :
    trmsVals [] = [] := by
  rfl

@[simp] theorem trms_vals_cons (v : Val) (vs : Vals) :
    trmsVals (v :: vs) = Trm.val v :: trmsVals vs := by
  rfl
```,
  // N항 구성 요소에 대한 평가 규칙
  "subst_trm_funs": ```lean
theorem subst_trm_funs (xs : Vars) (x : Var) (v : Val) (t₁ : Trm) :
    x ∉ xs →
    subst x v (trmFuns xs t₁) = trmFuns xs (subst x v t₁) := by
  induction xs with
  | nil => intro _; rfl
  | cons y xs' IH =>
    intro N
    simp only [List.mem_cons, not_or] at N
    have C : var_eq y x = false := by
      simp only [var_eq_spec, decide_eq_false_iff_not]; exact fun E => N.1 E.symm
    simp only [trmFuns, subst, C, Bool.false_eq_true, ↓reduceIte, IH N.2]
```,
  "eval_like_trm_funs": ```lean
theorem eval_like_trm_funs (xs : Vars) (t₁ : Trm) :
    xs ≠ [] →
    EvalLike (valFuns xs t₁) (trmFuns xs t₁) := by
  intro N s Q M
  cases xs with
  | nil => contradiction
  | cons x xs' =>
    cases M with
    | val K => exact Eval.fun K
```,
  "eval_like_app_val_funs_cons": ```lean
theorem eval_like_app_val_funs_cons (x : Var) (xs : Vars) (t₁ t₀ : Trm) (v : Val) :
    EvalLike (valFuns (x :: xs) t₁) t₀ →
    x ∉ xs →
    xs ≠ [] →
    EvalLike (valFuns xs (subst x v t₁)) (Trm.app t₀ v) := by
  intro R Nx Hx s Q M
  refine eval_app_arg1' _ _ _ _ _ (R _ _ (eval_val_minimal _ _)) ?_
  intro v₁ s₂ ⟨E₁, E₂⟩
  subst E₁ E₂
  refine Eval.appFun (x := x) (t₁ := trmFuns xs t₁) rfl ?_
  rw [subst_trm_funs _ _ _ _ Nx]
  exact eval_like_trm_funs _ _ Hx _ _ M
```,
  "eval_like_app_val_funs_one": ```lean
theorem eval_like_app_val_funs_one (x : Var) (t₁ t₀ : Trm) (v : Val) :
    EvalLike (valFuns [x] t₁) t₀ →
    EvalLike (subst x v t₁) (Trm.app t₀ v) := by
  intro R s Q N
  refine eval_app_arg1' _ _ _ _ _ (R _ _ (eval_val_minimal _ _)) ?_
  intro v₁ s₂ ⟨E₁, E₂⟩
  subst E₁ E₂
  exact Eval.appFun (x := x) (t₁ := t₁) rfl N
```,
  "eval_like_trm_apps_funs": ```lean
theorem eval_like_trm_apps_funs (xs : Vars) (t₀ : Trm) (vs : Vals) (t₁ : Trm) :
    EvalLike (valFuns xs t₁) t₀ →
    VarFuns xs vs.length →
    EvalLike (isubst (List.zip xs vs) t₁) (trmApps t₀ (trmsVals vs)) := by
  intro E ⟨R₁, R₂, R₃⟩
  induction xs generalizing t₁ t₀ vs with
  | nil => contradiction
  | cons x xs IH =>
    cases vs with
    | nil => simp at R₂
    | cons v vs =>
      simp only [List.zip_cons_cons, trms_vals_cons, trmApps]
      rw [isubst_cons]
      obtain ⟨Nx, R₁⟩ := List.nodup_cons.mp R₁
      by_cases C : xs = []
      · subst C
        cases vs with
        | cons _ _ => simp at R₂
        | nil =>
          simp only [List.zip_nil_left, isubst_nil, trms_vals_nil, trmApps]
          exact eval_like_app_val_funs_one _ _ _ _ E
      · exact IH _ _ _ (eval_like_app_val_funs_cons _ _ _ _ _ E Nx C) R₁
          (by simpa using R₂) C
```,
  "eval_like_trm_apps_fixs": ```lean
theorem eval_like_trm_apps_fixs (f : Var) (xs : Vars) (vs : Vals) (t₁ : Trm) (v₀ : Val) :
    v₀ = valFixs f xs t₁ →
    VarFuns xs vs.length →
    f ∉ xs →
    xs ≠ [] →
    EvalLike (isubst (List.zip (f :: xs) (v₀ :: vs)) t₁) (trmApps v₀ (trmsVals vs)) := by
  intro E F N₁ N₂
  simp only [List.zip_cons_cons]
  rw [isubst_cons]
  obtain ⟨F₁, F₂, F₃⟩ := F
  cases xs with
  | nil => contradiction
  | cons x xs' =>
    cases vs with
    | nil => simp at F₂
    | cons v vs' =>
      by_cases C : xs' = []
      · subst C
        cases vs' with
        | cons _ _ => simp at F₂
        | nil =>
          simp only [List.zip_cons_cons, List.zip_nil_left, isubst_cons, isubst_nil,
            trms_vals_cons, trms_vals_nil, trmApps]
          intro s Q M
          exact Eval.appFix (f := f) (x := x) (t₁ := t₁) E M
      · simp only [List.zip_cons_cons, trms_vals_cons, trmApps]
        rw [isubst_cons]
        simp only [List.mem_cons, not_or] at N₁
        obtain ⟨_, Nf⟩ := N₁
        obtain ⟨Fx, F₁⟩ := List.nodup_cons.mp F₁
        apply eval_like_trm_apps_funs
        · intro s Q M
          refine Eval.appFix (f := f) (x := x) (t₁ := trmFuns xs' t₁) E ?_
          rw [subst_trm_funs _ _ _ _ Nf, subst_trm_funs _ _ _ _ Fx]
          exact eval_like_trm_funs _ _ C _ _ M
        · exact ⟨F₁, by simpa using F₂, C⟩
```,
  // N항 함수와 적용을 위한 도구
  "var_funs_exec": ```lean
-- Coq의 `LibListExec`는 계산되는 목록 함수를 따로 둡니다. Lean의 `List.Nodup`은
-- 판정 가능하므로 `decide`로 계산합니다.
section VarFunsExec

def varFunsExec (xs : Vars) (n : Nat) : Bool :=
     decide xs.Nodup
  && (xs.length == n
  && !xs.isEmpty)

theorem var_funs_exec_eq (xs : Vars) (n : Nat) :
    varFunsExec xs n = decide (VarFuns xs n) := by
  cases xs <;> simp [varFunsExec, VarFuns, Bool.beq_eq_decide_eq]

end VarFunsExec
```,
  "trms_to_vals": ```lean
def trmsToVals (ts : Trms) : Option Vals :=
  match ts with
  | [] => some []
  | Trm.val v :: ts' =>
      match trmsToVals ts' with
      | none => none
      | some vs' => some (v :: vs')
  | _ => none

theorem trms_to_vals_spec (ts : Trms) (vs : Vals) :
    trmsToVals ts = some vs →
    ts = trmsVals vs := by
  induction ts generalizing vs with
  | nil => intro E; simp only [trmsToVals, Option.some.injEq] at E; subst E; rfl
  | cons t ts' IH =>
    intro E
    cases t with
    | val v =>
      simp only [trmsToVals] at E
      split at E
      · contradiction
      · rename_i vs' C
        simp only [Option.some.injEq] at E
        subst E
        rw [IH vs' C]; rfl
    | _ => simp only [trmsToVals, reduceCtorEq] at E
```,
  "N항 함수와 적용을 위한 도구 1": [
메타 함수 `trmAppsOfTrm t`는 항 `t`를 받아, 가능하다는 가정 아래 그에 대응하는 `trmApps f ts` 꼴의 항을 반환합니다.
],
  "trm_apps_of_trm": [
```lean
/-- Coq의 `trm_apps_of_trm`: 항 `t₀ t₁ … tₙ`을 `trmApps t₀ [t₁, …, tₙ]`으로 바꿉니다. -/
partial def trmAppsOfTrm (t : Expr) : MetaM Expr :=
  aux [] t
where
  aux (acc : List Expr) (t : Expr) : MetaM Expr := do
    let t ← whnfR (← instantiateMVars t)
    if t.isAppOfArity ``Trm.app 2 then
      aux (t.getArg! 1 :: acc) (t.getArg! 0)
    else
      return mkApp2 (mkConst ``trmApps) t (← mkListLit (mkConst ``Trm) acc)
```

#code-role("error", expect: "unsolved goals")[```lean
theorem trm_apps_of_trm_demo (f x₁ x₂ x₃ : Trm) (H : HProp) (Q : Val → HProp) :
    Triple (f x₁ x₂ x₃) H Q := by
  run_tac withMainContext do
    let tgt ← getMainTarget
    let r ← trmAppsOfTrm (tgt.getArg! 0)
    let tgt' := mkApp3 (mkConst ``Triple) r (tgt.getArg! 1) (tgt.getArg! 2)
    replaceMainGoal [← (← getMainGoal).replaceTargetDefEq tgt']
```]
],
  "prove_eq_trm_apps": [
```lean
/-- 목표 `t = trmApps ?t₀ ?ts`를 `t`의 모양에 맞추어 풉니다. -/
scoped elab "prove_eq_trm_apps" : tactic => withMainContext do
  let g ← getMainGoal
  let some (_, t, rhs) := (← instantiateMVars (← g.getType)).consumeMData.eq?
    | throwError "prove_eq_trm_apps: the goal is not an equality"
  let r ← trmAppsOfTrm t
  unless ← isDefEq rhs r do throwError "prove_eq_trm_apps: cannot unify{indentExpr rhs}"
  g.refl
  replaceMainGoal []
```

#code-role("error", expect: "unsolved goals")[```lean
theorem prove_eq_trm_apps_demo (f x₁ x₂ x₃ : Trm) :
    (∀ t ts, Trm.app (Trm.app (Trm.app f x₁) x₂) x₃ = trmApps t ts → (t, ts) = (t, ts) → True) →
    True := by
  intro H
  apply H
  prove_eq_trm_apps
```]
],
  "N항 함수와 적용을 위한 도구 2": [
메타 함수 `trmFunsOfTrm t`는 항 `t`를 받아, `t`가 `trmFuns xs t₁` 꼴로 쓰일 수 있다는 가정 아래 변수 목록 `xs`와 몸통 `t₁`을 반환합니다.
],
  "trm_funs_of_trm": ```lean
/-- Coq의 `trm_funs_of_trm`: `Trm.fun x₁ (… (Trm.fun xₙ t₀))`의 변수 목록과 몸통 -/
partial def trmFunsOfTrm (t : Expr) : MetaM (List Expr × Expr) := do
  let t ← whnfR (← instantiateMVars t)
  if t.isAppOfArity ``Trm.fun 2 then
    let (xs, t₀) ← trmFunsOfTrm (t.getArg! 1)
    return (t.getArg! 0 :: xs, t₀)
  else
    return ([], t)
```,
  "N항 함수와 적용을 위한 도구 3": [
메타 함수 `valFunsOfTrm t`는 항 `t`를 받아, 가능하다는 가정 아래 그에 대응하는 `valFuns xs t₁` 꼴의 항을 반환합니다.
],
  "val_funs_of_trm": ```lean
/-- Coq의 `val_funs_of_trm`: 함수 값을 `valFuns [x₁, …] t₀` 꼴로 바꿉니다. 이름 붙은
    정의(`incr` 같은)는 펼쳐서 봅니다. -/
def valFunsOfTrm (v : Expr) : MetaM Expr := do
  let v' ← whnf (← instantiateMVars v)
  if v'.isAppOfArity ``Val.fun 2 then
    let (xs, t₀) ← trmFunsOfTrm (v'.getArg! 1)
    return mkApp2 (mkConst ``valFuns) (← mkListLit (mkConst ``Var) (v'.getArg! 0 :: xs)) t₀
  else
    return v
```,
  "prove_eq_val_funs": [
```lean
/-- 목표 `v = valFuns ?xs ?t`를 `v`의 모양에 맞추어 풉니다. -/
scoped elab "prove_eq_val_funs" : tactic => withMainContext do
  let g ← getMainGoal
  let some (_, v, rhs) := (← instantiateMVars (← g.getType)).consumeMData.eq?
    | throwError "prove_eq_val_funs: the goal is not an equality"
  let r ← valFunsOfTrm v
  unless ← isDefEq rhs r do throwError "prove_eq_val_funs: cannot unify{indentExpr rhs}"
  g.refl
  replaceMainGoal []
```

#code-role("error", expect: "unsolved goals")[```lean
theorem prove_eq_val_funs_demo (x₁ x₂ : Var) (t₀ : Trm) :
    (∀ xs t, Val.fun x₁ (Trm.fun x₂ t₀) = valFuns xs t → (xs, t) = (xs, t) → True) →
    True := by
  intro H
  apply H
  prove_eq_val_funs
```]
],
  "N항 함수와 적용을 위한 도구 4": [
메타 함수 `valFixsOfTrm t`는 항 `t`를 받아, 가능하다면 그에 대응하는 `valFixs f xs t₁` 꼴의 항을 반환합니다.
],
  "val_fixs_of_trm": ```lean
/-- Coq의 `val_fixs_of_trm`: 재귀 함수 값을 `valFixs f [x₁, …] t₀` 꼴로 바꿉니다. -/
def valFixsOfTrm (v : Expr) : MetaM Expr := do
  let v' ← whnf (← instantiateMVars v)
  if v'.isAppOfArity ``Val.fix 3 then
    let (xs, t₀) ← trmFunsOfTrm (v'.getArg! 2)
    return mkApp3 (mkConst ``valFixs) (v'.getArg! 0)
      (← mkListLit (mkConst ``Var) (v'.getArg! 1 :: xs)) t₀
  else
    return v
```,
  "prove_eq_val_fix_trm_funs": [
```lean
/-- 목표 `v = valFixs ?f ?xs ?t`를 `v`의 모양에 맞추어 풉니다. -/
scoped elab "prove_eq_val_fix_trm_funs" : tactic => withMainContext do
  let g ← getMainGoal
  let some (_, v, rhs) := (← instantiateMVars (← g.getType)).consumeMData.eq?
    | throwError "prove_eq_val_fix_trm_funs: the goal is not an equality"
  let r ← valFixsOfTrm v
  unless ← isDefEq rhs r do
    throwError "prove_eq_val_fix_trm_funs: cannot unify{indentExpr rhs}"
  g.refl
  replaceMainGoal []
```

#code-role("error", expect: "unsolved goals")[```lean
theorem prove_eq_val_fix_trm_funs_demo (x₁ x₂ : Var) (t₀ : Trm) :
    (∀ f xs t, Val.fix f x₁ (Trm.fun x₂ t₀) = valFixs f xs t → (f, xs, t) = (f, xs, t) → True) →
    True := by
  intro H
  apply H
  prove_eq_val_fix_trm_funs
```]
],
  // 택틱 xwp의 구현
  "xwp_lemma_funs": ```lean
theorem xwp_lemma_funs (t : Trm) (v₀ : Val) (ts : Trms) (vs : Vals) (xs : Vars) (t₁ : Trm)
    (H : HProp) (Q : Val → HProp) :
    t = trmApps v₀ ts →
    v₀ = valFuns xs t₁ →
    trmsToVals ts = some vs →
    varFunsExec xs vs.length →
    H ==> wpgen (List.zip xs vs) t₁ Q →
    Triple t H Q := by
  intro E₀ E M₁ F M₂
  subst E₀
  rw [var_funs_exec_eq, decide_eq_true_eq] at F
  rw [trms_to_vals_spec _ _ M₁]
  rw [← wp_equiv]
  xchange M₂
  xchange (wpgen_sound (List.zip xs vs) t₁ Q)
  apply wp_eval_like
  apply eval_like_trm_apps_funs _ _ _ _ _ F
  subst E
  intro s Q' M
  exact M

theorem xwp_lemma_fixs (t : Trm) (v₀ : Val) (ts : Trms) (vs : Vals) (f : Var) (xs : Vars)
    (t₁ : Trm) (H : HProp) (Q : Val → HProp) :
    t = trmApps v₀ ts →
    v₀ = valFixs f xs t₁ →
    trmsToVals ts = some vs →
    varFunsExec xs vs.length →
    !(xs.contains f) →
    H ==> wpgen (List.zip (f :: xs) (v₀ :: vs)) t₁ Q →
    Triple t H Q := by
  intro E₀ E M₁ F N₁ M₂
  subst E₀
  rw [var_funs_exec_eq, decide_eq_true_eq] at F
  rw [trms_to_vals_spec _ _ M₁]
  have N₁' : f ∉ xs := by simpa using N₁
  rw [← wp_equiv]
  xchange M₂
  xchange (wpgen_sound (List.zip (f :: xs) (v₀ :: vs)) t₁ Q)
  apply wp_eval_like
  exact eval_like_trm_apps_fixs _ _ _ _ _ E F N₁' F.2.2

/-- 보조 정리 `lem`을 적용하고, 새 목표들에 `tacs`를 하나씩 차례로 적용합니다(Coq의
    `applys lem; [ t₁ | t₂ | … | ]`). 남은 목표에는 `xwp_simpl`을 적용합니다. -/
def xwpWith (lem : Name) (tacs : List (TSyntax `tactic)) : TacticM Unit := do
  let g ← getMainGoal
  let tag ← g.getTag
  let gs ← g.apply (← mkConstWithFreshMVarLevels lem)
  gs.forM (·.setTag tag)
  let mut rest : List MVarId := []
  for (g, tac) in gs.zip tacs do
    setGoals [g]
    evalTactic tac
    rest := rest ++ (← getUnsolvedGoals)
  let others ← (rest ++ gs.drop tacs.length).filterM fun g => return !(← g.isAssigned)
  setGoals others
  evalTactic (← `(tactic| all_goals xwp_simpl))

/-- `xwp`: 함수 적용 `f v₁ … vₙ`의 삼중항을 `f`의 몸통에 대한 `wpgen`으로 바꿉니다.
    `f`는 `fun`이나 `fix`로 정의된 값이고 `v₁ … vₙ`은 값입니다. -/
scoped elab "xwp" : tactic => do
  evalTactic (← `(tactic| intros))
  let s ← saveState
  try
    xwpWith ``xwp_lemma_funs
      [← `(tactic| prove_eq_trm_apps), ← `(tactic| prove_eq_val_funs),
       ← `(tactic| rfl), ← `(tactic| try rfl)]
  catch _ =>
    s.restore
    xwpWith ``xwp_lemma_fixs
      [← `(tactic| prove_eq_trm_apps), ← `(tactic| prove_eq_val_fix_trm_funs),
       ← `(tactic| rfl), ← `(tactic| try rfl), ← `(tactic| try rfl)]
```,
  // 배열 연산의 명세
  // 레코드 연산의 명세
  "레코드 연산의 명세 1": none,
  // 레코드의 표현
  "field": ```lean
abbrev Field : Type := Nat
```,
  "hrecord_field": ```lean
abbrev HrecordField : Type := Field × Val
```,
  "hrecord_fields": ```lean
abbrev HrecordFields : Type := List HrecordField
```,
  "레코드의 표현 1": ```lean
-- 필드 목록 `` `{ k₁ := v₁ ; … } ``(세 개까지). Coq의 `val_scope` 표기이며, 값은
-- `Val`로 강제 변환합니다.
scoped syntax:max "`{" term:max " := " term " }" : term
scoped syntax:max "`{" term:max " := " term " ; " term:max " := " term " }" : term
scoped syntax:max "`{" term:max " := " term " ; " term:max " := " term " ; "
  term:max " := " term " }" : term

macro_rules
  | `(`{ $k₁ := $v₁ }) => `([(($k₁ : Field), val% $v₁)])
  | `(`{ $k₁ := $v₁ ; $k₂ := $v₂ }) => `([(($k₁ : Field), val% $v₁), (($k₂ : Field), val% $v₂)])
  | `(`{ $k₁ := $v₁ ; $k₂ := $v₂ ; $k₃ := $v₃ }) =>
    `([(($k₁ : Field), val% $v₁), (($k₂ : Field), val% $v₂), (($k₃ : Field), val% $v₃)])
```,
  "hrecord": ```lean
axiom hrecord (kvs : HrecordFields) (p : Loc) : HProp

scoped notation:60 p:61 " ~~~> " kvs:61 => hrecord kvs p
```,
  "hrecord_not_null": ```lean
axiom hrecord_not_null (p : Loc) (kvs : HrecordFields) :
  hrecord kvs p ==> hrecord kvs p \* \[p ≠ null]
```,
  // 레코드 필드 읽기 연산
  "레코드 필드 읽기 연산 1": [
#raw("p`.k")로 적는 `valGetField k p`는 위치 `p`에 있는 레코드에서 필드 `k`를 읽습니다.
],
  "val_get_field": ```lean
axiom valGetField : Field → Val

syntax:44 trm:44 " `." term:max : trm

macro_rules
  | `(<{ $t₁ `. $k }>) => `(Trm.app (Trm.val (valGetField $k)) <{ $t₁ }>)
```,
  "hfields_lookup": ```lean
def hfieldsLookup (k : Field) (kvs : HrecordFields) : Option Val :=
  match kvs with
  | [] => none
  | (kᵢ, vᵢ) :: kvs' => if k = kᵢ
                         then some vᵢ
                         else hfieldsLookup k kvs'
```,
  "triple_get_field_hrecord": ```lean
axiom triple_get_field_hrecord (kvs : HrecordFields) (p : Loc) (k : Field) (v : Val) :
  hfieldsLookup k kvs = some v →
  Triple (Trm.app (valGetField k) p)
    (hrecord kvs p)
    (fun r => \[r = v] \* hrecord kvs p)
```,
  // 레코드 필드 쓰기 연산
  "레코드 필드 쓰기 연산 1": [
#raw("p`.k := v")로 적는 `valSetField k p v`는 위치 `p`에 있는 레코드의 필드 `k`의 내용을 값 `v`로 갱신합니다.
],
  "val_set_field": ```lean
axiom valSetField : Field → Val

syntax:44 trm:44 " `." term:max " := " trm:44 : trm

macro_rules
  | `(<{ $t₁ `. $k := $t₂ }>) =>
    `(Trm.app (Trm.app (Trm.val (valSetField $k)) <{ $t₁ }>) <{ $t₂ }>)
```,
  "hfields_update": ```lean
def hfieldsUpdate (k : Field) (v : Val) (kvs : HrecordFields) :
    Option HrecordFields :=
  match kvs with
  | [] => none
  | (kᵢ, vᵢ) :: kvs' => if k = kᵢ
                       then some ((k, v) :: kvs')
                       else match hfieldsUpdate k v kvs' with
                            | none => none
                            | some LR => some ((kᵢ, vᵢ) :: LR)
```,
  "triple_set_field_hrecord": ```lean
axiom triple_set_field_hrecord (kvs kvs' : HrecordFields) (k : Field) (p : Loc) (v : Val) :
  hfieldsUpdate k v kvs = some kvs' →
  Triple (Trm.app (Trm.app (valSetField k) p) v)
    (hrecord kvs p)
    (fun _ => hrecord kvs' p)
```,
  // 레코드 할당
  "val_alloc_hrecord": ```lean
axiom valAllocHrecord (ks : List Field) : Trm

-- TLC의 `nat_seq 0 n`은 `List.range' 0 n`입니다.
axiom triple_alloc_hrecord (ks : List Field) :
  ks = List.range' 0 ks.length →
  Triple (valAllocHrecord ks)
    \[]
    (funloc p => hrecord (ks.map (fun k => (k, Val.uninit))) p)
```,
  "레코드 할당 1": [
#raw("`{ k₁ := v₁; k₂ := v₂ }")로 적는 `valNewHrecord2 k₁ k₂ v₁ v₂`는 필드가 두 개인 레코드를 할당하고 그 필드들을 초기화합니다.
],
  "val_new_hrecord_2": ```lean
axiom valNewHrecord2 (k₁ : Field) (k₂ : Field) : Val

syntax:35 "`{" term:max " := " trm:36 "; " term:max " := " trm:36 " }" : trm

macro_rules
  | `(<{ `{ $k₁ := $v₁; $k₂ := $v₂ } }>) =>
    `(Trm.app (Trm.app (Trm.val (valNewHrecord2 $k₁ $k₂)) <{ $v₁ }>) <{ $v₂ }>)

axiom triple_new_hrecord_2 (k₁ k₂ : Field) (v₁ v₂ : Val) :
  k₁ = 0 →
  k₂ = 1 →
  Triple <{ `{ k₁ := v₁; k₂ := v₂ } }>
    \[]
    (funloc p => p ~~~> `{ k₁ := v₁ ; k₂ := v₂ })

-- Coq가 명세 대신 값 `valNewHrecord2`를 힌트로 등록한 것을 그대로 옮깁니다. 그래서
-- `xapp`는 `triple_new_hrecord_2`를 스스로 찾지 않습니다.
attribute [triple] valNewHrecord2
```,
  "레코드 할당 2": [
#raw("`{ k₁ := v₁; k₂ := v₂; k₃ := v₃ }")로 적는 `valNewHrecord3 k₁ k₂ k₃ v₁ v₂ v₃`는 필드가 세 개인 레코드를 할당하고 그 필드들을 초기화합니다.
],
  "val_new_hrecord_3": ```lean
axiom valNewHrecord3 (k₁ : Field) (k₂ : Field) (k₃ : Field) : Val

syntax:35 "`{" term:max " := " trm:36 "; " term:max " := " trm:36 "; " term:max " := " trm:36
  " }" : trm

macro_rules
  | `(<{ `{ $k₁ := $v₁; $k₂ := $v₂; $k₃ := $v₃ } }>) =>
    `(Trm.app (Trm.app (Trm.app (Trm.val (valNewHrecord3 $k₁ $k₂ $k₃)) <{ $v₁ }>) <{ $v₂ }>)
        <{ $v₃ }>)

axiom triple_new_hrecord_3 (k₁ k₂ k₃ : Field) (v₁ v₂ v₃ : Val) :
  k₁ = 0 →
  k₂ = 1 →
  k₃ = 2 →
  Triple <{ `{ k₁ := v₁; k₂ := v₂; k₃ := v₃ } }>
    \[]
    (funloc p => p ~~~> `{ k₁ := v₁ ; k₂ := v₂ ; k₃ := v₃ })

attribute [triple] valNewHrecord3
```,
  // 레코드 해제
  "val_dealloc_hrecord": ```lean
axiom valDeallocHrecord : Val

syntax:max (priority := high) &"delete" : trm

macro_rules
  | `(<{ delete }>) => `(Trm.val valDeallocHrecord)

axiom triple_dealloc_hrecord (kvs : HrecordFields) (p : Loc) :
  Triple (Trm.app valDeallocHrecord p)
    (hrecord kvs p)
    (fun _ => \[])

attribute [triple] triple_dealloc_hrecord
```,
  // 레코드 접근 연산을 지원하도록 xapp 확장하기
  "xapp_get_field_lemma": ```lean
axiom xapp_get_field_lemma (H : HProp) (k : Field) (p : Loc) (Q : Val → HProp) :
  H ==> \exists kvs, (hrecord kvs p) \*
     (match hfieldsLookup k kvs with
      | none => \[False]
      | some v => ((fun r => \[r = v] \* hrecord kvs p) \--* SLF.LibSepSimpl.protect Q)) →
  H ==> wpgenApp (Trm.app (valGetField k) p) Q

axiom xapp_set_field_lemma (H : HProp) (k : Field) (p : Loc) (v : Val) (Q : Val → HProp) :
  H ==> \exists kvs, (hrecord kvs p) \*
     (match hfieldsUpdate k v kvs with
      | none => \[False]
      | some kvs' => ((fun _ => hrecord kvs' p) \--* SLF.LibSepSimpl.protect Q)) →
  H ==> wpgenApp (Trm.app (Trm.app (valSetField k) p) v) Q

-- Coq의 `simpl`: 필드 목록을 찾고 고치는 계산을 합니다.
scoped macro "xrecord_simpl" : tactic =>
  `(tactic| simp -failIfUnchanged +decide only [hfieldsLookup, hfieldsUpdate, ↓reduceIte])

macro_rules
  | `(tactic| xapp_nosubst_for_records) =>
    `(tactic| first
      | (refine xapp_set_field_lemma _ _ _ _ _ ?_; xsimpl; xrecord_simpl; xapp_simpl)
      | (refine xapp_get_field_lemma _ _ _ _ ?_; xsimpl; xrecord_simpl; xapp_simpl))
```,
  // 레코드 등식을 단순화하도록 xsimpl 확장하기
  "fequals_fields": ```lean
/-- TLC의 `args_eq_2` -/
theorem args_eq_2 {A B C : Type} (f : A → B → C) {x₁ y₁ : A} {x₂ y₂ : B} :
    x₁ = y₁ → x₂ = y₂ → f x₁ x₂ = f y₁ y₂ := by
  intro E₁ E₂; rw [E₁, E₂]

/-- `fequals_fields`: 필드 목록의 등식을 원소별 등식으로 나눕니다. -/
partial def fequalsFields : TacticM Unit := withMainContext do
  let some (_, l, r) := (← instantiateMVars (← getMainTarget)).consumeMData.eq?
    | throwError "fequals_fields"
  let l ← whnfR l
  let r ← whnfR r
  if l.isAppOfArity ``List.nil 1 && r.isAppOfArity ``List.nil 1 then
    evalTactic (← `(tactic| rfl))
  else if l.isAppOfArity ``List.cons 3 && r.isAppOfArity ``List.cons 3 then
    let g ← getMainGoal
    let [g₁, g₂] ← g.apply (← mkConstWithFreshMVarLevels ``args_eq_2)
      | throwError "fequals_fields"
    setGoals [g₁]
    evalTactic (← `(tactic| try congr 1))
    let gs₁ ← getUnsolvedGoals
    setGoals [g₂]
    fequalsFields
    setGoals (gs₁ ++ (← getUnsolvedGoals))
  else
    throwError "fequals_fields"

scoped elab "fequals_fields" : tactic => fequalsFields
```,
  "xsimpl_hook_hrecord": ```lean
/-- `xsimpl_hook_hrecord p`: 왼쪽에서 `hrecord _ p`를 골라 오른쪽의 `hrecord _ p`와
    상쇄하고, 두 필드 목록이 같다는 목표를 원소별로 나눕니다. -/
def xsimplHookHrecord (p : Expr) : TacticM Unit := do
  let x ← SLF.LibSepSimpl.getXGoal
  SLF.LibSepSimpl.xsimplPickSt fun H' => do
    let H' ← instantiateMVars H'
    if H'.isAppOfArity ``hrecord 2 then withReducible (isDefEq (H'.getArg! 1) p)
    else return false
  match ← x.c.applyGen (← getMainGoal) ``SLF.LibSepSimpl.xsimpl_lr_cancel_eq with
  | e :: rest =>
    setGoals [e]
    evalTactic (← `(tactic| ((try congr 1) <;> first | rfl | (try fequals_fields))))
    setGoals ((← getGoals) ++ rest)
  | [] => setGoals []

elab_rules : tactic
  | `(tactic| xsimpl_hook) => do
    let x ← SLF.LibSepSimpl.getXGoal
    let some (.hstar, #[H, _]) ← x.c.view x.hrt | throwError "xsimpl_hook"
    let H ← instantiateMVars H
    unless H.isAppOfArity ``hrecord 2 do throwError "xsimpl_hook"
    xsimplHookHrecord (H.getArg! 1)
```,
  // 데모 프로그램
  "데모 프로그램 1": ```lean
namespace DemoPrograms
```,
  // incr의 정의와 검증
  "incr의 정의와 검증 1": [
`<{ … }>` 안의 #raw("`p")는 변수 `("p" : Var)`를 나타냅니다. Lean의 이름 리터럴 문법을 빌린 것으로, 이 장의 항 문법이 정의합니다.
],
  "incr": ```lean
def incr : Val :=
  <{ fun `p =>
     let `n = ! `p in
     let `m = `n + 1 in
     `p := `m }>
```,
  "triple_incr": ```lean
theorem triple_incr (p : Loc) (n : Int) :
    Triple (incr p)
      (p ~~> n)
      (fun _ => (p ~~> (n + 1))) := by
  xwp; xapp; xapp; xapp; xsimpl
```,
  "incr의 정의와 검증 2": ```lean
attribute [triple] triple_incr
```,
  "incr의 정의와 검증 3": [
`LibSepVar`의 이름공간 `DefinitionsForVariables`를 열어 얻은, 따옴표 없는 변수 이름을 사용하는 다른 정의. 열린 이름이 이 장의 다른 이름과 부딪히지 않도록 이름공간 `Def_incr` 안에서만 엽니다.
],
  "incr'": ```lean
namespace Def_incr
open SLF.LibSepVar.DefinitionsForVariables

def incr' : Val :=
  <{ fun p =>
       let n = ! p in
       let m = n + 1 in
       p := m }>

end Def_incr
export Def_incr (incr')

theorem triple_incr' (p : Loc) (n : Int) :
    Triple (incr' p)
      (p ~~> n)
      (fun _ => (p ~~> (n + 1))) := by
  xwp; xapp; xapp; xapp; xsimpl
```,
  // 감소 함수
  "decr": ```lean
def decr : Val :=
  <{ fun `p =>
       let `n = ! `p in
       let `m = `n - 1 in
       `p := `m }>

namespace Def_decr
open SLF.LibSepVar.DefinitionsForVariables

def decr : Val :=
  <{ fun p =>
       let n = !p in
       let m = n - 1 in
       p := m }>

end Def_decr

-- Coq의 `Module Export`는 앞의 `decr`를 가리지만, Lean에서는 두 이름이 겹치므로
-- `Def_decr.decr`라고 씁니다.
theorem triple_decr (p : Loc) (n : Int) :
    Triple (Trm.app Def_decr.decr p)
      (p ~~> n)
      (fun _ => p ~~> (n - 1)) := by
  xwp; xapp; xapp; xapp; xsimpl

attribute [triple] triple_decr
```,
  // mysucc의 정의와 검증
  "mysucc": ```lean
namespace Def_mysucc
open SLF.LibSepVar.DefinitionsForVariables

def mysucc : Val :=
  <{ fun n =>
       let r = ref n in
       incr r;
       let x = !r in
       free r;
       x }>

end Def_mysucc
export Def_mysucc (mysucc)

theorem triple_mysucc (n : Int) :
    Triple (Trm.app mysucc n)
      \[]
      (fun v => \[v = ↑(n + 1)]) := by
  xwp; xapp; intro r; xapp; xapp; xapp; xval; xsimpl; rfl
```,
  // myrec의 정의와 검증
  "myfield": ```lean
def myfield : Field := 0

namespace Def_myrec
open SLF.LibSepVar.DefinitionsForVariables

-- 레코드 연산은 공리이므로 계산할 수 없는 정의가 됩니다.
noncomputable def myrec : Val :=
  <{ fun p n1 n2 =>
       let n = (p`.myfield) in
       let m1 = n + n1 in
       let m2 = m1 + n2 in
       p`.myfield := m2 }>

theorem triple_myrec (p : Loc) (n n₁ n₂ : Int) :
    Triple (myrec p n₁ n₂)
      (p ~~~> `{ myfield := n})
      (fun _ => p ~~~> `{ myfield := (n + n₁ + n₂) }) := by
  xwp; xapp; xapp; xapp; xapp; xsimpl

end Def_myrec
export Def_myrec (myrec triple_myrec)
```,
  // myfun의 정의와 검증
  "myfun": ```lean
namespace Def_myfun
open SLF.LibSepVar.DefinitionsForVariables

def myfun : Val :=
  <{ fun p =>
       let f = (fun_ u => incr p) in
       f();
       f() }>

end Def_myfun
export Def_myfun (myfun)

theorem triple_myfun (p : Loc) (n : Int) :
    Triple (myfun p)
      (p ~~> n)
      (fun _ => p ~~> (n + 2)) := by
  xwp
  xfun (fun (f : Val) => ∀ (m : Int),
    Triple (Trm.app f (Trm.val Val.unit))
      (p ~~> m)
      (fun _ => p ~~> (m + 1))) <;> intro f Hf
  · intro m; apply Hf; clear Hf; xapp; xsimpl
  xapp; xapp
  rw [show n + 1 + 1 = n + 2 by math]; xsimpl
```,
  // 인자가 여러 개인 함수의 데모
  "project_32": ```lean
def project32 : Val :=
  <{ fun `a `b `c => `b }>

theorem triple_project_32 (a b c : Int) :
    Triple (project32 a b c)
      \[]
      (fun r => \[r = b]) := by
  xwp; xval; xsimpl; rfl

def project32Rec : Val :=
  <{ fix `f `a `b `c => if false then `f `b end }>

theorem triple_project_32_rec (a b c : Int) :
    Triple (project32Rec a b c)
      \[]
      (fun _ => \[]) := by
  xwp; xif <;> try (intro h; contradiction)
  intro _; xval; xsimpl

end DemoPrograms

end SLF.LibSepReference
```,
  // 이 장보다 나중에 이 판에 들어온 장으로 가는 링크
  "링크 slf-WPgen": body => link(<slf-WPgen>, body),
  "링크 slf-Affine": body => link(<slf-Affine>, body),
  "링크 slf-Arrays": body => link(<slf-Arrays>, body),
)

#libsepreference(..side(ids, parts, tokens: tokens))

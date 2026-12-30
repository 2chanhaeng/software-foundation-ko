// Triples: 구조 추론 규칙: 이 판의 몫. 본문은 /common/slf/triples.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/slf/triples.typ": triples
#show: chapter

#let ids = (
  "Triples": <slf-Triples>,
  "첫 번째 훑어보기": <slf-Triples--1>,
  "프로그래밍 언어 구문의 형식화": <slf-Triples--1-1>,
  "값과 항": <slf-Triples--1-1-1>,
  "상태": <slf-Triples--1-1-2>,
  "치환": <slf-Triples--1-1-3>,
  "암묵적 타입과 강제 변환": <slf-Triples--1-1-4>,
  "LibSepReference에서 정의 불러오기": <slf-Triples--1-1-5>,
  "프로그래밍 언어 의미론의 형식화": <slf-Triples--1-2>,
  "표준 큰 걸음 의미론": <slf-Triples--1-2-1>,
  "옴니 큰 걸음 의미론": <slf-Triples--1-2-2>,
  "삼중쌍의 정의": <slf-Triples--1-3>,
  "구조 규칙": <slf-Triples--1-4>,
  "유도된 구조 규칙": <slf-Triples--1-5>,
  "더 자세히": <slf-Triples--2>,
  "귀결 규칙의 증명": <slf-Triples--2-1>,
  "프레임 규칙의 증명": <slf-Triples--2-2>,
  "추출 규칙의 증명": <slf-Triples--2-3>,
  "힙에 이름을 붙이는 규칙": <slf-Triples--2-4>,
  "선택 학습 자료": <slf-Triples--3>,
  "존재 양화에 대한 또 다른 구조 규칙": <slf-Triples--3-1>,
  "작은 걸음 의미론": <slf-Triples--3-2>,
  "작은 걸음과 옴니 큰 걸음의 동치": <slf-Triples--3-3>,
  "작은 걸음 기반 삼중쌍": <slf-Triples--3-4>,
  "준결정적 의미론을 위한 분리 논리 삼중쌍": <slf-Triples--3-5>,
  "역사적 배경": <slf-Triples--3-6>,
  "Hprop": <slf-Hprop>,
  "Himpl": <slf-Himpl>,
)

#let tokens = (
  "LibSepReference.v": (body: [`LibSepReference.lean`], batchim: true),
  "LibSepReference": (body: [`SLF.LibSepReference`], batchim: false),
  "Hprop.v": (body: [`Hprop.lean`], batchim: true),
  "Himpl.v": (body: [`Himpl.lean`], batchim: true),
  "LibSepFmap.v": (body: [`LibSepFmap.lean`], batchim: true),
  "fmap": (body: [`Fmap`], batchim: true),
  "hprop": (body: [`HProp`], batchim: true),
  "val": (body: [`Val`], batchim: true, rieul: true),
  "loc": (body: [`Loc`], batchim: true),
  "val→heap→Prop": (body: [`Val → Heap → Prop`], batchim: true),
  "\\∃": (body: [`\exists`], batchim: false),
  "(\\∃": (body: [`(\exists`], batchim: false),
  "⇒": (body: [`=>`], batchim: false),
  "val_int": (body: [`Val.int`], batchim: false),
  "(val_int": (body: [`(Val.int`], batchim: false),
  "val_fun": (body: [`Val.fun`], batchim: true),
  "(val_fun": (body: [`(Val.fun`], batchim: true),
  "val_fix": (body: [`Val.fix`], batchim: false),
  "(val_fix": (body: [`(Val.fix`], batchim: false),
  "val_loc": (body: [`Val.loc`], batchim: true),
  "(val_loc": (body: [`(Val.loc`], batchim: true),
  "val_bool": (body: [`Val.bool`], batchim: true, rieul: true),
  "(val_bool": (body: [`(Val.bool`], batchim: true, rieul: true),
  "trm_val": (body: [`Trm.val`], batchim: true, rieul: true),
  "(trm_val": (body: [`(Trm.val`], batchim: true, rieul: true),
  "trm_fun": (body: [`Trm.fun`], batchim: true),
  "(trm_fun": (body: [`(Trm.fun`], batchim: true),
  "trm_fix": (body: [`Trm.fix`], batchim: false),
  "trm_app": (body: [`Trm.app`], batchim: true),
  "(trm_app": (body: [`(Trm.app`], batchim: true),
  "trm_seq": (body: [`Trm.seq`], batchim: false),
  "trm_let": (body: [`Trm.let`], batchim: true),
  "(trm_let": (body: [`(Trm.let`], batchim: true),
  "trm_if": (body: [`Trm.if`], batchim: false),
  "(trm_if": (body: [`(Trm.if`], batchim: false),
  "val_ref": (body: [`Prim.ref`], batchim: false),
  "val_get": (body: [`Prim.get`], batchim: true),
  "val_set": (body: [`Prim.set`], batchim: true),
  "val_free": (body: [`Prim.free`], batchim: false),
  "(val_add": (body: [`(Prim.add`], batchim: false),
  "val_rand": (body: [`Prim.rand`], batchim: false),
  "n₁ / n₂": (body: [`Int.tdiv n₁ n₂`], batchim: false),
  "0 ≤ n₁ < n": (body: [`0 ≤ n₁ ∧ n₁ < n`], batchim: true),
  "∀ n₁, (0 ≤ n₁ < n) → (Q n₁ s)": (body: [`∀ n₁, 0 ≤ n₁ ∧ n₁ < n → Q n₁ s`], batchim: false),
  "big": (body: [`Big`], batchim: true),
  "eval": (body: [`Eval`], batchim: true, rieul: true),
  "eval_rand": (body: [`Eval.rand`], batchim: false),
  "eval_ref": (body: [`Eval.ref`], batchim: false),
  "eval_let": (body: [`Eval.let`], batchim: true),
  "triple": (body: [`Triple`], batchim: true, rieul: true),
  "Inductive": (body: [`inductive`], batchim: false),
  "CoInductive": (body: [`coinductive`], batchim: false),
  "triple H t Q": (body: [`Triple t H Q`], batchim: false),
  "triple (H \\* H') t (Q \\*+ H')": (body: [`Triple t (H \* H') (Q \*+ H')`], batchim: true),
  "(= h)": (body: [`(· = h)`], batchim: false),
  "hoare_named_heap": (body: [`triple_named_heap`], batchim: true),
  "step": (body: [`Step`], batchim: true),
  "steps": (body: [`Steps`], batchim: false),
  "trm_is_val": (body: [`TrmIsVal`], batchim: true, rieul: true),
  "notstuck": (body: [`NotStuck`], batchim: true),
  "terminates": (body: [`Terminates`], batchim: false),
  "safe": (body: [`Safe`], batchim: false),
  "correct": (body: [`Correct`], batchim: false),
  "seval": (body: [`SEval`], batchim: true, rieul: true),
  "Q s v": (body: [`Q v s`], batchim: false),
  "striple": (body: [`STriple`], batchim: true, rieul: true),
  "beval": (body: [`BEval`], batchim: true, rieul: true),
  "hoare": (body: [`Hoare`], batchim: false),
  "btriple": (body: [`BTriple`], batchim: true, rieul: true),
  "∀ (H':hprop), hoare (H \\* H') t (Q \\*+ H')": (body: [`∀ (H' : HProp), Hoare t (H \* H') (Q \*+ H')`], batchim: true),
)

#let parts = (
  // Triples
  "Triples 1": none,
  "Triples 2": [
그 결과 이제는 `exact`나 `rcases` 같은 택틱이 `hstar`, `hpure` 등의 정의를 들여다보지 못합니다(정의를 명시적으로 펼치는 `unfold hstar`는 여전히 쓸 수 있지만, 이 장의 증명은 그렇게 하지 않습니다). 추론하려면 그 대신 `hstar_intro`와 `hstar_inv` 같은 도입 보조정리와 제거 보조정리를 사용해야 합니다. 이 보조정리들은 추상화를 강제하여, 증명이 분리 논리를 구성하는 데 쓰인 정의를 구체적으로 어떻게 골랐는지에 의존하지 않도록 보장합니다. 예를 들어 `\[P]`가 내부적으로 `fun h => h = Fmap.empty ∧ P`로 구현되었는지, 아니면 `\exists (_ : P), \[]`로 구현되었는지에 의존해서는 안 됩니다.
],
  "Triples 3": ```lean
-- 이 장의 이름은 모두 네임스페이스 `SLF.Triples`에 둡니다. Coq의
-- `Require Export LibSepReference`처럼 라이브러리를 엽니다. `SLF.Basic`은
-- Coq의 `Require Basic`처럼 가져오기만 하고 열지는 않습니다.
namespace SLF.Triples

open SLF.TLC SLF.LibSepFmap SLF.LibSepVar SLF.LibSepReference
open scoped SLF.LibSepSimpl
```,
  // 첫 번째 훑어보기
  "첫 번째 훑어보기 1": [
Coq판의 이 장은 증명을 간결하게 쓰기 위해 TLC 택틱 몇 가지를 추가로 활용합니다. Lean판은 그 대신 Lean의 기본 택틱을 씁니다. 보조정리나 가설을 일부 인자와 함께 적용할 때는 `apply`나 `exact`에 밑줄 기호를 적절한 개수만큼 넣어 씁니다. 예를 들어 `exact L _ _ x _ y`는 보조정리 `L`을 인자 `x`와 `y`로 특수화하고, 나머지 인자는 Lean이 추론하게 합니다. 생성자의 인자처럼 결론에서 정해지는 인자는 중괄호 `{…}`로 암묵적으로 선언해 두었으므로 아예 적지 않습니다.
],
  "첫 번째 훑어보기 2": [
마찬가지로 `have`, `obtain`, `specialize` 택틱을 써서 보조정리나 기존 가설을 인스턴스화할 수 있습니다.
],
  "첫 번째 훑어보기 3": [
- `have H := L _ x _ y`는 `H`라는 이름의 가설을 도입하는데, 그 진술은 보조정리 `L`을 인자 `x`와 `y`로 특수화한 것입니다. 뒤쪽 인자를 생략하면 그 인자들은 `H`의 진술에 `∀`로 남습니다.
- `obtain ⟨x, H₁, H₂⟩ := L _ x _ y`는 `have`와 비슷하지만, 결론이 존재 양화나 논리곱일 때 그 결과를 곧바로 분해하여 이름을 붙입니다.
- `specialize H x y`는 기존 가설 `H`를 그 자리에서 특수화합니다.
],
  // 프로그래밍 언어 구문의 형식화
  "프로그래밍 언어 구문의 형식화 1": [
이제부터 프로그래밍 언어 구문의 형식화를 소개합니다. 이 내용은 `SLF.LibSepReference` 파일 내용의 상당 부분에 해당합니다. 이 파일의 뒷부분에서는 `SLF.LibSepReference`의 정의를 참조하려 하는데, 그래야 분리 논리 연산자의 구성 전체를 복사해 붙여 넣지 않아도 되기 때문입니다. 이 연산자들은 `Heap` 타입에 의존하고, 따라서 프로그램 값에 대응하는 `Val` 타입에도 의존합니다. 그래서 아래에 제시하는 구문 정의는 네임스페이스 `Syntax` 안에 감싸 둡니다. 이 네임스페이스 안에서는 여기서 정의하는 이름이 `open`으로 연 라이브러리의 같은 이름보다 우선합니다.
],
  "프로그래밍 언어 구문의 형식화 2": ```lean
-- 네임스페이스 `Syntax` 안에서는 `Val`, `Trm`, `Heap`, `subst`가 아래에서
-- 정의하는 것을 가리킵니다. 현재 네임스페이스의 이름이 `open`으로 연
-- 라이브러리의 같은 이름보다 우선합니다.
namespace Syntax
```,
  // 값과 항
  "값과 항 1": [
간결함을 위해 기본 연산은 몇 개만 포함합니다. 가변 상태를 다루는 `Val.ref`, `Val.get`, `Val.set`, `Val.free`, 간단한 산술 연산을 보여 주는 `Val.add`, 부분 연산을 보여 주는 `Val.div`, 그리고 비결정성을 보여 주는 `Val.rand`입니다.
],
  "val": ```lean
mutual

inductive Val : Type where
  | unit : Val
  | bool : Bool → Val
  | int : Int → Val
  | loc : Loc → Val
  | «fun» : Var → Trm → Val
  | fix : Var → Var → Trm → Val
  | ref : Val
  | get : Val
  | set : Val
  | free : Val
  | add : Val
  | div : Val
  | rand : Val
```,
  "값과 항 2": ```lean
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
```,
  // 상태
  "heap": ```lean
abbrev Heap : Type := Fmap Loc Val
```,
  "Inhab_val": ```lean
instance inhabVal : Inhabited Val := ⟨Val.unit⟩
```,
  // 치환
  "subst": ```lean
-- Coq의 지역 정의 `aux`는 풀어서 씁니다. 그래야 Lean이 구조적 재귀임을
-- 알아봅니다.
def subst (y : Var) (w : Val) (t : Trm) : Trm :=
  let if_y_eq (x : Var) (t₁ t₂ : Trm) := if var_eq x y then t₁ else t₂
  match t with
  | Trm.val v => Trm.val v
  | Trm.var x => if_y_eq x (Trm.val w) t
  | Trm.fun x t₁ => Trm.fun x (if_y_eq x t₁ (subst y w t₁))
  | Trm.fix f x t₁ => Trm.fix f x (if_y_eq f t₁ (if_y_eq x t₁ (subst y w t₁)))
  | Trm.app t₁ t₂ => Trm.app (subst y w t₁) (subst y w t₂)
  | Trm.seq t₁ t₂ => Trm.seq (subst y w t₁) (subst y w t₂)
  | Trm.let x t₁ t₂ => Trm.let x (subst y w t₁) (if_y_eq x t₂ (subst y w t₂))
  | Trm.if t₀ t₁ t₂ => Trm.if (subst y w t₀) (subst y w t₁) (subst y w t₂)
```,
  "치환 1": [
==== 강제 변환 <slf-Triples--1-1-4>
],
  "치환 2": [
아래 평가 규칙을 읽기 쉽게 하려고 Lean의 _강제 변환(coercion)_을 활용합니다. Lean에는 Coq의 _암묵적 타입(implicit types)_에 해당하는 기능이 없으므로, 이 장의 바인더는 모두 타입을 적습니다.
],
  "치환 3": none,
  "치환 4": none,
  "치환 5": ```lean
instance : Coe Loc Val := ⟨Val.loc⟩
instance : Coe Bool Val := ⟨Val.bool⟩
instance : Coe Int Val := ⟨Val.int⟩
```,
  "치환 6": ```lean
instance : Coe Val Trm := ⟨Trm.val⟩
```,
  "치환 7": [
생성자 `Trm.app`은 `CoeFun` 인스턴스로 선언합니다. 이 작은 마법 덕분에 `Trm.app t₁ t₂`를 줄여서 `t₁ t₂`라고 쓸 수 있습니다. `Trm.app`을 `Trm` 타입에 대한 `CoeFun` 인스턴스로 지정한다는 것은, `Trm` 타입의 항 `t₁`이 함수처럼 인자에 적용되면 `t₁`을 `Trm.app t₁`로 해석해야 한다는 뜻입니다.
],
  "치환 8": ```lean
instance : CoeFun Trm (fun _ => Trm → Trm) := ⟨Trm.app⟩
```,
  "치환 9": [
`Trm.app`에 대한 `CoeFun` 강제 변환은 반복해서 적용될 수 있습니다. Lean은 식 `t₁ t₂ t₃`를 `(t₁ t₂) t₃`로 파싱합니다. 첫 번째 적용 `t₁ t₂`는 `Trm.app t₁ t₂`로 해석됩니다. 그 자체로 `Trm` 타입을 갖는 이 식이 `t₃`에 적용됩니다. 따라서 `t₁ t₂ t₃`는 `Trm.app (Trm.app t₁ t₂) t₃`로 해석됩니다.
],
  // LibSepReference에서 정의 불러오기
  "LibSepReference에서 정의 불러오기 1": [
구체적으로는 네임스페이스 `Syntax`를 닫습니다. 그러면 `Val`, `Trm`, `Heap`, `subst` 같은 이름은 다시 `SLF.LibSepReference`의 정의를 가리킵니다.
],
  "LibSepReference에서 정의 불러오기 2": ```lean
end Syntax

-- 이제 `Val`, `Trm`, `Heap`, `subst`는 다시 `SLF.LibSepReference`의 정의를
-- 가리킵니다. Lean에는 Coq의 `Implicit Types`가 없으므로, 아래의 바인더는
-- 모두 타입을 적습니다.
```,
  // 프로그래밍 언어 의미론의 형식화
  // 표준 큰 걸음 의미론
  "big": ```lean
-- 규칙의 이름은 생성자 이름이 됩니다. Coq의 `big_val`은 `Big.val`,
-- `big_app_fun`은 `Big.appFun`입니다. 결론에서 정해지는 인자는 암묵적입니다.
inductive Big : Heap → Trm → Heap → Val → Prop where
```,
  "표준 큰 걸음 의미론 1": ```lean
  | val {s : Heap} {v : Val} :
      Big s (Trm.val v) s v
  | «fun» {s : Heap} {x : Var} {t₁ : Trm} :
      Big s (Trm.fun x t₁) s (Val.fun x t₁)
  | fix {s : Heap} {f x : Var} {t₁ : Trm} :
      Big s (Trm.fix f x t₁) s (Val.fix f x t₁)
```,
  "표준 큰 걸음 의미론 2": ```lean
  | appFun {s₁ s₂ : Heap} {v₁ v₂ : Val} {x : Var} {t₁ : Trm} {v : Val} :
      v₁ = Val.fun x t₁ →
      Big s₁ (subst x v₂ t₁) s₂ v →
      Big s₁ (Trm.app v₁ v₂) s₂ v
  | appFix {s₁ s₂ : Heap} {v₁ v₂ : Val} {f x : Var} {t₁ : Trm} {v : Val} :
      v₁ = Val.fix f x t₁ →
      Big s₁ (subst x v₂ (subst f v₁ t₁)) s₂ v →
      Big s₁ (Trm.app v₁ v₂) s₂ v
```,
  "표준 큰 걸음 의미론 3": ```lean
  | seq {s₁ s₂ s₃ : Heap} {t₁ t₂ : Trm} {v₁ v : Val} :
      Big s₁ t₁ s₂ v₁ →
      Big s₂ t₂ s₃ v →
      Big s₁ (Trm.seq t₁ t₂) s₃ v
  | «let» {s₁ s₂ s₃ : Heap} {x : Var} {t₁ t₂ : Trm} {v₁ r : Val} :
      Big s₁ t₁ s₂ v₁ →
      Big s₂ (subst x v₁ t₂) s₃ r →
      Big s₁ (Trm.let x t₁ t₂) s₃ r
```,
  "표준 큰 걸음 의미론 4": ```lean
  | «if» {s₁ s₂ : Heap} {b : Bool} {v : Val} {t₁ t₂ : Trm} :
      Big s₁ (if b then t₁ else t₂) s₂ v →
      Big s₁ (Trm.if (Val.bool b) t₁ t₂) s₂ v
```,
  "표준 큰 걸음 의미론 5": ```lean
  | add {s : Heap} {n₁ n₂ : Int} :
      Big s (Prim.add (Val.int n₁) (Val.int n₂)) s (Val.int (n₁ + n₂))
  | div {s : Heap} {n₁ n₂ : Int} :
      n₂ ≠ 0 →
      Big s (Prim.div (Val.int n₁) (Val.int n₂)) s (Val.int (Int.tdiv n₁ n₂))
  | rand {s : Heap} {n n₁ : Int} :
      0 ≤ n₁ ∧ n₁ < n →
      Big s (Prim.rand (Val.int n)) s (Val.int n₁)
```,
  "표준 큰 걸음 의미론 6": ```lean
  | ref {s : Heap} {v : Val} {p : Loc} :
      ¬ Fmap.Indom s p →
      Big s (Prim.ref v) (Fmap.update s p v) (Val.loc p)
  | get {s : Heap} {p : Loc} :
      Fmap.Indom s p →
      Big s (Prim.get (Val.loc p)) s (Fmap.read s p)
  | set {s : Heap} {p : Loc} {v : Val} :
      Fmap.Indom s p →
      Big s (Prim.set (Val.loc p) v) (Fmap.update s p v) Val.unit
  | free {s : Heap} {p : Loc} :
      Fmap.Indom s p →
      Big s (Prim.free (Val.loc p)) (Fmap.remove s p) Val.unit
```,
  // 옴니 큰 걸음 의미론
  "옴니 큰 걸음 의미론 1": none,
  "eval": ```lean
inductive Eval : Heap → Trm → (Val → Heap → Prop) → Prop where
```,
  "옴니 큰 걸음 의미론 2": ```lean
  | val {s : Heap} {v : Val} {Q : Val → Heap → Prop} :
      Q v s →
      Eval s (Trm.val v) Q
  | «fun» {s : Heap} {x : Var} {t₁ : Trm} {Q : Val → Heap → Prop} :
      Q (Val.fun x t₁) s →
      Eval s (Trm.fun x t₁) Q
  | fix {s : Heap} {f x : Var} {t₁ : Trm} {Q : Val → Heap → Prop} :
      Q (Val.fix f x t₁) s →
      Eval s (Trm.fix f x t₁) Q
```,
  "옴니 큰 걸음 의미론 3": ```lean
  | appFun {s₁ : Heap} {v₁ v₂ : Val} {x : Var} {t₁ : Trm} {Q : Val → Heap → Prop} :
      v₁ = Val.fun x t₁ →
      Eval s₁ (subst x v₂ t₁) Q →
      Eval s₁ (Trm.app v₁ v₂) Q
  | appFix {s : Heap} {v₁ v₂ : Val} {f x : Var} {t₁ : Trm} {Q : Val → Heap → Prop} :
      v₁ = Val.fix f x t₁ →
      Eval s (subst x v₂ (subst f v₁ t₁)) Q →
      Eval s (Trm.app v₁ v₂) Q
```,
  "옴니 큰 걸음 의미론 4": ```lean
  | seq {Q₁ : Val → Heap → Prop} {s : Heap} {t₁ t₂ : Trm} {Q : Val → Heap → Prop} :
      Eval s t₁ Q₁ →
      (∀ v₁ s₂, Q₁ v₁ s₂ → Eval s₂ t₂ Q) →
      Eval s (Trm.seq t₁ t₂) Q
  | «let» {Q₁ : Val → Heap → Prop} {s : Heap} {x : Var} {t₁ t₂ : Trm}
      {Q : Val → Heap → Prop} :
      Eval s t₁ Q₁ →
      (∀ v₁ s₂, Q₁ v₁ s₂ → Eval s₂ (subst x v₁ t₂) Q) →
      Eval s (Trm.let x t₁ t₂) Q
```,
  "옴니 큰 걸음 의미론 5": ```lean
  | «if» {s : Heap} {b : Bool} {t₁ t₂ : Trm} {Q : Val → Heap → Prop} :
      Eval s (if b then t₁ else t₂) Q →
      Eval s (Trm.if (Val.bool b) t₁ t₂) Q
```,
  "옴니 큰 걸음 의미론 6": ```lean
  | add {s : Heap} {n₁ n₂ : Int} {Q : Val → Heap → Prop} :
      Q (Val.int (n₁ + n₂)) s →
      Eval s (Prim.add (Val.int n₁) (Val.int n₂)) Q
  | div {s : Heap} {n₁ n₂ : Int} {Q : Val → Heap → Prop} :
      n₂ ≠ 0 →
      Q (Val.int (Int.tdiv n₁ n₂)) s →
      Eval s (Prim.div (Val.int n₁) (Val.int n₂)) Q
  | rand {s : Heap} {n : Int} {Q : Val → Heap → Prop} :
      n > 0 →
      (∀ n₁, 0 ≤ n₁ ∧ n₁ < n → Q n₁ s) →
      Eval s (Prim.rand (Val.int n)) Q
```,
  "옴니 큰 걸음 의미론 7": ```lean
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
  // 삼중쌍의 정의
  "triple": ```lean
def Triple (t : Trm) (H : HProp) (Q : Val → HProp) : Prop :=
  ∀ s, H s → Eval s t Q
```,
  // 구조 규칙
  "구조 규칙 1": ```lean
namespace StructuralRules
```,
  "triple_frame": ```lean
axiom triple_frame (t : Trm) (H : HProp) (Q : Val → HProp) (H' : HProp) :
    Triple t H Q →
    Triple t (H \* H') (Q \*+ H')
```,
  "triple_conseq": ```lean
axiom triple_conseq (t : Trm) (H' : HProp) (Q' : Val → HProp) (H : HProp) (Q : Val → HProp) :
    Triple t H' Q' →
    H ==> H' →
    Q' ===> Q →
    Triple t H Q
```,
  "triple_hpure": ```lean
axiom triple_hpure (t : Trm) (P : Prop) (H : HProp) (Q : Val → HProp) :
    (P → Triple t H Q) →
    Triple t (\[P] \* H) Q
```,
  "triple_hexists": ```lean
axiom triple_hexists (t : Trm) {A : Type} (J : A → HProp) (Q : Val → HProp) :
    (∀ x, Triple t (J x) Q) →
    Triple t (\exists x, J x) Q
```,
  // 유도된 구조 규칙
  "triple_conseq_frame": ```lean
theorem triple_conseq_frame (H₂ H₁ : HProp) (Q₁ : Val → HProp) (t : Trm) (H : HProp)
    (Q : Val → HProp) :
    Triple t H₁ Q₁ →
    H ==> H₁ \* H₂ →
    Q₁ \*+ H₂ ===> Q →
    Triple t H Q := by
```,
  "연습문제 triple_conseq_frame": body => exercise(stars: 1, name: "triple_conseq_frame", body),
  "유도된 구조 규칙 1": ```lean
  sorry
```,
  "연습문제 triple_hpure'": body => exercise(stars: 1, name: "triple_hpure'", optional: true, body),
  "triple_hpure'": ```lean
theorem triple_hpure' (t : Trm) (P : Prop) (Q : Val → HProp) :
    (P → Triple t \[] Q) →
    Triple t \[P] Q := by
  sorry
```,
  "유도된 구조 규칙 2": ```lean
end StructuralRules
```,
  // 더 자세히
  // 귀결 규칙의 증명
  "eval_conseq": ```lean
theorem eval_conseq (s : Heap) (t : Trm) (Q₁ Q₂ : Val → HProp) :
    Eval s t Q₁ →
    Q₁ ===> Q₂ →
    Eval s t Q₂ := by
  intro M W
  have W' : ∀ v h, Q₁ v h → Q₂ v h := W
  clear W
  induction M <;> solve_by_elim (maxDepth := 10) [Eval.val, Eval.fun, Eval.fix, Eval.appFun,
    Eval.appFix, Eval.seq, Eval.let, Eval.if, Eval.add, Eval.div, Eval.rand, Eval.ref, Eval.get,
    Eval.set, Eval.free]
```,
  "귀결 규칙의 증명 1": ```lean
theorem triple_conseq (t : Trm) (H' : HProp) (Q' : Val → HProp) (H : HProp) (Q : Val → HProp) :
    Triple t H' Q' →
    H ==> H' →
    Q' ===> Q →
    Triple t H Q := by
  unfold Triple
  intro M MH MQ s HF
  exact eval_conseq _ _ _ _ (M s (MH s HF)) MQ
```,
  // 프레임 규칙의 증명
  "eval_frame": ```lean
theorem eval_frame (h₁ h₂ : Heap) (t : Trm) (Q : Val → HProp) :
    Eval h₁ t Q →
    Fmap.Disjoint h₁ h₂ →
    Eval (h₁ \u h₂) t (Q \*+ (· = h₂)) := by
```,
  "프레임 규칙의 증명 1": ```lean
  intro M HD
  induction M generalizing h₂ <;>
    try solve_by_elim (maxDepth := 10) [hstar_intro, Eval.val, Eval.fun, Eval.fix, Eval.appFun,
      Eval.appFix, Eval.if, Eval.add, Eval.div, Eval.rand]
  case seq M₁ M₂ IH₁ IH₂ =>
    specialize IH₁ _ HD
    apply Eval.seq IH₁
    intro v₁ s₂ HK
    obtain ⟨h₁', h₂', K₁', K₂', KD, KU⟩ := hstar_inv _ _ _ HK
    subst K₂' KU
    exact IH₂ _ _ K₁' _ KD
  case «let» M₁ M₂ IH₁ IH₂ =>
    specialize IH₁ _ HD
    apply Eval.let IH₁
    intro v₁ s₂ HK
    obtain ⟨h₁', h₂', K₁', K₂', KD, KU⟩ := hstar_inv _ _ _ HK
    subst K₂' KU
    exact IH₂ _ _ K₁' _ KD
  case ref M =>
    -- 할당에 관한 흥미로운 경우가 바로 여기입니다.
    apply Eval.ref
    intro p Hp
    rw [Fmap.indom_union_eq, not_or] at Hp
    obtain ⟨Hp₁, Hp₂⟩ := Hp
    rw [Fmap.update_union_not_r _ _ _ _ Hp₂]
    apply hstar_intro
    · exact M _ Hp₁
    · rfl
    · exact Fmap.disjoint_update_not_r _ _ _ _ HD Hp₂
  case get D K =>
    apply Eval.get
    · rw [Fmap.indom_union_eq]; exact Or.inl D
    · rw [Fmap.read_union_l _ _ _ D]; exact hstar_intro _ _ _ _ K rfl HD
  case set D K =>
    apply Eval.set
    · rw [Fmap.indom_union_eq]; exact Or.inl D
    · rw [Fmap.update_union_l _ _ _ _ D]
      apply hstar_intro
      · exact K
      · rfl
      · exact Fmap.disjoint_update_l _ _ _ _ HD D
  case free D K =>
    apply Eval.free
    · rw [Fmap.indom_union_eq]; exact Or.inl D
    · rw [Fmap.remove_disjoint_union_l _ _ _ D HD]
      apply hstar_intro
      · exact K
      · rfl
      · exact Fmap.disjoint_remove_l _ _ _ HD
```,
  "프레임 규칙의 증명 2": ```lean
theorem triple_frame (t : Trm) (H : HProp) (Q : Val → HProp) (H' : HProp) :
    Triple t H Q →
    Triple t (H \* H') (Q \*+ H') := by
  intro M h HF
  obtain ⟨h₁, h₂, M₁, M₂, MD, MU⟩ := hstar_inv _ _ _ HF
  subst MU
  specialize M _ M₁
  apply eval_conseq
  · exact eval_frame _ _ _ _ M MD
  · xsimpl
    rintro h' rfl
    exact M₂
```,
  // 추출 규칙의 증명
  "추출 규칙의 증명 1": ```lean
theorem triple_hpure (t : Trm) (P : Prop) (H : HProp) (Q : Val → HProp) :
    (P → Triple t H Q) →
    Triple t (\[P] \* H) Q := by
  intro M h HF
  obtain ⟨h₁, h₂, M₁, M₂, D, U⟩ := hstar_inv _ _ _ HF
  replace M₁ := hpure_inv_hempty _ _ M₁
  obtain ⟨M₁, HP⟩ := M₁
  have E := hempty_inv _ HP
  subst E U
  rw [Fmap.union_empty_l]
  exact M M₁ _ M₂
```,
  "연습문제 triple_hexists": body => exercise(stars: 1, name: "triple_hexists", body),
  "추출 규칙의 증명 2": ```lean
theorem triple_hexists (t : Trm) {A : Type} (J : A → HProp) (Q : Val → HProp) :
    (∀ (x : A), Triple t (J x) Q) →
    Triple t (hexists J) Q := by
  sorry
```,
  // 힙에 이름을 붙이는 규칙
  "연습문제 triple_named_heap": body => exercise(stars: 1, name: "triple_named_heap", optional: true, body),
  "triple_named_heap": ```lean
theorem triple_named_heap (t : Trm) (H : HProp) (Q : Val → HProp) :
    (∀ h, H h → Triple t (· = h) Q) →
    Triple t H Q := by
  sorry
```,
  // 선택 학습 자료
  // 존재 양화에 대한 또 다른 구조 규칙
  "존재 양화에 대한 또 다른 구조 규칙 1": ```lean
namespace AlternativeExistentialRule
```,
  "연습문제 triple_hexists2": body => exercise(stars: 2, name: "triple_hexists2", body),
  "triple_hexists2": ```lean
theorem triple_hexists2 {A : Type} (Hof : A → HProp) (Qof : A → Val → HProp) (t : Trm) :
    (∀ x, Triple t (Hof x) (Qof x)) →
    Triple t (\exists x, Hof x) (fun v => \exists x, Qof x v) := by
  sorry
```,
  "연습문제 triple_hexists_of_triple_hexists2": body => exercise(stars: 2, name: "triple_hexists_of_triple_hexists2", body),
  "triple_hexists_of_triple_hexists2": ```lean
theorem triple_hexists_of_triple_hexists2 (t : Trm) {A : Type} (Hof : A → HProp)
    (Q : Val → HProp) :
    (∀ x, Triple t (Hof x) Q) →
    Triple t (\exists x, Hof x) Q := by
  sorry
```,
  "존재 양화에 대한 또 다른 구조 규칙 2": ```lean
end AlternativeExistentialRule
```,
  // 작은 걸음 의미론
  "step": ```lean
inductive Step : Heap → Trm → Heap → Trm → Prop where

  -- 문맥 규칙
  | seqCtx {s₁ s₂ : Heap} {t₁ t₁' t₂ : Trm} :
      Step s₁ t₁ s₂ t₁' →
      Step s₁ (Trm.seq t₁ t₂) s₂ (Trm.seq t₁' t₂)
  | letCtx {s₁ s₂ : Heap} {x : Var} {t₁ t₁' t₂ : Trm} :
      Step s₁ t₁ s₂ t₁' →
      Step s₁ (Trm.let x t₁ t₂) s₂ (Trm.let x t₁' t₂)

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

  -- 기본 연산
  | add {s : Heap} {n₁ n₂ : Int} :
      Step s (Prim.add (Val.int n₁) (Val.int n₂)) s (Val.int (n₁ + n₂))
  | div {s : Heap} {n₁ n₂ : Int} :
      n₂ ≠ 0 →
      Step s (Prim.div (Val.int n₁) (Val.int n₂)) s (Int.tdiv n₁ n₂)
  | rand {s : Heap} {n n₁ : Int} :
      0 ≤ n₁ ∧ n₁ < n →
      Step s (Prim.rand (Val.int n)) s (Val.int n₁)
  | ref {s : Heap} {v : Val} {p : Loc} :
      ¬ Fmap.Indom s p →
      Step s (Prim.ref v) (Fmap.update s p v) (Val.loc p)
  | get {s : Heap} {p : Loc} :
      Fmap.Indom s p →
      Step s (Prim.get (Val.loc p)) s (Fmap.read s p : Val)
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
  intro M; apply Steps.step M; apply Steps.refl

theorem steps_trans (s₁ s₂ s₃ : Heap) (t₁ t₂ t₃ : Trm) :
    Steps s₁ t₁ s₂ t₂ →
    Steps s₂ t₂ s₃ t₃ →
    Steps s₁ t₁ s₃ t₃ := by
  intro M₁
  induction M₁ <;> intro M₂
  · exact M₂
  · solve_by_elim [Steps.step]
```,
  "trm_is_val": ```lean
def TrmIsVal (t : Trm) : Prop :=
  match t with
  | Trm.val _ => True
  | _ => False
```,
  "reducible": ```lean
def Reducible (s : Heap) (t : Trm) : Prop :=
  ∃ s' t', Step s t s' t'
```,
  "reducible_val_inv": ```lean
theorem reducible_val_inv (s : Heap) (v : Val) :
    ¬ Reducible s v := by
  rintro ⟨s', t', M⟩
  cases M
```,
  "notstuck": ```lean
def NotStuck (s : Heap) (t : Trm) : Prop :=
  TrmIsVal t ∨ Reducible s t
```,
  // 작은 걸음과 옴니 큰 걸음의 동치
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
  "작은 걸음과 옴니 큰 걸음의 동치 1": code-role("display")[```lean
Triple t H Q →
∀ s, H s → Terminates s t ∧ Safe s t ∧ Correct s t Q
```],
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
  "연습문제 seval_val_inv": body => exercise(stars: 2, name: "seval_val_inv", optional: true, body),
  "seval_val_inv": ```lean
theorem seval_val_inv (s : Heap) (v : Val) (Q : Val → HProp) :
    SEval s v Q →
    Q v s := by
  sorry
```,
  "연습문제 seval_terminates": body => exercise(stars: 2, name: "seval_terminates", body),
  "seval_terminates": ```lean
theorem seval_terminates (s : Heap) (t : Trm) (Q : Val → HProp) :
    SEval s t Q →
    Terminates s t := by
  sorry
```,
  "연습문제 seval_safe": body => exercise(stars: 3, name: "seval_safe", body),
  "seval_safe": ```lean
theorem seval_safe (s : Heap) (t : Trm) (Q : Val → HProp) :
    SEval s t Q →
    Safe s t := by
  sorry
```,
  "연습문제 seval_correct": body => exercise(stars: 3, name: "seval_correct", body),
  "seval_correct": ```lean
theorem seval_correct (s : Heap) (t : Trm) (Q : Val → HProp) :
    SEval s t Q →
    Correct s t Q := by
  sorry
```,
  "seval_sound": ```lean
theorem seval_sound (s : Heap) (t : Trm) (Q : Val → HProp) :
    SEval s t Q →
    Terminates s t ∧ Safe s t ∧ Correct s t Q := by
  intro M
  refine ⟨?_, ?_, ?_⟩
  · exact seval_terminates _ _ _ M
  · exact seval_safe _ _ _ M
  · exact seval_correct _ _ _ M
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
    apply SEval.val
    exact M

theorem seval_fix (s : Heap) (f x : Var) (t₁ : Trm) (Q : Val → HProp) :
    Q (Val.fix f x t₁) s →
    SEval s (Trm.fix f x t₁) Q := by
  intro M
  apply SEval.step
  · exact ⟨_, _, Step.fix⟩
  · intro s' t' R
    cases R
    apply SEval.val
    exact M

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
    | appFun E => cases E; exact M
    | appFix E => cases E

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
    | appFun E => cases E
    | appFix E => cases E; exact M
```,
  "연습문제 seval_seq": body => exercise(stars: 5, name: "seval_seq", body),
  "seval_seq": ```lean
theorem seval_seq (s : Heap) (t₁ t₂ : Trm) (Q₁ Q : Val → HProp) :
    SEval s t₁ Q₁ →
    (∀ s₁ v₁, Q₁ v₁ s₁ → SEval s₁ t₂ Q) →
    SEval s (Trm.seq t₁ t₂) Q := by
  sorry
```,
  "연습문제 seval_let": body => exercise(stars: 5, name: "seval_let", optional: true, body),
  "seval_let": ```lean
theorem seval_let (s : Heap) (x : Var) (t₁ t₂ : Trm) (Q₁ Q : Val → HProp) :
    SEval s t₁ Q₁ →
    (∀ s₁ v₁, Q₁ v₁ s₁ → SEval s₁ (subst x v₁ t₂) Q) →
    SEval s (Trm.let x t₁ t₂) Q := by
  sorry
```,
  "seval_if": ```lean
theorem seval_if (s : Heap) (b : Bool) (t₁ t₂ : Trm) (Q : Val → HProp) :
    SEval s (if b then t₁ else t₂) Q →
    SEval s (Trm.if b t₁ t₂) Q := by
  intro M
  apply SEval.step
  · exact ⟨_, _, Step.if⟩
  · intro s' t' R
    cases R
    exact M
```,
  "seval_of_eval": ```lean
theorem seval_of_eval (s : Heap) (t : Trm) (Q : Val → HProp) :
    Eval s t Q →
    SEval s t Q := by
  intro M
  induction M with
  | val K => exact SEval.val K
  | «fun» K => exact seval_fun _ _ _ _ K
  | fix K => exact seval_fix _ _ _ _ _ K
  | appFun E _ IH => exact seval_app_fun _ _ _ _ _ _ E IH
  | appFix E _ IH => exact seval_app_fix _ _ _ _ _ _ _ E IH
  | seq _ _ IH₁ IH₂ => exact seval_seq _ _ _ _ _ IH₁ (fun s₁ v₁ K => IH₂ v₁ s₁ K)
  | «let» _ _ IH₁ IH₂ => exact seval_let _ _ _ _ _ _ IH₁ (fun s₁ v₁ K => IH₂ v₁ s₁ K)
  | «if» _ IH => exact seval_if _ _ _ _ _ IH
  | add K =>
    apply SEval.step
    · exact ⟨_, _, Step.add⟩
    · intro s' t' R
      cases R
      exact SEval.val K
  | div N K =>
    apply SEval.step
    · exact ⟨_, _, Step.div N⟩
    · intro s' t' R
      cases R
      exact SEval.val K
  | rand N K =>
    apply SEval.step
    · exact ⟨_, _, Step.rand (n₁ := 0) (by math)⟩
    · intro s' t' R
      cases R <;> try contradiction
      case rand B => exact SEval.val (K _ B)
  | @ref s v _ K =>
    apply SEval.step
    · obtain ⟨p, D, _⟩ := Fmap.exists_fresh null s
      exact ⟨_, _, Step.ref (v := v) D⟩
    · intro s' t' R
      cases R <;> try contradiction
      case ref D' => exact SEval.val (K _ D')
  | get D K =>
    apply SEval.step
    · exact ⟨_, _, Step.get D⟩
    · intro s' t' R
      cases R <;> try contradiction
      exact SEval.val K
  | set D K =>
    apply SEval.step
    · exact ⟨_, _, Step.set D⟩
    · intro s' t' R
      cases R <;> try contradiction
      exact SEval.val K
  | free D K =>
    apply SEval.step
    · exact ⟨_, _, Step.free D⟩
    · intro s' t' R
      cases R <;> try contradiction
      exact SEval.val K
```,
  "soundness_small_step": ```lean
theorem soundness_small_step (t : Trm) (H : HProp) (Q : Val → HProp) :
    Triple t H Q →
    ∀ s, H s → Terminates s t ∧ Safe s t ∧ Correct s t Q := by
  unfold Triple
  intro M s Hs
  specialize M s Hs
  have R := seval_of_eval _ _ _ M
  exact seval_sound _ _ _ R
```,
  // 작은 걸음 기반 삼중쌍
  "striple": ```lean
def STriple (t : Trm) (H : HProp) (Q : Val → HProp) : Prop :=
  ∀ (s : Heap), H s → SEval s t Q
```,
  "striple_sound": ```lean
theorem striple_sound (t : Trm) (H : HProp) (Q : Val → HProp) :
    STriple t H Q →
    ∀ s, H s → Terminates s t ∧ Safe s t ∧ Correct s t Q := by
  intro M s Hs
  specialize M s Hs
  exact seval_sound _ _ _ M
```,
  "seval_conseq": ```lean
theorem seval_conseq (s : Heap) (t : Trm) (Q Q' : Val → HProp) :
    SEval s t Q' →
    Q' ===> Q →
    SEval s t Q := by
  intro M WQ
  induction M with
  | val K =>
    apply SEval.val
    exact WQ _ _ K
  | step K _ IH =>
    apply SEval.step
    · exact K
    · intro s' t' HR
      exact IH _ _ HR WQ
```,
  "striple_conseq": ```lean
theorem striple_conseq (t : Trm) (H' : HProp) (Q' : Val → HProp) (H : HProp) (Q : Val → HProp) :
    STriple t H' Q' →
    H ==> H' →
    Q' ===> Q →
    STriple t H Q := by
  intro M MH MQ s HF
  apply seval_conseq _ _ _ _ (M s _) MQ
  exact MH s HF
```,
  "seval_frame": ```lean
section StepsFrame

-- Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로 Coq의
-- `Hint Constructors step`은 옮기지 않습니다. 아래 증명은 `Step`의 생성자를
-- `solve_by_elim`에 직접 넘깁니다.

theorem seval_frame (h₁ h₂ : Heap) (t : Trm) (Q : Val → HProp) :
    SEval h₁ t Q →
    Fmap.Disjoint h₁ h₂ →
    SEval (h₁ \u h₂) t (Q \*+ (· = h₂)) := by
  intro M HD
  induction M generalizing h₂ with
  | val K =>
    apply SEval.val
    exact hstar_intro _ _ _ _ K rfl HD
  | @step s t Q M₁ M₂ IH₂ =>
    apply SEval.step
    · unfold Reducible
      clear M₂ IH₂
      obtain ⟨s', t', R⟩ := M₁
      induction R <;> try exact ⟨_, _, by solve_by_elim [Step.fun, Step.fix, Step.appFun,
        Step.appFix, Step.if, Step.seq, Step.let, Step.add, Step.div, Step.rand]⟩
      case seqCtx R IHR =>
        obtain ⟨s', t', R'⟩ := IHR
        exact ⟨_, _, Step.seqCtx R'⟩
      case letCtx R IHR =>
        obtain ⟨s', t', R'⟩ := IHR
        exact ⟨_, _, Step.letCtx R'⟩
      case ref s v p _ =>
        obtain ⟨p', F, _⟩ := Fmap.exists_fresh null (s \u h₂)
        exact ⟨_, _, Step.ref (v := v) F⟩
      case get D =>
        exact ⟨_, _, Step.get (Fmap.indom_union_l _ _ _ D)⟩
      case set D =>
        exact ⟨_, _, Step.set (Fmap.indom_union_l _ _ _ D)⟩
      case free D =>
        exact ⟨_, _, Step.free (Fmap.indom_union_l _ _ _ D)⟩
    · intro s' t' R
      suffices K : ∃ s₁', s' = s₁' \u h₂ ∧ Fmap.Disjoint s₁' h₂ ∧ Step s t s₁' t' by
        obtain ⟨s₁', E', D', R'⟩ := K
        subst E'
        exact IH₂ _ _ R' _ D'
      clear M₂ IH₂
      generalize E : s \u h₂ = su at R
      unfold Reducible at M₁
      induction R generalizing s <;> subst E <;> try exact ⟨_, rfl, HD, by solve_by_elim
        [Step.fun, Step.fix, Step.appFun, Step.appFix, Step.if, Step.seq, Step.let, Step.add,
          Step.div, Step.rand]⟩
      case seqCtx t₁ _ _ R₁ IHR =>
        obtain ⟨s₀, t₀, R₀⟩ := M₁
        have M₁' : ∃ s' t', Step s t₁ s' t' := by
          cases R₀ with
          | seqCtx R₀ => exact ⟨_, _, R₀⟩
          | seq => cases R₁
        obtain ⟨s₁', E, D, R₁'⟩ := IHR M₁' HD rfl
        exact ⟨s₁', E, D, Step.seqCtx R₁'⟩
      case letCtx t₁ _ _ R₁ IHR =>
        obtain ⟨s₀, t₀, R₀⟩ := M₁
        have M₁' : ∃ s' t', Step s t₁ s' t' := by
          cases R₀ with
          | letCtx R₀ => exact ⟨_, _, R₀⟩
          | «let» => cases R₁
        obtain ⟨s₁', E, D, R₁'⟩ := IHR M₁' HD rfl
        exact ⟨s₁', E, D, Step.letCtx R₁'⟩
      case ref v p D =>
        rw [Fmap.indom_union_eq, not_or] at D
        obtain ⟨D₁, D₂⟩ := D
        refine ⟨Fmap.update s p v, ?_, ?_, ?_⟩
        · rw [Fmap.update_union_not_r _ _ _ _ D₂]
        · exact Fmap.disjoint_update_not_r _ _ _ _ HD D₂
        · exact Step.ref D₁
      case get p D =>
        obtain ⟨se, te, Re⟩ := M₁
        cases Re <;> try contradiction
        rename_i D'
        rw [Fmap.read_union_l _ _ _ D']
        exact ⟨_, rfl, HD, Step.get D'⟩
      case set p v D =>
        obtain ⟨se, te, Re⟩ := M₁
        cases Re <;> try contradiction
        rename_i D'
        refine ⟨Fmap.update s p v, ?_, ?_, ?_⟩
        · rw [Fmap.update_union_l _ _ _ _ D']
        · exact Fmap.disjoint_update_l _ _ _ _ HD D'
        · exact Step.set D'
      case free p D =>
        obtain ⟨se, te, Re⟩ := M₁
        cases Re <;> try contradiction
        rename_i D'
        refine ⟨Fmap.remove s p, ?_, ?_, ?_⟩
        · rw [Fmap.remove_disjoint_union_l _ _ _ D' HD]
        · exact Fmap.disjoint_remove_l _ _ _ HD
        · exact Step.free D'

end StepsFrame
```,
  "striple_frame": ```lean
theorem striple_frame (t : Trm) (H : HProp) (Q : Val → HProp) (H' : HProp) :
    STriple t H Q →
    STriple t (H \* H') (Q \*+ H') := by
  intro M h HF
  obtain ⟨h₁, h₂, M₁, M₂, MD, MU⟩ := hstar_inv _ _ _ HF
  subst MU
  specialize M _ M₁
  apply seval_conseq
  · exact seval_frame _ _ _ _ M MD
  · xsimpl
    rintro h' rfl
    exact M₂
```,
  // 준결정적 의미론을 위한 분리 논리 삼중쌍
  "준결정적 의미론을 위한 분리 논리 삼중쌍 1": ```lean
namespace BakedInFrame
```,
  "beval": ```lean
axiom BEval : Heap → Trm → Heap → Val → Prop
```,
  "hoare": ```lean
def Hoare (t : Trm) (H : HProp) (Q : Val → HProp) : Prop :=
  ∀ (s : Heap), H s →
  ∃ (s' : Heap) (v : Val), BEval s t s' v ∧ Q v s'
```,
  "연습문제 hoare_conseq": body => exercise(stars: 2, name: "hoare_conseq", body),
  "hoare_conseq": ```lean
theorem hoare_conseq (t : Trm) (H : HProp) (Q : Val → HProp) (H' : HProp) (Q' : Val → HProp) :
    Hoare t H' Q' →
    H ==> H' →
    Q' ===> Q →
    Hoare t H Q := by
  sorry
```,
  "btriple": ```lean
def BTriple (t : Trm) (H : HProp) (Q : Val → HProp) : Prop :=
  ∀ (H' : HProp), Hoare t (H \* H') (Q \*+ H')
```,
  "연습문제 btriple_frame": body => exercise(stars: 3, name: "btriple_frame", body),
  "btriple_frame": ```lean
theorem btriple_frame (t : Trm) (H : HProp) (Q : Val → HProp) (H' : HProp) :
    BTriple t H Q →
    BTriple t (H \* H') (Q \*+ H') := by
  sorry
```,
  "btriple_lowlevel": ```lean
def BTripleLowlevel (t : Trm) (H : HProp) (Q : Val → HProp) : Prop :=
  ∀ h₁ h₂,
  Fmap.Disjoint h₁ h₂ →
  H h₁ →
  ∃ h₁' v,
       Fmap.Disjoint h₁' h₂
    ∧ BEval (h₁ \u h₂) t (h₁' \u h₂) v
    ∧ Q v h₁'
```,
  "btriple_iff_btriple_lowlevel": ```lean
theorem btriple_iff_btriple_lowlevel (t : Trm) (H : HProp) (Q : Val → HProp) :
    BTriple t H Q ↔ BTripleLowlevel t H Q := by
  unfold BTriple BTripleLowlevel Hoare
  constructor <;> intro M
  · intro h₁ h₂ D P₁
    obtain ⟨h', v, HR, HQ⟩ := M (· = h₂) (h₁ \u h₂) (hstar_intro _ _ _ _ P₁ rfl D)
    obtain ⟨h₁', h₂', N₀, N₁, N₂, N₃⟩ := hstar_inv _ _ _ HQ
    subst N₁ N₃
    exists h₁', v
  · intro H' h HH
    obtain ⟨h₁, h₂, N₁, N₂, D, U⟩ := hstar_inv _ _ _ HH
    obtain ⟨h₁', v, D', HR, HQ⟩ := M h₁ h₂ D N₁
    subst U
    refine ⟨h₁' \u h₂, v, ?_, ?_⟩
    · exact HR
    · exact hstar_intro _ _ _ _ HQ N₂ D'
```,
  "beval_let": ```lean
axiom beval_let (s₁ s₂ s₃ : Heap) (v₁ v₂ : Val) (x : Var) (t₁ t₂ : Trm) :
    BEval s₁ t₁ s₂ v₁ →
    BEval s₂ (subst x v₁ t₂) s₃ v₂ →
    BEval s₁ (Trm.let x t₁ t₂) s₃ v₂
```,
  "연습문제 hoare_let": body => exercise(stars: 3, name: "hoare_let", body),
  "hoare_let": ```lean
theorem hoare_let (x : Var) (t₁ t₂ : Trm) (H : HProp) (Q Q₁ : Val → HProp) :
    Hoare t₁ H Q₁ →
    (∀ v, Hoare (subst x v t₂) (Q₁ v) Q) →
    Hoare (Trm.let x t₁ t₂) H Q := by
  sorry
```,
  "연습문제 btriple_let": body => exercise(stars: 3, name: "btriple_let", body),
  "btriple_let": ```lean
theorem btriple_let (x : Var) (t₁ t₂ : Trm) (Q₁ : Val → HProp) (H : HProp) (Q : Val → HProp) :
    BTriple t₁ H Q₁ →
    (∀ v₁, BTriple (subst x v₁ t₂) (Q₁ v₁) Q) →
    BTriple (Trm.let x t₁ t₂) H Q := by
  sorry
```,
  "준결정적 의미론을 위한 분리 논리 삼중쌍 2": ```lean
end BakedInFrame
```,
  // 역사적 배경
  "역사적 배경 1": ```lean
end SLF.Triples
```,
  // 이 장보다 나중에 이 판에 들어온 장으로 가는 링크
  "링크 slf-Rules": body => link(<slf-Rules>, body),
  "링크 slf-WPsem": body => link(<slf-WPsem>, body),
  "링크 slf-Bib-Chargu_e9_raud-et_al_2023": body => link(<slf-Bib-Chargu_e9_raud-et_al_2023>, body),
  "링크 slf-Bib-Sch_e4_fer-et_al_2016": body => link(<slf-Bib-Sch_e4_fer-et_al_2016>, body),
  "링크 slf-Bib-Birkedal_2c_-Torp-Smith_and_Yang_2006": body => link(<slf-Bib-Birkedal_2c_-Torp-Smith_and_Yang_2006>, body),
)

#triples(..side(ids, parts, tokens: tokens))

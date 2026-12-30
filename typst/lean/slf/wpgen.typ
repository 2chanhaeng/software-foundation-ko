// WPgen: 최약 사전 조건 생성기: 이 판의 몫. 본문은 /common/slf/wpgen.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/slf/wpgen.typ": wpgen
#show: chapter

#let ids = (
  "WPgen": <slf-WPgen>,
  "첫 번째 훑어보기": <slf-WPgen--1>,
  "wpgen의 기본 구조": <slf-WPgen--1-1>,
  "1단계: 항에 대한 재귀 함수로서의 wpgen": <slf-WPgen--1-2>,
  "2단계: 항에 대해 먼저 매칭하도록 다시 쓴 wpgen": <slf-WPgen--1-3>,
  "3단계: 보조 정의로 다시 쓴 wpgen": <slf-WPgen--1-4>,
  "4단계: 구조 규칙 지원을 덧붙인 wpgen": <slf-WPgen--1-5>,
  "더 자세히": <slf-WPgen--2>,
  "항 구성자별 wpgen의 정의": <slf-WPgen--2-1>,
  "값에 대한 wpgen의 정의": <slf-WPgen--2-1-1>,
  "함수에 대한 wpgen의 정의": <slf-WPgen--2-1-2>,
  "순차에 대한 wpgen의 정의": <slf-WPgen--2-1-3>,
  "let 바인딩에 대한 wpgen의 정의": <slf-WPgen--2-1-4>,
  "변수에 대한 wpgen의 정의": <slf-WPgen--2-1-5>,
  "함수 적용에 대한 wpgen의 정의": <slf-WPgen--2-1-6>,
  "조건문에 대한 wpgen의 정의": <slf-WPgen--2-1-7>,
  "지금까지의 정의 요약": <slf-WPgen--2-1-8>,
  "wpgen으로 계산하기": <slf-WPgen--2-2>,
  "문맥": <slf-WPgen--2-2-1>,
  "let 바인딩의 경우": <slf-WPgen--2-2-2>,
  "변수의 경우": <slf-WPgen--2-2-3>,
  "적용의 경우": <slf-WPgen--2-2-4>,
  "함수 정의의 경우": <slf-WPgen--2-2-5>,
  "wpgen: 드디어 실행 가능한 함수": <slf-WPgen--2-2-6>,
  "구체적인 프로그램에 대해 wpgen 실행하기": <slf-WPgen--2-2-7>,
  "wpgen의 귀결 성질과 프레임 성질": <slf-WPgen--2-2-8>,
  "wpgen 출력의 가독성 높이기": <slf-WPgen--2-3>,
  "가독성 1단계: 함수를 분기 안으로 옮기기": <slf-WPgen--2-3-1>,
  "순차의 경우에 대한 가독성 2단계와 3단계": <slf-WPgen--2-3-2>,
  "가독성 2단계: 다른 구문에 대한 보조 정의": <slf-WPgen--2-3-3>,
  "가독성 3단계: 보조 정의를 위한 표기법": <slf-WPgen--2-3-4>,
  "표기법을 사용한 wpgen 시연": <slf-WPgen--2-3-5>,
  "구조 규칙을 처리하도록 wpgen 확장하기": <slf-WPgen--2-4>,
  "wpgen의 정의에 mkstruct 도입하기": <slf-WPgen--2-4-1>,
  "mkstruct의 성질": <slf-WPgen--2-4-2>,
  "mkstruct의 실현": <slf-WPgen--2-4-3>,
  "mkstruct를 사용한 wpgen의 정의": <slf-WPgen--2-4-4>,
  "x-택틱의 구현": <slf-WPgen--2-5>,
  "x-택틱 구현을 위한 x-보조정리": <slf-WPgen--2-5-1>,
  "x-보조정리를 사용한 증명 예제": <slf-WPgen--2-5-2>,
  "x-택틱의 정의": <slf-WPgen--2-5-3>,
  "xapp의 후처리 개선": <slf-WPgen--2-5-4>,
  "xapp 택틱을 위한 명세 보조정리 데이터베이스": <slf-WPgen--2-5-5>,
  "x-택틱을 사용한 검증 시연": <slf-WPgen--2-5-6>,
  "지역 함수에 대한 추론": <slf-WPgen--2-6>,
  "1. 인라인을 통한 지역 함수 추론": <slf-WPgen--2-6-1>,
  "2. 모듈화된 지역 함수 추론": <slf-WPgen--2-6-2>,
  "3. 지역 함수에 대한 연습문제": <slf-WPgen--2-6-3>,
  "증명 구조와 증명 자동화": <slf-WPgen--2-7>,
  "선택 사항": <slf-WPgen--3>,
  "추가 택틱 xconseq과 xframe": <slf-WPgen--3-1>,
  "지역 함수 안에서 재귀적으로 wpgen 평가하기": <slf-WPgen--3-2>,
  "1. wpgen이 지역 함수 안으로 재귀해야 하는 동기": <slf-WPgen--3-2-1>,
  "2. 지역 함수 안으로 재귀하는 wpgen의 새 정의": <slf-WPgen--3-2-2>,
  "3. 재귀 함수의 처리": <slf-WPgen--3-2-3>,
  "4. 지역 함수 처리를 포함한 wpgen의 최종 정의": <slf-WPgen--3-2-4>,
  "5. 함수에 대한 추론을 위한 택틱": <slf-WPgen--3-2-5>,
  "6. 새 wpgen으로 다시 살펴보는 예제": <slf-WPgen--3-2-6>,
  "7. 지역 재귀 함수에 대한 연습문제": <slf-WPgen--3-2-7>,
  "역사적 배경": <slf-WPgen--3-3>,
  "Basic": <slf-Basic>,
  "Repr": <slf-Repr>,
  "Rules": <slf-Rules>,
  "WPsem": <slf-WPsem>,
  "slf-Bib-Hennessy-and_Milner_1985": <slf-Bib-Hennessy-and_Milner_1985>,
  "slf-Bib-Honda_2c_-Berger_2c__and_Yoshida_2006": <slf-Bib-Honda_2c_-Berger_2c__and_Yoshida_2006>,
  "slf-Bib-Chargu_e9_raud-2010": <slf-Bib-Chargu_e9_raud-2010>,
)

#let tokens = (
  "⇒": (body: [`=>`], batchim: false),
  "triple": (body: [`Triple`], batchim: true, rieul: true),
  "\\[triple": (body: [`\[Triple`], batchim: true, rieul: true),
  "\\∃": (body: [`\exists`], batchim: false),
  "\\∀": (body: [`\forall`], batchim: true, rieul: true),
  "\\−∗": (body: [`\-*`], batchim: false),
  "val": (body: [`Val`], batchim: true, rieul: true),
  "formula": (body: [`Formula`], batchim: false),
  "formula→formula": (body: [`Formula → Formula`], batchim: false),
  "(val→hprop)->hprop": (body: [`(Val → HProp) → HProp`], batchim: true),
  "(Q:val→hprop)": (body: [`(Q : Val → HProp)`], batchim: true),
  "(f:val)": (body: [`(f : Val)`], batchim: true, rieul: true),
  "int→hprop": (body: [`Int → HProp`], batchim: true),
  "trm_val": (body: [`Trm.val`], batchim: true, rieul: true),
  "(trm_val": (body: [`(Trm.val`], batchim: true, rieul: true),
  "trm_var": (body: [`Trm.var`], batchim: false),
  "(trm_var": (body: [`(Trm.var`], batchim: false),
  "trm_fun": (body: [`Trm.fun`], batchim: true),
  "(trm_fun": (body: [`(Trm.fun`], batchim: true),
  "trm_fix": (body: [`Trm.fix`], batchim: false),
  "(trm_fix": (body: [`(Trm.fix`], batchim: false),
  "trm_app": (body: [`Trm.app`], batchim: true),
  "(trm_app": (body: [`(Trm.app`], batchim: true),
  "trm_seq": (body: [`Trm.seq`], batchim: true),
  "(trm_seq": (body: [`(Trm.seq`], batchim: true),
  "trm_let": (body: [`Trm.let`], batchim: true),
  "(trm_let": (body: [`(Trm.let`], batchim: true),
  "trm_if": (body: [`Trm.if`], batchim: false),
  "(trm_if": (body: [`(Trm.if`], batchim: false),
  "val_fun": (body: [`Val.fun`], batchim: true),
  "(val_fun": (body: [`(Val.fun`], batchim: true),
  "val_fix": (body: [`Val.fix`], batchim: false),
  "(val_fix": (body: [`(Val.fix`], batchim: false),
  "val_bool": (body: [`Val.bool`], batchim: true, rieul: true),
  "(val_bool": (body: [`(Val.bool`], batchim: true, rieul: true),
  "wpgen_val": (body: [`wpgenVal`], batchim: true, rieul: true),
  "wpgen_seq": (body: [`wpgenSeq`], batchim: true),
  "wpgen_let": (body: [`wpgenLet`], batchim: true),
  "wpgen_fun": (body: [`wpgenFun`], batchim: true),
  "wpgen_fun'": (body: [`wpgenFun'`], batchim: true),
  "wpgen_fix": (body: [`wpgenFix`], batchim: false),
  "(wpgen_app": (body: [`(wpgenApp`], batchim: true),
  "nil": (body: [`[]`], batchim: false),
  "((x,v₂)::nil)": (body: [`[(x, v₂)]`], batchim: false),
  "((x,vx)::nil)": (body: [`[(x, vx)]`], batchim: false),
  "Some": (body: [`some`], batchim: true),
  "None": (body: [`none`], batchim: true),
  "succ_using_incr": (body: [`succUsingIncr`], batchim: false),
  "f()": (body: [`f ()`], batchim: false),
  "{\"u\"}": (body: [#raw("`u")], batchim: false),
  "{incr": (body: [`incr`], batchim: false),
  "p}": (body: [`p`], batchim: false),
  "assert": (body: [`have`], batchim: false),
  "let vf := val_fun x t₁ in ...": (body: [`let vf := Val.fun x t₁; ...`], batchim: false),
  "Fun x := F": (body: [`Fun x => F`], batchim: false),
  "Fix f x := F": (body: [`Fix f x => F`], batchim: false),
  "xwp. xapp. xapp. xapp. xsimpl.": (body: [`xwp; xapp; xapp; xapp; xsimpl`], batchim: true, rieul: true),
  "wgen": (body: [`wpgen`], batchim: true),
  "wgpen": (body: [`wpgen`], batchim: true),
  "wgpgen_app": (body: [`wpgenApp`], batchim: true),
  "wp_seq": (body: [`wpgenSeq`], batchim: true),
  "xval (2)": (body: [`xletval`], batchim: true, rieul: true),
  "fun (2)": (body: [`xfun`], batchim: true),
  "myincr": (body: [`incrtwice`], batchim: false),
)

#let parts = (
  // WPgen
  "WPgen 1": ```lean
-- Lean에는 Coq의 `Implicit Types`가 없으므로, 아래의 바인더는 모두 타입을 적습니다.
-- 이 장은 `LibSepReference`의 `wpgen`과 그 부품들을 처음부터 다시 정의하므로,
-- 라이브러리의 같은 이름들은 가려 두고 `wp`는 앞 장 `WPsem`의 것을 씁니다.
namespace SLF.WPgen

open SLF.TLC SLF.LibSepFmap SLF.LibSepVar
open SLF.LibSepReference hiding wp wp_app_fix wp_app_fun wp_conseq wp_conseq_frame wp_equiv
  wp_fix wp_frame wp_fun wp_if wp_let wp_ramified wp_ramified_trans wp_seq wp_val
  Ctx lookup rem isubst Formula mkstruct mkstruct_frame mkstruct_conseq mkstruct_erase
  mkstruct_monotone wpgen wpgenSeq wpgenVal wpgenLet wpgenIf wpgenFail wpgenVar wpgenApp
  wpgenFun wpgenFix wpgen_sound xstruct_lemma xval_lemma xlet_lemma xseq_lemma xapp_lemma
  xfun_spec_lemma xfun_nospec_lemma
open SLF.WPsem (wp wp_equiv wp_val wp_fun wp_seq wp_let)
open scoped SLF.LibSepSimpl
```,
  // 첫 번째 훑어보기
  "첫 번째 훑어보기 1": code-role("display")[```lean
wp t₁ (fun r => wp t₂ Q) ==> wp (Trm.seq t₁ t₂) Q
```],
  // wpgen의 기본 구조
  "wpgen": code-role("display")[```lean
def wpgen (t : Trm) (Q : Val → HProp) : HProp :=
  match t with
  | Trm.val v => Q v
  | Trm.var x => \[False]
  | Trm.app v₁ v₂ => \exists H, H \* \[Triple t H Q]
  | Trm.let x t₁ t₂ => wpgen t₁ (fun v => wpgen (subst x v t₂) Q)
  ...
```],
  // 1단계: 항에 대한 재귀 함수로서의 wpgen
  "1단계: 항에 대한 재귀 함수로서의 wpgen 1": [
첫 번째 단계에서는 정의가 구조적으로 재귀하도록 수정합니다. 실제로 위의 정의에서 재귀 호출 `wpgen (subst x v t₂)`는 `Trm.let x t₁ t₂`의 진부분항에 대해 이루어지지 않습니다. 그래서 Lean은 이 정의를 지금 모습 그대로는 거부합니다. 구조적 재귀로 받아들일 수 없을뿐더러, 그다음에 시도하는 정초 재귀(well-founded recursion)로도 재귀 호출의 인자가 더 작다는 것을 보일 수 없기 때문입니다. 실제로 `subst x v t₂`는 `t₂`보다 클 수 있습니다. 변수 `x`가 나타나는 자리마다 값 `v`가 들어가기 때문입니다.
],
  "1단계: 항에 대한 재귀 함수로서의 wpgen 2": code-role("display")[```lean
def wpgen (E : Ctx) (t : Trm) (Q : Val → HProp) : HProp :=
  match t with
  | Trm.val v => Q v
  | Trm.var x =>
       match lookup x E with
       | some v => Q v
       | none => \[False]
  | Trm.app v₁ v₂ => \exists H, H \* \[Triple (isubst E t) H Q]
  | Trm.let x t₁ t₂ => wpgen E t₁ (fun v => wpgen ((x, v) :: E) t₂ Q)
  ...
```],
  // 2단계: 항에 대해 먼저 매칭하도록 다시 쓴 wpgen
  "2단계: 항에 대해 먼저 매칭하도록 다시 쓴 wpgen 1": code-role("display")[```lean
def wpgen (E : Ctx) (t : Trm) : Formula :=
  match t with
  | Trm.val v =>  fun (Q : Val → HProp) => Q v
  | Trm.var x =>  fun (Q : Val → HProp) =>
       match lookup x E with
       | some v => Q v
       | none => \[False]
  | Trm.app t₁ t₂ => fun (Q : Val → HProp) =>
                        \exists H, H \* \[Triple (isubst E t) H Q]
  | Trm.let x t₁ t₂ => fun (Q : Val → HProp) =>
                          wpgen E t₁ (fun v => wpgen ((x, v) :: E) t₂ Q)
  ...
```],
  // 3단계: 보조 정의로 다시 쓴 wpgen
  "3단계: 보조 정의로 다시 쓴 wpgen 1": code-role("display")[```lean
def wpgen (E : Ctx) (t : Trm) : Formula :=
  match t with
  | Trm.val v => wpgenVal v
  | Trm.var x => wpgenVar E x
  | Trm.app t₁ t₂ => wpgenApp (isubst E t)
  | Trm.let x t₁ t₂ => wpgenLet (wpgen E t₁) (fun v => wpgen ((x, v) :: E) t₂)
  ...
```],
  "3단계: 보조 정의로 다시 쓴 wpgen 2": [
`wpgen`을 위해 도입한 각 보조 정의에는 `wpgen`의 출력을 보기 좋게 표시해 주는 전용 표기법이 딸려 있습니다. 예를 들어 표기법 `<[ Let v := F₁ in F₂ ]>`는 `wpgenLet F₁ (fun v => F₂)`를 나타냅니다. 이 표기법 덕분에, `Trm` 타입의 Lean 식인 소스 항 `<{ let x = t₁ in t₂ }>`에 대해 `wpgen`을 계산한 결과는 `<[ Let x := F₁ in F₂ ]>`로 표시되는 `Formula` 타입의 Lean 식이 됩니다.
],
  // 4단계: 구조 규칙 지원을 덧붙인 wpgen
  "4단계: 구조 규칙 지원을 덧붙인 wpgen 1": code-role("display")[```lean
def wpgen (E : Ctx) (t : Trm) : Formula :=
  mkstruct (match t with
            | Trm.val v => ...
            | ...)
```],
  // 더 자세히
  // 항 구성자별 wpgen의 정의
  "항 구성자별 wpgen의 정의 1": code-role("display")[```lean
def wpgen (t : Trm) (Q : Val → HProp) : HProp :=
  match t with
  | Trm.val v => ..
  | Trm.seq t₁ t₂ => ..
  | Trm.let x t₁ t₂ => ..
  | Trm.var x => ..
  | Trm.app t₁ t₂ => ..
  | Trm.fun x t₁ => ..
  | Trm.fix f x t₁ => ..
  | Trm.if v₀ t₁ t₂ => ..
```],
  "항 구성자별 wpgen의 정의 2": code-role("display")[```lean
wpgen t Q ==> wp t Q
```],
  // 값에 대한 wpgen의 정의
  "wp_val": code-role("recall-statement")[```lean
wp_val : ∀ (v : Val) (Q : Val → HProp),
  Q v ==> wp (Trm.val v) Q
```],
  "값에 대한 wpgen의 정의 1": code-role("display")[```lean
def wpgen (t : Trm) (Q : Val → HProp) : HProp :=
  match t with
  | Trm.val v => Q v
  ...
```],
  // 함수에 대한 wpgen의 정의
  "wp_fun": code-role("recall-statement")[```lean
wp_fun : ∀ (x : Var) (t₁ : Trm) (Q : Val → HProp),
  Q (Val.fun x t₁) ==> wp (Trm.fun x t₁) Q
```],
  "함수에 대한 wpgen의 정의 1": code-role("display")[```lean
def wpgen (t : Trm) (Q : Val → HProp) : HProp :=
  match t with
  ...
  | Trm.fun x t₁   => Q (Val.fun x t₁)
  | Trm.fix f x t₁ => Q (Val.fix f x t₁)
  ...
```],
  // 순차에 대한 wpgen의 정의
  "wp_seq": code-role("recall-statement")[```lean
wp_seq : ∀ (t₁ t₂ : Trm) (Q : Val → HProp),
  wp t₁ (fun _ => wp t₂ Q) ==> wp (Trm.seq t₁ t₂) Q
```],
  "순차에 대한 wpgen의 정의 1": code-role("display")[```lean
def wpgen (t : Trm) (Q : Val → HProp) : HProp :=
  match t with
  ...
  | Trm.seq t₁ t₂ => wpgen t₁ (fun _ => wpgen t₂ Q)
  ...
```],
  // let 바인딩에 대한 wpgen의 정의
  "wp_let": code-role("recall-statement")[```lean
wp_let : ∀ (x : Var) (t₁ t₂ : Trm) (Q : Val → HProp),
  wp t₁ (fun v => wp (subst x v t₂) Q) ==> wp (Trm.let x t₁ t₂) Q
```],
  "let 바인딩에 대한 wpgen의 정의 1": code-role("display")[```lean
def wpgen (t : Trm) (Q : Val → HProp) : HProp :=
  match t with
  ...
  | Trm.let x t₁ t₂ => wpgen t₁ (fun v => wpgen (subst x v t₂) Q)
  ...
```],
  // 변수에 대한 wpgen의 정의
  "변수에 대한 wpgen의 정의 1": code-role("display")[```lean
def wpgen (t : Trm) (Q : Val → HProp) : HProp :=
  match t with
  ...
  | Trm.var x => \[False]
  ...
```],
  "wp_var": ```lean
theorem wp_var (x : Var) (Q : Val → HProp) :
    \[False] ==> wp (Trm.var x) Q := by
  intro h Hh; obtain ⟨C, _⟩ := hpure_inv _ _ Hh; contradiction

theorem triple_var (x : Var) (H : HProp) (Q : Val → HProp) :
    False →
    Triple (Trm.var x) H Q := by
  intro C; contradiction

theorem triple_var' (x : Var) (Q : Val → HProp) :
    Triple (Trm.var x) \[False] Q := by
  rw [← wp_equiv]; exact wp_var x Q
```,
  // 함수 적용에 대한 wpgen의 정의
  "함수 적용에 대한 wpgen의 정의 1": code-role("display")[```lean
def wpgen (t : Trm) (Q : Val → HProp) : HProp :=
  match t with
  ...
  | Trm.app t₁ t₂ => \exists H, H \* \[Triple t H Q]
  ...
```],
  "함수 적용에 대한 wpgen의 정의 2": code-role("display")[```lean
def wpgen (t : Trm) (Q : Val → HProp) : HProp :=
  match t with
  ...
  | Trm.app t₁ t₂ => wp t Q
  ...
```],
  // 조건문에 대한 wpgen의 정의
  "wp_if": ```lean
axiom wp_if (b : Bool) (t₁ t₂ : Trm) (Q : Val → HProp) :
  (if b then (wp t₁ Q) else (wp t₂ Q)) ==> wp (Trm.if (Val.bool b) t₁ t₂) Q
```,
  "조건문에 대한 wpgen의 정의 1": code-role("display")[```lean
def wpgen (t : Trm) (Q : Val → HProp) : HProp :=
  match t with
  ...
  | Trm.if t₀ t₁ t₂ =>
      \exists (b : Bool), \[t₀ = Trm.val (Val.bool b)]
        \* (if b then (wpgen t₁) Q else (wpgen t₂) Q)
  ...
```],
  // 지금까지의 정의 요약
  "지금까지의 정의 요약 1": [
#code-role("error", expect: "fail to show termination")[```lean
def wpgen (t : Trm) (Q : Val → HProp) : HProp :=
  match t with
  | Trm.val v => Q v
  | Trm.fun x t₁ => Q (Val.fun x t₁)
  | Trm.fix f x t₁ => Q (Val.fix f x t₁)
  | Trm.seq t₁ t₂ => wpgen t₁ (fun _ => wpgen t₂ Q)
  | Trm.let x t₁ t₂ => wpgen t₁ (fun v => wpgen (subst x v t₂) Q)
  | Trm.var _ => \[False]
  | Trm.app _ _ => \exists H, H \* \[Triple t H Q]
  | Trm.if t₀ t₁ t₂ =>
      \exists (b : Bool), \[t₀ = Trm.val (Val.bool b)]
        \* (if b then (wpgen t₁) Q else (wpgen t₂) Q)
```]

#output(severity: "error", ```
fail to show termination for
  SLF.WPgen.wpgen
with errors
failed to infer structural recursion:
Not considering parameter Q of SLF.WPgen.wpgen:
  its type is not an inductive
Cannot use parameter t:
  failed to eliminate recursive application
    wpgen (subst x v t₂) Q


failed to prove termination, possible solutions:
  - Use `have`-expressions to prove the remaining goals
  - Use `termination_by` to specify a different well-founded relation
  - Use `decreasing_by` to specify your own tactic for discharging this kind of goal
Q : Val → HProp
x : Var
t₁ t₂ : Trm
v : Val
⊢ sizeOf (subst x v t₂) < 1 + sizeOf x + sizeOf t₁ + sizeOf t₂
```)
],
  "지금까지의 정의 요약 2": [
앞에서 지적했듯이 Lean은 이 정의를 받아들이지 않습니다. 위의 오류 메시지가 보여 주듯이, Lean은 먼저 `t`에 대한 구조적 재귀를 시도하지만 재귀 호출 `wpgen (subst x v t₂) Q`의 인자가 `t`의 부분항이 아니어서 실패합니다. 이어서 항의 크기(`sizeOf`)가 줄어든다는 것에 기댄 정초 재귀를 시도하지만, `sizeOf (subst x v t₂) < 1 + sizeOf x + sizeOf t₁ + sizeOf t₂`를 증명하지 못해 역시 실패합니다. 다음 단계에서는 이 문제를 해결합니다.
],
  // wpgen으로 계산하기
  // 문맥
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
  | Trm.app t₁ t₂ =>
       Trm.app (isubst E t₁) (isubst E t₂)
  | Trm.seq t₁ t₂ =>
       Trm.seq (isubst E t₁) (isubst E t₂)
  | Trm.let x t₁ t₂ =>
       Trm.let x (isubst E t₁) (isubst (rem x E) t₂)
  | Trm.if t₀ t₁ t₂ =>
       Trm.if (isubst E t₀) (isubst E t₁) (isubst E t₂)
```,
  // let 바인딩의 경우
  "let 바인딩의 경우 1": code-role("display")[```lean
def wpgen (E : Ctx) (t : Trm) : Formula :=
  mkstruct (match t with
    ...
    | Trm.let x t₁ t₂ => fun Q =>
         (wpgen E t₁) (fun v => wpgen ((x, v) :: E) t₂ Q)
    ...)
```],
  // 변수의 경우
  "변수의 경우 1": code-role("display")[```lean
def wpgen (E : Ctx) (t : Trm) : Formula :=
  mkstruct (match t with
    ...
    | Trm.var x => fun Q =>
         match lookup x E with
         | some v => Q v
         | none => \[False]
    ...)
```],
  // 적용의 경우
  "적용의 경우 1": code-role("display")[```lean
def wpgen (t : Trm) (Q : Val → HProp) : HProp :=
   match t with
   ..
   | Trm.app t₁ t₂ => \exists H, H \* \[Triple t H Q]
```],
  "적용의 경우 2": code-role("display")[```lean
def wpgen (E : Ctx) (t : Trm) : Formula :=
  mkstruct (match t with
    ...
    | Trm.app v₁ v₂ => fun Q => \exists H, H \* \[Triple (isubst E t) H Q]
    ..)
```],
  // 함수 정의의 경우
  "함수 정의의 경우 1": code-role("display")[```lean
def wpgen (E : Ctx) (t : Trm) : Formula :=
  mkstruct (match t with
    ...
    | Trm.fun x t₁ => fun Q => Q (Val.fun x (isubst (rem x E) t₁))
    | Trm.fix f x t₁ => fun Q => Q (Val.fix f x (isubst (rem x (rem f E)) t₁))
    ...)
```],
  // wpgen: 드디어 실행 가능한 함수
  "wpgen: 드디어 실행 가능한 함수 1": ```lean
namespace WpgenExec1
```,
  "wpgen: 드디어 실행 가능한 함수 2": ```lean
def wpgen (E : Ctx) (t : Trm) (Q : Val → HProp) : HProp :=
  match t with
  | Trm.val v => Q v
  | Trm.fun x t₁ => Q (Val.fun x (isubst (rem x E) t₁))
  | Trm.fix f x t₁ => Q (Val.fix f x (isubst (rem x (rem f E)) t₁))
  | Trm.seq t₁ t₂ => wpgen E t₁ (fun _ => wpgen E t₂ Q)
  | Trm.let x t₁ t₂ => wpgen E t₁ (fun v => wpgen ((x, v) :: E) t₂ Q)
  | Trm.var x =>
       match lookup x E with
       | some v => Q v
       | none => \[False]
  | Trm.app _ _ => \exists H, H \* \[Triple (isubst E t) H Q]
  | Trm.if t₀ t₁ t₂ =>
      \exists (b : Bool), \[t₀ = Trm.val (Val.bool b)]
        \* (if b then (wpgen E t₁) Q else (wpgen E t₂) Q)
```,
  "wpgen_sound": ```lean
axiom wpgen_sound (E : Ctx) (t : Trm) (Q : Val → HProp) :
   wpgen E t Q ==> wp (isubst E t) Q
```,
  "triple_app_fun": code-role("recall-statement")[```lean
triple_app_fun : ∀ (x : Var) (v₁ v₂ : Val) (t₁ : Trm) (H : HProp) (Q : Val → HProp),
  v₁ = Val.fun x t₁ →
  Triple (subst x v₂ t₁) H Q →
  Triple (Trm.app v₁ v₂) H Q
```],
  "triple_app_fun_from_wpgen": ```lean
axiom triple_app_fun_from_wpgen (v₁ v₂ : Val) (x : Var) (t₁ : Trm) (H : HProp)
    (Q : Val → HProp) :
  v₁ = Val.fun x t₁ →
  H ==> wpgen [(x, v₂)] t₁ Q →
  Triple (Trm.app v₁ v₂) H Q
```,
  // 구체적인 프로그램에 대해 wpgen 실행하기
  "구체적인 프로그램에 대해 wpgen 실행하기 1": ```lean
open SLF.Rules.ExamplePrograms
```,
  "triple_incr": [
#code-role("error")[```lean
theorem triple_incr (p : Loc) (n : Int) :
    Triple (Trm.app incr p)
      (p ~~> n)
      (fun _ => p ~~> (n + 1)) := by
  apply triple_app_fun_from_wpgen
  · rfl
  simp only [wpgen, isubst, lookup, var_eq, String.reduceEq, Bool.false_eq_true, ↓reduceIte]
  -- 여기서 목표를 읽어 보세요...
```]

#output(severity: "error", ```
unsolved goals
case a
p : Loc
n : Int
⊢ p ~~> ↑n ==>
    \exists H,
      H \*
        \[Triple <{ !p }> H fun v =>
            \exists H,
              H \* \[Triple <{ v + 1 }> H fun v => \exists H, H \* \[Triple <{ p := v }> H fun x => p ~~> ↑(n + 1)]]]
```)
],
  // wpgen의 귀결 성질과 프레임 성질
  "연습문제 wpgen_conseq": body => exercise(stars: 3, name: "wpgen_conseq", body),
  "wpgen의 귀결 성질과 프레임 성질 1": [
`wpgen E t`가 `wp t`와 같은 귀결 규칙을 만족함을 증명하세요. 진술은 #link(<slf-WPsem>)[WPsem]의 `wp_conseq`을 그대로 옮겨 온 것입니다. 힌트: `Trm`은 `Val`과 상호 귀납적으로 정의되어 있으므로 라이브러리가 마련한 귀납 원리 `Trm.ind'`를 씁니다. 증명을 `induction t using Trm.ind' generalizing E Q₁ Q₂`로 시작하세요.
],
  "wpgen_conseq": ```lean
theorem wpgen_conseq (t : Trm) (E : Ctx) (Q₁ Q₂ : Val → HProp) :
    Q₁ ===> Q₂ →
    wpgen E t Q₁ ==> wpgen E t Q₂ := by
  sorry
```,
  "연습문제 wpgen_frame": body => exercise(stars: 4, name: "wpgen_frame", body),
  "wpgen_frame": ```lean
theorem wpgen_frame (t : Trm) (E : Ctx) (H : HProp) (Q : Val → HProp) :
    (wpgen E t Q) \* H ==> wpgen E t (Q \*+ H) := by
  sorry
```,
  "wpgen의 귀결 성질과 프레임 성질 2": ```lean
end WpgenExec1
```,
  // wpgen 출력의 가독성 높이기
  "wpgen 출력의 가독성 높이기 1": [
- 첫째, `fun (Q : Val → HProp) =>`가 `match t with`를 감싸는 대신 그 분기들 안에 나타나도록 `wpgen`의 표현을 바꿉니다.
- 둘째, `match t with`의 분기마다 보조 정의를 하나씩 도입합니다.
- 셋째, 이 보조 정의마다 표기법을 하나씩 도입합니다.
],
  // 가독성 1단계: 함수를 분기 안으로 옮기기
  "가독성 1단계: 함수를 분기 안으로 옮기기 1": code-role("display")[```lean
def wpgen (E : Ctx) (t : Trm) (Q : Val → HProp) : HProp :=
  match t with
  | Trm.val v     =>  Q v
  | Trm.fun x t₁  =>  Q (Val.fun x (isubst (rem x E) t₁))
  ...
```],
  "가독성 1단계: 함수를 분기 안으로 옮기기 2": code-role("display")[```lean
def wpgen (E : Ctx) (t : Trm) : (Val → HProp) → HProp :=
  match t with
  | Trm.val v     =>  fun (Q : Val → HProp) => Q v
  | Trm.fun x t₁  =>  fun (Q : Val → HProp) => Q (Val.fun x (isubst (rem x E) t₁))
  ...
```],
  "formula": ```lean
abbrev Formula : Type := (Val → HProp) → HProp
```,
  // 순차의 경우에 대한 가독성 2단계와 3단계
  "순차의 경우에 대한 가독성 2단계와 3단계 1": code-role("display")[```lean
def wpgen (E : Ctx) (t : Trm) : Formula :=
  match t with
  ...
  | Trm.seq t₁ t₂ =>  fun Q => (wpgen E t₁) (fun _ => wpgen E t₂ Q)
  ...
```],
  "순차의 경우에 대한 가독성 2단계와 3단계 2": code-role("display")[```lean
def wpgen (E : Ctx) (t : Trm) : Formula :=
  match t with
  ...
  | Trm.seq t₁ t₂ =>  wpgenSeq (wpgen E t₁) (wpgen E t₂)
  ...
```],
  "wpgen_seq": ```lean
def wpgenSeq (F₁ F₂ : Formula) : Formula := fun Q =>
  F₁ (fun _ => F₂ Q)
```,
  "순차의 경우에 대한 가독성 2단계와 3단계 3": ```lean
-- 특성 공식의 표기 범주 `wp`(`<[ … ]>`)와 그 문법은 `LibSepReference`가 선언해
-- 두었습니다. 여기서는 표기 `<[ Seq F₁ ; F₂ ]>`를 이 장의 `wpgenSeq`로 펼치는
-- 규칙(읽기)과, `wpgenSeq F₁ F₂`를 그 표기로 보여 주는 역정교화기(delaborator,
-- 쓰기)를 정의합니다.
local macro_rules
  | `(<[ Seq $F₁ ; $F₂ ]>) => `(wpgenSeq <[ $F₁ ]> <[ $F₂ ]>)

open Lean PrettyPrinter Delaborator SubExpr in
/-- 특성 공식 하나를 `wp` 범주의 구문으로 보여 줍니다. `<[ F ]>`로 보이는 식은
    그 안쪽의 `F`로, 식별자는 그대로, 나머지는 `{ … }`로 감쌉니다. -/
def delabFormula : DelabM (TSyntax `wp) := do
  match ← delab with
  | `(<[ $F ]>) => pure F
  | `($x:ident) => `(wp| $x:ident)
  | t => `(wp| {$t})

open Lean PrettyPrinter Delaborator SubExpr in
@[delab app.SLF.WPgen.wpgenSeq]
def delabWpgenSeq : Delab := whenPPOption getPPNotation <| withOverApp 2 do
  let F₁ ← withNaryArg 0 delabFormula
  let F₂ ← withNaryArg 1 delabFormula
  `(<[ Seq $F₁ ; $F₂ ]>)
```,
  "순차의 경우에 대한 가독성 2단계와 3단계 4": [
이 표기법 덕분에 순차 `t₁ ; t₂`의 `wpgen`은 `Seq F₁ ; F₂`로 표시됩니다. 여기서 `F₁`과 `F₂`는 각각 `t₁`과 `t₂`의 `wpgen`을 나타냅니다. Lean에서 이 표기법은 세 부분으로 이루어집니다. 구문 `Seq F₁ ; F₂` 자체는 라이브러리 `SLF.LibSepReference`가 특성 공식의 구문 범주 `wp`(`<[ … ]>` 안에 쓰는 구문)에 선언해 두었고, 줄바꿈과 들여쓰기 같은 출력 형식도 그 선언에 들어 있습니다. 읽는 쪽은 위의 `macro_rules`로, `<[ Seq F₁ ; F₂ ]>`를 이 장의 `wpgenSeq`의 적용으로 펼칩니다. 보여 주는 쪽은 역정교화기(delaborator) `delabWpgenSeq`로, 목표에 나타나는 `wpgenSeq F₁ F₂`를 다시 그 표기로 바꿉니다. 이때 `F₁`과 `F₂`도 표기로 보이며, 표기로 나타낼 수 없는 식은 `{ … }`로 감쌉니다.
],
  // 가독성 2단계: 다른 구문에 대한 보조 정의
  "wpgen_val": ```lean
def wpgenVal (v : Val) : Formula := fun Q =>
  Q v

def wpgenLet (F₁ : Formula) (F2of : Val → Formula) : Formula := fun Q =>
  F₁ (fun v => F2of v Q)

def wpgenIf (t : Trm) (F₁ F₂ : Formula) : Formula := fun Q =>
  \exists (b : Bool), \[t = Trm.val (Val.bool b)] \* (if b then F₁ Q else F₂ Q)

def wpgenFail : Formula := fun _ =>
  \[False]

def wpgenVar (E : Ctx) (x : Var) : Formula :=
  match lookup x E with
  | none => wpgenFail
  | some v => wpgenVal v

def wpgenApp (t : Trm) : Formula := fun Q =>
  \exists H, H \* \[Triple t H Q]
```,
  "가독성 2단계: 다른 구문에 대한 보조 정의 1": ```lean
namespace WpgenExec2

def wpgen (E : Ctx) (t : Trm) : Formula :=
  match t with
  | Trm.val v => wpgenVal v
  | Trm.var x => wpgenVar E x
  | Trm.fun x t₁ => wpgenVal (Val.fun x (isubst (rem x E) t₁))
  | Trm.fix f x t₁ => wpgenVal (Val.fix f x (isubst (rem x (rem f E)) t₁))
  | Trm.app _ _ => wpgenApp (isubst E t)
  | Trm.seq t₁ t₂ => wpgenSeq (wpgen E t₁) (wpgen E t₂)
  | Trm.let x t₁ t₂ => wpgenLet (wpgen E t₁) (fun v => wpgen ((x, v) :: E) t₂)
  | Trm.if t₀ t₁ t₂ => wpgenIf (isubst E t₀) (wpgen E t₁) (wpgen E t₂)

end WpgenExec2
```,
  // 가독성 3단계: 보조 정의를 위한 표기법
  "가독성 3단계: 보조 정의를 위한 표기법 1": [
순차에 대해 도입한 표기법을 다른 모든 항 구문으로 일반화합니다. 해당 표기법은 아래에 정의되어 있습니다. 라이브러리 `SLF.LibSepReference`는 Coq 원본을 따라 조건문의 표기에 `If` 대신 `If_`를 씁니다.
],
  "가독성 3단계: 보조 정의를 위한 표기법 2": ```lean
local macro_rules
  | `(<[ Val $v ]>) => `(wpgenVal <{ $v }>)
  | `(<[ Let $x := $F₁ in $F₂ ]>) => `(wpgenLet <[ $F₁ ]> (fun ($x : Val) => <[ $F₂ ]>))
  | `(<[ If_ $b Then $F₁ Else $F₂ ]>) => `(wpgenIf <{ $b }> <[ $F₁ ]> <[ $F₂ ]>)
  | `(<[ Fail ]>) => `(wpgenFail)

open Lean PrettyPrinter Delaborator SubExpr in
@[delab app.SLF.WPgen.wpgenVal]
def delabWpgenVal : Delab := whenPPOption getPPNotation <| withOverApp 1 do
  let v ← withAppArg delabValAt
  `(<[ Val $v ]>)

open Lean PrettyPrinter Delaborator SubExpr in
@[delab app.SLF.WPgen.wpgenLet]
def delabWpgenLet : Delab := whenPPOption getPPNotation <| withOverApp 2 do
  unless (← getExpr).appArg!.consumeMData.isLambda do failure
  let F₁ ← withNaryArg 0 delabFormula
  let (x, F₂) ← withNaryArg 1 <| withBindingBodyUnusedName fun x => do
    return (x, ← delabFormula)
  `(<[ Let $(⟨x⟩):ident := $F₁ in $F₂ ]>)

open Lean PrettyPrinter Delaborator SubExpr in
@[delab app.SLF.WPgen.wpgenIf]
def delabWpgenIf : Delab := whenPPOption getPPNotation <| withOverApp 3 do
  let b ← withNaryArg 0 delabTrmAt
  let F₁ ← withNaryArg 1 delabFormula
  let F₂ ← withNaryArg 2 delabFormula
  `(<[ If_ $b Then $F₁ Else $F₂ ]>)

open Lean PrettyPrinter Delaborator SubExpr in
@[delab app.SLF.WPgen.wpgenFail]
def delabWpgenFail : Delab := whenPPOption getPPNotation <| withOverApp 0 do
  `(<[ Fail ]>)
```,
  "가독성 3단계: 보조 정의를 위한 표기법 3": [
이에 더해, `t`가 적용을 나타낼 때 `wpgen t`의 결과를 위한 편리한 표기법을 도입합니다. (여기서는 인자가 하나 또는 두 개인 함수만 다룹니다. 라이브러리 `SLF.LibSepReference`의 표기법 `App`은 인자를 몇 개든 받습니다.) 원시 연산의 적용(`!p`, `n + 1`, `p := m`)은 그 연산의 표기 그대로 `App (…)`으로 보입니다.
],
  "가독성 3단계: 보조 정의를 위한 표기법 4": ```lean
local macro_rules
  | `(<[ App $f $v₁ ]>) => `(wpgenApp (Trm.app <{ $f }> <{ $v₁ }>))
  | `(<[ App $f $v₁ $v₂ ]>) => `(wpgenApp (Trm.app (Trm.app <{ $f }> <{ $v₁ }>) <{ $v₂ }>))

open Lean PrettyPrinter Delaborator SubExpr in
/-- `wpgenApp t`: 원시 연산의 적용(`!p`, `n + 1`, `p := m`)은 그 표기 그대로
    `App (…)`으로, 그 밖의 적용 `f v₁`과 `f v₁ v₂`는 `App f v₁ (v₂)`로 보입니다. -/
@[delab app.SLF.WPgen.wpgenApp]
def delabWpgenApp : Delab := whenPPOption getPPNotation <| withOverApp 1 <| withAppArg do
  let t := (← getExpr).consumeMData
  if t.isAppOfArity ``Trm.app 2 && !isPrimApp t then
    let f := (t.getArg! 0).consumeMData
    let v ← withNaryArg 1 delabTrmAt
    if f.isAppOfArity ``Trm.app 2 && !isPrimApp f then
      let f' ← withNaryArg 0 (withNaryArg 0 delabTrmAt)
      let v₁ ← withNaryArg 0 (withNaryArg 1 delabTrmAt)
      `(<[ App $f' $v₁ $v ]>)
    else
      let f' ← withNaryArg 0 delabTrmAt
      `(<[ App $f' $v ]>)
  else
    `(<[ App $(← delabTrmAt) ]>)
```,
  // 표기법을 사용한 wpgen 시연
  "표기법을 사용한 wpgen 시연 1": ```lean
namespace WPgenWithNotation
open SLF.Rules.ExamplePrograms WpgenExec2
```,
  "표기법을 사용한 wpgen 시연 2": ```lean
axiom triple_app_fun_from_wpgen (v₁ v₂ : Val) (x : Var) (t₁ : Trm) (H : HProp)
    (Q : Val → HProp) :
  v₁ = Val.fun x t₁ →
  H ==> wpgen [(x, v₂)] t₁ Q →
  Triple (Trm.app v₁ v₂) H Q
```,
  "표기법을 사용한 wpgen 시연 3": [
#code-role("error")[```lean
theorem triple_incr (p : Loc) (n : Int) :
    Triple (Trm.app incr p)
      (p ~~> n)
      (fun _ => p ~~> (n + 1)) := by
  apply triple_app_fun_from_wpgen
  · rfl
  simp only [wpgen, isubst, lookup, var_eq, String.reduceEq, Bool.false_eq_true, ↓reduceIte]
  -- 여기서 목표를 읽어 보세요... 목표는 H ==> F Q 꼴이며,
  -- F는 incr의 본문 코드와 어렴풋이 닮았습니다.
```]

#output(severity: "error", ```
unsolved goals
case a
p : Loc
n : Int
⊢ p ~~> ↑n ==>
    <[
        Let v := App !p in
        Let v := App (v + 1) in
        App (p := v) ]>
      fun x => p ~~> ↑(n + 1)
```)
],
  "표기법을 사용한 wpgen 시연 4": [
공백과 알파 변환(`n`, `m` 대신 `v`)을 무시하면, 목표에 `<[ … ]>`로 보이는 식 `F`는 다음과 같이 읽힙니다.
],
  "표기법을 사용한 wpgen 시연 5": code-role("display")[```lean
Let n := App !p in
Let m := App (n + 1) in
App (p := m)
```],
  "표기법을 사용한 wpgen 시연 6": ```lean
end WPgenWithNotation
```,
  // 구조 규칙을 처리하도록 wpgen 확장하기
  // wpgen의 정의에 mkstruct 도입하기
  "wpgen의 정의에 mkstruct 도입하기 1": code-role("display")[```lean
def wpgen (E : Ctx) (t : Trm) : (Val → HProp) → HProp :=
  mkstruct (
    match t with
    | Trm.val v => wpgenVal v
    ...)
```],
  // mkstruct의 성질
  "mkstruct의 성질 1": ```lean
namespace MkstructProp
```,
  "mkstruct": ```lean
axiom mkstruct : Formula → Formula
```,
  "mkstruct_frame": ```lean
axiom mkstruct_frame (F : Formula) (H : HProp) (Q : Val → HProp) :
  (mkstruct F Q) \* H ==> mkstruct F (Q \*+ H)

axiom mkstruct_conseq (F : Formula) (Q₁ Q₂ : Val → HProp) :
  Q₁ ===> Q₂ →
  mkstruct F Q₁ ==> mkstruct F Q₂
```,
  "mkstruct_erase": ```lean
axiom mkstruct_erase (F : Formula) (Q : Val → HProp) :
  F Q ==> mkstruct F Q
```,
  "mkstruct_monotone": ```lean
axiom mkstruct_monotone (F₁ F₂ : Formula) (Q : Val → HProp) :
  (∀ Q, F₁ Q ==> F₂ Q) →
  mkstruct F₁ Q ==> mkstruct F₂ Q

end MkstructProp
```,
  // mkstruct의 실현
  "mkstruct의 실현 1": ```lean
def mkstruct (F : Formula) : Formula :=
  fun Q => \exists Q₁, F Q₁ \* (Q₁ \--* Q)
```,
  "mkstruct'": ```lean
def mkstruct' (F : Formula) : Formula :=
  fun (Q : Val → HProp) => \exists Q₁ H, F Q₁ \* H \* \[Q₁ \*+ H ===> Q]
```,
  "mkstruct_conseq": ```lean
theorem mkstruct_frame (F : Formula) (H : HProp) (Q : Val → HProp) :
    (mkstruct F Q) \* H ==> mkstruct F (Q \*+ H) := by
  unfold mkstruct; xpull; intro Q'; xsimpl

theorem mkstruct_conseq (F : Formula) (Q₁ Q₂ : Val → HProp) :
    Q₁ ===> Q₂ →
    mkstruct F Q₁ ==> mkstruct F Q₂ := by
  intro WQ; unfold mkstruct; xpull; intro Q'; xsimpl; exact WQ

theorem mkstruct_erase (F : Formula) (Q : Val → HProp) :
    F Q ==> mkstruct F Q := by
  unfold mkstruct; xsimpl

theorem mkstruct_monotone (F₁ F₂ : Formula) (Q : Val → HProp) :
    (∀ Q, F₁ Q ==> F₂ Q) →
    mkstruct F₁ Q ==> mkstruct F₂ Q := by
  intro WF; unfold mkstruct; xpull; intro Q'; xchanges WF
```,
  // mkstruct를 사용한 wpgen의 정의
  "mkstruct를 사용한 wpgen의 정의 1": ```lean
def wpgen (E : Ctx) (t : Trm) : Formula :=
  mkstruct (match t with
  | Trm.val v => wpgenVal v
  | Trm.var x => wpgenVar E x
  | Trm.fun x t₁ => wpgenVal (Val.fun x (isubst (rem x E) t₁))
  | Trm.fix f x t₁ => wpgenVal (Val.fix f x (isubst (rem x (rem f E)) t₁))
  | Trm.app _ _ => wpgenApp (isubst E t)
  | Trm.seq t₁ t₂ => wpgenSeq (wpgen E t₁) (wpgen E t₂)
  | Trm.let x t₁ t₂ => wpgenLet (wpgen E t₁) (fun v => wpgen ((x, v) :: E) t₂)
  | Trm.if t₀ t₁ t₂ => wpgenIf (isubst E t₀) (wpgen E t₁) (wpgen E t₂))
```,
  "mkstruct를 사용한 wpgen의 정의 2": [
`wpgen`의 출력을 읽을 때 군더더기를 줄이기 위해, `mkstruct F`를 나타내는 가벼운 약칭을 도입하여 단순히 `‵F`로 표시되게 합니다. (Coq 원본은 역따옴표 #raw("`")를 쓰지만, Lean에서 역따옴표는 이름 리터럴을 여는 글자라서 기호로 쓸 수 없으므로 라이브러리 `SLF.LibSepReference`는 생김새가 비슷한 `‵`(U+2035)를 씁니다.)
],
  "mkstruct를 사용한 wpgen의 정의 3": ```lean
-- Coq의 `` ` ``는 Lean에서 이름 리터럴을 여는 글자이므로, `LibSepReference`처럼
-- 생김새가 비슷한 `‵`(U+2035)를 씁니다.
local macro_rules
  | `(‵ $F) => `(mkstruct $F)
  | `(<[ ‵ $F ]>) => `(mkstruct <[ $F ]>)

open Lean PrettyPrinter Delaborator SubExpr in
@[delab app.SLF.WPgen.mkstruct]
def delabMkstruct : Delab := whenPPOption getPPNotation <| withOverApp 1 do
  let F ← withAppArg delabFormula
  `(<[ ‵ $F ]>)
```,
  "mkstruct를 사용한 wpgen의 정의 4": ```lean
axiom triple_app_fun_from_wpgen (v₁ v₂ : Val) (x : Var) (t₁ : Trm) (H : HProp)
    (Q : Val → HProp) :
  v₁ = Val.fun x t₁ →
  H ==> wpgen [(x, v₂)] t₁ Q →
  Triple (Trm.app v₁ v₂) H Q
```,
  // x-택틱의 구현
  // x-택틱 구현을 위한 x-보조정리
  "xstruct_lemma": ```lean
theorem xstruct_lemma (F : Formula) (H : HProp) (Q : Val → HProp) :
    H ==> F Q →
    H ==> mkstruct F Q := by
  intro M; xchange M; exact mkstruct_erase F Q
```,
  "xval_lemma": ```lean
theorem xval_lemma (v : Val) (H : HProp) (Q : Val → HProp) :
    H ==> Q v →
    H ==> wpgenVal v Q := by
  intro M; exact M
```,
  "xlet_lemma": ```lean
theorem xlet_lemma (H : HProp) (F₁ : Formula) (F2of : Val → Formula) (Q : Val → HProp) :
    H ==> F₁ (fun v => F2of v Q) →
    H ==> wpgenLet F₁ F2of Q := by
  intro M; xchange M
```,
  "xseq_lemma": ```lean
theorem xseq_lemma (H : HProp) (F₁ F₂ : Formula) (Q : Val → HProp) :
    H ==> F₁ (fun _ => F₂ Q) →
    H ==> wpgenSeq F₁ F₂ Q := by
  intro M; xchange M
```,
  "xapp_lemma": ```lean
theorem xapp_lemma (t : Trm) (Q₁ : Val → HProp) (H₁ H₂ H : HProp) (Q : Val → HProp) :
    Triple t H₁ Q₁ →
    H ==> H₁ \* H₂ →
    Q₁ \*+ H₂ ===> Q →
    H ==> wpgenApp t Q := by
  intro M WH WQ; unfold wpgenApp; xsimpl; exact triple_conseq_frame _ _ _ _ _ _ M WH WQ
```,
  "xwp_lemma": ```lean
theorem xwp_lemma (v₁ v₂ : Val) (x : Var) (t₁ : Trm) (H : HProp) (Q : Val → HProp) :
    v₁ = Val.fun x t₁ →
    H ==> wpgen [(x, v₂)] t₁ Q →
    Triple (Trm.app v₁ v₂) H Q := by
  intro M₁ M₂; exact triple_app_fun_from_wpgen _ _ _ _ _ _ M₁ M₂
```,
  // x-보조정리를 사용한 증명 예제
  "x-보조정리를 사용한 증명 예제 1": ```lean
namespace ProofsWithXlemmas
open SLF.Rules.ExamplePrograms

theorem triple_incr (p : Loc) (n : Int) :
    Triple (Trm.app incr p)
      (p ~~> n)
      (fun _ => p ~~> (n + 1)) := by
  apply xwp_lemma
  · rfl
  -- 여기서 wpgen 함수가 계산됩니다.
  simp only [wpgen, isubst, lookup, var_eq, String.reduceEq, Bool.false_eq_true, ↓reduceIte]
  -- 각 노드가 mkstruct로 시작하는 모습을 눈여겨보세요.
  -- 프로그램 변수가 모두 제거된 모습도 눈여겨보세요.
  apply xstruct_lemma
  apply xlet_lemma
  apply xstruct_lemma
  apply xapp_lemma
  · apply triple_get n
  · xsimpl
  xpull; rintro _ rfl
  apply xstruct_lemma
  apply xlet_lemma
  apply xstruct_lemma
  apply xapp_lemma
  · apply triple_add
  · xsimpl
  xpull; rintro _ rfl
  apply xstruct_lemma
  apply xapp_lemma
  · apply triple_set n
  · xsimpl
  xsimpl
```,
  "연습문제 triple_succ_using_incr_with_xlemmas": body => exercise(stars: 2, name: "triple_succ_using_incr_with_xlemmas", body),
  "triple_succ_using_incr_with_xlemmas": ```lean
theorem triple_succ_using_incr_with_xlemmas (n : Int) :
    Triple (Trm.app succUsingIncr n)
      \[]
      (fun v => \[v = Val.int (n + 1)]) := by
  sorry
```,
  "x-보조정리를 사용한 증명 예제 2": ```lean
end ProofsWithXlemmas
```,
  // x-택틱의 정의
  "x-택틱의 정의 1": ```lean
-- 이 장의 x-택틱은 `LibSepReference`의 같은 이름의 택틱을 가립니다. 모두 이
-- 섹션(`section XTactics`) 안에서 `local`로 정의하므로, 섹션을 닫으면(마지막 절의
-- `ExampleLocalFunWpgenRec` 앞) 라이브러리의 x-택틱이 다시 쓰입니다.
section XTactics

local macro "xstruct" : tactic =>
  `(tactic| apply xstruct_lemma)
```,
  "x-택틱의 정의 2": ```lean
open Lean Elab Tactic in
/-- 목표가 `H ==> mkstruct F Q` 꼴이면 `xstruct`를 적용합니다. -/
local elab "xstruct_if_needed" : tactic => withMainContext do
  let t := (← instantiateMVars (← getMainTarget)).cleanupAnnotations
  if t.isAppOfArity ``himpl 2 && t.appArg!.isAppOfArity ``mkstruct 2 then
    evalTactic (← `(tactic| xstruct))

local macro "xval" : tactic =>
  `(tactic| (xstruct_if_needed; apply xval_lemma))

local macro "xlet" : tactic =>
  `(tactic| (xstruct_if_needed; apply xlet_lemma))

local macro "xseq" : tactic =>
  `(tactic| (xstruct_if_needed; apply xseq_lemma))
```,
  "x-택틱의 정의 3": ```lean
open Lean Elab Tactic in
/-- 목표가 `H ==> mkstruct (wpgenSeq …) Q`이면 `xseq`을,
    `H ==> mkstruct (wpgenLet …) Q`이면 `xlet`을 적용합니다. -/
local elab "xseq_xlet_if_needed" : tactic => withMainContext do
  let t := (← instantiateMVars (← getMainTarget)).cleanupAnnotations
  if t.isAppOfArity ``himpl 2 && t.appArg!.isAppOfArity ``mkstruct 2 then
    let F := t.appArg!.getArg! 0
    if F.isAppOfArity ``wpgenSeq 2 then evalTactic (← `(tactic| xseq))
    else if F.isAppOfArity ``wpgenLet 2 then evalTactic (← `(tactic| xlet))

open Lean Meta in
/-- 명세 `e`를 목표 `Triple t ?H₁ ?Q₁`에 적용합니다. `e`의 인자 가운데 값은 Coq의
    `applys`처럼 메타변수로 남겨 뒤의 `xsimpl`이 정하게 하고, 명제는 새 목표로
    돌려줍니다. -/
def applySpecTo (M : MVarId) (e : Expr) : MetaM (List MVarId) := do
  let gs ← M.apply e { newGoals := .all, allowSynthFailures := true }
  gs.filterM fun g => do return !(← g.isAssigned) && (← isProp (← g.getType))

open Lean Elab Tactic Meta in
/-- `xapp_lemma`를 적용하고, 그 첫 전제(명세)를 `spec`으로 풉니다. 나머지 두 전제에는
    각각 `xsimpl`과 `xpull`을 적용합니다(Coq의 `[ xsimpl | xpull ]`). -/
def xappWith (spec : MVarId → TacticM (List MVarId)) : TacticM Unit := do
  evalTactic (← `(tactic| (xseq_xlet_if_needed; xstruct_if_needed)))
  let [M, WH, WQ] ← (← getMainGoal).apply (← mkConstWithFreshMVarLevels ``xapp_lemma)
      { newGoals := .nonDependentOnly }
    | throwError "xapp: the goal is not of the form `H ==> wpgenApp t Q`"
  let side ← spec M
  setGoals [WH]; evalTactic (← `(tactic| xsimpl))
  let gs ← getGoals
  setGoals [WQ]; evalTactic (← `(tactic| xpull))
  setGoals (side ++ gs ++ (← getGoals))

open Lean Elab Tactic Meta in
local elab "xapp_nosubst" ppSpace colGt E:term : tactic =>
  xappWith fun M => M.withContext do
    let e ← Term.elabTerm E none
    Term.synthesizeSyntheticMVarsNoPostponing
    applySpecTo M (← instantiateMVars e)
```,
  "x-택틱의 정의 4": [
`xwp`는 `xwp_lemma`를 적용한 뒤 `simp only`로 `wpgen` 함수를 계산합니다. 이때 `wpgen`의 등식뿐 아니라 `wpgen`이 쓰는 함수들(`isubst`, `lookup`, `rem`, `var_eq`)과 변수의 경우를 맡는 `wpgenVar`도 펼칠 정의 목록에 함께 넣어야 합니다. 그래야 문맥에서 변수를 찾는 계산과 변수 이름(문자열)의 비교가 끝까지 진행됩니다.
],
  "x-택틱의 정의 5": ```lean
local macro "xwp" : tactic =>
  `(tactic| (intros; apply xwp_lemma; (first | rfl | assumption)
             set_option linter.unusedSimpArgs false in
             simp only [wpgen, wpgenVar, isubst, lookup, rem, var_eq, String.reduceEq,
               Bool.false_eq_true, ↓reduceIte]))
```,
  "x-택틱의 정의 6": ```lean
namespace ProofsWithXtactics
open SLF.Rules.ExamplePrograms

theorem triple_incr (p : Loc) (n : Int) :
    Triple (Trm.app incr p)
      (p ~~> n)
      (fun _ => p ~~> (n + 1)) := by
  xwp
  xapp_nosubst triple_get; rintro _ rfl
  xapp_nosubst triple_add; rintro _ rfl
  xapp_nosubst triple_set
  xsimpl
```,
  "연습문제 triple_succ_using_incr_with_xtactics": body => exercise(stars: 2, name: "triple_succ_using_incr_with_xtactics", body),
  "triple_succ_using_incr_with_xtactics": ```lean
theorem triple_succ_using_incr_with_xtactics (n : Int) :
    Triple (Trm.app succUsingIncr n)
      \[]
      (fun v => \[v = Val.int (n + 1)]) := by
  sorry
```,
  "x-택틱의 정의 7": ```lean
end ProofsWithXtactics
```,
  // xapp의 후처리 개선
  "xapp의 후처리 개선 1": [
위의 증명들에는 `rintro _ rfl` 패턴이나, 어떤 변수 `x`에 대한 `rintro _ x rfl` 패턴이 자주 나타납니다. 이 패턴은 보통 코드에서 호출하는 함수의 명세가 `fun v => \[v = ..]` 꼴이나 `fun v => \[v = ..] \* ..` 꼴의 사후 조건을 가질 때마다 나타납니다. 이 패턴을 자동으로 처리하는 `xapp`이라는 택틱을 고안해 봅시다.
],
  "xapp의 후처리 개선 2": [
구현에 쓰인 `xapp_try_subst`는 `xapp_nosubst` 호출이 만들어 내는 목표의 모양을 살펴, 도입(intro)과 치환을 시도합니다. 이 정교화기(elaborator)의 세부 사항까지 따라갈 필요는 없습니다.
],
  "xapp의 후처리 개선 3": ```lean
open Lean Elab Tactic Meta in
/-- 목표가 `∀ r, r = v → …`이면 `r`을 `v`로 바꿉니다. `∀ r x, r = v → …`이면
    `x`를 그 이름 그대로 남겨 둔 채 같은 일을 합니다. (내부용으로만 사용) -/
local elab "xapp_try_subst" : tactic => withMainContext do
  let t ← whnfR (← instantiateMVars (← getMainTarget))
  let .forallE _ d b _ := t | return
  unless d.isConstOf ``Val do return
  if let .forallE _ e _ _ := b then
    if e.isAppOfArity ``Eq 3 && e.getArg! 1 == .bvar 0 then
      evalTactic (← `(tactic| (intro r h; subst h)))
      return
  if let .forallE n _ b' _ := b then
    if let .forallE _ e _ _ := b' then
      if e.isAppOfArity ``Eq 3 && e.getArg! 1 == .bvar 1 then
        let y := mkIdent n
        evalTactic (← `(tactic| (intro r $y:ident h; subst h; revert $y:ident)))

local macro "xapp" ppSpace colGt E:term : tactic =>
  `(tactic| (xapp_nosubst $E <;> xapp_try_subst))
```,
  // xapp 택틱을 위한 명세 보조정리 데이터베이스
  "xapp 택틱을 위한 명세 보조정리 데이터베이스 1": [
`xapp_nosubst`나 `xapp`에 인자를 명시적으로 넘기는 것은 번거롭습니다. 이런 수고를 덜기 위해 명세 보조정리의 데이터베이스를 구성합니다. 이 데이터베이스를 사용하면 `xapp`이 관련 명세를 자동으로 찾아낼 수 있습니다. 실제 CFML 도구는 함수 이름을 명세 보조정리에 바인딩하는 제대로 된 조회 테이블을 사용합니다. 하지만 이 과정에서는 더 단순한 메커니즘에 의존합니다. Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로 Coq 판처럼 명세 보조정리를 `Hint Resolve`로 등록할 수는 없습니다. 다만 이 장에서는 레이블 속성을 이용해 어느 정도 대체합니다. `SLF.TLC`가 선언한 레이블 속성(attribute) `triple`을 명세 보조정리에 붙여 두면, 택틱이 이 속성이 붙은 보조정리들을 훑어 쓸 만한 명세를 찾습니다. 명세 보조정리는 아래에서 보듯이 `attribute [triple] ...` 명령으로, 또는 선언 앞에 `@[triple]`을 붙여서 등록합니다. (아래의 명세들은 라이브러리가 이미 등록해 두었으므로, 아래 블록은 명령을 보여 주기만 합니다.)
],
  "xapp 택틱을 위한 명세 보조정리 데이터베이스 2": code-role("display")[```lean
attribute [triple] triple_get triple_set triple_ref triple_free triple_add
```],
  "xapp 택틱을 위한 명세 보조정리 데이터베이스 3": [
인자가 없는 변형인 `xapp_nosubst`와 `xapp`은 가설과 `triple` 속성이 붙은 명세를 차례로 시도하여, 목표에 들어맞고 전제가 모두 가설로 풀리는 첫 명세를 적용하는 방식으로 구현됩니다.
],
  "xapp 택틱을 위한 명세 보조정리 데이터베이스 4": [
`triple` 속성을 활용하는 `xapp` 택틱의 한 가지 단점은, 가설로 곧바로 풀리지 않는 전제가 들어 있는 명세는 자동으로 적용하지 못한다는 것입니다. 그런 명세를 활용하려면 `xapp E`를 사용해 명세를 명시적으로 넘겨야 합니다. 라이브러리 `SLF.LibSepReference`의 `xapp`은 이 점을 조금 다듬어, 전제를 확장 가능한 택틱 `xapp_side`로도 풀어 봅니다. 구현이 다소 기술적이므로 여기서는 설명하지 않습니다.
],
  "xapp 택틱을 위한 명세 보조정리 데이터베이스 5": ```lean
open Lean Elab Tactic Meta in
/-- Coq의 `solve [ eauto with triple ]`: 가설과 `@[triple]`이 붙은 명세 가운데,
    목표에 들어맞고 전제가 모두 가설로 풀리는 것을 찾아 적용합니다. -/
local elab "xapp_nosubst" : tactic =>
  xappWith fun M => M.withContext do
    let hyps := (← getLCtx).foldl
      (fun acc d => if d.isImplementationDetail then acc else acc.push d.toExpr) #[]
    let specs ← (← labelled `triple).mapM fun n => mkConstWithFreshMVarLevels n
    for e in hyps ++ specs do
      let s ← saveState
      try
        for g in ← applySpecTo M e do g.assumption
        return []
      catch _ => s.restore
    throwError "xapp: no specification found for{indentExpr (← M.getType)}"

local macro "xapp" : tactic =>
  `(tactic| (xapp_nosubst <;> xapp_try_subst))
```,
  // x-택틱을 사용한 검증 시연
  "x-택틱을 사용한 검증 시연 1": ```lean
namespace ProofsWithAdvancedXtactics
open SLF.Rules.ExamplePrograms
```,
  "x-택틱을 사용한 검증 시연 2": ```lean
theorem triple_incr (p : Loc) (n : Int) :
    Triple (Trm.app incr p)
      (p ~~> n)
      (fun _ => p ~~> (n + 1)) := by
  xwp; xapp; xapp; xapp; xsimpl

attribute [triple] triple_incr
```,
  "x-택틱을 사용한 검증 시연 3": ```lean
end ProofsWithAdvancedXtactics
```,
  // 지역 함수에 대한 추론
  "지역 함수에 대한 추론 1": ```lean
namespace ExampleLocalFunWpgen
open DemoPrograms WpgenExec2
```,
  "incrtwice": ```lean
def incrtwice : Val :=
  <{ fun `p =>
       let `f = (fun_ `u => incr `p) in
       `f ();
       `f () }>
```,
  // 1. 인라인을 통한 지역 함수 추론
  "triple_incrtwice_using_xval": [
#code-role("error")[```lean
theorem triple_incrtwice_using_xval (p : Loc) (n : Int) :
    Triple (incrtwice p)
      (p ~~> n)
      (fun _ => p ~~> (n + 2)) := by
  xwp
  xlet
  xval
```]

#output(severity: "error", ```
unsolved goals
case a
p : Loc
n : Int
⊢ p ~~> ↑n ==>
    <[
        ‵(Seq ‵(App (fun `u => incr p) ()) ;
            ‵(App (fun `u => incr p) ())) ]>
      fun x => p ~~> ↑(n + 2)
```)
],
  "1. 인라인을 통한 지역 함수 추론 1": none,
  "1. 인라인을 통한 지역 함수 추론 2": none,
  "1. 인라인을 통한 지역 함수 추론 3": none,
  "xletval_lemma": [
```lean
theorem xletval_lemma (H : HProp) (v₁ : Val) (F2of : Val → Formula) (Q : Val → HProp) :
    (∀ x, x = v₁ → H ==> F2of x Q) →
    H ==> wpgenLet (mkstruct (wpgenVal v₁)) F2of Q := by
  intro M; apply xlet_lemma; apply xstruct_lemma
  apply xval_lemma; apply M; rfl

local macro "xletval" : tactic =>
  `(tactic| (xstruct_if_needed; apply xletval_lemma))
```

#code-role("error")[```lean
theorem triple_incrtwice_using_xletval (p : Loc) (n : Int) :
    Triple (incrtwice p)
      (p ~~> n)
      (fun _ => p ~~> (n + 2)) := by
  xwp; xletval; intro f Hf
  xseq
  xstruct; unfold wpgenApp; xsimpl
  xwp
  xapp
```]

#output(severity: "error", ```
unsolved goals
case a.a.a
p : Loc
n : Int
f : Val
Hf : f = <{ fun `u => incr p }>
⊢ p ~~> ↑(n + 1) ==> <[ ‵{fun Q => \exists H, H \* \[Triple <{ f () }> H Q]} ]> fun x => p ~~> ↑(n + 2)
```)
],
  "1. 인라인을 통한 지역 함수 추론 4": none,
  "1. 인라인을 통한 지역 함수 추론 5": none,
  "1. 인라인을 통한 지역 함수 추론 6": none,
  "1. 인라인을 통한 지역 함수 추론 7": none,
  "1. 인라인을 통한 지역 함수 추론 8": none,
  "xappfun_lemma": ```lean
theorem xappfun_lemma (t : Trm) (H : HProp) (Q : Val → HProp) :
    Triple t H Q →
    H ==> wpgenApp t Q := by
  intro M; unfold wpgenApp; xsimpl; exact M

local macro "xappfun" : tactic =>
  `(tactic| (xseq_xlet_if_needed; xstruct_if_needed; apply xappfun_lemma; xwp))
```,
  "triple_incrtwice_using_xletva_and_xapp_fun": ```lean
theorem triple_incrtwice_using_xletva_and_xapp_fun (p : Loc) (n : Int) :
    Triple (incrtwice p)
      (p ~~> n)
      (fun _ => p ~~> (n + 2)) := by
  xwp
  xletval; intro f Hf -- f의 정의에 대해 추론합니다.
  xappfun -- f에 대한 첫 번째 호출에 대해 추론합니다.
  xapp -- f에 대한 첫 번째 호출이 일으킨 incr 호출에 대해 추론합니다.
  xappfun -- f에 대한 두 번째 호출에 대해 추론합니다.
  xapp -- f에 대한 두 번째 호출이 일으킨 incr 호출에 대해 추론합니다.
  xsimpl; math -- 증명을 마칩니다.
```,
  // 2. 모듈화된 지역 함수 추론
  "triple_incrtwice_with_assert": ```lean
theorem triple_incrtwice_with_assert (p : Loc) (n : Int) :
    Triple (incrtwice p)
      (p ~~> n)
      (fun _ => p ~~> (n + 2)) := by
```,
  "2. 모듈화된 지역 함수 추론 1": ```lean
  xwp; xletval; intro f Hf
```,
  "2. 모듈화된 지역 함수 추론 2": ```lean
  have Sf : ∀ (m : Int),
      Triple <{ f () }> (p ~~> m) (fun _ => p ~~> (m + 1)) := by
```,
  "2. 모듈화된 지역 함수 추론 3": ```lean
    intro m; subst f
```,
  "2. 모듈화된 지역 함수 추론 4": ```lean
    xwp; xapp; xsimpl
```,
  "2. 모듈화된 지역 함수 추론 5": ```lean
  clear Hf
```,
  "2. 모듈화된 지역 함수 추론 6": ```lean
  xapp
  xapp
  xsimpl
  math
```,
  "xfun_lemma": [
#code-role("display")[```lean
xfun (fun f => ∀ (m : Int),
  Triple <{ f () }> (p ~~> m) (fun _ => p ~~> (m + 1)))
```]

```lean
theorem xfun_lemma (Sof : Val → Prop) (H : HProp) (v₁ : Val) (F2of : Val → Formula)
    (Q : Val → HProp) :
    Sof v₁ →
    (∀ x, Sof x → H ==> F2of x Q) →
    H ==> wpgenLet (mkstruct (wpgenVal v₁)) F2of Q := by
  intro Sf M; apply xletval_lemma; rintro _ rfl; apply M; exact Sf

local macro "xfun" ppSpace colGt S:term:max : tactic =>
  `(tactic| (xstruct_if_needed; apply xfun_lemma $S))
```
],
  "triple_incrtwice_with_xfun": ```lean
theorem triple_incrtwice_with_xfun (p : Loc) (n : Int) :
    Triple (incrtwice p)
      (p ~~> n)
      (fun _ => p ~~> (n + 2)) := by
  xwp
```,
  "2. 모듈화된 지역 함수 추론 7": ```lean
  xfun (fun (f : Val) => ∀ (m : Int),
    Triple <{ f () }> (p ~~> m) (fun _ => p ~~> (m + 1)))
```,
  "2. 모듈화된 지역 함수 추론 8": ```lean
  · xwp; xapp; xsimpl
```,
  "2. 모듈화된 지역 함수 추론 9": ```lean
  intro f Sf
```,
  "2. 모듈화된 지역 함수 추론 10": ```lean
  xapp
  xapp
  xsimpl
  math
```,
  // 3. 지역 함수에 대한 연습문제
  "succtwice": ```lean
def succtwice : Val :=
  <{ fun `n =>
       let `f = (fun_ `m => `m + 1) in
       let `a = `f `n in
       `f `a }>
```,
  "연습문제 triple_succtwice_using_xletval": body => exercise(stars: 2, name: "triple_succtwice_using_xletval", optional: true, body),
  "triple_succtwice_using_xletval": ```lean
theorem triple_succtwice_using_xletval (n : Int) :
    Triple (succtwice n)
      \[]
      (fun r => \[r = Val.int (n + 2)]) := by
  sorry
```,
  "연습문제 triple_succtwice_using_xfun": body => exercise(stars: 2, name: "triple_succtwice_using_xfun", optional: true, body),
  "triple_succtwice_using_xfun": ```lean
theorem triple_succtwice_using_xfun (n : Int) :
    Triple (succtwice n)
      \[]
      (fun r => \[r = Val.int (n + 2)]) := by
  sorry
```,
  "3. 지역 함수에 대한 연습문제 1": ```lean
end ExampleLocalFunWpgen
```,
  // 증명 구조와 증명 자동화
  "증명 구조와 증명 자동화 1": code-role("display")[```lean
xapp
· prove_side_1_1
· prove_side_1_2
xapp
· prove_side_2_1
· prove_side_2_2
· prove_side_2_3
xapp
· prove_side_3_1
· prove_side_3_2
· prove_side_3_3
```],
  "증명 구조와 증명 자동화 2": code-role("display")[```lean
xgo
· prove_side_1_1
· prove_side_1_2
· prove_side_2_1
· prove_side_2_2
· prove_side_2_3
· prove_side_3_1
· prove_side_3_2
· prove_side_3_3
```],
  // 선택 사항
  // 추가 택틱 xconseq과 xframe
  "xconseq_lemma": ```lean
theorem xconseq_lemma (Q₁ Q₂ : Val → HProp) (H : HProp) (F : Formula) :
    H ==> mkstruct F Q₁ →
    Q₁ ===> Q₂ →
    H ==> mkstruct F Q₂ := by
```,
  "연습문제 xconseq_lemma": body => exercise(stars: 1, name: "xconseq_lemma", optional: true, body),
  "추가 택틱 xconseq과 xframe 1": ```lean
  sorry
```,
  "추가 택틱 xconseq과 xframe 2": ```lean
local macro "xconseq" : tactic =>
  `(tactic| apply xconseq_lemma)

local macro "xconseq" ppSpace colGt Q:term:max : tactic =>
  `(tactic| apply xconseq_lemma $Q)
```,
  "xframe_lemma": ```lean
theorem xframe_lemma (H₁ H₂ H : HProp) (Q Q₁ : Val → HProp) (F : Formula) :
    H ==> H₁ \* H₂ →
    H₁ ==> mkstruct F Q₁ →
    Q₁ \*+ H₂ ===> Q →
    H ==> mkstruct F Q := by
```,
  "연습문제 xframe_lemma": body => exercise(stars: 2, name: "xframe_lemma", optional: true, body),
  "추가 택틱 xconseq과 xframe 3": ```lean
  sorry
```,
  "추가 택틱 xconseq과 xframe 4": ```lean
local macro "xframe" ppSpace colGt H:term:max : tactic =>
  `(tactic| (apply xframe_lemma $H; xsimpl))

local macro "xframe_out" ppSpace colGt H:term:max : tactic =>
  `(tactic| (apply xframe_lemma _ $H; xsimpl))
```,
  "triple_incr_frame": ```lean
namespace ProofsWithStructuralXtactics
open SLF.Rules.ExamplePrograms

theorem triple_incr_frame (p q : Loc) (n m : Int) :
    Triple (Trm.app incr p)
      (p ~~> n \* q ~~> m)
      (fun _ => (p ~~> (n + 1)) \* (q ~~> m)) := by
  xwp
```,
  "추가 택틱 xconseq과 xframe 5": ```lean
  xframe (p ~~> n) -- xframe_out (q ~~> m)과 동치입니다.
```,
  "추가 택틱 xconseq과 xframe 6": ```lean
  xapp; xapp; xapp
```,
  "추가 택틱 xconseq과 xframe 7": ```lean
  xsimpl

end ProofsWithStructuralXtactics
```,
  // 지역 함수 안에서 재귀적으로 wpgen 평가하기
  "지역 함수 안에서 재귀적으로 wpgen 평가하기 1": ```lean
-- Coq의 `Implicit Types vx vf : val`에 해당하는 것은 없습니다.
namespace WPgenRec
```,
  // 1. wpgen이 지역 함수 안으로 재귀해야 하는 동기
  "1. wpgen이 지역 함수 안으로 재귀해야 하는 동기 1": code-role("display")[```lean
def wpgen (t : Trm) (Q : Val → HProp) : HProp :=
  match t with
  | Trm.val v      => Q v
  | Trm.fun x t₁   => Q (Val.fun x t₁)
  | Trm.fix f x t₁ => Q (Val.fix f x t₁)
  ...
```],
  "1. wpgen이 지역 함수 안으로 재귀해야 하는 동기 2": code-role("display")[```lean
def wpgen (E : Ctx) (t : Trm) : Formula :=
  mkstruct (match t with
  | Trm.val v      => wpgenVal v
  | Trm.fun x t₁   => wpgenFun (fun vx => wpgen ((x, vx) :: E) t₁)
  | Trm.fix f x t₁ => wpgenFix (fun vf vx => wpgen ((f, vf) :: (x, vx) :: E) t₁)
  ...)
```],
  // 2. 지역 함수 안으로 재귀하는 wpgen의 새 정의
  "2. 지역 함수 안으로 재귀하는 wpgen의 새 정의 1": ```lean
axiom triple_app_fun_from_wpgen (vf vx : Val) (x : Var) (t₁ : Trm) (H' : HProp)
    (Q' : Val → HProp) :
  vf = Val.fun x t₁ →
  H' ==> wpgen [(x, vx)] t₁ Q' →
  Triple (Trm.app vf vx) H' Q'
```,
  "2. 지역 함수 안으로 재귀하는 wpgen의 새 정의 2": code-role("display")[```lean
∀ vx H' Q', (H' ==> wpgen [(x, vx)] t₁ Q') →
                 Triple (Trm.app vf vx) H' Q'
```],
  "2. 지역 함수 안으로 재귀하는 wpgen의 새 정의 3": code-role("display")[```lean
def wpgen (E : Ctx) (t : Trm) : Formula :=
  mkstruct (match t with
  ...
  | Trm.fun x t₁ => fun Q =>
     let P vf :=
       (∀ vx H' Q',
          H' ==> wpgen ((x, vx) :: E) t₁ Q' →
          Triple (Trm.app vf vx) H' Q')
     \forall vf, \[P vf] \-* Q vf
  ...)
```],
  "2. 지역 함수 안으로 재귀하는 wpgen의 새 정의 4": code-role("display")[```lean
def wpgen (E : Ctx) (t : Trm) : Formula :=
  mkstruct (match t with
  ...
  | Trm.fun x t₁ => wpgenFun (fun vx => wpgen ((x, vx) :: E) t₁)
  ...)
```],
  "wpgen_fun'": ```lean
def wpgenFun' (Fof : Val → Formula) : Formula := fun Q =>
  \forall (vf : Val), \[∀ (vx : Val) H' Q',
                  H' ==> Fof vx Q' →
                  Triple (Trm.app vf vx) H' Q']
              \-* Q vf
```,
  "wpgen_fun": ```lean
def wpgenFun (Fof : Val → Formula) : Formula := fun Q =>
  \forall (vf : Val), \[∀ (vx : Val) Q', Fof vx Q' ==> wp (Trm.app vf vx) Q'] \-* Q vf
```,
  "연습문제 wpgen_fun_eq": body => exercise(stars: 2, name: "wpgen_fun_eq", optional: true, body),
  "wpgen_fun_eq": ```lean
theorem wpgen_fun_eq :
    wpgenFun = wpgenFun' := by
  unfold wpgenFun wpgenFun'; funext Fof Q
  apply himpl_antisym
  · apply himpl_hforall_r; intro vf; xchange (hforall_specialize vf)
    xsimpl; intro M; rw [hwand_hpure_l]; xsimpl
    intro vx Q'; rw [wp_equiv]; apply M; xsimpl
  sorry
```,
  "2. 지역 함수 안으로 재귀하는 wpgen의 새 정의 5": ```lean
local macro_rules
  | `(<[ Fun $x => $F₁ ]>) => `(wpgenFun (fun ($x : Val) => <[ $F₁ ]>))

open Lean PrettyPrinter Delaborator SubExpr in
@[delab app.SLF.WPgen.WPgenRec.wpgenFun]
def delabWpgenFun : Delab := whenPPOption getPPNotation <| withOverApp 1 do
  unless (← getExpr).appArg!.consumeMData.isLambda do failure
  let (x, F₁) ← withAppArg <| withBindingBodyUnusedName fun x => do
    return (x, ← delabFormula)
  `(<[ Fun $(⟨x⟩):ident => $F₁ ]>)
```,
  // 3. 재귀 함수의 처리
  "3. 재귀 함수의 처리 1": code-role("display")[```lean
∀ vx H' Q',
  H' ==> wpgen ((f, vf) :: (x, vx) :: E) t₁ Q' →
  Triple (Trm.app vf vx) H' Q'
```],
  "wpgen_fix": ```lean
def wpgenFix (Fof : Val → Val → Formula) : Formula := fun Q =>
  \forall (vf : Val), \[∀ (vx : Val) Q', Fof vf vx Q' ==> wp (Trm.app vf vx) Q'] \-* Q vf
```,
  "3. 재귀 함수의 처리 2": code-role("display")[```lean
def wpgen (E : Ctx) (t : Trm) : Formula :=
  mkstruct (match t with
  | ..
  | Trm.fix f x t₁ => wpgenFix (fun vf v => wpgen ((f, vf) :: (x, v) :: E) t₁)
  | ..)
```],
  "3. 재귀 함수의 처리 3": ```lean
local macro_rules
  | `(<[ Fix $f $x => $F₁ ]>) => `(wpgenFix (fun ($f : Val) ($x : Val) => <[ $F₁ ]>))

open Lean PrettyPrinter Delaborator SubExpr in
@[delab app.SLF.WPgen.WPgenRec.wpgenFix]
def delabWpgenFix : Delab := whenPPOption getPPNotation <| withOverApp 1 do
  let G := (← getExpr).appArg!.consumeMData
  unless G.isLambda && G.bindingBody!.isLambda do failure
  let (f, x, F₁) ← withAppArg <| withBindingBodyUnusedName fun f =>
    withBindingBodyUnusedName fun x => do return (f, x, ← delabFormula)
  `(<[ Fix $(⟨f⟩):ident $(⟨x⟩):ident => $F₁ ]>)
```,
  // 4. 지역 함수 처리를 포함한 wpgen의 최종 정의
  "4. 지역 함수 처리를 포함한 wpgen의 최종 정의 1": ```lean
def wpgen (E : Ctx) (t : Trm) : Formula :=
  mkstruct (match t with
  | Trm.val v => wpgenVal v
  | Trm.var x => wpgenVar E x
  | Trm.fun x t₁ => wpgenFun (fun v => wpgen ((x, v) :: E) t₁)
  | Trm.fix f x t₁ => wpgenFix (fun vf v => wpgen ((f, vf) :: (x, v) :: E) t₁)
  | Trm.app _ _ => wpgenApp (isubst E t)
  | Trm.seq t₁ t₂ => wpgenSeq (wpgen E t₁) (wpgen E t₂)
  | Trm.let x t₁ t₂ => wpgenLet (wpgen E t₁) (fun v => wpgen ((x, v) :: E) t₂)
  | Trm.if t₀ t₁ t₂ => wpgenIf (isubst E t₀) (wpgen E t₁) (wpgen E t₂))
```,
  // 5. 함수에 대한 추론을 위한 택틱
  "xfun_spec_lemma": ```lean
theorem xfun_spec_lemma (S : Val → Prop) (H : HProp) (Q : Val → HProp)
    (Fof : Val → Formula) :
    (∀ (vf : Val),
      (∀ (vx : Val) H' Q', (H' ==> Fof vx Q') → Triple (Trm.app vf vx) H' Q') →
      S vf) →
    (∀ vf, S vf → (H ==> Q vf)) →
    H ==> wpgenFun Fof Q := by
  intro M₁ M₂; unfold wpgenFun; xsimpl; intro vf N
  apply M₂; apply M₁; intro vx H' Q' K; rw [← wp_equiv]
  refine himpl_trans_r _ _ _ ?_ K; apply N

local macro "xfun" ppSpace colGt S:term:max : tactic =>
  `(tactic| (xseq_xlet_if_needed; xstruct_if_needed; apply xfun_spec_lemma $S))
```,
  "xfun_nospec_lemma": ```lean
theorem xfun_nospec_lemma (H : HProp) (Q : Val → HProp) (Fof : Val → Formula) :
    (∀ (vf : Val),
       (∀ (vx : Val) H' Q', (H' ==> Fof vx Q') → Triple (Trm.app vf vx) H' Q') →
       (H ==> Q vf)) →
    H ==> wpgenFun Fof Q := by
  intro M; unfold wpgenFun; xsimpl; intro vf N; apply M
  intro vx H' Q' K; rw [← wp_equiv]; refine himpl_trans_r _ _ _ ?_ K; apply N

local macro "xfun" : tactic =>
  `(tactic| (xseq_xlet_if_needed; xstruct_if_needed; apply xfun_nospec_lemma))
```,
  "5. 함수에 대한 추론을 위한 택틱 1": [
재귀 함수를 처리하도록 `xfun`을 일반화한 택틱도 정확히 같은 패턴을 따라 정의할 수 있습니다. 라이브러리 `SLF.LibSepReference`의 `xfun`이 그렇게 정의되어 있어, `xfix_spec_lemma`와 `xfix_nospec_lemma`로 재귀 함수의 지역 정의도 처리합니다.
],
  // 6. 새 wpgen으로 다시 살펴보는 예제
  "6. 새 wpgen으로 다시 살펴보는 예제 1": ```lean
-- Coq의 `Import LibSepReference`: 이 장의 x-택틱이 정의된 섹션 `XTactics`를
-- 여기서 닫으므로, 이 절에서는 `LibSepReference`의 x-택틱(`xwp`, `xfun`,
-- `xapp`, …)이 쓰입니다.
end WPgenRec
end XTactics

namespace WPgenRec
namespace ExampleLocalFunWpgenRec
open DemoPrograms ExampleLocalFunWpgen
```,
  "6. 새 wpgen으로 다시 살펴보는 예제 2": [
여기서부터는 라이브러리 `SLF.LibSepReference`의 x-택틱을 씁니다. 이 장의 x-택틱은 모두 섹션 `XTactics` 안에서 `local`로 정의했으므로, 위의 블록에서 그 섹션을 닫으면 같은 이름의 라이브러리 택틱(`xwp`, `xfun`, `xapp`, …)이 다시 쓰입니다. 라이브러리는 위의 4소절에서 정의한 것과 정확히 같이 함수 본문 안으로 재귀하는 `wpgen`의 정의를 제공하며, 다른 모든 x-택틱도 앞에서와 같되 이 재귀 버전의 `wpgen`에 맞게 정의합니다.
],
  "6. 새 wpgen으로 다시 살펴보는 예제 3": none,
  "triple_incrtwice": ```lean
theorem triple_incrtwice (p : Loc) (n : Int) :
    Triple (Trm.app incrtwice p)
      (p ~~> n)
      (fun _ => p ~~> (n + 2)) := by
  xwp
  xfun (fun (f : Val) => ∀ (m : Int),
    Triple <{ f () }>
      (p ~~> m)
      (fun _ => p ~~> (m + 1))) <;> intro f Hf
  · intro m
    apply Hf -- Hf는 f의 본문에 대한 가설의 이름입니다
    clear Hf
    xapp -- triple_incr를 활용합니다
    xsimpl
  xapp -- Hf를 활용합니다.
  xapp -- Hf를 활용합니다.
  xsimpl; math
```,
  "triple_incrtwice'": ```lean
theorem triple_incrtwice' (p : Loc) (n : Int) :
    Triple (Trm.app incrtwice p)
      (p ~~> n)
      (fun _ => p ~~> (n + 2)) := by
  xwp
  xfun; intro f Hf
  xapp -- Hf를 활용합니다
  xapp -- triple_incr를 활용합니다
  xapp -- Hf를 활용합니다
  xapp -- triple_incr를 활용합니다
  xsimpl; math
```,
  // 7. 지역 재귀 함수에 대한 연습문제
  "forloop": ```lean
def forloop : Val :=
  <{ fun `a `b `f =>
       let `g = (fix_ `g `i =>
          let `c = `i < `b in
          if `c then
            `f `i ;
            let `j = `i + 1 in
            `g `j
          end) in
       `g `a }>
```,
  "연습문제 triple_forloop": body => exercise(stars: 4, name: "triple_forloop", body),
  "7. 지역 재귀 함수에 대한 연습문제 1": [
함수 `forloop`를 검증하세요. 힌트: `xfun`에 `g`의 명세를 넘기세요. 귀납법을 준비하려면 `intro i`, `induction_wf IH : (upto b) i`, `intro Hi`를 차례로 사용하세요. 그 밖에 증명의 한 지점에서는 `math`로 증명한 등식으로 목표를 다시 쓰는 것이 유용합니다.
],
  "triple_forloop": ```lean
theorem triple_forloop (I : Int → HProp) (a b : Int) (f : Val) :
    a ≤ b →
    (∀ i, a ≤ i ∧ i ≤ b →
      Triple (f i)
        (I i)
        (fun _ => I (i + 1))) →
    Triple (forloop a b f)
      (I a)
      (fun _ => I b) := by
  sorry
```,
  "7. 지역 재귀 함수에 대한 연습문제 2": ```lean
end ExampleLocalFunWpgenRec
end WPgenRec
```,
  // 역사적 배경
  "역사적 배경 1": ```lean
end SLF.WPgen
```,
)

#wpgen(..side(ids, parts, tokens: tokens))

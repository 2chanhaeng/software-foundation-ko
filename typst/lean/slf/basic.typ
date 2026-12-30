// Basic: 분리 논리의 기초 증명: 이 판의 몫. 본문은 /common/slf/basic.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/slf/basic.typ": basic
#show: chapter

#let ids = (
  "Basic": <slf-Basic>,
  "첫맛 보기": <slf-Basic--1>,
  "프로그램 파싱": <slf-Basic--1-1>,
  "증가 함수의 명세": <slf-Basic--1-2>,
  "증가 함수의 검증": <slf-Basic--1-3>,
  "반환값이 있는 함수": <slf-Basic--1-4>,
  "분리 논리 연산자": <slf-Basic--2>,
  "두 참조의 증가": <slf-Basic--2-1>,
  "별칭 인자": <slf-Basic--2-2>,
  "참조 두 개를 받아 하나만 증가시키는 함수": <slf-Basic--2-3>,
  "한 참조에서 다른 참조로의 이전": <slf-Basic--2-4>,
  "할당의 명세": <slf-Basic--2-5>,
  "더 큰 내용을 담은 참조의 할당": <slf-Basic--2-6>,
  "할당에 대한 프레임 규칙의 위력": <slf-Basic--2-7>,
  "분리 논리에서의 해제": <slf-Basic--2-8>,
  "참조 읽기와 해제를 한 번에": <slf-Basic--2-9>,
  "비결정성: 무작위 출력 값의 명세": <slf-Basic--2-10>,
  "재귀 함수": <slf-Basic--3>,
  "수학적 팩토리얼 함수의 공리화": <slf-Basic--3-1>,
  "상태가 없는 부분 재귀 함수": <slf-Basic--3-2>,
  "상태가 있는 재귀 함수": <slf-Basic--3-3>,
  "잘못된 명세의 증명 시도": <slf-Basic--3-4>,
  "참조 두 개를 사용하는 재귀 함수": <slf-Basic--3-5>,
  "상태를 사용한 팩토리얼 계산": <slf-Basic--3-6>,
  "요약": <slf-Basic--4>,
  "선택 학습 자료": <slf-Basic--5>,
  "역사적 배경": <slf-Basic--6>,
)

#let tokens = (
  "val": (body: [`Val`], batchim: true, rieul: true),
  "loc": (body: [`Loc`], batchim: true),
  "Z": (body: [`Int`], batchim: false),
  "(r:val)": (body: [`(r : Val)`], batchim: true, rieul: true),
  "(p:loc),": (body: [`(p : Loc),`], batchim: true),
  "val_loc": (body: [`Val.loc`], batchim: true),
  "val_rand": (body: [`Prim.rand`], batchim: false),
  "triple": (body: [`Triple`], batchim: true, rieul: true),
  "hprop": (body: [`HProp`], batchim: true),
  "heap": (body: [`Heap`], batchim: true),
  "heap→Prop": (body: [`Heap → Prop`], batchim: true),
  "\\∃": (body: [`\exists`], batchim: false),
  "⇒": (body: [`=>`], batchim: false),
  "triple_factorec'": (body: [`triple_factorec`], batchim: true),
  "Lemma": (body: [`theorem`], batchim: true),
  "Parameter": (body: [`axiom`], batchim: true),
  "example_let": (body: [`exampleLet`], batchim: true),
  "(example_let": (body: [`(exampleLet`], batchim: true),
  "inplace_double": (body: [`inplaceDouble`], batchim: true, rieul: true),
  "incr_two": (body: [`incrTwo`], batchim: false),
  "(incr_two": (body: [`(incrTwo`], batchim: false),
  "aliased_call": (body: [`aliasedCall`], batchim: true, rieul: true),
  "ref_greater": (body: [`refGreater`], batchim: false),
  "get_and_free": (body: [`getAndFree`], batchim: false),
  "two_dice": (body: [`twoDice`], batchim: false),
  "repeat_incr": (body: [`repeatIncr`], batchim: false),
  "step_transfer": (body: [`stepTransfer`], batchim: false),
  "factoimp_aux": (body: [`factoimpAux`], batchim: false),
  "fun r ⇒ \\[r = 2*n]": (body: [`fun r => \[r = ↑(2 * n)]`], batchim: true),
  "fun r ⇒ \\[r = n+1]": (body: [`fun r => \[r = ↑(n + 1)]`], batchim: true),
  "0 ≤ m < n": (body: [`0 ≤ m ∧ m < n`], batchim: true),
  "0 ≤ i ≤ n": (body: [`0 ≤ i ∧ i ≤ n`], batchim: true),
  "intros m. induction_wf IH: ...": (body: [`intro m; induction_wf IH : ...`], batchim: true),
)

#let parts = (
  // Basic
  "Basic 1": ```lean
-- Lean에는 Coq의 `Implicit Types`가 없으므로, 아래의 바인더는 모두 타입을 적습니다.
namespace SLF.Basic

open SLF.TLC SLF.LibSepFmap SLF.LibSepVar SLF.LibSepReference
open scoped SLF.LibSepSimpl
open SLF.LibSepReference.DemoPrograms
```,
  // 첫맛 보기
  // 프로그램 파싱
  "프로그램 파싱 1": [
Lean에서는 이에 대응하는 프로그램을 아래와 같이 기술합니다. 여기서 정의하는 함수의 이름은 `incr`이고, 타입은 `Val`입니다. 이 타입은 프레임워크가 정의합니다. 모든 변수 이름 앞에 역따옴표 기호가 붙어 있음을 눈여겨보세요(#raw("`p")는 Lean의 이름 리터럴 문법을 빌린 것입니다). 이렇게 표기하면 프로그램 변수와 Lean 상수가 서로 충돌하지 않습니다.
],
  "incr": ```lean
def incr : Val :=
  <{ fun `p =>
       let `n = !`p in
       let `m = `n + 1 in
       `p := `m }>
```,
  // 증가 함수의 명세
  "triple_incr": ```lean
theorem triple_incr (p : Loc) (n : Int) :
    Triple <{ incr p }>
      (p ~~> n)
      (fun _ => (p ~~> (n + 1))) := by
```,
  "증가 함수의 명세 1": [
이 과정에서는 `p ~~> (n+1)`처럼 `n+1`을 괄호로 감싸 씁니다. Lean의 표기법에서는 `~~>`가 `+`보다 약하게 결합하므로 괄호가 없어도 `p ~~> n+1`은 `p ~~> (n+1)`로 파싱되지만, 괄호가 있으면 읽기가 쉽습니다.
],
  // 증가 함수의 검증
  "증가 함수의 검증 1": none,
  "증가 함수의 검증 2": ```lean
  xwp
```,
  "증가 함수의 검증 3": [
증명 의무(proof obligation)는 `PRE` `H` `CODE` `F` `POST` `Q` 꼴의 사용자 정의 표기법으로 표시됩니다. `CODE` 부분에서 `incr`의 본문을 어느 정도 알아볼 수 있을 것입니다. Lean은 안쪽 `Let`이 묶는 변수도 바깥쪽과 같은 이름 `v`로 표시합니다. 안쪽 본문은 바깥쪽 `v`를 쓰지 않으므로 헷갈릴 일이 없기 때문입니다. 실제로 역따옴표 `‵`를 무시하고 바깥쪽 `v`를 `n`으로, 안쪽 `v`를 `m`으로 알파 이름 바꾸기를 하면, `CODE` 부분은 다음과 같이 읽힙니다.
],
  "증가 함수의 검증 4": code-role("display")[```lean
<[ Let n := App !p in
   Let m := App (n + 1) in
   App (p := m) ]>
```],
  "증가 함수의 검증 5": ```lean
  xapp
```,
  "증가 함수의 검증 6": ```lean
  xapp
```,
  "증가 함수의 검증 7": ```lean
  xapp
```,
  "증가 함수의 검증 8": ```lean
  xsimpl
```,
  "증가 함수의 검증 9": [
이로써 증가 함수에 대한 형식적 명세를 확립하는 보조정리 `triple_incr`의 검증이 끝났습니다. Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로 Coq 판처럼 이 보조정리를 `Hint Resolve`로 등록할 수는 없습니다. 다만 이 장에서는 속성(attribute)을 이용해 어느 정도 대체합니다. 다른 함수로 넘어가기 전에, 아래의 명령으로 보조정리 `triple_incr`에 속성 `triple`을 붙입니다. 나중에 `incr`에 대한 호출이 들어 있는 함수를 검증할 때, `xapp` 택틱이 이 속성이 붙은 보조정리 `triple_incr`를 자동으로 찾아 쓸 수 있게 됩니다.
],
  "증가 함수의 검증 10": ```lean
attribute [triple] triple_incr
```,
  "증가 함수의 검증 11": [
명세에서 구문상의 잡음을 최소화하기 위해, Lean의 강제 변환(coercion) 메커니즘을 활용합니다. 구체적으로, 명세를 `Triple <{ incr p }> ...` 꼴로 쓰는 대신 `Triple (incr p) ...` 꼴로, 즉 괄호만 써서 적습니다. #link(<slf-Rules>)[Rules] 장에서 더 자세히 설명할 강제 변환 메커니즘(`Val`에 대한 `CoeFun` 인스턴스) 덕분에, Lean은 "프로그램 값" `incr`가 인자 `p`에 적용된 것을 보면 이를 자동으로 `incr`를 `p`에 대해 부르는 "프로그램 함수 호출"로 해석합니다. 따라서 증가 함수의 명세는 다음과 같이 쓸 수 있습니다.
],
  "triple_incr'": ```lean
theorem triple_incr' (p : Loc) (n : Int) :
    Triple (incr p)
      (p ~~> n)
      (fun _ => (p ~~> (n + 1))) := by
  -- 강제 변환은 목표에 `↑`로 표시됩니다. 강제 변환 함수를 그대로 보려면
  -- `set_option pp.coercions false`를 쓰세요.
  xwp; xapp; xapp; xapp; xsimpl
```,
  // 반환값이 있는 함수
  "example_let": ```lean
def exampleLet : Val :=
  <{ fun `n =>
      let `a = `n + 1 in
      let `b = `n - 1 in
      `a + `b }>
```,
  "반환값이 있는 함수 1": [
Lean판에서는 이 등식을 `r = ↑(2 * n)`으로 씁니다. 여기서 `↑`는 정수 값 `2 * n`을 프로그래밍 언어에서 그에 대응하는 `Val` 타입의 정수 값 `Val.int (2 * n)`으로 옮겨 주는 강제 변환입니다. 이 `↑`는 생략할 수 없습니다. 생략하면 Lean은 `2 * n`을 `Val` 타입의 곱셈으로 읽으려 하다가 실패합니다. 강제 변환이 무엇인지 모른다면 이 문단은 그냥 무시해도 됩니다.
],
  "triple_example_let": ```lean
theorem triple_example_let (n : Int) :
    Triple (exampleLet n)
      \[]
      (fun r => \[r = ↑(2 * n)]) := by
```,
  "반환값이 있는 함수 2": [
증명 스크립트는 앞의 것과 꽤 비슷합니다. `xwp`로 증명을 시작하고, `xapp`으로 기호 실행을 수행하며, `xsimpl`로 함축을 단순화합니다. 마지막으로, 계산된 식 `(n + 1) + (n - 1)`이 명세된 결과, 즉 `2 * n`과 같은지 확인해야 합니다. 이 등식을 증명하기 위해 택틱 `math`를 호출합니다. `math`는 TLC 라이브러리의 같은 이름의 택틱을 Lean으로 옮긴 것으로, 모듈 `SLF.TLC`가 제공합니다. (기술적으로 말하면 `math`는 Lean의 택틱 `lia`를 감싼 것입니다. `lia`를 부르기 전에 `↑a = ↑b` 꼴의 `Val` 등식을 정수 등식 `a = b`로 바꾸고 `downto` 같은 정의를 펼치며, Coq의 `lia`처럼 곱도 다항식으로 정규화하게 합니다.)
],
  "반환값이 있는 함수 3": ```lean
  xwp; xapp; xapp; xapp; xsimpl; math
```,
  "연습문제 triple_quadruple": body => exercise(stars: 1, name: "triple_quadruple", body),
  "quadruple": ```lean
def quadruple : Val :=
  <{ fun `n =>
       let `m = `n + `n in
       `m + `m }>
```,
  "반환값이 있는 함수 4": ```lean
--  여기를 채우세요
```,
  "연습문제 triple_inplace_double": body => exercise(stars: 2, name: "triple_inplace_double", body),
  "inplace_double": ```lean
def inplaceDouble : Val :=
  <{ fun `p =>
       let `n = !`p in
       let `m = `n + `n in
       `p := `m }>
```,
  "반환값이 있는 함수 5": ```lean
--  여기를 채우세요
```,
  "반환값이 있는 함수 6": none,
  // 분리 논리 연산자
  // 두 참조의 증가
  "incr_two": ```lean
def incrTwo : Val :=
  <{ fun `p `q =>
       incr `p;
       incr `q }>
```,
  "triple_incr_two": ```lean
theorem triple_incr_two (p q : Loc) (n m : Int) :
    Triple (incrTwo p q)
      (p ~~> n \* q ~~> m)
      (fun _ => p ~~> (n + 1) \* q ~~> (m + 1)) := by
  xwp; xapp; xapp; xsimpl
```,
  "두 참조의 증가 1": [
함수 `incrTwo`는 이 장의 뒷부분에서 사용할 것이므로, 명세 `triple_incr_two`에 속성 `triple`을 붙여 둡니다.
],
  "두 참조의 증가 2": ```lean
attribute [triple] triple_incr_two
```,
  // 별칭 인자
  "aliased_call": ```lean
def aliasedCall : Val :=
  <{ fun `p =>
       incrTwo `p `p }>
```,
  "triple_aliased_call": [
#code-role("error")[```lean
theorem triple_aliased_call (p : Loc) (n : Int) :
    Triple (aliasedCall p)
      (p ~~> n)
      (fun _ => p ~~> (n + 2)) := by
  xwp; xapp
```]

#output(severity: "error", ```
unsolved goals
p : Loc
n : Int
⊢ \[] ==> p ~~> ↑?m.39 \* ((fun x => p ~~> ↑(n + 1) \* p ~~> ↑(?m.39 + 1)) \--* fun x => p ~~> ↑(n + 2))
```)
],
  "별칭 인자 1": none,
  "triple_incr_two_aliased": ```lean
theorem triple_incr_two_aliased (p : Loc) (n : Int) :
    Triple (incrTwo p p)
      (p ~~> n)
      (fun _ => p ~~> (n + 2)) := by
  xwp; xapp; xapp; xsimpl; math
```,
  "별칭 인자 2": ```lean
theorem triple_aliased_call (p : Loc) (n : Int) :
    Triple (aliasedCall p)
      (p ~~> n)
      (fun _ => p ~~> (n + 2)) := by
  xwp; xapp triple_incr_two_aliased; xsimpl
```,
  // 참조 두 개를 받아 하나만 증가시키는 함수
  "incr_first": ```lean
def incrFirst : Val :=
  <{ fun `p `q =>
       incr `p }>
```,
  "triple_incr_first": ```lean
theorem triple_incr_first (p q : Loc) (n m : Int) :
    Triple (incrFirst p q)
      (p ~~> n \* q ~~> m)
      (fun _ => p ~~> (n + 1) \* q ~~> m) := by
  xwp; xapp; xsimpl
```,
  "triple_incr_first'": ```lean
theorem triple_incr_first' (p q : Loc) (n : Int) :
    Triple (incrFirst p q)
      (p ~~> n)
      (fun _ => p ~~> (n + 1)) := by
  xwp; xapp; xsimpl
```,
  "triple_incr_first_derived": ```lean
theorem triple_incr_first_derived (p q : Loc) (n m : Int) :
    Triple (incrFirst p q)
      (p ~~> n \* q ~~> m)
      (fun _ => p ~~> (n + 1) \* q ~~> m) := by
  xapp triple_incr_first'; xsimpl
```,
  // 한 참조에서 다른 참조로의 이전
  "transfer": ```lean
def transfer : Val :=
  <{ fun `p `q =>
       let `n = !`p in
       let `m = !`q in
       let `s = `n + `m in
       `p := `s;
       `q := 0 }>
```,
  "연습문제 triple_transfer": body => exercise(stars: 1, name: "triple_transfer", body),
  "한 참조에서 다른 참조로의 이전 1": ```lean
--  여기를 채우세요
```,
  "연습문제 triple_transfer_aliased": body => exercise(stars: 1, name: "triple_transfer_aliased", body),
  "한 참조에서 다른 참조로의 이전 2": ```lean
--  여기를 채우세요
```,
  // 할당의 명세
  "triple_ref": ```lean
axiom triple_ref (v : Val) :
  Triple <{ ref v }>
    \[]
    (fun r => \exists p, \[r = Val.loc p] \* p ~~> v)
```,
  "할당의 명세 1": [
함수가 포인터를 반환할 때마다 `fun r => \exists p, \[r = Val.loc p] \* H` 꼴의 패턴이 나타납니다. 자주 나오는 이 패턴을 간결하게 쓰기 위해 전용 표기법 `funloc p => H`를 씁니다. 이 표기법은 `SLF.LibSepReference`에 이미 정의되어 있으므로(같은 표기법을 다시 선언하면 구문이 모호해집니다), 아래 블록은 그 정의를 보여 주기만 합니다.
],
  "할당의 명세 2": code-role("display")[```lean
-- `SLF.LibSepReference`에 정의되어 있는 표기법
scoped macro "funloc " p:ident " => " H:term : term =>
  `(fun (r : Val) => \exists $p:ident, \[r = Val.loc $p] \* $H)
```],
  "triple_ref'": ```lean
axiom triple_ref' (v : Val) :
  Triple <{ ref v }>
    \[]
    (funloc p => p ~~> v)
```,
  "할당의 명세 3": [
이 과정에서 설명하는 것과 비슷한 기법을 활용하는 Coq용 도구 CFML은 타입클래스를 이용해 `funloc` 표기법을 모든 반환 타입으로 일반화합니다. 여기서는 타입클래스에 따르는 기술적인 어려움을 피하기 위해 일반적인 표현 방식을 택하지 않고, 반환 타입이 위치인 경우에 특화된 `funloc` 표기법을 활용합니다. 다른 타입에 대해서는 결과 값을 명시적으로 양화하면 됩니다.
],
  // 더 큰 내용을 담은 참조의 할당
  "ref_greater": ```lean
def refGreater : Val :=
  <{ fun `p =>
       let `n = !`p in
       let `m = `n + 1 in
       ref `m }>
```,
  "더 큰 내용을 담은 참조의 할당 1": [
`refGreater`의 사전 조건은 셀 `p ~~> n`이 존재한다고 단언합니다. 사후 조건은 두 셀 `p ~~> n`과 `q ~~> (n+1)`이 존재한다고 단언하며, 여기서 `q`는 함수가 반환한 위치를 나타냅니다. 따라서 사후 조건은 `funloc q => p ~~> n \* q ~~> (n+1)`이라고 쓰며, 이는 `fun (r : Val) => \exists q, \[r = Val.loc q] \* p ~~> n \* q ~~> (n+1)`의 약칭입니다. 내부 추상 구문 트리에서 연산 `ref`의 이름은 `Prim.ref`이지만, 아래 증명의 목표에서는 역정교화기(delaborator)가 이것을 프로그램 구문의 `ref`로 되돌려 보여 줍니다.
],
  "triple_ref_greater": ```lean
theorem triple_ref_greater (p : Loc) (n : Int) :
    Triple (refGreater p)
      (p ~~> n)
      (funloc q => p ~~> n \* q ~~> (n + 1)) := by
  xwp; xapp; xapp; xapp; intro q; xsimpl; rfl
```,
  "연습문제 triple_ref_greater_abstract": body => exercise(stars: 2, name: "triple_ref_greater_abstract", body),
  "더 큰 내용을 담은 참조의 할당 2": ```lean
--  여기를 채우세요
```,
  // 할당에 대한 프레임 규칙의 위력
  "할당에 대한 프레임 규칙의 위력 1": code-role("display")[```lean
axiom triple_ref' (v : Val) :
  Triple <{ ref v }>
    \[]
    (funloc p => p ~~> v)
```],
  "triple_ref_with_frame": ```lean
axiom triple_ref_with_frame (p' : Loc) (v' : Val) (v : Val) :
  Triple <{ ref v }>
    (p' ~~> v')
    (funloc p => p ~~> v \* p' ~~> v')
```,
  // 분리 논리에서의 해제
  "succ_using_incr_attempt": ```lean
def succUsingIncrAttempt :=
  <{ fun `n =>
       let `p = ref `n in
       incr `p;
       ! `p }>
```,
  "triple_succ_using_incr_attempt": [
#code-role("error")[```lean
theorem triple_succ_using_incr_attempt (n : Int) :
    Triple (succUsingIncrAttempt n)
      \[]
      (fun r => \[r = ↑(n + 1)]) := by
  xwp; xapp; intro p; xapp; xapp; xsimpl
  · rfl
```]

#output(severity: "error", ```
unsolved goals
n : Int
p : Loc
⊢ p ~~> ↑(n + 1) ==> \[]
```)
],
  "triple_succ_using_incr_attempt'": ```lean
theorem triple_succ_using_incr_attempt' (n : Int) :
    Triple (succUsingIncrAttempt n)
      \[]
      (fun r => \[r = ↑(n + 1)] \* \exists p, (p ~~> (n + 1))) := by
  xwp; xapp; intro p; xapp; xapp; xsimpl
  · rfl
```,
  "succ_using_incr": ```lean
def succUsingIncr :=
  <{ fun `n =>
       let `p = ref `n in
       incr `p;
       let `x = !`p in
       free `p;
       `x }>
```,
  "triple_succ_using_incr": ```lean
theorem triple_succ_using_incr (n : Int) :
    Triple (succUsingIncr n)
      \[]
      (fun r => \[r = ↑(n + 1)]) := by
  xwp; xapp; intro p; xapp; xapp
  xapp -- free p 호출에 대한 추론
  xval -- r이라고 이름 붙인 반환값에 대한 추론
  xsimpl; rfl
```,
  // 참조 읽기와 해제를 한 번에
  "get_and_free": ```lean
def getAndFree : Val :=
  <{ fun `p =>
      let `v = ! `p in
      free `p;
      `v }>
```,
  "연습문제 triple_get_and_free": body => exercise(stars: 2, name: "triple_get_and_free", body),
  "triple_get_and_free": ```lean
theorem triple_get_and_free (p : Loc) (v : Val) :
    Triple (getAndFree p)
      (p ~~> v)
      (fun r => \[r = v]) := by
  sorry
```,
  "참조 읽기와 해제를 한 번에 1": ```lean
attribute [triple] triple_get_and_free
```,
  // 비결정성: 무작위 출력 값의 명세
  "triple_rand": ```lean
axiom triple_rand (n : Int) :
  n > 0 →
  Triple (Prim.rand n)
    \[]
    (fun r => \exists m, \[r = Val.int m] \* \[0 ≤ m ∧ m < n])
```,
  "two_dice": ```lean
def twoDice : Val :=
  <{ fun `u =>
      let `n1 = Prim.rand 6 in
      let `n2 = Prim.rand 6 in
      let `s = `n1 + `n2 in
      `s + 2 }>
```,
  "연습문제 triple_two_dice": body => exercise(stars: 2, name: "triple_two_dice", optional: true, body),
  "triple_two_dice": ```lean
theorem triple_two_dice :
    Triple <{ twoDice () }>
      \[]
      (fun r => \exists n, \[r = Val.int n] \* \[2 ≤ n ∧ n ≤ 12]) := by
  sorry
```,
  // 재귀 함수
  "재귀 함수 1": none,
  // 수학적 팩토리얼 함수의 공리화
  "수학적 팩토리얼 함수의 공리화 1": [
다음 예제는 팩토리얼 함수를 평가하는 프로그램입니다. 이 함수를 명세하기 위해, 수학적 팩토리얼 함수를 Lean에서 공리화한 `facto`를 생각합니다. 나중에 다른 파일에서 참조할 수 있도록 이 공리화를 네임스페이스 `Facto` 안에 넣어 둡니다.
],
  "facto": ```lean
namespace Facto

axiom facto : Int → Int
```,
  "facto_init": ```lean
axiom facto_init (n : Int) :
  0 ≤ n ∧ n ≤ 1 →
  facto n = 1

axiom facto_step (n : Int) :
  n ≥ 1 →
  facto n = n * (facto (n - 1))
```,
  "facto_succ": ```lean
theorem facto_succ (i : Int) :
    i ≥ 0 →
    facto (i + 1) = (i + 1) * facto i := by
  intro Hi; rewrite [facto_step (i + 1)]; congr 1; congr 1; math; math

end Facto

open Facto
```,
  // 상태가 없는 부분 재귀 함수
  "factorec": ```lean
def factorec : Val :=
  <{ fix `f `n =>
       let `b = `n <= 1 in
       if `b
         then 1
         else let `x = `n - 1 in
              let `y = `f `x in
              `n * `y }>
```,
  "triple_factorec": ```lean
theorem triple_factorec :
    ∀ (n : Int),
    n ≥ 0 →
    Triple (factorec n)
      \[]
      (fun r => \[r = facto n]) := by
```,
  "상태가 없는 부분 재귀 함수 1": none,
  "상태가 없는 부분 재귀 함수 2": [
재귀 호출에 쓸 귀납 가설을 얻기 위해 `n`에 대한 귀납법으로 증명을 설정합니다. 택틱 `induction_wf`는 정초 귀납법을 설정하는 데 도움을 줍니다. 이 택틱은 TLC 라이브러리의 같은 이름의 택틱을 옮긴 것으로, 모듈 `SLF.TLC`가 제공합니다. 사용법은 `induction_wf IH : R x`이며, 여기서 `R`은 정초 관계를, `x`는 변수의 이름을, `IH`는 귀납 가설에 붙일 이름을 나타냅니다.
],
  "상태가 없는 부분 재귀 함수 3": ```lean
  intro n; induction_wf IH : (downto 0) n
```,
  "상태가 없는 부분 재귀 함수 4": ```lean
  unfold downto at IH -- 선택 사항
```,
  "상태가 없는 부분 재귀 함수 5": ```lean
  intro Hn; xwp
```,
  "상태가 없는 부분 재귀 함수 6": ```lean
  xapp
```,
  "상태가 없는 부분 재귀 함수 7": [
원래 프로그램에서 `n ≤ 1`을 평가한 결과는 불리언 값 `decide (n ≤ 1)`로 기술되며, 이 값은 `CODE` 부분에서 `If_` 뒤에 나타납니다. `decide`는 결정 가능한(decidable) 명제를 `Bool`로 바꾸는 Lean 코어 라이브러리의 함수입니다. 이런 변환 함수를 사용하면 `xapp` 호출 뒤에 치환을 자동으로 수행하는 과정이 크게 단순해집니다. 다음으로 검사 `n ≤ 1`에 대해 경우 분석을 수행합니다.
],
  "상태가 없는 부분 재귀 함수 8": ```lean
  xif
```,
  "상태가 없는 부분 재귀 함수 9": ```lean
  · intro C
```,
  "상태가 없는 부분 재귀 함수 10": ```lean
    xval; xsimpl
```,
  "상태가 없는 부분 재귀 함수 11": ```lean
    rewrite [facto_init]; math; math
```,
  "상태가 없는 부분 재귀 함수 12": ```lean
  · intro C
```,
  "상태가 없는 부분 재귀 함수 13": ```lean
    xapp
```,
  "상태가 없는 부분 재귀 함수 14": ```lean
    xapp
```,
  "상태가 없는 부분 재귀 함수 15": ```lean
    · math
```,
  "상태가 없는 부분 재귀 함수 16": ```lean
    · math
```,
  "상태가 없는 부분 재귀 함수 17": ```lean
    xapp
```,
  "상태가 없는 부분 재귀 함수 18": ```lean
    xsimpl; rewrite [facto_step n]; math; math
```,
  // 상태가 있는 재귀 함수
  "repeat_incr": ```lean
def repeatIncr : Val :=
  <{ fix `f `p `m =>
       let `b = `m > 0 in
       if `b then
         incr `p;
         let `x = `m - 1 in
         `f `p `x
       end }>
```,
  "triple_repeat_incr": ```lean
theorem triple_repeat_incr :
    ∀ (m n : Int) (p : Loc),
    m ≥ 0 →
    Triple (repeatIncr p m)
      (p ~~> n)
      (fun _ => p ~~> (n + m)) := by
```,
  "연습문제 triple_repeat_incr": body => exercise(stars: 2, name: "triple_repeat_incr", body),
  "상태가 있는 재귀 함수 1": ```lean
  sorry
```,
  "triple_repeat_incr'": [
#code-role("error")[```lean
theorem triple_repeat_incr' :
    ∀ (p : Loc) (n m : Int),
    m ≥ 0 →
    Triple (repeatIncr p m)
      (p ~~> n)
      (fun _ => p ~~> (n + m)) := by
  -- 먼저 모든 변수와 가설을 도입합니다.
  intro p n m Hm
  -- 재귀 과정에서 일정하지 않은 변수와 가설을 일반화합니다.
  revert n Hm
  -- 귀납법을 설정합니다.
  induction_wf IH : (downto 0) m; unfold downto at IH
  -- 일반화했던 가설들을 다시 도입합니다.
  intro n Hm
```]

#output(severity: "error", ```
unsolved goals
p : Loc
m : Int
IH : ∀ (y : Int), 0 ≤ y ∧ y < m → ∀ (n : Int), y ≥ 0 → Triple <{ repeatIncr p y }> (p ~~> ↑n) fun x => p ~~> ↑(n + y)
n : Int
Hm : m ≥ 0
⊢ Triple <{ repeatIncr p m }> (p ~~> ↑n) fun x => p ~~> ↑(n + m)
```)
],
  "상태가 있는 재귀 함수 2": [
Lean의 `theorem`은 끝내지 않은 채로 둘 수 없으므로, 위의 블록에 증명 시도 전체를 담았습니다. 그 단계를 차례로 살펴봅시다. 먼저 모든 변수와 가설을 도입합니다.
],
  "상태가 있는 재귀 함수 3": none,
  "상태가 있는 재귀 함수 4": [
다음으로, 재귀 과정에서 일정하지 않은 변수와 가설을 Lean의 택틱 `revert`를 사용해 일반화합니다. 이 택틱은 TLC의 택틱 `gen`에 해당합니다.
],
  "상태가 있는 재귀 함수 5": none,
  "상태가 있는 재귀 함수 6": none,
  "상태가 있는 재귀 함수 7": none,
  "상태가 있는 재귀 함수 8": none,
  // 잘못된 명세의 증명 시도
  "triple_repeat_incr_incorrect": [
#code-role("error")[```lean
theorem triple_repeat_incr_incorrect :
    ∀ (p : Loc) (n m : Int),
    Triple (repeatIncr p m)
      (p ~~> n)
      (fun _ => p ~~> (n + m)) := by
  intro p n m; revert n; induction_wf IH : (downto 0) m; unfold downto at IH
  intro n; xwp; xapp; xif <;> intro C
  · -- 'then' 분기에서: m > 0
    xapp; xapp; xapp
    · math
    xsimpl; math
  · -- 'else' 분기에서: m ≤ 0
    xval
    xsimpl
```]

#output(severity: "error", ```
unsolved goals
case refine_2.e_v
p : Loc
m : Int
IH : ∀ (y : Int), 0 ≤ y ∧ y < m → ∀ (n : Int), Triple <{ repeatIncr p y }> (p ~~> ↑n) fun x => p ~~> ↑(n + y)
n : Int
C : ¬m > 0
⊢ ↑n = ↑(n + m)
```)
],
  "잘못된 명세의 증명 시도 1": [
`xval`을 마친 시점에서 우리는 현재 상태 `p ~~> n`이 사후 조건 `p ~~> (n + m)`과 일치함을 정당화하라는 요구를 받는데, 이는 `n = n + m`을 증명하는 것과 같습니다. 위 블록의 마지막 `xsimpl`이 남기는 목표가 바로 이 등식이며, 위의 출력에서는 `Val` 값 사이의 등식 `↑n = ↑(n + m)`으로 나타납니다.
],
  "잘못된 명세의 증명 시도 2": none,
  "max_l": ```lean
theorem max_l (n m : Int) :
    n ≥ m →
    max n m = n := by
  intros; rw [Int.max_def]; split <;> math

theorem max_r (n m : Int) :
    n ≤ m →
    max n m = m := by
  intros; rw [Int.max_def]; split <;> math
```,
  "연습문제 triple_repeat_incr'": body => exercise(stars: 2, name: "triple_repeat_incr'", optional: true, body),
  "잘못된 명세의 증명 시도 3": ```lean
theorem triple_repeat_incr' :
    ∀ (p : Loc) (n m : Int),
    Triple (repeatIncr p m)
      (p ~~> n)
      (fun _ => p ~~> (n + max 0 m)) := by
  sorry
```,
  // 참조 두 개를 사용하는 재귀 함수
  "step_transfer": ```lean
def stepTransfer :=
  <{ fix `f `p `q =>
       let `m = !`q in
       let `b = `m > 0 in
       if `b then
         incr `p;
         decr `q;
         `f `p `q
       end }>
```,
  "triple_step_transfer": ```lean
theorem triple_step_transfer :
    ∀ (p q : Loc) (n m : Int),
    m ≥ 0 →
    Triple (stepTransfer p q)
      (p ~~> n \* q ~~> m)
      (fun _ => p ~~> (n + m) \* q ~~> 0) := by
```,
  "연습문제 triple_step_transfer": body => exercise(stars: 2, name: "triple_step_transfer", body),
  "참조 두 개를 사용하는 재귀 함수 1": ```lean
  sorry
```,
  // 상태를 사용한 팩토리얼 계산
  "factoimp_aux": ```lean
def factoimpAux : Val :=
  <{ fix `f `r `i `n =>
       let `b = `i < `n in
       if `b then
         let `j = `i + 1 in
         let `s = !`r in
         let `p = `s * `j in
         `r := `p;
         `f `r `j `n
       end }>

def factoimp : Val :=
  <{ fun `n =>
       let `r = ref 1 in
       factoimpAux `r 1 `n;
       let `m = !`r in
       free `r;
       `m }>
```,
  "연습문제 triple_factoimp_aux": body => exercise(stars: 3, name: "triple_factoimp_aux", body),
  "triple_factoimp_aux": ```lean
theorem triple_factoimp_aux :
    ∀ (r : Loc) (i n : Int),
    0 ≤ i ∧ i ≤ n →
    Triple (factoimpAux r i n)
      (r ~~> facto i)
      (fun _ => r ~~> facto n) := by
  intro r i n; induction_wf IH : (upto n) i; intro Hn
  sorry
```,
  "연습문제 triple_factoimp": body => exercise(stars: 3, name: "triple_factoimp", body),
  "triple_factoimp": ```lean
theorem triple_factoimp (n : Int) :
    n ≥ 1 →
    Triple (factoimp n)
      \[]
      (fun r => \[r = facto n]) := by
  sorry
```,
  // 요약
  "요약 1": [
증명 스크립트에서는 x-택틱 외에도 Lean의 표준 택틱과, TLC 라이브러리의 택틱을 옮긴 모듈 `SLF.TLC`의 택틱을 활용합니다. 이 장에서는 다음과 같은 택틱을 사용했습니다.
],
  "요약 2": [
- 수학적 목표를 증명하기 위한 `lia`의 변형인 `math`(`SLF.TLC`),
- 정초 귀납법에 의한 증명을 설정하는 `induction_wf`(`SLF.TLC`),
- 귀납법을 위해 변수를 일반화하는 `revert`(TLC의 `gen`에 해당하는 Lean의 택틱).
],
  // 선택 학습 자료
  "triple_factoimp_aux_zero": ```lean
theorem triple_factoimp_aux_zero (r : Loc) (i n : Int) :
    i = 1 →
    n = 0 →
    Triple (factoimpAux r i n)
      (r ~~> facto i)
      (fun _ => r ~~> facto n) := by
  intro Hi Hn
  xwp; xapp; xif <;> intro C
```,
  "선택 학습 자료 1": ```lean
  · exfalso; math
```,
  "triple_factoimp_zero": ```lean
  · xval; xsimpl; subst_vars
    rewrite [facto_init 1 (by math)]
    rewrite [facto_init 0 (by math)]; rfl

theorem triple_factoimp_zero (n : Int) :
    n = 0 →
    Triple (factoimp n)
      \[]
      (fun r => \[r = facto n]) := by
  intro Hn; xwp; xapp; intro r
```,
  "선택 학습 자료 2": ```lean
  xapp triple_factoimp_aux_zero
  · math
  · math
  · rw [facto_init]; math
  xapp; xapp; xval; xsimpl; rfl
```,
  "연습문제 triple_factoimp_aux'": body => exercise(stars: 4, name: "triple_factoimp_aux'", body),
  "선택 학습 자료 3": [
`n = 0`인 경우까지 고려하도록 완화한 사전 조건에 맞게 `triple_factoimp_aux`의 증명을 다듬으세요. 힌트: 경우 분석을 수행하려면 `rcases Hn with ⟨_, _⟩ | _`를 사용하세요.
],
  "triple_factoimp_aux'": ```lean
theorem triple_factoimp_aux' :
    ∀ (r : Loc) (i n : Int),
    (i = 1 ∧ n = 0) ∨ (0 ≤ i ∧ i ≤ n) →
    Triple (factoimpAux r i n)
      (r ~~> facto i)
      (fun _ => r ~~> facto n) := by
  intro r i n; induction_wf IH : (upto n) i; intro Hn
  sorry
```,
  "연습문제 triple_factoimp'": body => exercise(stars: 4, name: "triple_factoimp'", body),
  "선택 학습 자료 4": [
`n = 0`인 경우까지 고려하도록 완화한 사전 조건에 맞게 `triple_factoimp`의 증명을 다듬으세요. 힌트: `n`이 0인지 아닌지에 대해 경우 분석을 하려면 택틱 `by_cases h : n = 0`을 사용하세요. 다만 중복을 피하기 위해 경우 분석은 증명에서 가능한 한 늦게 수행하도록 하세요.
],
  "triple_factoimp'": ```lean
theorem triple_factoimp' (n : Int) :
    n ≥ 0 →
    Triple (factoimp n)
      \[]
      (fun r => \[r = facto n]) := by
  sorry
```,
  // 역사적 배경
  "역사적 배경 1": [
이 파일에서 소개한 분리 논리 명세와 x-택틱을 사용한 증명 스크립트는 주로 Arthur Charguéraud가 개발한 Coq용 도구 CFML(2010\-2023)에서 직접 가져와 고친 것이며, Lean판은 그것을 Lean으로 옮긴 것입니다. 분리 논리 술어의 표기법은 Ynot 프로젝트 #link(<slf-Bib-Chlipala-et_al_2009>)[\[Chlipala et al 2009\]]에서 도입한 표기법에서 직접 영감을 받았습니다. 참고 문헌은 #link(<slf-Bib>)[Bib] 장을 보세요.
],
  "역사적 배경 2": ```lean
end SLF.Basic
```,
  // 이 장보다 나중에 이 판에 들어온 장으로 가는 링크
  "링크 slf-WPgen": body => link(<slf-WPgen>, body),
  "링크 slf-Rules": body => link(<slf-Rules>, body),
  "링크 slf-Affine": body => link(<slf-Affine>, body),
  "링크 slf-Bib-Burstall-1972": body => link(<slf-Bib-Burstall-1972>, body),
  "링크 slf-Bib-Ishtiaq-and_O_27_Hearn_2001": body => link(<slf-Bib-Ishtiaq-and_O_27_Hearn_2001>, body),
  "링크 slf-Bib-O_27_Hearn-and_Pym_1999": body => link(<slf-Bib-O_27_Hearn-and_Pym_1999>, body),
  "링크 slf-Bib-O_27_Hearn_2c_-Reynolds_2c__and_Yang_2001": body => link(<slf-Bib-O_27_Hearn_2c_-Reynolds_2c__and_Yang_2001>, body),
  "링크 slf-Bib-Reynolds-2002": body => link(<slf-Bib-Reynolds-2002>, body),
)

#basic(..side(ids, parts, tokens: tokens))

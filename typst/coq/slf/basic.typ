// Basic: 분리 논리의 기초 증명: 이 판의 몫. 본문은 /common/slf/basic.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/slf/basic.typ": basic
#show: chapter
#let linked = link-table(read("basic.links.tsv"))

#let ids = (
  "Basic": <slf-Basic>,
  "첫맛 보기": <slf-Basic-lab13>,
  "프로그램 파싱": <slf-Basic-lab14>,
  "증가 함수의 명세": <slf-Basic-lab15>,
  "증가 함수의 검증": <slf-Basic-lab16>,
  "반환값이 있는 함수": <slf-Basic-lab17>,
  "분리 논리 연산자": <slf-Basic-lab20>,
  "두 참조의 증가": <slf-Basic-lab21>,
  "별칭 인자": <slf-Basic-lab22>,
  "참조 두 개를 받아 하나만 증가시키는 함수": <slf-Basic-lab23>,
  "한 참조에서 다른 참조로의 이전": <slf-Basic-lab24>,
  "할당의 명세": <slf-Basic-lab27>,
  "더 큰 내용을 담은 참조의 할당": <slf-Basic-lab28>,
  "할당에 대한 프레임 규칙의 위력": <slf-Basic-lab30>,
  "분리 논리에서의 해제": <slf-Basic-lab31>,
  "참조 읽기와 해제를 한 번에": <slf-Basic-lab32>,
  "비결정성: 무작위 출력 값의 명세": <slf-Basic-lab34>,
  "재귀 함수": <slf-Basic-lab36>,
  "수학적 팩토리얼 함수의 공리화": <slf-Basic-lab37>,
  "상태가 없는 부분 재귀 함수": <slf-Basic-lab38>,
  "상태가 있는 재귀 함수": <slf-Basic-lab39>,
  "잘못된 명세의 증명 시도": <slf-Basic-lab41>,
  "참조 두 개를 사용하는 재귀 함수": <slf-Basic-lab43>,
  "상태를 사용한 팩토리얼 계산": <slf-Basic-lab45>,
  "요약": <slf-Basic-lab48>,
  "선택 학습 자료": <slf-Basic-lab49>,
  "역사적 배경": <slf-Basic-lab52>,
)

#let parts = (
  // Basic
  "Basic 1": linked(1)[```coq
Set Implicit Arguments.
From SLF Require Import LibSepReference.
Import ProgramSyntax DemoPrograms.

Implicit Types n m : int.
Implicit Types p q : loc.
```],
  // 첫맛 보기
  // 프로그램 파싱
  "프로그램 파싱 1": [
Rocq에서는 이에 대응하는 프로그램을 아래와 같이 기술합니다. 여기서 정의하는 함수의 이름은 `incr`이고, 타입은 `val`입니다. 이 타입은 프레임워크가 정의합니다. 모든 변수 이름 앞에 따옴표 기호가 붙어 있음을 눈여겨보세요. 이렇게 표기하면 프로그램 변수와 Rocq 상수가 서로 충돌하지 않습니다.
],
  "incr": linked(2)[```coq
Definition incr : val :=
  <{ fun 'p ⇒
       let 'n = !'p in
       let 'm = 'n + 1 in
       'p := 'm }>.
```],
  // 증가 함수의 명세
  "triple_incr": linked(3)[```coq
Lemma triple_incr : ∀ (p:loc) (n:int),
  triple <{ incr p }>
    (p ~~> n)
    (fun _ ⇒ (p ~~> (n+1))).
```],
  "증가 함수의 명세 1": [
`p` `~~>` `(n+1)`이라고 쓸 때 `n+1`을 괄호로 감싸야 한다는 점에 유의하세요. 그렇지 않으면 `p` `~~>` `n+1`이 `(p` `~~>` `n)` `+` `1`로 파싱되기 때문입니다.
],
  // 증가 함수의 검증
  "증가 함수의 검증 1": ```coq
Proof.
```,
  "증가 함수의 검증 2": ```coq
  xwp.
```,
  "증가 함수의 검증 3": [
증명 의무(proof obligation)는 `PRE` `H` `CODE` `F` `POST` `Q` 꼴의 사용자 정의 표기법으로 표시됩니다. `CODE` 부분에서 `incr`의 본문을 어느 정도 알아볼 수 있을 것입니다. 실제로 역따옴표를 무시하고 `v`를 `n`으로, `v₀`을 `m`으로 알파 이름 바꾸기를 하면, `CODE` 부분은 다음과 같이 읽힙니다.
],
  "증가 함수의 검증 4": ```coq
<[ Let n := App val_get p in
   Let m := App val_add n 1 in
   App val_set p ) ]>
```,
  "증가 함수의 검증 5": ```coq
  xapp.
```,
  "증가 함수의 검증 6": ```coq
  xapp.
```,
  "증가 함수의 검증 7": ```coq
  xapp.
```,
  "증가 함수의 검증 8": ```coq
  xsimpl.
Qed.
```,
  "증가 함수의 검증 9": [
이로써 증가 함수에 대한 형식적 명세를 확립하는 보조정리 `triple_incr`의 검증이 끝났습니다. 다른 함수로 넘어가기 전에, 아래의 명령을 사용해 보조정리 `triple_incr`를 `triple`이라는 힌트 데이터베이스에 추가합니다. 나중에 `incr`에 대한 호출이 들어 있는 함수를 검증할 때, `xapp` 택틱이 보조정리 `triple_incr`를 자동으로 호출할 수 있게 됩니다.
],
  "증가 함수의 검증 10": ```coq
#[global] Hint Resolve triple_incr : triple.
```,
  "증가 함수의 검증 11": [
명세에서 구문상의 잡음을 최소화하기 위해, Rocq의 강제 변환 메커니즘이 제공하는 고급 기능을 활용합니다. 구체적으로, 명세를 `triple` `<{` `incr` `p` `}>` `...` 꼴로 쓰는 대신 `triple` `(incr` `p)` `...` 꼴로, 즉 괄호만 써서 적습니다. #link(<slf-Rules>)[Rules] 장에서 더 자세히 설명할 강제 변환 메커니즘 덕분에, Rocq는 "프로그램 값" `incr`가 인자 `p`에 적용된 것을 보면 이를 자동으로 `incr`를 `p`에 대해 부르는 "프로그램 함수 호출"로 해석합니다. 따라서 증가 함수의 명세는 다음과 같이 쓸 수 있습니다.
],
  "triple_incr'": linked(4)[```coq
Lemma triple_incr' : ∀ (p:loc) (n:int),
  triple (incr p)
    (p ~~> n)
    (fun _ ⇒ (p ~~> (n+1))).
Proof.
  (* 여기서 강제 변환을 보려면 Set Printing Coercions를 사용하세요. *)
  xwp. xapp. xapp. xapp. xsimpl.
Qed.
```],
  // 반환값이 있는 함수
  "example_let": linked(5)[```coq
Definition example_let : val :=
  <{ fun 'n ⇒
      let 'a = 'n + 1 in
      let 'b = 'n - 1 in
      'a + 'b }>.
```],
  "반환값이 있는 함수 1": [
등식 `r` `=` `2*n`은 실제로는 `r` `=` `val_int` `(2*n)`으로 해석됩니다. 여기서 `val_int`는 정수 값 `2*n`을 프로그래밍 언어에서 그에 대응하는 `val` 타입의 정수 값으로 옮겨 주는 강제 변환입니다. 강제 변환이 무엇인지 모른다면 앞 문장은 그냥 무시해도 됩니다.
],
  "triple_example_let": linked(6)[```coq
Lemma triple_example_let : ∀ (n:int),
  triple (example_let n)
    \[]
    (fun r ⇒ \[r = 2*n]).
```],
  "반환값이 있는 함수 2": [
증명 스크립트는 앞의 것과 꽤 비슷합니다. `xwp`로 증명을 시작하고, `xapp`으로 기호 실행을 수행하며, `xsimpl`로 함축을 단순화합니다. 마지막으로, 계산된 식 `(n` `+` `1)` `+` `(n` `-` `1)`이 명세된 결과, 즉 `2*n`과 같은지 확인해야 합니다. 이 등식을 증명하기 위해 TLC 라이브러리가 제공하는 택틱 `math`를 호출합니다. 서문에서 이 과정이 향상된 정의와 택틱을 위해 TLC를 활용한다고 했던 것을 떠올려 봅시다. (기술적으로 말하면 `math`는 Rocq의 표준 택틱 `lia`를 감싼 것입니다. TLC는 산술 부등식에 대해 Rocq의 표준 라이브러리와 다른 정의를 사용하기 때문에 이렇게 감싸는 것이 필요합니다.)
],
  "반환값이 있는 함수 3": ```coq
Proof.
  xwp. xapp. xapp. xapp. xsimpl. math.
Qed.
```,
  "연습문제 triple_quadruple": body => [
==== 연습문제: 별 1개, 표준, 특히 유용 (triple\_quadruple) <slf-Basic-lab18>

#body
],
  "quadruple": linked(7)[```coq
Definition quadruple : val :=
  <{ fun 'n ⇒
       let 'm = 'n + 'n in
       'm + 'm }>.
```],
  "반환값이 있는 함수 4": ```coq
(* 여기를 채우세요 *)
☐
```,
  "연습문제 triple_inplace_double": body => [
==== 연습문제: 별 2개, 표준, 특히 유용 (triple\_inplace\_double) <slf-Basic-lab19>

#body
],
  "inplace_double": linked(8)[```coq
Definition inplace_double : val :=
  <{ fun 'p ⇒
       let 'n = !'p in
       let 'm = 'n + 'n in
       'p := 'm }>.
```],
  "반환값이 있는 함수 5": ```coq
(* 여기를 채우세요 *)
☐
```,
  "반환값이 있는 함수 6": [
지금부터는 증명을 시작할 때 그냥 `Proof`라고 쓰는 대신 `Proof` `using` 명령을 사용합니다. `Proof` `using.`이라고 쓰면, 보조정리의 증명이 보조정리의 진술을 타입 검사하는 데 관여하는 섹션 변수 외에는 다른 섹션 변수에 의존하지 않는다는 것을 Rocq에게 알려 줍니다. `Proof` `using.`이 있으면 `-vos` 플래그가 주어졌을 때 Rocq가 증명을 병렬로 컴파일할 수 있습니다. 더 자세한 내용은 다음 문서의 "Need for Proof using" 절을 참고하세요. #link("https://rocq-prover.org/doc/V9.1.0/refman/practical-tools/coq-commands.html")
],
  // 분리 논리 연산자
  // 두 참조의 증가
  "incr_two": linked(9)[```coq
Definition incr_two : val :=
  <{ fun 'p 'q ⇒
       incr 'p;
       incr 'q }>.
```],
  "triple_incr_two": linked(10)[```coq
Lemma triple_incr_two : ∀ (p q:loc) (n m:int),
  triple (incr_two p q)
    (p ~~> n \* q ~~> m)
    (fun _ ⇒ p ~~> (n+1) \* q ~~> (m+1)).
Proof using.
  xwp. xapp. xapp. xsimpl.
Qed.
```],
  "두 참조의 증가 1": [
함수 `incr_two`는 이 장의 뒷부분에서 사용할 것이므로, 명세 `triple_incr_two`를 `triple` 데이터베이스에 등록해 둡니다.
],
  "두 참조의 증가 2": ```coq
#[global] Hint Resolve triple_incr_two : triple.
```,
  // 별칭 인자
  "aliased_call": linked(11)[```coq
Definition aliased_call : val :=
  <{ fun 'p ⇒
       incr_two 'p 'p }>.
```],
  "triple_aliased_call": linked(12)[```coq
Lemma triple_aliased_call : ∀ (p:loc) (n:int),
  triple (aliased_call p)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n+2)).
```],
  "별칭 인자 1": ```coq
Proof using.
  xwp. xapp.
Abort.
```,
  "triple_incr_two_aliased": linked(13)[```coq
Lemma triple_incr_two_aliased : ∀ (p:loc) (n:int),
  triple (incr_two p p)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n+2)).
Proof using.
  xwp. xapp. xapp. xsimpl. math.
Qed.
```],
  "별칭 인자 2": linked(14)[```coq
Lemma triple_aliased_call : ∀ (p:loc) (n:int),
  triple (aliased_call p)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n+2)).
Proof using.
  xwp. xapp triple_incr_two_aliased. xsimpl.
Qed.
```],
  // 참조 두 개를 받아 하나만 증가시키는 함수
  "incr_first": linked(15)[```coq
Definition incr_first : val :=
  <{ fun 'p 'q ⇒
       incr 'p }>.
```],
  "triple_incr_first": linked(16)[```coq
Lemma triple_incr_first : ∀ (p q:loc) (n m:int),
  triple (incr_first p q)
    (p ~~> n \* q ~~> m)
    (fun _ ⇒ p ~~> (n+1) \* q ~~> m).
Proof using.
  xwp. xapp. xsimpl.
Qed.
```],
  "triple_incr_first'": linked(17)[```coq
Lemma triple_incr_first' : ∀ (p q:loc) (n:int),
  triple (incr_first p q)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n+1)).
Proof using.
  xwp. xapp. xsimpl.
Qed.
```],
  "triple_incr_first_derived": linked(18)[```coq
Lemma triple_incr_first_derived : ∀ (p q:loc) (n m:int),
  triple (incr_first p q)
    (p ~~> n \* q ~~> m)
    (fun _ ⇒ p ~~> (n+1) \* q ~~> m).
Proof using.
  intros. xapp triple_incr_first'. xsimpl.
Qed.
```],
  // 한 참조에서 다른 참조로의 이전
  "transfer": linked(19)[```coq
Definition transfer : val :=
  <{ fun 'p 'q ⇒
       let 'n = !'p in
       let 'm = !'q in
       let 's = 'n + 'm in
       'p := 's;
       'q := 0 }>.
```],
  "연습문제 triple_transfer": body => [
==== 연습문제: 별 1개, 표준, 특히 유용 (triple\_transfer) <slf-Basic-lab25>

#body
],
  "한 참조에서 다른 참조로의 이전 1": ```coq
(* 여기를 채우세요 *)
☐
```,
  "연습문제 triple_transfer_aliased": body => [
==== 연습문제: 별 1개, 표준, 특히 유용 (triple\_transfer\_aliased) <slf-Basic-lab26>

#body
],
  "한 참조에서 다른 참조로의 이전 2": ```coq
(* 여기를 채우세요 *)
☐
```,
  // 할당의 명세
  "triple_ref": linked(20)[```coq
Parameter triple_ref : ∀ (v:val),
  triple <{ ref v }>
    \[]
    (fun r ⇒ \∃ p, \[r = val_loc p] \* p ~~> v).
```],
  "할당의 명세 1": [
함수가 포인터를 반환할 때마다 `fun` `r` `⇒` `\∃` `p,` `\[r` `=` `val_loc` `p]` `\*` `H)`라는 패턴이 나타납니다. 자주 나오는 이 패턴을 간결하게 쓰기 위해 `funloc` `p` `⇒` `H`라는 전용 표기법을 도입합니다.
],
  "할당의 명세 2": linked(21)[```coq
Notation "'funloc' p '=>' H" :=
  (fun (r:val) ⇒ \∃ p, \[r = val_loc p] \* H)
  (at level 200, p name, format "'funloc'  p  '=>'  H").
```],
  "triple_ref'": linked(22)[```coq
Parameter triple_ref' : ∀ (v:val),
  triple <{ ref v }>
    \[]
    (funloc p ⇒ p ~~> v).
```],
  "할당의 명세 3": [
이 과정에서 설명하는 것과 비슷한 기법을 활용하는 CFML 도구는 타입클래스를 이용해 `funloc` 표기법을 모든 반환 타입으로 일반화합니다. 여기서는 타입클래스에 따르는 기술적인 어려움을 피하기 위해 일반적인 표현 방식을 택하지 않고, 반환 타입이 위치인 경우에 특화된 `funloc` 표기법을 활용합니다. 다른 타입에 대해서는 결과 값을 명시적으로 양화하면 됩니다.
],
  // 더 큰 내용을 담은 참조의 할당
  "ref_greater": linked(23)[```coq
Definition ref_greater : val :=
  <{ fun 'p ⇒
       let 'n = !'p in
       let 'm = 'n + 1 in
       ref 'm }>.
```],
  "더 큰 내용을 담은 참조의 할당 1": [
`ref_greater`의 사전 조건은 셀 `p` `~~>` `n`이 존재한다고 단언합니다. 사후 조건은 두 셀 `p` `~~>` `n`과 `q` `~~>` `(n+1)`이 존재한다고 단언하며, 여기서 `q`는 함수가 반환한 위치를 나타냅니다. 따라서 사후 조건은 `funloc` `q` `⇒` `p` `~~>` `n` `\*` `q` `~~>` `(n+1)`이라고 쓰며, 이는 `fun` `(r:val)` `⇒` `\∃` `q,` `\[r` `=` `val_loc` `q]` `\*` `p` `~~>` `n` `\*` `q` `~~>` `(n+1)`의 약칭입니다. 아래 증명에서 연산 `ref`가 `val_ref`로 표시된다는 점을 눈여겨보세요. 내부 추상 구문 트리에서 이 연산의 이름이 그것이기 때문입니다.
],
  "triple_ref_greater": linked(24)[```coq
Lemma triple_ref_greater : ∀ (p:loc) (n:int),
  triple (ref_greater p)
    (p ~~> n)
    (funloc q ⇒ p ~~> n \* q ~~> (n+1)).
Proof using.
  xwp. xapp. xapp. xapp. intros q. xsimpl. auto.
Qed.
```],
  "연습문제 triple_ref_greater_abstract": body => [
==== 연습문제: 별 2개, 표준, 특히 유용 (triple\_ref\_greater\_abstract) <slf-Basic-lab29>

#body
],
  "더 큰 내용을 담은 참조의 할당 2": ```coq
(* 여기를 채우세요 *)
☐
```,
  // 할당에 대한 프레임 규칙의 위력
  "할당에 대한 프레임 규칙의 위력 1": ```coq
Parameter triple_ref' : ∀ (v:val),
  triple <{ ref v }>
    \[]
    (funloc p ⇒ p ~~> v).
```,
  "triple_ref_with_frame": linked(25)[```coq
Parameter triple_ref_with_frame : ∀ (p':loc) (v':val) (v:val),
  triple <{ ref v }>
    (p' ~~> v')
    (funloc p ⇒ p ~~> v \* p' ~~> v').
```],
  // 분리 논리에서의 해제
  "succ_using_incr_attempt": linked(26)[```coq
Definition succ_using_incr_attempt :=
  <{ fun 'n ⇒
       let 'p = ref 'n in
       incr 'p;
       ! 'p }>.
```],
  "triple_succ_using_incr_attempt": linked(27)[```coq
Lemma triple_succ_using_incr_attempt : ∀ (n:int),
  triple (succ_using_incr_attempt n)
    \[]
    (fun r ⇒ \[r = n+1]).
Proof using.
  xwp. xapp. intros p. xapp. xapp. xsimpl. { auto. }
Abort.
```],
  "triple_succ_using_incr_attempt'": linked(28)[```coq
Lemma triple_succ_using_incr_attempt' : ∀ (n:int),
  triple (succ_using_incr_attempt n)
    \[]
    (fun r ⇒ \[r = n+1] \* \∃ p, (p ~~> (n+1))).
Proof using.
  xwp. xapp. intros p. xapp. xapp. xsimpl. { auto. }
Qed.
```],
  "succ_using_incr": linked(29)[```coq
Definition succ_using_incr :=
  <{ fun 'n ⇒
       let 'p = ref 'n in
       incr 'p;
       let 'x = !'p in
       free 'p;
       'x }>.
```],
  "triple_succ_using_incr": linked(30)[```coq
Lemma triple_succ_using_incr : ∀ n,
  triple (succ_using_incr n)
    \[]
    (fun r ⇒ \[r = n+1]).
Proof using.
  xwp. xapp. intros p. xapp. xapp.
  xapp. (* free p 호출에 대한 추론 *)
  xval. (* r이라고 이름 붙인 반환값에 대한 추론. *)
  xsimpl. auto.
Qed.
```],
  // 참조 읽기와 해제를 한 번에
  "get_and_free": linked(31)[```coq
Definition get_and_free : val :=
  <{ fun 'p ⇒
      let 'v = ! 'p in
      free 'p;
      'v }>.
```],
  "연습문제 triple_get_and_free": body => [
==== 연습문제: 별 2개, 표준, 특히 유용 (triple\_get\_and\_free) <slf-Basic-lab33>

#body
],
  "triple_get_and_free": linked(32)[```coq
Lemma triple_get_and_free : ∀ p v,
  triple (get_and_free p)
    (p ~~> v)
    (fun r ⇒ \[r = v]).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "참조 읽기와 해제를 한 번에 1": ```coq
#[global] Hint Resolve triple_get_and_free : triple.
```,
  // 비결정성: 무작위 출력 값의 명세
  "triple_rand": linked(33)[```coq
Parameter triple_rand : ∀ n,
  n > 0 →
  triple (val_rand n)
    \[]
    (fun r ⇒ \∃ m, \[r = val_int m] \* \[0 ≤ m < n]).
```],
  "two_dice": linked(34)[```coq
Definition two_dice : val :=
  <{ fun 'u ⇒
      let 'n₁ = val_rand 6 in
      let 'n₂ = val_rand 6 in
      let 's = 'n₁ + 'n₂ in
      's + 2 }>.
```],
  "연습문제 triple_two_dice": body => [
==== 연습문제: 별 2개, 표준, 선택 (triple\_two\_dice) <slf-Basic-lab35>

#body
],
  "triple_two_dice": linked(35)[```coq
Lemma triple_two_dice :
  triple <{ two_dice () }>
    \[]
    (fun r ⇒ \∃ n, \[r = val_int n] \* \[2 ≤ n ≤ 12]).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 재귀 함수
  "재귀 함수 1": ```coq
(* #####################LeadingDash######## *)
```,
  // 수학적 팩토리얼 함수의 공리화
  "수학적 팩토리얼 함수의 공리화 1": [
다음 예제는 팩토리얼 함수를 평가하는 프로그램입니다. 이 함수를 명세하기 위해, 수학적 팩토리얼 함수를 Rocq에서 공리화한 `facto`를 생각합니다. 나중에 다른 파일에서 참조할 수 있도록 이 공리화를 모듈 안에 넣어 둡니다.
],
  "facto": linked(36)[```coq
Module Facto.

Parameter facto : int → int.
```],
  "facto_init": linked(37)[```coq
Parameter facto_init : ∀ n,
  0 ≤ n ≤ 1 →
  facto n = 1.

Parameter facto_step : ∀ n,
  n ≥ 1 →
  facto n = n * (facto (n-1)).
```],
  "facto_succ": linked(38)[```coq
Lemma facto_succ : ∀ i,
  i ≥ 0 →
  facto (i + 1) = (i + 1) * facto i.
Proof using.
  introv Hi. rewrite (@facto_step (i+1)). f_equal. f_equal. math. math.
Qed.

End Facto.

Import Facto.
```],
  // 상태가 없는 부분 재귀 함수
  "factorec": linked(39)[```coq
Definition factorec : val :=
  <{ fix 'f 'n ⇒
       let 'b = 'n ≤ 1 in
       if 'b
         then 1
         else let 'x = 'n - 1 in
              let 'y = 'f 'x in
              'n * 'y }>.
```],
  "triple_factorec": linked(40)[```coq
Lemma triple_factorec : ∀ n,
  n ≥ 0 →
  triple (factorec n)
    \[]
    (fun r ⇒ \[r = facto n]).
```],
  "상태가 없는 부분 재귀 함수 1": ```coq
Proof using.
```,
  "상태가 없는 부분 재귀 함수 2": [
재귀 호출에 쓸 귀납 가설을 얻기 위해 `n`에 대한 귀납법으로 증명을 설정합니다. TLC 라이브러리가 제공하는 택틱 `induction_wf`는 정초 귀납법을 설정하는 데 도움을 줍니다. 사용법은 `induction_wf` `IH:` `R` `x`이며, 여기서 `R`은 정초 관계를, `x`는 변수의 이름을, `IH`는 귀납 가설에 붙일 이름을 나타냅니다.
],
  "상태가 없는 부분 재귀 함수 3": ```coq
  intros n. induction_wf IH: (downto 0) n.
```,
  "상태가 없는 부분 재귀 함수 4": ```coq
  unfold downto in IH. (* 선택 사항 *)
```,
  "상태가 없는 부분 재귀 함수 5": ```coq
  intros Hn. xwp.
```,
  "상태가 없는 부분 재귀 함수 6": ```coq
  xapp.
```,
  "상태가 없는 부분 재귀 함수 7": [
원래 프로그램에서 `n` `≤` `1`을 평가한 결과는 불리언 값 `isTrue` `(n` `≤` `1)`로 기술되며, 이 값은 `CODE` 부분에서 `Ifval` 뒤에 나타납니다. 연산 `isTrue`는 TLC 라이브러리가 `Prop`에서 `bool`로 가는 변환 함수로 제공하는 것입니다. 이런 변환 함수(고전 논리를 활용합니다)를 사용하면 `xapp` 호출 뒤에 치환을 자동으로 수행하는 과정이 크게 단순해집니다. 다음으로 검사 `n` `≤` `1`에 대해 경우 분석을 수행합니다.
],
  "상태가 없는 부분 재귀 함수 8": ```coq
  xif.
```,
  "상태가 없는 부분 재귀 함수 9": ```coq
  { intros C.
```,
  "상태가 없는 부분 재귀 함수 10": ```coq
    xval. xsimpl.
```,
  "상태가 없는 부분 재귀 함수 11": linked(41)[```coq
    rewrite facto_init. math. math. }
```],
  "상태가 없는 부분 재귀 함수 12": ```coq
  { intros C.
```,
  "상태가 없는 부분 재귀 함수 13": ```coq
    xapp.
```,
  "상태가 없는 부분 재귀 함수 14": ```coq
    xapp.
```,
  "상태가 없는 부분 재귀 함수 15": ```coq
    { math. }
```,
  "상태가 없는 부분 재귀 함수 16": ```coq
    { math. }
```,
  "상태가 없는 부분 재귀 함수 17": ```coq
    xapp.
```,
  "상태가 없는 부분 재귀 함수 18": linked(42)[```coq
    xsimpl. rewrite (@facto_step n). math. math. }
Qed.
```],
  // 상태가 있는 재귀 함수
  "repeat_incr": linked(43)[```coq
Definition repeat_incr : val :=
  <{ fix 'f 'p 'm ⇒
       let 'b = 'm > 0 in
       if 'b then
         incr 'p;
         let 'x = 'm - 1 in
         'f 'p 'x
       end }>.
```],
  "triple_repeat_incr": linked(44)[```coq
Lemma triple_repeat_incr : ∀ (m n:int) (p:loc),
  m ≥ 0 →
  triple (repeat_incr p m)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n + m)).
```],
  "연습문제 triple_repeat_incr": body => [
==== 연습문제: 별 2개, 표준, 특히 유용 (triple\_repeat\_incr) <slf-Basic-lab40>

#body
],
  "상태가 있는 재귀 함수 1": ```coq
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```,
  "triple_repeat_incr'": linked(45)[```coq
Lemma triple_repeat_incr' : ∀ (p:loc) (n m:int),
  m ≥ 0 →
  triple (repeat_incr p m)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n + m)).
Proof using.
```],
  "상태가 있는 재귀 함수 2": [
먼저 모든 변수와 가설을 도입합니다.
],
  "상태가 있는 재귀 함수 3": ```coq
  intros p n m Hm.
```,
  "상태가 있는 재귀 함수 4": [
다음으로, 재귀 과정에서 일정하지 않은 변수와 가설을 TLC 택틱 `gen`을 사용해 일반화합니다. 이 택틱은 Rocq의 택틱 `revert`나 `dependent` `generalize`와 비슷합니다.
],
  "상태가 있는 재귀 함수 5": ```coq
  gen n Hm.
```,
  "상태가 있는 재귀 함수 6": ```coq
  induction_wf IH: (downto 0) m. unfold downto in IH.
```,
  "상태가 있는 재귀 함수 7": ```coq
  intros.
```,
  "상태가 있는 재귀 함수 8": ```coq
Abort.
```,
  // 잘못된 명세의 증명 시도
  "triple_repeat_incr_incorrect": linked(46)[```coq
Lemma triple_repeat_incr_incorrect : ∀ (p:loc) (n m:int),
  triple (repeat_incr p m)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n + m)).
Proof using.
  intros. gen n. induction_wf IH: (downto 0) m. unfold downto in IH.
  intros. xwp. xapp. xif; intros C.
  { (* 'then' 분기에서: m > 0 *)
    xapp. xapp. xapp. { math. } xsimpl. math. }
  { (* 'else' 분기에서: m ≤ 0 *)
    xval.
```],
  "잘못된 명세의 증명 시도 1": [
이 시점에서 우리는 현재 상태 `p` `~~>` `n`이 사후 조건 `p` `~~>` `(n` `+` `m)`과 일치함을 정당화하라는 요구를 받는데, 이는 `n` `=` `n` `+` `m`을 증명하는 것과 같습니다.
],
  "잘못된 명세의 증명 시도 2": ```coq
    xsimpl.
Abort.
```,
  "max_l": linked(47)[```coq
Lemma max_l : ∀ n m,
  n ≥ m →
  max n m = n.
Proof using. intros. unfold max. case_if; math. Qed.

Lemma max_r : ∀ n m,
  n ≤ m →
  max n m = m.
Proof using. intros. unfold max. case_if; math. Qed.
```],
  "연습문제 triple_repeat_incr'": body => [
==== 연습문제: 별 2개, 표준, 선택 (triple\_repeat\_incr') <slf-Basic-lab42>

#body
],
  "잘못된 명세의 증명 시도 3": linked(48)[```coq
Lemma triple_repeat_incr' : ∀ (p:loc) (n m:int),
  triple (repeat_incr p m)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n + max 0 m)).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 참조 두 개를 사용하는 재귀 함수
  "step_transfer": linked(49)[```coq
Definition step_transfer :=
  <{ fix 'f 'p 'q ⇒
       let 'm = !'q in
       let 'b = 'm > 0 in
       if 'b then
         incr 'p;
         decr 'q;
         'f 'p 'q
       end }>.
```],
  "triple_step_transfer": linked(50)[```coq
Lemma triple_step_transfer : ∀ p q n m,
  m ≥ 0 →
  triple (step_transfer p q)
    (p ~~> n \* q ~~> m)
    (fun _ ⇒ p ~~> (n + m) \* q ~~> 0).
```],
  "연습문제 triple_step_transfer": body => [
==== 연습문제: 별 2개, 표준, 특히 유용 (triple\_step\_transfer) <slf-Basic-lab44>

#body
],
  "참조 두 개를 사용하는 재귀 함수 1": ```coq
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```,
  // 상태를 사용한 팩토리얼 계산
  "factoimp_aux": linked(51)[```coq
Definition factoimp_aux : val :=
  <{ fix 'f 'r 'i 'n ⇒
       let 'b = 'i < 'n in
       if 'b then
         let 'j = 'i + 1 in
         let 's = !'r in
         let 'p = 's * 'j in
         'r := 'p;
         'f 'r 'j 'n
       end }>.

Definition factoimp : val :=
  <{ fun 'n ⇒
       let 'r = ref 1 in
       factoimp_aux 'r 1 'n;
       let 'm = !'r in
       free 'r;
       'm }>.
```],
  "연습문제 triple_factoimp_aux": body => [
==== 연습문제: 별 3개, 표준, 특히 유용 (triple\_factoimp\_aux) <slf-Basic-lab46>

#body
],
  "triple_factoimp_aux": linked(52)[```coq
Lemma triple_factoimp_aux : ∀ (r:loc) (i n:int),
  0 ≤ i ≤ n →
  triple (factoimp_aux r i n)
    (r ~~> facto i)
    (fun _ ⇒ r ~~> facto n).
Proof using.
  introv. induction_wf IH: (upto n) i. introv Hn.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 triple_factoimp": body => [
==== 연습문제: 별 3개, 표준, 특히 유용 (triple\_factoimp) <slf-Basic-lab47>

#body
],
  "triple_factoimp": linked(53)[```coq
Lemma triple_factoimp : ∀ n,
  n ≥ 1 →
  triple (factoimp n)
    \[]
    (fun r ⇒ \[r = facto n]).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 요약
  "요약 1": [
증명 스크립트에서는 x-택틱 외에도 Rocq의 표준 택틱과, 유용한 범용 택틱을 여럿 제공하는 TLC 라이브러리의 택틱을 활용합니다. 이 장에서는 다음과 같은 TLC 택틱 몇 가지를 사용했습니다.
],
  "요약 2": [
- 수학적 목표를 증명하기 위한 `lia`의 변형인 `math`,
- 정초 귀납법에 의한 증명을 설정하는 `induction_wf`,
- 귀납법을 위해 변수를 일반화하는 `gen`.
],
  // 선택 학습 자료
  "triple_factoimp_aux_zero": linked(54)[```coq
Lemma triple_factoimp_aux_zero : ∀ (r:loc) (i n:int),
  i = 1 →
  n = 0 →
  triple (factoimp_aux r i n)
    (r ~~> facto i)
    (fun _ ⇒ r ~~> facto n).
Proof using.
  introv. introv Hi Hn.
  xwp. xapp. xif; intros C.
```],
  "선택 학습 자료 1": ```coq
  { false. math. }
```,
  "triple_factoimp_zero": linked(55)[```coq
  { xval. xsimpl. subst.
    rewrite facto_init; [|math].
    rewrite facto_init; [|math]. auto. }
Qed.

Lemma triple_factoimp_zero : ∀ n,
  n = 0 →
  triple (factoimp n)
    \[]
    (fun r ⇒ \[r = facto n]).
Proof using.
  introv Hn. xwp. xapp. intros r.
```],
  "선택 학습 자료 2": linked(56)[```coq
  xapp triple_factoimp_aux_zero. { math. } { math. }
  { rewrite* facto_init. { math. } }
  xapp. xapp. xval. xsimpl. auto.
Qed.
```],
  "연습문제 triple_factoimp_aux'": body => [
=== 연습문제: 별 4개, 표준, 특히 유용 (triple\_factoimp\_aux') <slf-Basic-lab50>

#body
],
  "선택 학습 자료 3": [
`n` `=` `0`인 경우까지 고려하도록 완화한 사전 조건에 맞게 `triple_factoimp_aux`의 증명을 다듬으세요. 힌트: 경우 분석을 수행하려면 `destruct` `Hn` `as` `[(?&?)|?]`를 사용하세요.
],
  "triple_factoimp_aux'": linked(57)[```coq
Lemma triple_factoimp_aux' : ∀ (r:loc) (i n:int),
  (i = 1 ∧ n = 0) ∨ (0 ≤ i ≤ n) →
  triple (factoimp_aux r i n)
    (r ~~> facto i)
    (fun _ ⇒ r ~~> facto n).
Proof using.
  introv. induction_wf IH: (upto n) i. introv Hn.
  (* 여기를 채우세요 *) Admitted.
```],
  "연습문제 triple_factoimp'": body => [
=== 연습문제: 별 4개, 표준, 특히 유용 (triple\_factoimp') <slf-Basic-lab51>

#body
],
  "선택 학습 자료 4": [
`n` `=` `0`인 경우까지 고려하도록 완화한 사전 조건에 맞게 `triple_factoimp`의 증명을 다듬으세요. 힌트: `n`이 0인지 아닌지에 대해 경우 분석을 하려면 택틱 `destruct` `(classic` `(n` `=` `0))`을 사용하세요. 다만 중복을 피하기 위해 경우 분석은 증명에서 가능한 한 늦게 수행하도록 하세요.
],
  "triple_factoimp'": linked(58)[```coq
Lemma triple_factoimp' : ∀ n,
  n ≥ 0 →
  triple (factoimp n)
    \[]
    (fun r ⇒ \[r = facto n]).
Proof using. (* 여기를 채우세요 *) Admitted.
```],
  // 역사적 배경
  "역사적 배경 1": [
이 파일에서 소개한 분리 논리 명세와 x-택틱을 사용한 증명 스크립트는 주로 Arthur Charguéraud가 개발한 CFML 도구(2010\-2023)에서 직접 가져와 고친 것입니다. 분리 논리 술어의 표기법은 Ynot 프로젝트 #link(<slf-Bib-Chlipala-et_al_2009>)[\[Chlipala et al 2009\]]에서 도입한 표기법에서 직접 영감을 받았습니다. 참고 문헌은 #link(<slf-Bib>)[Bib] 장을 보세요.
],
  "역사적 배경 2": ```coq
(* 2026-08-24 10:09 *)
```,
  // Lean 판에 처음에 없던 장으로 가는 링크 (Lean 판은 그 장이 들어오기 전까지 글자만 씁니다)
  "링크 slf-WPgen": body => link(<slf-WPgen>, body),
  "링크 slf-Rules": body => link(<slf-Rules>, body),
  "링크 slf-Affine": body => link(<slf-Affine>, body),
  "링크 slf-Bib-Burstall-1972": body => link(<slf-Bib-Burstall-1972>, body),
  "링크 slf-Bib-Ishtiaq-and_O_27_Hearn_2001": body => link(<slf-Bib-Ishtiaq-and_O_27_Hearn_2001>, body),
  "링크 slf-Bib-O_27_Hearn-and_Pym_1999": body => link(<slf-Bib-O_27_Hearn-and_Pym_1999>, body),
  "링크 slf-Bib-O_27_Hearn_2c_-Reynolds_2c__and_Yang_2001": body => link(<slf-Bib-O_27_Hearn_2c_-Reynolds_2c__and_Yang_2001>, body),
  "링크 slf-Bib-Reynolds-2002": body => link(<slf-Bib-Reynolds-2002>, body),
)

#basic(..side(ids, parts))

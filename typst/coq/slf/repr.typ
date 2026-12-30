// Repr: 표현 술어: 이 판의 몫. 본문은 /common/slf/repr.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/slf/repr.typ": repr-chapter
#show: chapter
#let linked = link-table(read("repr.links.tsv"))

#let ids = (
  "Repr": <slf-Repr>,
  "첫 번째 훑어보기": <slf-Repr-lab53>,
  "리스트 표현 술어": <slf-Repr-lab54>,
  "MList의 다른 특성화": <slf-Repr-lab55>,
  "두 가변 리스트의 제자리 연결": <slf-Repr-lab56>,
  "연결 리스트를 위한 스마트 생성자": <slf-Repr-lab57>,
  "리스트 복사 함수": <slf-Repr-lab58>,
  "리스트 길이 함수": <slf-Repr-lab59>,
  "리스트 길이 함수의 다른 구현": <slf-Repr-lab61>,
  "리스트 해제 함수": <slf-Repr-lab63>,
  "리스트 제자리 뒤집기 함수": <slf-Repr-lab65>,
  "더 자세히": <slf-Repr-lab67>,
  "리스트와 크기로 표현한 스택": <slf-Repr-lab68>,
  "트리 표현 술어 MTree의 형식화": <slf-Repr-lab72>,
  "MTree의 다른 특성화": <slf-Repr-lab73>,
  "MTree를 위한 추가 도구": <slf-Repr-lab74>,
  "트리의 깊은 복사": <slf-Repr-lab76>,
  "트리 항목의 합 계산": <slf-Repr-lab78>,
  "지역 상태를 가진 카운터 함수의 검증": <slf-Repr-lab80>,
  "선택 자료": <slf-Repr-lab83>,
  "고차 반복 연산자의 명세": <slf-Repr-lab84>,
  "가변 리스트에 대한 반복자의 명세": <slf-Repr-lab85>,
  "반복자를 사용한 가변 리스트의 길이 계산": <slf-Repr-lab87>,
  "연속 전달 스타일의 팩토리얼 함수": <slf-Repr-lab89>,
  "연속 전달 스타일의 제자리 연결 함수": <slf-Repr-lab92>,
  "역사적 배경": <slf-Repr-lab95>,
)

#let parts = (
  // Repr
  "Repr 1": linked(1)[```coq
Set Implicit Arguments.
From SLF Require Import LibSepReference.
Import ProgramSyntax DemoPrograms.
From SLF Require Import Basic.
Open Scope liblist_scope.

Implicit Types n m : int.
Implicit Types p q s c : loc.
Implicit Types x : val.
```],
  // 첫 번째 훑어보기
  "첫 번째 훑어보기 1": [
- `xpull`: `==>`의 좌변에서 순수 사실과 양화사를 추출합니다.
- `xchange` `E`: 결론이 `H₁` `==>` `H₂` 또는 `H₁` `=` `H₂` 꼴인 보조정리 `E`를 활용합니다.
- `xchange` `<-` `E`: `E`가 결론이 `H₁` `=` `H₂` 꼴인 보조정리일 때 함축 `H₂` `==>` `H₁`을 활용합니다.
- `xchanges`는 `xchange` 뒤에 `xsimpl`을 붙인 것의 약칭입니다.
- `xfun`: 함수 정의에 대해 추론합니다.
- `xtriple`: 추상 함수에 대한 명세를 확립합니다.
- `introv`(TLC 택틱): `intros`와 비슷하지만, 모든 변수가 아니라 가설의 이름만 인자로 받습니다.
- `rew_list`(TLC 택틱): 리스트 식을 정규화합니다.
],
  "첫 번째 훑어보기 2": [
또한 TLC 택틱과 대부분의 x-택틱 뒤에는 별표 기호를 붙여 `eauto`를 호출하게 할 수 있습니다. 예를 들어 `xsimpl*`은 `xsimpl;` `eauto`의 약칭입니다. 별표 기호는 증명 스크립트를 더 간결하게 만들기 위해 쓰지만, 연습문제는 모두 이 기능 없이도 풀 수 있습니다.
],
  // 리스트 표현 술어
  "head": linked(2)[```coq
Definition head : field := 0%nat.
Definition tail : field := 1%nat.
```],
  "MList": linked(3)[```coq
Fixpoint MList (L:list val) (p:loc) : hprop :=
  match L with
  | nil ⇒ \[p = null]
  | x::L' ⇒ \∃ q, (p ~~~> `{ head := x; tail := q}) \* (MList L' q)
  end.
```],
  // MList의 다른 특성화
  "MList_nil": linked(4)[```coq
Lemma MList_nil : ∀ p,
  (MList nil p) = \[p = null].
Proof using. auto. Qed.

Lemma MList_cons : ∀ p x L',
  MList (x::L') p =
  \∃ q, (p ~~~> `{ head := x; tail := q}) \* (MList L' q).
Proof using. auto. Qed.
```],
  "MList의 다른 특성화 1": [
아래에 보인 해당 보조정리는 `If` `P` `then` `X` `else` `Y` 구문을 사용해 진술되어 있는데, 이 구문은 Rocq의 `if` `b` `then` `X` `else` `Y` 구문을 일반화하여 불리언 값 `b` 대신 명제 `P`에 따라 분기할 수 있게 해 줍니다. `If` 구문은 고전 논리를 활용하며 TLC 라이브러리에서 제공됩니다. `case_if` 택틱을 쓰면 `P`가 참인지 거짓인지에 대한 경우 분석을 편리하게 수행할 수 있습니다.
],
  "MList_if": linked(5)[```coq
Lemma MList_if : ∀ (p:loc) (L:list val),
      (MList L p)
  ==> (If p = null
        then \[L = nil]
        else \∃ x q L', \[L = x::L']
             \* (p ~~~> `{ head := x; tail := q}) \* (MList L' q)).
```],
  "MList의 다른 특성화 2": ```coq
Proof using. (* 여기를 채우세요 *) Admitted.
```,
  "MList의 다른 특성화 3": linked(6)[```coq
Global Opaque MList.
```],
  // 두 가변 리스트의 제자리 연결
  "append": linked(7)[```coq
Definition append : val :=
  <{ fix 'f 'p₁ 'p₂ ⇒
       let 'q₁ = 'p₁`.tail in
       let 'b = ('q₁ = null) in
       if 'b
         then 'p₁`.tail := 'p₂
         else 'f 'q₁ 'p₂ }>.
```],
  "triple_append": linked(8)[```coq
Lemma triple_append : ∀ (L₁ L₂:list val) (p₁ p₂:loc),
  p₁ ≠ null →
  triple (append p₁ p₂)
    (MList L₁ p₁ \* MList L₂ p₂)
    (fun _ ⇒ MList (L₁++L₂) p₁).
Proof using.
```],
  "두 가변 리스트의 제자리 연결 1": [
TLC 택틱 `introv`는 보조정리 진술에서 이미 이름이 붙은 변수들에 이름을 줄 필요 없이 가설에만 명시적인 이름을 붙일 수 있어 매우 편리합니다.
],
  "두 가변 리스트의 제자리 연결 2": ```coq
  introv N.
```,
  "두 가변 리스트의 제자리 연결 3": [
귀납 원리는 `L₁`의 꼬리에 대한 가설을 제공합니다. 술어 `list_sub` `L₁'` `L₁`은 어떤 `x`에 대해 `L₁`이 `x::L₁'`로 분해됨을 단언합니다.
],
  "두 가변 리스트의 제자리 연결 4": ```coq
  gen p₁. induction_wf IH: list_sub L₁. intros. xwp.
```,
  "두 가변 리스트의 제자리 연결 5": linked(9)[```coq
  xchange (MList_if p₁). case_if.
```],
  "두 가변 리스트의 제자리 연결 6": ```coq
  xpull.
```,
  "두 가변 리스트의 제자리 연결 7": [
`intros` `→` 택틱은 `intros` `E;` `rewrite` `E;` `clear` `E`의 약칭입니다.
],
  "두 가변 리스트의 제자리 연결 8": ```coq
  intros x q₁ L₁' →.
```,
  "두 가변 리스트의 제자리 연결 9": ```coq
  xapp. xapp. xif; intros Cq₁.
```,
  "두 가변 리스트의 제자리 연결 10": linked(10)[```coq
  { xchange (MList_if q₁). case_if. xpull.
    intros →.
```],
  "두 가변 리스트의 제자리 연결 11": linked(11)[```coq
    xapp. xchange <- MList_cons.
```],
  "두 가변 리스트의 제자리 연결 12": [
위에서 `xchange` 택틱은 연산을 마친 뒤 좌변이 우변과 일치하므로 목표를 해소합니다. 자세한 과정을 보려면 스크립트의 해당 줄을 `xapp.` `eapply` `himpl_trans.` `xchange` `<-` `MList_cons.` `apply` `himpl_refl.`로 바꿔 보세요.
],
  "두 가변 리스트의 제자리 연결 13": ```coq
    }
```,
  "두 가변 리스트의 제자리 연결 14": linked(12)[```coq
  { xapp. xchange <- MList_cons. }
Qed.
```],
  // 연결 리스트를 위한 스마트 생성자
  "mnil": linked(13)[```coq
Definition mnil : val :=
  <{ fun 'u ⇒
       null }>.
```],
  "triple_mnil": linked(14)[```coq
Lemma triple_mnil :
  triple (mnil ())
    \[]
    (funloc p ⇒ MList nil p).
Proof using.
  xwp.
```],
  "연결 리스트를 위한 스마트 생성자 1": ```coq
  xval.
```,
  "연결 리스트를 위한 스마트 생성자 2": linked(15)[```coq
  generalize (MList_nil null). intros E.
```],
  "연결 리스트를 위한 스마트 생성자 3": ```coq
  xchange <- E. { auto. }
```,
  "연결 리스트를 위한 스마트 생성자 4": [
이 단계에서 `xsimpl` 택틱은 `p`를 `null`로 자동으로 인스턴스화할 수 있고, `auto`는 `null` `=` `null`임을 확인합니다.
],
  "연결 리스트를 위한 스마트 생성자 5": ```coq
   xsimpl. auto.
Qed.
```,
  "연결 리스트를 위한 스마트 생성자 6": [
위의 증명은 `xchanges` 택틱을 사용하면 크게 줄일 수 있습니다. 이 택틱은 `xchange` `<-` `E` 뒤에 `xsimpl`을 붙인 것의 약칭입니다. 실제로는 한 걸음 더 나아가 `xchanges*` `<-` `E`를 사용하여 `xchanges` `<-` `E` 뒤에 `eauto`까지 호출합니다.
],
  "triple_mnil'": linked(16)[```coq
Lemma triple_mnil' :
  triple (mnil ())
    \[]
    (funloc p ⇒ MList nil p).
Proof using. xwp. xval. xchanges* <- (MList_nil null). Qed.

#[global] Hint Resolve triple_mnil : triple.
```],
  "mcons": linked(17)[```coq
Definition mcons : val :=
  <{ fun 'x 'q ⇒
       `{ head := 'x; tail := 'q } }>.
```],
  "triple_mcons": linked(18)[```coq
Lemma triple_mcons : ∀ x q,
  triple (mcons x q)
    \[]
    (funloc p ⇒ p ~~~> `{ head := x ; tail := q }).
```],
  "연결 리스트를 위한 스마트 생성자 7": linked(19)[```coq
Proof using. xwp. xapp triple_new_hrecord_2; auto. xsimpl*. Qed.
```],
  "triple_mcons'": linked(20)[```coq
Lemma triple_mcons' : ∀ L x q,
  triple (mcons x q)
    (MList L q)
    (funloc p ⇒ MList (x::L) p).
Proof using.
  intros. xapp triple_mcons.
  intros p. xchange <- MList_cons. xsimpl*.
Qed.
```],
  "연결 리스트를 위한 스마트 생성자 8": [
실제로는 이 두 번째 명세가 첫 번째 명세보다 더 자주 유용하므로, 이것을 `xapp`용 데이터베이스에 등록합니다. 필요한 곳에서는 여전히 `xapp` `triple_mcons`를 호출하여 첫 번째 명세를 활용할 수 있습니다.
],
  "연결 리스트를 위한 스마트 생성자 9": ```coq
#[global] Hint Resolve triple_mcons' : triple.
```,
  // 리스트 복사 함수
  "mcopy": linked(21)[```coq
Definition mcopy : val :=
  <{ fix 'f 'p ⇒
       let 'b = ('p = null) in
       if 'b
         then mnil ()
         else
           let 'x = 'p`.head in
           let 'q = 'p`.tail in
           let 'q₂ = ('f 'q) in
           mcons 'x 'q₂ }>.
```],
  "triple_mcopy": linked(22)[```coq
Lemma triple_mcopy : ∀ L p,
  triple (mcopy p)
    (MList L p)
    (funloc p' ⇒ (MList L p) \* (MList L p')).
```],
  "리스트 복사 함수 1": linked(23)[```coq
Proof using.
  intros. gen p. induction_wf IH: list_sub L.
  xwp. xapp. xchange MList_if. xif.
  { intros C.
```],
  "리스트 복사 함수 2": [
`C`는 단순히 `p` `=` `null`이 아니라 사실은 `val_loc` `p` `=` `val_loc` `null`이라는 점에 유의하세요. `subst`를 호출해도 아무 일도 일어나지 않는 이유가 이 때문입니다. 필요하다면 TLC 택틱인 `inverts` `C`나 `invert` `C`를 사용해 이 등식을 활용하세요. 다만 이 증명에서는 그럴 필요가 없습니다.
],
  "리스트 복사 함수 3": linked(24)[```coq
    case_if. (* p ≠ null 인 경우를 자동으로 배제합니다 *)
    xpull. intros E. subst L.
    xapp. xsimpl. { auto. }
    subst. xchange <- MList_nil. auto. }
  { intros C. case_if. (* p = null 인 경우를 자동으로 배제합니다 *)
    xpull. intros x q L' E. subst L.
    xapp. xapp. xapp. intros q'.
    xapp. intros p'.
    xchange <- MList_cons. xsimpl. auto. }
Qed.
```],
  "리스트 복사 함수 4": [
Rocq 전문가라면 보통 같은 증명 스크립트를 다음과 같이 더 간결하게 작성할 것입니다. 새 이름 대신 토큰 `→`을 주면 즉석에서 치환하라는 뜻이 되고, 택틱 뒤의 별표 토큰은 `eauto` 호출을 뜻한다는 것을 떠올려 봅시다.
],
  "triple_mcopy'": linked(25)[```coq
Lemma triple_mcopy' : ∀ L p,
  triple (mcopy p)
    (MList L p)
    (funloc p' ⇒ (MList L p) \* (MList L p')).
Proof using.
  intros. gen p. induction_wf IH: list_sub L.
  xwp. xapp. xchange MList_if. xif; intros C; case_if; xpull.
  { intros →. xapp. xsimpl*. subst. xchange* <- MList_nil. }
  { intros x q L' →. xapp. xapp. xapp. intros q'.
    xapp. intros p'. xchange <- MList_cons. xsimpl*. }
Qed.
```],
  // 리스트 길이 함수
  "mlength": linked(26)[```coq
Definition mlength : val :=
  <{ fix 'f 'p ⇒
       let 'b = ('p = null) in
       if 'b
         then 0
         else (let 'q = 'p`.tail in
               let 'n = 'f 'q in
               'n + 1) }>.
```],
  "연습문제 triple_mlength": body => [
==== 연습문제: 별 3개, 표준, 특히 유용 (triple\_mlength) <slf-Repr-lab60>

#body
],
  "triple_mlength": linked(27)[```coq
Lemma triple_mlength : ∀ L p,
  triple (mlength p)
    (MList L p)
    (fun r ⇒ \[r = val_int (length L)] \* (MList L p)).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 리스트 길이 함수의 다른 구현
  "acclength": linked(28)[```coq
Definition acclength : val :=
  <{ fix 'f 'c 'p ⇒
       let 'b = ('p ≠ null) in
       if 'b then
         incr 'c;
         let 'q = 'p`.tail in
         'f 'c 'q
       end }>.

Definition mlength' : val :=
  <{ fun 'p ⇒
       let 'c = ref 0 in
       acclength 'c 'p;
       get_and_free 'c }>.
```],
  "연습문제 triple_mlength'": body => [
==== 연습문제: 별 3개, 표준, 특히 유용 (triple\_mlength') <slf-Repr-lab62>

#body
],
  "triple_mlength'": linked(29)[```coq
(* 여기를 채우세요 *)

Lemma triple_mlength' : ∀ L p,
  triple (mlength' p)
    (MList L p)
    (fun r ⇒ \[r = val_int (length L)] \* (MList L p)).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 리스트 해제 함수
  "mfree": linked(30)[```coq
Definition mfree : val :=
  <{ fix 'f 'p ⇒
       let 'b = ('p ≠ null) in
       if 'b then
         let 'q = 'p`.tail in
         delete 'p;
         'f 'q
       end }>.
```],
  "연습문제 Triple_mfree": body => [
==== 연습문제: 별 3개, 표준, 특히 유용 (Triple\_mfree) <slf-Repr-lab64>

#body
],
  "triple_mfree": linked(31)[```coq
Lemma triple_mfree : ∀ L p,
  triple (mfree p)
    (MList L p)
    (fun _ ⇒ \[]).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 리스트 제자리 뒤집기 함수
  "mrev_aux": linked(32)[```coq
Definition mrev_aux : val :=
  <{ fix 'f 'p₁ 'p₂ ⇒
       let 'b = ('p₂ = null) in
       if 'b
         then 'p₁
         else (
           let 'p₃ = 'p₂`.tail in
           'p₂`.tail := 'p₁;
           'f 'p₂ 'p₃) }>.

Definition mrev : val :=
  <{ fun 'p ⇒
       mrev_aux null 'p }>.
```],
  "연습문제 triple_mrev": body => [
==== 연습문제: 별 4개, 표준, 선택 (triple\_mrev) <slf-Repr-lab66>

#body
],
  "triple_mrev": linked(33)[```coq
(* 여기를 채우세요 *)

Lemma triple_mrev : ∀ L p,
  triple (mrev p)
    (MList L p)
    (funloc q ⇒ MList (rev L) q).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 더 자세히
  // 리스트와 크기로 표현한 스택
  "리스트와 크기로 표현한 스택 1": linked(34)[```coq
Module SizedStack.
```],
  "data": linked(35)[```coq
Definition data : field := 0%nat.
Definition size : field := 1%nat.
```],
  "Stack": linked(36)[```coq
Definition Stack (L:list val) (s:loc) : hprop :=
  \∃ p, s ~~~>`{ data := p; size := length L } \* (MList L p).
```],
  "create": linked(37)[```coq
Definition create : val :=
  <{ fun 'u ⇒
      `{ data := null; size := 0 } }>.

Lemma triple_create :
  triple (create ())
    \[]
    (funloc s ⇒ Stack nil s).
Proof using.
  xwp. xapp triple_new_hrecord_2; auto. intros s.
  unfold Stack. xsimpl*. xchange* <- (MList_nil null).
Qed.
```],
  "sizeof": linked(38)[```coq
Definition sizeof : val :=
  <{ fun 'p ⇒
      'p`.size }>.

Lemma triple_sizeof : ∀ L s,
  triple (sizeof s)
    (Stack L s)
    (fun r ⇒ \[r = length L] \* Stack L s).
Proof using.
  xwp. unfold Stack. xpull. intros p. xapp. xsimpl*.
Qed.
```],
  "push": linked(39)[```coq
Definition push : val :=
  <{ fun 's 'x ⇒
       let 'p = 's`.data in
       let 'p₂ = mcons 'x 'p in
       's`.data := 'p₂;
       let 'n = 's`.size in
       let 'n₂ = 'n + 1 in
       's`.size := 'n₂ }>.
```],
  "연습문제 triple_push": body => [
==== 연습문제: 별 3개, 표준, 특히 유용 (triple\_push) <slf-Repr-lab69>

#body
],
  "triple_push": linked(40)[```coq
Lemma triple_push : ∀ L s x,
  triple (push s x)
    (Stack L s)
    (fun u ⇒ Stack (x::L) s).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "pop": linked(41)[```coq
Definition pop : val :=
  <{ fun 's ⇒
       let 'p = 's`.data in
       let 'x = 'p`.head in
       let 'p₂ = 'p`.tail in
       delete 'p;
       's`.data := 'p₂;
       let 'n = 's`.size in
       let 'n₂ = 'n - 1 in
       's`.size := 'n₂;
       'x }>.
```],
  "연습문제 triple_pop": body => [
==== 연습문제: 별 4개, 표준, 특히 유용 (triple\_pop) <slf-Repr-lab70>

#body
],
  "리스트와 크기로 표현한 스택 2": [
`pop` 연산에 대한 다음 명세를 증명하세요. 힌트: 위의 증명들에서처럼 `Stack`의 정의를 펼쳐야 하고, 어느 시점에서는 `L`을 destruct하고 싶어질 것입니다.
],
  "triple_pop": linked(42)[```coq
Lemma triple_pop : ∀ L s,
  L ≠ nil →
  triple (pop s)
    (Stack L s)
    (fun x ⇒ \∃ L', \[L = x::L'] \* Stack L' s).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "top": linked(43)[```coq
Definition top : val :=
  <{ fun 's ⇒
       let 'p = 's`.data in
       'p`.head }>.
```],
  "연습문제 triple_top": body => [
==== 연습문제: 별 2개, 표준, 선택 (triple\_top) <slf-Repr-lab71>

#body
],
  "triple_top": linked(44)[```coq
Lemma triple_top : ∀ L s,
  L ≠ nil →
  triple (top s)
    (Stack L s)
    (fun x ⇒ \∃ L', \[L = x::L'] \* Stack L s).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "리스트와 크기로 표현한 스택 3": linked(45)[```coq
End SizedStack.
```],
  // 트리 표현 술어 MTree의 형식화
  "tree": linked(46)[```coq
Inductive tree : Type :=
  | Leaf : tree
  | Node : int → tree → tree → tree.

Implicit Types T : tree.
```],
  "item": linked(47)[```coq
Definition item : field := 0%nat.
Definition left : field := 1%nat.
Definition right : field := 2%nat.
```],
  "MTree": linked(48)[```coq
Fixpoint MTree (T:tree) (p:loc) : hprop :=
  match T with
  | Leaf ⇒ \[p = null]
  | Node n T₁ T₂ ⇒ \∃ p₁ p₂,
         (p ~~~>`{ item := n; left := p₁; right := p₂ })
      \* (MTree T₁ p₁)
      \* (MTree T₂ p₂)
  end.
```],
  // MTree의 다른 특성화
  "MTree_Leaf": linked(49)[```coq
Lemma MTree_Leaf : ∀ p,
  (MTree Leaf p) = \[p = null].
Proof using. auto. Qed.

Lemma MTree_Node : ∀ p n T₁ T₂,
  (MTree (Node n T₁ T₂) p) =
  \∃ p₁ p₂,
       (p ~~~>`{ item := n; left := p₁; right := p₂ })
    \* (MTree T₁ p₁) \* (MTree T₂ p₂).
Proof using. auto. Qed.
```],
  "MTree_if": linked(50)[```coq
Lemma MTree_if : ∀ (p:loc) (T:tree),
      (MTree T p)
  ==> (If p = null
        then \[T = Leaf]
        else \∃ n p₁ p₂ T₁ T₂, \[T = Node n T₁ T₂]
             \* (p ~~~>`{ item := n; left := p₁; right := p₂ })
             \* (MTree T₁ p₁) \* (MTree T₂ p₂)).
Proof using.
  intros. destruct T as [|n T₁ T₂].
  { xchange MTree_Leaf. intros M. case_if. xsimpl*. }
  { xchange MTree_Node. intros p₁ p₂.
    xchange hrecord_not_null. intros N. case_if. xsimpl*. }
Qed.
```],
  "MTree의 다른 특성화 1": linked(51)[```coq
Opaque MTree.
```],
  // MTree를 위한 추가 도구
  "tree_sub": linked(52)[```coq
Inductive tree_sub : binary (tree) :=
  | tree_sub_1 : ∀ n T₁ T₂,
      tree_sub T₁ (Node n T₁ T₂)
  | tree_sub_2 : ∀ n T₁ T₂,
      tree_sub T₂ (Node n T₁ T₂).

Lemma tree_sub_wf : wf tree_sub.
Proof using.
  intros T. induction T; constructor; intros t' H; inversions¬H.
Qed.

#[global] Hint Resolve tree_sub_wf : wf.
```],
  "mnode": linked(53)[```coq
Definition mnode : val :=
  val_new_hrecord_3 item left right.
```],
  "triple_mnode": linked(54)[```coq
Lemma triple_mnode : ∀ n p₁ p₂,
  triple (mnode n p₁ p₂)
    \[]
    (funloc p ⇒ p ~~~> `{ item := n ; left := p₁ ; right := p₂ }).
Proof using. intros. apply triple_new_hrecord_3; auto. Qed.
```],
  "연습문제 triple_mnode'": body => [
==== 연습문제: 별 2개, 표준, 선택 (triple\_mnode') <slf-Repr-lab75>

#body
],
  "triple_mnode'": linked(55)[```coq
Lemma triple_mnode' : ∀ T₁ T₂ n p₁ p₂,
  triple (mnode n p₁ p₂)
    (MTree T₁ p₁ \* MTree T₂ p₂)
    (funloc p ⇒ MTree (Node n T₁ T₂) p).
Proof using. (* 여기를 채우세요 *) Admitted.

#[global] Hint Resolve triple_mnode' : triple.
☐
```],
  // 트리의 깊은 복사
  "tree_copy": linked(56)[```coq
Definition tree_copy :=
  <{ fix 'f 'p ⇒
       let 'b = ('p = null) in
       if 'b then null else (
         let 'n = 'p`.item in
         let 'p₁ = 'p`.left in
         let 'p₂ = 'p`.right in
         let 'q₁ = 'f 'p₁ in
         let 'q₂ = 'f 'p₂ in
         mnode 'n 'q₁ 'q₂
      ) }>.
```],
  "연습문제 triple_tree_copy": body => [
==== 연습문제: 별 3개, 표준, 특히 유용 (triple\_tree\_copy) <slf-Repr-lab77>

#body
],
  "triple_tree_copy": linked(57)[```coq
Lemma triple_tree_copy : ∀ p T,
  triple (tree_copy p)
    (MTree T p)
    (funloc q ⇒ (MTree T p) \* (MTree T q)).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 트리 항목의 합 계산
  "treeacc": linked(58)[```coq
Definition treeacc : val :=
  <{ fix 'f 'c 'p ⇒
       let 'b = ('p ≠ null) in
       if 'b then
         let 'm = ! 'c in
         let 'x = 'p`.item in
         let 'm₂ = 'm + 'x in
         'c := 'm₂;
         let 'p₁ = 'p`.left in
         'f 'c 'p₁;
         let 'p₂ = 'p`.right in
         'f 'c 'p₂
       end }>.

Definition mtreesum : val :=
  <{ fun 'p ⇒
       let 'c = ref 0 in
       treeacc 'c 'p;
       get_and_free 'c }>.
```],
  "treesum": linked(59)[```coq
Fixpoint treesum (T:tree) : int :=
  match T with
  | Leaf ⇒ 0
  | Node n T₁ T₂ ⇒ n + treesum T₁ + treesum T₂
  end.
```],
  "연습문제 triple_mtreesum": body => [
==== 연습문제: 별 4개, 표준, 선택 (triple\_mtreesum) <slf-Repr-lab79>

#body
],
  "triple_mtreesum": linked(60)[```coq
(* 여기를 채우세요 *)

Lemma triple_mtreesum : ∀ T p,
  triple (mtreesum p)
    (MTree T p)
    (fun r ⇒ \[r = treesum T] \* (MTree T p)).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 지역 상태를 가진 카운터 함수의 검증
  "create_counter": linked(61)[```coq
Definition create_counter : val :=
  <{ fun 'u ⇒
       let 'p = ref 0 in
       (fun_ 'u ⇒ (incr 'p; !'p)) }>.
```],
  "CounterSpec": linked(62)[```coq
Definition CounterSpec (f:val) (p:loc) : Prop :=
  ∀ m, triple (f ())
                    (p ~~> m)
                    (fun r ⇒ \[r = m+1] \* p ~~> (m+1)).

Implicit Type f : val.
```],
  "triple_create_counter": linked(63)[```coq
Lemma triple_create_counter :
  triple (create_counter ())
    \[]
    (fun f ⇒ \∃ p, (p ~~> 0) \* \[CounterSpec f p]).
```],
  "지역 상태를 가진 카운터 함수의 검증 1": ```coq
Proof using.
  xwp. xapp. intros p.
  xfun. intros f Hf.
  xsimpl.
  { intros m.
    (* 함수 f 호출에 대해 추론하려면 Hf를 활용하면 되는데, apply Hf를 호출하여
       명시적으로 활용하거나 xapp을 호출하여 자동으로 활용할 수 있습니다. *)
    xapp.
    xapp. xapp. xsimpl. auto. }
Qed.
```,
  "IsCounter": linked(64)[```coq
Definition IsCounter (f:val) (n:int) : hprop :=
  \∃ p, p ~~> n \* \[CounterSpec f p].
```],
  "triple_create_counter_abstract": linked(65)[```coq
Lemma triple_create_counter_abstract :
  triple (create_counter ())
    \[]
    (fun f ⇒ IsCounter f 0).
```],
  "지역 상태를 가진 카운터 함수의 검증 2": linked(66)[```coq
Proof using. unfold IsCounter. apply triple_create_counter. Qed.
```],
  "연습문제 triple_apply_counter_abstract": body => [
==== 연습문제: 별 4개, 표준, 특히 유용 (triple\_apply\_counter\_abstract) <slf-Repr-lab81>

#body
],
  "triple_apply_counter_abstract": linked(67)[```coq
Lemma triple_apply_counter_abstract : ∀ f n,
  triple (f ())
    (IsCounter f n)
    (fun r ⇒ \[r = n+1] \* (IsCounter f (n+1))).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "지역 상태를 가진 카운터 함수의 검증 3": linked(68)[```coq
Opaque IsCounter.
```],
  "test_counter": linked(69)[```coq
Definition test_counter : val :=
  <{ fun 'u ⇒
       let 'c₁ = create_counter () in
       let 'c₂ = create_counter () in
       let 'n₁ = 'c₁ () in
       let 'n₂ = 'c₂ () in
       let 'n₃ = 'c₁ () in
       'n₂ + 'n₃ }>.
```],
  "연습문제 triple_test_counter": body => [
==== 연습문제: 별 2개, 표준, 선택 (triple\_test\_counter) <slf-Repr-lab82>

#body
],
  "triple_test_counter": linked(70)[```coq
Lemma triple_test_counter :
  triple (test_counter ())
    \[]
    (fun r ⇒ \[r = 3] \* (\∃ H, H)).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 선택 자료
  // 고차 반복 연산자의 명세
  "repeat": linked(71)[```coq
Definition repeat : val :=
  <{ fix 'g 'f 'n ⇒
       let 'b = ('n > 0) in
       if 'b then
         'f ();
         let 'n₂ = 'n - 1 in
         'g 'f 'n₂
       end }>.
```],
  "고차 반복 연산자의 명세 1": ```coq
n ≥ 0 →
Hypothesis_on_f →
triple (repeat f n)
  (I 0)
  (fun u ⇒ I n)
```,
  "고차 반복 연산자의 명세 2": ```coq
∀ i,
0 ≤ i < n →
triple (f ())
  (I i)
  (fun u ⇒ I (i+1))
```,
  "triple_repeat": linked(72)[```coq
Lemma triple_repeat : ∀ (I:int→hprop) (f:val) (n:int),
  n ≥ 0 →
  (∀ i, 0 ≤ i < n →
    triple (f ())
      (I i)
      (fun u ⇒ I (i+1))) →
  triple (repeat f n)
    (I 0)
    (fun u ⇒ I n).
Proof using.
  introv Hn Hf.
```],
  "고차 반복 연산자의 명세 3": ```coq
∀ m, 0 ≤ m ≤ n →
triple (repeat f m)
  (I (n-m))
  (fun u ⇒ I n))
```,
  "고차 반복 연산자의 명세 4": [
일반화된 명세가 `triple_repeat`의 진술을 함축함을 보이기 위해, `cut`의 변형인 TLC 택틱 `cuts`를 사용합니다.
],
  "고차 반복 연산자의 명세 5": linked(73)[```coq
  cuts G: (∀ m, 0 ≤ m ≤ n →
    triple (repeat f m)
      (I (n-m))
      (fun u ⇒ I n)).
  { replace 0 with (n - n). { eapply G. math. } { math. } }
```],
  "고차 반복 연산자의 명세 6": ```coq
  intros m. induction_wf IH: (downto 0) m. intros Hm.
  xwp. xapp. xif; intros C.
```,
  "고차 반복 연산자의 명세 7": ```coq
  { xapp. { math. } xapp.
```,
  "고차 반복 연산자의 명세 8": ```coq
    xapp. { math. } { math. }
```,
  "고차 반복 연산자의 명세 9": [
산술 등식 하나를 활용해야 합니다. 이를 위해 `math_rewrite`를 사용하는데, 이는 `math` 택틱으로 증명한 등식을 단언한 뒤 곧바로 그 등식으로 `rewrite`를 호출해 주는 편리한 TLC 택틱입니다.
],
  "고차 반복 연산자의 명세 10": linked(74)[```coq
    math_rewrite ((n - m) + 1 = n - (m - 1)). xsimpl. }
```],
  "고차 반복 연산자의 명세 11": linked(75)[```coq
  { xval. math_rewrite (n - m = n). xsimpl. }
Qed.
```],
  // 가변 리스트에 대한 반복자의 명세
  "miter": linked(76)[```coq
Definition miter : val :=
  <{ fix 'g 'f 'p ⇒
       let 'b = ('p ≠ null) in
       if 'b then
         let 'x = 'p`.head in
         'f 'x;
         let 'q = 'p`.tail in
         'g 'f 'q
       end }>.
```],
  "연습문제 triple_miter": body => [
==== 연습문제: 별 5개, 표준, 특히 유용 (triple\_miter) <slf-Repr-lab86>

#body
],
  "triple_miter": linked(77)[```coq
Lemma triple_miter : ∀ (I:list val→hprop) L (f:val) p,
  (∀ x L₁ L₂, L = L₁++x::L₂ →
    triple (f x)
      (I L₁)
      (fun u ⇒ I (L₁++(x::nil)))) →
  triple (miter f p)
    (MList L p \* I nil)
    (fun u ⇒ MList L p \* I L).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 반복자를 사용한 가변 리스트의 길이 계산
  "연습문제 triple_mlength_using_miter": body => [
==== 연습문제: 별 4개, 표준, 특히 유용 (triple\_mlength\_using\_miter) <slf-Repr-lab88>

#body
],
  "mlength_using_miter": linked(78)[```coq
Definition mlength_using_miter : val :=
  <{ fun 'p ⇒
       let 'c = ref 0 in
       let 'f = (fun_ 'x ⇒ incr 'c) in
       miter 'f 'p;
       get_and_free 'c }>.

Lemma triple_mlength_using_miter : ∀ p L,
  triple (mlength_using_miter p)
    (MList L p)
    (fun r ⇒ \[r = length L] \* MList L p).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 연속 전달 스타일의 팩토리얼 함수
  "cps_facto_aux": linked(79)[```coq
Definition cps_facto_aux : val :=
  <{ fix 'f 'n 'k ⇒
       let 'b = 'n ≤ 1 in
       if 'b
         then 'k 1
         else let 'k₂ = (fun_ 'r ⇒ let 'r₂ = 'n * 'r in 'k 'r₂) in
              let 'n₂ = 'n - 1 in
              'f 'n₂ 'k₂ }>.

Definition cps_facto : val :=
  <{ fun 'n  ⇒
       let 'k = (fun_ 'r ⇒ 'r) in
       cps_facto_aux 'n 'k }>.

Import Facto.
```],
  "연습문제 triple_cps_facto_aux": body => [
==== 연습문제: 별 4개, 표준, 선택 (triple\_cps\_facto\_aux) <slf-Repr-lab90>

#body
],
  "연속 전달 스타일의 팩토리얼 함수 1": [
`cps_facto_aux`를 검증하세요. 힌트: 귀납법을 준비하려면 늘 쓰던 패턴인 `induction_wf` `IH:` `(downto` `0)` `n`을 사용하세요. 함수 정의에 대해 추론하려면 `xfun`을 사용하세요. 재귀 호출에 대해 추론하려면 귀납 가설 `IH`를 활용해야 하는데, 이 가설은 `int→int` 타입의 함수 `F`에 대해 전칭 양화되어 있습니다. 이를 활용하려면 `xapp` `(>>` `IH` `(fun` `a` `⇒` `..))` 구문을 사용하세요. 여기에 제공하는 함수는 코드에 나타나는 연속 `k₂`의 동작을 기술해야 합니다. 수학적 추론에는 `factorec`의 증명에서와 같은 패턴을 사용하여 `rewrite` `facto_init`과 `rewrite` `(@facto_step` `n)` 택틱을 적용하세요.
],
  "triple_cps_facto_aux": linked(80)[```coq
Lemma triple_cps_facto_aux : ∀ (n:int) (k:val) (F:int→int),
  n ≥ 0 →
  (∀ (a:int), triple (k a) \[] (fun r ⇒ \[r = F a])) →
  triple (cps_facto_aux n k)
    \[]
    (fun r ⇒ \[r = F (facto n)]).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 triple_cps_facto": body => [
==== 연습문제: 별 2개, 표준, 선택 (triple\_cps\_facto) <slf-Repr-lab91>

#body
],
  "연속 전달 스타일의 팩토리얼 함수 2": [
`cps_facto`를 검증하세요. 힌트: `xapp` `(>>` `triple_cps_append_aux` `F)` 구문을 사용하여 항등 연속의 동작을 기술하는 함수 `F`를 제공하세요.
],
  "triple_cps_facto": linked(81)[```coq
Lemma triple_cps_facto : ∀ n,
  n ≥ 0 →
  triple (cps_facto n)
    \[]
    (fun r ⇒ \[r = facto n]).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 연속 전달 스타일의 제자리 연결 함수
  "cps_append_aux": linked(82)[```coq
Definition cps_append_aux : val :=
  <{ fix 'f 'p₁ 'p₂ 'k ⇒
       let 'b = ('p₁ = null) in
       if 'b
         then 'k 'p₂
         else
           let 'q₁ = 'p₁`.tail in
           let 'k₂ = (fun_ 'r ⇒ ('p₁`.tail := 'r; 'k 'p₁)) in
           'f 'q₁ 'p₂ 'k₂ }>.

Definition cps_append : val :=
  <{ fun 'p₁ 'p₂ ⇒
      let 'f = (fun_ 'r ⇒ 'r) in
      cps_append_aux 'p₁ 'p₂ 'f }>.
```],
  "triple_cps_append": ```coq
Lemma triple_cps_append : ∀ (L₁ L₂:list val) (p₁ p₂:loc),
  triple (cps_append p₁ p₂)
    (MList L₁ p₁ \* MList L₂ p₂)
    (funloc p₃ ⇒ MList (L₁++L₂) p₃).
```,
  "연습문제 triple_cps_append_aux": body => [
==== 연습문제: 별 5개, 표준, 선택 (triple\_cps\_append\_aux) <slf-Repr-lab93>

#body
],
  "연속 전달 스타일의 제자리 연결 함수 1": [
`cps_append_aux`의 명세에는 연속 `k`의 동작을 기술하는 가설이 들어 있습니다. 이 함수에 대해서는, 그리고 더 일반적으로 CPS 형태의 코드에 대해서는 프레임 성질을 쉽게 활용할 수 없으므로, "상태의 나머지 부분"을 기술하기 위해 힙 술어 `H`에 대해 명시적으로 양화해야 합니다. 이 명세를 증명하세요. 힌트: `xapp` `(>>` `IH` `H')` 구문을 사용하면 귀납 가설 `IH`를 특정 힙 술어 `H'`에 대해 인스턴스화할 수 있습니다.
],
  "triple_cps_append_aux": linked(83)[```coq
Lemma triple_cps_append_aux : ∀ H Q (L₁ L₂:list val) (p₁ p₂:loc) (k:val),
  (∀ (p₃:loc), triple (k p₃) (MList (L₁ ++ L₂) p₃ \* H) Q) →
  triple (cps_append_aux p₁ p₂ k)
    (MList L₁ p₁ \* MList L₂ p₂ \* H)
    Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 triple_cps_append": body => [
==== 연습문제: 별 3개, 표준, 선택 (triple\_cps\_append) <slf-Repr-lab94>

#body
],
  "연속 전달 스타일의 제자리 연결 함수 2": [
`cps_append`를 검증하세요. 힌트: `@triple_cps_append_aux` `H'` `Q'` 구문을 사용하여 보조 함수의 명세를 특정 사전 조건과 사후 조건으로 특수화하세요.
],
  "연속 전달 스타일의 제자리 연결 함수 3": linked(84)[```coq
Lemma triple_cps_append : ∀ (L₁ L₂:list val) (p₁ p₂:loc),
  triple (cps_append p₁ p₂)
    (MList L₁ p₁ \* MList L₂ p₂)
    (funloc p₃ ⇒ MList (L₁++L₂) p₃).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 역사적 배경
  "역사적 배경 1": ```coq
(* 2026-08-24 10:09 *)
```,
  // Lean 판에 처음에 없던 장으로 가는 링크 (Lean 판은 그 장이 들어오기 전까지 글자만 씁니다)
  "링크 slf-Basic": body => link(<slf-Basic>, body),
  "링크 slf-Preface": body => link(<slf-Preface>, body),
  "링크 slf-Records": body => link(<slf-Records>, body),
  "링크 slf-Affine": body => link(<slf-Affine>, body),
  "링크 slf-Bib-Reynolds-2000": body => link(<slf-Bib-Reynolds-2000>, body),
  "링크 slf-Bib-O_27_Hearn_2c_-Reynolds_2c__and_Yang_2001": body => link(<slf-Bib-O_27_Hearn_2c_-Reynolds_2c__and_Yang_2001>, body),
  "링크 slf-Bib-Ni_2c_-Shao_2006": body => link(<slf-Bib-Ni_2c_-Shao_2006>, body),
  "링크 slf-Bib-Chargu_e9_raud-2011": body => link(<slf-Bib-Chargu_e9_raud-2011>, body),
)

#repr-chapter(..side(ids, parts))

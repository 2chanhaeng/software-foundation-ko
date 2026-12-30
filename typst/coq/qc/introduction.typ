// 소개: 이 판의 몫. 본문은 /common/qc/introduction.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/qc/introduction.typ": introduction
#show: chapter
#let linked = link-table(read("introduction.links.tsv"))

#let ids = (
  "Introduction": <qc-Introduction>,
  "테스팅 맛보기": <qc-Introduction-lab5>,
  "개요": <qc-Introduction-lab8>,
)

#let parts = (
  // Introduction
  // 테스팅 맛보기
  "remove": linked(1)[```coq
Fixpoint remove (x : nat) (l : list nat) : list nat :=
  match l with
    | []   ⇒ []
    | h::t ⇒ if h =? x then t else h :: remove x t
  end.
```],
  "removeP": linked(2)[```coq
Conjecture removeP : ∀ x l,  ¬ (In x (remove x l)).
```],
  "테스팅 맛보기 1": [
\...이 속성은 어떤 `x`와 `l`에 대해서도 `remove` `x` `l`의 결과에 `x`가 결코 나타나지 않는다는 뜻입니다. (`Conjecture` `foo...`는 `Theorem` `foo...` `Admitted.`와 같은 뜻입니다. 형식적으로 `foo`는 공리로 취급됩니다.)
],
  "테스팅 맛보기 2": ```coq
(* QuickChick removeP. *)
```,
  "테스팅 맛보기 3": [
(앞 줄의 주석을 풀고 실행해 보세요.)
],
  "테스팅 맛보기 4": [
`QuickChick` 명령은 "실행 가능한" 속성(정확히 무슨 뜻인지는 나중에 살펴봅니다)을 받아서, 무작위로 생성한 수많은 입력에 대해 그 속성을 실행해 봄으로써 반증을 시도합니다. 그 결과 다음과 같은 출력이 나옵니다.
],
  "테스팅 맛보기 5": ```
       0
       [0, 0]
       Failed! After 17 tests and 12 shrinks
```,
  "테스팅 맛보기 6": [
이 출력은 `x`가 `0`이고 `l`이 0 두 개로 이루어진 원소 두 개짜리 리스트일 때 `remove`를 실행하면 속성 `removeP`가 성립하지 않는다는 뜻입니다.
],
  "테스팅 맛보기 7": [
이 예를 손에 쥐고 보면 `remove`의 `then` 분기에서 재귀 호출을 하지 않는다는 것을 알 수 있습니다. 그래서 `x`가 한 번만 삭제됩니다. 출력의 마지막 줄은 오류를 일으키는 입력을 찾기까지 17번의 테스트가 걸렸고, 그 입력을 최소 반례로 줄이는 데 12번의 "축소"가 걸렸다는 기록입니다.
],
  "연습문제 insertP": body => [
=== 연습문제: 별 1개, 표준 (insertP) <qc-Introduction-lab6>

#body
],
  "insert": linked(3)[```coq
Fixpoint insert x l :=
  match l with
  | [] ⇒ [x]
  | y::t ⇒ if y <? x then insert x t else y::t
  end.
```],
  "테스팅 맛보기 8": [
"수 `x`를 리스트 `l`에 삽입하면 언제나 `x`를 포함하는 리스트가 나온다"라는 속성을 작성하세요. QuickChick이 반례를 찾아내는지 확인하세요.
],
  "테스팅 맛보기 9": ```coq
(* 여기를 채우세요 *)
☐
```,
  "연습문제 insertP2": body => [
=== 연습문제: 별 2개, 표준 (insertP2) <qc-Introduction-lab7>

#body
],
  "테스팅 맛보기 10": [
다음 주장을 `Conjecture`로 옮겨 보세요(리스트 원소 여부는 `In`을 써서 나타냅니다). "모든 수 `x`와 `y`, 그리고 모든 리스트 `l`에 대해, `y`가 `l`에 있으면 `x`를 `l`에 삽입한 결과 리스트에도 `y`가 있다"(즉, `insert`는 `l`에 이미 있던 원소를 모두 보존한다). QuickChick이 반례를 찾아내는지 확인하세요.
],
  "테스팅 맛보기 11": ```coq
(* 여기를 채우세요 *)
☐
```,
  // 개요
  "개요 1": [
이 재료 하나하나는 나중에 자세히 파고들겠지만, 그 전에 잠시 옆길로 새서 Rocq의 _타입클래스_ 지원을 설명해야 합니다. QuickChick은 내부 구현에서도, 사용자에게 제공하는 프로그래밍 인터페이스에서도 타입클래스를 폭넓게 사용하기 때문입니다. 이 내용은 #link(<qc-Typeclasses>)[Typeclasses] 장에서 다룹니다.
],
  "개요 2": [
#link(<qc-QC>)[QC] 장에서는 QuickChick 자체의 핵심 개념과 기능을 다룹니다.
],
  "개요 3": [
#link(<qc-QuickChickTool>)[QuickChickTool] 장에서는 더 큰 규모의 프로젝트와 변이 테스팅을 지원하는 명령줄 도구 _quickChick_을 소개합니다.
],
  "개요 4": [
#link(<qc-QuickChickInterface>)[QuickChickInterface] 장은 QuickChick의 완전한 참고 매뉴얼입니다.
],
  "개요 5": ```coq
(* 2026-08-24 10:31 *)
```,
  // Lean 판에 처음에 없던 장으로 가는 링크 (Lean 판은 그 장이 들어오기 전까지 글자만 씁니다)
  "링크 qc-TImp": body => link(<qc-TImp>, body),
  "링크 qc-Postscript": body => link(<qc-Postscript>, body),
)

#introduction(..side(ids, parts))

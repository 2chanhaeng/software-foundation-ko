// 소개: 이 판의 몫. 본문은 /common/qc/introduction.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/qc/introduction.typ": introduction
#show: chapter

#let ids = (
  "Introduction": <qc-Introduction>,
  "테스팅 맛보기": <qc-Introduction--1>,
  "개요": <qc-Introduction--2>,
)

#let tokens = (
  "removeP": (body: [`RemoveP`], batchim: false),
)

#let parts = (
  // Introduction
  // 테스팅 맛보기
  "remove": [
```lean
namespace QC.Introduction

open Plausible
```

```lean
def remove (x : Nat) (l : List Nat) : List Nat :=
  match l with
  | [] => []
  | h :: t => if h = x then t else h :: remove x t
```
],
  "removeP": ```lean
def RemoveP : Prop :=
  ∀ (x : Nat) (l : List Nat), x ∉ remove x l
```,
  "테스팅 맛보기 1": [
\...이 속성은 어떤 `x`와 `l`에 대해서도 `remove x l`의 결과에 `x`가 결코 나타나지 않는다는 뜻입니다. (원문은 이 속성을 `Conjecture`로 선언합니다. 증명 없이 받아들이는 정리, 형식적으로는 공리입니다. Lean에는 그런 명령이 없으므로 여기서는 `def`로 명제에 `RemoveP`라는 이름만 붙여 둡니다. 이름을 붙였을 뿐 정리라고 주장하는 것은 아니므로, 이 명제가 거짓이어도 문제가 생기지 않습니다.)
],
  "테스팅 맛보기 2": code-role("error", expect: "Found a counter-example!")[```lean
#test ∀ (x : Nat) (l : List Nat), x ∉ remove x l
```],
  "테스팅 맛보기 3": [
(앞 줄에 커서를 두고 InfoView에서 결과를 확인해 보세요. `#test`에는 `RemoveP`라는 이름 대신 명제 자체를 적어 줍니다. 무엇을 생성해서 테스트할지는 명제의 `∀`를 보고 정하는데, 정의의 이름 뒤에 숨은 `∀`까지 들여다보지는 않기 때문입니다.)
],
  "테스팅 맛보기 4": [
`#test` 명령은 Lean의 속성 기반 테스팅 라이브러리인 Plausible이 제공합니다. 이 명령은 "실행 가능한" 속성(정확히 무슨 뜻인지는 나중에 살펴봅니다)을 받아서, 무작위로 생성한 수많은 입력에 대해 그 속성을 실행해 봄으로써 반증을 시도합니다. 입력이 무작위이므로 실행할 때마다 결과가 조금씩 다를 수 있지만, 대개 다음과 같은 오류가 보고됩니다.
],
  "테스팅 맛보기 5": ```
===================
Found a counter-example!
x := 0
l := [0, 0]
issue: ¬⋯ does not hold
(7 shrinks)
-------------------
```,
  "테스팅 맛보기 6": [
이 출력은 `x`가 `0`이고 `l`이 0 두 개로 이루어진 원소 두 개짜리 리스트일 때 `remove`를 실행하면 속성 `RemoveP`가 성립하지 않는다는 뜻입니다. `issue:` 줄은 이 입력에서 거짓이 된 명제를 보여 줍니다. 다만 Plausible은 리스트 원소 여부를 나타내는 명제를 글로 옮기는 방법을 모르기 때문에, 그 부분을 `⋯`로 줄여 씁니다.
],
  "테스팅 맛보기 7": [
이 예를 손에 쥐고 보면 `remove`의 `then` 분기에서 재귀 호출을 하지 않는다는 것을 알 수 있습니다. 그래서 `x`가 한 번만 삭제됩니다. 출력의 `(7 shrinks)`는 처음 찾아낸 반례를 최소 반례로 줄이는 데 7번의 "축소"가 걸렸다는 기록입니다. (QuickChick과 달리 Plausible은 반례를 찾기까지 테스트를 몇 번 했는지는 알려 주지 않습니다.)
],
  "연습문제 insertP": body => exercise(stars: 1, name: "insertP", body),
  "insert": ```lean
def insert (x : Nat) (l : List Nat) : List Nat :=
  match l with
  | [] => [x]
  | y :: t => if y < x then insert x t else y :: t
```,
  "테스팅 맛보기 8": [
"수 `x`를 리스트 `l`에 삽입하면 언제나 `x`를 포함하는 리스트가 나온다"라는 속성을 작성하세요. `#test`가 반례를 찾아내는지 확인하세요.
],
  "테스팅 맛보기 9": ```lean
--  여기를 채우세요
```,
  "연습문제 insertP2": body => exercise(stars: 2, name: "insertP2", body),
  "테스팅 맛보기 10": [
다음 주장을 Lean 명제로 옮겨 보세요(리스트 원소 여부는 `∈`로 나타냅니다). "모든 수 `x`와 `y`, 그리고 모든 리스트 `l`에 대해, `y`가 `l`에 있으면 `x`를 `l`에 삽입한 결과 리스트에도 `y`가 있다"(즉, `insert`는 `l`에 이미 있던 원소를 모두 보존한다). `#test`가 반례를 찾아내는지 확인하세요.
],
  "테스팅 맛보기 11": ```lean
--  여기를 채우세요
```,
  // 개요
  "개요 1": [
이 재료 하나하나는 나중에 자세히 파고들겠지만, 그 전에 잠시 옆길로 새서 Lean의 _타입클래스_ 이야기를 조금 더 해야 합니다. Plausible은 내부 구현에서도, 사용자에게 제공하는 프로그래밍 인터페이스에서도 타입클래스를 폭넓게 사용하기 때문입니다. 타입클래스의 기초는 _Logical Foundations_의 #xlink(<lf-Typeclasses>)[Typeclasses] 장에서 다루었고, 이 권의 #link(<qc-Typeclasses>)[Typeclasses] 장에서는 테스팅에 쓰이는 타입클래스를 중심으로 조금 더 깊이 들어갑니다.
],
  "개요 2": [
#link(<qc-QC>)[QC] 장에서는 Plausible 자체의 핵심 개념과 기능을 다룹니다.
],
  "개요 3": [
#link(<qc-QuickChickTool>)[QuickChickTool] 장에서는 더 큰 규모의 프로젝트와 변이 테스팅을 지원하는 명령줄 도구 `qctool`을 소개합니다. 원문의 이 장은 QuickChick의 명령줄 도구 _quickChick_을 다루는데, Plausible에는 그런 도구가 없어서 이 한국어판이 Lean으로 만들었습니다.
],
  "개요 4": [
#link(<qc-QuickChickInterface>)[QuickChickInterface] 장은 Plausible의 인터페이스를 정리한 참고 자료입니다.
],
  "개요 5": ```lean
end QC.Introduction
```,
  // 이 장보다 나중에 이 판에 들어온 장으로 가는 링크
  "링크 qc-TImp": body => link(<qc-TImp>, body),
  "링크 qc-Postscript": body => link(<qc-Postscript>, body),
)

#introduction(..side(ids, parts, tokens: tokens))

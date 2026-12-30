// Extraction: Rocq에서 OCaml 추출하기: 이 판의 몫. 본문은 /common/lf/extraction.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/lf/extraction.typ": extraction
#show: chapter
#let linked = link-table(read("extraction.links.tsv"))

#let ids = (
  "Extraction": <lf-Extraction>,
  "완전한 예제": <lf-Extraction-lab500>,
  "논의": <lf-Extraction-lab501>,
  "더 나아가기": <lf-Extraction-lab502>,
)

#let parts = (
  // Extraction
  "Extraction 1": [
== 기본 추출 <lf-Extraction-lab498>
],
  "Extraction 2": [
가장 단순한 형태로 보면, Rocq로 작성한 프로그램에서 효율적인 프로그램을 추출하는 일은 아주 간단합니다.
],
  "Extraction 3": [
먼저 어떤 언어로 추출할지 정합니다. 선택지는 OCaml(가장 성숙함), Haskell(대체로 잘 동작함), Scheme(약간 낡음)입니다.
],
  "Extraction 4": linked(1)[```coq
From Stdlib Require Extraction.
Set Extraction Output Directory ".".
Extraction Language OCaml.
```],
  "Extraction 5": [
이제 Rocq 환경에 몇 가지 정의를 불러옵니다. 직접 정의해도 되고 다른 모듈에서 가져와도 됩니다.
],
  "Extraction 6": linked(2)[```coq
Set Warnings "-notation-overridden,-notation-incompatible-prefix".
From Stdlib Require Import Arith.
From Stdlib Require Import Init.Nat.
From Stdlib Require Import EqNat.
From LF Require Import ImpCEvalFun.
```],
  "Extraction 7": [
마지막으로, 추출할 정의의 이름과 추출된 코드를 담을 파일의 이름을 Rocq에 알려 줍니다.
],
  "Extraction 8": ```coq
Extraction "imp1.ml" ceval_step.
```,
  "Extraction 9": [
Rocq에서 이 명령을 처리하면 `ceval_step`의 추출된 버전과 그것이 재귀적으로 의존하는 모든 것을 담은 `imp1.ml` 파일이 생성됩니다. 지금 이 `.v` 파일을 컴파일하고 `imp1.ml` 파일을 살펴보세요.
],
  "Extraction 10": [
== 특정 타입의 추출 제어하기 <lf-Extraction-lab499>
],
  "Extraction 11": [
특정 `Inductive` 정의를 지정한 OCaml 타입으로 추출하도록 Rocq에 지시할 수 있습니다. 각 정의마다 다음 두 가지를 밝혀야 합니다.
],
  "Extraction 12": [
- Rocq 타입 자체를 OCaml에서 어떻게 표현할지
- 각 생성자를 어떻게 옮길지
],
  "Extraction 13": linked(3)[```coq
Extract Inductive bool ⇒ "bool" [ "true" "false" ].
```],
  "Extraction 14": [
또한 열거 타입이 아닌 타입(생성자가 인자를 받는 타입)에 대해서는, 그 타입의 원소에 대한 "재귀자(recursor)"로 쓸 수 있는 OCaml 식을 함께 제공합니다. (처치 수(Church numeral)를 떠올려 보세요.)
],
  "Extraction 15": linked(4)[```coq
Extract Inductive nat ⇒ "int"
  [ "0" "(fun x -> x + 1)" ]
  "(fun zero succ n ->      if n=0 then zero () else succ (n-1))".
```],
  "Extraction 16": [
정의된 상수를 특정 OCaml 항이나 연산자로 추출할 수도 있습니다.
],
  "Extraction 17": ```coq
Extract Constant plus ⇒ "( + )".
Extract Constant mult ⇒ "( * )".
Extract Constant eqb ⇒ "( = )".
```,
  "Extraction 18": [
중요: 여러분이 증명하는 번역이 이치에 맞는지 확인하는 것은 전적으로 _여러분의 책임_입니다. 예를 들어 다음과 같은 번역을 넣고 싶은 유혹이 들 수도 있지만
],
  "Extraction 19": ```coq
Extract Constant minus ⇒ "( - )".
```,
  "Extraction 20": ```coq
Extraction "imp2.ml" ceval_step.
```,
  "Extraction 21": [
`imp2.ml` 파일을 살펴보세요. 기본 정의들이 `imp1.ml` 파일과 비교해 어떻게 바뀌었는지 눈여겨보세요.
],
  // 완전한 예제
  "완전한 예제 1": [
추출한 평가기로 Imp 프로그램을 실행하려면, 평가기를 호출하고 결과를 출력하는 작은 구동 프로그램만 덧붙이면 됩니다.
],
  "완전한 예제 2": [
간단하게 하기 위해, 최종 상태에서 처음 네 개의 메모리 위치를 그대로 출력하는 방식으로 결과를 보여 주겠습니다.
],
  "완전한 예제 3": [
또한 예제를 입력하기 쉽도록 `ImpParser` Rocq 모듈에서 파서도 추출해 봅시다. 그러려면 먼저 Rocq 문자열과 OCaml 문자 리스트 사이의 올바른 대응을 설정해야 합니다.
],
  "완전한 예제 4": linked(5)[```coq
From Stdlib Require Import ExtrOcamlBasic.
From Stdlib Require Import ExtrOcamlString.
```],
  "완전한 예제 5": [
불리언의 변형도 하나 더 필요합니다.
],
  "완전한 예제 6": linked(6)[```coq
Extract Inductive sumbool ⇒ "bool" ["true" "false"].
```],
  "완전한 예제 7": [
추출하는 방법은 언제나와 같습니다.
],
  "완전한 예제 8": linked(7)[```coq
From LF Require Import Imp.
From LF Require Import ImpParser.

From LF Require Import Maps.
Extraction "imp.ml" empty_st ceval_step parse.
```],
  "완전한 예제 9": [
이제 생성된 Imp 평가기를 실행해 봅시다. 먼저 `impdriver.ml` 파일을 살펴보세요. (이 파일은 추출한 것이 아니라 손으로 작성한 것입니다.)
],
  "완전한 예제 10": [
다음으로, 아래와 같이 구동 프로그램을 추출된 코드와 함께 컴파일하고 실행합니다.
],
  "완전한 예제 11": ```
        ocamlc -w -20 -w -26 -o impdriver imp.mli imp.ml impdriver.ml
        ./impdriver
```,
  "완전한 예제 12": [
(`ocamlc`에 준 `-w` 플래그는 쓸데없는 경고 몇 개를 숨기기 위한 것일 뿐입니다.)
],
  // 논의
  "논의 1": [
`ceval_step` 함수가 적절한 의미에서 `ceval` 관계와 똑같이 동작함을 증명했으므로, 추출된 프로그램은 _인증된_ Imp 인터프리터로 볼 수 있습니다. 물론 우리가 쓰는 파서는 인증되지 않았습니다. 파서에 대해서는 아무것도 증명하지 않았으니까요!
],
  // 더 나아가기
  "더 나아가기 1": [
추출에 대한 더 자세한 내용은 _Verified Functional Algorithms_(_Software Foundations_ 3권)의 Extract 장에서 찾아볼 수 있습니다.
],
  "더 나아가기 2": ```coq
(* 2026-08-24 09:55 *)
```,
)

#extraction(..side(ids, parts))

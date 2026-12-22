import VersoManual
import SFVerso

open Verso.Genre Manual
open SFVerso

#doc (Manual) "서문" =>
%%%
tag := "Preface"
file := "Preface"
number := false
%%%

# 환영합니다
%%%
tag := "Preface-lab1"
file := "Welcome"
number := false
%%%

형식적으로 검증된, 올바른 소프트웨어를 만드는 좋은 방법이 하나 있습니다.

* 좋은 증명 이론을 갖춘 표현력 있는 언어(Coq의 논리에 내장된 Gallina 언어)로 프로그램을 작성합니다.

* Coq에서 그 프로그램이 올바름을 증명합니다.

* 최적화 ML 컴파일러로 컴파일합니다.

프로그램이 _효율적_이기를 바란다면 정교한 자료 구조와 알고리즘을 구현해야 할 것입니다. 그리고 Gallina는 _순수 함수형_ 언어이므로 순수 함수형 알고리즘이 있으면 도움이 됩니다.

이 권에서는 정렬 알고리즘, 이진 탐색 트리, 균형 잡힌 이진 탐색 트리, 우선순위 큐를 명세하고 검증하는(즉 정확성을 증명하는) 방법을 배웁니다. 이 책을 보기 전에 이런 알고리즘과 자료 구조를 어느 정도 이해하고 있어야 하는데, 이는 학부 알고리즘 표준 교재라면 어디에서나 배울 수 있습니다.

이 전자책은 신뢰할 수 있는 소프트웨어의 수학적 토대를 다루는 _Software Foundations_ 시리즈의 제3권입니다. _Software Foundations 제1권_(Logical Foundations)을 바탕으로 하지만 제2권에는 의존하지 않습니다. 이 책의 설명은 학부 고학년생부터 박사 과정 학생과 연구자에 이르기까지 폭넓은 독자를 대상으로 합니다.

_Software Foundations_의 가장 큰 새로움은 백 퍼센트 형식화되고 기계로 검사되었다는 점입니다. 본문 전체가 말 그대로 Coq 스크립트입니다. 이 책은 Coq와 대화식으로 작업하면서 함께 읽도록 만들어졌습니다. 본문의 모든 세부 사항은 Coq로 완전히 형식화되어 있고, 연습문제도 Coq를 사용해 풀도록 설계되어 있습니다.

# 실제 사용 안내
%%%
tag := "Preface-lab2"
file := "Practicalities"
number := false
%%%

## 장 사이의 의존 관계
%%%
tag := "Preface-lab3"
number := false
%%%

_Verified Functional Algorithms_를 보기 전에 _Software Foundations 제1권_의 다음 장들을 읽고 연습문제를 풀어 두세요: Preface, Basics, Induction, Lists, Poly, Tactics, Logic, IndProp, Maps, 그리고 가능하다면 (ProofObjects), (IndPrinciples).

이 권의 핵심 경로는 다음과 같습니다.

{ref "Preface"}[Preface] -> {ref "Perm"}[Perm] -> {ref "Sort"}[Sort] -> {ref "SearchTree"}[SearchTree] -> {ref "Extract"}[Extract] -> {ref "Redblack"}[Redblack]

그 밖에 선택 사항인 장이 많이 있는데, 그 의존 관계는 다음과 같습니다.

* {ref "Sort"}[Sort] -> {ref "Multiset"}[Multiset] 또는 {ref "Selection"}[Selection] 또는 {ref "Decide"}[Decide]

* {ref "SearchTree"}[SearchTree] -> {ref "ADT"}[ADT]

* {ref "Perm"}[Perm] -> {ref "Trie"}[Trie]

* {ref "Sort"}[Sort] -> {ref "Selection"}[Selection] -> {ref "SearchTree"}[SearchTree] -> {ref "ADT"}[ADT] -> {ref "Priqueue"}[Priqueue] -> {ref "Binom"}[Binom]

{ref "Color"}[Color] 장은 고급 내용이므로, 앞의 장들을 대부분 경험했거나 다른 곳에서 Coq를 사용해 본 경험이 생기기 전에는 시도하지 않는 것이 좋습니다.

## 시스템 요구 사항
%%%
tag := "Preface-lab4"
number := false
%%%

Coq는 Windows, Linux, OS X에서 실행됩니다. 필요한 Coq 설치 방법은 제1권의 서문에 설명되어 있습니다. 이 판은 Coq 9.0.0으로 빌드되었습니다.

또한 두 장에서는 OCaml 프로그램을 컴파일하고 실행해 보게 됩니다. 컴퓨터에 OCaml이 설치되어 있으면 도움이 되지만 꼭 필요하지는 않습니다.

## 연습문제
%%%
tag := "Preface-lab5"
number := false
%%%

각 장에는 연습문제가 많이 들어 있습니다. 연습문제마다 "별점"이 표시되어 있는데, 그 뜻은 다음과 같습니다.

* 별 1개: 본문의 요점을 강조하는 쉬운 연습문제로, 대부분의 독자에게 1~2분이면 충분합니다. 이런 문제는 만나는 즉시 푸는 습관을 들이세요.

* 별 2개: 간단한 연습문제(5분이나 10분).

* 별 3개: 생각을 조금 해야 하는 연습문제(10분에서 30분).

* 별 4개와 5개: 더 어려운 연습문제(30분 이상).

또한 일부 연습문제에는 "고급"이, 일부에는 "선택"이 표시되어 있습니다. 선택도 고급도 아닌 연습문제만 풀어도 핵심 내용은 충분히 익힐 수 있습니다. 선택 연습문제는 핵심 개념을 조금 더 연습하게 해 주고, 일부 독자가 관심을 가질 만한 부차적인 주제를 소개합니다. 고급 연습문제는 추가로 도전해 보고 싶은 독자(그리고 그 대가로 내용을 더 깊이 접하고 싶은 독자)를 위한 것입니다.

*_연습문제의 해답을 공개된 곳에 올리지 마세요_:* Software Foundations는 독학용으로도, 대학 강의용으로도 널리 쓰입니다. 해답을 쉽게 구할 수 있으면 보통 채점되는 숙제가 있는 강의에서는 이 책의 쓸모가 크게 줄어듭니다. 저자들은 특히 검색 엔진으로 찾을 수 있는 곳에는 연습문제의 해답을 올리지 말아 달라고 독자들에게 부탁합니다.

## Coq 파일 내려받기
%%%
tag := "Preface-lab6"
number := false
%%%

이 책의 "배포판" 전체 소스(Coq 스크립트와 HTML 파일 모음)를 담은 tar 파일은 [https://softwarefoundations.cis.upenn.edu](https://softwarefoundations.cis.upenn.edu)에서 받을 수 있습니다.

(수업의 일부로 이 책을 사용하고 있다면, 교수님이 그 수업에 맞게 수정한 파일을 제공할 수도 있습니다. 그런 경우에는 배포판 대신 그 파일을 사용해야 합니다.)

## 강의 동영상
%%%
tag := "Preface-lab7"
number := false
%%%

2017년 DeepSpec 여름 학교에서 이 책의 몇몇 장을 바탕으로 진행한 여름 집중 강좌의 강의 동영상은 [https://deepspec.org/event/dsss17/lecture\_appel.html](https://deepspec.org/event/dsss17/lecture_appel.html)에서 볼 수 있습니다.

## 강의자와 기여자를 위한 안내
%%%
tag := "Preface-lab8"
number := false
%%%

이 자료를 여러분의 강의에서 사용할 계획이라면 바꾸거나 개선하거나 덧붙이고 싶은 부분이 분명히 생길 것입니다. 여러분의 기여를 환영합니다! 방법은 _Logical Foundations_의 [Preface](../lf/Preface/)를 참고하세요.

## 권장 인용 형식
%%%
tag := "Preface-lab9"
number := false
%%%

여러분의 글에서 이 권을 인용하려면 다음 형식을 사용해 주세요.

```
@book            {Appel:SF3,
author       =   {Andrew W. Appel},
editor       =   {Benjamin C. Pierce},
title        =   "Verified Functional Algorithms",
series       =   "Software Foundations",
volume       =   "3",
year         =   "2026",
publisher    =   "Electronic textbook",
note         =   {Version 2.1, \URL{http://softwarefoundations.cis.upenn.edu} },
}
```

# 감사의 글
%%%
tag := "Preface-lab10"
file := "Thanks"
number := false
%%%

_Software Foundations_ 시리즈의 개발은 미국 국립과학재단(NSF)의 NSF Expeditions 연구비 1521523, _The Science of Deep Specification_의 지원을 일부 받았습니다.

```coq
(* 2026-08-24 09:43 *)
```

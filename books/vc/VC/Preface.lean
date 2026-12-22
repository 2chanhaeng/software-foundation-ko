import VersoManual
import SFVerso
import VC.Preface.CoqLinks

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

형식적으로 검증된 올바른 소프트웨어를 만드는 좋은 방법은 다음과 같습니다.

* 좋은 증명 이론을 갖춘 표현력 있는 언어(Rocq의 논리에 내장된 Gallina 언어)로 프로그램을 작성합니다.

* 그 프로그램이 올바르다는 것을 Rocq에서 증명합니다.

* 프로그램을 ML로 추출하고, 최적화 ML 컴파일러로 컴파일합니다.

안타깝게도 어떤 응용 분야에서는 Gallina나 ML처럼 가비지 컬렉션을 하는 고차 함수형 프로그래밍 언어를 쓸 여유가 없습니다. 운영체제 커널을 작성하고 있을 수도 있고, 비트를 이리저리 뒤섞는 암호 기본 연산을 작성하고 있을 수도 있으며, 어쩌면 함수형 언어 자체의 런타임 시스템과 가비지 컬렉터를 작성하고 있을지도 모릅니다! 이런 경우에는 C 같은 저수준 명령형 시스템 프로그래밍 언어를 쓰고 싶을 것입니다.

그래도 운영체제든 암호 코드든 가비지 컬렉터든 올바르게 동작하기를 바라는 것은 마찬가지입니다! 그러니 Rocq에서 기계로 검사한 프로그램 검증을 해야 합니다. 이를 위해 C를 위한 프로그램 논리이자 증명 시스템인 _Verifiable C_를 쓸 수 있습니다.

프로그램 논리란 무엇일까요? 프로그램 논리의 한 예가 이 시리즈의 _Programming Language Foundations_ 권에서 공부한 호어 논리입니다. (아직 공부하지 않았다면 그 권의 Hoare 장과 Hoare2 장을 공부하고 연습문제를 풀어 보세요.)

Verifiable C는 _고차 비서술적 동시성 분리 논리_(higher-order impredicative concurrent separation logic)라는, 호어 논리의 21세기 버전에 기반을 두고 있습니다. 20세기에 컴퓨터 과학자들은 호어 논리가 포인터 자료 구조를 쓰는 프로그램을 검증하는 데 그리 능숙하지 않다는 사실을 알게 되었고, 그래서 _분리 논리_가 개발되었습니다. 호어 논리는 동시성 프로그램을 검증하는 데 서툴렀기에 _동시성 분리 논리_가 개발되었습니다. 호어 논리는 고차 객체 지향 프로그래밍 패턴이나 함수 클로저를 다룰 수 없었기에 _고차 비서술적 프로그램 논리_가 개발되었습니다.

이 전자책은 신뢰할 수 있는 소프트웨어의 수학적 토대를 다루는 _Software Foundations_ 시리즈의 제5권입니다. _Software Foundations_의 가장 큰 새로움은 백 퍼센트 형식화되고 기계로 검사되었다는 점입니다. 본문 전체가 말 그대로 Rocq 스크립트입니다. 이 책은 Rocq와 대화형 세션을 진행하면서 함께 읽도록 의도되었습니다. 본문의 모든 세부 사항은 Rocq에서 완전히 형식화되어 있으며, 연습문제는 Rocq를 사용해 풀도록 설계되었습니다.

이 권을 공부하기 전에 Rocq를 능숙하게 다룰 수 있어야 합니다.

* _Software Foundations 제1권_(Logical Foundations)을 공부하고 연습문제를 풀어 보세요!

* _Software Foundations 제2권_(Programming Language Foundations)의 Hoare 장과 Hoare2 장을 공부하고 연습문제를 풀어 보세요!

* _Software Foundations 제3권_(Verified Functional Algorithms)의 Sort 장, SearchTree 장, ADT 장을 공부하고 연습문제를 풀어 보세요!

C 프로그래밍 언어에 대한 실무 지식도 필요합니다.

# 실용 정보
%%%
tag := "Preface-lab2"
file := "Practicalities"
number := false
%%%

## 시스템 요구 사항
%%%
tag := "Preface-lab3"
number := false
%%%

Rocq는 Windows, Linux, OS X에서 동작합니다. 필요한 Rocq 설치 방법은 제1권의 서문에 설명되어 있습니다. 이 판은 Rocq 9.0.0으로 빌드했습니다.

VST 2.16이 설치되어 있어야 합니다. Coq의 새 버전마다 함께 배포되는 표준 "Coq Platform"의 일부로 설치하거나, opam을 사용해 설치할 수 있습니다(패키지 이름은 coq-vst입니다). 이 장의 끝에 올바른 버전의 VST가 설치되어 있는지 확인하는 테스트가 있습니다.

참고: 2026년 1월 현재 Rocq 9용 Coq Platform 릴리스는 아직 없습니다. 여기에서 안내하는 대로 opam을 사용해 설치하세요.

_OPAM을 사용한다면_ [https://rocq-prover.org/opam-using.html](https://rocq-prover.org/opam-using.html) 의 안내에 따라 Rocq와 RocqIDE를 설치한 뒤 다음을 이어서 실행하면 됩니다.

* opam update (_필요한 경우_)

* opam install coq-vst.2.16 (_30분 이상 걸립니다_)

이 권의 연습문제를 풀기 위해 _CompCert clightgen을 설치할 필요는 없습니다_. 하지만 .c 파일을 수정해서 다시 파싱하거나 직접 작성한 C 프로그램을 검증하고 싶다면, 검증된 최적화 C 컴파일러인 CompCert를 설치하세요. CompCert는 표준 "Coq Package"나 opam(패키지 이름은 coq-compcert입니다)으로 구할 수 있습니다.

## Rocq 파일 내려받기
%%%
tag := "Preface-lab4"
number := false
%%%

이 책의 "릴리스 버전" 전체 소스(Rocq 스크립트와 HTML 파일 모음)를 담은 tar 파일은 [https://softwarefoundations.cis.upenn.edu](https://softwarefoundations.cis.upenn.edu) 에서 받을 수 있습니다.

(수업의 일부로 이 책을 사용하고 있다면, 담당 교수가 자체적으로 수정한 버전의 파일을 제공할 수도 있습니다. 그런 경우에는 릴리스 버전 대신 그 파일을 사용해야 합니다.)

## 설치
%%%
tag := "Preface-lab5"
number := false
%%%

`vc.tgz` tar 파일을 vc 디렉터리에 풉니다. 이 `vc` 디렉터리에서 `make` 명령을 실행하면 빌드됩니다.

## 연습문제
%%%
tag := "Preface-lab6"
number := false
%%%

각 장에는 연습문제가 있습니다. 연습문제마다 "별점"이 매겨져 있으며, 그 뜻은 다음과 같습니다.

* 별 1개: 본문의 요점을 강조하는 쉬운 연습문제로, 대부분의 독자에게는 1~2분이면 충분합니다. 이런 문제는 나올 때마다 바로 푸는 습관을 들이세요.

* 별 2개: 간단한 연습문제(5분이나 10분).

* 별 3개: 조금 생각해야 하는 연습문제(10분에서 30분).

* 별 4개와 5개: 더 어려운 연습문제(30분 이상).

*_연습문제의 해답을 공개된 곳에 올리지 마세요_:* Software Foundations는 독학용으로도, 그리고

대학 강의용으로도 널리 쓰입니다. 해답을 쉽게 구할 수 있으면, 보통 채점되는 숙제가 있는 강의에서는 이 책의 쓸모가 크게 줄어듭니다. 저자들은 특히 검색 엔진으로 찾을 수 있는 곳에는 연습문제의 해답을 올리지 말아 달라고 독자 여러분께 부탁드립니다.

## 권장 인용 형식
%%%
tag := "Preface-lab7"
number := false
%%%

여러분의 글에서 이 권을 인용하려면 다음과 같이 해 주세요.

```
@book            {Appel:SF5,
author       =   {Andrew W. Appel, Lennart Beringer, and Qinxiang Cao},
editor       =   {Benjamin C. Pierce},
title        =   "Verifiable C",
series       =   "Software Foundations",
volume       =   "5",
year         =   "2026",
publisher    =   "Electronic textbook",
note         =   {Version 2.1, \URL{http://softwarefoundations.cis.upenn.edu} },
}
```

## 강의자와 기여자를 위한 안내
%%%
tag := "Preface-lab8"
number := false
%%%

이 자료를 여러분의 강의에서 사용할 계획이라면 바꾸거나 개선하거나 보태고 싶은 부분이 분명 생길 것입니다. 여러분의 기여를 환영합니다! 자세한 방법은 _Logical Foundations_의 [Preface](../lf/Preface/)를 참고하세요.

# 감사의 글
%%%
tag := "Preface-lab9"
file := "Thanks"
number := false
%%%

_Software Foundations_ 시리즈의 개발은 부분적으로 미국 국립과학재단(NSF)의 NSF Expeditions 연구비 1521523, _The Science of Deep Specification_의 지원을 받았습니다.

# 올바른 버전의 VST가 설치되었는지 확인하기
%%%
tag := "Preface-lab10"
file := "Check-that-we-have-the-right-version-of-VST"
number := false
%%%

```coq (links := 1)
Require Import Stdlib.Strings.String.
Open Scope string.
Definition release_needed := "2.16".
Require Import VST.veric.version. (* 이 줄이 실패한다면
                                      VST가 설치되어 있지 않다는 뜻입니다. *)
Goal release = release_needed.
reflexivity ||
let need := constr:(release_needed) in let need := eval hnf in need in
let rel := constr:(release) in let rel := eval hnf in rel in
fail "The wrong version of VST is installed.You have VST version"
rel "but this version of 'Software Foundations Volume 5: Verifiable C'"
"demands version" need ". If possible, install VST version" need
"using the Coq Platform or using opam.  Or, if not From Stdlib Platform or opam,"
"for instructions about building VST from source and accessing that version,see the README file in this directory."
"Or, instead of installing VST" need ","
"if you want to proceed using VST version" rel ","
"then edit the Definition release_needed in Preface.v".
Abort.

From Stdlib Require Import ZArith.
Local Open Scope Z_scope.

Require VC.stack. (* 이 줄이 실패한다면 'make stack.vo'를 실행하세요 *)
Goal VC.stack.Info.bitsize = VST.veric.version.bitsize.
reflexivity ||
let b₁ := constr:(VST.veric.version.bitsize) in let b₁ := eval compute in b₁ in
let b₂ := constr:(VC.stack.Info.bitsize) in let b₂ := eval compute in b₂ in
fail "Your installed VST is configured to verify C programs compiled with"
  b₁ "bit pointers,"
 "but the .c files in the local directory have been clightgen'ed as if compiled with"
 b₂ "bit pointers."
"You can fix this by executing the shell command,"
"bash cfiles-bitsize" b₁ "to install the properly configured clightgen outputs."
"It is not necessary to have clightgen installed".
Abort.

(* 2026-08-24 10:34 *)
```

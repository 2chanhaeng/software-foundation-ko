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

_Software Foundations_의 이번 권에서는 Rocq용 속성 기반 무작위 테스팅 도구인 QuickChick을 소개합니다.

# 설치
%%%
tag := "Preface-lab1"
file := "Setup"
number := false
%%%

이 책의 내용을 따라 하려면 QuickChick을 설치해야 합니다. 이 판은 QuickChick 2.2 이상이 필요하며, 다음 명령을 실행하기만 하면 설치할 수 있습니다:

`opam` `install` `coq-quickchick`

이미 이전 버전이 설치되어 있다면 다음 명령으로 업그레이드하세요.

`opam` `upgrade` `coq-quickchick`

(QuickChick 2.2에서 인스턴스를 자동으로 유도하는 명령의 이름이 `Derive`에서 `QCDerive`로 바뀌었기 때문에, 이 책의 예제는 이전 버전에서는 컴파일되지 않습니다.)

{ref "QuickChickInterface"}[QuickChickInterface] 장은 QuickChick의 참조 매뉴얼 역할을 합니다. 나머지 장들에서는 QuickChick의 기능을 좀 더 차근차근 설명합니다.

# 실용 정보
%%%
tag := "Preface-lab2"
file := "Practicalities"
number := false
%%%

## 권장 인용 형식
%%%
tag := "Preface-lab3"
number := false
%%%

여러분의 글에서 이 권을 언급하고 싶다면 다음과 같이 인용해 주세요:

```
@book            {Lampropoulos:SF4,
author       =   {Leonidas Lampropoulos and Benjamin C. Pierce},
editor       =   {Benjamin C. Pierce},
title        =   "QuickChick: Property-Based Testing in Rocq",
series       =   "Software Foundations",
volume       =   "4",
year         =   "2026",
publisher    =   "Electronic textbook",
note         =   {Version 2.1, \URL{http://softwarefoundations.cis.upenn.edu} },
}
```

# 감사의 글
%%%
tag := "Preface-lab4"
file := "Thanks"
number := false
%%%

_Software Foundations_ 시리즈의 개발은 미국 국립과학재단(National Science Foundation)의 NSF Expeditions 연구비 1521523, _The Science of Deep Specification_의 일부 지원을 받았습니다. 이 권의 작업은 NSF 연구비 1421243, _Random Testing for Language Design_의 지원도 받았습니다.

```coq
(* 2026-08-24 10:31 *)
```

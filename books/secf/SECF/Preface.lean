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

# 프로그램 보안의 형식적 기초
%%%
tag := "Preface-lab1"
file := "Formal-foundations-for-program-security"
number := false
%%%

이 권에서는 Rocq를 사용해 프로그램 보안의 형식적 기초를 다집니다. 그 방법은 (1) 명확한 _보안 목표_를 세우고, (2) _강제 메커니즘_을 탐구한 뒤, (3) 그 메커니즘이 목표를 달성함을 _증명_하는 것입니다. 조금 더 자세히 살펴보면 다음과 같습니다.

(1) 정밀하게 정한 공격자 모델에 대해 프로그램이 안전하다는 것이 무슨 뜻인지 수학적으로 정의함으로써 명확한 _보안 목표_를 세웁니다. 우리가 탐구하는 보안 목표는 비간섭성(noninterference)의 여러 변형으로 형식화되는 다양한 정보 흐름 보안 성질입니다. 비간섭성은 프로그램이 다양한 능력을 지닌 공격자에게 비밀을 누출하지 않는다는 것이 무슨 뜻인지를 정밀하게 표현합니다. 예를 들어 계산의 최종 결과나 상태(의 일부)를 관측할 수 있는 공격자, 실행 중에 일어나는 명시적인 프로그램 출력을 관측할 수 있는 공격자, 또는 부채널 관측(예를 들어 암호학적 상수 시간 프로그래밍 규율에서 가정하는 것처럼, 프로그램이 택하는 분기와 접근하는 메모리 주소)을 할 수 있는 공격자를 탐구합니다. 또한 추측 실행이 조건문에서 잘못된 분기를 택하도록 만들어 프로그램에 영향을 줄 수 있는 Spectre 공격자도 탐구합니다.

(2) 특정한 비간섭성 성질을 달성하는 것을 목표로 하는 다양한 정적·동적 정보 흐름 제어 _강제 메커니즘_을 탐구합니다. 특히 여러 가지 보안 타입 시스템, 안전한 다중 실행(secure multi-execution, SME), 그리고 추측 로드 강화(Speculative Load Hardening, SLH)라는 프로그램 변환을 통한 강제를 살펴봅니다.

(3) 마지막으로, 이 강제 메커니즘들이 원하는 보안 목표를 실제로 달성함을 Rocq로 _증명_합니다. 예를 들어 비밀에 의존할 수 있는 분기 조건과 메모리 접근을 막는 표준적인 타입 시스템이 실제로 암호학적 상수 시간 보안을 달성한다는 것, 그리고 이 타입 시스템이 SLH 변환과 함께 쓰이면 추측 상수 시간 보안을 달성한다는 것을 증명합니다.

# 대상 독자
%%%
tag := "Preface-lab2"
file := "Expected-audience"
number := false
%%%

이 권은 _Logical Foundations_ 권에서 다룬 개념들이 보안에 어떻게 응용되는지 궁금한 사람이라면 누구에게나, 그리고 더 넓게는 완전히 기계화된 Rocq 증명에 굳건히 바탕을 둔 형식적 보안 접근법에 관심 있는 사람들에게 흥미로울 것입니다. 또한 이 분야 연구의 출발점으로도 삼을 수 있으며, {ref "Postscript"}[Postscript] 장에서는 기계로 검사한 증명이 관련된 보안 연구 프로젝트 몇 가지를 예시로 소개합니다.

이 권은 _Logical Foundations_ 권의 내용을 직접 바탕으로 삼으며, 두 권을 함께 한 학기 강의에 사용할 수 있습니다. 보안에 대한 사전 지식은 가정하지 않으려고 노력했으니, 이 점에서 개선할 만한 곳을 이 권에서 발견하면 의견을 보내 주시면 감사하겠습니다.

# 더 읽을거리
%%%
tag := "Preface-lab3"
file := "Further-reading"
number := false
%%%

이 권은 그 자체로 완결되도록 쓰였지만, 특정 주제를 더 깊이 다룬 자료를 찾는 독자라면 기술적인 장들과 {ref "Postscript"}[Postscript] 장에 인용으로 실린 더 읽을거리 제안을 참고할 수 있습니다. 인용된 모든 문헌의 서지 정보는 {ref "Bib"}[Bib] 파일에서 찾을 수 있습니다.

# 권장 인용 형식
%%%
tag := "Preface-lab4"
file := "Recommended-citation-format"
number := false
%%%

여러분의 글에서 이 권을 언급하고 싶다면 다음과 같이 인용해 주세요.

```coq
  @book            {Hritcu:SF₇,
  author       =   {  Cătălin Hriţcu and
Yonghyun Kim},
  editor       =   {Benjamin C. Pierce},
  title        =   "Security Foundations",
  series       =   "Software Foundations",
  volume       =   "7",
  year         =   "2026",
  publisher    =   "Electronic textbook",
  note         =   {Version 1.2,
                    \URL{http://softwarefoundations.cis.upenn.edu} },
  }
```

# 의견과 기여 환영
%%%
tag := "Preface-lab5"
file := "Feedback-or-any-other-contribution-welcome"
number := false
%%%

이 권을 계속 개선하고 확장해 나갈 계획이니, 이 권에 대한 어떤 의견이나 그 밖의 어떤 기여든 보내 주시면 매우 감사하겠습니다.

# 감사의 글
%%%
tag := "Preface-lab6"
file := "Thanks"
number := false
%%%

이 권은 우리가 Ruhr Uni Bochum에서 가르친 강의의 교재에서 출발했습니다. 이 교재의 매우 거친 초기 원고를 참고 견뎌 준 수강생들에게 감사드립니다. 또한 이 권에 기여해 주신 모든 분께도 감사드립니다(우리가 기억하는 분들은 이 권의 표지 페이지에 이름을 올려 두었습니다).

```coq
(* 2026-08-24 10:13 *)
```

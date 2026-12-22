import VersoManual
import SFVerso

open Verso.Genre Manual
open SFVerso

#doc (Manual) "후기" =>
%%%
tag := "Postscript"
file := "Postscript"
number := false
%%%

축하합니다. 드디어 끝까지 왔습니다!

# 돌아보기
%%%
tag := "Postscript-lab557"
file := "Looking-Back"
number := false
%%%

우리는 정말 많은 내용을 다루었습니다. _Logical Foundations_의 첫머리부터 시작해 지금까지 걸어온 길 전체를 간단히 되짚어 봅시다...

* _함수형 프로그래밍_:

  * "선언적" 프로그래밍 스타일(가변 배열이나 포인터 구조를 루프로 도는 대신, 불변 자료 구조에 대한 재귀를 사용)

  * 고차 함수

  * 다형성

- 소프트웨어 공학의 수학적 기반인 _논리_:

  ```
                 논리                         미적분학
          --------------------   ~   ----------------------------
          소프트웨어 공학              기계 공학/토목 공학
  ```

  * 귀납적으로 정의된 집합과 관계

  * 귀납적 증명

  * 증명 객체

* 산업적 수준의 증명 보조기인 _Rocq_

  * 함수형 핵심 언어

  * 핵심 택틱

  * 자동화

- _프로그래밍 언어의 기초_

  * 다음을 정밀하게 명세하기 위한 표기법과 정의 기법

    * 추상 구문

    * 연산 의미론

      * 큰 걸음 방식

      * 작은 걸음 방식

    * 타입 시스템

  * 프로그램 동치

  * 호어 논리

  * 타입 시스템의 기본 메타이론

    * 진행(progress)과 보존(preservation)

  * 서브타이핑 이론

# 둘러보기
%%%
tag := "Postscript-lab558"
file := "Looking-Around"
number := false
%%%

이런 핵심 주제를 대규모로 응용한 사례는 진행 중인 연구 프로젝트에서도, 실제 소프트웨어 시스템에서도 어디서나 찾아볼 수 있습니다. 오늘날 어떤 일이 이루어지고 있는지 감을 잡을 수 있도록, 실제 소프트웨어와 하드웨어 시스템을 형식적으로, 기계로 검사하며 검증한 최근 사례 몇 가지를 소개합니다...

## CompCert
%%%
tag := "Postscript-lab559"
number := false
%%%

_CompCert_는 ISO C90 / ANSI C 언어의 거의 전부를 지원하며 x86, ARM, PowerPC 프로세서용 코드를 생성하는, 완전히 검증된 최적화 컴파일러입니다. CompCert 전체가 Gallina로 작성되어 있으며, Rocq의 추출 기능을 이용해 효율적인 OCaml 프로그램으로 추출됩니다.

"CompCert 프로젝트는 안전이 중요한 임베디드 소프트웨어에 쓸 수 있는 현실적인 컴파일러의 형식적 검증을 연구합니다. 이렇게 검증된 컴파일러에는 생성된 실행 코드가 소스 프로그램의 의미론이 규정한 대로 정확히 동작한다는, 수학적이고 기계로 검사한 증명이 함께 제공됩니다. 검증된 컴파일러는 컴파일러가 버그를 끼워 넣을 가능성을 배제함으로써, 소스 프로그램에 형식 기법을 적용해 얻을 수 있는 보증을 더욱 강화합니다."

2011년에 CompCert는 CSmith 도구를 사용해 실제로 쓰이는 수많은 C 컴파일러를 퍼즈 테스팅한 획기적인 연구에 포함되었습니다. CSmith의 저자들은 이렇게 썼습니다.

* CompCert에 대한 우리의 결과에서 눈에 띄는 점은, 다른 모든 컴파일러에서 발견된 미들엔드 버그가 CompCert에는 없다는 것입니다. 2011년 초를 기준으로, 개발 중인 버전의 CompCert는 우리가 테스트한 컴파일러 가운데 Csmith가 잘못된 코드를 생성하는 오류를 찾아내지 못한 유일한 컴파일러입니다. 노력이 부족해서가 아닙니다. 우리는 이 작업에 약 6 CPU년을 쏟아부었습니다. CompCert가 좀처럼 깨지지 않는 것으로 보인다는 사실은, 안전성 검사가 명시적이고 기계로 검사되는 증명 프레임워크 안에서 컴파일러 최적화를 개발하는 것이 컴파일러 사용자에게 실질적인 이점을 준다는 강력한 논거가 됩니다.

[http://compcert.inria.fr](http://compcert.inria.fr)

## seL4
%%%
tag := "Postscript-lab560"
number := false
%%%

_seL4_는 완전히 검증된 마이크로커널로, 구현의 정확성과 보안 강제에 대한 종단 간(end-to-end) 증명을 갖춘 세계 최초의 OS 커널로 꼽힙니다. C와 ARM 어셈블리로 구현되었고, Isabelle을 사용해 명세하고 검증했습니다. 코드는 오픈 소스로 공개되어 있습니다.

"seL4는 포괄적으로 형식 검증되었습니다. 즉, 하드웨어에서 실행되는 그대로의 실행 코드가 명세가 허용하는 동작을 올바르게 구현하며 그 밖의 동작은 하지 않음을 수학적으로 증명하는 엄밀한 과정을 거쳤습니다. 나아가 우리는 명세 자체가 원하는 안전성 및 보안 성질(무결성과 기밀성)을 갖추고 있음도 증명했습니다... 이 검증은 전통적인 고신뢰 개발 방식보다 훨씬 적은 비용으로 이루어졌으며, 전통적인 방식으로는 제공할 수 없는 보증을 제공합니다."

[https://sel4.systems](https://sel4.systems).

## CertiKOS
%%%
tag := "Postscript-lab561"
number := false
%%%

_CertiKOS_는 처음부터 새로 설계한, 완전히 검증된 하이퍼바이저로, CompCert C로 작성되고 Rocq에서 검증되었습니다.

"CertiKOS 프로젝트의 목표는 대규모 인증 시스템 소프트웨어를 구축하기 위한 새롭고 실용적인 프로그래밍 인프라를 개발하는 것입니다. 프로그래밍 언어, 운영체제, 형식 기법 분야의 최신 성과를 결합하여, 우리는 다음 연구 질문들에 도전하고자 합니다. (A) 어떤 OS 커널 구조가 확장성, 보안, 복원력을 가장 잘 뒷받침할 수 있는가? (B) 어떤 의미 모델과 프로그램 논리가 이러한 추상화를 가장 잘 포착할 수 있는가? (C) 그런 인증된 커널을 개발하는 데 알맞은 프로그래밍 언어와 환경은 무엇인가? 그리고 (D) 인증된 소프트웨어 개발이 진정으로 규모를 키울 수 있도록 자동화 도구를 어떻게 구축할 것인가?"

[http://flint.cs.yale.edu/certikos/](http://flint.cs.yale.edu/certikos/)

## Ironclad
%%%
tag := "Postscript-lab562"
number := false
%%%

_Ironclad Apps_는 완전히 검증된 웹 애플리케이션 모음으로, 진술에 안전하게 서명하는 "공증인", 비밀번호 해시 생성기, 다중 사용자 신뢰 카운터, 차등 프라이버시 데이터베이스 등을 포함합니다.

이 시스템은 검증 지향 프로그래밍 언어인 Dafny로 작성되었고, 호어 논리에 기반한 검증 도구인 Boogie로 검증되었습니다.

"Ironclad App을 쓰면 사용자는 자신의 데이터를 원격 기계로 안전하게 전송할 수 있으며, 그 기계에서 실행되는 모든 명령어가 앱의 동작에 대한 형식적이고 추상적인 명세를 따른다는 보증을 받습니다. 이는 버퍼 오버플로, 파싱 오류, 데이터 누출 같은 구현상의 취약점을 없애는 데 그치지 않습니다. 앱이 언제나 정확히 어떻게 동작할지를 사용자에게 알려 줍니다. 우리는 완전한 저수준 소프트웨어 검증을 통해 이러한 보증을 제공합니다. 그런 다음 암호 기술과 보안 하드웨어를 사용해 검증된 소프트웨어와 원격 사용자 사이에 안전한 채널을 마련합니다."

[https://github.com/Microsoft/Ironclad/tree/master/ironclad-apps](https://github.com/Microsoft/Ironclad/tree/master/ironclad-apps)

## Verdi
%%%
tag := "Postscript-lab563"
number := false
%%%

_Verdi_는 분산 시스템을 구현하고 형식적으로 검증하기 위한 프레임워크입니다.

"Verdi는 이상적인 것부터 현실적인 것까지 여러 가지 결함 모델을 지원합니다. Verdi의 검증된 시스템 변환기(verified system transformer, VST)는 흔히 쓰이는 결함 허용 기법을 캡슐화합니다. 개발자는 이상화된 결함 모델에서 애플리케이션을 검증한 뒤 VST를 적용해, 더 적대적인 환경에서도 비슷한 성질을 갖는다고 보장되는 애플리케이션을 얻을 수 있습니다. Verdi는 Rocq 증명 보조기로 개발되며, 시스템은 실행을 위해 OCaml로 추출됩니다. 결함 허용 키-값 저장소를 비롯한 Verdi 시스템들은 검증되지 않은 대응 시스템에 견줄 만한 성능을 냅니다."

[http://verdi.uwplse.org](http://verdi.uwplse.org)

## DeepSpec
%%%
tag := "Postscript-lab564"
number := false
%%%

_The Science of Deep Specification_은 소프트웨어와 하드웨어 모두의 완전한 기능적 정확성을 명세하고 검증하는 데 초점을 둔 NSF "Expedition" 프로젝트(2016년부터 2020년까지 진행)입니다. 워크숍과 여름 학교도 후원합니다.

* 웹사이트: [https://deepspec.org/](https://deepspec.org/)

* 개요 발표 자료:

  * [https://deepspec.org/page/About/](https://deepspec.org/page/About/)

  * [https://www.youtube.com/watch?v=IPNdsnRWBkk](https://www.youtube.com/watch?v=IPNdsnRWBkk)

## REMS
%%%
tag := "Postscript-lab565"
number := false
%%%

_REMS_는 주류 시스템의 엄밀한 공학(Rigorous Engineering of Mainstream Systems)에 관한 유럽 프로젝트입니다. C 언어, ELF 링커 형식, ARM·Power·MIPS·CHERI·RISC-V 명령어 집합, ARM 및 Power 프로세서의 약한 메모리 모델, POSIX 파일 시스템 등 현실 세계의 중요한 인터페이스, 프로토콜, API를 폭넓게 아우르는 상세한 형식 명세를 만들어 냈습니다.

"이 프로젝트는 가벼운 엄밀한 기법에 초점을 둡니다. 즉, (사후에, 그리고 설계 도중에) 정밀하게 명세하고 명세에 대해 테스트하며, 완전한 검증은 일부 경우에만 합니다. 이 프로젝트는 유용한(그리고 재사용 가능한) 의미론과 도구를 만드는 것을 중시합니다. 우리는 핵심적인 계산 추상화 몇 가지(프로세서 아키텍처, 프로그래밍 언어, 동시성 OS 인터페이스, 네트워크 프로토콜)에 대해 정확한 전체 규모의 수학적 모델을 구축하고 있으며, 이를 어떻게 해낼 수 있는지 연구하고, 그러한 모델을 새로운 검증 연구와 새로운 시스템 및 프로그래밍 언어 연구에 어떻게 활용할 수 있는지 탐구하고 있습니다. 이 모든 것을 뒷받침하기 위해 새로운 명세 도구와 그 기초에 관한 작업도 하고 있습니다."

[https://www.cl.cam.ac.uk/~pes20/rems/](https://www.cl.cam.ac.uk/~pes20/rems/)

## 그 밖의 프로젝트
%%%
tag := "Postscript-lab566"
number := false
%%%

이 밖에도 훨씬 더 많습니다. 살펴볼 만한 다른 프로젝트로는 다음이 있습니다.

* Vellvm(LLVM 최적화 패스의 형식 명세와 검증)

* Zach Tatlock의 형식적으로 인증된 브라우저

* Java의 대부분을 형식화한 Tobias Nipkow의 작업

* 검증된 ML 컴파일러 CakeML

* Greg Morrisett의 x86 명령어 집합 형식 명세와 RockSalt 소프트웨어 결함 격리(Software Fault Isolation) 도구(Google Native Client를 더 낫고 빠르고 안전하게 만든 버전)

* Rocq에 내장된, 검증된 웹 애플리케이션을 위한 프로그래밍 언어 Ur/Web

* Princeton Verified Software Toolchain

# 앞을 내다보기
%%%
tag := "Postscript-lab567"
file := "Looking-Forward"
number := false
%%%

더 공부하기에 좋은 곳 몇 군데를 소개합니다...

* 이 책에는 여러분에게 유용할 만한 주제를 다루는 선택 장이 몇 개 있습니다. {ref "plf"}[목차]와 {ref "Roadmap"}[장 의존 관계 도표]에서 찾아보세요.

* 호어 논리와 프로그램 검증에 대해 더 알아보려면

  * Glynn Winskel의 The Formal Semantics of Programming Languages: An Introduction {anchorRef "Bib-Winskel-1993"}[\[Winskel 1993\]].

  * 여러 실용적인 검증 도구, 예를 들어 Microsoft의 Boogie 시스템, Java Extended Static Checking 등.

* 프로그래밍 언어의 기초에 대해 더 알아보려면:

  * Tobias Nipkow와 Gerwin Klein의 Concrete Semantics with Isabelle/HOL {anchorRef "Bib-Nipkow-2014"}[\[Nipkow 2014\]]

  * Benjamin C. Pierce의 Types and Programming Languages {anchorRef "Bib-Pierce-2002"}[\[Pierce 2002\]].

  * Robert Harper의 Practical Foundations for Programming Languages {anchorRef "Bib-Harper-2015"}[\[Harper 2016\]].

  * John C. Mitchell의 Foundations for Programming Languages {anchorRef "Bib-Mitchell-1996"}[\[Mitchell 1996\]].

* Iron Lambda [http://iron.ouroborus.net/](http://iron.ouroborus.net/))는 점점 더 복잡해지는 함수형 언어들을 Rocq로 형식화한 모음입니다. Software Foundations 과정이 끝나는 지점과 최근 연구 논문에 나오는 내용 사이의 간극을 일부 메워 줍니다. 이 모음에는 STLC와 다형 람다 계산법(System F)의 여러 변형에 대해 적어도 진행 정리와 보존 정리가 들어 있습니다.

* 끝으로, 프로그래밍 언어와 형식 검증 분야의 주요 학회 몇 곳을 소개합니다.

  * Principles of Programming Langauges (POPL)

  * Programming Language Design and Implementation (PLDI)

  * International Conference on Functional Programming (ICFP)

  * Computer Aided Verification (CAV)

  * Interactive Theorem Proving (ITP)

  * Certified Programs and Proofs (CPP)

  * SPLASH/OOPSLA 학회

  * Principles in Practice 워크숍(PiP)

  * CoqPL 워크숍

```coq
(* 2026-08-24 09:57 *)
```

// 후기: 여러 판이 함께 쓰는 본문. 판마다 이 함수를 부르는 장 파일이 있습니다:
// coq/secf/postscript.typ, lean/<권>/postscript.typ.
// 판이 제 것을 넣는 자리: #id("…")는 그 판의 레이블, #t[…]는 그 판이 달리 쓰는 인라인 코드,
// #part("…")는 그 판만의 블록 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *

#let postscript(id, t, part) = [
= 후기
#id("Postscript")

== 돌아보기
#id("돌아보기")

이 권에서 다룬 주제를 간단히 정리하면 다음과 같습니다.

=== 비간섭성
#id("비간섭성")

- 순수 함수, 상태 변환기, 명령형 프로그램에 대한 정의
- 종료 비민감 비간섭성(termination-insensitive noninterference, TINI)
- 종료 민감 비간섭성(termination-sensitive noninterference, TSNI)

=== 안전한 다중 실행
#id("안전한 다중 실행")

- TINI를 건전하고 투명하게 강제하는 동적 메커니즘

=== 정보 흐름 제어 타입 시스템
#id("정보 흐름 제어 타입 시스템")

- TINI와 TSNI를 강제하는 타입 검사기
- 상태와 출력이 있는 명령형 프로그램을 위한 것

=== 부채널
#id("부채널")

- 제어 흐름 보안과 이를 강제하는 타입 시스템
- 암호학적 상수 시간 보안과 이를 강제하는 타입 시스템

=== 추측 실행 공격
#id("추측 실행 공격")

- 추측 상수 시간 보안의 정의
- 이를 달성하는 추측 로드 강화(SLH) 변환

== 둘러보기
#id("둘러보기")

위의 주제들은 시스템 보안 분야에서 실제로 응용되고 있습니다. 아래에서는 기계로 검사한 증명을 활용한 최근 연구 프로젝트 몇 가지를 소개합니다.

=== 매개변수성을 이용한 비간섭성 증명
#id("매개변수성을 이용한 비간섭성 증명")

#link(id("StaticIFC"))[StaticIFC]에서는 비간섭성을 위해 특화된 타입 시스템을 만드는 방법을 보였지만, 강력한 타입 추상화 메커니즘을 갖춘 함수형 프로그래밍 언어에서는 정보 흐름 제어를 라이브러리로 구현할 수 있다는 것이 연구를 통해 밝혀졌습니다. 최근 연구에서는 이런 환경에서 매개변수성(parametricity) 이론에 기대어 간결하고 우아한 비간섭성 증명을 만들 수 있음을 보였는데, 이는 정적 강제를 수행하는 라이브러리 #link(id("secf-Bib-Algehed-and_Bernardy_2019"))[\[Algehed and Bernardy 2019\]]와 동적 강제를 수행하는 라이브러리 #link(id("secf-Bib-Algehed-et_al_2021"))[\[Algehed et al 2021\]] 모두에 해당합니다. 이 비간섭성 증명들은 Agda로 기계 검사되었습니다.

=== 상수 시간을 보존하는 C 컴파일러의 형식 검증
#id("상수 시간을 보존하는 C 컴파일러의 형식 검증")

이 연구 #link(id("secf-Bib-Barthe-et_al_2020"))[\[Barthe et al 2020\]]는 검증된 C 컴파일러인 CompCert를 약간 수정한 버전이 암호학적 상수 시간 보안을 보존함을 보입니다. 특히 저자들은 이 컴파일러가 제어 흐름이나 메모리 접근에 비밀 의존성을 새로 들여오지 않는다는 것을 Rocq로 증명합니다. 이들의 Rocq 형식화는 상수 시간 보존을 위한 새로운 증명 기법을 사용하여 CompCert 정확성 증명을 최대한 재사용하는 것을 목표로 합니다.

=== Jasmin 프로그래밍 언어와 컴파일러
#id("Jasmin 프로그래밍 언어와 컴파일러")

Jasmin은 높은 신뢰도와 빠른 속도를 갖춘 암호 코드를 구현하기 위한 저수준 도메인 특화 언어입니다 #link(id("secf-Bib-Jasmin"))[\[Jasmin\]]\. Jasmin 프로그램은 EasyCrypt 증명 보조기로 변환하여 정확성, 암호학적 보안, 부채널 저항성을 검증할 수 있습니다 #link(id("secf-Bib-Almeida-et_al_2020"))[\[Almeida et al 2020\]]\. Jasmin 타입 검사기는 암호학적 상수 시간을 강제하며 #link(id("secf-Bib-Shivakumar-et_al_2022"))[\[Shivakumar et al 2022\]], 수동으로 SLH 강화를 적용한 코드에 대해서는 추측 상수 시간도 강제합니다 #link(id("secf-Bib-Shivakumar-et_al_2023b"))[\[Shivakumar et al 2023b\]]\. Jasmin 컴파일러는 Rocq로 형식 검증되었는데, 올바르다는 것 #link(id("secf-Bib-Almeida-et_al_2020"))[\[Almeida et al 2020\]] #link(id("secf-Bib-Arranz-Olmos-et_al_2025b"))[\[Arranz-Olmos et al 2025b\]], 상수 시간 보안을 보존한다는 것 #link(id("secf-Bib-Barthe-et_al_2021"))[\[Barthe et al 2021\]], 그리고 더 최근 연구에서는 암호학적 보안까지 보존한다는 것 #link(id("secf-Bib-Arranz-Olmos-et_al_2025b"))[\[Arranz-Olmos et al 2025b\]]이 검증되었습니다. 또한 최근 연구에서는 Jasmin에서 영감을 받은 핵심 컴파일러가 추측 상수 시간을 보존한다는 것이 Rocq로 증명되었습니다 #link(id("secf-Bib-Arranz-Olmos-et_al_2025"))[\[Arranz-Olmos et al 2025\]]\.

=== 기계화된 추측 로드 강화
#id("기계화된 추측 로드 강화")

#part("링크 secf-SpecCT")[SpecCT] 장과 위의 두 프로젝트는 암호 코드의 보안을 달성하는 것을 목표로 합니다. 하지만 Spectre 공격은 암호와 무관한 코드에도 심각한 위협입니다. 아무런 방어가 없으면 공격자가 민감한 프로그램의 메모리 전체를 누출하는 "범용 읽기 가젯(universal read gadget)"을 만들어 낼 수 있기 때문입니다. 그런데 SLH는 상수 시간 규율을 지키지 않는 코드를 보호하기에는 충분히 강력하지 않습니다. 그래서 임의의 프로그램을 보호해 주는 Ultimate SLH #link(id("secf-Bib-Zhang-et_al_2023"))[\[Zhang et al 2023\]]가 도입되었지만, 이 방식은 모든 데이터가 비밀이라고 보수적으로 가정하기 때문에 일반적으로 쓰기에는 오버헤드가 너무 큽니다. 더 최근 연구에서는 #part("링크 secf-SpecCT")[SpecCT]의 선택적 SLH 변형과 Ultimate SLH를 모두 일반화하여 두 방식의 장점을 함께 얻는 Flexible SLH #link(id("secf-Bib-Baumann-et_al_2025"))[\[Baumann et al 2025\]]를 도입합니다. Baumann 등은 Flexible SLH와 Ultimate SLH가 상대적 보안 성질, 즉 변환된 프로그램이 추측 실행과 함께 돌아갈 때 원본 프로그램이 순차적으로 실행되며 누출하는 것보다 더 많이 누출해서는 안 된다는 성질을 만족함을 Rocq로 증명합니다. 이들의 Rocq 형식화는 #part("링크 secf-SpecCT")[SpecCT] 장의 간단한 개발을 확장하는 데서 출발했습니다. 또 다른 최근 확장은 Ultimate SLH에 추측적 제어 흐름 탈취 공격(Spectre BTB와 RSB)에 대한 보호를 결합하여, Triosecuris라는 형식적으로 안전한 방어 기법을 만들어 냈습니다 #link(id("secf-Bib-Baumann-et_al_2026"))[\[Baumann et al 2026\]]\.

=== 하드웨어 엔클레이브의 강한 타이밍 격리
#id("하드웨어 엔클레이브의 강한 타이밍 격리")

이 연구 #link(id("secf-Bib-Lau-et_al_2024"))[\[Lau et al 2024\]]는 엔클레이브에 대해 강한 타이밍 격리를 달성한다는 것이 Rocq로 형식 검증된 RISC-V 프로세서 설계를 내놓았습니다. 여기서 강한 타이밍 격리는 "에어갭 기계(air-gapped machine)"를 이용해 형식화됩니다.

== 내다보기
#id("내다보기")

연구에 관심 있는 독자를 위해, 보안의 형식적 기초에 관한 논문이 발표되는 주요 학회를 소개합니다.

- Computer Security Foundations (CSF)

- Principles of Programming Languages (POPL)

- International Conference on Functional Programming (ICFP)

- Certified Programs and Proofs (CPP)

- Interactive Theorem Proving (ITP)

- Computer and Communications Security (CCS)

  - Formal Methods and Programming Languages 트랙

- IEEE Security and Privacy (SP)

이 분야의 워크숍도 몇 가지 있습니다.

- Principles of Secure Compilation (PriSC)
- Programming Languages and Analysis for Security (PLAS)
- Foundations of Computer Security (FCS)

#part("내다보기 1")
]

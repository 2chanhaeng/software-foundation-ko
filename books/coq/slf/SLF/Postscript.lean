import VersoManual
import SFVerso

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Postscript: 결론과 전망" =>
%%%
tag := "Postscript"
file := "Postscript"
number := false
%%%

# 이 강의의 범위를 넘어서
%%%
tag := "Postscript-lab470"
file := "Beyond-the-Scope-of-This-Course"
number := false
%%%

이 강의는 순차 프로그램을 위한 분리 논리의 기초에 초점을 맞추었고, 최약 사전 조건을 계산하는 도구를 갖추는 방법을 다루었습니다.

분리 논리에는 이 강의에서 다루지 않은 측면이 많이 있습니다. 예를 들면 다음과 같습니다.

* 동시성 프로그램에 대해 추론하기 위한 동시성 분리 논리.

* 분리 논리를 이용한 자동 추론. 보통은 분리 논리의 제한된 일부를 대상으로 합니다.

* 바이트 수준에서 다루는 저수준 프로그램, 그리고 연속 전달 스타일로 작성된 어셈블리 형태의 코드를 위한 분리 논리.

* 객체 지향 프로그램을 위한 분리 논리.

* 입출력, 정수 오버플로, 부동소수점 산술 등에 대한 추론.

# 분리 논리를 활용하는 도구
%%%
tag := "Postscript-lab471"
file := "Tools-Leveraging-Separation-Logic"
number := false
%%%

분리 논리의 아이디어는 여러 관점에서 프로그래밍 언어 분야에 상당한 영향을 끼쳤습니다. 분리 논리를 폭넓게 개관하려면 Peter O'Hearn의 CACM 논문(`2019`)을 참고하세요. [https://dl.acm.org/doi/10.1145/3211968](https://dl.acm.org/doi/10.1145/3211968)(페이지 아래쪽에 있는 "supplementary material" 링크도 꼭 내려받으세요.)

다음은 분리 논리를 활용하는 활발한 프로젝트들의 목록입니다. 빠짐없이 모은 목록은 아닙니다.

* "Infer" 도구는 정적 분석, 즉 잠재적인 버그 목록을 만들어 내는 완전 자동 프로그램 분석에 분리 논리를 활용합니다. [https://fbinfer.com/](https://fbinfer.com/) [https://fbinfer.com/docs/separation-logic-and-bi-abduction/](https://fbinfer.com/docs/separation-logic-and-bi-abduction/)

* 프로그래밍 언어 "Rust"의 타입 시스템에는 "빌림(borrow)"이라는 개념이 있는데, 이는 분리 논리에서 직접 영감을 받은 것입니다.

* "VeriFast" 도구는 C와 Java 프로그램을 대상으로 합니다. [https://people.cs.kuleuven.be/~bart.jacobs/verifast](https://people.cs.kuleuven.be/~bart.jacobs/verifast) 및 [https://github.com/verifast/verifast](https://github.com/verifast/verifast)

* VST 프로젝트의 "Verifiable C" 도구는 분리 논리에 기반한 대화형 Rocq 증명을 사용해 C 코드를 검증하는 것을 목표로 합니다. [https://vst.cs.princeton.edu/](https://vst.cs.princeton.edu/) Software Foundations의 5권도 참고하세요.

* "Viper" 도구는 분리 논리의 한 변형에 기반합니다. 프런트엔드는 여러 언어를 지원하고, 백엔드는 SMT 솔버 Z3를 활용합니다. 또한 증명을 이끌기 위해 사용자가 코드에 다는 주석도 지원합니다. [https://www.pm.inf.ethz.ch/research/viper.html](https://www.pm.inf.ethz.ch/research/viper.html)

* "Isabelle Refinement Framework"는 모나드 형태의 고차 논리 정의를 효율적인 명령형 코드로 정제하는 과정에서 분리 논리를 활용합니다. 이를 이용해 검증된 ML 코드뿐 아니라 LLVM IR 코드도 만들어 낼 수 있습니다. [https://www21.in.tum.de/~lammich/pub/itp15\_sepref.pdf](https://www21.in.tum.de/~lammich/pub/itp15_sepref.pdf)

* "CFML" 도구는 OCaml 프로그램의 검증을 목표로 합니다. CFML의 원래 버전은 이 권에서 소개한 것보다 약간 더 복잡한 형태의 특성식을 활용합니다. 새 버전인 CFML 2.0은 이 강의의 모든 아이디어, 특히 최약 사전 조건 방식의 `wpgen` 함수를 직접 활용합니다.

* 검증된 컴파일러 "CakeML"은 CFML과 비슷한 기술을 구현하고 있으며, 이를 활용해 자신의 표준 라이브러리와 런타임의 구성 요소를 검증합니다.

* Iris 프로젝트는 분리 논리를 사용해 동시성 프로그램에 대해 추론하기 위한 고급 논리들을 개발합니다.

# 관련 강의
%%%
tag := "Postscript-lab472"
file := "Related-Courses"
number := false
%%%

다음 강의들은 프로그램에 대한 추론에 초점을 맞추고 있으니 독자 여러분이 관심을 가질 만할 것입니다.

* Verifiable C, Sofware Foundations의 5권, Andrew Appel 지음. [https://softwarefoundations.cis.upenn.edu/vc-current/index.html](../vc/)

* Formal Reasoning About Programs, Adam Chlipala 지음. [http://adam.chlipala.net/frap/](http://adam.chlipala.net/frap/)

* Birkedal과 Bizjak의 Iris 튜토리얼은 Iris의 동시성 분리 논리의 핵심 아이디어를 소개합니다. [https://iris-project.org/tutorial-material.html](https://iris-project.org/tutorial-material.html)

# 감사의 글
%%%
tag := "Postscript-lab473"
file := "Acknowledgments"
number := false
%%%

이 권의 주 저자 Arthur Charguéraud는 다음 분들께 감사를 전합니다.

* Benjamin Pierce. Rocq 기반 교육의 장점을 보여 주고, Software Foundations 시리즈를 총괄하고, 제가 이 권을 쓰도록 격려해 주었습니다.

* Software Foundations(SF) 커뮤니티. 강의 자료와 도구를 다듬는 데 도움을 주었고, 이 자료를 사용한 교육이 성공하는 데 기여했습니다.

* François Pottier. 그와 함께 분리 논리의 여러 확장을 개발했고, 그 덕분에 이 논리를 더 깊이 이해하게 되었습니다.

* Jacques-Henri Jourdan. Iris 프로젝트에서 쓰이는 여러 기법을 제게 소개해 주었고, `mkstruct`의 정의에 기여했습니다.

* Xavier Leroy. 그와 기계화된 의미론에 대해 수많은 토론을 나누었습니다.

* Jean-Christophe Filliâtre. 프로그램 검증에 대해 수많은 토론을 나누었습니다.

* Andrew Appel, Lars Birkedal, Adam Chlipala, Magnus Myreen, Gerwin Klein, Peter Lammich, Zhong Shao. 관련 연구에 대한 질문에 친절히 답해 주었습니다.

* 오타를 고치는 데 도움을 준 많은 독자 여러분.

```coq
(* 2026-08-24 10:09 *)
```

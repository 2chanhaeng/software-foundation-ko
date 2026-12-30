// Postscript: 결론과 전망: 이 판의 몫. 본문은 /common/slf/postscript.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/slf/postscript.typ": postscript
#show: chapter

#let ids = (
  "Postscript": <slf-Postscript>,
  "이 강의의 범위를 넘어서": <slf-Postscript--1>,
  "분리 논리를 활용하는 도구": <slf-Postscript--2>,
  "관련 강의": <slf-Postscript--3>,
  "감사의 글": <slf-Postscript--4>,
)

#let tokens = (:)

#let parts = (
  // Postscript
  // 이 강의의 범위를 넘어서
  // 분리 논리를 활용하는 도구
  "분리 논리를 활용하는 도구 1": [
- "Infer" 도구는 정적 분석, 즉 잠재적인 버그 목록을 만들어 내는 완전 자동 프로그램 분석에 분리 논리를 활용합니다. #link("https://fbinfer.com/") #link("https://fbinfer.com/docs/separation-logic-and-bi-abduction/")
- 프로그래밍 언어 "Rust"의 타입 시스템에는 "빌림(borrow)"이라는 개념이 있는데, 이는 분리 논리에서 직접 영감을 받은 것입니다.
- "VeriFast" 도구는 C와 Java 프로그램을 대상으로 합니다. #link("https://people.cs.kuleuven.be/~bart.jacobs/verifast") 및 #link("https://github.com/verifast/verifast")
- VST 프로젝트의 "Verifiable C" 도구는 분리 논리에 기반한 대화형 Rocq 증명을 사용해 C 코드를 검증하는 것을 목표로 합니다. #link("https://vst.cs.princeton.edu/") 원래 시리즈 _Software Foundations_의 5권도 참고하세요. Rocq로 쓴 권이어서 이 판에는 옮기지 않았고, 이 판의 #xlink(<vc-Notice>)[5권]이 그 권을 소개합니다.
- "Viper" 도구는 분리 논리의 한 변형에 기반합니다. 프런트엔드는 여러 언어를 지원하고, 백엔드는 SMT 솔버 Z3를 활용합니다. 또한 증명을 이끌기 위해 사용자가 코드에 다는 주석도 지원합니다. #link("https://www.pm.inf.ethz.ch/research/viper.html")
- "Isabelle Refinement Framework"는 모나드 형태의 고차 논리 정의를 효율적인 명령형 코드로 정제하는 과정에서 분리 논리를 활용합니다. 이를 이용해 검증된 ML 코드뿐 아니라 LLVM IR 코드도 만들어 낼 수 있습니다. #link("https://www21.in.tum.de/~lammich/pub/itp15_sepref.pdf")
- "CFML" 도구는 OCaml 프로그램의 검증을 목표로 합니다. CFML의 원래 버전은 이 권에서 소개한 것보다 약간 더 복잡한 형태의 특성식을 활용합니다. 새 버전인 CFML 2.0은 이 강의의 모든 아이디어, 특히 최약 사전 조건 방식의 `wpgen` 함수를 직접 활용합니다.
- 검증된 컴파일러 "CakeML"은 CFML과 비슷한 기술을 구현하고 있으며, 이를 활용해 자신의 표준 라이브러리와 런타임의 구성 요소를 검증합니다.
- Iris 프로젝트는 분리 논리를 사용해 동시성 프로그램에 대해 추론하기 위한 고급 논리들을 개발합니다.
],
  // 관련 강의
  "관련 강의 1": [
- Verifiable C, 원래 시리즈 _Software Foundations_의 5권(Rocq로 쓴 권이어서 이 판에는 옮기지 않았습니다. 이 판의 #xlink(<vc-Notice>)[5권] 참고), Andrew Appel 지음. #link("https://softwarefoundations.cis.upenn.edu/vc-current/index.html")
- Formal Reasoning About Programs, Adam Chlipala 지음. #link("http://adam.chlipala.net/frap/")
- Birkedal과 Bizjak의 Iris 튜토리얼은 Iris의 동시성 분리 논리의 핵심 아이디어를 소개합니다. #link("https://iris-project.org/tutorial-material.html")
],
  // 감사의 글
  "감사의 글 1": none,
)

#postscript(..side(ids, parts, tokens: tokens))

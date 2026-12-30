// 서문: 이 판의 몫. 본문은 /common/lf/preface.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/lf/preface.typ": preface
#show: chapter

#let ids = (
  "Preface": <lf-Preface>,
  "환영합니다": <lf-Preface--1>,
  "개요": <lf-Preface--2>,
  "논리학": <lf-Preface--2-1>,
  "증명 보조기": <lf-Preface--2-2>,
  "함수형 프로그래밍": <lf-Preface--2-3>,
  "Rocq과 Coq": <lf-Preface--2-4>,
  "더 읽을거리": <lf-Preface--2-5>,
  "실용 정보": <lf-Preface--3>,
  "시스템 요구 사항": <lf-Preface--3-1>,
  "권장 설치 방법: VSCode + Docker": <lf-Preface--3-1-1>,
  "다른 설치 방법": <lf-Preface--3-2>,
  "연습문제": <lf-Preface--3-3>,
  "Rocq 파일 내려받기": <lf-Preface--3-4>,
  "장 간의 의존 관계": <lf-Preface--3-5>,
  "권장 인용 형식": <lf-Preface--3-6>,
  "자료": <lf-Preface--4>,
  "예시 시험 문제": <lf-Preface--4-1>,
  "강의 동영상": <lf-Preface--4-2>,
  "강의자와 기여자를 위한 안내": <lf-Preface--5>,
  "번역": <lf-Preface--6>,
  "감사의 글": <lf-Preface--7>,
  "Postscript": <lf-Postscript>,
  "Bib": <lf-Bib>,
  "Roadmap": <lf-Roadmap>,
)

#let tokens = (:)

#let parts = (
  // Preface
  // 환영합니다
  // 개요
  // 논리학
  // 증명 보조기
  "증명 보조기 1": [
이 과정은 Lean을 중심으로 합니다. Lean은 2013년부터 개발되어 온 증명기로, 연구계는 물론 DeepMind, OpenAI, Anthropic, MSR, AWS 같은 회사에서도 크고 활발한 사용자 공동체를 이루고 있습니다.

Lean은 기계로 검사되는 형식적 추론을 대화형으로 개발할 수 있는 풍부한 환경을 제공합니다. Lean 시스템의 커널은 단순한 증명 검사기로, 올바른 연역 단계만 수행되도록 보장합니다. 이 커널 위에서 Lean 환경은 증명 개발을 위한 고수준 기능을 제공하는데, 여기에는 흔히 쓰이는 정의와 보조정리를 모은 방대한 라이브러리, 복잡한 증명을 반자동으로 구성하는 강력한 택틱, 그리고 특정 상황에 맞는 새로운 증명 자동화 택틱과 표기법을 정의할 수 있는 확장성 높은 시스템이 포함됩니다.
],
  "증명 보조기 2": [
Lean과 그 친척 격인 도구들은 컴퓨터 과학과 수학 전반에 걸친 #link("https://leanprover-community.github.io/papers.html")[매우 다양한 작업]을 가능하게 하는 핵심 도구가 되었습니다.
],
  "증명 보조기 3": [
- _프로그래밍 언어를 모델링하는 플랫폼_으로서 증명 보조기는 복잡한 언어 정의를 기술하고 그에 대해 추론해야 하는 연구자들의 표준 도구가 되었습니다. 예를 들어 JavaCard 플랫폼의 보안을 검사하여 최고 수준의 공통 평가 기준(Common Criteria) 인증을 얻는 데 쓰였고, x86과 LLVM 명령어 집합, 그리고 C 같은 프로그래밍 언어의 형식 명세에도 쓰였습니다.

- _형식적으로 인증된 소프트웨어와 하드웨어를 개발하는 환경_으로서 이 도구들은 예를 들어 완전히 검증된 C 최적화 컴파일러인 CompCert #citation[(Leroy _et al._, 2016)][Xavier Leroy, Sandrine Blazy, Daniel Kästner, Bernhard Schommer, Markus Pister,  and Christian Ferdinand, 2016. #link("https://hal.science/hal-01238879")[“CompCert - A Formally Verified Optimizing Compiler”]\. In _ERTS 2016: Embedded Real Time Software and Systems, 8th European Congress._], 형식적으로 명세된 정책 언어인 #link("https://github.com/cedar-policy/cedar-spec")[Cedar] #citation[(Disselkoen _et al._, 2024)][Craig Disselkoen, Aaron Eline, Shaobo He, Kyle Headley, Michael Hicks, Kesha Hietala, John Kaster, Anwar Mamat, Matt McCutchen, Neha Rungta,  and others, 2024. #link("https://doi.org/10.1145/3663529.3663854")[“How We Built Cedar: A Verification-Guided Approach”]\. In _Companion Proceedings of the 32nd ACM International Conference on the Foundations of Software Engineering._], 완전히 검증된 하이퍼바이저인 CertiKOS #citation[(Gu _et al._, 2016)][Ronghui Gu, Zhong Shao, Hao Chen, Xiongnan Newman Wu, Jieung Kim, Vilhelm Sjöberg,  and David Costanzo, 2016. #link("https://www.usenix.org/conference/osdi16/technical-sessions/presentation/gu")[“CertiKOS: An extensible architecture for building certified concurrent OS kernels”]\. In _12th USENIX Symposium on Operating Systems Design and Implementation (OSDI 16)._]를 만드는 데 쓰였고, 부동소수점 수가 관련된 미묘한 알고리즘의 정확성을 증명하는 데에도 쓰였으며, 암호 알고리즘의 안전성을 증명하기 위한 프레임워크인 CertiCrypt, FCF, SSProve의 기반이 되기도 했습니다. 또한 오픈 소스 RISC-V 프로세서 아키텍처의 검증된 구현을 만드는 데에도 쓰이고 있습니다.

- _수학을 위한 증명 보조기_로서 이 도구들은 여러 중요한 결과를 검증하고 이끌어 내는 데 도움을 주었습니다. 예를 들어 증명 안에 복잡한 계산을 포함할 수 있게 되면서 4색 정리에 대한 최초의 형식적으로 검증된 증명을 개발할 수 있었습니다. 4색 정리는 그 논증에 프로그램을 사용한 수많은 배치 검사가 필요했기 때문에 그전까지 수학자들 사이에서 논란이 되어 왔습니다. 최근에는 훨씬 더 대규모의 노력 끝에 유한 단순군 분류의 첫 번째 주요 단계인 Feit-Thompson 정리가 형식화되었습니다.

  특히 Lean은 이제 #link("https://github.com/ImperialCollegeLondon/FLT")[페르마의 마지막 정리]의 증명이나 #link("https://github.com/thefundamentaltheor3m/Sphere-Packing-Lean")[구 채우기 문제]처럼 수학의 다양한 형식화 작업의 중심에 있으며, 심지어 국제 수학 올림피아드 문제를 푸는 DeepMind의 AI 모델 #link("https://deepmind.google/blog/ai-solves-imo-problems-at-silver-medal-level/")[AlphaProof]의 중심에도 있습니다.
],
  // 함수형 프로그래밍
  // Rocq과 Coq
  "Rocq과 Coq 1": [
원래 시리즈를 가리킬 때 이 판에서도 Coq과 Rocq이라는 이름이 둘 다 보일 것입니다.
],
  // 더 읽을거리
  // 실용 정보
  // 시스템 요구 사항
  "시스템 요구 사항 1": [
Lean은 Linux, macOS, Windows에서 실행됩니다. 이 판의 Lean 코드는 Lean 4.37.1로 검사했습니다.
],
  "시스템 요구 사항 2": [
==== 권장 설치 방법: VS Code <lf-Preface--3-1-1>
],
  "시스템 요구 사항 3": [
Lean을 사용할 때 권장하는 플랫폼은 Visual Studio Code IDE입니다. 다음 단계를 따라 설정하세요.
],
  "시스템 요구 사항 4": [
- 필요하면 VS Code를 설치합니다.
],
  "시스템 요구 사항 5": none,
  "시스템 요구 사항 6": [
- VS Code의 확장(Extensions) 탭에서 Lean 4 확장을 설치합니다.
],
  "시스템 요구 사항 7": [책을 내려받고, 필요하면 빌드합니다. 자세한 내용은 아래에 있습니다.],
  "시스템 요구 사항 8": none,
  "시스템 요구 사항 9": [
- 빌드한 책 디렉터리를 VS Code 창에서 엽니다.
],
  "시스템 요구 사항 10": [Lean 파일을 엽니다. 확장이 Lean을 설치하겠느냐고 물으면 수락하세요. 그러면 이 책에 필요한 버전을 받아 옵니다.],
  "시스템 요구 사항 11": none,
  "시스템 요구 사항 12": [Lean이 프로젝트를 빌드할 때까지 기다립니다(몇 분 걸립니다).],
  "시스템 요구 사항 13": none,
  "시스템 요구 사항 14": none,
  // 다른 설치 방법
  "다른 설치 방법 1": [
VS Code 없이 Lean을 설치하려면 #link("https://lean-lang.org/install/manual/")[이곳]의 안내에 따라 Lean 툴체인 관리자인 `elan`을 설치하세요. 그러면 이 관리자가 Lean 설치를 관리해 줍니다. VS Code에 Lean 4 확장을 추가한 뒤 Lean 파일을 열어도 `elan`과 Lean이 자동으로 설치됩니다. 두 설치 방법의 효과는 같아서, 어느 쪽이든 Lean 툴체인을 파일 시스템의 같은 위치에 설치합니다.
],
  "다른 설치 방법 2": none,
  "다른 설치 방법 3": [Lean과 상호작용하기 위한 편집기. 권장하는 VS Code 말고도 몇 가지 선택지가 있습니다.],
  "다른 설치 방법 4": [Emacs에서는 #link("https://github.com/leanprover-community/lean4-mode")[`lean4-mode`]를 쓸 수 있습니다.],
  "다른 설치 방법 5": none,
  "다른 설치 방법 6": [Neovim에서는 #link("https://github.com/Julian/lean.nvim")[`lean.nvim`]을 쓸 수 있습니다.],
  "다른 설치 방법 7": none,
  "다른 설치 방법 8": none,
  "다른 설치 방법 9": none,
  "다른 설치 방법 10": [설치하지 않고 브라우저에서 Lean을 써 보려면 #link("https://live.lean-lang.org")[Lean 4 웹 편집기]를 쓸 수 있습니다. 다만 이 책의 파일을 다루기에는 VS Code가 가장 편합니다.],
  "다른 설치 방법 11": none,
  "다른 설치 방법 12": none,
  // 연습문제
  "연습문제 1": [
SF를 수업에서 사용하는 분들은 자동 채점기가 더 어려운 연습문제에 추가 점수를 준다는 점에 유의하세요.

```
별 1개 = 1점
별 2개 = 2점
별 3개 = 3점
별 4개 = 6점
별 5개 = 10점
```
],
  "연습문제 2": none,
  // Rocq 파일 내려받기
  "Rocq 파일 내려받기 1": [
이 판의 Lean 파일은 이 한국어판 저장소(#link(REPOSITORY-URL))에 있는 책의 원고에서 만들어집니다. 다음과 같이 저장소를 클론한 다음 루트 디렉터리에서 `sfl.py`를 실행하세요.

#display(
  "git clone " + REPOSITORY-URL + "\n"
    + "cd " + REPOSITORY-URL.split("/").last() + "\n"
    + "python3 lean/tools/sfl.py build")

그러면 원고에서 모든 장의 Lean 코드를 꺼내 장마다 `.lean` 파일 하나로 `lean/_gen/`에 만들고(예를 들어 Basics 장은 `lean/_gen/LF/Basics.lean`), 1권과 2권의 파일을 빌드합니다. 다른 권도 빌드하려면 `python3 lean/tools/sfl.py build VFA`처럼 권의 이름(`VFA`, `QC`, `SLF`, `SECF`)을 붙이세요. 연습문제의 해답 자리는 `sorry`로 비어 있습니다. 원고에서 코드를 꺼내는 데 #link("https://typst.app/")[Typst]를 쓰므로 Typst도 설치되어 있어야 합니다.

파일을 빌드하려면 Lean이 설치되어 있어야 합니다. 설치되어 있지 않다면 #link("https://lean-lang.org/install/manual/")[이곳]의 안내에 따라 Lean 툴체인 관리자인 `elan`을 설치하세요. 그러면 이 관리자가 Lean 설치를 관리해 줍니다. 아니면 VS Code에 Lean 4 확장을 추가한 뒤 아무 Lean 파일이나 열어도 `elan`과 Lean이 자동으로 설치됩니다. 두 설치 방법의 효과는 같아서, 어느 쪽이든 Lean 툴체인을 파일 시스템의 같은 위치에 설치합니다.

이제 `lean/` 디렉터리를 VS Code에서 폴더로 열고 `lean/_gen/` 아래의 장 파일을 열면 됩니다.

#display(```
code lean
```)

File → Open Folder 메뉴를 사용해도 됩니다.

`lean/_gen/`은 임시 작업용 사본으로 여기세요. *`lean/tools/sfl.py`를 실행할 때마다 원고로부터 새로 만들어지므로, 그 안에 있던 내용은 모두 덮어써집니다.* 증명 작업은 여기서 하되, 남겨 두고 싶은 것은 다른 곳에 따로 보관하세요.

이 판의 1권과 2권의 기본 장은 _Software Foundations in Lean_의 장을 번역한 것입니다. 그 원문의 Lean 파일과 책은 #link("https://github.com/plclub/sf-in-lean")[SF-in-Lean] GitHub 저장소에서 받을 수 있습니다. 저장소를 클론한 다음 루트 디렉터리에서 `make lf-student`를 입력하면 _Logical Foundations_ 책의 학생용 버전(본문은 모두 있고 해답은 빠진 버전)이 만들어집니다. 다만 그 저장소의 권 구성(_Logical Foundations_, _Hoare Logic_, _Type Systems_)과 장은 이 판과 다릅니다. 이 판에서 원래 시리즈의 장을 옮긴 장(이 권의 Maps 장 등)과 3권부터의 권은 그 저장소에 없습니다.
],
  "Rocq 파일 내려받기 2": [
여러분이 *수업의 일부로 이 책을 사용하고 있다면* 강의자가 여러분을 위해 "학생용" 릴리스를 만들어 두었을 것입니다. 그 릴리스의 `.zip` 파일을 내려받아 압축을 풀고, 풀려 나온 디렉터리를 VS Code에서 여세요. 아무 `.lean` 파일(예를 들어 `LF/Basics.lean`)이나 열면 시작할 수 있습니다.

책의 HTML 버전을 읽고 싶다면 강의 웹사이트에 올라와 있을 것입니다(어쩌면 지금 읽고 있는 것이 바로 그것일지도 모릅니다!).

수업을 듣는 동안에도 책이 바뀌므로, 숙제를 할 때마다 새 `.zip`을 내려받아 새 디렉터리에서 열어야 한다는 점에 유의하세요. 이렇게 하면 앞선 숙제의 해답을 볼 수 있고, Lean 업데이트도 자동으로 받게 됩니다. 연습문제에 대해서는 아래에서 더 설명합니다.
],
  // 장 간의 의존 관계
  // 권장 인용 형식
  "권장 인용 형식 1": [
여러분의 글에서 이 권을 인용하고 싶다면 다음과 같이 해 주세요. 이 판의 Lean 코드가 바탕으로 삼은 _Software Foundations in Lean_은 다음과 같이 인용합니다.

```
@book            {SFL:1,
author       =   {Mike Hicks and Benjamin C. Pierce and the SF-in-Lean team},
title        =   "Logical Foundations",
series       =   "Software Foundations in Lean",
volume       =   "1",
year         =   "2026",
publisher    =   "Electronic textbook",
note         =   {Version 0.1.0, \URL<https://github.com/plclub/sf-in-lean>}
}
```

원래 시리즈 _Software Foundations_의 이 권은 다음과 같이 인용합니다.
],
  // 자료
  // 예시 시험 문제
  "예시 시험 문제 1": [
University of Pennsylvania에서 여러 차례 개설된 CIS5000("Software Foundations") 강의의 시험 문제를 방대하게 모은 자료를 #link("https://www.seas.upenn.edu/~cis5000/current/exams/index.html")에서 볼 수 있습니다. 2026년까지는 이 강의가 Rocq으로 진행되었지만, 문제의 바탕에 있는 아이디어는 지금도 유효합니다.
],
  // 강의 동영상
  // 강의자와 기여자를 위한 안내
  "강의자와 기여자를 위한 안내 1": [
이 자료를 여러분의 강의에 사용할 계획이거나, 독학하다가 추가하거나 개선하는 데 도움을 주고 싶은 부분을 발견했다면, 여러분의 기여를 환영합니다! 이 판의 Lean 코드가 바탕으로 삼은 _Software Foundations in Lean_에 기여하려면 #link("https://github.com/plclub/sf-in-lean")[SF-in-Lean git 저장소]를 클론하고 `ALPHA-TESTERS.md`를 살펴보세요.
],
  "강의자와 기여자를 위한 안내 2": none,
  "강의자와 기여자를 위한 안내 3": none,
  "강의자와 기여자를 위한 안내 4": none,
  "강의자와 기여자를 위한 안내 5": [
_Software Foundations in Lean_을 만든 사람들은 다음과 같습니다.

*총괄:* Mike Hicks와 Benjamin C. Pierce가 SF-in-Lean 프로젝트를 이끌고 있습니다.

*저자:* _Software Foundations_의 Lean판은 Mike Hicks, Benjamin C. Pierce, One An, Roger Burtonpatel, Jonathan Chan, Harry Goldstein, Niklas Halonen, Chris Henson, Kihong Heo, Yipeng Liu, 그리고 Daniel Sainati가 만들었습니다.

*\... 기여해 주신 분들:* Luisa Cicolini, Michael Clarkson, Robert Joseph, Sati, 그리고 Shriya Thakur

*\... 감사의 말씀:* Lean의 Verso 문서 작성 시스템의 복잡한 세부 사항을 이해하도록 도와주신 David Thrane Christiansen께 감사드립니다.
],
  // 번역
  // 감사의 글
  "감사의 글 1": none,
)

#preface(..side(ids, parts, tokens: tokens))

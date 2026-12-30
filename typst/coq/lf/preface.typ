// 서문: 이 판의 몫. 본문은 /common/lf/preface.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/lf/preface.typ": preface
#show: chapter

#let ids = (
  "Preface": <lf-Preface>,
  "환영합니다": <lf-Preface-lab1>,
  "개요": <lf-Preface-lab2>,
  "논리학": <lf-Preface-lab3>,
  "증명 보조기": <lf-Preface-lab4>,
  "함수형 프로그래밍": <lf-Preface-lab5>,
  "Rocq과 Coq": <lf-Preface-lab6>,
  "더 읽을거리": <lf-Preface-lab7>,
  "실용 정보": <lf-Preface-lab8>,
  "시스템 요구 사항": <lf-Preface-lab9>,
  "권장 설치 방법: VSCode + Docker": <lf-Preface-lab10>,
  "다른 설치 방법": <lf-Preface-lab11>,
  "연습문제": <lf-Preface-lab12>,
  "Rocq 파일 내려받기": <lf-Preface-lab13>,
  "장 간의 의존 관계": <lf-Preface-lab14>,
  "권장 인용 형식": <lf-Preface-lab15>,
  "자료": <lf-Preface-lab16>,
  "예시 시험 문제": <lf-Preface-lab17>,
  "강의 동영상": <lf-Preface-lab18>,
  "강의자와 기여자를 위한 안내": <lf-Preface-lab19>,
  "번역": <lf-Preface-lab20>,
  "감사의 글": <lf-Preface-lab21>,
  "Postscript": <lf-Postscript>,
  "Bib": <lf-Bib>,
  "Roadmap": <lf-Roadmap>,
)

#let parts = (
  // Preface
  // 환영합니다
  // 개요
  // 논리학
  // 증명 보조기
  "증명 보조기 1": [
이 과정은 Rocq을 바탕으로 합니다. Rocq은 1983년부터 개발되어 온 증명 보조기로, 연구계와 산업계 모두에서 큰 사용자 공동체를 이루고 있습니다. Rocq은 기계로 검사되는 형식적 추론을 대화형으로 개발할 수 있는 풍부한 환경을 제공합니다. Rocq 시스템의 커널은 단순한 증명 검사기로, 올바른 연역 단계만 수행되도록 보장합니다. 이 커널 위에서 Rocq 환경은 증명 개발을 위한 고수준 기능을 제공하는데, 여기에는 흔히 쓰이는 정의와 보조정리를 모은 방대한 라이브러리, 복잡한 증명을 반자동으로 구성하는 강력한 택틱, 그리고 특정 상황에 맞는 새로운 증명 자동화 택틱을 정의하기 위한 특수 목적 프로그래밍 언어가 포함됩니다.
],
  "증명 보조기 2": [
Rocq은 컴퓨터 과학과 수학 전반에 걸친 매우 다양한 작업을 가능하게 한 핵심 도구였습니다.
],
  "증명 보조기 3": [
- _프로그래밍 언어를 모델링하는 플랫폼_으로서 Rocq은 복잡한 언어 정의를 기술하고 그에 대해 추론해야 하는 연구자들의 표준 도구가 되었습니다. 예를 들어 JavaCard 플랫폼의 보안을 검사하여 최고 수준의 공통 평가 기준(Common Criteria) 인증을 얻는 데 쓰였고, x86과 LLVM 명령어 집합, 그리고 C 같은 프로그래밍 언어의 형식 명세에도 쓰였습니다.
- _형식적으로 인증된 소프트웨어와 하드웨어를 개발하는 환경_으로서 Rocq은 예를 들어 완전히 검증된 C 최적화 컴파일러인 CompCert와 완전히 검증된 하이퍼바이저인 CertiKOS를 만드는 데 쓰였고, 부동소수점 수가 관련된 미묘한 알고리즘의 정확성을 증명하는 데에도 쓰였으며, 암호 알고리즘의 안전성을 증명하기 위한 프레임워크인 CertiCrypt, FCF, SSProve의 기반이 되기도 했습니다. 또한 오픈 소스 RISC-V 프로세서 아키텍처의 검증된 구현을 만드는 데에도 쓰이고 있습니다.
- _의존 타입을 사용한 함수형 프로그래밍을 위한 실용적인 환경_으로서 Rocq은 수많은 혁신에 영감을 주었습니다. 예를 들어 Hoare Type Theory는 "사전 조건"과 "사후 조건"에 대한 추론(이 과정 뒷부분에서 볼 _호어 논리_의 확장)을 Rocq 안에 내장합니다.
- _고차 논리를 위한 증명 보조기_로서 Rocq은 수학의 여러 중요한 결과를 검증하는 데 쓰였습니다. 예를 들어 증명 안에 복잡한 계산을 포함할 수 있는 Rocq의 능력 덕분에 4색 정리에 대한 최초의 형식적으로 검증된 증명을 개발할 수 있었습니다. 이 증명은 프로그램을 사용해 수많은 배치를 검사해야 했기 때문에 그전까지 수학자들 사이에서 논란이 되어 왔습니다. Rocq 형식화에서는 계산 부분의 정확성을 포함해 모든 것이 검사됩니다. 최근에는 훨씬 더 대규모의 노력 끝에 유한 단순군 분류의 첫 번째 주요 단계인 Feit-Thompson 정리가 Rocq으로 형식화되었습니다.
],
  // 함수형 프로그래밍
  // Rocq과 Coq
  "Rocq과 Coq 1": [
현재 배포판 Software Foundations는 아직 과도기에 있어서 Coq과 Rocq이라는 이름이 둘 다 보일 것입니다.
],
  // 더 읽을거리
  // 실용 정보
  // 시스템 요구 사항
  "시스템 요구 사항 1": [
Rocq은 Windows, Linux, macOS에서 실행됩니다. 이 책의 파일들은 Rocq 9.0.0으로 테스트되었습니다.
],
  "시스템 요구 사항 2": [
==== 권장 설치 방법: VSCode + Docker <lf-Preface-lab10>
],
  "시스템 요구 사항 3": [
Visual Studio Code IDE는 Docker 가상화 플랫폼과 연동하여, Rocq을 따로 설치하지 않고도 Rocq 스크립트를 컴파일할 수 있습니다. Software Foundations 독자 대부분에게는 이 방법을 권장합니다.
],
  "시스템 요구 사항 4": [
- #link("https://www.docker.com/get-started/")에서 Docker를 설치하거나, 이미 설치된 Docker가 최신 버전인지 확인합니다.
],
  "시스템 요구 사항 5": [
- Docker가 실행 중인지 확인합니다.
],
  "시스템 요구 사항 6": [
- #link("https://code.visualstudio.com")에서 VSCode를 설치하고 실행합니다.
],
  "시스템 요구 사항 7": [#link("https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers")에서 VSCode의 Dev Containers 확장을 설치합니다.],
  "시스템 요구 사항 8": [
(이 확장은 공식 VSCode에서만 동작하며, VsCodium 같은 일부 VSCode 포크에서는 동작하지 않는다는 점에 유의하세요.)
],
  "시스템 요구 사항 9": [
- 제공되는 `.tgz` 파일을 내려받아 이 SF 권을 위한 디렉터리를 만듭니다. 이 디렉터리에는 각 장의 `.v` 파일 외에도, 적절한 Docker 이미지를 어디서 찾을지 VSCode에 알려 주는 지시 사항이 담긴 `.devcontainer` 하위 디렉터리와, 존재하기만 하면 VSRocq 확장을 작동시키는 `_CoqProject` 파일이 들어 있습니다.
],
  "시스템 요구 사항 10": [VSCode에서 `File` `>` `Open` `Folder`로 새 디렉터리를 엽니다. 그러면 VSCode가 연결된 Docker 컨테이너에서 프로젝트를 실행할지 물어볼 것입니다. (묻지 않는다면 F1을 눌러 명령 팔레트를 열고 “Dev Containers: Reopen in Container” 명령을 실행하면 됩니다.)],
  "시스템 요구 사항 11": [
이 단계는 시간이 좀 걸릴 수 있습니다.
],
  "시스템 요구 사항 12": [왼쪽 목록에서 `Basics.v` 파일을 더블클릭하고(열린 창에 커서가 깜빡여야 합니다. 그렇지 않으면 그 창을 클릭해 선택하면 됩니다) `alt+downarrow`(macOS에서는 `control+option+downarrow`)를 몇 번 눌러 VSRocq이 동작하는지 확인합니다. 커서가 파일을 따라 내려가고 커서 위쪽 영역이 강조 표시되는 것이 보여야 합니다.],
  "시스템 요구 사항 13": [
- VSRocq이 동작하지 않고 `vsrocqtop`을 찾을 수 없다는 오류가 나오면, 컨테이너 안에서 새 터미널을 열고(명령 팔레트를 열어 “Terminal: Create New Terminal” 명령을 실행하면 됩니다) `which` `vsrocqtop` 명령을 실행합니다. 그러면 컨테이너 안에 설치된 VSRocq의 경로가 출력될 것입니다. 이 경로를 복사하여 VSRocq 확장 설정(VSCode의 VSRocq 확장 페이지에 있는 톱니바퀴 아이콘으로 들어갈 수 있습니다)의 “VSRocq: Path” 입력란에 붙여 넣은 다음 창을 다시 불러옵니다.
],
  "시스템 요구 사항 14": [
- 그 밖에 어떤 단축키를 쓸 수 있는지 보려면 F1을 누른 뒤 `Coq:`을 입력하거나, VSRocq 웹 페이지 #link("https://github.com/rocq-prover/vsrocq")를 방문하세요.
],
  // 다른 설치 방법
  "다른 설치 방법 1": [
원한다면 Rocq을 사용하는 다른 방법도 여럿 있습니다. 다음이 필요합니다.
],
  "다른 설치 방법 2": [
- 최신 버전의 Rocq. Rocq 홈페이지(#link("https://rocq-prover.org/install"))에서 받을 수 있습니다. 대부분의 사람에게는, 특히 Windows에서는 "Rocq Platform"이 가장 쉬운 설치 방법입니다.
],
  "다른 설치 방법 3": [Rocq과 상호작용하기 위한 IDE. 몇 가지 선택지가 있습니다.],
  "다른 설치 방법 4": [_VsRocq_은 Visual Studio Code용 확장으로, 익숙한 IDE를 통해 간단한 인터페이스를 제공합니다. 이것이 권장하는 기본 선택지입니다.],
  "다른 설치 방법 5": [
VsRocq은 일반적인 IDE로 쓸 수도 있고, Docker(아래 참고)와 결합하여 가볍게 설치해 쓸 수도 있습니다.
],
  "다른 설치 방법 6": [_Proof General_은 Emacs 기반 IDE입니다. 이미 Emacs에 익숙한 사용자들이 선호하는 편입니다. 따로 설치해야 합니다("Proof General"을 검색해 보세요. 다만 대개는 `M-x` `package-list-packages`를 실행한 다음 목록에서 `proof-general` 패키지를 골라 설치를 뜻하는 `i` 키를 누르고, 이어서 실행을 뜻하는 `x` 키를 누르기만 하면 됩니다).],
  "다른 설치 방법 7": [
ProofGeneral을 효과적으로 쓰기 위해 알아야 할 명령은 몇 개 되지 않습니다. 다음과 같습니다.
],
  "다른 설치 방법 8": [
- `C-c` `C-n`: 다음 명령을 Rocq에 보냅니다.
- `C-c` `C-u`: 가장 최근에 실행한 명령을 되돌립니다(철회합니다).
- `C-c` `C-RET`: 현재 커서 위치까지의 모든 내용을 Rocq에 보내 처리하게 합니다.
- `C-c` `C-.`: Rocq이 처리한 마지막 명령의 끝으로 커서를 옮깁니다.
- `C-c` `.`: "electric terminator mode"를 켜고 끕니다. 이 모드가 켜져 있으면 마침표만 입력해도 현재 명령이 Rocq에 전송됩니다(보통은 마침표를 입력한 뒤 `C-c` `C-n`을 입력해야 합니다).
],
  "다른 설치 방법 9": [
Emacs 안에서 Rocq을 쓰는 모험심 강한 사용자라면 `company-coq`, `control-lock` 같은 확장을 살펴보는 것도 좋습니다.
],
  "다른 설치 방법 10": [_RocqIDE_는 더 단순한 독립형 IDE입니다. Rocq Platform과 함께 배포되므로 Rocq을 설치하고 나면 쓸 수 있을 것입니다. 소스에서 직접 컴파일할 수도 있지만, 일부 플랫폼에서는 GUI 라이브러리 등을 위한 추가 패키지를 설치해야 할 수도 있습니다.],
  "다른 설치 방법 11": [
RocqIDE를 좋아하는 사용자라면 "asynchronous" 모드와 "error resilience" 모드를 끈 채로 실행하는 것을 고려해 보세요.
],
  "다른 설치 방법 12": ```coq
coqide -async-proofs off \
       -async-proofs-command-error-resilience off Foo.v &
```,
  // 연습문제
  "연습문제 1": [
SF를 수업에서 사용하는 분들은 자동 채점기가 더 어려운 연습문제에 추가 점수를 준다는 점에 유의하세요.
],
  "연습문제 2": ```coq
1 star  = 1 point
2 stars = 2 points
3 stars = 3 points
4 stars = 6 points
5 stars = 10 points
```,
  // Rocq 파일 내려받기
  "Rocq 파일 내려받기 1": [
이 책의 "배포 버전" 전체 소스(Rocq 스크립트와 HTML 파일 모음)를 담은 tar 파일은 #link("https://softwarefoundations.cis.upenn.edu")에서 받을 수 있습니다.
],
  "Rocq 파일 내려받기 2": [
수업의 일부로 이 책을 사용하고 있다면 교수님이 자체적으로 수정한 버전의 파일을 제공할 수도 있습니다. 그 경우에는 학기 중에 이루어지는 자체 업데이트를 모두 받을 수 있도록 공개 배포 버전 대신 그 버전을 사용해야 합니다.
],
  // 장 간의 의존 관계
  // 권장 인용 형식
  "권장 인용 형식 1": [
여러분의 글에서 이 권을 인용하고 싶다면 다음과 같이 해 주세요.
],
  // 자료
  // 예시 시험 문제
  "예시 시험 문제 1": [
University of Pennsylvania에서 여러 차례 개설된 CIS5000("Software Foundations") 강의의 시험 문제를 방대하게 모은 자료를 #link("https://www.seas.upenn.edu/~cis5000/current/exams/index.html")에서 볼 수 있습니다. 그동안 표기법이 조금씩 바뀌어 왔지만, 문제 대부분은 지금의 교재에도 여전히 들어맞습니다.
],
  // 강의 동영상
  // 강의자와 기여자를 위한 안내
  "강의자와 기여자를 위한 안내 1": [
이 자료를 여러분의 강의에 사용할 계획이거나, Software Foundations로 독학하다가 추가하거나 개선하는 데 도움을 주고 싶은 부분을 발견했다면, 여러분의 기여를 환영합니다! 비공개 SF git 저장소에 참여하시기를 진심으로 권합니다.
],
  "강의자와 기여자를 위한 안내 2": [
법적인 문제를 단순하게 유지하고, 혹시라도 라이선스 조건 변경이나 재라이선스 등이 필요해질 경우에 책임 소재를 한곳으로 모아 두기 위해, 모든 기여자(즉, 개발자 저장소에 접근할 수 있는 모든 사람)께 기여분의 저작권을 다음과 같이 해당 "공식 저자(author of record)"에게 양도해 주시기를 요청합니다.
],
  "강의자와 기여자를 위한 안내 3": [
- 본인은 Software Foundations 프로젝트에 대한 본인의 과거 및 향후 기여분의 저작권을 각 권 또는 구성 요소의 공식 저자에게 양도하며, 이 기여분은 Software Foundations의 나머지 부분과 같은 조건으로 라이선스됩니다. 본인은 현재 공식 저자가 다음과 같음을 이해합니다. 2016년까지 "Software Foundations"로 알려졌고 2016년부터 각각 "Logical Foundations"와 "Programming Foundations"로 알려진 1권과 2권, 그리고 4권 "QuickChick: Property-Based Testing in Rocq"의 공식 저자는 Benjamin C. Pierce입니다. 3권 "Verified Functional Algorithms"와 5권 "Verifiable C"의 공식 저자는 Andrew W. Appel입니다. 6권 "Separation Logic Foundations"의 공식 저자는 Arthur Chargueraud입니다. 7권 "Security Foundations"의 공식 저자는 Catalin Hritcu입니다. 특정 권에 속하지 않는 구성 요소(예를 들어 조판 도구, 채점 도구, 그 밖의 소프트웨어 기반 구조)의 공식 저자는 Benjamin C. Pierce입니다.
],
  "강의자와 기여자를 위한 안내 4": [
시작하려면 Benjamin Pierce에게 이메일을 보내 주세요. 자기소개와 이 자료를 어떻게 사용할 계획인지를 적고, (A) 위의 저작권 양도 문구와 (B) 여러분의 github 사용자 이름을 함께 보내 주시면 됩니다.
],
  "강의자와 기여자를 위한 안내 5": [
git 저장소와 개발자 메일링 리스트에 접근할 수 있도록 설정해 드리겠습니다. 저장소에는 더 자세한 안내가 담긴 `INSTRUCTORS` 파일과 `CONTRIBUTING` 파일이 있습니다.
],
  // 번역
  // 감사의 글
  "감사의 글 1": ```coq
(* 2026-08-24 10:03 *)
```,
)

#preface(..side(ids, parts))

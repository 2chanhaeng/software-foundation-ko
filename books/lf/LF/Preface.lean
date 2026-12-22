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

이 책은 신뢰할 수 있는 소프트웨어의 수학적 토대인 _Software Foundations_의 여러 측면을 다루는 전자 교재 시리즈의 출발점입니다. 이 시리즈에서 다루는 주제로는 논리학의 기본 개념, 컴퓨터를 이용한 정리 증명, Rocq 증명기, 함수형 프로그래밍, 연산 의미론, 프로그램에 대해 추론하기 위한 논리와 기법, 정적 타입 시스템, 속성 기반 무작위 테스팅, 실용적인 C 코드의 검증, 그리고 보안이 있습니다. 이 시리즈는 학부 고학년생부터 박사 과정 학생과 연구자에 이르기까지 폭넓은 독자를 대상으로 합니다. 논리학이나 프로그래밍 언어에 대한 특별한 배경지식은 가정하지 않지만, 어느 정도의 수학적 성숙도가 있으면 도움이 될 것입니다.

이 시리즈의 가장 큰 새로움은 내용이 백 퍼센트 형식화되어 있고 기계로 검사되었다는 점입니다. 각 교재는 말 그대로 Rocq 스크립트입니다. 이 책들은 Rocq 대화형 세션을 곁에 두고(또는 그 안에서) 읽도록 만들어졌습니다. 본문의 모든 세부 사항은 Rocq 안에서 완전히 형식화되어 있으며, 연습문제 대부분은 Rocq을 사용해 풀도록 설계되어 있습니다.

각 권의 파일은 한 학기 분량 정도의 내용을 일관된 흐름으로 엮은 일련의 핵심 장들과, 추가 주제를 다루는 여러 "곁가지" 장들로 구성되어 있습니다. 핵심 장들은 모두 학부 고학년생과 대학원생 모두에게 적합합니다.

이 책 _Logical Foundations_는 나머지 권들의 기초를 놓는 책으로, 함수형 프로그래밍과 구성적 논리, 그리고 Rocq 증명기의 기본 개념을 독자에게 소개합니다.

# 개요
%%%
tag := "Preface-lab2"
file := "Overview"
number := false
%%%

신뢰할 수 있는 소프트웨어를 만드는 일은 어렵습니다. 정말 어렵습니다. 현대 시스템의 규모와 복잡도, 관여하는 사람의 수, 그리고 시스템에 요구되는 사항의 폭 때문에, 100% 올바른 소프트웨어는 고사하고 대강이라도 올바른 소프트웨어를 만드는 것조차 쉽지 않습니다. 동시에 정보 처리가 사회의 모든 측면에 점점 더 깊이 엮여 들면서 버그와 보안 취약점의 대가도 크게 불어나고 있습니다.

컴퓨터 과학자와 소프트웨어 엔지니어들은 이러한 어려움에 대응하여 소프트웨어 신뢰성을 높이기 위한 수많은 기법을 개발해 왔습니다. 그 범위는 소프트웨어 프로젝트 팀 관리에 관한 권고(예를 들어 익스트림 프로그래밍)부터 라이브러리 설계 철학(예를 들어 모델-뷰-컨트롤러, 발행-구독 등)과 프로그래밍 언어 설계 철학(예를 들어 객체 지향 프로그래밍, 함수형 프로그래밍 등), 그리고 소프트웨어의 성질을 명세하고 그에 대해 추론하기 위한 수학적 기법과 그 성질을 검증하는 데 도움을 주는 도구에까지 이릅니다. _Software Foundations_ 시리즈는 이 마지막 부류의 도구에 초점을 맞춥니다.

이 권은 세 가지 개념의 줄기를 함께 엮어 나갑니다.

(A) 프로그램에 대한 정확한 주장을 세우고 정당화하기 위한 _논리학_의 기본 도구,

(B) 엄밀한 논리적 논증을 구성하기 위한 _증명 보조기_(또는 _증명기_)의 사용,

(C) 프로그램에 대한 추론을 단순하게 해 주는 프로그래밍 방법이자 프로그래밍과 논리를 잇는 다리로서의 _함수형 프로그래밍_.

## 논리학
%%%
tag := "Preface-lab3"
number := false
%%%

논리학은 _증명_, 즉 특정 명제가 참이라는 것을 보이는 반박할 수 없는 논증을 연구 대상으로 삼는 학문입니다. 컴퓨터 과학에서 논리학이 차지하는 중심적인 역할에 대해서는 이미 수많은 글이 쓰였습니다. Manna와 Waldinger는 논리학을 "컴퓨터 과학의 미적분학"이라고 불렀고, Halpern 등의 논문 _On the Unusual Effectiveness of Logic in Computer Science_는 논리학이 중요한 도구와 통찰을 제공하는 수십 가지 방식을 정리해 놓았습니다. 실제로 이들은 "사실 논리학은 수학에서보다 컴퓨터 과학에서 훨씬 더 효과적인 것으로 드러났다. 지난 백 년 동안 논리학 발전의 원동력 중 상당 부분이 수학에서 나왔다는 점을 생각하면 이는 꽤 놀라운 일이다"라고 지적합니다.

특히 _귀납적 증명_의 기본 도구는 컴퓨터 과학 전반 어디에나 쓰입니다. 여러분은 이미 이산수학이나 알고리즘 분석 수업 등에서 이 도구를 접해 보았겠지만, 이 과정에서는 아마 지금까지 해 본 것보다 더 깊이 살펴볼 것입니다.

## 증명 보조기
%%%
tag := "Preface-lab4"
number := false
%%%

논리학과 컴퓨터 과학 사이의 아이디어 흐름은 한 방향으로만 흐르지 않았습니다. 컴퓨터 과학도 논리학에 중요한 기여를 해 왔습니다. 그중 하나가 논리 명제의 증명을 구성하는 일을 돕는 소프트웨어 도구의 개발입니다. 이런 도구는 크게 두 부류로 나뉩니다.

* _자동 정리 증명기_는 "버튼만 누르면 되는" 방식으로 동작합니다. 명제를 주면 _참_ 또는 _거짓_(때로는 _모름: 시간 초과_)을 돌려줍니다. 추론 능력에는 아직 한계가 있지만, 최근 수십 년 사이에 엄청나게 발전하여 지금은 수많은 분야에서 쓰이고 있습니다. 이런 도구의 예로는 SAT 솔버, SMT 솔버, 모델 검사기 등이 있습니다.

* _증명 보조기_는 증명을 만드는 과정 중 비교적 일상적인 부분은 자동화하고, 더 어려운 부분은 사람의 안내에 의존하는 혼합형 도구입니다. 널리 쓰이는 증명 보조기로는 Isabelle, Agda, Twelf, ACL2, PVS, F\*, HOL4, Lean, Rocq 등 많은 것이 있습니다.

이 과정은 Rocq을 바탕으로 합니다. Rocq은 1983년부터 개발되어 온 증명 보조기로, 연구계와 산업계 모두에서 큰 사용자 공동체를 이루고 있습니다. Rocq은 기계로 검사되는 형식적 추론을 대화형으로 개발할 수 있는 풍부한 환경을 제공합니다. Rocq 시스템의 커널은 단순한 증명 검사기로, 올바른 연역 단계만 수행되도록 보장합니다. 이 커널 위에서 Rocq 환경은 증명 개발을 위한 고수준 기능을 제공하는데, 여기에는 흔히 쓰이는 정의와 보조정리를 모은 방대한 라이브러리, 복잡한 증명을 반자동으로 구성하는 강력한 택틱, 그리고 특정 상황에 맞는 새로운 증명 자동화 택틱을 정의하기 위한 특수 목적 프로그래밍 언어가 포함됩니다.

Rocq은 컴퓨터 과학과 수학 전반에 걸친 매우 다양한 작업을 가능하게 한 핵심 도구였습니다.

* _프로그래밍 언어를 모델링하는 플랫폼_으로서 Rocq은 복잡한 언어 정의를 기술하고 그에 대해 추론해야 하는 연구자들의 표준 도구가 되었습니다. 예를 들어 JavaCard 플랫폼의 보안을 검사하여 최고 수준의 공통 평가 기준(Common Criteria) 인증을 얻는 데 쓰였고, x86과 LLVM 명령어 집합, 그리고 C 같은 프로그래밍 언어의 형식 명세에도 쓰였습니다.

* _형식적으로 인증된 소프트웨어와 하드웨어를 개발하는 환경_으로서 Rocq은 예를 들어 완전히 검증된 C 최적화 컴파일러인 CompCert와 완전히 검증된 하이퍼바이저인 CertiKOS를 만드는 데 쓰였고, 부동소수점 수가 관련된 미묘한 알고리즘의 정확성을 증명하는 데에도 쓰였으며, 암호 알고리즘의 안전성을 증명하기 위한 프레임워크인 CertiCrypt, FCF, SSProve의 기반이 되기도 했습니다. 또한 오픈 소스 RISC-V 프로세서 아키텍처의 검증된 구현을 만드는 데에도 쓰이고 있습니다.

* _의존 타입을 사용한 함수형 프로그래밍을 위한 실용적인 환경_으로서 Rocq은 수많은 혁신에 영감을 주었습니다. 예를 들어 Hoare Type Theory는 "사전 조건"과 "사후 조건"에 대한 추론(이 과정 뒷부분에서 볼 _호어 논리_의 확장)을 Rocq 안에 내장합니다.

* _고차 논리를 위한 증명 보조기_로서 Rocq은 수학의 여러 중요한 결과를 검증하는 데 쓰였습니다. 예를 들어 증명 안에 복잡한 계산을 포함할 수 있는 Rocq의 능력 덕분에 4색 정리에 대한 최초의 형식적으로 검증된 증명을 개발할 수 있었습니다. 이 증명은 프로그램을 사용해 수많은 배치를 검사해야 했기 때문에 그전까지 수학자들 사이에서 논란이 되어 왔습니다. Rocq 형식화에서는 계산 부분의 정확성을 포함해 모든 것이 검사됩니다. 최근에는 훨씬 더 대규모의 노력 끝에 유한 단순군 분류의 첫 번째 주요 단계인 Feit-Thompson 정리가 Rocq으로 형식화되었습니다.

## 함수형 프로그래밍
%%%
tag := "Preface-lab5"
number := false
%%%

_함수형 프로그래밍_이라는 용어는 거의 모든 프로그래밍 언어에서 쓸 수 있는 프로그래밍 관용구의 모음을 가리키기도 하고, 이러한 관용구를 강조하도록 설계된 프로그래밍 언어 계열을 가리키기도 합니다. 이 계열에는 Haskell, OCaml, Standard ML, F#, Scala, Scheme, Racket, Common Lisp, Clojure, Erlang, F\*, 그리고 Rocq이 있습니다.

함수형 프로그래밍은 수십 년에 걸쳐 발전해 왔습니다. 사실 그 뿌리는 1930년대에 발명된 Church의 람다 계산법까지 거슬러 올라가는데, 이는 최초의 전자식 컴퓨터가 나오기도 한참 _전_입니다! 하지만 90년대 초부터는 산업계 엔지니어와 언어 설계자들 사이에서 관심이 급증했고, Jane Street Capital, Microsoft, Facebook, Twitter, Ericsson 같은 회사의 고부가가치 시스템에서 핵심적인 역할을 맡고 있습니다.

함수형 프로그래밍의 가장 기본적인 원칙은 계산이 가능한 한 _순수_해야 한다는 것입니다. 여기서 순수하다는 것은 실행의 유일한 효과가 결과를 만들어 내는 것이어야 한다는 뜻으로, 입출력, 가변 변수에 대한 대입, 포인터 방향 바꾸기 같은 _부수 효과_가 없어야 합니다. 예를 들어 _명령형_ 정렬 함수는 숫자 리스트를 받아 그 포인터들을 재배치하여 리스트를 정렬된 순서로 만들겠지만, 순수한 정렬 함수는 원래 리스트를 받아 같은 숫자들을 정렬된 순서로 담은 _새_ 리스트를 반환합니다.

이런 스타일의 프로그래밍이 주는 중요한 이점은 프로그램을 이해하고 그에 대해 추론하기가 쉬워진다는 것입니다. 자료 구조에 대한 모든 연산이 기존 자료 구조는 그대로 둔 채 새 자료 구조를 내놓는다면, 그 자료 구조가 어떻게 공유되는지, 그리고 프로그램의 한 부분에서 일으킨 변경이 다른 부분이 의존하는 불변식을 깨뜨리지는 않을지 걱정할 필요가 없습니다. 이런 고려 사항은 동시성 시스템에서 특히 중요한데, 그런 시스템에서는 스레드 사이에 공유되는 가변 상태 하나하나가 모두 고약한 버그의 잠재적인 원인이 되기 때문입니다. 실제로 최근 산업계에서 함수형 프로그래밍에 대한 관심이 높아진 것도 상당 부분 동시성이 있는 환경에서 함수형 프로그램이 더 단순하게 동작하기 때문입니다.

요즘 함수형 프로그래밍이 주목받는 또 다른 이유는 첫 번째 이유와 관련이 있습니다. 함수형 프로그램은 명령형 프로그램보다 병렬화하고 물리적으로 분산하기가 훨씬 쉬운 경우가 많습니다. 계산을 실행했을 때 결과를 만들어 내는 것 말고는 아무 효과도 없다면, 그 계산을 _어디서_ 실행하든 상관이 없습니다. 마찬가지로 자료 구조가 파괴적으로 수정되는 일이 전혀 없다면, 여러 코어 사이에서든 네트워크를 건너서든 자유롭게 복사할 수 있습니다. 실제로 Hadoop 같은 대규모 분산 질의 처리기의 핵심에 있고 Google이 웹 전체를 색인하는 데 사용하는 "Map-Reduce" 관용구는 함수형 프로그래밍의 고전적인 예입니다.

이 과정의 목적에 비추어 보면 함수형 프로그래밍에는 또 하나의 중요한 매력이 있습니다. 바로 논리학과 컴퓨터 과학을 잇는 다리 역할을 한다는 점입니다. 실제로 Rocq 자체를, 작지만 표현력이 매우 뛰어난 함수형 프로그래밍 언어에 논리적 단언을 진술하고 증명하기 위한 도구 모음을 더한 것으로 볼 수 있습니다. 게다가 더 자세히 들여다보면 Rocq의 이 두 측면이 사실은 바로 같은 내부 기계 장치의 두 모습이라는 것을 알게 됩니다. 즉, _증명은 프로그램입니다_.

## Rocq과 Coq
%%%
tag := "Preface-lab6"
number := false
%%%

2025년까지 Rocq 증명기는 Coq이라는 이름으로 알려져 있었습니다. 공식 웹 페이지에 따르면 "'Coq'이라는 이름은 이 증명기의 바탕이 되는 기초 체계인 구성 계산법(Calculus of Constructions, CoC)과 창시자 중 한 사람인 Thierry Coquand를 가리켰습니다. 또한 프랑스의 국가 상징인 수탉에 대한 경의를 담고 있기도 했습니다. 새 이름인 'the Rocq Prover'는 이 증명기가 처음 개발된 곳인 Inria Rocquencourt를 기립니다. 또한 힘을 상징하며 수탉과도 그리 동떨어지지 않은 신화 속의 새 로크(Roc 또는 Rokh)를 암시하기도 합니다. 나아가 이 이름은 견고함을 느끼게 하며, 의도하지 않았던 음악과의 연관성도 기분 좋은 울림을 더해 줍니다."

현재 배포판 Software Foundations는 아직 과도기에 있어서 Coq과 Rocq이라는 이름이 둘 다 보일 것입니다.

## 더 읽을거리
%%%
tag := "Preface-lab7"
number := false
%%%

이 교재는 그 자체로 완결되도록 만들어졌지만, 특정 주제를 더 깊이 다룬 내용을 찾는 독자는 {ref "Postscript"}[Postscript] 장에서 더 읽을거리에 대한 몇 가지 제안을 찾을 수 있습니다. 인용한 모든 문헌의 서지 정보는 {ref "Bib"}[Bib] 파일에 있습니다.

# 실용 정보
%%%
tag := "Preface-lab8"
file := "Practicalities"
number := false
%%%

## 시스템 요구 사항
%%%
tag := "Preface-lab9"
number := false
%%%

Rocq은 Windows, Linux, macOS에서 실행됩니다. 이 책의 파일들은 Rocq 9.0.0으로 테스트되었습니다.

### 권장 설치 방법: VSCode + Docker
%%%
tag := "Preface-lab10"
number := false
%%%

Visual Studio Code IDE는 Docker 가상화 플랫폼과 연동하여, Rocq을 따로 설치하지 않고도 Rocq 스크립트를 컴파일할 수 있습니다. Software Foundations 독자 대부분에게는 이 방법을 권장합니다.

* [https://www.docker.com/get-started/](https://www.docker.com/get-started/)에서 Docker를 설치하거나, 이미 설치된 Docker가 최신 버전인지 확인합니다.

* Docker가 실행 중인지 확인합니다.

* [https://code.visualstudio.com](https://code.visualstudio.com)에서 VSCode를 설치하고 실행합니다.

* [https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers)에서 VSCode의 Dev Containers 확장을 설치합니다.

  (이 확장은 공식 VSCode에서만 동작하며, VsCodium 같은 일부 VSCode 포크에서는 동작하지 않는다는 점에 유의하세요.)

* 제공되는 `.tgz` 파일을 내려받아 이 SF 권을 위한 디렉터리를 만듭니다. 이 디렉터리에는 각 장의 `.v` 파일 외에도, 적절한 Docker 이미지를 어디서 찾을지 VSCode에 알려 주는 지시 사항이 담긴 `.devcontainer` 하위 디렉터리와, 존재하기만 하면 VSRocq 확장을 작동시키는 `_CoqProject` 파일이 들어 있습니다.

* VSCode에서 `File` `>` `Open` `Folder`로 새 디렉터리를 엽니다. 그러면 VSCode가 연결된 Docker 컨테이너에서 프로젝트를 실행할지 물어볼 것입니다. (묻지 않는다면 F1을 눌러 명령 팔레트를 열고 “Dev Containers: Reopen in Container” 명령을 실행하면 됩니다.)

  이 단계는 시간이 좀 걸릴 수 있습니다.

* 왼쪽 목록에서 `Basics.v` 파일을 더블클릭하고(열린 창에 커서가 깜빡여야 합니다. 그렇지 않으면 그 창을 클릭해 선택하면 됩니다) `alt+downarrow`(macOS에서는 `control+option+downarrow`)를 몇 번 눌러 VSRocq이 동작하는지 확인합니다. 커서가 파일을 따라 내려가고 커서 위쪽 영역이 강조 표시되는 것이 보여야 합니다.

  * VSRocq이 동작하지 않고 `vsrocqtop`을 찾을 수 없다는 오류가 나오면, 컨테이너 안에서 새 터미널을 열고(명령 팔레트를 열어 “Terminal: Create New Terminal” 명령을 실행하면 됩니다) `which` `vsrocqtop` 명령을 실행합니다. 그러면 컨테이너 안에 설치된 VSRocq의 경로가 출력될 것입니다. 이 경로를 복사하여 VSRocq 확장 설정(VSCode의 VSRocq 확장 페이지에 있는 톱니바퀴 아이콘으로 들어갈 수 있습니다)의 “VSRocq: Path” 입력란에 붙여 넣은 다음 창을 다시 불러옵니다.

* 그 밖에 어떤 단축키를 쓸 수 있는지 보려면 F1을 누른 뒤 `Coq:`을 입력하거나, VSRocq 웹 페이지 [https://github.com/rocq-prover/vsrocq](https://github.com/rocq-prover/vsrocq)를 방문하세요.

## 다른 설치 방법
%%%
tag := "Preface-lab11"
number := false
%%%

원한다면 Rocq을 사용하는 다른 방법도 여럿 있습니다. 다음이 필요합니다.

* 최신 버전의 Rocq. Rocq 홈페이지([https://rocq-prover.org/install](https://rocq-prover.org/install))에서 받을 수 있습니다. 대부분의 사람에게는, 특히 Windows에서는 "Rocq Platform"이 가장 쉬운 설치 방법입니다.

* Rocq과 상호작용하기 위한 IDE. 몇 가지 선택지가 있습니다.

  * _VsRocq_은 Visual Studio Code용 확장으로, 익숙한 IDE를 통해 간단한 인터페이스를 제공합니다. 이것이 권장하는 기본 선택지입니다.

    VsRocq은 일반적인 IDE로 쓸 수도 있고, Docker(아래 참고)와 결합하여 가볍게 설치해 쓸 수도 있습니다.

  * _Proof General_은 Emacs 기반 IDE입니다. 이미 Emacs에 익숙한 사용자들이 선호하는 편입니다. 따로 설치해야 합니다("Proof General"을 검색해 보세요. 다만 대개는 `M-x` `package-list-packages`를 실행한 다음 목록에서 `proof-general` 패키지를 골라 설치를 뜻하는 `i` 키를 누르고, 이어서 실행을 뜻하는 `x` 키를 누르기만 하면 됩니다).

    ProofGeneral을 효과적으로 쓰기 위해 알아야 할 명령은 몇 개 되지 않습니다. 다음과 같습니다.

    * `C-c` `C-n`: 다음 명령을 Rocq에 보냅니다.

    * `C-c` `C-u`: 가장 최근에 실행한 명령을 되돌립니다(철회합니다).

    * `C-c` `C-RET`: 현재 커서 위치까지의 모든 내용을 Rocq에 보내 처리하게 합니다.

    * `C-c` `C-.`: Rocq이 처리한 마지막 명령의 끝으로 커서를 옮깁니다.

    * `C-c` `.`: "electric terminator mode"를 켜고 끕니다. 이 모드가 켜져 있으면 마침표만 입력해도 현재 명령이 Rocq에 전송됩니다(보통은 마침표를 입력한 뒤 `C-c` `C-n`을 입력해야 합니다).

    Emacs 안에서 Rocq을 쓰는 모험심 강한 사용자라면 `company-coq`, `control-lock` 같은 확장을 살펴보는 것도 좋습니다.

  * _RocqIDE_는 더 단순한 독립형 IDE입니다. Rocq Platform과 함께 배포되므로 Rocq을 설치하고 나면 쓸 수 있을 것입니다. 소스에서 직접 컴파일할 수도 있지만, 일부 플랫폼에서는 GUI 라이브러리 등을 위한 추가 패키지를 설치해야 할 수도 있습니다.

    RocqIDE를 좋아하는 사용자라면 "asynchronous" 모드와 "error resilience" 모드를 끈 채로 실행하는 것을 고려해 보세요.

    ```coq
    coqide -async-proofs off \
           -async-proofs-command-error-resilience off Foo.v &
    ```

## 연습문제
%%%
tag := "Preface-lab12"
number := false
%%%

각 장에는 연습문제가 많이 들어 있습니다. 연습문제마다 "별점"이 표시되어 있으며, 그 뜻은 다음과 같습니다.

* 별 1개: 본문의 요점을 강조하는 쉬운 연습문제로, 대부분의 독자에게는 1~2분이면 충분할 것입니다. 이런 문제를 만날 때마다 바로 풀어 보는 습관을 들이세요.

* 별 2개: 간단한 연습문제(5분이나 10분).

* 별 3개: 생각이 조금 필요한 연습문제(10분에서 30분).

* 별 4개와 5개: 더 어려운 연습문제(30분 이상).

SF를 수업에서 사용하는 분들은 자동 채점기가 더 어려운 연습문제에 추가 점수를 준다는 점에 유의하세요.

```coq
1 star  = 1 point
2 stars = 2 points
3 stars = 3 points
4 stars = 6 points
5 stars = 10 points
```

일부 연습문제에는 "고급"이, 일부에는 "선택"이 표시되어 있습니다. 선택도 고급도 아닌 연습문제만 풀어도 핵심 내용은 충분히 익힐 수 있습니다. 선택 연습문제는 핵심 개념을 조금 더 연습할 기회를 주고, 일부 독자가 흥미를 느낄 만한 부차적인 주제를 소개합니다. 고급 연습문제는 추가적인 도전과 내용에 대한 더 깊은 탐구를 원하는 독자를 위한 것입니다.

*_연습문제의 해답을 공개된 곳에 올리지 말아 주세요_.* Software Foundations는 독학용으로도, 대학 강의용으로도 널리 쓰입니다. 해답을 쉽게 구할 수 있으면, 보통 채점되는 숙제가 있는 강의에서 이 책의 쓸모가 크게 줄어듭니다. 특히 검색 엔진으로 찾을 수 있는 곳에는 어디에도 연습문제의 해답을 올리지 말아 주시기를 부탁드립니다.

## Rocq 파일 내려받기
%%%
tag := "Preface-lab13"
number := false
%%%

이 책의 "배포 버전" 전체 소스(Rocq 스크립트와 HTML 파일 모음)를 담은 tar 파일은 [https://softwarefoundations.cis.upenn.edu](https://softwarefoundations.cis.upenn.edu)에서 받을 수 있습니다.

수업의 일부로 이 책을 사용하고 있다면 교수님이 자체적으로 수정한 버전의 파일을 제공할 수도 있습니다. 그 경우에는 학기 중에 이루어지는 자체 업데이트를 모두 받을 수 있도록 공개 배포 버전 대신 그 버전을 사용해야 합니다.

## 장 간의 의존 관계
%%%
tag := "Preface-lab14"
number := false
%%%

장 사이의 의존 관계를 나타낸 도표와 내용을 따라가는 몇 가지 추천 경로는 {ref "Roadmap"}[`deps.html`] 파일에서 볼 수 있습니다.

## 권장 인용 형식
%%%
tag := "Preface-lab15"
number := false
%%%

여러분의 글에서 이 권을 인용하고 싶다면 다음과 같이 해 주세요.

```
@book            {Pierce:SF1,
author       =   {Benjamin C. Pierce and
                  Arthur Azevedo de Amorim and
                  Chris Casinghino and
                  Marco Gaboardi and
                  Michael Greenberg and
                  Cătălin Hriţcu and
                  Vilhelm Sjöberg and
                  Brent Yorgey},
editor       =   {Benjamin C. Pierce},
title        =   "Logical Foundations",
series       =   "Software Foundations",
volume       =   "1",
year         =   "2026",
publisher    =   "Electronic textbook",
note         =   {Version 7.1, \URL{http://softwarefoundations.cis.upenn.edu}}
}
```

# 자료
%%%
tag := "Preface-lab16"
file := "Resources"
number := false
%%%

## 예시 시험 문제
%%%
tag := "Preface-lab17"
number := false
%%%

University of Pennsylvania에서 여러 차례 개설된 CIS5000("Software Foundations") 강의의 시험 문제를 방대하게 모은 자료를 [https://www.seas.upenn.edu/~cis5000/current/exams/index.html](https://www.seas.upenn.edu/~cis5000/current/exams/index.html)에서 볼 수 있습니다. 그동안 표기법이 조금씩 바뀌어 왔지만, 문제 대부분은 지금의 교재에도 여전히 들어맞습니다.

## 강의 동영상
%%%
tag := "Preface-lab18"
number := false
%%%

_Logical Foundations_를 바탕으로 한 두 차례의 여름 집중 강좌(DeepSpec 여름 학교 시리즈의 일부) 강의 동영상은 [https://deepspec.org/event/dsss17](https://deepspec.org/event/dsss17)과 [https://deepspec.org/event/dsss18/](https://deepspec.org/event/dsss18/)에서 볼 수 있습니다. 2017년 강의는 초반에는 영상 품질이 좋지 않지만 뒤로 갈수록 나아집니다.

# 강의자와 기여자를 위한 안내
%%%
tag := "Preface-lab19"
file := "Note-for-Instructors-and-Contributors"
number := false
%%%

이 자료를 여러분의 강의에 사용할 계획이거나, Software Foundations로 독학하다가 추가하거나 개선하는 데 도움을 주고 싶은 부분을 발견했다면, 여러분의 기여를 환영합니다! 비공개 SF git 저장소에 참여하시기를 진심으로 권합니다.

법적인 문제를 단순하게 유지하고, 혹시라도 라이선스 조건 변경이나 재라이선스 등이 필요해질 경우에 책임 소재를 한곳으로 모아 두기 위해, 모든 기여자(즉, 개발자 저장소에 접근할 수 있는 모든 사람)께 기여분의 저작권을 다음과 같이 해당 "공식 저자(author of record)"에게 양도해 주시기를 요청합니다.

* 본인은 Software Foundations 프로젝트에 대한 본인의 과거 및 향후 기여분의 저작권을 각 권 또는 구성 요소의 공식 저자에게 양도하며, 이 기여분은 Software Foundations의 나머지 부분과 같은 조건으로 라이선스됩니다. 본인은 현재 공식 저자가 다음과 같음을 이해합니다. 2016년까지 "Software Foundations"로 알려졌고 2016년부터 각각 "Logical Foundations"와 "Programming Foundations"로 알려진 1권과 2권, 그리고 4권 "QuickChick: Property-Based Testing in Rocq"의 공식 저자는 Benjamin C. Pierce입니다. 3권 "Verified Functional Algorithms"와 5권 "Verifiable C"의 공식 저자는 Andrew W. Appel입니다. 6권 "Separation Logic Foundations"의 공식 저자는 Arthur Chargueraud입니다. 7권 "Security Foundations"의 공식 저자는 Catalin Hritcu입니다. 특정 권에 속하지 않는 구성 요소(예를 들어 조판 도구, 채점 도구, 그 밖의 소프트웨어 기반 구조)의 공식 저자는 Benjamin C. Pierce입니다.

시작하려면 Benjamin Pierce에게 이메일을 보내 주세요. 자기소개와 이 자료를 어떻게 사용할 계획인지를 적고, (A) 위의 저작권 양도 문구와 (B) 여러분의 github 사용자 이름을 함께 보내 주시면 됩니다.

git 저장소와 개발자 메일링 리스트에 접근할 수 있도록 설정해 드리겠습니다. 저장소에는 더 자세한 안내가 담긴 `INSTRUCTORS` 파일과 `CONTRIBUTING` 파일이 있습니다.

# 번역
%%%
tag := "Preface-lab20"
file := "Translations"
number := false
%%%

자원봉사 번역자들의 노력 덕분에 _Software Foundations_를 [http://proofcafe.org/sf](http://proofcafe.org/sf)에서 일본어로 읽을 수 있습니다. 중국어 번역도 진행 중이며, [https://rocq-zh.github.io/SF-zh/](https://rocq-zh.github.io/SF-zh/)에서 미리 볼 수 있습니다.

# 감사의 글
%%%
tag := "Preface-lab21"
file := "Thanks"
number := false
%%%

_Software Foundations_ 시리즈의 개발은 부분적으로 미국 국립과학재단(National Science Foundation)의 NSF Expeditions 연구비 1521523, _The Science of Deep Specification_의 지원을 받았습니다.

```coq
(* 2026-08-24 10:03 *)
```

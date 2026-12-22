# Software Foundations 한국어판 (AI 번역)

**한국어** | [English](README.en.md)

[Software Foundations](https://softwarefoundations.cis.upenn.edu/) 시리즈를 한국어로 옮긴
**비공식 번역본**입니다. 두 판이 있습니다.

- **Coq(Rocq) 판**: Rocq(옛 Coq)로 쓴 원래의 Software Foundations 전 7권
- **Lean 판**: Lean으로 다시 쓴 [Software Foundations in Lean](https://github.com/plclub/sf-in-lean)
  세 권(논리적 기초, 호어 논리, 타입 시스템)

> [!WARNING]
> 이 번역본의 초안은 **AI(Anthropic의 Claude)가 한 기계 번역**입니다.
> 저장소 관리자가 직접 읽어 가며 문제가 되는 부분을 고쳐 나가고 있지만,
> 아직 오역이나 어색한 문장이 남아 있을 수 있습니다. 의심스러운 곳은 원문과
> 대조해 주세요. 원저자들이 검토하거나 승인한 번역이 아닙니다.

## 내려받기

EPUB과 PDF 파일은 저장소에 넣지 않고, 릴리스를 낼 때 [Releases](../../releases/latest)에
올립니다. 두 판을 판마다 한 권의 합본으로 묶어 [verso-press](https://github.com/2chanhaeng/verso-press)로
만든 DRM 없는 EPUB 3 전자책과, 밝은 배색과 어두운 배색의 PDF입니다([릴리스](#릴리스) 참고).

| 파일 | 내용 |
|---|---|
| `software-foundations-ko-coq.epub` | Coq(Rocq) 판 전 7권 합본, EPUB |
| `software-foundations-ko-coq.pdf` | Coq(Rocq) 판 전 7권 합본, 밝은 배색 PDF |
| `software-foundations-ko-coq-dark.pdf` | Coq(Rocq) 판 전 7권 합본, 어두운 배색 PDF |
| `software-foundations-ko-lean.epub` | Lean 판 3권 합본, EPUB |
| `software-foundations-ko-lean.pdf` | Lean 판 3권 합본, 밝은 배색 PDF |
| `software-foundations-ko-lean-dark.pdf` | Lean 판 3권 합본, 어두운 배색 PDF |

권별 파일과 웹 사이트는 배포하지 않습니다. 웹 사이트는
[verso-press로 만들기](#verso-press로-만들기)의 명령으로 직접 만들 수 있습니다. 릴리스
워크플로를 verso-press로 바꾸기 전의 릴리스가 있다면, 거기에는
[기존 EPUB 파이프라인](#기존-epub-파이프라인-coq-판)으로 만든 Coq 판 EPUB(권별 7개와 합본
1개)만 들어 있습니다.

## 오역·어색한 문장 제보

번역에서 이상한 곳을 발견하면 [이슈](../../issues/new/choose)로 편하게 남겨주세요. "번역 문제 제보" 양식을 쓰면 편합니다. 

- 뜻이 틀린 번역(오역)
- 뜻은 맞지만 한국어로 부자연스럽거나 읽기 힘든 문장
- 같은 용어가 장마다 다르게 옮겨진 곳([용어 사전](glossary.md) 기준)
- 빠진 문장, 깨진 서식, 잘못된 링크

찾아갈 수 있도록 **위치**(Coq 판인지 Lean 판인지, 권, 장, 절 제목)와 **문제가 된 문장**을
그대로 적어 주세요. 제안하는 번역이 있으면 함께 적어 주시면 더 좋습니다. 제보된
내용은 관리자가 확인해 번역에 반영합니다.

## 원문

### Coq(Rocq) 판

- 출처: <https://softwarefoundations.cis.upenn.edu/>
- 번역한 판: 아래 표의 판(2026-08-24 빌드)
- 라이선스: MIT. 원문 라이선스 전문은 각 권의 "판권 및 라이선스" 쪽에 있습니다.

| 권 | 원제 | 저자 | 판 |
|---|---|---|---|
| 1 | Logical Foundations | Benjamin C. Pierce 외 | 7.1 |
| 2 | Programming Language Foundations | Benjamin C. Pierce 외 | 7.1 |
| 3 | Verified Functional Algorithms | Andrew W. Appel | 2.1 |
| 4 | QuickChick: Property-Based Testing in Rocq | Leonidas Lampropoulos, Benjamin C. Pierce | 2.1 |
| 5 | Verifiable C | Andrew W. Appel, Lennart Beringer, Qinxiang Cao | 2.1 |
| 6 | Separation Logic Foundations | Arthur Charguéraud | 3.1 |
| 7 | Security Foundations | Cătălin Hriţcu, Yonghyun Kim | 1.2 |

### Lean 판

- 출처: <https://github.com/plclub/sf-in-lean>
- 번역한 판: 0.1.0, 커밋 `a911f31`(2026-12-14). 커밋 전체는 `books/lean/UPSTREAM`에 있습니다.
- 라이선스: Apache License 2.0. 전문과 원문의 NOTICE는 `books/lean/LICENSE`, `books/lean/NOTICE`에
  있습니다.

| 권 | 원제 | 저자 |
|---|---|---|
| 1 | Logical Foundations | Mike Hicks, Benjamin C. Pierce 외 |
| 2 | Hoare Logic | Mike Hicks, Benjamin C. Pierce 외 |
| 3 | Type Systems | Mike Hicks, Benjamin C. Pierce 외 |

### 번역에 관해 알아 둘 점

- 코드, 식별자, 택틱 이름은 번역하지 않았습니다. Lean 판의 Lean 코드는 원문과 한 글자도
  다르지 않고, 코드 안의 주석만 옮겼습니다.
- 연습문제 해답은 들어 있지 않습니다. 원문처럼 Coq 판은 `(* 여기를 채우세요 *)`, Lean 판은
  `sorry`나 `--  여기를 채우세요`로 비어 있습니다. 원저자들은 해답을 공개된 곳에 올리지 말아 달라고
  요청하고 있으니, 이슈나 PR에도 해답을 적지 말아 주세요.
- Lean 판은 원문의 네 변형 가운데 학생용(student) 변형만 만듭니다. 강의용 요약, 강사용
  메모, 해답처럼 이 변형에 나오지 않는 부분은 번역하지 않고 영어 그대로 두었습니다.
- Releases의 EPUB과 PDF는 원문 웹 페이지와 다르게 만든 부분이 있습니다. Coq 판은 접혀
  있던 증명을 펼쳐 두었고 색인 페이지를 넣지 않았습니다. Lean 판은 퀴즈의 해답과 접는
  블록을 펼쳐 보여 주며, EPUB에는 Lean 코드에 마우스를 올리거나 눌러야 보이던 정보(타입,
  증명 상태 등)가 들어가지 않습니다.
- 표지와 장 의존 관계 그림(로드맵)은 글자까지 한국어로 옮겨 SVG로 새로 그렸습니다. Coq 판
  표지는 원문 사이트의 배경 사진만 비트맵으로 남겼고, Lean 판 표지는 비트맵이 없는 벡터
  그림입니다.

## 라이선스

- Coq 판 번역과 이 저장소의 소스 코드는 원문 라이선스를 존중해 원문과 같은 MIT 라이선스로
  배포됩니다. 전문은 [LICENSE](LICENSE)에 있습니다.
- Lean 판(`books/lean/`)은 원문과 같은 Apache License 2.0으로 배포됩니다. 원문의 파일을 고친
  것이며, 전문과 원문의 NOTICE는 [books/lean/LICENSE](books/lean/LICENSE)와
  [books/lean/NOTICE](books/lean/NOTICE)에 있습니다. 자세한 내용은
  [books/lean/README.md](books/lean/README.md)를 보세요.

## 저장소 구성

| 경로 | 내용 |
|---|---|
| `books/coq/` | Coq 판 7권의 [Verso](https://github.com/leanprover/verso) 원고. 권마다 Lake 프로젝트 하나. 지금은 `tools/sf_verso.py`가 `work/`에서 만듦 ([books/coq/README.md](books/coq/README.md)) |
| `books/coq/cover.svg`, `books/coq/<권>/cover.svg` | 한국어로 다시 그린 Coq 판 표지(합본과 권별). 손으로 관리하며 그림 속 글자도 이 파일에서 고침 |
| `books/lean/` | Lean 판 3권(`lf`, `hl`, `ts`)의 Verso 원고와 세 권이 함께 쓰는 패키지 `_sfl`, Lean 판 표지 `cover.svg` ([books/lean/README.md](books/lean/README.md)) |
| `sfverso/` | Coq 판 권들이 함께 쓰는 Lean 패키지(`coq` 코드 블록, 앵커, SVG 그림)와 verso-press 내보내기 단계의 사본 |
| `verso-press.toml` | [verso-press](https://github.com/2chanhaeng/verso-press) 설정: 두 합본 `software-foundations-ko-coq`(Coq 판), `software-foundations-ko-lean`(Lean 판) |
| `glossary.md` | 용어 사전. 장마다 번역자가 달라도 번역어가 일치하도록 정한 기준 |
| `glossary-collected.md` | 번역하면서 새로 정한 용어들. 장마다 갈린 번역어도 여기 모아 두었습니다 |
| `translation-guide.md` | Coq 판 번역 지침: 파일 형식, 자리표시자 규칙, 문체 |
| `translation-guide-lean.md` | Lean 판 번역 지침: 무엇을 옮기고 무엇을 그대로 두는가 |
| `work/<권>/<장>/ko/*.xml` | **Coq 판 번역문.** Coq 판 번역을 고칠 때는 이 파일을 수정합니다 |
| `work/<권>/<장>/src/*.xml` | 같은 번호의 원문 세그먼트 (`ko/`와 짝을 이룸) |
| `work/<권>/<장>/{skeleton.xml,segments.json}` | 원문에서 뽑아낸 장의 뼈대와 세그먼트 정보 |
| `images/<권>/roadmap.svg` | 한국어로 다시 그린 로드맵(1, 2, 3, 6, 7권). 그림 속 글자도 이 파일에서 고칩니다 |
| `tools/` | Python 도구: 기존 EPUB 파이프라인(릴리스에는 쓰지 않음), Coq 판 Verso 변환기(`sf_verso.py`), Lean 판 검사기(`sf_lean_check.py`) |
| `.github/workflows/release.yml` | 태그를 올리면 verso-press로 두 판의 합본 EPUB과 PDF를 만들어 Release에 올리는 워크플로 ([릴리스](#릴리스)) |
| `.github/release-notes.md` | 릴리스 노트의 틀. verso-press가 파일 목록과 커밋을 채워 넣음 |

## 빌드

모든 명령은 저장소 루트에서 실행합니다.

### verso-press로 만들기

두 판의 Verso 원고로 웹 사이트와, 판마다 하나씩 합본 EPUB과 PDF를 만듭니다. Lean 도구(elan,
lake)와, 저장소 옆(`../verso-press`)에서 한 번 빌드해 둔 verso-press가 필요합니다. Coq 판의 Coq
코드에 색을 칠하려면 Pygments의 `pygmentize` 2.21.0이, PDF를 인쇄하려면 Chromium 계열
브라우저가 필요합니다. 처음 빌드와 각 판의 자세한 내용은
[books/coq/README.md](books/coq/README.md#빌드)와
[books/lean/README.md](books/lean/README.md#빌드)에 있습니다.

```sh
(cd sfverso && lake build)                # Coq 판이 함께 쓰는 패키지
(cd books/lean/lf && lake build)          # Lean 판: lf, hl, ts 순서로 하나씩
(cd books/lean/hl && lake build)
(cd books/lean/ts && lake build)

VP=../verso-press/.lake/build/bin/verso-press
$VP build    # 열 권을 차례로 lake exe <권> --depth 2 --with-html-single
$VP site     # _site/ (Coq 판 lf/, plf/, …, Lean 판 lean-lf/, lean-hl/, lean-ts/)
$VP epub     # _dist/software-foundations-ko-coq.epub, _dist/software-foundations-ko-lean.epub
$VP pdf      # _dist/software-foundations-ko-coq.pdf, …-dark.pdf, Lean 판도 같은 꼴
$VP all      # site + epub + pdf
```

`--volume software-foundations-ko-coq`나 `--volume software-foundations-ko-lean`을 붙이면 그 판만
다룹니다. `$VP info`는 두 합본과 그 책, 표지를 보여 줍니다.

Lean 판 번역을 원문과 대조하려면(원문 저장소가 `../sf-in-lean`에 있을 때):

```sh
uv run tools/sf_lean_check.py --all
```

### 릴리스

`v1.0.0`처럼 `v`로 시작하는 태그를 푸시하면 GitHub Actions(`.github/workflows/release.yml`)가
테스트를 돌린 뒤 verso-press로 열 권을 Lean으로 빌드하고, 두 합본의 EPUB과 PDF 여섯 파일을
만들어 그 태그의 Release에 올립니다. Release가 없으면 만들고, 있으면 같은 이름의 파일을 바꿔
올립니다. 릴리스 노트는 `.github/release-notes.md`를 틀로 삼아 verso-press가 파일 목록과 커밋을
채워 씁니다. Actions 탭에서 워크플로를 직접 실행하면 릴리스 없이 빌드만 하고 여섯 파일을
아티팩트(`books`)로 남깁니다. 웹 사이트는 만들지도 배포하지도 않습니다.

- verso-press는 그 GitHub Action(`2chanhaeng/verso-press@v1`)으로 가져옵니다. Action이
  verso-press를 빌드해 캐시에 두고, elan, Coq 코드에 색을 칠할 Pygments, PDF를 인쇄할 러너의
  Google Chrome을 준비합니다. 한국어 PDF를 위해 `fonts-noto-cjk`도 설치합니다.
- EPUB은 W3C EPUBCheck로도 검사하지만, 그 결과가 릴리스를 막지는 않습니다.
- 두 판의 Lean 빌드(`.lake`)는 판마다 따로 캐시에 둡니다. 태그로 돈 워크플로는 기본 브랜치의
  캐시는 이어받지만 다른 태그의 캐시는 이어받지 못하므로, 태그를 올리기 전에 `main`에서 직접 한 번
  실행해 두면 릴리스 빌드가 Verso부터 다시 빌드하지 않습니다.

### 기존 EPUB 파이프라인 (Coq 판)

예전에 Releases의 EPUB을 만들던 Python 파이프라인입니다. 지금 릴리스 워크플로는 이 파이프라인
대신 verso-press를 씁니다([릴리스](#릴리스)). [uv](https://docs.astral.sh/uv/)가
필요합니다. 의존성(lxml 등)은 각 스크립트 머리의 인라인 메타데이터로 자동 설치됩니다. 원문은
저장소에 넣지 않고 원문 사이트에서 내려받으며, 번역한 판과 같은 파일인지 해시로 확인합니다.

```sh
uv run tools/sf_fetch.py            # 원문 사이트에서 권별 원본을 받아 original/에 풀기
uv run tools/sf_cover.py            # 표지 SVG를 옆의 cover.jpg로 렌더링 (Inkscape 필요)
uv run tools/sf_build_chapter.py    # 번역 검증 + 장별 EPUB 118개 → build/chapters/
uv run tools/sf_merge.py            # 권별 7개 + 합본 1개 → dist/
uv run tools/sf_check.py            # EPUB 구조 검사
```

`sf_merge.py`는 `books/coq/cover.svg`와 `books/coq/<권>/cover.svg` 옆의 `cover.jpg`를 전자책
서재의 썸네일로 넣습니다. 이 JPEG 파일은 저장소에 들어 있지 않으므로 `sf_cover.py`로 먼저
만들어 둡니다.

번역 한 곳을 고쳤다면 `work/<권>/<장>/ko/NNN.xml`의 해당 `<seg>`를 수정한
뒤 그 장만 다시 빌드하고 병합하면 됩니다.

```sh
uv run tools/sf_build_chapter.py lf Basics
uv run tools/sf_merge.py lf all     # 1권과 합본만 다시 만들기
uv run tools/sf_verso.py lf         # verso-press용 Coq 판 원고 books/coq/lf/ 도 다시 만들기
```

그 밖의 명령:

```sh
uv run tools/sf_status.py --pending        # 아직 EPUB이 없는 장
uv run tools/sf_extract.py lf Basics       # 원문에서 세그먼트 다시 추출 (ko/는 그대로 둠)
uv run --with lxml --with pytest pytest tools/tests
```

#### 동작 방식

1. **추출** (`sf_extract.py`): coqdoc이 만든 HTML에서 번역할 글(산문,
   제목, 코드 주석)만 세그먼트로 뽑고, 나머지는 표시가 박힌
   뼈대(`skeleton.xml`)로 남깁니다. 인라인 코드는 `<c1>…</c1>` 같은
   자리표시자로 바꿔 번역 중에 망가지지 않게 합니다.
2. **번역**: 장마다 번역자(AI 서브에이전트) 하나가 `glossary.md`와
   `translation-guide.md`에 따라 `src/NNN.xml`을 `ko/NNN.xml`로 옮겼습니다.
   "연습문제: 별 2개, 표준" 같은 머리말과 `(* FILL IN HERE *)` 같은 고정
   주석은 도구가 기계적으로 번역합니다.
3. **장 빌드** (`sf_build_chapter.py`): 누락, 자리표시자 불일치, 태그 짝을
   검사한 뒤 번역을 뼈대에 끼워 장 하나짜리 EPUB을 만듭니다.
4. **통합** (`sf_merge.py`): 장별 EPUB을 원문 목차 순서대로 기계적으로 이어
   붙입니다. 번역문은 건드리지 않고, 원문 사이트를 가리키던 장 사이
   링크만 책 안 링크로 바꿉니다. 표지, 표제지, 목차, 장 의존 관계 그림,
   판권 쪽을 붙입니다.

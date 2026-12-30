# Software Foundations 한국어판 (AI 번역)

**한국어** | [English](README.en.md)

[Software Foundations](https://softwarefoundations.cis.upenn.edu/) 시리즈를 한국어로 옮긴
**비공식 번역본**입니다. 두 판이 있습니다.

- **Coq(Rocq) 판**: Rocq(옛 Coq)로 쓴 원래의 Software Foundations 전 7권
- **Lean 판**: 원래의 Software Foundations를 Lean으로 옮긴 판으로, 원래 시리즈의 권
  구성과 차례를 따릅니다. 1권 논리적 기초와 2권 프로그래밍 언어 기초의 기본 장은 Lean으로
  다시 쓴 [Software Foundations in Lean](https://github.com/plclub/sf-in-lean)의 장을 번역한
  것이고, 나머지 장(1권과 2권에 더한 장, 3권 검증된 함수형 알고리즘 전체, 4권 속성 기반
  테스팅 전체, 6권 분리 논리 기초 전체, 7권 보안 기초 전체)은 이 한국어판이 원래 시리즈의
  장을 Lean으로 옮겼습니다. Lean으로 옮기지 않은 장(2권의 세 장)과 권(5권)은 그 자리에
  까닭을 알리는 안내 장을 두었습니다([Lean 판의 지금 상태](#lean-판의-지금-상태)).

> [!WARNING]
> 이 번역본의 초안은 **AI(Anthropic의 Claude)가 한 기계 번역**입니다.
> 저장소 관리자가 직접 읽어 가며 문제가 되는 부분을 고쳐 나가고 있지만,
> 아직 오역이나 어색한 문장이 남아 있을 수 있습니다. 의심스러운 곳은 원문과
> 대조해 주세요. 원저자들이 검토하거나 승인한 번역이 아닙니다.

## 내려받기

책 파일은 저장소에 넣지 않고, 릴리스를 낼 때 [Releases](../../releases/latest)에
올립니다. `typst/`의 Typst 원고로 두 판을 판마다 한 권의 합본으로 묶어 만든 DRM 없는 EPUB 3
전자책, PDF, 장마다 HTML 파일 하나인 정적 웹 사이트, GitHub Markdown입니다([릴리스](#릴리스) 참고).

| 파일 | 내용 |
|---|---|
| `software-foundations-ko-coq.epub` | Coq(Rocq) 판 전 7권 합본, EPUB |
| `software-foundations-ko-coq.pdf` | Coq(Rocq) 판 전 7권 합본, PDF |
| `software-foundations-ko-coq-html.zip` | Coq(Rocq) 판 전 7권 합본, 정적 HTML 사이트(`index.html`부터 엶) |
| `software-foundations-ko-coq-markdown.zip` | Coq(Rocq) 판 전 7권 합본, GitHub Markdown |
| `software-foundations-ko-lean.epub` | Lean 판 전 7권 합본(5권은 안내 장뿐), EPUB |
| `software-foundations-ko-lean.pdf` | Lean 판 전 7권 합본, PDF |
| `software-foundations-ko-lean-html.zip` | Lean 판 전 7권 합본, 정적 HTML 사이트 |
| `software-foundations-ko-lean-markdown.zip` | Lean 판 전 7권 합본, GitHub Markdown |

권별 파일은 배포하지 않습니다. 권 하나는 [Typst 원고로 만들기](#typst-원고로-만들기)의
명령으로 직접 만들 수 있습니다. 릴리스를 Typst 원고로 만들기 전의 릴리스에는 예전 Verso
원고(지금은 지움)로 만든 EPUB과 PDF(밝은 배색, 어두운 배색)가 들어 있고, Lean 판은 Software
Foundations in Lean 세 권의 번역뿐입니다. 그보다 앞선 릴리스가 있다면, 거기에는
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
- 번역한 판: 0.1.0, 커밋 `a911f31`(2026-12-14). 커밋 전체는 1권의 라이선스 장
  (`typst/lean/lf/license.typ`)에 있습니다.
- 라이선스: Apache License 2.0. 전문과 원문의 NOTICE는 `typst/lean/LICENSE`, `typst/lean/NOTICE`에
  있습니다(예전 Verso 원고의 같은 파일을 그대로 옮겨 둔 것).

| 권 | 원제 | 저자 |
|---|---|---|
| 1 | Logical Foundations | Mike Hicks, Benjamin C. Pierce 외 |
| 2 | Hoare Logic | Mike Hicks, Benjamin C. Pierce 외 |
| 3 | Type Systems | Mike Hicks, Benjamin C. Pierce 외 |

`typst/lean/`의 Lean 판은 이 세 권의 장을 원래 시리즈의 1권과 2권에 나누어 싣습니다. 예전
Verso 원고의 Lean 판은 이 세 권의 구성 그대로였습니다.

### Lean 판의 지금 상태

`typst/lean/`의 Lean 판은 원래 시리즈의 권 구성과 번호를 따릅니다: 1권 논리적 기초, 2권
프로그래밍 언어 기초, 3권 검증된 함수형 알고리즘, 4권 Plausible: Lean에서의 속성 기반 테스팅,
5권 검증 가능한 C(안내 장뿐), 6권 분리 논리 기초, 7권 보안 기초. 1권과 2권의 기본 장은 Software Foundations in Lean의
세 권(Logical Foundations, Hoare Logic, Type Systems)에서 번역해 원래 시리즈의 권과 차례에 맞춰
실었고, 나머지 장은 이 한국어판이 원래 시리즈(Coq 판)의 장을 Lean으로 옮겼습니다. UsingLean,
Automation, Typeclasses, Slang은 원래 시리즈에 없고 Software Foundations in Lean에만 있는 장으로,
이 판이 원래 시리즈에 더한 장입니다(각 권의 첫머리에 적혀 있음). 4권은 원문이 다루는
Rocq용 도구 QuickChick 대신 Lean의 라이브러리 Plausible을 다루고, QuickChick의 명령줄 도구를
다루는 QuickChickTool 장은 이 판이 Lean으로 만든 같은 일을 하는 도구 `qctool`(`lean/qctool/`)로
옮겼습니다. 6권은 원문이 쓰는 Coq 라이브러리 TLC 대신 코어 Lean과
작은 보조 모듈 `SLF.TLC`를 씁니다. 옮긴 장의 Lean 코드는 Coq 코드를 바탕으로 새로
썼고, 연습문제는 원문처럼 비워 두었습니다. Coq 판과 일부러 다르게 옮긴 곳과 그 까닭은 장마다
`lean/deviations/`에 기록해 두었습니다. 모든 Lean 코드는 Lean 4.37.1로 검사합니다
(`lean/`).

| 권 | Software Foundations in Lean의 번역 | 이 판에서 옮긴 장 |
|---|---|---|
| 1 논리적 기초 | Basics, Induction, UsingLean, Lists, Poly, Tactics, Logic, IndProp, ProofObjects, Automation, Typeclasses, Slang, Imp, Postscript, Preface의 몇몇 절 | Roadmap, Preface, Maps, IndPrinciples, CurryHoward, Rel, ImpParser, ImpCEvalFun, Extraction, Auto, AltAuto, Bib |
| 2 프로그래밍 언어 기초 | Equiv, Hoare, Hoare2, Slang, Smallstep, Types, Stlc, StlcProp, MoreStlc, Sub, References | Roadmap, Preface, HoareAsLogic, Typechecking, Records, RecordSub, Norm, PE, Postscript, Bib |
| 3 검증된 함수형 알고리즘 | — | 원래 시리즈 3권의 모든 장(Roadmap, Preface, Perm … Color) |
| 4 Plausible: Lean에서의 속성 기반 테스팅 | — | 원래 시리즈 4권의 모든 장(Preface, Introduction, Typeclasses, QC, TImp, QuickChickTool, QuickChickInterface, Postscript, Bib) |
| 5 검증 가능한 C | — | 없음(안내 장 하나, 아래 참고) |
| 6 분리 논리 기초 | — | 원래 시리즈 6권의 모든 장(Roadmap, Preface, Basic … Bib, 라이브러리 장 LibSepReference, LibSepFmap, LibSepVar, LibSepSimpl, LibSepMinimal) |
| 7 보안 기초 | — | 원래 시리즈 7권의 모든 장(Roadmap, Preface, Noninterference, StaticIFC, SpecCT, Postscript, Bib) |

원래 시리즈의 장은 모두 Lean 판의 원래 자리에 있습니다. 말없이 빠진 장은 없고, Lean으로
옮기지 않은 장과 권은 그 자리에 이 판이 쓴 안내 장을 두어 원래 장이 무엇이며 왜 옮기지
않았는지, 원래 장을 어디서 읽을 수 있는지 알립니다.

- 2권의 LibTactics, UseTactics, UseAuto(Bib 다음). Rocq의 택틱 라이브러리와 자동화를 다루는
  장으로, Lean 독자에게는 필요 없습니다. 안내 장은 원래 장의 택틱마다 코어 Lean에서 같은 일을
  하는 택틱과 그것을 배우는 1권의 절을 적습니다.
- 5권 Verifiable C 전체. C 프로그램을 Rocq의 VST로 검증하는 권으로, Lean에는 아직 VST에 해당하는
  도구가 없어 옮길 수 없습니다. 5권은 안내 장 하나로 된 권입니다.

어느 장을 어디서 옮겼는지는 각 권의 라이선스 장에도 있습니다.

### 번역에 관해 알아 둘 점

- 코드, 식별자, 택틱 이름은 번역하지 않았습니다. Lean 판에서 원문에서 온 Lean 코드는 코드
  안의 주석만 옮겼고, `typst/lean/`에서는 Lean 4.37.1에 맞게 고친 곳이 있습니다(고친 곳은
  `lean/records/`에 기록). 예전 Verso 원고의 Lean 판 코드는 원문(Lean 4.34.0)과 한 글자도
  다르지 않았습니다.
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
- Lean 판의 Typst 원고(`typst/lean/`)와 `lean/`에서 Software Foundations in Lean에서 온
  코드는 원문과 같은 Apache License 2.0으로 배포됩니다. 전문과 원문의 NOTICE는
  [typst/lean/LICENSE](typst/lean/LICENSE)와 [typst/lean/NOTICE](typst/lean/NOTICE)에
  있습니다. 다만 이 판에서 원래 시리즈의 장을 Lean으로 옮긴 장(각 권의
  라이선스 장에 목록이 있음)과 이 판이 쓴 안내 장, 3권(`typst/lean/vfa/`), 4권(`typst/lean/qc/`),
  5권(`typst/lean/vc/`), 6권(`typst/lean/slf/`), 7권(`typst/lean/secf/`) 전체, 4권의 명령줄 도구
  `qctool`(`lean/qctool/`), 그리고 6권의 Lean 코드가 쓰는 보조 모듈 `SLF.TLC`(`lean/support/SLF/`)는
  원래 시리즈와 같은 MIT 라이선스입니다. 4권의 Lean 코드가 가져다 쓰는 라이브러리
  Plausible은 이 저장소의 일부가 아니며 Apache License 2.0으로 배포됩니다. 정확한 범위는
  [LICENSE](LICENSE)에 있습니다.
- 예전 Verso 원고의 Lean 판(지금은 Git 기록에만 있음)도 원문과 같은 Apache License 2.0이었습니다.

## 저장소 구성

| 경로 | 내용 |
|---|---|
| `typst/` | **고쳐 나가는 원고.** 두 판(`typst/coq/` 7권, `typst/lean/` 7권: 5권은 안내 장뿐)의 Typst 원고와 원고가 쓰는 라이브러리 `typst/lib/`. 두 판이 같은 문장으로 쓰는 장의 본문은 `typst/common/`에 한 번만 씀. 책을 만드는 데 필요한 것(그림, 표지 `typst/coq/cover.svg`와 `typst/lean/cover.svg`)이 모두 이 안에 있음 ([typst/README.md](typst/README.md)) |
| `typst-press/`, `typst-press.toml` | Typst가 내보낸 HTML로 EPUB과 Markdown을 만드는 도구(Rust)와 그 설정 ([typst-press/README.md](typst-press/README.md)) |
| `lean/` | Lean 판의 코드를 원고에서 꺼내 Lean 4.37.1로 검사하는 하네스, 원래 시리즈의 장을 새로 옮길 때 쓰는 작업 공간(`lean/staging/`, 지금은 비어 있음), 옮긴 장마다 Coq 판과 다르게 옮긴 곳과 그 까닭의 기록(`lean/deviations/`) ([lean/PORTING.md](lean/PORTING.md)) |
| `lean/qctool/` | 4권 QuickChickTool 장이 다루는 명령줄 도구 `qctool`: QuickChick의 명령줄 도구를 본떠 이 판이 Lean으로 만든 변이 테스팅 도구(Lake 프로젝트, MIT)와 그 예제 `examples/stack-compiler` ([lean/qctool/README.md](lean/qctool/README.md)) |
| `glossary.md` | 용어 사전. 장마다 번역자가 달라도 번역어가 일치하도록 정한 기준 |
| `glossary-collected.md` | 번역하면서 새로 정한 용어들. 장마다 갈린 번역어도 여기 모아 두었습니다 |
| `translation-guide.md` | Coq 판 번역 지침: 파일 형식, 자리표시자 규칙, 문체 |
| `translation-guide-lean.md` | Lean 판 번역 지침: 무엇을 옮기고 무엇을 그대로 두는가 |
| `work/<권>/<장>/ko/*.xml` | **Coq 판 번역문.** Coq 판 번역을 고칠 때는 이 파일을 수정합니다 |
| `work/<권>/<장>/src/*.xml` | 같은 번호의 원문 세그먼트 (`ko/`와 짝을 이룸) |
| `work/<권>/<장>/{skeleton.xml,segments.json}` | 원문에서 뽑아낸 장의 뼈대와 세그먼트 정보 |
| `images/<권>/roadmap.svg` | 한국어로 다시 그린 로드맵(1, 2, 3, 6, 7권). 그림 속 글자도 이 파일에서 고칩니다 |
| `tools/` | Python 도구: Typst 원고 빌드(`sf_typst_build.py`), 릴리스 파일 모으기(`sf_release.py`), 기존 EPUB 파이프라인(릴리스에는 쓰지 않음), Verso에서 Typst 원고를 만들던 변환기(`sf_typst.py`, Verso 원고가 없어 지금은 쓰지 못함) |
| `.github/workflows/release.yml` | 태그를 올리면 Typst 원고로 두 판의 합본 EPUB, PDF, HTML 사이트, Markdown을 만들어 Release에 올리는 워크플로. `.github/actions/setup-typst/`는 그 워크플로가 Typst를 설치하는 단계 ([릴리스](#릴리스)) |
| `.github/release-notes.md` | 릴리스 노트의 틀. `tools/sf_release.py`가 파일 목록과 커밋을 채워 넣음 |

예전 Verso 판(원고 `verso/`: Coq 판 7권, Lean 판 3권과 그 표지)과 그 판만 쓰던 도구(`sfverso/`,
`verso-press.toml`, `tools/sf_verso.py`, `tools/sf_lean_check.py` 등)는 지웠습니다. Git 기록의
커밋 `88771b8`에 남아 있습니다(원고는 `books/`).

## 빌드

모든 명령은 저장소 루트에서 실행합니다.

### Typst 원고로 만들기

`typst/`의 원고로 PDF, HTML(파일 하나), bundle(장마다 HTML 파일 하나)을 만듭니다.
[Typst](https://typst.app/) 0.15.1과 [uv](https://docs.astral.sh/uv/)가 필요합니다. 이 길(원고,
`typst-press.toml`, `lean/`의 하네스, 테스트, 릴리스 워크플로)은 `typst/`와 `lean/` 밖의 원고나
그림을 읽지 않습니다.

```sh
uv run tools/sf_typst_build.py                          # 두 판의 합본, PDF와 HTML: _typst/coq/, _typst/lean/
uv run tools/sf_typst_build.py coq/lf lean/vfa --format pdf   # 권 하나씩, 형식을 골라서
```

결과는 `_typst/<대상>/book.pdf`, `book.html`, `bundle/`과 `site/`(`--format bundle`일 때: Typst가 쓴
bundle과, currentColor로 그린 그림을 페이지 안에 넣은 HTML 사이트)입니다. 대상은 판(`coq`,
`lean`), 그 판의 권(`coq/plf`, `lean/plf` …), 견본(`sample/coq`)입니다.

PDF의 글꼴은 빌드하는 기기에 설치된 글꼴에서 고르고(`--show-fonts`로 확인), HTML은 읽는 기기의
글꼴을 씁니다. 글꼴을 정하려면 `typst-press.toml`이나, 그보다 앞서고 기기마다 따로 두는
`typst-press.local.toml`(커밋하지 않음)의 `[fonts]`에 `text`(본문, 제목, 차례)와 `code`(코드)를
CSS `font-family` 값으로 씁니다. PDF, HTML, EPUB이 모두 따릅니다. 자세한 것은
[typst/README.md](typst/README.md#글꼴)의 "글꼴".

```toml
[fonts]
text = '"Noto Serif KR", serif'
code = '"D2Coding", monospace'
```

EPUB과 GitHub Markdown은 bundle로 typst-press가 만듭니다(Rust와 cargo가 필요).

```sh
uv run tools/sf_typst_build.py coq lean --format bundle
cargo run --release --manifest-path typst-press/Cargo.toml   # typst-press.toml의 두 책
```

결과는 `_typst/dist/software-foundations-ko-coq.epub`, `…-lean.epub`과
`_typst/markdown/coq/`, `_typst/markdown/lean/`입니다.

Lean 판의 Lean 코드는 원고에서 꺼내 검사합니다(elan과 lake가 필요).

```sh
python3 lean/tools/sfl.py check LF.Maps  # 장 하나를 Lean 4.37.1로 검사
python3 lean/tools/sfl.py check --all     # 원고의 모든 장과 lean/staging/의 장
```

장을 새로 옮기거나 옮긴 장을 원고에 넣는 법은 [lean/PORTING.md](lean/PORTING.md)에 있습니다.

### 릴리스

`v1.0.0`처럼 `v`로 시작하는 태그를 푸시하면 GitHub Actions(`.github/workflows/release.yml`)가
`typst/`의 원고로 두 합본의 EPUB, PDF, HTML 사이트 zip, Markdown zip 여덟 파일을 만들어 그 태그의
Release에 올립니다. Release가 없으면 만들고, 있으면 같은 이름의 파일을 바꿔 올립니다. 릴리스
노트는 `.github/release-notes.md`를 틀로 삼아 `tools/sf_release.py`가 파일 목록과 커밋을 채워
씁니다. Actions 탭에서 워크플로를 직접 실행하면 릴리스 없이 빌드만 하고 여덟 파일과 릴리스 노트를
아티팩트(`books`)로 남깁니다.

워크플로의 일은 넷입니다. 릴리스는 앞의 셋이 모두 통과해야 올라갑니다.

| 일 | 러너 | 하는 일 |
|---|---|---|
| `test` | Ubuntu 24.04 | `uv run --with lxml --with pytest pytest tools/tests -q`, `cargo test --manifest-path typst-press/Cargo.toml` |
| `lean` | Ubuntu 24.04 | `python3 lean/tools/sfl.py build LF PLF VFA QC SLF SECF`, `sfl.py check --all`(오류와 경고가 모두 0이어야 함), `lean/qctool`의 `lake test` |
| `books` | Ubuntu 24.04 | 아래 명령으로 여덟 파일을 만들고 EPUBCheck로 검사 |
| `release` | Ubuntu 24.04 | 태그일 때만, `books`의 파일을 Release에 올림 |

`books`가 차례로 실행하는 명령은 다음과 같습니다. 같은 명령으로 손으로도 만들 수 있습니다.

```sh
uv run tools/sf_typst_build.py coq lean --format pdf,bundle --fonts auto
cargo run --release --locked --manifest-path typst-press/Cargo.toml -- --strict
uv run tools/sf_release.py --repo-url https://github.com/2chanhaeng/software-foundation-ko --commit "$(git rev-parse HEAD)"
```

결과는 `_typst/release/`의 여덟 파일과 `notes.md`입니다. 워크플로는 `SOURCE_DATE_EPOCH`를 커밋
시각으로 두어, 같은 커밋은 같은 파일을 만듭니다(zip도 항목 순서와 시각을 고정함).

- 도구의 판은 고정합니다: Typst 0.15.1(내려받은 파일의 SHA-256 확인), Rust 1.100.1, uv 0.14.0과
  Python 3.12, elan 4.2.4와 `lean/lean-toolchain`의 Lean, D2Coding 1.4.0, EPUBCheck 5.4.0. 다른
  사람이 만든 Action은 커밋 해시로 고정합니다.
- PDF는 러너에 설치된 글꼴에서 고릅니다(`--fonts auto`, `typst/lib/fonts.typ`의 후보). `books`는
  Ubuntu의 열린 글꼴을 apt로 설치합니다: 한글은 Noto Serif/Sans CJK KR(`fonts-noto-cjk`), 기호는
  DejaVu Sans(`fonts-dejavu-core`), 이모지는 Noto Color Emoji(`fonts-noto-color-emoji`). 코드의
  D2Coding만 내려받아 설치합니다. 고른 글꼴을 로그에 보이고, 한글을 짤 글꼴이 없는 역할이 있거나
  코드에 D2Coding이 없으면 실패합니다. Libertinus Serif, DejaVu Sans Mono, New Computer Modern
  Math는 Typst에 들어 있습니다. 릴리스 PDF에는 Apple 글꼴이 들어가지 않습니다(예전에는 macOS
  러너의 글꼴로 만들었음). apt의 글꼴은 Ubuntu 24.04의 판을 따릅니다.
- EPUB은 W3C EPUBCheck로도 검사하지만, 그 결과가 릴리스를 막지는 않습니다.
- Lean 빌드(`.lake`)와 Rust 빌드는 캐시에 둡니다. 태그로 돈 워크플로는 기본 브랜치의 캐시는
  이어받지만 다른 태그의 캐시는 이어받지 못하므로, 태그를 올리기 전에 `main`에서 직접 한 번
  실행해 두면 릴리스 빌드가 Lean 라이브러리부터 다시 빌드하지 않습니다.

### 기존 EPUB 파이프라인 (Coq 판)

예전에 Releases의 EPUB을 만들던 Python 파이프라인입니다. 지금 릴리스 워크플로는 이 파이프라인
대신 Typst 원고를 씁니다([릴리스](#릴리스)). [uv](https://docs.astral.sh/uv/)가
필요합니다. 의존성(lxml 등)은 각 스크립트 머리의 인라인 메타데이터로 자동 설치됩니다. 원문은
저장소에 넣지 않고 원문 사이트에서 내려받으며, 번역한 판과 같은 파일인지 해시로 확인합니다.

```sh
uv run tools/sf_fetch.py            # 원문 사이트에서 권별 원본을 받아 original/에 풀기
uv run tools/sf_cover.py            # 표지 SVG를 옆의 cover.jpg로 렌더링 (Inkscape 필요)
uv run tools/sf_build_chapter.py    # 번역 검증 + 장별 EPUB 118개 → build/chapters/
uv run tools/sf_merge.py            # 권별 7개 + 합본 1개 → dist/
uv run tools/sf_check.py            # EPUB 구조 검사
```

`sf_merge.py`는 `verso/coq/cover.svg`와 `verso/coq/<권>/cover.svg` 옆의 `cover.jpg`를 전자책
서재의 썸네일로 넣습니다. 이 JPEG 파일은 저장소에 들어 있지 않으므로 `sf_cover.py`로 먼저
만들어 둡니다. 이 표지들은 Verso 원고와 함께 지웠으므로 지금은 `sf_cover.py`와 `sf_merge.py`가
돌지 않습니다.

번역 한 곳을 고쳤다면 `work/<권>/<장>/ko/NNN.xml`의 해당 `<seg>`를 수정한
뒤 그 장만 다시 빌드하고 병합하면 됩니다.

```sh
uv run tools/sf_build_chapter.py lf Basics
uv run tools/sf_merge.py lf all     # 1권과 합본만 다시 만들기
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

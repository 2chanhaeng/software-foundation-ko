# Typst 원고 규약 (`typst/`)

이 디렉터리는 Software Foundations 한국어판의 Typst 원고와 그 원고가 쓰는 라이브러리
(`typst/lib/`)입니다. 이 문서는 **원고와 라이브러리 사이의 계약**입니다. 사람이나 도구가
원고를 쓸 때 여기 적힌 함수·마크업·레이블 규칙만 쓰면 PDF와 HTML이 모두 제대로 나옵니다.
바뀐 내용은 맨 아래 [변경 기록](#변경-기록)에 적습니다.

> 상태: **v0.12**. 원고가 책의 원본입니다: 이제 원고를 고치며, Verso 책에서 다시 만들지
> 않습니다([변환기](#변환기는-typst에-쓰지-않음)). 릴리스도 이 원고로 만들고, 예전 Verso 원고는
> 지웠습니다([빌드](#빌드)). Lean 판의 코드는 원고에서 꺼내 Lean으로
> 검사합니다([코드 검사 표지](#코드-검사-표지)). 두 판이 같은 문구를 한 번만 쓰는
> [공유 원고](#공유-원고). 두 판 전체와 견본이 PDF·HTML·bundle로 빌드됩니다. PDF의 글꼴은
> 빌드하는 기기에 설치된 것에서 고르고, 웹은 읽는 기기의 글꼴을 씁니다([글꼴](#글꼴)). HTML
> 출력에서 Typst가 못 하는 일은 [HTML-EXPORT.md](HTML-EXPORT.md).

## 디렉터리

Typst 프로젝트 루트는 `typst/`입니다(`--root typst`). 그래서 원고 안의 절대 경로
`"/lib/sf.typ"`는 `typst/lib/sf.typ`를 가리킵니다.

```
typst/
  lib/                 라이브러리 (sf.typ가 입구; check.typ: 코드 검사 표지)
    syntaxes/          구문 강조 정의: coq(Typst에 없음), lean(typst-press의 EPUB용; PDF는 Typst 내장)
    html/sf.css        HTML 출력의 스타일시트 (Verso와 같은 클래스 이름)
  common/              여러 판이 함께 쓰는 장의 본문 (아래 "공유 원고")
    lf/, plf/, vfa/ …  Coq 판 권 이름별 (lists.typ, stlcprop.typ, perm.typ …;
                       plf/libtactics.typ, vc/volume.typ처럼 제목 상수만 둔 파일도)
  coq/                 Coq(Rocq) 판
    profile.toml       이 판의 언어 프로필 (언어 이름, 토큰 …)
    main.typ           판 전체 합본의 입구
    cover.svg          표지
    lf/                권 하나
      main.typ         이 권만 따로 만들 때의 입구
      volume.typ       권의 메타데이터와 장 목록 (두 입구가 함께 씀)
      basics.typ       장 하나 = 파일 하나 (공유 장이면 이 판의 몫)
      basics.links.tsv 그 장의 코드 링크 표
      figures/         그림
    plf/ …
  lean/                Lean 판 (lf, plf, vfa, qc, vc, slf, secf: 원래 시리즈의 권), 구조는 같음
    LICENSE, NOTICE    원문(SF in Lean)의 Apache License 2.0 전문과 NOTICE (예전 Verso
                       원고의 같은 파일을 옮겨 둔 것; 라이선스 장에 그대로 실림)
    lf/modules.toml    그 권의 Lean 코드가 있는 장: 모듈, 가져오는 모듈, 원래 시리즈의 장
                       (글만 있는 장은 [prose.…], 옮기지 않은 장의 안내 장은 [notice.…];
                       vc/는 안내 장뿐이어서 modules.toml이 없음)
    vfa/figures/       그 판의 몫이 쓰는 그림 (roadmap.svg: Lean 판 VFA의 로드맵,
                       lf/figures/, plf/figures/, slf/figures/, secf/figures/도 같음)
    common/            Lean 판의 두 권이 함께 쓰는 장 (slang.typ: 1권과 2권의 Slang),
                       ported.typ (라이선스 장이 쓰는 장 목록: 원문(SF in Lean)에서
                       온 장과 이 판에서 옮긴 장, 원래 시리즈의 MIT 고지)
  sample/              모든 요소를 보여 주는 견본
    common/            세 판이 함께 쓰는 장 (basics.typ, elements.typ)
    coq/, lean/        판마다: profile.toml, main.typ, volume.typ, basics.typ(몫), snippets/
    agda/              세 번째 언어: 이 디렉터리의 파일만 더해 만든 판
    figures/
  SHARE-REVIEW.md      두 판이 거의 같게 쓰지만 공유하지 않은 문단 목록 (생성됨)
```

파일 이름은 장의 Verso 태그를 소문자로 쓴 것을 권합니다(`Basics` → `basics.typ`).
웹 출력의 파일 이름은 파일 이름이 아니라 레이블에서 나옵니다(아래 참고).

## 빌드

```sh
uv run tools/sf_typst_build.py coq            # Coq 판 합본: PDF + HTML
uv run tools/sf_typst_build.py coq/lf         # Coq 판 1권만
uv run tools/sf_typst_build.py lean/plf --format pdf
uv run tools/sf_typst_build.py sample/coq sample/lean sample/agda --format pdf,html,bundle
```

책을 만드는 데 필요한 것은 모두 이 디렉터리 안에 있습니다: 원고, 라이브러리, 그림, 두 판의
표지(`coq/cover.svg`, `lean/cover.svg`). 빌드 도구(`tools/sf_typst_build.py`), EPUB과
Markdown을 만드는 typst-press(`typst-press.toml`), Lean 판 코드의 하네스(`lean/`), 테스트,
릴리스 워크플로(`.github/workflows/release.yml`)는 이 디렉터리와 `lean/` 밖의 원고나 그림을 읽지
않습니다. 예전 Verso 판(원고 `verso/`와 `sfverso/`, `verso-press.toml` 같은 그 도구)은 지웠고
Git 기록의 커밋 `88771b8`에 남아 있습니다(원고는 `books/`). 릴리스 파일을 만드는 명령은 저장소
README의 "릴리스" 절에 있습니다.

### 변환기는 `typst/`에 쓰지 않음

원고는 처음에 Verso 책에서 변환기(`tools/sf_typst.py`)로 만들었습니다. 그 뒤 원고를 직접
고쳤으므로(Lean 4.37.1에 맞춘 코드, 코드 검사 표지, Lean으로 옮긴 장) **변환기는 이제
`typst/`에 쓰지 못합니다**: `--out DIR`이 꼭 있어야 하고, `typst/`나 그 안을 가리키면
거부합니다. 새 출력 루트에는 `lib/`와 `profile.toml`을 복사해 넣으므로 결과를 그대로
컴파일할 수 있습니다. 변환기는 Verso 원고를 빌드한 결과를 읽으므로, Verso 원고를 지운 지금은
아래 명령이 돌지 않습니다.

```sh
uv run tools/sf_typst.py --out /tmp/conv                  # 두 판 모두, /tmp/conv에 씀
uv run tools/sf_typst.py --out /tmp/conv --typst-html --share-check   # 그 결과의 검사
uv run tools/sf_typst.py --out /tmp/conv --share-report   # 후보 장마다 공유 수치 표
```

`--typst-html`(Verso HTML과 Typst HTML의 글 비교)과 `--share-check`(공유 원고와 장마다
파일 하나인 원고의 HTML 비교)는 **변환기가 쓴 출력**을 검사합니다. `typst/`는 그 출력과
달라졌으므로(Lean 판의 코드·표지·옮긴 장) 이 검사들은 `typst/`에 대해 아무것도 말하지
않습니다. `typst/`의 검사는 아래 [Lean 코드는 원고에서 검사](#lean-코드는-원고에서-검사)와
`lean/tools/integrate.py`(장을 공유로 바꿀 때 Coq 판 HTML이 바이트까지 같은지)가 맡습니다.

대상 `T`(`typst/T/main.typ`가 있는 디렉터리)마다 결과는 `_typst/T/`에 쌓입니다.

| 형식 | 결과 | 비고 |
|---|---|---|
| `pdf` | `_typst/T/book.pdf` | `--no-pdf-tags`: 접근성 태그를 빼서 파일을 크게 줄임 |
| `html` | `_typst/T/book.html` + `sf.css` | HTML 파일 하나 |
| `bundle` | `_typst/T/bundle/`, `_typst/T/site/` | 장마다 HTML 파일 하나 (`index.html`, `lf/index.html`, `lf/Basics.html` …), `sf.css` 포함. `bundle/`은 Typst가 쓴 그대로(typst-press가 읽음), `site/`는 HTML 사이트: `currentColor`로 그린 그림을 `<img>` 대신 페이지 안의 `<svg>`로 넣어, 밝은 테마에서는 검정, 어두운 테마에서는 흰색으로 그립니다(`tools/sfko/typst_figures.py`) |
| 공통 | `_typst/T/<형식>.log` | 그 빌드의 Typst 진단(경고·오류) 전부 |

대상을 주지 않으면 `coq`와 `lean`을 빌드합니다. 기본 형식은 `pdf,html`. 실패한 빌드가
있으면 종료 코드 1. 스크립트는 다음을 부릅니다(대상의 판은 `profile.toml`이 있는 가장
가까운 디렉터리):

```sh
typst compile --root typst --input sf-lang=coq --input sf-edition=/coq \
  --input sf-fonts=auto --input 'sf-font-serif=["Libertinus Serif", …]' … \
  [--features html --format html] typst/coq/main.typ OUT
```

| 입력 | 뜻 |
|---|---|
| `sf-lang` | 판의 언어 열쇠 (`coq`, `lean`, …) |
| `sf-edition` | 판 디렉터리(루트 기준 절대 경로). 생략하면 `/<sf-lang>`. 견본은 `/sample/coq` |
| `sf-fonts` | PDF의 글꼴: `auto`(네 역할의 사슬을 아래 입력으로 모두 받음; 스크립트의 기본), 고정 묶음 `macos`(입력이 없을 때의 기본, D2Coding 필요) 또는 `noto` |
| `sf-font-serif`, `sf-font-sans`, `sf-font-emph`, `sf-font-mono` | 그 역할의 글꼴 사슬(JSON 배열). 묶음의 사슬보다 앞섬 |
| `sf-site-text-font`, `sf-site-code-font` | 웹(HTML, bundle)의 글꼴: CSS `font-family` 값 |

스크립트의 선택 사항:

| 선택 | 뜻 |
|---|---|
| `--format pdf,html,bundle` | 만들 형식 (기본 `pdf,html`) |
| `--fonts auto\|macos\|noto` | PDF의 글꼴 (기본 `auto`, [글꼴](#글꼴)) |
| `--text-font CSS`, `--code-font CSS` | 본문·코드 글꼴. 설정 파일의 `[fonts]`보다 앞섬(빈 값이면 없음) |
| `--no-local` | `typst-press.local.toml`을 읽지 않음 |
| `--show-fonts` | 글꼴만 보여 주고 빌드하지 않음 (`auto`가 고르지 못하면 종료 코드 1) |
| `--no-pdf-tags` | PDF의 접근성 태그를 뺌 |
| `--jobs N` | 함께 돌리는 빌드 수 (기본 2) |

### 글꼴

**웹은 글꼴을 정하지 않습니다.** HTML과 bundle의 스타일시트(`lib/html/sf.css`)는 일반 글꼴
계열만 씁니다: 본문 `serif`, 제목·상자 머리·차례 `sans-serif`, 코드 `monospace, monospace`
(두 번 쓰면 브라우저가 코드 글자를 줄이지 않음). 그래서 읽는 기기가 제 글꼴을 고릅니다.

**PDF는 빌드하는 기기에 설치된 글꼴에서 고릅니다.** 글꼴의 이름은 `lib/fonts.typ`에만
있습니다. PDF는 네 역할로 글을 짜고, 역할마다 글꼴 사슬(앞 글꼴에 없는 글자를 다음 글꼴이
채움)을 씁니다: `serif`(본문: 라틴 문자는 Libertinus Serif, 한글은 명조), `sans`(제목, 상자
머리, 쪽 머리), `emph`(강조: 라틴 문자는 이탤릭 세리프, 이탤릭이 없는 한글은 고딕), `mono`(코드:
D2Coding이 한글을 정확히 두 칸으로 짬).

- `--fonts auto`(기본): 역할마다 `CANDIDATES`의 후보 가운데 설치된 것을 그 순서대로 씁니다.
  설치된 글꼴은 `typst fonts`가 보여 주는 것(`TYPST_FONT_PATHS`, `TYPST_IGNORE_SYSTEM_FONTS`
  같은 환경 변수도 `typst compile`과 똑같이 읽음)입니다. 후보는 macOS(Apple SD Gothic Neo,
  AppleMyungjo, 나눔 글꼴, Apple Symbols, Apple Color Emoji), Linux(Noto Serif/Sans/Sans Mono
  CJK KR, DejaVu Sans, Noto Color Emoji), Windows(바탕, 맑은 고딕, Segoe UI Symbol, Segoe UI
  Emoji)의 글꼴과 D2Coding, Typst에 들어 있는 글꼴입니다. D2Coding을 설치한 Mac에서는 `macos`
  묶음과 똑같은 사슬이 나옵니다. 한 역할이라도 한글을 짤 글꼴(`HANGUL`)이 하나도 없으면 후보와 `[fonts]`를 알려
  주며 빌드가 실패합니다.
- `--fonts macos`, `--fonts noto`: 고정 묶음(`FONT-SETS`). 설치된 것과 상관없이 같은 사슬을
  쓰므로, 묶음의 글꼴이 없으면 Typst가 경고하고 다른 글꼴로 바꿉니다.
- 모든 사슬의 끝에는 Typst에 들어 있는 New Computer Modern Math가 화살표(Arrows, Supplemental
  Arrows-A·B)만 맡아 둡니다. 앞 글꼴에 없는 화살표(Lean 판 호어 논리의 `↠`)가 빈 상자로 나오지
  않게 합니다.

**`[fonts]`로 글꼴을 정할 수 있습니다.** 저장소 루트의 `typst-press.toml`, 그리고 그 옆의
`typst-press.local.toml`(기기마다 다른 설정, 커밋하지 않음; `.gitignore`에 있음)에:

```toml
[fonts]
text = '"Noto Serif KR", serif'          # 본문, 제목, 차례
code = '"JetBrains Mono", monospace'     # 코드
```

- 값은 CSS `font-family` 값입니다: 글꼴 이름을 쉼표로 나열하고, 빈칸이 있는 이름은 따옴표로
  감쌉니다. 일반 글꼴 계열(`serif`, `sans-serif`, `monospace`)도 씁니다. 따옴표 밖의 `;` `{`
  `}` `(` `)` `!` `@` `*` `/`와, 어디서든 `<` `>` `\`와 제어 문자는 받지 않습니다(verso-press와
  같은 규칙). 빈 값(공백만 있는 값)은 값이 없는 것입니다.
- `typst-press.local.toml`은 `[fonts]`의 열쇠마다 `typst-press.toml`보다 앞섭니다(`text = ""`는
  `typst-press.toml`의 `text`를 지움). 스크립트의 `--text-font`, `--code-font`는 둘보다 앞서고,
  `--no-local`은 `typst-press.local.toml`을 읽지 않습니다. typst-press(EPUB)도 같은 두 파일을
  읽습니다(`typst-press/README.md`).
- PDF: `text`의 글꼴은 `serif`, `sans`, `emph` 사슬의 맨 앞에, `code`의 글꼴은 `mono` 사슬의
  맨 앞에 들어갑니다. 일반 글꼴 계열은 빼고, 설치되지 않은 글꼴은 한 줄로 알리고 건너뜁니다(하나도
  없으면 경고). 원래 사슬이 뒤에 남으므로 그 글꼴에 없는 글자는 원래 글꼴이 채웁니다. 이름 붙인
  글꼴이 한글을 짠다고 보므로, 그 글꼴이 설치되어 있으면 한글 후보가 없어도 실패하지 않습니다.
  `text`의 글꼴이 강조에도 쓰이므로, 그 글꼴에 이탤릭이 없으면 강조가 본문과 같은 모양이 됩니다.
- 웹: `text`는 스타일시트의 `--serif`와 `--sans`(본문, 제목, 차례), `code`는 `--mono`가 됩니다.
  bundle의 `sf.css`(HTML 파일 하나면 옆의 `sf.css`) 끝에 `:root { … }` 규칙으로 붙습니다. HTML
  문서는 글꼴이 있든 없든 바이트까지 같으므로, 그 bundle로 만든 EPUB과 Markdown도 달라지지
  않습니다(EPUB의 글꼴은 typst-press가 정함).
- 웹에는 글꼴 파일을 넣지 않습니다(PDF에는 Typst가 쓴 글자만큼 넣음). 이름은 그 글꼴이 설치된
  곳(PDF는 빌드하는 기기, 웹은 읽는 기기)에서만 통하므로, 마지막에 일반 글꼴 계열을 두기를
  권합니다.

```sh
uv run tools/sf_typst_build.py --show-fonts                    # 고른 글꼴을 보여 줌
uv run tools/sf_typst_build.py lean/vc --text-font '"NanumGothic", sans-serif'
TYPST_FONT_PATHS=~/fonts uv run tools/sf_typst_build.py coq    # 설치하지 않은 글꼴 디렉터리도 봄
```

## 입구 파일과 권 파일

판 합본 입구 `typst/coq/main.typ`:

```typst
#import "/lib/sf.typ": *
#show: edition.with(
  key: "coq",                          // 판(언어 프로필) 열쇠, typst/coq/profile.toml
  title: [소프트웨어 기초: Coq(Rocq) 판],
  cover: image("cover.svg"),
  combined: true,                      // 여러 권을 부(part)로 묶음
)
#include "lf/volume.typ"
#include "plf/volume.typ"
```

권 하나의 입구 `typst/coq/lf/main.typ`:

```typst
#import "/lib/sf.typ": *
#show: edition.with(key: "coq", title: [논리적 기초], cover: image("../cover.svg"))
#include "volume.typ"
```

권 파일 `typst/coq/lf/volume.typ`(두 입구가 함께 씀):

```typst
#import "/lib/sf.typ": *
#show: volume.with(
  id: "lf",                            // 권 열쇠: 레이블 앞붙이, 웹 디렉터리
  title: [논리적 기초],
  authors: ("Benjamin C. Pierce", "Arthur Azevedo de Amorim"),
  notes: [                             // 표제지에 들어가는 문단들
    소프트웨어 기초 · 1권

    Software Foundations, Volume 1: Logical Foundations

    이 책은 원문을 AI(Claude)가 기계 번역한 …
  ],
)
#include "roadmap.typ"
#include "preface.typ"
#include "basics.typ"
```

- `edition(numbered: true)`이면 장과 절에 번호를 붙입니다(Lean 판). 기본은 번호 없음(Coq 판).
- `edition`의 인자: `key`, `title`, `subtitle`, `authors`, `notes`(합본의 표제지),
  `cover`(`image(…)`), `combined`, `numbered`, `stylesheet`(HTML이 가리킬 CSS 이름, 기본
  `"sf.css"`, `none`이면 링크 없음).
- `volume`의 인자: `id`, `title`, `subtitle`, `authors`, `notes`.
- 합본이면 권 제목이 1수준 제목(부)이 되고 장은 2수준이 됩니다. 원고는 이를 신경 쓰지
  않습니다. 장 파일은 언제나 `=`로 장 제목을 씁니다(라이브러리가 `heading.offset`으로 내림).

## 장 파일

```typst
#import "/lib/sf.typ": *
#show: chapter                       // 번호 없는 장: #show: chapter.with(numbered: false)

= Basics: Rocq으로 하는 함수형 프로그래밍 <lf-Basics>

== 소개 <lf-Basics-lab22>

프로그래밍의 _함수형 스타일_은 …
```

- 장 파일의 첫 요소는 장 제목(`=`)이고, 반드시 레이블이 있어야 합니다. 공유 장에서는 공유
  함수가 내놓는 첫 제목과 그 다음 줄의 `#id(…)`가 이 제목과 레이블입니다.
- `#show: chapter`는 PDF에서 새 쪽을 열고, 각주 번호를 장마다 다시 세고(HTML 파일 하나로
  낼 때는 각주가 모두 문서 끝 한 목록에 모이므로 이어 셈), 웹 묶음(bundle) 출력에서 이 장을
  파일 하나(`lf/Basics.html`, 권 하나만 빌드하면 `Basics.html`)로 만듭니다. 파일 이름은 장
  레이블에서 권 열쇠와 `-`를 뗀 것입니다. 바꾸려면 `chapter.with(file: "Basics")`.
- `chapter.with(numbered: false)`: 번호 매기는 판(Lean)에서 이 장과 그 절들에 번호를 달지
  않습니다(라이선스 장 등). 번호 없는 판에서는 아무 차이 없습니다.
- 절은 `==`, `===`, `====`, … (장 = `=`).

## 레이블(= HTML id) 규칙

**레이블은 `<권-태그>` 꼴이고, 글자는 `A–Z a–z 0–9 _ -`만 씁니다.**

- `권`은 권 열쇠(`lf`, `plf`, `vfa`, `qc`, `vc`, `slf`, `secf`, Lean 판은 `lf`, `plf`,
  `vfa`, `qc`, `slf`, `secf`). 장의 레이블은 그 장이 든 권을 따릅니다. Lean 판의 권은 원래
  시리즈의 권이므로 Coq 판에서 옮긴 장도 Coq 판과 같은 권 열쇠를 씁니다(`<plf-Records>`,
  `<lf-Auto>`).
  권 열쇠에는 `-`가 없으므로 첫 `-` 앞이 권, 뒤가 Verso의 태그·앵커 id 그대로입니다.
  - 장: `<lf-Basics>`, 절: `<lf-Basics-lab22>`, Lean 판 절: `<lf-Induction--3-1>`
  - 코드 정의 앵커: `<lf-coq-Basics-day>`, 참고 문헌: `<lf-Bib-Bertot-2004>`
  - 기술 용어: `<plf---tech-term-______>`
- 권 자신의 레이블은 `<lf>` (권 열쇠 그대로)입니다. `volume`이 붙입니다.
- **`.`과 `:`은 쓰지 않습니다.** Typst 0.15.1의 HTML 출력은 `.`이나 `:`이 든 레이블을
  id로 쓰지 않고 `loc-N`을 만들어 버립니다(HTML-EXPORT.md 참고).
- `loc-`로 시작하는 태그는 쓰지 않습니다(Typst가 자동 id로 씀).
- 한 판(합본) 안에서 레이블은 유일해야 합니다. 권 앞붙이가 이를 보장합니다.

## 링크

- 같은 권 안의 장·절·앵커: `#link(<lf-Basics-lab22>)[소개]` — 링크 글은 원고가 줍니다.
  `@label` 참조 문법은 쓰지 않습니다(번호를 자동으로 만들고, 뒤에 한글이 붙으면 레이블로
  빨려 들어감: `@foo는` → 레이블 `foo는`).
- **다른 권**을 가리키는 링크: `#xlink(<plf-Hoare>)[호어 논리]`. 합본에서는 언제나 링크이고,
  그 레이블이 합본에 없으면 **컴파일 오류**(`label <plf-Hoare> does not exist`)입니다. 권
  하나만 빌드하면 그 권에 있는 레이블은 링크, 없는 레이블은 글만 남습니다. `#link`로 다른
  권의 레이블을 가리키면 권 하나만 빌드할 때 컴파일 오류가 납니다.
- 외부 주소: `#link("https://softwarefoundations.cis.upenn.edu/")[원문]`. 글이 주소와
  같으면 `#link("https://…")`만 써도 됩니다.
- 본문 속 앵커(링크 목표): `#anchor(<lf-Bib-Bertot-2004>)[*\[Bertot 2004\]*]`.
- 판에 아직 없는 장을 가리키는 자리: `#pending-link(<vfa-ADT>)[ADT]`. 글만 내고, 레이블이
  레이블 값인지만 봅니다(없어도 오류가 아님). 그 장이 들어오면 `lean/tools/audit.py links
  --fix`가 `#link`/`#xlink`로 바꿉니다.

## 본문 마크업과 이스케이프

평범한 Typst 마크업을 씁니다: 문단(빈 줄로 구분), `_강조_`, `*굵게*`, `` `코드` ``,
목록(`-`), 번호 목록(`+` 또는 `3.`), 정의 목록(`/ 용어: 설명`), 인용
(`#quote(block: true)[…]`), 각주(`#footnote[…]`), 표(`#table`), 그림.

라이브러리는 **스마트 따옴표를 끕니다**(`"`와 `'`는 쓴 그대로 나옴). 따옴표는 이스케이프하지
않습니다.

### 언제나 이스케이프할 글자

본문 글(코드가 아닌 곳)에서 다음 글자는 **언제나** 앞에 `\`를 붙입니다.

| 글자 | 이스케이프 | 이유 |
|---|---|---|
| `\` | `\\` | 이스케이프 문자, 줄 끝이면 강제 줄바꿈 |
| `#` | `\#` | 코드 시작 (`x#y`도 코드) |
| `$` | `\$` | 수식 |
| `*` `_` | `\*` `\_` | 굵게·강조 |
| `` ` `` | `` \` `` | 코드 |
| `<` | `\<` | 레이블: `a <-> b`, `x <a.b> y`의 `<…>`는 **소리 없이 사라짐** |
| `@` | `\@` | 참조: `a@b.c`도 참조 |
| `[` `]` | `\[` `\]` | 내용 블록, 짝 없는 `]`는 오류 |
| `~` | `\~` | 줄 안 바뀌는 공백 |

### 상황에 따라 이스케이프할 글자

| 상황 | 쓰는 법 | 이유 |
|---|---|---|
| `/` 다음에 `/`나 `*` | 그 `/`를 `\/` (`a//b` → `a\//b`, `///` → `\/\//`) | 주석 `//`, `/*` (뒷부분이 사라짐). `https://…`가 글자로만 있을 때도 이렇게 하면 자동 링크가 되지 않음 |
| `-` 다음에 `-`, `?`, 숫자 | 그 `-`를 `\-` | `--` → –, `---` → —, `-?` → 줄임 하이픈, ` -1` → −1 |
| `.` 다음에 `..` | 그 `.`를 `\.` | `...` → … |
| 줄 맨 앞의 `=` `-` `+` `/` | `\=` `\-` `\+` `\/` | 제목·목록·정의 목록 |
| 줄 맨 앞의 `숫자.` + 공백 | 점을 `\.` (`2026\. 12. 22.`) | 번호 목록 |
| `#함수(…)[…]` 바로 뒤의 `(` `.` | `\(` `\.` | `#emph[a](b)`는 호출, `#emph[a].b`는 필드 접근 |

한 문단은 한 줄에 쓰기를 권합니다. 문단 안에서 줄을 바꾸면 그 줄 머리도 "줄 맨 앞" 규칙을
따라야 합니다.

### 강조와 한글

Typst 0.15.1에서 `_…_`, `*…*`의 경계 바로 바깥 글자가 **한글·한자·가나이면** 그대로 됩니다.
시험해 본 결과:

| 원고 | 결과 |
|---|---|
| `_함수형 스타일_은` | <em>함수형 스타일</em>은 |
| `*굵게*는`, `단어*굵게*` | <strong>굵게</strong>는, 단어<strong>굵게</strong> |
| `함수_형_ 스타일` | 함수<em>형</em> 스타일 |
| `_Software Foundations_를` | <em>Software Foundations</em>를 |
| `foo_bar_baz`, `a*b*c` | 강조 아님 (글자 그대로) |
| `_x_y`, `*x*y`, `α_x_` | **오류**(unclosed delimiter) |
| `_ 공백_`, `_공백 _은` | 안쪽 가장자리의 공백이 사라짐 |

규칙: 구분자 바로 **바깥** 글자가 한글·한자·가나가 아닌 글자(라틴 문자, 숫자, 그리스
문자 등)이면 `#emph[…]`, `#strong[…]`를 씁니다. 강조 안쪽 가장자리의 공백은 구분자 밖으로
옮깁니다. 그 밖에는 `_…_`, `*…*`를 씁니다. (`#emph[…]` 다음 글자는 위 표의 `(`, `.` 규칙을
따릅니다.)

### 인라인 코드

- `` `코드` `` (백틱 하나). 코드 안에 백틱이 있으면 `#raw("a`b")`(문자열의 `\`와 `"`는
  `\\`, `\"`).
- 언어를 붙여 강조하려면 `#raw("Admitted", lang: "coq")`. 보통은 언어 없이 씁니다.
- 링크가 걸린 인라인 코드(Verso의 `{name}`): `#link(<lf-Day___monday>)[`Day.monday`]`.
  HTML은 `<a href><code>…</code></a>`.

## 코드 블록

````typst
```coq
Inductive day : Type :=
  | monday.
```
````

- 언어: `coq`(=`rocq`), `ocaml`, `lean`, 언어 없음(``` ``` ``` — 미리 서식 맞춘 글, 추론 규칙 등).
- 울타리(백틱)는 코드 안의 가장 긴 백틱 줄보다 하나 이상 길게(최소 3개).
- 코드 줄은 그대로 씁니다. **닫는 울타리는 0열**에 둡니다. Typst는 닫는 울타리를 포함한 모든
  줄의 최소 들여쓰기만큼 코드를 내어쓰기(dedent)하므로, 목록 항목 안처럼 들여써야 하는
  곳에서는 코드 줄과 닫는 울타리를 **같은 만큼** 들여씁니다(그러면 정확히 그만큼만 빠짐).
- 여는 울타리 다음 줄부터 닫는 울타리 앞 줄까지가 코드입니다(앞뒤 빈 줄도 보존).

HTML에서는 `<pre class="language-coq">코드 글</pre>`(언어 없으면 `<pre>`)가 됩니다. PDF는
Typst가 구문 강조를 합니다(`coq`는 `lib/syntaxes/coq.sublime-syntax`, `ocaml`·`lean`은 Typst
내장). 언어 이름 `rocq`·`Coq`·`Rocq`는 `coq`로, `lean4`는 `lean`으로 바꿔 읽습니다.
`lib/syntaxes/lean.sublime-syntax`는 PDF에 쓰이지 않습니다(`SYNTAXES`에 없으므로 Typst는 내장 Lean 문법을
그대로 씁니다). HTML은 글만 내므로, 이 디렉터리를 `syntaxes`로 읽는 typst-press가 EPUB에서
Lean 코드를 칠할 때 쓰는 syntect용 문법입니다(범위 이름은 `coq.sublime-syntax`와 같은 규칙).

### 링크가 달린 코드 (Coq 블록 4,700여 개, Lean 블록)

코드는 평범한 울타리 블록으로 두고, 링크와 정의 앵커는 **장마다 옆 파일**의 표에 둡니다.
장 파일 머리에서 표를 한 번 읽고:

```typst
#import "/lib/sf.typ": *
#show: chapter
#let linked = link-table(read("basics.links.tsv"))
```

블록을 그 표의 열쇠로 감쌉니다.

````typst
#linked(2)[```coq
Definition next_working_day (d:day) : day :=
  match d with
  | monday ⇒ tuesday
  end.
```]
````

표 파일(`basics.links.tsv`)은 Verso의 `CoqLinks` 표와 같은 꼴입니다. 블록마다 `[열쇠]`
줄로 시작하고, 그 아래 한 줄에 항목 하나를 **탭**으로 구분한 네 칸으로 씁니다.

```
// LF.Basics의 코드 링크
[2]
def	0	next_working_day	lf-coq-Basics-next_working_day
def	0	d	lf-coq-Basics-d_3a_3
ref	0	day	<lf-coq-Basics-day>
ref	0	monday	<lf-coq-Basics-monday>
ref	0	=	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Logic.html#6cd0f7b28b6092304087c7049437bb1a
```

- `KIND SKIP TOKEN TARGET`: `KIND`는 `ref`(링크) 또는 `def`(정의 앵커). `TOKEN`은 코드 속
  글자 그대로. `TARGET`은 `ref`이면 `<레이블>` 또는 URL, `def`이면 레이블 이름(꺾쇠 없이).
- 배치 규칙은 Verso 판(커밋 `88771b8`의 `sfverso/SFVerso/CoqLinks.lean`)과 같습니다. 항목은
  읽는 순서대로이고, 각 항목은 앞 항목이 끝난 자리부터 앞으로 찾아 `SKIP`개의 *자격 있는* 출현을 건너뛴 다음
  출현에 놓입니다. 자격: 주석 밖이고(Coq/OCaml `(* *)` 중첩, Lean `/- -/` 중첩과 `--`),
  식별자를 가르지 않음(토큰의 첫 글자가 식별자 글자이면 앞 글자가, 끝 글자가 식별자 글자이면
  뒤 글자가 식별자 글자가 아님. 식별자 글자 = ASCII 영숫자, `_`, `À–Ö Ø–ö ø–ɏ`, `Ͱ–Ͽ`, `₀–₉`).
- 표가 코드와 맞지 않으면(항목을 놓을 자리가 없으면) **빌드가 실패**하고 장·열쇠·항목을
  알려 줍니다.
- `[열쇠]`는 아무 문자열(보통 Verso의 `links := N`의 N). `//`로 시작하는 줄과 빈 줄은
  무시합니다. 탭이 없는 줄은 `[열쇠]`여야 합니다.
- 식별자 글자 규칙은 **모든 언어에 같습니다**(위 목록, Lean의 `.`, `'`, `!`, `?`는 식별자
  글자가 아님). 그래서 Lean의 `Day.monday` 토큰은 그대로 놓이고(`Day` 앞과 `monday` 뒤만
  봄), `Day`라는 토큰은 `Day.monday` 속의 `Day`에도 자격이 있습니다. 변환기는 `SKIP`을 이
  규칙으로 세야 합니다. 주석 규칙은 언어별: `coq`·`ocaml`은 `(* *)`(중첩, 문자열 `"…"` 속의
  여는 기호는 무시), `lean`은 `/- -/`(중첩)와 줄 주석 `--`.
- 토큰 하나가 구문 강조 조각 여럿에 걸쳐도(`Day.monday` = `Day` `.` `monday`) 됩니다.
  PDF에서 링크 토큰은 강조 색이 없는 부분만 링크 색이 됩니다(키워드 색은 남음).
- 한 블록만 손으로 쓸 때는 표를 직접 줄 수도 있습니다:
  `#linked-code("def\t0\tday\tlf-coq-Basics-day")[```coq …```]`.

링크 표의 바깥 주소(`https://…`)는 문서에 쓸 때 퍼센트 부호화합니다(HTML·PDF 모두): URL에
쓸 수 없는 글자(`<`→`%3C`, `>`→`%3E`, 공백, 비ASCII 글자는 UTF-8 바이트)만 바꾸고, 이미 `%3C`처럼
부호화된 부분은 그대로 둡니다(이중 부호화 없음).

결과: HTML은 `<pre class="language-coq">` 안에 글, `<a href="…">토큰</a>`,
`<span id="…">토큰</span>`만 둡니다. PDF는 구문 강조를 그대로 두고 그 위에 링크와 링크
목표를 겹칩니다.

## 코드 검사 표지

`lib/check.typ`의 표지는 **아무것도 그리지 않습니다**(`metadata`). 판의 코드를 검사하는
도구가 권을 `typst eval`로 컴파일해 코드 블록과 표지를 읽는 순서대로 읽습니다. 표지를 넣어도
PDF와 HTML은 바이트까지 같습니다(넣을 때 14개 원고, 36가지 출력으로 확인).

| 원고 | 뜻 |
|---|---|
| ```` ```lean … ``` ```` | 그대로 컴파일하는 블록 |
| `#code-role("error")[```lean …```]` | 실패해야 하는 블록. `expect: "…"`: 오류 문구의 일부 |
| `#code-role("experiment")[…]` | 컴파일하지만 뒤에 아무것도 남기지 않음 |
| `#code-role("recall")[…]`, `"recall-strict"`, `"recall-statement"`, `"recall-source"` | 라이브러리 선언을 다시 적은 것, 원래 선언과 맞춰 봄 |
| `#code-role("display")[…]` | 보이기만 함(목표 상태 등), 컴파일하지 않음 |
| `#code-role("unsaved")[…]` | 컴파일하지만 학생 파일에는 없음(퀴즈의 답 등) |
| `#hidden-code(```lean …```)` | 컴파일하지만 책에 보이지 않음 |
| `#output(severity: "…", ```…```)` | 바로 앞 블록에 대한 Lean의 메시지(`blocks.typ`; 출력 상자를 그림) |

공유 장의 몫(`parts`)에도 같은 꼴로 씁니다:

```typst
"더 많은 자동화 1": code-role("error")[```lean
example : decWhile.VerificationConditions := by
  …
```],
```

`code-role`의 역할 이름은 `CODE-ROLES`에 있는 것만 받습니다(오타는 컴파일 오류). 라이브러리는
판을 알지 않으므로 역할의 뜻은 검사 도구의 것입니다.

### Lean 코드는 원고에서 검사

Lean 판에서 **코드의 원본은 원고**입니다. 권마다 `lean/<권>/modules.toml`이 Lean 코드가 있는
장과 그 모듈(`LF.Maps`), 가져오는 모듈을 적습니다. 원고를 고친 뒤:

```sh
python3 lean/tools/sfl.py check LF.Maps    # 원고에서 꺼내 Lean으로 검사(오류, 출력, 빈칸, 경고)
python3 lean/tools/sfl.py build LF.Maps    # 그 장을 가져오는 장을 위해
```

`lean/`은 검사 도구일 뿐 책의 내용을 두지 않습니다. Lean으로 옮기는 중인 장만
`lean/staging/`에 두고(지금은 없음), 다 옮긴 장은 `lean/tools/integrate.py`가 공유 장으로 원고에
넣습니다(자세한 것은 `lean/PORTING.md`). 옮긴 장이 원고에 남기지 않는 것, 곧 Coq 판과 일부러
다르게 옮긴 곳과 그 까닭, 뺀 Coq 블록, 고쳐 쓴 문단의 메모는 장마다
`lean/deviations/<Coq 판 권>/<장>.toml`에 남습니다(`lean/PORTING.md` §5.10,
`lean/tools/audit.py deviations`가 원고와 맞는지 검사).

## 책의 요소

| 요소 | 원고 | HTML |
|---|---|---|
| 연습문제 | `#exercise(stars: 2, name: "nandb", level: "advanced", optional: true, manual: true)[…]` (`level`, `optional`, `manual`은 생략 가능) | `div.sf-exercise.stars-2 > p.sf-exercise-header` (Verso와 같음) |
| 퀴즈 | `#quiz[…]` | `div.sf-quiz > p.sf-quiz-label` |
| 퀴즈 해답 | `#solution[…]` (퀴즈 안에) | `details.sf-quiz-solution > summary.sf-summary` + `div.sf-quiz-solution-body`. 접힌 단추의 " 보기"는 글이 아니라 CSS 생성 내용: `span.sf-quiz-solution-show[data-label]`은 비어 있고 `sf.css`가 `::before { content: attr(data-label) }`로 보임 |
| 접는 상자 | `#details(summary: [표기법 구현: 산술식])[…]` | `details.sf-details > summary.sf-summary > strong` |
| 미리 서식 맞춘 글 | `#display(```…```)`, 가운데: `#display(centered: true, ```…```)`. 문자열도 받음: `#display("git clone " + REPOSITORY-URL)` | `div.sf-display > pre > code` / `div.sf-display-centered` |
| 저장소 주소 | `REPOSITORY-URL`(`lib/sf.typ`의 상수, 이 한국어판 저장소의 주소): `#link(REPOSITORY-URL)`. `typst-press.toml`의 책 식별자가 같은 주소로 시작하므로 둘을 함께 고침(`tools/tests/test_typst_press_config.py`가 확인) | 주소가 글로 보이는 `a` |
| BNF | 울타리 블록 언어 `bnf` (Verso와 같은 문법, 아래) | `div.sf-bnf > table` (`td.bnf-lhs` …) |
| 제사(題詞) | `#epigraph[…]` | `div.sf-quote` |
| 인용 블록 | `#quote(block: true)[…]` | `blockquote` |
| 그림(SVG) | `#diagram(image("figures/roadmap.svg", alt: "…"))`, 폭 지정: `#diagram(width: 28em, image(…))`. PDF에서는 글 상자 폭과 높이의 0.82에 맞춰 줄이고, 시작할 쪽에 글 상자 높이의 0.45 이상이 남아 있으면 남은 자리에 맞춰 줄여 앞 제목과 같은 쪽에 둠(그보다 적으면 다음 쪽으로) | `div.diagram > img`. 폭을 주면 `div.diagram.diagram-width-28em`(`80%`는 `diagram-width-80pct`)에 `style="width: 28em"`도 붙음: 스타일을 버리는 도구(EPUB·Markdown)는 클래스를 읽음 |
| 각주 | `#footnote[…]` | Typst 각주(문서 끝 `section[role=doc-endnotes]`) |
| 인용(문헌) | `#citation[Manna and Waldinger (1971)][Zohar Manna and … (1971). …]` — 짧은 글 + 각주의 온전한 서지 | 짧은 글 + 각주 속 `span.citation` |
| 본문 앵커 | `#anchor(<lf-Bib-Bertot-2004>)[…]` | `span#lf-Bib-Bertot-2004` |
| 다른 권 링크 | `#xlink(<plf-Hoare>)[…]` (합본에서 없는 레이블이면 오류) | `a` 또는 글만 |
| 아직 없는 장 | `#pending-link(<vfa-ADT>)[…]` | 글만 |
| Lean 출력 | `#output(severity: "information", ```…```)` (`information`, `warning`, `error`) | `pre.sf-output.lean-output.information` |
| 표 | `#table(columns: 3, table.header[머리][머리][머리], [칸], …)` | `table` |
| 정의 목록 | `/ 용어: 설명` | `dl` |

BNF 블록(Verso의 ```` ```bnf ````와 같은 문법: 생성 규칙은 `;`로 끝, 대안은 `|`, 식별자는
비단말, `_x`는 메타변수, `"…"`는 단말, `"..."`는 생략, 대안 끝의 `("설명")`은 오른쪽 칸):

````typst
```bnf
a ::= nat
    | a "+" a ("덧셈")
    | "..." ;
```
````

## 공유 원고

Coq 판과 Lean 판은 같은 장을 예시 코드의 언어만 달리해 씁니다. 두 판이 같은 문장으로 쓰는
장은 본문을 **한 번만** 씁니다. 본문은 `typst/common/<권>/<장>.typ`의 함수이고, 판마다
원래 자리의 장 파일(`coq/plf/stlcprop.typ`, `lean/plf/stlcprop.typ`)이 **그 판의 몫**
(side)을 주며 그 함수를 부릅니다. 권 파일(`volume.typ`)은 그대로 장 파일을 `#include`합니다.

### 공유 본문

```typst
// typst/common/plf/stlcprop.typ
#import "/lib/sf.typ": *

#let stlcprop(id, t, part) = [
= StlcProp: STLC의 성질
#id("StlcProp")

#part("StlcProp 1")

이 장에서는 단순 타입 람다 계산법(STLC)의 기본 이론, 특히 타입 안전성 정리를 전개합니다.
…
- 유도의 마지막 규칙이 #t[`T_App`][이면], 어떤 `t₁`과 `t₂`에 대해 `t`는 #t[`t₁` `t₂`] 꼴이고, …
- _약화(weakening)_ 보조정리: 문맥 #t[`Gamma`][를] "확장"해도 타이핑이 보존됨을 보이는 …

하지만 #langname("를") 만족시키려면 이 이야기를 반대 순서로, 약화부터 시작해서 형식화해야 합니다\...
]
```

| 마크업 | 뜻 |
|---|---|
| 제목 다음 줄의 `#id("진행")` | 그 판의 그 제목 레이블(판마다 다름: `<plf-StlcProp-lab234>`, `<plf-StlcProp--2>`). 열쇠는 두 판의 앵커가 같으면 그 앵커, 아니면 제목 글 |
| `#t[`Gamma`]`, `#t[`Gamma`][를]` | 판마다 달리 쓰는 인라인 코드(토큰). 열쇠는 본문의 글(공백 한 칸으로)이고, 두 번째 인자는 그 뒤의 조사 |
| `#t("T (2)")[`T`][를]` | 같은 글을 판이 두 가지로 쓸 때의 둘째 열쇠 |
| `#langname()`, `#langname("는")` | 그 판의 언어 이름(프로필의 `name`)과 조사 |
| `#part("progress")` | 그 판만의 블록(코드, 한 판에만 있는 문단·절·연습문제). 판에 없으면 `none` |
| `#part("연습문제 x")[…]` | 함께 쓰는 블록을 한 판은 상자(연습문제 등)에 넣고 다른 판은 그대로 둘 때 |
| `#link(id("Types"))[…]`, `#xlink(id(…))[…]`, `#anchor(id(…))[…]` | 판마다 다른 레이블로 가는 링크·앵커 |

공유 본문에는 판의 열쇠(`coq`, `lean`)가 한 글자도 없습니다. 본문은 **정본 판(Coq)의
말**로 씁니다: 토큰 본문은 Coq 판의 철자이고, 조사도 Coq 판이 쓴 그대로입니다.

### 판의 몫

```typst
// typst/lean/plf/stlcprop.typ
#import "/lib/sf.typ": *
#import "/common/plf/stlcprop.typ": stlcprop
#show: chapter

#let ids = (
  "StlcProp": <plf-StlcProp>,
  "진행": <plf-StlcProp--2>,
  …
)
#let tokens = (
  "T_App": (body: [`HasType.app`], batchim: true),
  "Gamma": (body: [`Γ`], batchim: false),
  "T_Var": [`HasType.var`],
  …
)
#let parts = (
  "StlcProp 1": none,
  "progress": none,
  "진행 1": [ … 이 판만의 목록 항목 … ],
  "연습문제 x": body => exercise(stars: 2, name: "x", body),
  …
)

#stlcprop(..side(ids, parts, tokens: tokens))
```

- `ids`: 본문이 부르는 모든 열쇠의 레이블.
- `parts`: 본문이 부르는 모든 이름. 값은 내용(`[…]`, 코드 블록 하나면 `linked(3)[```coq …```]`),
  `none`, 또는 감싸는 자리이면 함수(`body => body`는 그대로, `body => exercise(…, body)`는 상자에).
- `tokens`: 정본 판은 주지 않습니다(`side(ids, parts)`: 토큰은 본문 그대로, 조사도 쓴 그대로).
  다른 판은 본문이 부르는 모든 토큰을 줍니다. 값은 철자(`[…]`)이고, 뒤에 조사가 붙는
  토큰이면 `(body: […], batchim: true|false, rieul: true)`로 끝소리를 알려 조사를 고릅니다.
- 빠진 열쇠·이름은 무엇이 빠졌는지 알리며 컴파일을 멈춥니다.

조사는 이 짝들에서 고릅니다(`lib/profile.typ`의 `JOSA-FAMILIES`): 은/는, 이/가, 을/를,
과/와, 으로/로(받침 ㄹ이면 로), 으로서/로서, 으로써/로써, 이나/나, 이랑/랑, 이에요/예요,
아/야, 이다/다, 이고/고, 이며/며, 이면/면, 이므로/므로, 이지만/지만, 이거나/거나, 이라/라,
이라고/라고, 이라는/라는, 이든/든. 받침이 있으면 앞의 것, 없으면 뒤의 것입니다.
`langname`의 조사도 같은 규칙으로, 프로필의 `batchim`·`rieul`을 봅니다. 프로필에 `batchim`이
없으면 쓴 그대로 둡니다(`coq/profile.toml`: Coq 판의 글은 "Rocq는"과 "Rocq은"을 함께 씀).

### 어떤 장을 공유하나

두 갈래가 있습니다.

**Lean 판에도 있던 장**: 처음 변환할 때 변환기의 표 `tools/sfko/typst_share_units.py`가
정했습니다. 후보는 두 판이 같은 내용을 쓰는
장의 짝(`lf/Lists` ↔ `lf/Lists`, `plf/Equiv` ↔ `hl/Equiv`, Lean 판의 `hl/Slang` ↔ `ts/Slang` …:
그때의 Lean 판 권은 원문(SF in Lean)의 `lf`, `hl`, `ts`였습니다)
이고, **각 판 장 산문의 20% 이상, 그리고 2,000자 이상을 한 번만 쓰게 되는 짝**만
공유합니다(`--share-report`가 후보마다 수치를 보여 줌). 나머지 장은 판마다 파일 하나입니다.

공유는 무손실이었습니다: 변환기는 공유 본문을 각 판의 몫으로 채운 결과가 그 판의 장과
똑같은지 확인했고, `--share-check`는 각 권과 합본을 공유 원고와 장마다 파일 하나인
원고에서 각각 HTML로 컴파일해 바이트가 같은지 비교했습니다.

**Lean 판에 없어 이 판에서 Lean으로 옮긴 장**(`lf/Maps`, `vfa/Perm` …): Coq 판의 장이
원본이고, 옮긴 Lean 코드가 다 검사되면 `lean/tools/integrate.py`가 공유 장으로 만듭니다.
Coq 판 장의 글을 공유 본문으로 옮기고, Coq 판의 몫은 그 장의 코드와 연습문제 머리를, Lean
판의 몫은 Lean 코드, Lean 판의 레이블, 고쳐 쓴 문단, 토큰을 받습니다. 공유 함수의 이름은
파일 이름이고, 그것이 Typst 예약어나 라이브러리 이름이면 `<이름>-chapter`입니다
(`auto-chapter`, `color-chapter`). 산문 비율의 문턱은
없습니다(옮긴 장은 언제나 공유). 이 도구는 Coq 판 권의 HTML이 바이트까지 같은지, Lean 판
전체가 컴파일되는지, 원고에서 꺼낸 코드가 검사한 코드와 같은지 확인한 다음에만 씁니다.
원고에 들어가지 않는 것(Coq 판과 다르게 옮긴 곳과 그 까닭 들)은 같은 때 그 장의 기록
`lean/deviations/<권>/<장>.toml`에 씁니다. 공유 장의 몫이나 블록을 옮기거나 지우면 그 기록도
고칩니다(`python3 lean/tools/audit.py deviations`가 어긋난 곳을 보여 줌).

**Lean 판에 옮기지 않은 장과 권**(2권의 LibTactics, UseTactics, UseAuto, 5권 Verifiable C):
Lean 판은 그 자리에 이 판이 쓴 안내 장을 둡니다. 원래 장이 무엇이며 왜 옮기지 않았는지,
원래 장을 어디서 읽을 수 있는지 알리는 장입니다. 두 판이 함께 쓰는 것은 Coq 판 장의 제목과,
안내 장이 원래 시리즈의 말로 인용하는 문단뿐이고, 공유 원고의 파일에 상수로 둡니다
(`common/plf/libtactics.typ`의 `LIBTACTICS-TITLE`, `common/vc/volume.typ`의 `VC-TITLE`,
`common/vc/verif_sumarray.typ`의 `VST-TOOLCHAIN`). Coq 판의 장은 그 상수를 쓰도록 바꿀 뿐이어서
Coq 판의 출력은 바이트까지 그대로입니다.

### 공유 장을 고칠 때

- 두 판에 같은 문장: 공유 본문(`common/…`)을 고칩니다.
- 한 판의 문장만: 그 문장이 공유 본문에 있으면, 그 자리를 `#part("새 이름")`으로 바꾸고 두
  판의 `parts`에 각자의 문장을 넣습니다. 이미 `part` 안이면 그 판의 몫만 고칩니다.
- 판마다 다른 인라인 코드: 본문에 `#t[`정본 철자`]`, 다른 판의 `tokens`에 그 철자.
- `SHARE-REVIEW.md`는 두 판이 거의 같게 쓰지만 공유하지 않은 문단의 목록입니다(유사도
  95% 이상과 85~95%, 변환기가 만든 때의 것). 한쪽 문구를 다른 쪽에 맞추면 손으로 공유할
  수 있습니다(아래 "공유 ↔ 독립").

### 공유 ↔ 독립

- 변환기로는 더 이상 하지 않습니다(변환기는 `typst/`에 쓰지 못함). 공유를 시험해 보려면
  `--out`으로 다른 곳에 쓰고 비교합니다.
- 손으로 독립시키기: 판의 장 파일에서 `#장(..side(…))` 줄을 공유 함수의 본문으로 바꾸고
  `#id("k")`는 `ids`의 레이블로(제목 줄 끝의 `<…>`), `#t[…]`는 그 판의 철자와 조사로,
  `#part("p")`는 `parts`의 내용으로 바꿉니다.
- 손으로 공유하기: 위의 반대. 같은 문장은 함수 본문에, 다른 것은 `id`·`t`·`part`로.

### 언어 추가하기

라이브러리(`lib/`)와 공유 본문(`common/`)은 판을 하나도 알지 않습니다. 새 언어(예:
Agda)는 **제 디렉터리에 파일을 더하는 것만으로** 됩니다(`sample/agda/`가 실제 예):

1. `typst/agda/profile.toml`: `key`, `name`, `batchim`(이름 끝에 받침이 있나), `rieul`, `code`.
2. `main.typ`, 권마다 `<권>/main.typ`, `<권>/volume.typ`(다른 판의 것을 본뜸).
3. 공유 장마다 그 판의 몫 `<권>/<장>.typ`: 공유 본문을 import하고 `ids`, `tokens`, `parts`를
   줍니다(본문이 부르는 열쇠를 모두. 빠지면 컴파일이 무엇이 빠졌는지 알려 줌).
4. 공유하지 않는 장은 그 판의 장 파일 하나로 씁니다.

견본: `sample/common/basics.typ`(공유 본문) ← `sample/{coq,lean,agda}/basics.typ`(몫).
`sample/agda/`에 더한 파일은 `profile.toml`, `main.typ`, `volume.typ`, `basics.typ`,
`basics.links.tsv`뿐입니다. 구문 강조 정의가 Typst에 없는 언어는 강조 없이 나옵니다(넣고
싶으면 `lib/syntaxes/`와 `lib/code.typ`의 `SYNTAXES`). 링크 표의 주석 건너뛰기는
`lib/code.typ`의 `COMMENT-RULES`에 그 언어가 있을 때만 합니다.

### 프로필의 다른 함수

판 전체에 통하는 말은 프로필에서 옵니다. 빌드 스크립트가 `--input sf-lang=coq`(또는
`lean`, …)을 넘기고, 라이브러리는 `typst/<열쇠>/profile.toml`을 읽습니다.

- `#langname()`, `#langname("은")` → 언어 이름과 조사(위).
- `#tok("admitted")` → 프로필 `[tokens]`의 토큰을 인라인 코드로(`Admitted` / `sorry`). 판의
  몫 없이 통째로 `#include`하는 공유 장(`sample/common/elements.typ`)에서 씁니다.
- `#snippet("basics/day")` → `<판 디렉터리>/snippets/basics/day.typ`를 끼워 넣음.
- `#only("coq")[…]`, `#except("lean")[…]`, `#variant(coq: […], lean: […], default: […])`:
  판 열쇠로 고름. 새 언어를 더하면 이 호출들을 모두 고쳐야 하므로 공유 본문에는 쓰지 않고
  `#part`를 씁니다.
- `sf-lang` → 현재 열쇠 문자열, `profile` → 프로필 사전 (`profile.name` …).

이 함수들은 프로필이 있어야 하므로 `--input sf-lang=…` 없이 빌드하면 무엇이 필요한지
알려 주며 실패합니다. 판 디렉터리의 `profile.toml`의 `key`가 `sf-lang`과 다르면 역시 실패.

프로필 파일 예(`typst/lean/profile.toml`):

```toml
key = "lean"
name = "Lean"
batchim = true   # 이름 끝 음절에 받침이 있는가 (린). 없으면 조사를 쓴 그대로 둠
rieul = false    # 그 받침이 ㄹ인가 (으로/로)
code = "lean"    # 이 판 코드 블록의 언어
[tokens]
admitted = "sorry"
```

## HTML 출력과 스타일시트

- 모든 HTML 문서 맨 앞에 `<link rel="stylesheet" href="(../)sf.css">`를 둡니다. Typst는
  `<head>`에 무엇을 넣는 방법이 없어 `<body>` 안에 두며, 이는 표준에 맞습니다(stylesheet
  `link`는 body-ok). bundle은 `sf.css`를 자산으로 함께 내고, HTML 파일 하나 빌드는 빌드
  스크립트가 옆에 씁니다. 스타일시트는 글꼴을 정하지 않고, `[fonts]`가 정한 글꼴은 그 끝의
  `:root` 규칙이 됩니다(`lib/fonts.typ`의 `site-stylesheet`, 위 [글꼴](#글꼴)).
- 제목은 `h2`부터 시작합니다(Typst가 `h1`을 문서 제목용으로 남겨 둠). 표제지의 제목만 `h1`.
  합본의 표지(`index.html`)에서는 `h1` 바로 다음 차례 제목도 `h2`입니다(권 속의 차례는 `h3`).
- 표제지의 저자는 `div.authors > span.author`이고 이름 사이의 ", "는 글입니다(`</span>, <span …>`).
  글로 읽는 도구가 이름이 붙어 읽지 않게 하며, 보이는 모습은 전과 같습니다.
- `div.sf-cover`(합본 표지 `index.html`의 표지 그림, base64 SVG)는 웹용입니다. 표지를 따로 갖는
  도구(EPUB)는 이 클래스로 알아보고 버립니다. 클래스는 이미 알맞은 표지이므로 바꾸지 않았습니다.
- 레이블이 있는 제목·앵커는 링크가 없어도 언제나 id를 씁니다(라이브러리가 강제).

## 변경 기록

- v0.1 (2026-12-22): 첫 판. API 모양, 레이블 규칙(`-` 구분, `.`·`:` 금지), 이스케이프 규칙,
  링크 표 형식.
- v0.2 (2026-12-22): 구현 완료.
  - `--input sf-edition`(판 디렉터리)과 `snippet`의 위치 `<판 디렉터리>/snippets/`.
    프로필 이름을 소문자 `sf-lang`, `profile`로(대문자는 상수에만).
  - `edition(stylesheet:)`, `lib/html/sf.css`, 모든 HTML 문서의 stylesheet 링크, bundle 자산.
  - `volume(subtitle:)`, `chapter.with(numbered: false)`의 뜻 명시.
  - 각주: PDF·bundle은 장마다, HTML 파일 하나는 이어서 번호.
  - ```` ```bnf ````가 HTML에서도 문법 표가 됨(전에는 `pre`).
  - 링크 표: 모든 언어에 같은 식별자 규칙, Lean 주석 규칙, 강조 조각 여럿에 걸친 토큰.
  - 빌드 결과 경로(`book.pdf`, `book.html`, `site/`, `<형식>.log`)와 `--no-pdf-tags`.
- v0.3 (2026-12-22): 공유 원고.
  - `typst/common/`(Coq·Lean 판), `typst/lean/common/`(Lean 판의 두 권)의 공유 장: 본문을
    함수 `#let 장(id, t, part) = […]`로 한 번 쓰고, 판의 장 파일(그 판의 몫)이
    `#장(..side(ids, parts, tokens: tokens))`로 부름(`lib/share.typ`의 `side`).
  - 조사 표 `JOSA-FAMILIES`(은/는 … 이다/다, 이며/며 …)와 `josa-for`. 프로필에 `batchim`이
    없으면 `langname`의 조사는 쓴 그대로(`coq/profile.toml`에서 `batchim`, `rieul`을 뺌).
  - `chapter`는 장 제목을 본문 깊이에서도 찾음(공유 함수가 내놓은 제목과 다음 줄의 `#id`).
  - `xlink`: 합본에서는 언제나 링크, 없는 레이블은 컴파일 오류(전에는 소리 없이 글만 남음).
  - `diagram`: 시작할 쪽에 자리가 넉넉하면 그 자리에 맞춰 줄임(장 제목만 있는 쪽을 없앰).
  - 견본: `sample/common/basics.typ`를 공유 함수로, 판마다 `basics.typ`(몫), 세 번째 언어
    `sample/agda/`. 공유 본문에는 판 열쇠를 아는 `#only`/`#variant`를 쓰지 않음.
- v0.4 (2026-12-22): HTML 출력의 작은 결함 일곱 가지(글로 읽는 도구를 위해).
  - `div.authors`의 이름 사이 ", "를 CSS `::before`에서 글로(`sf.css`의 규칙은 없앰).
  - `span.sf-quiz-solution-show`의 " 보기"를 DOM 글에서 `data-label` + CSS 생성 내용으로.
  - 링크 표의 바깥 주소를 퍼센트 부호화(`code.typ`의 `url-encode`; Rocq 표준 라이브러리 링크 7,340개의
    `<` `>`). HTML·PDF 공통, 이중 부호화 없음.
  - `div.sf-cover`: 클래스가 이미 표지의 표시이므로 그대로 두고 설명만 더함.
  - 합본 표지의 차례 제목이 `h1` 다음에 `h3`이던 것을 `h2`로(HTML만; PDF는 그대로).
  - `div.diagram`의 폭을 `style` 외에 클래스 `diagram-width-<폭>`으로도 냄.
  - `lib/syntaxes/lean.sublime-syntax`: typst-press가 EPUB의 Lean 코드를 칠하는 문법(PDF는 변함없음).
- v0.5 (2026-12-22): 원고가 원본. Lean 코드 검사와 Lean으로 옮긴 장.
  - 변환기 `tools/sf_typst.py`는 `typst/`에 쓰지 못함: `--out DIR`이 꼭 있어야 하고
    `typst/`와 그 안을 거부. 새 출력 루트에는 `lib/`와 `profile.toml`을 복사.
    `--typst-html`·`--share-check`는 그 출력을 검사(`typst/`가 아님).
  - `lib/check.typ`: 코드 검사 표지 `code-role`, `hidden-code`, `code-mark`(아무것도 그리지
    않음). `output`이 표지도 냄. 기존 Lean 원고 14개에 표지 133개(역할)와 숨은 블록 15개를
    넣음. 넣기 전과 뒤의 PDF·HTML·bundle이 바이트까지 같음.
  - Lean 판 코드를 Lean 4.37.1에 맞춤(`lean/records/upgrade-v4.37.1.jsonl`: 코드 18곳, 출력
    6곳, 글 2곳). Lean 코드의 원본은 이제 원고이고, `lean/tools/sfl.py`가 원고에서 꺼내
    검사함(`lean/<권>/modules.toml`).
  - Lean 판에 없던 장을 Lean으로 옮겨 공유 장으로 넣음(`lean/tools/integrate.py`): Coq 판의
    장 글을 `common/`으로 옮기고 Coq 판의 몫은 원래 자리에(Coq 판 출력은 바이트까지 같음),
    Lean 판의 몫은 `lean/<권>/`에. 공유 본문의 장 제목도 `#langname()`을 씀(판마다 다른
    제목은 토큰 `장 제목`). 아직 이 판에 없는 장으로 가는 링크는 Lean 판에서 글만 남는
    몫 `링크 <레이블>`.
  - Lean 판에 새 권 `lean/vfa/`(검증된 함수형 알고리즘: 서문, 옮긴 장, 라이선스).
  - `lean/common/ported.typ`: 권마다 라이선스 장이 옮긴 장의 목록(`modules.toml`의
    `ported-from`, 권의 순서대로)과 원래 시리즈의 MIT 고지를 보여 줌. 옮긴 장은 MIT, 나머지
    Lean 판은 Apache License 2.0.
- v0.6 (2026-12-23): 옮긴 장 둘째 묶음과 그 규약.
  - `pending-link(label, body)`: 판에 아직 없는 장으로 가는 자리(글만). 공유 본문의 몫
    `링크 <레이블>`과 함께, 목표가 들어오면 `lean/tools/audit.py links --fix`가 링크로 바꿈.
  - 공유 함수 이름이 예약어·라이브러리 이름과 겹치면 `<이름>-chapter`(`auto-chapter`,
    `color-chapter`).
  - Coq 판에서 옮긴 장의 레이블은 Lean 판 권을 따르고(`<hl-Auto>`, `<ts-Records>`) 합본에서
    유일함(`integrate.py`가 지키고 `audit.py labels`가 검사).
  - Lean 판 VFA가 Coq 판 VFA의 모든 장을 갖춤. 로드맵은 그 판의 몫이 쓰는 제 그림
    `lean/vfa/figures/roadmap.svg`. Lean 판 TS에 참고 문헌 장(`ts/bib.typ`, Coq 판 PLF의 것).
  - Lean 판에 새 권 `lean/secf/`(6권 보안 기초: Coq 판 SECF의 모든 장과 라이선스. 먼저 들어온
    장의 SpecCT 링크는 몫 `링크 secf-SpecCT`로 미뤘다가 SpecCT가 들어온 뒤 링크로 바꿈).
    공유 본문에서 "Rocq"가 이 판의 언어가 아니라 도구
    Rocq 자체를 가리키는 곳(후기의 연구 프로젝트)은 `[[keep-name]]`으로 두 판 모두
    그대로 씀(`lean/PORTING.md` §5.6).
  - Lean 판에 새 권 `lean/qc/`(5권 _Plausible: Lean에서의 속성 기반 테스팅_: Coq 판 QC의
    QuickChickTool을 뺀 모든 장과 라이선스. 원문의 QuickChick 대신 Lean 라이브러리 Plausible을
    다루고, 명령줄 도구를 다루는 QuickChickTool은 Lean에 대응하는 것이 없어 옮기지 않음).
    Lean 판의 권은 원래 시리즈의 순서를 따름: 1 LF, 2 HL, 3 TS, 4 VFA, 5 QC, 6 SECF.
    Coq 판 QC의 Typeclasses는 Lean 판에서 `<qc-Typeclasses>`(LF의 `<lf-Typeclasses>`와 다른 장).
- v0.7 (2026-12-23): Lean 판에 새 권 `lean/slf/`(6권 분리 논리 기초).
  - Coq 판 SLF의 장 가운데 다 옮긴 장(Basic, Repr, Hprop, Himpl, Triples, Rules, Wand, WPsem,
    Arrays, Records, LibSepMinimal)과 글만 있는 장(로드맵, 서문, 후기, 참고 문헌), 라이선스.
    아직 옮기는 장(WPgen, WPsound, Affine)과 라이브러리 장(LibSepReference, LibSepFmap,
    LibSepVar, LibSepSimpl)은 아직 없고, 권 첫머리의 안내가 그렇다고 말함(그 장들이 다
    들어오면 지울 한 문단). 그 장들로 가는 링크는 몫 `링크 <레이블>`과 `pending-link`.
  - Lean 판의 권은 원래 시리즈의 순서를 따름: 1 LF, 2 HL, 3 TS, 4 VFA, 5 QC, 6 SLF,
    7 SECF(보안 기초는 6권에서 7권으로).
  - 원문이 쓰는 Coq 라이브러리 TLC는 옮기지 않음: Lean 코드는 코어 Lean과 보조 모듈
    `SLF.TLC`(`lean/support/SLF/TLC.lean`, 책에 싣지 않는 검사 도구 쪽 코드)를 씀. 서문,
    권 첫머리의 안내, 라이선스 장이 그렇게 말함.
  - 원문이 같은 이름을 붙인 연습문제 둘(Wand의 `hor_comm`, Rules의
    `eval_like_eta_expansion`)은 Lean 판 상자가 각각 제 Lean 이름을 보임(Wand는
    `[exercises]`에 이름의 목록으로, `lean/PORTING.md` §5.6; 먼저 들어온 Rules는 원고에서).
- v0.8 (2026-12-23): Lean 판 6권을 다 옮김.
  - Coq 판 SLF의 남은 장(WPgen, WPsound, Affine)과 라이브러리 장(LibSepReference, LibSepFmap,
    LibSepVar, LibSepSimpl)이 원고에 들어옴. 6권의 차례는 Coq 판과 같음(WPsem 뒤에 WPgen,
    WPsound, Affine, Bib 뒤에 라이브러리 장 넷과 LibSepMinimal).
  - 권 첫머리 안내의 "아직 옮기는 중" 문단을 지우고, 그 장들로 미뤄 둔 링크를 모두 이음
    (`lean/tools/audit.py links --fix`). 이제 Lean 판에는 몫 `링크 <레이블>`도 `pending-link`도
    없음: LF AltAuto가 가리키던 UseAuto는 이 판에 옮기지 않는 장이라 링크 없는 이름이 됨.
  - `lean/staging/`은 비었음(설명 파일 `README.md`만 남음). 장을 새로 옮길 때는 여전히 거기서
    시작함(`lean/PORTING.md` §1).
  - 장 머리를 바꾸는 `[[prose]]`는 같은 수준의 장 머리로 시작해야 함: Coq 판 LibSepReference의
    절 "구체적인 프로그램을 위한 스코프, 강제 변환, 표기법"은 Lean 판에서 같은 머리 아래 Lean에
    그 코드가 없는 까닭을 적음.
  - Lean 판 4권 서문의 "일부 장만 옮겼다"는 문장을 Coq 판과 같은 문장으로 되돌림(4권은 모든 장을
    옮김).
- v0.9 (2026-12-23): Lean 판이 원래 시리즈의 권 구성을 따름.
  - Lean 판 1~3권(원문 SF in Lean의 LF, Hoare Logic, Type Systems)을 원래 시리즈의 두 권
    `lean/lf/`(1권 논리적 기초)와 `lean/plf/`(2권 프로그래밍 언어 기초)로 다시 묶음. 원래
    시리즈에서 LF에 있는 Slang, Imp, ImpParser, ImpCEvalFun, Extraction, Auto는 1권으로,
    나머지 Hoare Logic 장과 Type Systems 장은 2권으로. 장의 차례는 원래 시리즈를 따르고,
    원문에만 있는 장(UsingLean, Automation, Typeclasses, Slang)은 원문의 자리에 두며 권
    첫머리가 이 판이 더한 장이라고 말함. 권 번호도 원래 시리즈를 따름: 1 LF, 2 PLF, 3 VFA,
    4 QC, 6 SLF, 7 SECF.
  - 레이블 `hl-`·`ts-`는 `lf-`·`plf-`로, 모듈 `HL.`·`TS.`는 `LF.`·`PLF.`로(`lean/PORTING.md`
    §5.10의 "Regrouping Lean volumes"). 공유 원고의 Slang(`lean/common/slang.typ`)은 첫 문단만
    권마다 다름.
  - 글만 있는 장을 원래 자리에 공유 장으로 넣음: 1권과 2권의 로드맵(Lean 판의 장을 더한
    제 그림 `lean/lf/figures/roadmap.svg`, `lean/plf/figures/roadmap.svg`), 2권의 서문과 후기,
    1권의 서문(원래 시리즈의 서문에, Lean 판이 달리 말할 곳은 원문의 서문을 옮긴 몫으로).
    원문의 Hoare Logic·Type Systems 서문은 없앰.
  - `lean/common/ported.typ`: 라이선스 장이 원문에서 온 장(`modules.toml`의 `upstream`,
    Apache License 2.0)과 이 판에서 옮긴 장(`ported-from`, MIT)을 각각 나열함. 두 열쇠가 다
    있는 장(1권 서문)은 두 목록에 다 나옴. 1권과 2권의 라이선스 장은 원문 세 권의 라이선스
    장을 합친 것이고, 어느 장이 어디서 왔는지는 장 목록이 말함.
  - `integrate.py`는 권의 레이블(`volume(id: "plf")`의 `<plf>`)도 Lean 판의 레이블로 앎.
  - 합본 표지 `lean/cover.svg`: 원래 시리즈의 일곱 색 띠.
- v0.10 (2026-12-24): Lean 판이 원래 시리즈의 장을 모두 다룸.
  - 4권 QuickChickTool을 옮김(`lean/qc/quickchicktool.typ`, TImp와 QuickChickInterface 사이).
    QuickChick의 명령줄 도구 대신 이 판이 Lean으로 만든 `qctool`(`lean/qctool/`)을 다룸.
    공유 본문 `common/qc/quickchickinterface.typ`의 도구 이름은 토큰(`#t[`quickChick`]`).
  - 옮기지 않은 장의 안내 장: 2권 끝(Bib 다음)에 LibTactics, UseTactics, UseAuto
    (`lean/plf/libtactics.typ` …, `modules.toml`의 `[notice.…]`), 5권 Verifiable C는 안내 장
    하나와 라이선스 장으로 된 권(`lean/vc/`; 합본의 5권, 따로 만들 때의 입구 `lean/vc/main.typ`).
    Coq 판과는 제목과 인용 문단만 공유 원고의 상수로 함께 씀(위 "어떤 장을 공유하나").
  - `lean/common/ported.typ`: `notice-chapters(vol)`이 안내 장을 나열함(`notice-of`).
- v0.11 (2026-12-24): 릴리스를 Typst 원고로 만듦. 책을 만드는 길이 `verso/` 없이 돎.
  - 라이브러리 상수 `REPOSITORY-URL`(`lib/sf.typ`): 이 한국어판 저장소의 주소. Lean 판이 저장소를
    말하는 곳(1권 서문의 "Lean 파일 내려받기", 3권 서문, 4권 QuickChickTool과 라이선스 장)이
    이 상수로 주소를 보임. `#display`는 문자열도 받음.
  - `lean/LICENSE`, `lean/NOTICE`: 원문의 라이선스 전문과 NOTICE를 `verso/lean/`에서 옮겨 둠.
    라이선스 장이 이 파일과 같은지 `tools/tests/test_lean_integrate.py`가 확인.
  - Coq 판 합본 표지는 `coq/cover.svg`(typst-press도 이것을 씀; 예전의 `verso/coq/cover.svg`와
    같은 파일).
  - Lean 판에서 Coq의 힌트(`Hint Resolve`, `Hint Constructors`, `Hint Extern`, `Hint Rewrite` …)가
    없음을 알리는 문장은 모두 "Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로 …"로 시작함.
    힌트 대신 쓰는 것(`@[simp]`, `@[grind]`, 레이블 속성과 `solve_by_elim using`, `macro_rules`,
    SLF의 `@[triple]`)이 있는 장은 그 장에서 처음 나오는 곳에 "다만 이 장에서는 …를 이용해 어느
    정도 대체합니다."를 덧붙임.
- v0.12 (2026-12-24): 글꼴을 기기에 맞춤.
  - PDF: `--fonts auto`(빌드 스크립트의 기본)가 `lib/fonts.typ`의 후보(`CANDIDATES`: macOS,
    Linux의 Noto CJK·DejaVu Sans, Windows, D2Coding, Typst에 들어 있는 글꼴) 가운데 설치된 것을
    고르고 `--input sf-font-<역할>`로 넘김. 한글을 짤 글꼴이 없는 역할이 있으면 실패. Mac에서는
    `macos` 묶음과 같은 사슬(Coq 판 PDF는 바이트까지 같음). 고정 묶음 `macos`, `noto`와 입력 없는
    `typst compile`(`macos`)은 그대로.
  - 모든 사슬 끝에 화살표만 맡는 New Computer Modern Math: Lean 판 2권의 `↠`가 빈 상자로 나오던
    세 쪽(호어 논리 2부의 본문)을 고침. 다른 쪽과 Coq 판은 그대로.
  - 웹: `lib/html/sf.css`가 글꼴 이름 없이 일반 글꼴 계열만 씀(본문 `serif`, 제목 `sans-serif`,
    코드 `monospace, monospace`).
  - `[fonts]`(`text`, `code`; CSS `font-family` 값)를 `typst-press.toml`과 그보다 앞서는
    `typst-press.local.toml`에서 읽음. PDF는 그 글꼴을 사슬 맨 앞에, 웹은 `sf.css` 끝의 `:root`
    규칙으로(`--input sf-site-text-font`, `sf-site-code-font`). 스크립트의 `--text-font`,
    `--code-font`, `--no-local`, `--show-fonts`. 읽기와 검사는 `tools/sfko/typst_fonts.py`.
  - 릴리스 워크플로의 `books`가 Ubuntu에서 Noto CJK, DejaVu Sans, Noto Color Emoji와 D2Coding으로
    PDF를 만듦(이제 Apple 글꼴이 PDF에 들어가지 않음).

# Verso 원고

이 디렉터리는 《소프트웨어 기초》 Coq(Rocq) 판 7권의 원고입니다. 권마다
[Verso](https://github.com/leanprover/verso) *manual* 장르로 쓴 Lean 프로젝트가 하나씩
있고, [verso-press](https://github.com/2chanhaeng/verso-press)가 Verso가 만든 HTML과
내보낸 쪽 데이터를 읽어 웹 사이트와, 일곱 권을 하나로 묶은 합본 EPUB과 PDF를 만듭니다.
Lean 판 원고는 `books/lean/`에 따로 있습니다.

> 지금 있는 파일은 `tools/sf_verso.py`가 `work/`의 번역에서 만들어 낸 것입니다.
> 변환을 마치고 `work/`와 `tools/`를 지우기 전까지는 이 디렉터리를 손으로 고치지
> 말고, 고칠 것이 있으면 변환기를 고친 뒤 `uv run tools/sf_verso.py <권>`으로 다시
> 만드세요. 그 뒤로는 여기 있는 파일이 유일한 원본이 됩니다.
>
> 표지 파일(`cover.svg`)만은 예외로 지금도 손으로 관리하는 원본입니다. 변환기는 이
> 파일을 만들지도, 덮어쓰거나 지우지도 않고, 있는지와 다른 파일을 가리키지 않는지만
> 검사합니다([표지](#표지) 참고).

## 구성

| 경로 | 내용 |
|---|---|
| `books/coq/<권>/` | 권 하나 = Lake 프로젝트 하나 (`lf`, `plf`, `vfa`, `qc`, `vc`, `slf`, `secf`) |
| `books/coq/<권>/<모듈>.lean` | 책의 뿌리: 표제지(저자, 원문 판, 번역 안내)와 장 목록(`{include 1 …}`) |
| `books/coq/<권>/<모듈>/<장>.lean` | 장 하나. 파일 이름은 원문의 장 이름(`Basics`, `Imp`, …) |
| `books/coq/<권>/<모듈>/<장>/CoqLinks.lean` | 그 장 Coq 코드의 식별자 링크 표 (아래 참고) |
| `books/coq/<권>/<모듈>/Roadmap.lean` | 장 의존 관계 그림 (그림이 있는 권만) |
| `books/coq/<권>/<모듈>/Colophon.lean` | 판권 및 라이선스 (원문 MIT 라이선스 전문) |
| `books/coq/<권>/figures/roadmap.svg` | 로드맵 그림. 글자까지 한국어인 벡터 그림 |
| `books/coq/cover.svg` | 일곱 권 합본의 표지(손으로 관리). EPUB과 PDF에 그대로 들어감. 글자까지 한국어인 벡터 그림이고, 배경 사진(원문 사이트의 사진, Benjamin C. Pierce)을 `data:` 주소로 품고 있어 다른 파일이 필요 없음 |
| `books/coq/<권>/cover.svg` | 그 권의 표지, 같은 구성 (손으로 관리. 지금은 권별 EPUB을 만들지 않으므로 verso-press는 쓰지 않음) |
| `books/coq/<권>/Main.lean`, `lakefile.lean`, `lake-manifest.json`, `lean-toolchain` | 빌드 설정. `Main.lean`은 마지막에 verso-press의 내보내기 단계를 돌림([빌드](#빌드) 참고) |
| `sfverso/` | 모든 권이 함께 쓰는 Lean 패키지: `coq` 코드 블록, 앵커, SVG 그림. Verso와 verso-press의 내보내기 단계(`verso-press-export`)도 여기서 요구함 |
| `sfverso/verso-press-export/` | verso-press의 `export/` 디렉터리 사본(라이선스 포함). verso-press가 공개되면 Git 의존성으로 바꾸고 지울 것 |
| `verso-press.toml` | Coq 판 합본과 Lean 판 합본을 만드는 verso-press 설정(손으로 관리) |

모듈 이름은 원문 Coq 라이브러리의 논리 이름을 따릅니다: `LF`, `PLF`, `VFA`, `QC`,
`VC`, `SLF`, `SECF`. 예를 들어 1권 `Basics` 장은 `books/coq/lf/LF/Basics.lean`이고
모듈 이름은 `LF.Basics`입니다.

## 태그와 쪽 이름

- 장의 태그와 파일 이름은 장 이름입니다: `tag := "Basics"`, `file := "Basics"`.
- 절의 태그는 `장-원문앵커`입니다: `tag := "Basics-lab12"`. `labN`은 원문 웹
  페이지의 앵커(`Basics.html#lab12`)와 같습니다.
- 장 바로 아래 절(`#`)은 웹 사이트에서 쪽 하나가 되며, 쪽 이름은 원문 영어 제목에서
  만든 `file := "Days-of-the-Week"` 입니다. 이름을 바꾸면 그 쪽의 주소가 바뀝니다.
- 장과 절에는 모두 `number := false`가 붙어 있습니다(원문처럼 번호 없음).
- 책의 뿌리 태그는 권 이름(`"lf"`), 로드맵은 `"Roadmap"`, 판권 쪽은 `"Colophon"`입니다.

## 쓰는 법

문단은 한 줄에 하나씩 씁니다. Verso는 Markdown과 비슷하지만 더 엄격합니다.
`* _ [ ] { } ` $ \` 를 글자 그대로 쓰려면 앞에 `\`를 붙입니다(`\_`, `\*`).
문단이 `-`, `+`, `>`, `#`, `:`, `1.` 같은 것으로 시작하면 `\-`, `1\.`처럼 씁니다.

| 무엇 | 쓰는 법 |
|---|---|
| 기울임, 굵게 | `_강조_`, `*굵게*`. 강조 안의 강조는 바깥에 밑줄을 하나 더: `__바깥 _안_ 바깥__` |
| 인라인 코드 | `` `plus_comm` ``. 안에 `` ` ``가 있으면 더 긴 백틱으로 감쌉니다 |
| 같은 권의 장 | `{ref "Basics"}[Basics 장]` |
| 같은 권의 절 | `{ref "Basics-lab12"}[요일]` |
| 참고 문헌 항목 | 정의: `{anchor "Bib-Pierce-2002"}[*\[Pierce 2002\]*]`, 인용: `{anchorRef "Bib-Pierce-2002"}[Pierce 2002]` |
| 다른 권의 장 | `[Imp 장](../lf/Imp/)` (사이트에서 권들이 나란히 있으므로 `../권/장/`. 합본 EPUB과 PDF에서는 그 권의 쪽으로 이어짐) |
| 바깥 링크 | `[Rocq](https://rocq-prover.org/)` |
| 목록 | `* 항목`. 항목 안의 문단, 코드, 하위 목록은 두 칸 들여 씁니다 |
| 인용 | `> 인용문` |
| 그림 | `{svgFigure "../figures/roadmap.svg"}` (Lean 파일 기준 상대 경로) |

### Coq 코드

````
```coq (links := 3)
Definition plus_comm := ∀ n m, n + m = m + n.
```
````

- 코드는 원문 웹 페이지에 보이던 그대로의 평문입니다. `∀`, `→`, `×`, `⇒` 같은 기호와
  아래 첨자 숫자(`l₁`)는 coqdoc이 그린 모양을 그대로 옮긴 것입니다.
- 주석은 번역되어 있습니다. 주석은 마음대로 고쳐도 됩니다.
- 증명도 접지 않고 그대로 보입니다.
- 원문 [[ … ]] 처럼 문단 사이에 끼어 있던 코드도 `coq` 블록입니다.
- OCaml 코드는 ```` ```ocaml ````, 언어가 없는 그림 글(`pre`)은 그냥 ```` ``` ```` 입니다.

`(links := N)`은 그 블록의 **식별자 링크 표** 번호입니다. 표는 같은 장의
`CoqLinks.lean`에 `b3` 같은 문자열로 들어 있고, 한 줄에 링크 하나씩, 코드에 나오는
순서대로 `종류 건너뛸수 토큰 대상`을 탭으로 나눠 적습니다.

```
def	0	plus_comm	coq-Basics-plus_comm
ref	0	nat	https://rocq-prover.org/doc/V9.0.0/corelib//Corelib.Init.Datatypes.html#nat
ref	1	n	#coq-Basics-n_3a_12
ref	0	Basics	@Basics
```

- `def`: 정의 자리. 대상은 앵커 id(`coq-장-원문앵커`)입니다.
- `ref`: 링크. 대상이 `#앵커`면 이 책 안의 정의, `@태그`면 이 책의 장이나 절,
  그 밖은 주소 그대로입니다.
- 빌드할 때 각 토큰을 앞의 토큰 뒤에서부터 찾습니다. 주석 안은 찾지 않고, 식별자를
  가르는 자리도 건너뜁니다(`x`는 `max` 안에서 찾지 않음). `건너뛸수`는 그 사이에 같은
  토큰이 링크 없이 몇 번 나오는지입니다.
- 코드를 고치다가 표와 맞지 않게 되면 빌드가 `Coq block (links := 3): link entry 5
  ('n' …) is not in the code …`처럼 어느 블록, 어느 줄인지 알려 줍니다. 그 줄을 고치거나
  지우면 됩니다. 링크가 필요 없으면 `(links := N)`을 빼도 됩니다.
- 표 번호는 장 안에서만 쓰이므로 블록을 옮겨도 번호를 바꿀 필요가 없습니다.

### 추론 규칙

원문 `.v` 파일의 글자 배치 그대로, 언어 없는 코드 블록에 씁니다.

````
```
L ⊢a- a₁ ∈ l₁    L ⊢a- a₂ ∈ l₂
------------------------------  (T_Plus)
   L ⊢a- a₁+a₂ ∈ join l₁ l₂
```
````

### 절 제목

```
## 요일
%%%
tag := "Basics-lab12"
number := false
%%%
```

제목은 단계를 건너뛸 수 없습니다(`#` 다음에 바로 `###` 불가). 장 바로 아래 절(`#`)에는
`file := "…"`도 있어야 합니다.

## 표지

합본을 위해 `books/coq/`에, 그리고 권마다(`books/coq/<권>/`) 표지 파일 `cover.svg`가
하나씩 있습니다. `verso-press.toml`은 합본의 표지 `books/coq/cover.svg`를 그대로 EPUB과
PDF의 표지로 씁니다. 지금은 권별 EPUB과 PDF를 만들지 않으므로 verso-press는 권별 표지를
쓰지 않지만, 권별 표지도 같은 규칙으로 관리합니다.

- 제목, 저자 같은 글자는 모두 텍스트이고(1200×1600 `viewBox`), 비트맵은 배경 사진
  하나뿐입니다. 사진은 원문 사이트의 표지 사진(Benjamin C. Pierce, MIT 라이선스, 판권
  쪽 참고)이며, 따로 파일을 두지 않고 `<image>`의 `xlink:href`에
  `data:image/jpeg;base64,…` 주소로 들어 있습니다.
- 표지는 다른 파일을 가리키면 안 됩니다. EPUB의 `cover-image`가 이 SVG인데, 서재
  썸네일처럼 표지를 그림(`<img>`)으로 그리는 곳에서는 SVG가 다른 파일을 불러오지 않기
  때문입니다(사진이 바깥 파일이면 사진만 빠집니다). 스크립트(`<script>`, `onload` 같은
  속성)도 쓸 수 없습니다.
- 글자는 읽는 기기의 글꼴로 그려집니다. 기기마다 모양이 조금 다를 수 있고, 한국어
  글꼴이 없는 기기에서는 글자가 제대로 나오지 않을 수 있습니다.

### 표지 고치기

글자와 배치는 텍스트 편집기에서 바로 고칩니다. 사진 데이터는 `<image>` 다음 줄 하나에
(줄바꿈 없이) 모여 있으므로, 그 줄만 건드리지 않으면 나머지는 보통 SVG처럼 읽고
고치고 비교할 수 있습니다. 결과는 브라우저로 `cover.svg`를 열어 확인합니다.

사진을 꺼내 보거나(`photo.jpg`로 저장) 바꾸려면(새 사진 `new-photo.jpg`):

```sh
cd books/coq/lf   # 합본은 books/coq
python3 - cover.svg photo.jpg <<'EOF'
import base64, re, sys
svg, photo = sys.argv[1:]
text = open(svg, encoding="utf-8").read()
data = re.search(r'data:image/jpeg;base64,([^"]*)', text)[1]
open(photo, "wb").write(base64.b64decode(data))
EOF

python3 - cover.svg new-photo.jpg <<'EOF'
import base64, re, sys
svg, photo = sys.argv[1:]
text = open(svg, encoding="utf-8").read()
data = base64.b64encode(open(photo, "rb").read()).decode()
text = re.sub(r'data:image/jpeg;base64,[^"]*',
              lambda _: f"data:image/jpeg;base64,{data}", text, count=1)
open(svg, "w", encoding="utf-8").write(text)
EOF
```

새 사진은 JPEG여야 합니다(PNG라면 주소의 `image/jpeg`도 `image/png`로 바꿉니다). 사진은
표지 크기에 맞게 잘려 그려지므로(`preserveAspectRatio="… slice"`) 크기는 상관없지만, 그대로
EPUB에 들어가므로 1200×1600보다 크게 둘 필요는 없습니다.

`uv run tools/sf_verso.py`(와 `--check`)는 `books/coq/` 안의 `cover.svg`(합본과 일곱 권)가
모두 있는지, 그리고 어느 것도 다른 파일(원격 파일, `books/coq/` 밖의 파일, 없는 파일, 옆에
있는 파일)을 가리키지 않는지 검사하고, 아니면 `COVER …`를 출력하며 실패합니다. 또
`verso-press.toml`의 `volumes`에 `books/coq/` 합본이 한 번, 이 표지(`cover`)와 권
순서(`order`)로 있는지 검사하고, 아니면 `PRESS …`를 출력하며 실패합니다.
`verso-press.toml`의 나머지(Lean 판 합본 등)는 손으로 관리하며 변환기가 쓰지 않습니다.

## 빌드

Lean 도구(elan, lake)가 필요합니다. 처음 한 번은 공유 패키지를 빌드해 Verso를
준비합니다(여기에 Verso와 그 의존성이 받아지고 빌드되며, 모든 권이 이것을 같이
씁니다).

```sh
cd sfverso && lake build && cd ..
cd books/coq/secf
lake build                                 # Lean 원고 검사
lake exe secf --depth 2 --with-html-single # _out/html-multi, _out/html-single, _out/verso-press/pages.json
```

권마다 `Main.lean`은 Verso가 HTML을 쓴 뒤 마지막으로 verso-press의 내보내기
단계(`VersoPress.Export.step`)를 돌려, 쪽마다의 내용을 `_out/verso-press/pages.json`에
씁니다. verso-press는 이 파일을 읽으므로, 이 파일이 없거나 HTML보다 오래되었으면 멈춥니다
(`--delay-html-multi`와 `--resume-html-multi`로 나눠 빌드하지 마세요). 이 단계는
`sfverso`가 요구하는 패키지 `verso-press-export`에 있습니다. verso-press가 아직 공개되지
않아 지금은 그 `export/` 디렉터리를 `sfverso/verso-press-export/`에 복사해 두었으므로,
verso-press의 내보내기 단계가 바뀌면 이 사본도 다시 복사해야 합니다. verso-press가
공개되면 `sfverso/lakefile.lean`의 주석대로 Git 의존성으로 바꾸고 사본을 지웁니다.

verso-press로 사이트, EPUB, PDF 만들기. verso-press는 Lean 프로그램이므로 내려받아 둔
곳(여기서는 저장소 옆의 `../verso-press`)에서 한 번 빌드해 두고, 저장소 루트에서
실행합니다. `--volume software-foundations-ko-coq`는 Coq 판 합본만 다룹니다(빼면 Lean 판
합본까지 모두).

```sh
(cd ../verso-press && lake build)   # ../verso-press/.lake/build/bin/verso-press
VP=../verso-press/.lake/build/bin/verso-press
$VP build --volume software-foundations-ko-coq   # 일곱 권을 차례로 lake exe <권> --depth 2 --with-html-single
$VP site --volume software-foundations-ko-coq    # _site/
$VP epub --volume software-foundations-ko-coq    # _dist/software-foundations-ko-coq.epub
$VP pdf --volume software-foundations-ko-coq     # _dist/software-foundations-ko-coq.pdf, …-dark.pdf
$VP all --volume software-foundations-ko-coq     # site + epub + pdf
```

Coq 코드의 색은 Pygments의 `pygmentize` 2.21.0이 칠합니다
(`uv tool install pygments==2.21.0`, 또는 `VERSO_PRESS_PYGMENTIZE`로 그 경로를 지정).
PDF는 Chromium 계열 브라우저가 인쇄합니다(macOS에서는 Google Chrome, 또는
`VERSO_PRESS_BROWSER`).

`_site/`, `_dist/`에 결과가 생깁니다. 다른 권으로 가는 링크(`../lf/Imp/`)는 사이트에서는
그대로, 합본 EPUB과 PDF에서는 그 권의 쪽으로 이어집니다.

번역 원본(`work/`)에서 원고를 다시 만들고 빠진 것이 없는지 검사하기:

```sh
uv run tools/sf_verso.py secf          # books/coq/secf/ 다시 만들기 + 누락 검사
uv run tools/sf_verso.py --check secf  # 디스크의 books/coq/secf/ 가 변환 결과와 같은지만 검사
```

# Lean 판 원고

이 디렉터리는 《소프트웨어 기초》 Lean 판의 원고입니다.
[Software Foundations in Lean](https://github.com/plclub/sf-in-lean)(이하 "원문")의 세 권,
_Logical Foundations_(논리적 기초), _Hoare Logic_(호어 논리), _Type Systems_(타입 시스템)을
한국어로 옮긴 것입니다. 원문은 처음부터 [Verso](https://github.com/leanprover/verso)
*manual* 장르로 쓰여 있으므로, 원문의 Verso 원고를 그대로 가져와 사람이 읽는 글만 옮겼습니다.
[verso-press](https://github.com/2chanhaeng/verso-press)가 Verso가 만든 HTML과 내보낸 쪽
데이터를 읽어 웹 사이트와, 세 권을 하나로 묶은 합본 EPUB과 PDF를 만듭니다. Coq(Rocq) 판
원고는 `books/coq/`에 따로 있습니다([books/coq/README.md](../coq/README.md)).

> 번역은 AI(Claude)가 한 기계 번역이고, 원저자들이 검토하거나 승인한 것이 아닙니다.
> Coq 판과 달리 이 디렉터리의 파일은 변환기가 만든 것이 아니라 손으로 관리하는 원본입니다.
> 번역을 고칠 때는 장 파일을 바로 고치고, [원문과 대조하기](#원문과-대조하기)의 검사기를
> 돌립니다. 번역 규칙은 저장소 루트의 [translation-guide-lean.md](../../translation-guide-lean.md)에
> 있습니다.

## 원문과 라이선스

- 원문: <https://github.com/plclub/sf-in-lean>
- 번역한 커밋: `UPSTREAM` 파일에 적힌 `a911f31c05703c3028a2c6a922c8044ca71514f6`
  (2026-12-14, 원문 판 0.1.0). 각 권의 표제지에도 같은 커밋이 적혀 있습니다.
- 라이선스: 원문은 [Apache License 2.0](https://www.apache.org/licenses/LICENSE-2.0)이고,
  이 디렉터리(Lean 판 번역과 그 빌드 코드)도 같은 Apache License 2.0으로 배포합니다.
  예외로 `_sfl/VersoPressExport.lean`은 verso-press의 파일을 고친 사본이라 그 머리에 적힌
  대로 MIT 라이선스(verso-press contributors)입니다. 저장소의 나머지(Coq 판과 도구)는 MIT
  라이선스입니다(루트의 `LICENSE`).
- `LICENSE`와 `NOTICE`는 원문 저장소의 같은 이름의 파일을 바이트 그대로 복사한 것입니다.

Apache License 2.0 제4조에 따라 이 디렉터리를 (또는 여기서 만든 사이트, EPUB, PDF를) 배포할
때는 다음을 지킵니다.

- 받는 사람에게 라이선스 사본(`LICENSE`)을 함께 줍니다.
- 원문의 저작권, 특허, 상표, 귀속 고지를 지우지 않고, `NOTICE`에 든 귀속 고지를 함께
  배포합니다.
- 고친 파일에는 고쳤다는 것을 눈에 띄게 밝힙니다.

**이 디렉터리의 파일은 대부분 원문의 파일을 고친 것입니다.** 장 파일은 글을 한국어로
옮겼고, 각 권의 뿌리(`lf/LF.lean`, `hl/HL.lean`, `ts/TS.lean`)는 한국어판 표제지와 라이선스 장을
더해 다시 썼으며, `_sfl/`의 Verso 확장은 한국어판 빌드에 맞게 고쳤습니다([아래](#_sfl이-원문-sflmeta와-다른-점)).
세 권의 표제지가 이것을 밝히고, `_sfl/SFLMeta/`에서 고친 곳에는 대개 `Korean edition`이라고
밝힌 주석이 있습니다. 각 권의 끝에는 `_sfl/License.lean`의 "라이선스" 장이 있어서, 무엇을
고쳤는지 밝히고 `NOTICE`와 `LICENSE`의 내용을 그대로(영어 원문, 코드 블록) 싣습니다. 그래서
사이트, EPUB, PDF가 저장소 없이도 라이선스 사본과 `NOTICE`의 귀속 고지를 함께 담고, 표제지는
이 장으로 연결됩니다. 합본 EPUB과 PDF에서는 권마다 하나씩 세 번 나옵니다(verso-press에는 합본에
한 번만 넣는 방법이 없음). 원문과 바이트까지 같은 파일은 `LICENSE`, `NOTICE`, `_sfl/Bib.lean`,
`_sfl/SFLCompat.lean`과 `_sfl/SFLCompat/`, 산문이 없는 Lean 모듈 세 개(`lf/LF/CustomTactics.lean`,
`ts/TS/StlcCommon.lean`, `ts/TS/AttributeDecls.lean`), 그리고 `_sfl/SFLMeta/`에서 아래에 적지 않은
모듈들입니다.

원문 저장소의 나머지(채점 도구, 스크립트, 테스트, `Makefile`, `lakefile.toml`, `Targets*.lean`,
`LF/Scratch.lean` 같은 작업용 파일)는 가져오지 않았습니다.

## 구성

| 경로 | 내용 |
|---|---|
| `UPSTREAM` | 번역한 원문 커밋 |
| `LICENSE`, `NOTICE` | 원문의 Apache License 2.0 전문과 NOTICE (원문과 같은 파일) |
| `cover.svg` | 세 권 합본의 표지(손으로 관리). 글자는 모두 텍스트이고 비트맵이 없는 벡터 그림이라 다른 파일이 필요 없음. `verso-press.toml`이 EPUB과 PDF의 표지로 씀 |
| `_sfl/` | 세 권이 함께 쓰는 Lake 패키지 `sfl`. 이름이 `_`로 시작하므로 verso-press는 이것을 책으로 보지 않음 |
| `_sfl/SFLMeta.lean`, `_sfl/SFLMeta/` | 원문의 Verso 확장(연습문제, 퀴즈, 접는 블록, BNF, 변형 등)을 한국어판에 맞게 고친 것. `SFLMeta/Ko.lean`에 화면에 나오는 한국어 문구가 모여 있음 |
| `_sfl/SFLCompat.lean`, `_sfl/SFLCompat/`, `_sfl/Bib.lean` | 원문 그대로 (참고 문헌 항목은 번역하지 않음) |
| `_sfl/Credits.lean` | 각 권 서문이 `{include 2 Credits}`로 넣는 "만든 사람들" 절. 번역함 |
| `_sfl/License.lean` | 각 권의 뿌리가 마지막에 `{include License}`로 넣는 "라이선스" 장(한국어판에서 새로 씀, 번호 없음). 한국어판이 고친 것을 밝히는 글과 `NOTICE`, `LICENSE`를 바이트 그대로 옮긴 코드 블록 둘. 두 파일이 바뀌면 이 블록들도 같게 고침(`tools/tests/test_lean_license.py`가 검사) |
| `_sfl/VersoPressExport.lean` | verso-press의 내보내기 단계(`export/VersoPressExport.lean`, verso-press 커밋 9813129) 사본을 Verso `v4.34.0-patch1`에서 컴파일되게 고친 것 |
| `_sfl/lakefile.lean`, `lean-toolchain`, `lake-manifest.json` | 공유 패키지의 빌드 설정. Verso와 그 의존성은 `_sfl/.lake/packages`에 한 번 받아져 세 권이 같이 씀 |
| `lf/`, `hl/`, `ts/` | 권 하나 = Lake 프로젝트 하나. verso-press 사이트와 설정에서의 이름은 `lean-lf`, `lean-hl`, `lean-ts` (Coq 판의 `lf`와 겹치지 않게) |
| `lf/LF.lean`, `hl/HL.lean`, `ts/TS.lean` | 책의 뿌리: 한국어판 표제지(원문 판, 번역 안내, 라이선스)와 원문의 장 목록(`{include …}`), 마지막에 라이선스 장(`{include License}`) |
| `lf/LF/<장>.lean`, `hl/HL/<장>.lean`, `ts/TS/<장>.lean` | 장 하나. 파일 이름, 모듈 이름, Lean 코드는 원문과 같고 글만 옮김 |
| `hl/HL/Slang.lean` | `../../ts/TS/Slang.lean`을 가리키는 심볼릭 링크. 원문처럼 두 권이 한 파일을 함께 씀 |
| `<권>/Main.lean` | 그 권을 렌더링하는 실행 파일(`lean_exe lf` 등). 마지막에 verso-press의 내보내기 단계를 돌림 |
| `<권>/lakefile.lean`, `lean-toolchain`, `lake-manifest.json` | 빌드 설정. 원문 `lakefile.toml`의 `weak.sfl.version`, `weak.sfl.year`, 권마다의 `weak.sfl.volume`을 그대로 옮김 |

`hl`과 `ts`는 `lf`를 요구합니다(장들이 `LF.CustomTactics`와 `LF.Typeclasses`를 가져옴). 그래서
`hl`이나 `ts`를 빌드하면 `lf`의 모듈이 `lf/.lake`에 빌드되므로, 세 권은 한꺼번에 돌리지 말고
`lf`, `hl`, `ts` 순서로 하나씩 빌드합니다.

## 번역한 것과 그대로 둔 것

원문에서 화면에 나오는 글만 옮기고, 나머지는 바이트 단위로 원문 그대로 둡니다. 자세한 규칙은
[translation-guide-lean.md](../../translation-guide-lean.md)에 있습니다.

- **옮긴 것**: `#doc` 제목, 절 제목, 문단, 목록, 인용, 렌더링되는 지시문(`:::full`,
  `:::exercise`, `:::quiz`, `:::quizSolution`, `:::details` 등) 안의 글, `:::details "…"`의 요약
  문구, `bnf` 블록의 괄호 속 설명, 링크와 `{ref …}[…]`의 글, Lean 코드 블록 안의 한 줄 주석(`--`)과
  문서 주석이 아닌 블록 주석(`/- … -/`).
- **그대로 둔 것**: Lean 코드 전부(코드 블록, 인라인 코드, `` {name}`…` `` 같은 역할), `%%%`
  메타데이터, 지시문과 코드 블록을 여닫는 줄, 문서 주석(`/-- … -/`, `/-! … -/`), 문자열
  리터럴, `-- SOLUTION` 같은 표지 주석, `leanOutput` 블록.
- **렌더링되지 않는 블록은 영어 그대로**: 이 판은 원문의 네 변형(student, solutions, terse,
  grading) 가운데 **student 변형**(본문 전체, 해답은 빼고 `sorry`나 `--  여기를 채우세요`로 대신함)만
  렌더링합니다. 그래서 화면에 나오지 않는 `:::terse`, `:::slidebreak`,
  `:::suppressPreviousHeaderWhenTerse`(terse 변형용), `:::solution`(solutions 변형용),
  `:::instructors`, `:::hide`, `:::grade`, `:::gradeTheorem`, `:::autogradedHole`, `:::answer`,
  `:::citation`의 본문, 그리고 개발자 메모 `:::dev`는 번역하지 않고 영어로 둡니다.

연습문제 머리말(`연습문제 ★★ (이름) (고급, 선택)`), 퀴즈의 `퀴즈`와 `해답 보기`, 이름 없는
`:::details`의 `세부 사항` 같은 문구는 원고가 아니라 `_sfl/SFLMeta/Ko.lean`에서 나옵니다.

## `_sfl`이 원문 SFLMeta와 다른 점

`diff -ru ../sf-in-lean/SFLMeta books/lean/_sfl/SFLMeta`(저장소 루트에서, 원문이 저장소 옆에
있을 때)로 정확히 볼 수 있습니다. 요약하면 다음과 같습니다.

| 파일 | 한국어판에서 바꾼 것 |
|---|---|
| `SFLMeta.lean` | `SFLMeta.Ko`를 가져오고 `SFLMeta.Theme`은 뺌 |
| `SFLMeta/Ko.lean` (새 파일) | 블록들이 쓰는 한국어 문구를 한곳에 모은 상수(`EXERCISE_LABEL` = `연습문제`, `QUIZ_LABEL`, `QUIZ_SOLUTION_LABEL` = `해답`, `DETAILS_SUMMARY`, `FILL_IN_HERE`, `TABLE_OF_CONTENTS` = `차례` 등). 용어는 `glossary.md`를 따름 |
| `SFLMeta/Theme.lean` (뺌) | 원문의 사이트 테마. verso-press가 자기 테마(읽는 기기의 밝은/어두운 색을 따름)를 씌우므로 쓰지 않음 |
| `SFLMeta/Exercise.lean` | 머리말을 한국어로 쓰고, `span` 대신 `p` 안의 `strong`, `em`으로 만들며(verso-press가 EPUB에서 강조를 살리도록), 클래스 이름에 `sf-`를 붙임(`sf-exercise` 등). TeX 머리말과 `suggested!` 연습문제의 안내 주석(`SUGGESTED_PROOF`)도 한국어 |
| `SFLMeta/Quiz.lean` | `퀴즈` 이름표, `해답 보기` 단추(`해답`은 `strong`, ` 보기`는 `span.sf-quiz-solution-show`, `summary.sf-summary`). 인쇄(PDF)에서는 해답을 펼쳐 보여 줌 |
| `SFLMeta/Details.lean` | 요약이 없으면 `세부 사항`. 요약을 `summary.sf-summary` 안의 `strong`으로 만들고, 인쇄에서는 본문을 펼침 |
| `SFLMeta/Bnf.lean` | 비단말 기호와 메타변수는 `em`, 단말 기호는 `strong`으로 만들고 표를 `div.sf-bnf`로 감쌈(사이트 모양은 원문과 같음) |
| `SFLMeta/Comment.lean` | 개발자 메모(`:::dev`)는 원저자들을 위한 것이고 번역하지 않으므로, 긴급도나 변형과 상관없이 하나도 렌더링하지 않음(원문은 `NOW` 등 일부를 노란 상자로 보여 줌) |
| `SFLMeta/Diagrams.lean` | 람다 큐브 그림의 이름표를 한국어로(의존 타입, 다형성, 타입 연산자, 구성 계산법) 쓰고, 한글 폭에 맞춰 그림 크기를 넓힘 |
| `SFLMeta/Run.lean` | 원문의 `runVolume`(네 변형 빌드, `.lean` 추출, 빌드 도장, `html-multi` → `html` 이름 바꾸기)을 빼고, 한국어판 빌드에 쓰는 `bookConfig`, `localizeTocHeading`(Verso가 쓴 `Table of Contents` 제목을 `차례`로), `tagSections`([아래](#절의-태그-sflmetatagsections))를 둠 |
| `SFLMeta/Save/SourceRewrite.lean` | `-- SOLUTION … -- END SOLUTION`을 대신하는 줄을 `FILL_IN_HERE`(`--  여기를 채우세요`)로 |

이 밖에 `_sfl/lakefile.lean`은 원문 `lakefile.toml`에서 공유 라이브러리(`SFLMeta`, `SFLCompat`,
`Bib`, `Credits`)만 가져오고 `License`와 `VersoPressExport`를 더한 것이며, 원문의 채점 도구 의존성
(`comparator-autograder`)과 권별 라이브러리, 실행 파일은 없습니다. 권별 라이브러리와 실행 파일은
`lf/`, `hl/`, `ts/`의 Lake 파일에 있습니다.

verso-press는 EPUB을 만들 때 이 블록들의 HTML을 읽습니다. EPUB에서는 접을 수 없으므로
퀴즈의 해답과 `:::details`의 본문을 펼쳐 보여 주도록, 루트의 `verso-press.toml`의 `[classes]`가
위 클래스들(`sf-quiz-solution`, `sf-summary`, `sf-quiz-solution-show` 등)을 어떻게 읽을지 정합니다.

## 절의 태그 (`SFLMeta.tagSections`)

각 권의 `Main.lean`은 책을 `SFLMeta.tagSections`에 통과시킨 뒤 렌더링합니다. 이 함수는 태그가
없는 절마다, 태그가 있는 가장 가까운 윗부분의 태그 뒤에 `--`와 그 아래에서의 자리 번호를 붙인
태그를 줍니다. 예를 들어 `Basics` 장의 둘째 절의 첫째 하위 절은 `Basics--2-1`이고, 사이트에서
`lean-lf/Basics/#Basics--2-1`이 됩니다. 원문이 직접 단 태그(장의 `tag := "Basics"` 등)는 그대로
둡니다.

- Verso는 태그 없는 제목의 `id`를 제목 글자로 만드는데, ASCII가 아닌 글자는 모두 `___`로
  바꾸므로 한국어 제목에서는 읽을 수 없는 `id`가 됩니다.
- Verso `v4.34.0-patch1`은 같은 부분 아래에서 길이가 같은 한국어 제목 둘(`소개`와 `요약` 등)에
  같은 내부 태그를 주고 "Duplicate tag"로 빌드에 실패합니다.
- 이렇게 만든 태그는 영어 원문과 한국어 번역에서 같고(절 구조가 같으므로), 제목을 고치거나
  다시 옮겨도 바뀌지 않습니다. 대신 원문에서 절이 더해지거나 빠지면 그 뒤 절들의 번호가
  바뀝니다.

## 도구 모음

| | Lean 판 (`books/lean/`) | Coq 판 (`books/coq/`) |
|---|---|---|
| Lean | `v4.34.0` (원문과 같음) | `v4.36.0-rc2` |
| Verso | `v4.34.0-patch1` (커밋 8ac48dd, 원문과 같음) | 커밋 a40afc8 |
| 공유 패키지 | `books/lean/_sfl` (의존성은 `_sfl/.lake/packages`) | `sfverso/` (의존성은 `sfverso/.lake/packages`) |
| verso-press 내보내기 단계 | `_sfl/VersoPressExport.lean` (이 Verso에 맞게 고친 사본) | `sfverso/verso-press-export/` (verso-press `export/`의 사본) |

두 판은 Lean과 Verso의 판이 다르므로 Lake 패키지와 `.lake`를 따로 씁니다. elan이 디렉터리마다
`lean-toolchain`을 읽어 맞는 Lean을 고릅니다. verso-press의 내보내기 단계는 Verso
`v4.34.0-patch1`에서 컴파일되지 않아 고친 사본을 두었으므로, 원문이 verso-press가 쓰는 Verso로
옮겨 가면 `VersoPressExport.lean`을 지우고 verso-press의 패키지를 씁니다(파일 머리 주석 참고).

## 빌드

Lean 도구(elan, lake)가 필요합니다. 모든 명령은 저장소 루트에서 실행합니다. 처음 빌드할 때는
`lf`가 `_sfl/.lake/packages`에 Verso와 그 의존성을 받아 빌드하므로 오래 걸립니다(네트워크 필요).

```sh
(cd books/lean/lf && lake build)   # Lean 원고 검사: 1권과 공유 패키지 _sfl
(cd books/lean/hl && lake build)   # lf 다음에, 하나씩
(cd books/lean/ts && lake build)
```

`lake build`는 원고를 검사할 뿐이고, 사이트와 책을 만드는 것은 각 권의 실행 파일입니다.
권 하나를 직접 렌더링하려면(verso-press의 `build`가 하는 일과 같음):

```sh
(cd books/lean/lf && lake exe lf --depth 2 --with-html-single)
# books/lean/lf/_out/html-multi, _out/html-single, _out/verso-press/pages.json
```

verso-press로 사이트, EPUB, PDF 만들기. `--volume software-foundations-ko-lean`은 Lean 판 합본만
다룹니다(빼면 Coq 판 합본까지 모두). verso-press를 빌드해 두는 방법은
[books/coq/README.md의 빌드](../coq/README.md#빌드)와 같습니다.

```sh
VP=../verso-press/.lake/build/bin/verso-press
$VP build --volume software-foundations-ko-lean   # 세 권을 차례로 lake exe lf|hl|ts --depth 2 --with-html-single
$VP site --volume software-foundations-ko-lean    # _site/ 안의 lean-lf/, lean-hl/, lean-ts/
$VP epub --volume software-foundations-ko-lean    # _dist/software-foundations-ko-lean.epub
$VP pdf --volume software-foundations-ko-lean     # _dist/software-foundations-ko-lean.pdf, …-dark.pdf
$VP all --volume software-foundations-ko-lean     # site + epub + pdf
```

`verso-press info`는 합본과 그 표지(`books/lean/cover.svg`)를 보여 줍니다. PDF는 Chromium 계열
브라우저가 인쇄합니다(`verso-press install-browser`로 어느 브라우저를 쓰는지 확인).

## 원문과 대조하기

`tools/sf_lean_check.py`는 빌드하지 않고 번역 파일을 원문 파일과 대조해, 코드, 메타데이터,
문단 수, 인라인 코드와 역할, 링크 대상 등이 원문과 맞는지 검사합니다. 원문 저장소가 저장소
옆(`../sf-in-lean`)에 `UPSTREAM`의 커밋으로 있어야 합니다.

```sh
git -C ../sf-in-lean checkout "$(cat books/lean/UPSTREAM)"   # 원문을 번역한 커밋으로

# 파일 하나
uv run tools/sf_lean_check.py ../sf-in-lean/LF/Basics.lean books/lean/lf/LF/Basics.lean

# 모든 장과 _sfl/Credits.lean (원문의 LF/, HL/, TS/ → books/lean/lf/LF/, hl/HL/, ts/TS/)
uv run tools/sf_lean_check.py --all             # 원문 위치를 바꾸려면 --all PATH
uv run tools/sf_lean_check.py --all -q          # "untranslated" 경고는 목록에서 뺌
```

문제마다 `ERROR 원문줄/번역줄 종류: 설명`이나 `WARNING …` 한 줄을 출력하고 마지막에 요약을
출력합니다. `ERROR`가 하나라도 있으면 종료 상태가 1입니다. `--all`은 각 권의 뿌리(`LF.lean`
등, 한국어판이 다시 썼으므로)를 비교하지 않고, 심볼릭 링크인 `hl/HL/Slang.lean`은
`ts/TS/Slang.lean`으로 한 번만 검사합니다. `ERROR`는 모두 고칩니다. `WARNING`의
"probably untranslated"는 원문과 똑같은 문단이라는 뜻이므로, 빠뜨린 번역인지 옮길 것이 없는
문단인지(예: `ts/TS/Slang.lean` 퀴즈의 선택지 `(A) true    (B) false …`) 하나씩 확인합니다.

## 새 원문 따라가기

원문에 새 커밋이 생기면 다음 순서로 따라갑니다. 원문을 받는 첫 단계와 의존성을 바꾸는 단계는
네트워크가 필요합니다.

1. 원문 저장소를 새 커밋으로 받습니다.

   ```sh
   git -C ../sf-in-lean fetch
   git -C ../sf-in-lean checkout <새 커밋>
   ```

2. 번역한 커밋 이후 무엇이 바뀌었는지 봅니다.

   ```sh
   git -C ../sf-in-lean diff --stat "$(cat books/lean/UPSTREAM)" HEAD -- \
     LF HL TS LF.lean HL.lean TS.lean Credits.lean Bib.lean \
     SFLMeta SFLMeta.lean SFLCompat SFLCompat.lean lakefile.toml lean-toolchain lake-manifest.json
   ```

3. 바뀐 장마다 원문의 차이(`git -C ../sf-in-lean diff "$(cat books/lean/UPSTREAM)" HEAD -- LF/Basics.lean`)를
   번역 파일에 옮깁니다. 코드와 메타데이터는 원문 그대로 가져오고, 바뀐 글만 새로 옮깁니다. 바뀌지
   않은 파일(`CustomTactics.lean` 같은 Lean 모듈, `Bib.lean`, `SFLCompat`)은 원문을 복사합니다.
   그 뒤 `uv run tools/sf_lean_check.py --all`이 `ERROR` 없이 끝날 때까지 고칩니다.
4. 새 장은 원문 파일을 복사해 옮기고, 그 권의 뿌리(`lf/LF.lean` 등)에 원문처럼 `import`와
   `{include …}` 줄을 더합니다(`{include …}`는 마지막 줄인 `{include License}` 앞에). 원문의
   뿌리에서 장 목록이 바뀌었으면 같게 맞춥니다. 장이 없어졌으면 번역 파일과 두 줄을 지웁니다.
5. `SFLMeta`가 바뀌었으면 `_sfl/SFLMeta/`에 옮기되 위 표의 한국어판 변경을 유지합니다.
   `diff -ru ../sf-in-lean/SFLMeta books/lean/_sfl/SFLMeta`가 위 표의 차이만 보여야 합니다.
   `_sfl/Credits.lean`의 바뀐 곳도 옮깁니다.
6. 원문의 `lean-toolchain`이나 Verso 판(`lakefile.toml`의 `rev`)이 바뀌었으면,
   `_sfl/`, `lf/`, `hl/`, `ts/`의 `lean-toolchain`과 `_sfl/lakefile.lean`의 `require` 판을 같게
   바꾸고, 각 디렉터리에서 `lake update`로 `lake-manifest.json`을 새로 만듭니다(`_sfl`부터).
   `VersoPressExport.lean`이 새 Verso에서 컴파일되지 않으면 고칩니다. 원문 `lakefile.toml`의
   `weak.sfl.version`, `weak.sfl.year`가 바뀌었으면 세 권의 Lake 파일에도 옮깁니다.
7. `UPSTREAM`에 새 커밋을 적고, 세 권의 표제지(`lf/LF.lean`, `hl/HL.lean`, `ts/TS.lean`)의
   "원문 판" 줄(판, 커밋, 날짜, Lean 판), `_sfl/License.lean` 첫 문단의 커밋, 날짜, 판, 그리고 이
   문서의 [원문과 라이선스](#원문과-라이선스)를 고칩니다. 원문의 `LICENSE`나 `NOTICE`가
   바뀌었으면 복사하고, `_sfl/License.lean`의 두 코드 블록에도 바이트 그대로 옮깁니다.
8. [빌드](#빌드)의 명령으로 세 권을 빌드하고, verso-press로 사이트와 책을 만들어 확인합니다.

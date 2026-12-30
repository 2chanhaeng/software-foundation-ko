# 번역 지침 (Lean판)

_Software Foundations in Lean_ 의 Verso 원고를 한국어로 옮기는 작업자를 위한
지침입니다. 용어는 [glossary.md](glossary.md)를, 문체는
[translation-guide.md](translation-guide.md)의 "문체" 절을 그대로 따릅니다.
이 문서는 그 위에 Lean판에만 해당하는 것을 정합니다.

> 이 지침이 다루는 Verso 원고(`verso/lean/`)와 그 검사기(`tools/sf_lean_check.py`)는
> 지웠습니다. 둘 다 Git 기록의 커밋 `88771b8`에 남아 있으며(원고는 `books/lean/`), 아래의
> 작업 순서는 지금은 따를 수 없습니다.

Lean판 원고는 Coq판과 달리 **컴파일되는 Lean 파일**입니다. 원고 안의 Lean
코드는 빌드할 때 Lean이 실제로 검사하고, `` {name}`Day` `` 같은 역할(role)도
검사 대상입니다. 그래서 산문 밖의 것을 한 글자라도 건드리면 (오래 걸리는)
빌드가 깨집니다. 원칙은 하나입니다. **사람이 읽는 글만 한국어로 바꾸고,
나머지는 바이트 단위로 그대로 둡니다.**

## 작업 순서

1. `glossary.md`를 끝까지 읽고, `translation-guide.md`의 "문체" 절을 읽습니다.
   `glossary-collected.md`는 표에 없는 용어가 나왔을 때 찾아봅니다.
2. 번역 파일은 장마다 하나인 `verso/lean/lf/LF/<장>.lean`,
   `verso/lean/hl/HL/<장>.lean`, `verso/lean/ts/TS/<장>.lean`과 세 권이 함께
   쓰는 `verso/lean/_sfl/Credits.lean`입니다. 맡은 파일을 **그 자리에서**
   고칩니다. 대조용 원문은 원문 저장소의 같은 경로의 파일(`../sf-in-lean/LF/<장>.lean`,
   `../sf-in-lean/Credits.lean` 등)이므로 고치지 않습니다. 원문 저장소는 저장소
   옆(`../sf-in-lean`)에 `verso/lean/UPSTREAM`의 커밋으로 있어야 합니다
   (`verso/lean/README.md`의 "원문과 대조하기").
   다른 파일도 고치지 않습니다. `hl/HL/Slang.lean`은 `ts/TS/Slang.lean`을
   가리키는 심볼릭 링크이므로 `ts/TS/Slang.lean`을 고칩니다.
3. 파일을 위에서부터 150줄 안팎씩 읽어 가며, 문단 단위로 `Edit`(정확한 문자열
   치환)를 써서 옮깁니다. 파일 전체를 새로 써서 덮어쓰지 않습니다(코드가
   바뀔 위험이 큽니다).
4. 끝까지 옮겼으면 저장소 루트에서 검사기로 원문과 대조합니다.

   ```sh
   # 파일 하나: 원문, 번역 순서
   uv run tools/sf_lean_check.py ../sf-in-lean/LF/<장>.lean verso/lean/lf/LF/<장>.lean
   # 모든 장과 _sfl/Credits.lean
   uv run tools/sf_lean_check.py --all
   ```

   `ERROR`가 하나도 없을 때까지 고칩니다. `WARNING`은 하나씩 확인합니다
   (번역이 빠진 문단인지, 번역할 것이 없는 문단인지).

## 무엇을 옮기고 무엇을 그대로 두는가

| 원고의 요소 | 처리 |
|---|---|
| `#doc (Manual) "제목" =>` 앞의 Lean 머리(`import`, `open`, `set_option` 등) | 그대로 |
| `#doc` 줄의 따옴표 안 제목 | 번역. `"Basics: Functional Programming in Lean"`처럼 `장이름: 부제` 꼴이면 장 이름은 두고 부제만 옮깁니다(`"Basics: Lean으로 하는 함수형 프로그래밍"`). 장 이름뿐이면 번역합니다(`"Preface"` → `"서문"`). 단 본문의 장 제목이 `장이름: 부제` 꼴이 아니어도(`"Logic in Lean"`, `"Typeclasses"`) 서문·후기·만든 사람들 말고는 `"Logic: Lean에서의 논리"`, `"Typeclasses: 타입클래스"`처럼 장 이름을 앞에 둡니다 |
| `%%%` … `%%%` 메타데이터 | 그대로 |
| 절 제목(`#`, `##`, …) | 간결한 명사구로 번역. `#`의 개수는 그대로 |
| 지시문 밖의 문단, 목록, 인용 | 번역 |
| `:::full`, `:::exercise`, `:::quiz`, `:::quizSolution`, `:::details`, `:::ignore`, `:::epigraph`, `:::citation`, `:::diagramWithAlt` 안의 글 | 번역 |
| `:::terse`, `:::instructors`, `:::hide`, `:::solution`, `:::dev`, `:::grade`, `:::gradeTheorem`, `:::slidebreak`, `:::suppressPreviousHeaderWhenTerse` 안의 모든 것 | **그대로.** 이 판에서는 화면에 나오지 않는 부분입니다. 영어인 채로 둡니다 |
| 지시문을 여닫는 줄(`::::exercise (rating := 1) (name := "foo")`, `::::`) | 그대로. 단 `:::details "요약 문구"`의 따옴표 안 문구는 번역합니다 |
| 코드 블록을 여닫는 줄(```` ```lean +error (name := x) ```` 등) | 그대로 |
| `lean`, `recall`, `recallSource`, `leanTerm` 블록 | 코드는 그대로. 주석은 [아래 규칙](#코드-블록-안의-주석)대로 |
| `leanOutput`, `importBlock`, `diagram`, `displayMath` 블록 | 그대로 |
| `display` 블록, 언어 표시가 없는 블록 | 추론 규칙, 수식, 코드, 출력은 그대로. 안에 든 자연어(비형식적 증명의 문장, 설명 낱말)만 번역하고 **줄 수와 들여쓰기, 열 맞춤**을 지킵니다. 번역할 자연어가 없으면 그대로 둡니다 |
| `bnf` 블록 | 괄호 속 설명 문자열만 번역(`("variable")` → `("변수")`). 나머지는 그대로 |
| 인라인 코드 `` `…` `` | 그대로(안에 영어 낱말이 있어도) |
| 코드에 붙은 역할 `` {name}`Day` ``, `` {lean}`1 + 1` ``, `` {tactic}`rfl` `` 등 | 그대로. 문장 안의 위치만 한국어 어순에 맞춥니다 |
| `{ref "Induction"}[next chapter]` | 대괄호 안 글만 번역: `{ref "Induction"}[다음 장]` |
| `{citep Bib.x}[]`, `{citet Bib.x}[]`, `{volumeName "lf"}[]`, `{volumeNumber}[]`, `{sflVersion}[]`, `{include 2 Credits}` 등 | 그대로. 한 문단 안에 있던 것은 번역한 문단에도 빠짐없이 있어야 합니다 |
| `[글](https://…)` | 글만 번역하고 주소는 그대로 |
| `{deftech}_term_`, `{tech}_term_` | 용어를 번역하고, 원문 영어를 그 자리에 적힌 그대로 `key`로 답니다: `{deftech (key := "free variables")}_자유 변수_`, `{tech (key := "substitution")}_치환_`. 원문에 이미 `key`가 있으면 그 값을 둡니다 |

문단의 수와 순서는 원문과 같아야 합니다. 문단을 합치거나 쪼개지 않고, 빈
줄로 나뉜 덩어리 하나를 덩어리 하나로 옮깁니다. 문단 하나는 **한 줄**로
씁니다(원문이 여러 줄로 접혀 있어도). 목록은 항목마다 한 줄로 쓰되 원문의
목록 기호(`*`, `-`, `1.`)와 들여쓰기를 지킵니다. 퀴즈의 선택지 `(A) …`,
`(B) …`처럼 원문이 줄 단위로 늘어놓은 것은 줄을 합치지 않습니다.

### 코드 블록 안의 주석

`lean` 블록(그리고 `recall`, `recallSource`, `leanTerm`) 안에서 옮길 수 있는
것은 두 가지뿐입니다.

- 한 줄 주석 `-- …`
- 문서 주석이 아닌 블록 주석 `/- … -/`

이때 주석 기호, 줄 수, 주석 앞의 코드와 들여쓰기는 그대로 두고 자연어만
바꿉니다. 다음은 **옮기지 않습니다.**

- 문서 주석 `/-- … -/`와 `/-! … -/`. 특히 `#guard_msgs` 앞의
  `/-- info: … -/`는 Lean이 출력과 글자 그대로 비교합니다.
- `-- SOLUTION`, `-- END SOLUTION`, `-- FILL IN HERE`, `-- HIDE`, `-- /HIDE`
  같은 표지 주석(소문자가 없는 주석).
- 문자열 리터럴(`"…"`) 안의 글. 영어 문장이어도 코드입니다.
- 주석 처리된 코드, 실행 결과, 규칙·생성자·가설 이름.

## Verso 마크업에서 조심할 것

Verso의 글은 Markdown과 비슷하지만 더 엄격하고, 틀리면 빌드가 실패합니다.

- 강조는 `_기울임_`, `*굵게*`입니다. 여닫는 기호는 안쪽 글에 붙여 쓰고(`_ 타입 _`
  불가), 조사는 닫는 기호 뒤에 바로 붙입니다(`_귀납 타입_을`). 원문에서 강조된
  구절에 대응하는 한국어 구절에 같은 강조를 씌웁니다.
- 글자로서의 `_ * [ ] { } $ \` 와 백틱은 `\`로 탈출해야 합니다(`\_`, `\*`,
  `\[`). 원문에 있는 탈출은 그대로 두고, 번역하면서 이런 글자를 새로 쓰게
  되면 탈출합니다. 꼭 필요하지 않으면 새로 쓰지 않는 편이 안전합니다.
- 문단이 `#`, `>`, `-`, `+`, `*`, `:`, 숫자와 마침표(`1.`)로 시작하면 제목,
  인용, 목록 등으로 읽힙니다. 원문이 그렇게 시작하지 않았다면 번역문도 그렇게
  시작하지 않게 문장을 씁니다.
- 역할의 중괄호 부분과 그 뒤의 코드·대괄호는 붙어 있어야 합니다
  (`` {name}`Day` ``, `{ref "Basics"}[…]`). 사이에 공백을 넣지 않습니다.
- 백틱, 중괄호, 대괄호, 소괄호의 짝이 맞는지 문단마다 확인합니다.
- 인라인 코드와 한글 사이의 띄어쓰기는 보통의 한국어 맞춤법을 따릅니다.
  조사는 붙여 씁니다(`` `Nat`은 ``, `` {name}`Day`의 ``).

## Lean판에서 정해 둔 것

- 책과 도구 이름은 원어 그대로 씁니다: Lean, Verso, VS Code, InfoView, Lake,
  Mathlib, Rocq. "Lean's"는 "Lean의".
- 시리즈 이름 _Software Foundations in Lean_ 과 권 이름(_Logical Foundations_,
  _Hoare Logic_, _Type Systems_)은 원어 그대로 둡니다.
- 한국어판의 Lean 판은 원래 시리즈의 권 구성을 따릅니다(1권 _Logical
  Foundations_, 2권 _Programming Language Foundations_, …). 이 판의 원고
  (`typst/lean/`)에서 장이 있는 권을 가리킬 때는 원래 시리즈의 권 이름을 씁니다.
  _Hoare Logic_과 _Type Systems_는 _Software Foundations in Lean_의 권을 가리킬
  때만 씁니다.
- 연습문제 머리말("Exercise ★ (name)")과 "해답 보기" 같은 문구는 빌드 도구가
  만들어 내므로 원고에 없습니다. 본문에서 가리킬 때는 용어 사전대로
  "연습문제", "해답", "선택", "고급"이라고 씁니다.
- `sorry`, `rfl`, `simp`처럼 낱말이 그대로 Lean 키워드나 택틱인 것은
  번역하지 않습니다.
- 용어 사전에 없는 Lean 용어는 다음을 씁니다. 그 밖의 새 용어는 용어 사전의
  사용 규칙 5를 따르고, 작업을 마칠 때 어떤 번역어를 골랐는지 보고합니다.

| English | 한국어 | 비고 |
|---|---|---|
| structure | 구조체 | |
| namespace | 네임스페이스 | |
| section (Lean의 `section`) | 섹션 | |
| elaboration / elaborator | 정교화 / 정교화기 | 처음에 "정교화(elaboration)" |
| anonymous constructor | 익명 생성자 | |
| macro | 매크로 | |
| syntax | 구문 | |
| attribute | 속성 | 처음에 "속성(attribute)" |
| simp lemma / simp set | simp 보조정리 / simp 집합 | |
| hole / placeholder | 구멍 / 자리표시자 | |
| quiz | 퀴즈 | |
| work in class | 수업 시간에 풀이 | |
| build | 빌드 | |
| library | 라이브러리 | |
| successor | 후자 | 처음에 "후자(successor)" |
| unary | 일진 | |
| definitionally equal | 정의상 같다 | |
| characterizing lemma | 특성화 보조정리 | |
| simplification rule | 단순화 규칙 | |
| match arm | 매치 분기 | |
| destructuring | 구조 분해 | |
| accessor | 접근자 | |
| infix / prefix / postfix notation | 중위 / 전위 / 후위 표기법 | |
| fully qualified name | 완전히 한정된 이름 | |
| unexpander | 언익스팬더 | 처음에 "언익스팬더(unexpander)" |
| overload / overloading | 오버로딩하다 / 오버로딩 | |
| predecessor | 전자 | 처음에 "전자(predecessor)" |
| delaborator | 역정교화기 | 처음에 "역정교화기(delaborator)" |
| antiquotation | 안티쿼테이션 | 처음에 "안티쿼테이션(antiquotation)" |
| escape (`~`로 Lean 구문으로 돌아가기) | 탈출 / 탈출하다 | |
| metavariable | 메타변수 | |
| tactic combinator | 택틱 조합자 | |
| typeclass synthesis / resolution | 타입클래스 합성 / 타입클래스 해소 | "해결"은 목표를 푸는 뜻으로만 |
| instance implicit (argument) | 인스턴스 암묵적 인자 | |
| core library | 코어 라이브러리 | |
| numeral | 수 리터럴 | Church numeral은 "처치 수" |
| object language | 대상 언어 | |
| syntax category / syntactic category | 구문 범주 | |
| production (문법의) | 생성 규칙 | |
| non-terminal (문법의) | 비단말 기호 | |
| turnstile (`⊢`) | 턴스타일 | |
| operand | 피연산자 | |
| syntax directed | 구문 지향적 | 처음에 "구문 지향적(syntax directed)" |
| derived form | 유도 형식 | |
| side condition | 부수 조건 | |
| compositional | 조합적 | |
| associativity / commutativity (법칙) | 결합 법칙 / 교환 법칙 | 띄어 씁니다 |
| (not) typable / typeable | 타입을 매길 수 있다(없다) | |
| diverge / divergence | 발산하다 / 발산 | |
| helper lemma / auxiliary lemma | 보조 보조정리 | |
| thought exercise | 사고 연습문제 | |

- 비형식적 증명 끝의 `Qed`/`_QED_`는 강조 없이 `∎`로 씁니다.
- 퀴즈 선택지는 명사형으로 씁니다. Yes / No / Not sure → 예 / 아니요 / 잘
  모르겠음, True / False → 참 / 거짓, none of the above → 위의 어느 것도 아님.
  같은 목록의 다른 선택지도 "택틱이 실패함"처럼 명사형으로 맞춥니다.
- `:::details` 요약 문구: "Notation" → "표기법", "Notation: X" → "표기법: X",
  "Notation encoding" → "표기법 구현", "Notation encoding: X" → "표기법 구현:
  X". 그 안의 구절은 "commands, macro rules" → "명령, 매크로 규칙",
  "printing X back" → "X을/를 다시 출력하기"처럼 맞춥니다.
- 절 제목의 "(Optional)"은 "(선택 사항)", "(Advanced)"는 "(고급)"으로 씁니다.

- Coq판에 같은 이름의 장이 있으면(`typst/coq/lf/`, `typst/coq/plf/`의 그 장. 두 판이
  함께 쓰는 본문은 `typst/common/`) 절 제목과 용어를 그 번역에 맞춥니다. 같은
  내용을 가리키는 제목은 같은 한국어 제목을 씁니다.
- `:::autogradedHole`처럼 위 표에 없는 지시문은 줄과 내용을 그대로 둡니다.

- 원문에 오류나 오타가 의심되어도 고치지 않고 원문대로 옮긴 뒤, 작업을 마칠 때
  위치와 함께 보고합니다. 코드나 표지에 문제가 있어 보여도 마찬가지입니다.

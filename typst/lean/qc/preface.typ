// 서문: 이 판의 몫. 본문은 /common/qc/preface.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/qc/preface.typ": preface
#show: chapter

#let ids = (
  "Preface": <qc-Preface>,
  "설치": <qc-Preface--1>,
  "실용 정보": <qc-Preface--2>,
  "권장 인용 형식": <qc-Preface--2-1>,
  "감사의 글": <qc-Preface--3>,
)

#let tokens = (:)

#let parts = (
  // Preface
  "Preface 1": [
_Software Foundations_의 이번 권에서는 Lean용 속성 기반 무작위 테스팅 라이브러리인 Plausible을 소개합니다. 원문의 이 권은 Rocq용 도구 QuickChick을 다루는데, 이 판에서는 그 내용을 Plausible로 옮겼습니다. 두 도구가 다른 곳에서는 본문이 그 차이를 밝혀 둡니다. QuickChick에만 있는 명령줄 도구 `quickChick`을 다루는 원문의 QuickChickTool 장은, 같은 일을 하는 도구 `qctool`을 이 판에서 Lean으로 만들어 옮겼습니다.
],
  // 설치
  "설치 1": [
이 판의 Lean 프로젝트는 Plausible을 Lake 의존성으로 받아 오므로, 따로 설치할 필요가 없습니다. 이 판은 Lean v4.37.1과 Plausible v4.37.0을 씁니다. Plausible은 Apache License 2.0으로 배포되는 라이브러리로, 이 권의 Lean 코드는 그것을 가져다 쓸 뿐이며 이 권에 Plausible의 코드를 싣지는 않았습니다. 직접 만든 Lake 프로젝트에서 Plausible을 쓰려면 `lakefile.toml`에 다음 의존성을 추가하고 `lake update plausible`을 실행하세요.
],
  "설치 2": [
```toml
[[require]]
name = "plausible"
git = "https://github.com/leanprover-community/plausible"
rev = "v4.37.0"
```
],
  "설치 3": [
Plausible은 Lean 릴리스에 맞춘 태그를 붙여 배포합니다(이 판의 Lean 4.37.1에는 `v4.37.0`). Lean 툴체인을 올릴 때는 `rev`를 그 버전에 맞는 태그로 바꾸고 `lake update plausible`을 다시 실행하세요.
],
  "설치 4": none,
  "설치 5": [
(이 책에 실린 출력은 위의 버전들에서 얻은 것입니다. 다른 버전에서는 출력이 조금 다를 수 있습니다.)
],
  "설치 6": [
#link(<qc-QuickChickInterface>)[QuickChickInterface] 장은 Plausible의 참조 매뉴얼 역할을 합니다. 나머지 장들에서는 Plausible의 기능을 좀 더 차근차근 설명합니다.
],
  // 실용 정보
  // 권장 인용 형식
  // 감사의 글
  "감사의 글 1": none,
)

#preface(..side(ids, parts, tokens: tokens))

// 후기: 이 판의 몫. 본문은 /common/qc/postscript.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/qc/postscript.typ": postscript
#show: chapter

#let ids = (
  "Postscript": <qc-Postscript>,
  "앞으로의 방향": <qc-Postscript--1>,
  "추천 읽을거리": <qc-Postscript--2>,
)

#let tokens = (:)

#let parts = (
  // Postscript
  // 앞으로의 방향
  "앞으로의 방향 1": [
원문의 저자들은 QuickChick의 앞으로의 방향으로 다음을 꼽았습니다.
],
  // 추천 읽을거리
  "추천 읽을거리 1": [
이 짧은 과정에서 다룬 내용은 Plausible을 이용한 속성 기반 무작위 테스팅의 입문에 해당합니다. Plausible 자체에 대해서는 저장소(#link("https://github.com/leanprover-community/plausible"))의 문서와 소스를 보세요. 관심 있는 독자를 위해 더 읽어 볼 만한 참고 자료를 몇 가지 소개합니다.
],
  "추천 읽을거리 2": none,
)

#postscript(..side(ids, parts, tokens: tokens))

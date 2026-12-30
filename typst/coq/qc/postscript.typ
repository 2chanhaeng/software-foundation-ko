// 후기: 이 판의 몫. 본문은 /common/qc/postscript.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/qc/postscript.typ": postscript
#show: chapter

#let ids = (
  "Postscript": <qc-Postscript>,
  "앞으로의 방향": <qc-Postscript-lab135>,
  "추천 읽을거리": <qc-Postscript-lab136>,
)

#let parts = (
  // Postscript
  // 앞으로의 방향
  "앞으로의 방향 1": [
앞으로 하려는 일이 많습니다.
],
  // 추천 읽을거리
  "추천 읽을거리 1": [
이 짧은 과정에서 다룬 내용은 QuickChick을 이용한 속성 기반 무작위 테스팅의 입문에 해당합니다. 관심 있는 독자를 위해 더 읽어 볼 만한 참고 자료를 몇 가지 소개합니다.
],
  "추천 읽을거리 2": ```coq
(* 2026-08-24 10:31 *)
```,
)

#postscript(..side(ids, parts))

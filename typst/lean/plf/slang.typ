// Slang: 산술식과 불리언 식: 이 판의 몫. 본문은 /lean/common/slang.typ에 있고, 이 파일은 이 판의 레이블(ids),
// 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/lean/common/slang.typ": slang
#show: chapter

#let ids = (
  "Slang": <plf-Slang>,
  "Slang--1": <plf-Slang--1>,
  "Slang--1-1": <plf-Slang--1-1>,
  "Slang--1-2": <plf-Slang--1-2>,
  "Slang--1-3": <plf-Slang--1-3>,
  "Slang--2": <plf-Slang--2>,
  "Slang--2-1": <plf-Slang--2-1>,
  "Slang--2-2": <plf-Slang--2-2>,
  "Slang--2-3": <plf-Slang--2-3>,
)

#let tokens = (:)

#let parts = (
  "Slang 1": [
    1권 _논리적 기초_에서는 #langname("으로") 정리를 증명하고 함수형 프로그램을 작성하는 기본기를 익히고, 그 뒷부분에서 #langname("을") 사용해 프로그램과 프로그래밍 언어의 성질에 대해 추론하기 시작했습니다. 이 장에서는 다음 장 #link(<plf-Smallstep>)[Smallstep]을 준비하며 *Slang*(_simple language_, 즉 간단한 언어)이라고 부르는 언어를 살펴봅니다. Slang은 단순하지만, 이 언어를 통해 프로그래밍 언어의 _구문_과 _의미론_을 명세하는 데 필요한 핵심 개념을 소개하고 그 개념이 #langname()에서 어떻게 구현되는지 보일 수 있습니다.

    (이 장은 이 첫 문단을 빼면 1권 _논리적 기초_의 #xlink(<lf-Slang>)[Slang] 장과 똑같습니다. 1권에서 이미 이 장을 공부했다면 안심하고 다음 장으로 건너뛰어도 됩니다.)
  ],
)

#slang(..side(ids, parts, tokens: tokens))

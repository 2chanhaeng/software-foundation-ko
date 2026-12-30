// Slang: 산술식과 불리언 식: 이 판의 몫. 본문은 /lean/common/slang.typ에 있고, 이 파일은 이 판의 레이블(ids),
// 이 판만의 블록(parts)을 줍니다 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/lean/common/slang.typ": slang
#show: chapter

#let ids = (
  "Slang": <lf-Slang>,
  "Slang--1": <lf-Slang--1>,
  "Slang--1-1": <lf-Slang--1-1>,
  "Slang--1-2": <lf-Slang--1-2>,
  "Slang--1-3": <lf-Slang--1-3>,
  "Slang--2": <lf-Slang--2>,
  "Slang--2-1": <lf-Slang--2-1>,
  "Slang--2-2": <lf-Slang--2-2>,
  "Slang--2-3": <lf-Slang--2-3>,
)

#let parts = (
  "Slang 1": [
    지금까지 #langname("으로") 정리를 증명하고 함수형 프로그램을 작성하는 기본기를 익혔습니다. 이제부터는 방향을 바꾸어, #langname("을") 사용해 프로그램과 프로그래밍 언어의 성질에 대해 추론해 봅니다. 먼저 *Slang*(_simple language_, 즉 간단한 언어)이라고 부르는 언어부터 살펴봅시다. Slang은 단순하지만, 이 언어를 통해 프로그래밍 언어의 _구문_과 _의미론_을 명세하는 데 필요한 핵심 개념을 소개하고 그 개념이 #langname()에서 어떻게 구현되는지 보일 수 있습니다.

    (이 장은 이 첫 문단을 빼면 2권 _프로그래밍 언어 기초_의 #xlink(<plf-Slang>)[Slang] 장과 똑같습니다.)
  ],
)

#slang(..side(ids, parts))

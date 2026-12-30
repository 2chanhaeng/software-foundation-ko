// 후기: 여러 판이 함께 쓰는 본문. 판마다 이 함수를 부르는 장 파일이 있습니다:
// coq/qc/postscript.typ, lean/<권>/postscript.typ.
// 판이 제 것을 넣는 자리: #id("…")는 그 판의 레이블, #t[…]는 그 판이 달리 쓰는 인라인 코드,
// #part("…")는 그 판만의 블록 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *

#let postscript(id, t, part) = [
= 후기
#id("Postscript")

== 앞으로의 방향
#id("앞으로의 방향")

#part("앞으로의 방향 1")

- 귀납적 관계를 만족하는 데이터에 대한 생성기와 축소기의 자동 유도
- Vellum2 테스팅
- DeepSpec 웹 서버
- 테스팅만 다루는 _Software Foundations_ 변형판?

== 추천 읽을거리
#id("추천 읽을거리")

#part("추천 읽을거리 1")

- Koen Claessen과 John Hughes가 ICFP 2000에 발표한 최초의 QuickCheck 논문. #link("https://www.cs.tufts.edu/~nr/cs257/archive/john-hughes/quick.pdf")
- QuickChick 생성기의 정확성을 증명하는 프레임워크에 초점을 맞춘 최초의 QuickChick 논문. #link("https://hal.inria.fr/hal-01162898/document")
- QuickCheck을 이용해 정보 흐름 제어 추상 기계의 비간섭성을 테스트한 사례 연구. #link("https://arxiv.org/abs/1409.0393v2")
- 이 사례 연구의 코드는 GitHub의 QuickChick 조직(#link("https://github.com/QuickChick"))에 Haskell 버전("Testing Noninterference")과 Coq 버전("IFC") 모두 올라와 있습니다.
- 폭넓은 부류의 귀납적 관계에 대해 QuickChick 생성기를 유도하는 방법을 다룬 논문. #link("https://lemonidas.github.io/pdf/GeneratingGoodGenerators.pdf")
- Leo의 박사 학위 논문. #link("https://lemonidas.github.io/pdf/Leo-PhD-Thesis.pdf")

#part("추천 읽을거리 2")
]

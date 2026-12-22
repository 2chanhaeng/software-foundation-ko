import VersoManual
import SFVerso

open Verso.Genre Manual
open SFVerso

#doc (Manual) "후기" =>
%%%
tag := "Postscript"
file := "Postscript"
number := false
%%%

# 앞으로의 방향
%%%
tag := "Postscript-lab135"
file := "Future-Directions"
number := false
%%%

앞으로 하려는 일이 많습니다.

* 귀납적 관계를 만족하는 데이터에 대한 생성기와 축소기의 자동 유도

* Vellum2 테스팅

* DeepSpec 웹 서버

* 테스팅만 다루는 _Software Foundations_ 변형판?

# 추천 읽을거리
%%%
tag := "Postscript-lab136"
file := "Recommended-Reading"
number := false
%%%

이 짧은 과정에서 다룬 내용은 QuickChick을 이용한 속성 기반 무작위 테스팅의 입문에 해당합니다. 관심 있는 독자를 위해 더 읽어 볼 만한 참고 자료를 몇 가지 소개합니다.

* Koen Claessen과 John Hughes가 ICFP 2000에 발표한 최초의 QuickCheck 논문. [https://www.cs.tufts.edu/~nr/cs257/archive/john-hughes/quick.pdf](https://www.cs.tufts.edu/~nr/cs257/archive/john-hughes/quick.pdf)

* QuickChick 생성기의 정확성을 증명하는 프레임워크에 초점을 맞춘 최초의 QuickChick 논문. [https://hal.inria.fr/hal-01162898/document](https://hal.inria.fr/hal-01162898/document)

* QuickCheck을 이용해 정보 흐름 제어 추상 기계의 비간섭성을 테스트한 사례 연구. [https://arxiv.org/abs/1409.0393v2](https://arxiv.org/abs/1409.0393v2)

* 이 사례 연구의 코드는 GitHub의 QuickChick 조직([https://github.com/QuickChick](https://github.com/QuickChick))에 Haskell 버전("Testing Noninterference")과 Coq 버전("IFC") 모두 올라와 있습니다.

* 폭넓은 부류의 귀납적 관계에 대해 QuickChick 생성기를 유도하는 방법을 다룬 논문. [https://lemonidas.github.io/pdf/GeneratingGoodGenerators.pdf](https://lemonidas.github.io/pdf/GeneratingGoodGenerators.pdf)

* Leo의 박사 학위 논문. [https://lemonidas.github.io/pdf/Leo-PhD-Thesis.pdf](https://lemonidas.github.io/pdf/Leo-PhD-Thesis.pdf)

```coq
(* 2026-08-24 10:31 *)
```

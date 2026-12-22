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

축하합니다. 드디어 _Logical Foundations_의 끝에 다다랐습니다!

# 돌아보기
%%%
tag := "Postscript-lab550"
file := "Looking-Back"
number := false
%%%

지금까지 꽤 많은 내용을 다루었습니다. 간단히 되짚어 보면 다음과 같습니다...

* _함수형 프로그래밍_:

  * "선언적" 프로그래밍 스타일(가변 배열이나 포인터 구조 위에서 루프를 도는 대신 불변 자료 구조에 대한 재귀를 사용)

  * 고차 함수

  * 다형성

- 소프트웨어 공학의 수학적 기초인 _논리_:

  ```
                 논리학                        미적분학
          --------------------   ~   ----------------------------
            소프트웨어 공학              기계 공학/토목 공학
  ```

  * 귀납적으로 정의된 집합과 관계

  * 귀납적 증명

  * 증명 객체

* 산업 현장에서도 쓰일 만큼 강력한 증명 보조기인 _Rocq_

  * 함수형 핵심 언어

  * 핵심 택틱

  * 자동화

# 내다보기
%%%
tag := "Postscript-lab551"
file := "Looking-Forward"
number := false
%%%

지금까지 본 내용으로 흥미가 생겼다면, _Software Foundations_ 시리즈의 다음 권들에서 더 읽어 나갈 거리를 여러 갈래로 고를 수 있습니다. 그중 일부는 _Logical Foundations_를 마친 직후에 바로 읽을 수 있도록 쓰였고, 나머지는 2권 _Programming Language Foundations_의 몇몇 장을 먼저 읽어야 합니다. 각 권의 서문(Preface) 장에 선수 지식이 자세히 나와 있습니다.

# 참고 자료
%%%
tag := "Postscript-lab552"
file := "Resources"
number := false
%%%

더 공부하기 좋은 곳을 몇 군데 소개합니다...

* 이 책에는 여러분에게 유용할 만한 주제를 다루는 선택 사항인 장이 몇 개 있습니다. {ref "lf"}[목차]와 {ref "Roadmap"}[장 의존 관계 도표]를 살펴보면 찾을 수 있습니다.

* Rocq에 관한 질문이 있다면 Stack Overflow의 `#coq` 영역([https://stackoverflow.com/questions/tagged/coq](https://stackoverflow.com/questions/tagged/coq))이 훌륭한 커뮤니티 자료입니다.

* 함수형 프로그래밍에 관한 훌륭한 책도 몇 권 소개합니다.

  * Learn You a Haskell for Great Good, Miran Lipovaca 지음 {anchorRef "Bib-Lipovaca-2011"}[\[Lipovaca 2011\]].

  * Real World Haskell, Bryan O'Sullivan, John Goerzen, Don Stewart 지음 {anchorRef "Bib-O_27_Sullivan-2008"}[\[O'Sullivan 2008\]]

  * ...그 밖에도 Haskell, OCaml, Scheme, Racket, Scala, F# 등등에 관한 훌륭한 책이 많이 있습니다.

* Rocq에 관한 참고 자료도 더 소개합니다.

  * Certified Programming with Dependent Types, Adam Chlipala 지음 {anchorRef "Bib-Chlipala-2013"}[\[Chlipala 2013\]].

  * Interactive Theorem Proving and Program Development: Coq'Art: The Calculus of Inductive Constructions, Yves Bertot, Pierre Casteran 지음 {anchorRef "Bib-Bertot-2004"}[\[Bertot 2004\]].

* 핵심 소프트웨어에 형식 검증을 적용한 실제 사례에 관심이 있다면 _Programming Language Foundations_의 후기(Postscript) 장을 보세요.

* Rocq로 검증된 시스템을 만드는 데 응용하는 방법을 알고 싶다면 2017년 DeepSpec Summer School의 강의와 강좌 자료가 아주 좋은 참고 자료입니다. [https://deepspec.org/event/dsss17/index.html](https://deepspec.org/event/dsss17/index.html)

```coq
(* 2026-08-24 09:55 *)
```

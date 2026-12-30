#import "/lib/sf.typ": *
#show: chapter

= 후기 <lf-Postscript>

축하합니다. 드디어 _Logical Foundations_의 끝에 다다랐습니다!

== 돌아보기 <lf-Postscript--1>

지금까지 꽤 많은 내용을 다루었습니다. 그 과정에서 서로 연결된 세 가지 주제를 전개했습니다.

_함수형 프로그래밍_:

- 불변 데이터에 대한 재귀적 정의
- 고차 함수
- 다형성

소프트웨어 공학의 수학적 기초인 _논리학_:

```
       논리학                        미적분학
--------------------   ~   ----------------------------
  소프트웨어 공학              기계 공학/토목 공학
```

- 귀납적으로 정의된 명제와 관계
- 귀납적 증명
- 증명 객체

산업 현장에서도 쓰일 만큼 강력한 증명 보조기인 _Lean_:

- 함수형 프로그래밍 언어
- 증명을 구성하기 위한 택틱
- 증명 자동화

== 내다보기 <lf-Postscript--2>

지금까지 본 내용으로 흥미가 생겼다면, _Software Foundations_ 시리즈의 다음 권들에서 더 읽어 나갈 거리를 여러 갈래로 고를 수 있습니다. 그중 일부는 _Logical Foundations_를 마친 직후에 바로 읽을 수 있도록 쓰였고, 나머지는 2권 _Programming Language Foundations_의 몇몇 장을 먼저 읽어야 합니다. 각 권의 서문(Preface) 장에 선수 지식이 자세히 나와 있습니다.

== 참고 자료 <lf-Postscript--3>

이 권에는 몇몇 주제를 더 깊이 다루는 선택 사항인 절과 연습문제도 들어 있습니다.

Lean에 관한 질문이 있다면 #link("https://leanprover.zulipchat.com/")[Lean 커뮤니티 Zulip]이 질문하고 형식화에 대해 토론하기 좋은 활발한 곳입니다.

다음 책들에서 여러 다른 방향으로 공부를 이어 갈 수 있습니다.

- #link("https://lean-lang.org/functional_programming_in_lean/")[Functional Programming in Lean]은 프로그래밍 언어로서의 Lean을 탐구합니다.
- #link("https://docs.lean-lang.org/theorem_proving_in_lean4/")[Theorem Proving in Lean 4]는 Lean의 논리와 증명 언어를 체계적으로 소개합니다.
- #link("https://leanprover-community.github.io/mathematics_in_lean/")[Mathematics in Lean]은 Lean과 Mathlib을 사용해 형식화된 수학을 전개합니다.

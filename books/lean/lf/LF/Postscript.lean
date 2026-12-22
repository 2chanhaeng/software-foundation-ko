import SFLMeta
open Verso.Genre Manual
open SFLMeta

#doc (Manual) "후기" =>
%%%
tag := "Postscript"
htmlSplit := .never
file := some "Postscript"
%%%

축하합니다. 드디어 _Logical Foundations_의 끝에 다다랐습니다!

# 돌아보기

지금까지 꽤 많은 내용을 다루었습니다. 그 과정에서 서로 연결된 세 가지 주제를 전개했습니다.

_함수형 프로그래밍_:

- 불변 데이터에 대한 재귀적 정의
- 고차 함수
- 다형성

:::slidebreak
:::

소프트웨어 공학의 수학적 기초인 _논리학_:

```
       논리학                        미적분학
--------------------   ~   ----------------------------
  소프트웨어 공학              기계 공학/토목 공학
```

- 귀납적으로 정의된 명제와 관계
- 귀납적 증명
- 증명 객체

:::slidebreak
:::

산업 현장에서도 쓰일 만큼 강력한 증명 보조기인 _Lean_:

- 함수형 프로그래밍 언어
- 증명을 구성하기 위한 택틱
- 증명 자동화

# 내다보기

다음 권들은 이 아이디어들을 프로그래밍 언어 이론과 프로그램 검증으로 이어 갑니다.

- _{volumeName "ts"}[]_는 단순 타입 람다 계산법과 진행·보존 정리를 비롯하여 연산 의미론과 타입 시스템을 다룹니다.

- _{volumeName "hl"}[]_은 명령형 프로그램과 호어 논리를 소개합니다. 호어 논리는 가변 상태를 가진 프로그램의 정확성 성질을 진술하고 증명하기 위한 틀입니다.

두 권 모두 여기서 소개한 정의와 증명 기법을 직접적인 바탕으로 삼습니다.

# 참고 자료

이 권에는 몇몇 주제를 더 깊이 다루는 선택 사항인 절과 연습문제도 들어 있습니다.

Lean에 관한 질문이 있다면 [Lean 커뮤니티 Zulip](https://leanprover.zulipchat.com/)이 질문하고 형식화에 대해 토론하기 좋은 활발한 곳입니다.

다음 책들에서 여러 다른 방향으로 공부를 이어 갈 수 있습니다.

- [Functional Programming in Lean](https://lean-lang.org/functional_programming_in_lean/)은 프로그래밍 언어로서의 Lean을 탐구합니다.
- [Theorem Proving in Lean 4](https://docs.lean-lang.org/theorem_proving_in_lean4/)는 Lean의 논리와 증명 언어를 체계적으로 소개합니다.
- [Mathematics in Lean](https://leanprover-community.github.io/mathematics_in_lean/)은 Lean과 Mathlib을 사용해 형식화된 수학을 전개합니다.

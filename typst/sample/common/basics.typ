// The Basics chapter of the sample, written once for every edition: a
// function of what each edition gives it (typst/lib/share.typ). Each
// edition's chapter file (coq/basics.typ, lean/basics.typ, agda/basics.typ)
// calls it with its labels (`id`), its spelling of the inline code that
// differs (`t`) and its own blocks (`part`). The text is written in the
// words of the Rocq edition (the canonical one). Nothing here names an
// edition: a new language adds its own chapter file and nothing else.
#import "/lib/sf.typ": *

#let basics(id, t, part) = [
= Basics: #langname("으로") 하는 함수형 프로그래밍
#id("Basics")

#epigraph[
  "프로그램을 짜는 것은 증명을 하는 것이고, 증명을 하는 것은 프로그램을 짜는 것이다."
  --- 커리-하워드 대응을 한 줄로 줄인 말
]

== 소개
#id("소개")

프로그래밍의 _함수형 스타일_은 단순하고 일상적인 수학적 직관에 바탕을 둡니다. 어떤 프로시저나 메서드에 부수 효과가 없다면 (효율은 무시할 때) 그것에 대해 알아야 할 것은 입력을 출력으로 어떻게 대응시키는지뿐입니다. 즉, 그것을 단지 수학적 함수를 계산하는 구체적인 방법으로 생각할 수 있습니다.

함수형 언어의 다른 흔한 특징으로는 풍부한 자료 구조를 쉽게 만들고 다룰 수 있게 해 주는 _대수적 데이터 타입_과 _패턴 매칭_, 그리고 추상화와 코드 재사용을 지원하는 _다형적 타입 시스템_이 있습니다. #langname("은") 이 특징을 모두 갖추고 있습니다.#footnote[각주도 공유 원고에 쓸 수 있습니다. #langname("의") 이름은 프로필에서 옵니다.]

#part("intro")

== 데이터와 함수
#id("데이터와 함수")

=== 요일
#id("요일")

다음 선언은 #langname("에게") 데이터 값들의 집합, 즉 _타입_을 정의하라고 지시합니다.

#part("day")

새 타입의 이름은 #link(id("day"))[#t[`day`]]이고, 그 원소는 #link(id("monday"))[#t[`monday`]] 등입니다. 이제 요일을 다루는 함수를 작성할 수 있습니다.

#part("next_working_day")

함수를 정의했으면 몇 가지 예에서 제대로 동작하는지 확인해 봐야 합니다. #t[`Compute`] 명령으로 복합식을 평가해 봅시다.

#part("eval")

#details(summary: [표기법에 관한 참고])[
  코드 블록 안의 이름은 정의로 이어지는 링크입니다. 정의 자체(#link(id("next_working_day"))[여기])도 링크의 목적지가 됩니다. 이 접힌 상자는 HTML에서 `<details>`가 됩니다.
]

=== 연습문제
#id("연습문제")

#exercise(stars: 1, name: "plus_id_exercise")[
  "#t[`Admitted`]"를 지우고 증명을 채우세요. (이 정리에는 가설이 _두_ 개 있다는 점에 유의하세요.)

  #part("plus_id_exercise")
]

#exercise(stars: 3, name: "binary", level: "advanced", optional: true, manual: true)[
  고급·선택·수동 채점 연습문제의 머리말을 보여 주는 예입니다.
]

#quiz[
  다음 식의 값은 무엇일까요?

  #t[`next_working_day (next_working_day saturday)`]

  (A) 월요일 \
  (B) 화요일 \
  (C) 정의되지 않는다

  #solution[
    (B). 토요일 다음 평일은 월요일이고, 그다음 평일은 화요일입니다.
  ]
]
]

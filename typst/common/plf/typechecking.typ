// Typechecking: STLC 타입 검사기: 여러 판이 함께 쓰는 본문. 판마다 이 함수를 부르는 장 파일이 있습니다:
// coq/plf/typechecking.typ, lean/<권>/typechecking.typ.
// 판이 제 것을 넣는 자리: #id("…")는 그 판의 레이블, #t[…]는 그 판이 달리 쓰는 인라인 코드,
// #part("…")는 그 판만의 블록 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *

#let typechecking(id, t, part) = [
= Typechecking: STLC 타입 검사기
#id("Typechecking")

STLC의 #t[`has_type`] 관계는 (어떤 문맥에서) 항이 어떤 타입에 속한다는 것이 무슨 뜻인지를 정의합니다. 하지만 이 관계만으로는 항의 타입이 올바른지 아닌지를 _검사하는_ 알고리즘이 나오지 않습니다.

다행히 #t[`has_type`][을] 정의하는 규칙들은 _구문 지향적(syntax directed)_입니다. 즉, 언어의 구문 형태마다 그 형태의 항에 타입을 줄 때 쓸 수 있는 규칙이 딱 하나씩만 있습니다. 덕분에 타이핑 규칙을 타입 검사 _함수_의 각 절로 그대로 옮기기가 쉽습니다. 이 함수는 항과 문맥을 받아서 그 항의 타입을 반환하거나, 항에 타입을 줄 수 없다는 신호를 보냅니다.

이 짧은 장에서는 그런 함수를 만들고 그것이 올바름을 증명합니다.

#part("Typechecking 1")

== 타입 비교
#id("타입 비교")

먼저 두 타입이 같은지 비교하는 함수가 필요합니다\...

#part("eqb_ty")

#part("타입 비교 1")

#part("eqb_ty_refl")

== 타입 검사기
#id("타입 검사기")

타입 검사기는 주어진 항의 구조를 따라 내려가면서 #t[`Some`] #t[`T`] 또는 #t[`None`][을] 반환하는 방식으로 동작합니다. 부분항의 타입을 알아내려고 재귀 호출을 할 때마다, 그 결과에 패턴 매칭을 해서 #t[`None`][이] 아닌지 확인해야 합니다. 또한 `app` 경우에는 패턴 매칭을 써서 함수의 화살표 타입의 왼쪽과 오른쪽을 꺼냅니다(함수의 타입이 어떤 #t[`T₁₁`][과] #t[`T₁₂`]에 대해 #t[`T₁₁→T₁₂`] 꼴이 아니면 실패합니다).

#part("type_check")

== 여담: 표기법 개선하기
#id("여담: 표기법 개선하기")

#part("여담: 표기법 개선하기 1")

#part("여담: 표기법 개선하기 2")

#part("여담: 표기법 개선하기 3")

#part("여담: 표기법 개선하기 4")

이제 이 표기법들을 써서 같은 타입 검사 함수를 좀 더 명령형처럼 보이는 스타일로 작성할 수 있습니다.

#part("여담: 표기법 개선하기 5")

== 성질
#id("성질")

타입 검사 알고리즘이 올바른지 검증하기 위해, 이 알고리즘이 원래의 #t[`has_type`] 관계에 대해 _건전_하고 _완전_함을 보입니다. 즉, #t[`type_check`][와] #t[`has_type`][이] 같은 부분 함수를 정의한다는 것입니다.

#part("type_checking_sound")

== 연습문제
#id("연습문제")

이 연습문제에서는 #link(id("MoreStlc"))[MoreStlc] 장에서 다룬 확장 기능들을 처리하도록 타입 검사기를 확장합니다. 여러분이 할 일은 아래에서 빠진 경우들을 채우는 것입니다.

#part("eqb_ty__eq")

#part("연습문제 type_check_defn")[
#part("manual_grade_for_type_check_defn")
]

재미 삼아, 이번에는 다음 "메가 택틱"들을 써서 위에서보다 자동화를 조금 더 활용해 건전성 증명을 해 보겠습니다.

#part("invert_typecheck")

#part("연습문제 ext_type_checking_sound")[
#part("연습문제 1")
]

#part("연습문제 ext_type_checking_complete")[
#part("type_checking_complete")
]

#part("연습문제 2")

위에서 우리는 타입 검사 함수를 작성하고 그것이 타이핑 관계에 대해 건전하고 완전함을 증명하는 방법을 보였습니다. 연산 의미론에 대해서도 같은 일을 해 보세요. 즉, #t[`tm`] `→` #t[`option`] #t[`tm`] 타입의 _함수_ `stepf`를 작성하고, 그것이 #link(id("MoreStlc"))[MoreStlc] 장의 #t[`step`]에 대해 건전하고 완전함을 증명하세요.

#part("연습문제 3")

#part("연습문제 valuef_defn")[
#part("valuef")
]

#part("assert")

#part("연습문제 stepf_defn")[
#part("stepf")
]

#part("연습문제 4")

#part("연습문제 sound_valuef")[
#part("sound_valuef")
]

#part("연습문제 complete_valuef")[
#part("complete_valuef")
]

#part("sound_stepf")

#part("연습문제 sound_stepf")[
#part("연습문제 5")
]

#part("연습문제 value_stepf_nf")[
#part("value_stepf_nf")
]

#part("연습문제 complete_stepf")[
#part("complete_stepf")
]

#part("연습문제 6")

#part("연습문제 stlc_impl")[
#part("연습문제 7")

#part("연습문제 8")
]

#part("연습문제 9")
]

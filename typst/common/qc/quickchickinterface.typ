// QuickChickInterface: QuickChick 참조 매뉴얼: 여러 판이 함께 쓰는 본문. 판마다 이 함수를 부르는 장 파일이 있습니다:
// coq/qc/quickchickinterface.typ, lean/<권>/quickchickinterface.typ.
// 판이 제 것을 넣는 자리: #id("…")는 그 판의 레이블, #t[…]는 그 판이 달리 쓰는 인라인 코드,
// #part("…")는 그 판만의 블록 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *

#let quickchickinterface(id, t, part) = [
= #t("장 제목")[QuickChickInterface: QuickChick 참조 매뉴얼]
#id("QuickChickInterface")

#part("QuickChickInterface 1")

#part("QuickChickInterface 2")

#part("QuickChickInterface 3")

== #t[`Show`] 타입클래스
#id("Show 타입클래스")

#part("Show 타입클래스 1")

#part("Show")

몇 가지 기본 타입에 대한 #t[`Show`] 인스턴스는 다음과 같습니다.

#part("Show 타입클래스 2")

#part("Show 타입클래스 3")

#part("nl")

== 생성기
#id("생성기")

=== 기본 타입
#id("기본 타입")

#part("기본 타입 1")

#part("RandomSeed")

#t[`G`] #t[`A`][는] 타입 #t[`A`]에 대한 무작위 생성기의 타입입니다.

#part("G")

#part("기본 타입 2")

#part("run")

#part("기본 타입 3")

#part("semGen")

=== 구조적 조합자
#id("구조적 조합자")

#part("구조적 조합자 1")

#part("구조적 조합자 2")

#part("구조적 조합자 3")

#part("bindGenOpt")

=== 기본 생성기 조합자
#id("기본 생성기 조합자")

#part("기본 생성기 조합자 1")

#part("listOf")

#part("기본 생성기 조합자 2")

#part("elems_")

#part("기본 생성기 조합자 3")

#part("oneOf_")

#part("기본 생성기 조합자 4")

#part("freq_")

#part("기본 생성기 조합자 5")

#part("backtrack")

#part("기본 생성기 조합자 6")

#part("sized")

#part("기본 생성기 조합자 7")

#part("suchThatMaybe")

#part("기본 생성기 조합자 8")

#part("기본 생성기 조합자 9")

#part("기본 생성기 조합자 10")

#part("기본 생성기 조합자 11")

#part("기본 생성기 조합자 12")

#part("기본 생성기 조합자 13")

#part("기본 생성기 조합자 14")

#part("기본 생성기 조합자 15")

#part("기본 생성기 조합자 16")

=== 구간에서 고르기
#id("구간에서 고르기")

위의 조합자들로는 열거와 끌어올리기(lifting)를 통해 원소를 생성할 수 있습니다. 하지만 수치 데이터 타입이라면 가능한 값을 모두 적지 않고 구간에서 고르고 싶을 때가 있습니다.

#part("구간에서 고르기 1")

#part("구간에서 고르기 2")

#part("구간에서 고르기 3")

#part("구간에서 고르기 4")

#part("choose")

=== #t[`Gen`][과] #t[`GenSized`] 타입클래스
#id("Gen과 GenSized 타입클래스")

#part("Gen과 GenSized 타입클래스 1")

#part("GenSized")

#t[`GenSized`]의 인스턴스가 주어지면 #t[`sized`] 함수를 이용해 자동으로 #t[`Gen`][으로] 변환할 수 있습니다.

#part("Gen과 GenSized 타입클래스 2")

생성기에 대한 기본 인스턴스 몇 가지는 다음과 같습니다.

#part("Gen과 GenSized 타입클래스 3")

=== 귀납적 술어를 만족하는 데이터를 위한 생성기
#id("귀납적 술어를 만족하는 데이터를 위한 생성기")

#part("귀납적 술어를 만족하는 데이터를 위한 생성기 1")

#part("GenSizedSuchThat")

#part("귀납적 술어를 만족하는 데이터를 위한 생성기 2")

#part("귀납적 술어를 만족하는 데이터를 위한 생성기 3")

#part("귀납적 술어를 만족하는 데이터를 위한 생성기 4")

#part("귀납적 술어를 만족하는 데이터를 위한 생성기 5")

#part("귀납적 술어를 만족하는 데이터를 위한 생성기 6")

#part("귀납적 술어를 만족하는 데이터를 위한 생성기 7")

== 축소
#id("축소")

=== #t[`Shrink`] 타입클래스
#id("Shrink 타입클래스")

#part("Shrink 타입클래스 1")

#part("Shrink")

몇 가지 기본 데이터 타입에 대한 기본 축소기는 다음과 같습니다.

#part("Shrink 타입클래스 2")

=== #t[`Arbitrary`] 타입클래스
#id("Arbitrary 타입클래스")

#part("Arbitrary 타입클래스 1")

#part("Arbitrary")

=== 생성기 타입클래스 계층
#id("생성기 타입클래스 계층")

#part("생성기 타입클래스 계층 1")

#part("생성기 타입클래스 계층 2")

#part("생성기 타입클래스 계층 3")

== 검사기
#id("검사기")

=== 기본 정의
#id("기본 정의")

#part("기본 정의 1")

#part("Checker")

#part("기본 정의 2")

#part("Checkable")

#part("기본 정의 3")

#part("기본 정의 4")

#part("기본 정의 5")

#part("기본 정의 6")

#part("기본 정의 7")

#part("forAll")

#part("기본 정의 8")

#part("forAllProof")

#part("기본 정의 9")

#part("forAllShrink")

#part("기본 정의 10")

#part("기본 정의 11")

#part("기본 정의 12")

#part("기본 정의 13")

#part("기본 정의 14")

#part("기본 정의 15")

=== 검사기 조합자
#id("검사기 조합자")

#part("검사기 조합자 1")

#part("whenFail")

#part("검사기 조합자 2")

#part("expectFailure")

#part("검사기 조합자 3")

#part("collect")

#part("검사기 조합자 4")

#part("tag")

#part("검사기 조합자 5")

#part("conjoin")

#part("검사기 조합자 6")

#part("implication")

#part("검사기 조합자 7")

#part("검사기 조합자 8")

== 결정 가능성
#id("결정 가능성")

=== #t[`Dec`] 타입클래스
#id("Dec 타입클래스")

#part("Dec 타입클래스 1")

#part("Dec")

#part("Dec 타입클래스 2")

#part("Dec 타입클래스 3")

논리 조합자 인스턴스입니다.

#part("Dec 타입클래스 4")

#part("Dec 타입클래스 5")

#part("Dec 타입클래스 6")

=== #t[`Dec_Eq`] 타입클래스
#id("Dec_Eq 타입클래스")

#part("Dec_Eq")

#part("Dec_Eq 타입클래스 1")

#part("Dec_Eq 타입클래스 2")

#part("Dec_Eq 타입클래스 3")

#part("dec_eq")

#part("Dec_Eq 타입클래스 4")

#part("Dec_Eq 타입클래스 5")

== 인스턴스 자동 유도
#id("인스턴스 자동 유도")

#part("인스턴스 자동 유도 1")

#part("인스턴스 자동 유도 2")

#part("인스턴스 자동 유도 3")

여러 클래스를 한꺼번에 유도하려면 이렇게 씁니다.

#part("인스턴스 자동 유도 4")

#part("인스턴스 자동 유도 5")

#part("인스턴스 자동 유도 6")

#part("인스턴스 자동 유도 7")

#part("인스턴스 자동 유도 8")

- 넓은 범위의 귀납적 관계에 대해 QuickChick 생성기를 유도하는 방법을 다룬 논문입니다. #link("https://lemonidas.github.io/pdf/GeneratingGoodGenerators.pdf")
- Leo 의 박사 학위 논문입니다. #link("https://lemonidas.github.io/pdf/Leo-PhD-Thesis.pdf")
- examples/DependentTest.v

== 최상위 명령과 설정
#id("최상위 명령과 설정")

#part("최상위 명령과 설정 1")

#part("최상위 명령과 설정 2")

#part("최상위 명령과 설정 3")

#part("최상위 명령과 설정 4")

#part("최상위 명령과 설정 5")

#part("최상위 명령과 설정 6")

#part("Args")

#part("최상위 명령과 설정 7")

#part("최상위 명령과 설정 8")

== #t[`quickChick`] 명령줄 도구
#id("quickChick 명령줄 도구")

#part("quickChick 명령줄 도구 1")

- 테스트의 일괄 처리, 컴파일, 실행
- 변이 테스팅
- 테스트와 변이체의 섹션 나누기

#part("quickChick 명령줄 도구 2")

=== 테스트 어노테이션
#id("테스트 어노테이션")

#part("테스트 어노테이션 1")

#part("테스트 어노테이션 2")

#part("테스트 어노테이션 3")

=== 변이체 어노테이션
#id("변이체 어노테이션")

#part("변이체 어노테이션 1")

#part("변이체 어노테이션 2")

=== 섹션 어노테이션
#id("섹션 어노테이션")

#part("섹션 어노테이션 1")

#part("섹션 어노테이션 2")

#part("섹션 어노테이션 3")

#part("섹션 어노테이션 4")

#part("섹션 어노테이션 5")

=== 명령줄 도구 플래그
#id("명령줄 도구 플래그")

#part("명령줄 도구 플래그 1")

#part("명령줄 도구 플래그 2")

#part("명령줄 도구 플래그 3")
]

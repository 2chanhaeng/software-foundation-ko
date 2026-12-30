// 서문: 이 판의 몫. 본문은 /common/vfa/preface.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/vfa/preface.typ": preface
#show: chapter

#let ids = (
  "Preface": <vfa-Preface>,
  "환영합니다": <vfa-Preface--1>,
  "실제 사용 안내": <vfa-Preface--2>,
  "장 사이의 의존 관계": <vfa-Preface--2-1>,
  "시스템 요구 사항": <vfa-Preface--2-2>,
  "연습문제": <vfa-Preface--2-3>,
  "강의 동영상": <vfa-Preface--2-5>,
  "강의자와 기여자를 위한 안내": <vfa-Preface--2-6>,
  "권장 인용 형식": <vfa-Preface--2-7>,
  "감사의 글": <vfa-Preface--3>,
)

#let tokens = (:)

#let parts = (
  // Preface
  // 환영합니다
  "환영합니다 1": [
- 좋은 증명 이론을 갖춘 표현력 있는 언어(이 판에서는 Lean)로 프로그램을 작성합니다.
- Lean에서 그 프로그램이 올바름을 증명합니다.
- 최적화 컴파일러로 컴파일합니다.
],
  "환영합니다 2": [
프로그램이 _효율적_이기를 바란다면 정교한 자료 구조와 알고리즘을 구현해야 할 것입니다. 그리고 Lean은 _순수 함수형_ 언어이므로 순수 함수형 알고리즘이 있으면 도움이 됩니다.
],
  "환영합니다 3": [
이 권에서는 정렬 알고리즘, 이진 탐색 트리, 균형 잡힌 이진 탐색 트리, 우선순위 큐를 명세하고 검증하는(즉 정확성을 증명하는) 방법을 배웁니다. 이 책을 보기 전에 이런 알고리즘과 자료 구조를 어느 정도 이해하고 있어야 하는데, 이는 학부 알고리즘 표준 교재라면 어디에서나 배울 수 있습니다.
],
  "환영합니다 4": [
이 권은 신뢰할 수 있는 소프트웨어의 수학적 토대를 다루는 _Software Foundations_ 시리즈의 제3권을 이 한국어판에서 Lean으로 옮긴 것입니다. 이 판의 1권(_Logical Foundations_)을 바탕으로 하지만 2권에는 의존하지 않습니다. 이 책의 설명은 학부 고학년생부터 박사 과정 학생과 연구자에 이르기까지 폭넓은 독자를 대상으로 합니다.
],
  "환영합니다 5": [
_Software Foundations_의 가장 큰 새로움은 백 퍼센트 형식화되고 기계로 검사되었다는 점입니다. 이 판에서도 본문의 Lean 코드는 모두 Lean이 검사합니다. 이 책은 Lean과 대화식으로 작업하면서 함께 읽도록 만들어졌습니다. 본문의 모든 세부 사항은 Lean으로 완전히 형식화되어 있고, 연습문제도 Lean을 사용해 풀도록 설계되어 있습니다.
],
  // 실제 사용 안내
  // 장 사이의 의존 관계
  "장 사이의 의존 관계 1": [
_Verified Functional Algorithms_를 보기 전에 이 판의 1권 _Logical Foundations_의 다음 장들을 읽고 연습문제를 풀어 두세요: Preface, Basics, Induction, Lists, Poly, Tactics, Logic, IndProp, Maps, 그리고 가능하다면 (ProofObjects), (IndPrinciples).
],
  "장 사이의 의존 관계 2": [
#link(<vfa-Preface>)[Preface] -> #link(<vfa-Perm>)[Perm] -> #link(<vfa-Sort>)[Sort] -> #link(<vfa-SearchTree>)[SearchTree] -> #link(<vfa-Extract>)[Extract] -> #link(<vfa-Redblack>)[Redblack]
],
  "장 사이의 의존 관계 3": [
- #link(<vfa-Sort>)[Sort] -> #link(<vfa-Multiset>)[Multiset] 또는 #link(<vfa-Selection>)[Selection] 또는 #link(<vfa-Decide>)[Decide]
- #link(<vfa-SearchTree>)[SearchTree] -> #link(<vfa-ADT>)[ADT]
- #link(<vfa-Perm>)[Perm] -> #link(<vfa-Trie>)[Trie]
- #link(<vfa-Sort>)[Sort] -> #link(<vfa-Selection>)[Selection] -> #link(<vfa-SearchTree>)[SearchTree] -> #link(<vfa-ADT>)[ADT] -> #link(<vfa-Priqueue>)[Priqueue] -> #link(<vfa-Binom>)[Binom]
],
  "장 사이의 의존 관계 4": [
#link(<vfa-Color>)[Color] 장은 고급 내용이므로, 앞의 장들을 대부분 경험했거나 다른 곳에서 증명 보조기를 사용해 본 경험이 생기기 전에는 시도하지 않는 것이 좋습니다.
],
  // 시스템 요구 사항
  "시스템 요구 사항 1": [
Lean은 Windows, Linux, macOS에서 실행됩니다. Lean을 설치하는 방법은 1권의 서문에 설명되어 있습니다. 이 권의 Lean 코드는 Lean 4.37.1로 검사했습니다.
],
  "시스템 요구 사항 2": none,
  // 연습문제
  "연습문제 1": [
=== 원문의 파일 내려받기 <vfa-Preface--2-4>
],
  "연습문제 2": [
원문의 "배포판" 전체 소스(Coq 스크립트와 HTML 파일 모음)를 담은 tar 파일은 #link("https://softwarefoundations.cis.upenn.edu")에서 받을 수 있습니다. 이 권의 Lean 코드는 원문의 배포판에는 없고, 이 한국어판에서 쓴 것입니다. 이 한국어판 저장소(#link(REPOSITORY-URL))에서 받을 수 있습니다.
],
  "연습문제 3": none,
  // 강의 동영상
  // 강의자와 기여자를 위한 안내
  "강의자와 기여자를 위한 안내 1": [
이 자료를 여러분의 강의에서 사용할 계획이라면 바꾸거나 개선하거나 덧붙이고 싶은 부분이 분명히 생길 것입니다. 원문에 기여하는 방법은 원문 _Logical Foundations_의 서문에 있습니다. 다만 이 권의 Lean 코드는 원문의 것이 아니라 이 한국어판의 것입니다.
],
  // 권장 인용 형식
  // 감사의 글
  "감사의 글 1": none,
)

#preface(..side(ids, parts, tokens: tokens))

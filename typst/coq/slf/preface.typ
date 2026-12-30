// Preface: 강의 소개: 이 판의 몫. 본문은 /common/slf/preface.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/slf/preface.typ": preface
#show: chapter

#let ids = (
  "Preface": <slf-Preface>,
  "환영합니다": <slf-Preface-lab1>,
  "분리 논리": <slf-Preface-lab2>,
  "증명 보조기 안의 분리 논리": <slf-Preface-lab3>,
  "여러 깊이로 읽기": <slf-Preface-lab4>,
  "장 개요": <slf-Preface-lab5>,
  "함께 배포되는 그 밖의 파일": <slf-Preface-lab6>,
  "실무 사항": <slf-Preface-lab7>,
  "시스템 요구 사항": <slf-Preface-lab8>,
  "피드백 환영": <slf-Preface-lab9>,
  "연습문제": <slf-Preface-lab10>,
  "권장 인용 형식": <slf-Preface-lab11>,
  "감사의 글": <slf-Preface-lab12>,
  "Basic": <slf-Basic>,
  "Repr": <slf-Repr>,
  "Hprop": <slf-Hprop>,
  "Himpl": <slf-Himpl>,
  "Triples": <slf-Triples>,
  "Rules": <slf-Rules>,
  "Wand": <slf-Wand>,
  "WPsem": <slf-WPsem>,
  "Arrays": <slf-Arrays>,
  "Records": <slf-Records>,
  "Preface (2)": <lf-Preface>,
)

#let parts = (
  // Preface
  // 환영합니다
  "환영합니다 1": [
이 전자책은 신뢰할 수 있는 소프트웨어의 수학적 토대를 다루는 _Software Foundations_ 시리즈의 제6권입니다.
],
  "환영합니다 2": [
이 책은 명령형 프로그램을 모듈 단위로 검증하는 실용적인 방법인 분리 논리의 기초를 가르칩니다. 특히 프로그램 검증 도구를 만드는 데 필요한 구성 요소를 소개합니다. 하지만 분리 논리를 사용해 자료 구조와 알고리즘에 대해 추론하는 일에 초점을 두지는 않습니다. 이 측면은 C를 위한 프로그램 논리이자 증명 시스템인 Verifiable C를 다루는 _Software Foundations_ 제5권에서 어느 정도 다룹니다. OCaml 프로그램에 대해서는, 이 권에서 소개하는 모든 기법을 바탕으로 만든 도구인 CFML을 소개하는, 아직 쓰이지 않은 권에서 이 측면을 다룰 예정입니다.
],
  "환영합니다 3": [
독자에게 기대하는 사전 지식은 _Software Foundations_ 제1권(_Logical Foundations_)의 내용과 Software Foundations 제2권(_PL Foundations_)에 있는 호어 논리에 관한 두 장(Hoare와 Hoare2)뿐입니다. 제5권은 선수 과목이 아닙니다. 이 책의 설명은 학부 고학년부터 박사 과정 학생과 연구자까지 폭넓은 독자를 대상으로 합니다.
],
  // 분리 논리
  // 증명 보조기 안의 분리 논리
  // 여러 깊이로 읽기
  // 장 개요
  // 함께 배포되는 그 밖의 파일
  "함께 배포되는 그 밖의 파일 1": [
- #link(<slf-LibSepReference>)[LibSepReference]: 처음 두 장에서 사용하는 프로그램 검증 도구를 정의하는 긴 파일로, 그 구현은 나머지 장들 전반에 걸쳐 논의됩니다. 이 강의의 각 장은 앞 장들을 임포트하는 대신 이 모듈을 임포트합니다.
- #link(<slf-LibSepVar>)[LibSepVar]: 프로그램 변수의 형식화와, 변수를 파싱하기 위한 여러 표기법.
- #link(<slf-LibSepFmap>)[LibSepFmap]: 메모리 상태를 표현하는 데 쓰이는 유한 맵의 형식화.
- #link(<slf-LibSepSimpl>)[LibSepSimpl]: 분리 논리의 함축을 자동으로 단순화하는 강력한 택틱을 구현한 펑터.
- #link(<slf-LibSepMinimal>)[LibSepMinimal]: `incr` 함수의 검증까지를 포함하는, 분리 논리 건전성 증명의 최소한의 형식화.
- 그 밖의 `Lib*` 파일은 모두 TLC 라이브러리에서 가져온 것으로, 이 라이브러리는 아래에서 설명합니다.
],
  "함께 배포되는 그 밖의 파일 2": [
TLC 라이브러리는 Arthur Charguéraud가 여러 해에 걸쳐 개발한 범용 이론과 택틱의 모음입니다. 이 강의에서는 설명을 간결하게 하기 위해 TLC 라이브러리를 활용합니다. TLC는 특히 고전 논리를 위한 확장과, 메타 이론에 특히 잘 맞는 택틱들을 제공합니다. TLC에 대한 사전 지식은 필요하지 않으며, 모든 연습문제는 TLC 택틱을 쓰지 않고도 풀 수 있습니다.
],
  "함께 배포되는 그 밖의 파일 3": [
TLC의 고전 논리 측면은 #link(<slf-Hprop>)[Hprop] 장에서 소개합니다. 각 TLC 택틱은 처음 사용될 때 소개합니다. 이 택틱들 대부분은 Software Foundations 제2권(_Programming Language Foundations_)의 #xlink(<plf-UseTactics>)[UseTactics] 장에서도 소개합니다.
],
  // 실무 사항
  // 시스템 요구 사항
  "시스템 요구 사항 1": [
Rocq와 IDE의 설치 방법은 다음 페이지에서 찾을 수 있습니다: `https://www.chargueraud.org/teach/verif/install/install.html`
],
  "시스템 요구 사항 2": [
지금 읽고 있는 파일들은 Rocq 9.0.0 버전에서 테스트했지만, 다른 버전에서도 동작할 수 있습니다.
],
  // 피드백 환영
  "피드백 환영 1": [
적지 않은 양의 피드백을 줄 계획이라면, 주저하지 말고 저자에게 github 저장소의 기여자로 추가해 달라고 요청하세요.
],
  // 연습문제
  "연습문제 1": [
_면책 사항_: (강의자용) 이 권에 대해서는 자동 채점 시스템을 테스트하지 않았습니다. 이 권에 자동 채점을 사용하는 데 관심이 있다면 저자에게 연락해 주세요.
],
  // 권장 인용 형식
  "권장 인용 형식 1": [
여러분의 글에서 이 권을 인용하려면 다음과 같이 해 주세요:
],
  // 감사의 글
  "감사의 글 1": ```coq
(* 2026-08-24 10:09 *)
```,
  // Lean 판에 처음에 없던 장으로 가는 링크 (Lean 판은 그 장이 들어오기 전까지 글자만 씁니다)
  "링크 slf-WPgen": body => link(<slf-WPgen>, body),
  "링크 slf-WPsound": body => link(<slf-WPsound>, body),
  "링크 slf-Affine": body => link(<slf-Affine>, body),
)

#preface(..side(ids, parts))

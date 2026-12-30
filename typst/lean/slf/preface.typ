// Preface: 강의 소개: 이 판의 몫. 본문은 /common/slf/preface.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/slf/preface.typ": preface
#show: chapter

#let ids = (
  "Preface": <slf-Preface>,
  "환영합니다": <slf-Preface--1>,
  "분리 논리": <slf-Preface--2>,
  "증명 보조기 안의 분리 논리": <slf-Preface--3>,
  "여러 깊이로 읽기": <slf-Preface--4>,
  "장 개요": <slf-Preface--5>,
  "함께 배포되는 그 밖의 파일": <slf-Preface--6>,
  "실무 사항": <slf-Preface--7>,
  "시스템 요구 사항": <slf-Preface--7-1>,
  "피드백 환영": <slf-Preface--7-2>,
  "연습문제": <slf-Preface--7-3>,
  "권장 인용 형식": <slf-Preface--7-4>,
  "감사의 글": <slf-Preface--8>,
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

#let tokens = (:)

#let parts = (
  // Preface
  // 환영합니다
  "환영합니다 1": [
이 전자책은 신뢰할 수 있는 소프트웨어의 수학적 토대를 다루는 _Software Foundations_ 시리즈의 제6권을 이 한국어판에서 Lean으로 옮긴 것입니다. 원래 시리즈는 Rocq(옛 Coq)로 쓰였고, 이 판의 Lean 코드는 원문의 Coq 코드를 바탕으로 새로 썼습니다.
],
  "환영합니다 2": [
이 책은 명령형 프로그램을 모듈 단위로 검증하는 실용적인 방법인 분리 논리의 기초를 가르칩니다. 특히 프로그램 검증 도구를 만드는 데 필요한 구성 요소를 소개합니다. 하지만 분리 논리를 사용해 자료 구조와 알고리즘에 대해 추론하는 일에 초점을 두지는 않습니다. 이 측면은 C를 위한 프로그램 논리이자 증명 시스템인 Verifiable C를 다루는 원래 시리즈의 제5권에서 어느 정도 다룹니다. 그 권은 Rocq로 쓴 권이어서 이 판에는 옮기지 않았고, 이 판의 #xlink(<vc-Notice>)[5권]이 그 권을 소개합니다. OCaml 프로그램에 대해서는, 이 권에서 소개하는 모든 기법을 바탕으로 만든 Rocq용 도구인 CFML을 소개하는, 원래 시리즈의 아직 쓰이지 않은 권에서 이 측면을 다룰 예정입니다.
],
  "환영합니다 3": [
독자에게 기대하는 사전 지식은 이 판의 1권(_Logical Foundations_)의 내용과 2권(_Programming Language Foundations_)에 있는 호어 논리에 관한 두 장(#xlink(<plf-Hoare>)[Hoare]와 #xlink(<plf-Hoare2>)[Hoare2])뿐입니다. 원래 시리즈의 제5권은 선수 과목이 아닙니다. 이 책의 설명은 학부 고학년부터 박사 과정 학생과 연구자까지 폭넓은 독자를 대상으로 합니다.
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
- #link(<slf-LibSepSimpl>)[LibSepSimpl]: 분리 논리의 함축을 자동으로 단순화하는 강력한 택틱의 구현. 원문의 펑터는 이 판에서 힙 술어의 연산과 성질을 묶은 타입클래스 `XsimplParams`가 되며, 그 인스턴스는 #link(<slf-LibSepReference>)[LibSepReference]가 줍니다.
- #link(<slf-LibSepMinimal>)[LibSepMinimal]: `incr` 함수의 검증까지를 포함하는, 분리 논리 건전성 증명의 최소한의 형식화.
- 원문의 그 밖의 `Lib*` 파일은 모두 TLC 라이브러리에서 가져온 것입니다. 이 판에서는 그 대신 작은 보조 모듈 `SLF.TLC`를 씁니다. 둘 다 아래에서 설명합니다.
],
  "함께 배포되는 그 밖의 파일 2": [
TLC 라이브러리는 Arthur Charguéraud가 여러 해에 걸쳐 개발한 Rocq용 범용 이론과 택틱의 모음입니다. 원문은 설명을 간결하게 하기 위해 TLC 라이브러리를 활용합니다. TLC는 특히 고전 논리를 위한 확장과, 메타 이론에 특히 잘 맞는 택틱들을 제공합니다. 이 판은 TLC를 옮기지 않았습니다. Lean의 코어 라이브러리에 같은 것이 있으면 그것을 쓰고(예를 들어 고전 논리에는 Lean의 `Classical`을 씁니다), 코어에 없는 몇 가지만 작은 보조 모듈 `SLF.TLC`에 두었습니다. 산술 목표를 푸는 택틱 `math`(Lean의 `lia`를 감싼 것), 정초 관계 `downto`와 `upto`, 정초 귀납법을 설정하는 택틱 `induction_wf`, 그리고 `xapp` 택틱이 찾아 쓸 명세에 붙이는 속성 `triple`이 그것입니다. 이 모듈은 이 판의 Lean 코드를 검사하는 도구에 딸린 코드여서 책에는 싣지 않았습니다. TLC나 `SLF.TLC`에 대한 사전 지식은 필요하지 않습니다.
],
  "함께 배포되는 그 밖의 파일 3": [
원문이 TLC 택틱을 쓰는 곳에서 이 판이 대신 쓰는 Lean의 택틱과 `SLF.TLC`의 택틱은 처음 사용될 때 소개합니다.
],
  // 실무 사항
  // 시스템 요구 사항
  "시스템 요구 사항 1": [
Lean을 설치하는 방법은 이 판의 1권 _Logical Foundations_의 #xlink(<lf-Preface>)[서문]에 설명되어 있습니다.
],
  "시스템 요구 사항 2": [
이 권의 Lean 코드는 Lean 4.37.1로 검사했습니다. 다른 버전에서는 동작하지 않거나 출력이 조금 다를 수 있습니다.
],
  // 피드백 환영
  "피드백 환영 1": [
적지 않은 양의 피드백을 줄 계획이라면, 주저하지 말고 저자에게 원문의 github 저장소의 기여자로 추가해 달라고 요청하세요. 다만 이 권의 번역과 Lean 코드는 원문의 것이 아니라 이 한국어판의 것입니다.
],
  // 연습문제
  "연습문제 1": [
_면책 사항_: (강의자용) 원문은 이 권에 대해 자동 채점 시스템을 테스트하지 않았고, 이 판의 이 권에는 자동 채점 시스템이 없습니다.
],
  // 권장 인용 형식
  "권장 인용 형식 1": [
여러분의 글에서 이 권을 인용하려면 다음과 같이 해 주세요(원문의 인용 형식입니다):
],
  // 감사의 글
  "감사의 글 1": none,
  // 이 장보다 나중에 이 판에 들어온 장으로 가는 링크
  "링크 slf-WPgen": body => link(<slf-WPgen>, body),
  "링크 slf-WPsound": body => link(<slf-WPsound>, body),
  "링크 slf-Affine": body => link(<slf-Affine>, body),
)

#preface(..side(ids, parts, tokens: tokens))

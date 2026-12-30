// 서문: 이 판의 몫. 본문은 /common/qc/preface.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/qc/preface.typ": preface
#show: chapter

#let ids = (
  "Preface": <qc-Preface>,
  "설치": <qc-Preface-lab1>,
  "실용 정보": <qc-Preface-lab2>,
  "권장 인용 형식": <qc-Preface-lab3>,
  "감사의 글": <qc-Preface-lab4>,
)

#let parts = (
  // Preface
  "Preface 1": [
_Software Foundations_의 이번 권에서는 Rocq용 속성 기반 무작위 테스팅 도구인 QuickChick을 소개합니다.
],
  // 설치
  "설치 1": [
이 책의 내용을 따라 하려면 QuickChick을 설치해야 합니다. 이 판은 QuickChick 2.2 이상이 필요하며, 다음 명령을 실행하기만 하면 설치할 수 있습니다:
],
  "설치 2": [
`opam` `install` `coq-quickchick`
],
  "설치 3": [
이미 이전 버전이 설치되어 있다면 다음 명령으로 업그레이드하세요.
],
  "설치 4": [
`opam` `upgrade` `coq-quickchick`
],
  "설치 5": [
(QuickChick 2.2에서 인스턴스를 자동으로 유도하는 명령의 이름이 `Derive`에서 `QCDerive`로 바뀌었기 때문에, 이 책의 예제는 이전 버전에서는 컴파일되지 않습니다.)
],
  "설치 6": [
#link(<qc-QuickChickInterface>)[QuickChickInterface] 장은 QuickChick의 참조 매뉴얼 역할을 합니다. 나머지 장들에서는 QuickChick의 기능을 좀 더 차근차근 설명합니다.
],
  // 실용 정보
  // 권장 인용 형식
  // 감사의 글
  "감사의 글 1": ```coq
(* 2026-08-24 10:31 *)
```,
)

#preface(..side(ids, parts))

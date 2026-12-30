// 서문: 이 판의 몫. 본문은 /common/plf/preface.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/plf/preface.typ": preface
#show: chapter

#let ids = (
  "Preface": <plf-Preface>,
  "환영합니다": <plf-Preface-lab1>,
  "개요": <plf-Preface-lab2>,
  "프로그램 검증": <plf-Preface-lab3>,
  "타입 시스템": <plf-Preface-lab4>,
  "더 읽을거리": <plf-Preface-lab5>,
  "실용 정보": <plf-Preface-lab6>,
  "권장 인용 형식": <plf-Preface-lab7>,
  "강의자를 위한 안내": <plf-Preface-lab8>,
  "감사의 글": <plf-Preface-lab9>,
  "Postscript": <plf-Postscript>,
  "Bib": <plf-Bib>,
  "Preface (2)": <lf-Preface>,
)

#let parts = (
  // Preface
  // 환영합니다
  "환영합니다 1": [
이 책은 _Logical Foundations_(_Software Foundations_ 1권)의 내용을 바탕으로 합니다. 그 책과 함께 사용하면 프로그래밍 언어 이론에 관한 한 학기 강좌로 쓸 수 있습니다. 또는 학생들이 이미 _Logical Foundations_의 내용 일부나 전부에 익숙한 수업이라면, 이 책만으로도 한 학기의 대부분을 채울 만큼 추가 내용이 충분합니다.
],
  // 개요
  // 프로그램 검증
  // 타입 시스템
  // 더 읽을거리
  // 실용 정보
  // 권장 인용 형식
  "권장 인용 형식 1": [
여러분의 글에서 이 권을 인용하고 싶다면 다음과 같이 해 주세요.
],
  // 강의자를 위한 안내
  // 감사의 글
  "감사의 글 1": ```coq
(* 2026-08-24 09:57 *)
```,
)

#preface(..side(ids, parts))

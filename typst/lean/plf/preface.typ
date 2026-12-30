// 서문: 이 판의 몫. 본문은 /common/plf/preface.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/plf/preface.typ": preface
#show: chapter

#let ids = (
  "Preface": <plf-Preface>,
  "환영합니다": <plf-Preface--1>,
  "개요": <plf-Preface--2>,
  "프로그램 검증": <plf-Preface--2-1>,
  "타입 시스템": <plf-Preface--2-2>,
  "더 읽을거리": <plf-Preface--2-3>,
  "실용 정보": <plf-Preface--3>,
  "권장 인용 형식": <plf-Preface--3-1>,
  "강의자를 위한 안내": <plf-Preface--4>,
  "감사의 글": <plf-Preface--5>,
  "Postscript": <plf-Postscript>,
  "Bib": <plf-Bib>,
  "Preface (2)": <lf-Preface>,
)

#let tokens = (:)

#let parts = (
  // Preface
  // 환영합니다
  "환영합니다 1": [
이 책은 _Logical Foundations_(_Software Foundations_ 1권)의 내용을 바탕으로 합니다. 그 책과 함께 사용하면 프로그래밍 언어 이론에 관한 한 학기 강좌로 쓸 수 있습니다. 또는 학생들이 이미 _Logical Foundations_의 내용 일부나 전부에 익숙한 수업이라면, 이 책만으로도 한 학기의 대부분을 채울 만큼 추가 내용이 충분합니다. Lean과 VS Code를 설정하는 방법, 그리고 연습문제의 별점과 "고급"·"선택" 표시는 1권의 #xlink(<lf-Preface>)[서문]에 설명되어 있으며 이 권에서도 똑같습니다.
],
  // 개요
  // 프로그램 검증
  // 타입 시스템
  // 더 읽을거리
  // 실용 정보
  // 권장 인용 형식
  "권장 인용 형식 1": [
여러분의 글에서 이 권을 인용하고 싶다면 다음과 같이 해 주세요(원문의 인용 형식입니다).
],
  // 강의자를 위한 안내
  // 감사의 글
  "감사의 글 1": none,
)

#preface(..side(ids, parts, tokens: tokens))

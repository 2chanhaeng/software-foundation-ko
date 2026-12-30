// 서문: 이 판의 몫. 본문은 /common/secf/preface.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/secf/preface.typ": preface
#show: chapter

#let ids = (
  "Preface": <secf-Preface>,
  "프로그램 보안의 형식적 기초": <secf-Preface--1>,
  "대상 독자": <secf-Preface--2>,
  "더 읽을거리": <secf-Preface--3>,
  "권장 인용 형식": <secf-Preface--4>,
  "의견과 기여 환영": <secf-Preface--5>,
  "감사의 글": <secf-Preface--6>,
  "Postscript": <secf-Postscript>,
  "Bib": <secf-Bib>,
)

#let tokens = (:)

#let parts = (
  // Preface
  // 프로그램 보안의 형식적 기초
  // 대상 독자
  "대상 독자 1": [
이 권은 _Logical Foundations_ 권의 내용을 직접 바탕으로 삼으며, 두 권을 함께 한 학기 강의에 사용할 수 있습니다. 보안에 대한 사전 지식은 가정하지 않으려고 노력했으니, 이 점에서 개선할 만한 곳을 이 권에서 발견하면 의견을 보내 주시면 감사하겠습니다.
],
  // 더 읽을거리
  // 권장 인용 형식
  "권장 인용 형식 1": [
여러분의 글에서 이 권을 언급하고 싶다면 다음과 같이 인용해 주세요(원문의 인용 형식입니다).

```
@book            {Hritcu:SF7,
author       =   {Cătălin Hriţcu and Yonghyun Kim},
editor       =   {Benjamin C. Pierce},
title        =   "Security Foundations",
series       =   "Software Foundations",
volume       =   "7",
year         =   "2026",
publisher    =   "Electronic textbook",
note         =   {Version 1.2, \URL{http://softwarefoundations.cis.upenn.edu} },
}
```
],
  "권장 인용 형식 2": none,
  // 의견과 기여 환영
  // 감사의 글
  "감사의 글 1": none,
)

#preface(..side(ids, parts, tokens: tokens))

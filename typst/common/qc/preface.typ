// 서문: 여러 판이 함께 쓰는 본문. 판마다 이 함수를 부르는 장 파일이 있습니다:
// coq/qc/preface.typ, lean/<권>/preface.typ.
// 판이 제 것을 넣는 자리: #id("…")는 그 판의 레이블, #t[…]는 그 판이 달리 쓰는 인라인 코드,
// #part("…")는 그 판만의 블록 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *

#let preface(id, t, part) = [
= 서문
#id("Preface")

#part("Preface 1")

== 설치
#id("설치")

#part("설치 1")

#part("설치 2")

#part("설치 3")

#part("설치 4")

#part("설치 5")

#part("설치 6")

== 실용 정보
#id("실용 정보")

=== 권장 인용 형식
#id("권장 인용 형식")

여러분의 글에서 이 권을 언급하고 싶다면 다음과 같이 인용해 주세요:

```
@book            {Lampropoulos:SF4,
author       =   {Leonidas Lampropoulos and Benjamin C. Pierce},
editor       =   {Benjamin C. Pierce},
title        =   "QuickChick: Property-Based Testing in Rocq",
series       =   "Software Foundations",
volume       =   "4",
year         =   "2026",
publisher    =   "Electronic textbook",
note         =   {Version 2.1, \URL{http://softwarefoundations.cis.upenn.edu} },
}
```

== 감사의 글
#id("감사의 글")

_Software Foundations_ 시리즈의 개발은 미국 국립과학재단(National Science Foundation)의 NSF Expeditions 연구비 1521523, _The Science of Deep Specification_의 일부 지원을 받았습니다. 이 권의 작업은 NSF 연구비 1421243, _Random Testing for Language Design_의 지원도 받았습니다.

#part("감사의 글 1")
]

// Bib: 참고 문헌: 여러 판이 함께 쓰는 본문. 판마다 이 함수를 부르는 장 파일이 있습니다:
// coq/qc/bib.typ, lean/<권>/bib.typ.
// 판이 제 것을 넣는 자리: #id("…")는 그 판의 레이블, #t[…]는 그 판이 달리 쓰는 인라인 코드,
// #part("…")는 그 판만의 블록 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *

#let bib(id, t, part) = [
= Bib: 참고 문헌
#id("Bib")

#anchor(id("qc-Bib-Wadler-and_Blott_1989"))[*\[Wadler and Blott 1989\]*] Philip Wadler, Stephen Blott, _How to Make ad-hoc Polymorphism Less ad-hoc_. POPL 1989. #link("https://dl.acm.org/citation.cfm?doid=75277.75283")

#part("Bib 1")
]

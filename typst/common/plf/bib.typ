// Bib: 참고 문헌: 여러 판이 함께 쓰는 본문. 판마다 이 함수를 부르는 장 파일이 있습니다:
// coq/plf/bib.typ, lean/<권>/bib.typ.
// 판이 제 것을 넣는 자리: #id("…")는 그 판의 레이블, #t[…]는 그 판이 달리 쓰는 인라인 코드,
// #part("…")는 그 판만의 블록 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *

#let bib(id, t, part) = [
= Bib: 참고 문헌
#id("Bib")

== 이 권에서 인용한 자료
#id("이 권에서 인용한 자료")

#anchor(id("plf-Bib-Ahmed-2015"))[*\[Ahmed 2015\]*] Amal Ahmed (transcribed by Lars Skorstengaard), An Introduction to Logical Relations, Oregon Programming Languages Summer School lectures, July 2015, #link("https://www.cs.uoregon.edu/research/summerschool/summer16/notes/AhmedLR.pdf")

#anchor(id("plf-Bib-Aydemir-2008"))[*\[Aydemir 2008\]*] Brian Aydemir, Arthur Charguéraud, Benjamin C. Pierce, Randy Pollack, and Stephanie Weirich. Engineering Formal Metatheory. In ACM SIGPLAN-SIGACT Symposium on Principles of Programming Languages (POPL), San Francisco, California, pages 3\-15. ACM, January 2008. #link("https://www.cis.upenn.edu/~bcpierce/papers/binders.pdf")

#anchor(id("plf-Bib-Harper-2015"))[*\[Harper 2015\]*] Practical Foundations for Programming Languages, by Robert Harper. Cambridge University Press. Second edition, 2016. #link("https://tinyurl.com/z82xwta")

#anchor(id("plf-Bib-Mitchell-1996"))[*\[Mitchell 1996\]*] Foundations for Programming Languages, by John C. Mitchell. MIT Press, 1996. #link("https://tinyurl.com/zkosavw")

#anchor(id("plf-Bib-Nipkow-2014"))[*\[Nipkow 2014\]*] Concrete Semantics with Isabelle/HOL, by Tobias Nipkow and Gerwin Klein. Springer 2014. #link("http://www.concrete-semantics.org")

#anchor(id("plf-Bib-Pierce-2002"))[*\[Pierce 2002\]*] Types and Programming Languages, by Benjamin C. Pierce. MIT Press, 2002. #link("https://tinyurl.com/gtnudmu")

#anchor(id("plf-Bib-Pugh-1991"))[*\[Pugh 1991\]*] Pugh, William. "The Omega test: a fast and practical integer programming algorithm for dependence analysis." Proceedings of the 1991 ACM/IEEE conference on Supercomputing. ACM, 1991. #link("https://dl.acm.org/citation.cfm?id=125848")

#anchor(id("plf-Bib-Winskel-1993"))[*\[Winskel 1993\]*] The Formal Semantics of Programming Languages: An Introduction, by Glynn Winskel. MIT Press, 1993. #link("https://tinyurl.com/j2k6ev7")

#part("이 권에서 인용한 자료 1")
]

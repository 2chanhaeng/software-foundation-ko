// Bib: 참고 문헌: 여러 판이 함께 쓰는 본문. 판마다 이 함수를 부르는 장 파일이 있습니다:
// coq/lf/bib.typ, lean/<권>/bib.typ.
// 판이 제 것을 넣는 자리: #id("…")는 그 판의 레이블, #t[…]는 그 판이 달리 쓰는 인라인 코드,
// #part("…")는 그 판만의 블록 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *

#let bib(id, t, part) = [
= Bib: 참고 문헌
#id("Bib")

== 이 권에서 인용한 자료
#id("이 권에서 인용한 자료")

#anchor(id("lf-Bib-Bertot-2004"))[*\[Bertot 2004\]*] Interactive Theorem Proving and Program Development: Coq'Art: The Calculus of Inductive Constructions, by Yves Bertot and Pierre Casteran. Springer-Verlag, 2004. #link("https://tinyurl.com/z3o7nqu")

#anchor(id("lf-Bib-Chlipala-2013"))[*\[Chlipala 2013\]*] Certified Programming with Dependent Types, by Adam Chlipala. MIT Press. 2013. #link("https://tinyurl.com/zqdnyg2")

#anchor(id("lf-Bib-Lipovaca-2011"))[*\[Lipovaca 2011\]*] Learn You a Haskell for Great Good! A Beginner's Guide, by Miran Lipovaca, No Starch Press, April 2011. #link("http://learnyouahaskell.com")

#anchor(id("lf-Bib-O_27_Sullivan-2008"))[*\[O'Sullivan 2008\]*] Bryan O'Sullivan, John Goerzen, and Don Stewart: Real world Haskell - code you can believe in. O'Reilly 2008. #link("http://book.realworldhaskell.org")

#anchor(id("lf-Bib-Pugh-1991"))[*\[Pugh 1991\]*] Pugh, William. "The Omega test: a fast and practical integer programming algorithm for dependence analysis." Proceedings of the 1991 ACM/IEEE conference on Supercomputing. ACM, 1991. #link("https://dl.acm.org/citation.cfm?id=125848")

#anchor(id("lf-Bib-S_f8_rensen-and_Urzyczyn_2006"))[*\[Sørensen and Urzyczyn 2006\]*] M.H. Sørensen and P. Urzyczyn. Lectures on the Curry-Howard Isomorphism. Studies in Logic and the Foundations of Mathematics, vol. 149, ed. Abramsky et al. Elsevier, 2006.

#anchor(id("lf-Bib-Wadler-2015"))[*\[Wadler 2015\]*] Philip Wadler. "Propositions as types." Communications of the ACM 58, no. 12 (2015): 75\-84. #link("https://dl.acm.org/citation.cfm?id=2699407")

#part("이 권에서 인용한 자료 1")
]

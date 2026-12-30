// Bib: 참고 문헌: 여러 판이 함께 쓰는 본문. 판마다 이 함수를 부르는 장 파일이 있습니다:
// coq/slf/bib.typ, lean/<권>/bib.typ.
// 판이 제 것을 넣는 자리: #id("…")는 그 판의 레이블, #t[…]는 그 판이 달리 쓰는 인라인 코드,
// #part("…")는 그 판만의 블록 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *

#let bib(id, t, part) = [
= Bib: 참고 문헌
#id("Bib")

== 이 권에서 인용한 자료
#id("이 권에서 인용한 자료")

분리 논리의 역사를 다룬 더 자세한 관련 연구 절은 이 과정과 짝을 이루는 강의 노트에서 찾아볼 수 있습니다. 강의 노트는 다음 주소에서 받을 수 있습니다: #link("http://www.chargueraud.org/teach/verif/slf_notes.pdf")

이 과정의 내용과 가장 관련이 깊은 참고 문헌은 아래와 같습니다.

#anchor(id("slf-Bib-Birkedal_2c_-Torp-Smith_and_Yang_2006"))[*\[Birkedal, Torp-Smith and Yang 2006\]*] Lars Birkedal, Noah Torp-smith, and Hongseok Yang. Semantics of separation-logic typing and higher-order frame rules for algol-like languages. In Logical Methods in Computer Science.

#anchor(id("slf-Bib-Burstall-1972"))[*\[Burstall 1972\]*] R. M. Burstall. Some Techniques for Proving Correctness of Programs which Alter Data Structures. In Machine Intelligence 7, Edinburgh University Press.

#anchor(id("slf-Bib-Chargu_e9_raud-2010"))[*\[Charguéraud 2010\]*] Arthur Charguéraud. Characteristic Formulae for Mechanized Program Verification. PhD thesis, Université Paris Diderot, December 2010.

#anchor(id("slf-Bib-Chargu_e9_raud-2011"))[*\[Charguéraud 2011\]*] Arthur Charguéraud. Characteristic Formulae for the Verification of Imperative Programs. In International Conference on Functional Programming (ICFP). #link("https://doi.org/10.1145/2034773.2034828")

#anchor(id("slf-Bib-Chargu_e9_raud-2020"))[*\[Charguéraud 2020\]*] Arthur Charguéraud. Separation Logic for Sequential Programs. In Internation Conference on Function Programming (ICFP). #link("https://dl.acm.org/doi/abs/10.1145/3408998")

#anchor(id("slf-Bib-Chargu_e9_raud-2023"))[*\[Charguéraud 2023\]*] Arthur Charguéraud. A Modern Eye on Separation Logic for Sequential Programs. Habilitation Manuscript. #link("https://www.chargueraud.org/research/2023/hdr/chargueraud_hdr.pdf") #link("https://inria.hal.science/tel-04076725/")

#anchor(id("slf-Bib-Chargu_e9_raud-et_al_2023"))[*\[Charguéraud et al 2023\]*] Arthur Charguéraud, Adam Chlipala, Andres Erbsen, and Samuel Gruetter. Omnisemantics: Smoother Handling of Nondeterminism (TOPLAS). #link("http://www.chargueraud.org/research/2022/omnisemantics/omnisemantics.pdf")\.

#anchor(id("slf-Bib-Chlipala-et_al_2009"))[*\[Chlipala et al 2009\]*] Adam Chlipala, Gregory Malecha, Greg Morrisett, Avraham Shinnar, and Ryan Wisnesky. Effective Interactive Proofs for Higher-Order Imperative Programs. In International Conference on Functional Programming (ICFP). #link("https://doi.org/10.1145/1596550")\. 관련된 다른 논문들도 참고하세요: #link("https://ynot.cs.harvard.edu/")

#anchor(id("slf-Bib-Gu_e9_neau_2c_-Jourdan_2c__Chargu_e9_raud_2c__and_Pottier_2019"))[*\[Guéneau, Jourdan, Charguéraud, and Pottier 2019\]*] Armaël Guéneau, Jacques-Henri Jourdan, Arthur Charguéraud, and François Pottier. Formal Proof and Analysis of an Incremental Cycle Detection Algorithm. In Interactive Theorem Proving (ITP). #link("https://doi.org/10.4230/LIPIcs.ITP.2019.18")

#anchor(id("slf-Bib-Gu_e9_neau_2c_-Myreen_2c__Kumar_and_Norrish_2017"))[*\[Guéneau, Myreen, Kumar and Norrish 2017\]*] Armaël Guéneau, Magnus O. Myreen, Ramana Kumar, and Michael Norrish. Verified Characteristic Formulae for CakeML. In European Symposium on Programming (ESOP). #link("https://doi.org/10.1007/978-3-662-54434-1_22")

#anchor(id("slf-Bib-Dijstra-1975"))[*\[Dijstra 1975\]*] Edsger W. Dijkstra. Guarded commands, nondeterminacy and formal derivation of programs. Communications of the ACM. #link("https://doi.org/10.1145/360933.360975")

#anchor(id("slf-Bib-Gordon-1989"))[*\[Gordon 1989\]*] Michael J. C. Gordon. Mechanizing Programming Logics in Higher Order Logic. Springer-Verlag, Berlin, Heidelberg, #link("https://doi.org/10.1007/978-1-4612-3658-0_10")

#anchor(id("slf-Bib-Krishnaswami_2c_-Birkedal_2c__and_Aldrich_2010"))[*\[Krishnaswami, Birkedal, and Aldrich 2010\]*] Neel R. Krishnaswami, Lars Birkedal, and Jonathan Aldrich. Verifying Event-Driven Programs Using Ramified Frame Properties. In Workshop on Types in Language Design and Implementation (TLDI). #link("https://doi.org/10.1145/1708016.1708025")

#anchor(id("slf-Bib-Hennessy-and_Milner_1985"))[*\[Hennessy and Milner 1985\]*] Matthew Hennessy and Robin Milner. Algebraic laws for nondeterminism and concurrency. Journal of the ACM, 32. #link("https://dl.acm.org/doi/10.1145/2455.2460")

#anchor(id("slf-Bib-Honda_2c_-Berger_2c__and_Yoshida_2006"))[*\[Honda, Berger, and Yoshida 2006\]*] Kohei Honda, Martin Berger, and Nobuko Yoshida. Descriptive and relative completeness of logics for higher-order functions. International Colloquium on Automata, Languages and Programming (ICALP). #link("https://doi.org/10.1007/11787006_31")

#anchor(id("slf-Bib-Hobor-and_Villard_2013"))[*\[Hobor and Villard 2013\]*] Aquinas Hobor and Jules Villard. The Ramifications of Sharing in Data Structures. In Symposium on Principles of Programming Languages (POPL). #link("https://doi.org/10.1145/2429069.2429131")

#anchor(id("slf-Bib-Ishtiaq-and_O_27_Hearn_2001"))[*\[Ishtiaq and O'Hearn 2001\]*] Samin S. Ishtiaq and Peter W. O’Hearn. BI as an Assertion Language for Mutable Data Structures. SIGPLAN Notice 36. #link("https://doi.org/10.1145/373243.375719")

#anchor(id("slf-Bib-Jung-et_al_2018"))[*\[Jung et al 2018\]*] Ralf Jung, Robbert Krebbers, Jacques-Henri Jourdan, Ale{\\v{s}} Bizjak, Lars Birkedal, Derek Dreyer. Iris from the ground up: A modular foundation for higher-order concurrent separation logic. Journal of Functional Programming. #link("https://doi.org/10.1017/S0956796818000151")

#anchor(id("slf-Bib-O_27_Hearn-and_Pym_1999"))[*\[O'Hearn and Pym 1999\]*] Peter W. O’Hearn and David J. Pym. The Logic of Bunched Implications. The Bulletin of Symbolic Logic 5. #link("https://doi.org/10.2307/421090")

#anchor(id("slf-Bib-O_27_Hearn_2c_-Reynolds_2c__and_Yang_2001"))[*\[O'Hearn, Reynolds, and Yang 2001\]*] Peter W. O’Hearn, John C. Reynolds, and Hongseok Yang. Local Reasoning about Programs that Alter Data Structures. Workshop on Computer Science Logic (CSL). #link("https://doi.org/10.1007/3-540-44802-0_1")

#anchor(id("slf-Bib-Ni_2c_-Shao_2006"))[*\[Ni, Shao 2006\]*] Zhaozhong Ni and Zhong Shao. Certified Assembly Programming with Embedded Code Pointers. Symposium on Principles of Programming Languages (POPL). #link("https://doi.org/10.1145/1111037.1111066")

#anchor(id("slf-Bib-Reynolds-2002"))[*\[Reynolds 2002\]*] John C. Reynolds. Separation Logic: A Logic for Shared Mutable Data Structures. Annual IEEE Symposium on Logic in Computer Science (LICS). 10.1109/LICS.2002.1029817

#anchor(id("slf-Bib-Reynolds-2000"))[*\[Reynolds 2000\]*] John C. Reynolds. Intuitionistic Reasoning about Shared Mutable Data Structure #link("http://citeseerx.ist.psu.edu/viewdoc/download?doi=10.1.1.11.5999&rep=rep1&type=pdf")

#anchor(id("slf-Bib-Sch_e4_fer-et_al_2016"))[*\[Schäfer et al 2016\]*] Steven Schäfer, Sigurd Schneider, Gert Smolka. Axiomatic Semantics for Compiler Verification. In Conference on Certified Programs and Proofs (CPP). #link("https://dl.acm.org/doi/10.1145/2854065.2854083")

#anchor(id("slf-Bib-Tuerk-2010"))[*\[Tuerk 2010\]*] Thomas Tuerk. Local Reasoning about While-Loops. In International Conference on Verified Software: Theories, Tools and Experiments (VSTTE).

#anchor(id("slf-Bib-Weber-2004"))[*\[Weber 2004\]*] Tjark Weber. Towards Mechanized Program Verification with Separation Logic. In Computer Science Logic (CSL) #link("https://doi.org/10.1007/978-3-540-30124-0_21")

#anchor(id("slf-Bib-Yu_2c_-Hamid_2c__and_Shao_2003"))[*\[Yu, Hamid, and Shao 2003\]*] Dachuan Yu, Nadeem A. Hamid, and Zhong Shao. Building Certified Libraries for PCC: Dynamic Storage Allocation. European Symposium on Programming (ESOP). #link("https://doi.org/10.1007/3-540-36575-3_25")

#part("이 권에서 인용한 자료 1")
]

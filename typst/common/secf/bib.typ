// Bib: 참고 문헌: 여러 판이 함께 쓰는 본문. 판마다 이 함수를 부르는 장 파일이 있습니다:
// coq/secf/bib.typ, lean/<권>/bib.typ.
// 판이 제 것을 넣는 자리: #id("…")는 그 판의 레이블, #t[…]는 그 판이 달리 쓰는 인라인 코드,
// #part("…")는 그 판만의 블록 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *

#let bib(id, t, part) = [
= Bib: 참고 문헌
#id("Bib")

== 이 권에서 인용한 자료
#id("이 권에서 인용한 자료")

#anchor(id("secf-Bib-Algehed-and_Bernardy_2019"))[*\[Algehed and Bernardy 2019\]*] Simple noninterference from parametricity. Maximilian Algehed, Jean-Philippe Bernardy. Proc. ACM Program. Lang. 3(ICFP): 89:1\-89:22. 2019. #link("https://doi.org/10.1145/3341693")

#anchor(id("secf-Bib-Algehed-et_al_2021"))[*\[Algehed et al 2021\]*] Dynamic IFC Theorems for Free! Maximilian Algehed, Jean-Philippe Bernardy, Catalin Hritcu. CSF 2021. 1\-14. #link("https://arxiv.org/abs/2005.04722")

#anchor(id("secf-Bib-Almeida-et_al_2020"))[*\[Almeida et al 2020\]*] The Last Mile: High-Assurance and High-Speed Cryptographic Implementations. José Bacelar Almeida, Manuel Barbosa, Gilles Barthe, Benjamin Grégoire, Adrien Koutsos, Vincent Laporte, Tiago Oliveira, Pierre-Yves Strub. IEEE Symposium on Security and Privacy. 2020. #link("https://doi.org/10.1109/SP40000.2020.00028")

#anchor(id("secf-Bib-Arranz-Olmos-et_al_2025"))[*\[Arranz-Olmos et al 2025\]*] Preservation of Speculative Constant-Time by Compilation. Santiago Arranz-Olmos, Gilles Barthe, Lionel Blatter, Benjamin Grégoire, Vincent Laporte. Proc. ACM Program. Lang. 9(POPL): 1293\-1325. 2025. #link("https://doi.org/10.1145/3704880")

#anchor(id("secf-Bib-Arranz-Olmos-et_al_2025b"))[*\[Arranz-Olmos et al 2025b\]*] The Jasmin Compiler Preserves Cryptographic Security. Santiago Arranz-Olmos, Gilles Barthe, Lionel Blatter, Benjamin Grégoire, Vincent Laporte, Paolo Torrini. arXiv:2511.11292. 2025. #link("https://arxiv.org/abs/2511.11292")

#anchor(id("secf-Bib-Barthe-et_al_2004"))[*\[Barthe et al 2004\]*] Secure Information Flow by Self-Composition. Gilles Barthe, Pedro R. D'Argenio, Tamara Rezk. IEEE Computer Security Foundations Workshop (CSFW). 2004. #link("https://doi.org/10.1109/CSFW.2004.17")

#anchor(id("secf-Bib-Barthe-et_al_2011"))[*\[Barthe et al 2011\]*] Relational Verification Using Product Programs. Gilles Barthe, Juan Manuel Crespo, César Kunz. International Symposium on Formal Methods (FM). LNCS 6664. 2011. #link("https://doi.org/10.1007/978-3-642-21437-0_17")

#anchor(id("secf-Bib-Barthe-et_al_2019"))[*\[Barthe et al 2019\]*] System-Level Non-interference of Constant-Time Cryptography. Part I: Model. Gilles Barthe, Gustavo Betarte, Juan Diego Campo, Carlos Luna. J. Autom. Reason. 63(1): 1\-51. 2019. #link("https://doi.org/10.1007/s10817-017-9441-5")

#anchor(id("secf-Bib-Barthe-et_al_2020"))[*\[Barthe et al 2020\]*] Formal verification of a constant-time preserving C compiler. Gilles Barthe, Sandrine Blazy, Benjamin Grégoire, Rémi Hutin, Vincent Laporte, David Pichardie, Alix Trieu. Proc. ACM Program. Lang. 4(POPL): 7:1\-7:30. 2020. #link("https://doi.org/10.1145/3371075")

#anchor(id("secf-Bib-Barthe-et_al_2021"))[*\[Barthe et al 2021\]*] Structured Leakage and Applications to Cryptographic Constant-Time and Cost. Gilles Barthe, Benjamin Grégoire, Vincent Laporte, Swarn Priya. ACM SIGSAC Conference on Computer and Communications Security (CCS). 2021. #link("https://doi.org/10.1145/3460120.3484761")

#anchor(id("secf-Bib-Baumann-et_al_2025"))[*\[Baumann et al 2025\]*] FSLH: Flexible Mechanized Speculative Load Hardening. Jonathan Baumann, Roberto Blanco, Léon Ducruet, Sebastian Harwig, and Cătălin Hrițcu. IEEE Computer Security Foundations Symposium (CSF). 2025. #link("http://arxiv.org/abs/2502.03203")

#anchor(id("secf-Bib-Baumann-et_al_2026"))[*\[Baumann et al 2026\]*] Triosecuris: Formally Verified Protection Against Speculative Control-Flow Hijacking. Jonathan Baumann, Yonghyun Kim, Yan Farba, Cătălin Hrițcu, and Julay Leatherman-Brooks. IEEE Computer Security Foundations Symposium (CSF). 2026. #link("https://arxiv.org/abs/2601.22978")

#anchor(id("secf-Bib-Carruth-2018"))[*\[Carruth 2018\]*] Speculative Load Hardening: A Spectre Variant \#1 Mitigation Technique. Chandler Carruth. LLVM Reference. 2018. #link("https://llvm.org/docs/SpeculativeLoadHardening.html")

#anchor(id("secf-Bib-Devriese-and_Piessens_2010"))[*\[Devriese and Piessens 2010\]*] Noninterference through Secure Multi-execution. Dominique Devriese, Frank Piessens. IEEE Symposium on Security and Privacy. 2010. #link("https://doi.org/10.1109/SP.2010.15")

#anchor(id("secf-Bib-Fournet-et_al_2009"))[*\[Fournet et al 2009\]*] A Security-Preserving Compiler for Distributed Programs. Cédric Fournet, Gurvan Le Guernic, Tamara Rezk. ACM SIGSAC Conference on Computer and Communications Security (CCS). 2009. #link("https://doi.org/10.1145/1653662.1653715")

#anchor(id("secf-Bib-Jasmin"))[*\[Jasmin\]*] 고신뢰·고속 암호 구현을 위한 Jasmin 언어의 문서. #link("https://jasmin-lang.readthedocs.io/")

#anchor(id("secf-Bib-Kocher-et_al_2019"))[*\[Kocher et al 2019\]*] Spectre Attacks: Exploiting Speculative Execution. Paul Kocher, Jann Horn, Anders Fogh, Daniel Genkin, Daniel Gruss, Werner Haas, Mike Hamburg, Moritz Lipp, Stefan Mangard, Thomas Prescher, Michael Schwarz, Yuval Yarom. IEEE Symposium on Security and Privacy. 2019. #link("https://doi.org/10.1109/SP.2019.00002")

#anchor(id("secf-Bib-Lau-et_al_2024"))[*\[Lau et al 2024\]*] Specification and Verification of Strong Timing Isolation of Hardware Enclaves. Stella Lau, Thomas Bourgeat, Clément Pit-Claudel, Adam Chlipala. ACM SIGSAC Conference on Computer and Communications Security (CCS). 2024. #link("https://doi.org/10.1145/3658644.3690203")

#anchor(id("secf-Bib-Molnar-et_al_2005"))[*\[Molnar et al 2005\]*] The Program Counter Security Model: Automatic Detection and Removal of Control-Flow Side Channel Attacks. David Molnar, Matt Piotrowski, David Schultz, and David Wagner. ICISC 2005. #link("https://eprint.iacr.org/2005/368")

#anchor(id("secf-Bib-Ngo-et_al_2018"))[*\[Ngo et al 2018\]*] Impossibility of Precise and Sound Termination-Sensitive Security Enforcements. Minh Ngo, Frank Piessens, Tamara Rezk. IEEE Symposium on Security and Privacy. 2018. #link("https://doi.org/10.1109/SP.2018.00048")

#anchor(id("secf-Bib-Sabelfeld-and_Myers_2003"))[*\[Sabelfeld and Myers 2003\]*] Language-based information-flow security. Andrei Sabelfeld and Andrew C. Myers. IEEE Journal on Selected Areas in Communications 21 (1), 5\-19. 2003. #link("https://www.cs.cornell.edu/andru/papers/jsac/sm-jsac03.pdf")

#anchor(id("secf-Bib-Shivakumar-et_al_2022"))[*\[Shivakumar et al 2022\]*] Enforcing Fine-grained Constant-time Policies. Basavesh Ammanaghatta Shivakumar, Gilles Barthe, Benjamin Grégoire, Vincent Laporte, Swarn Priya. ACM SIGSAC Conference on Computer and Communications Security (CCS). 2022. #link("https://doi.org/10.1145/3548606.3560689")

#anchor(id("secf-Bib-Shivakumar-et_al_2023a"))[*\[Shivakumar et al 2023a\]*] Spectre Declassified: Reading from the Right Place at the Wrong Time. B. A. Shivakumar, J. Barnes, G. Barthe, S. Cauligi, C. Chuengsatiansup, D. Genkin, S. O’Connell, P. Schwabe, R. Q. Sim, and Y. Yarom. IEEE Symposium on Security and Privacy. 2023. #link("http://dx.doi.org/10.1109/SP46215.2023.10179355")

#anchor(id("secf-Bib-Shivakumar-et_al_2023b"))[*\[Shivakumar et al 2023b\]*] Typing High-Speed Cryptography against Spectre v1. B. A. Shivakumar, G. Barthe, B. Grégoire, V. Laporte, T. Oliveira, S. Priya, P. Schwabe, L. Tabary-Maujean. IEEE Symposium on Security and Privacy. 2023. #link("https://doi.org/10.1109/SP46215.2023.10179418")

#anchor(id("secf-Bib-Volpano-et_al_1996"))[*\[Volpano et al 1996\]*] A Sound Type System for Secure Flow Analysis. Dennis M. Volpano, Cynthia E. Irvine, Geoffrey Smith. J. Comput. Secur. 4(2/3): 167\-188. 1996. #link("https://people.mpi-sws.org/~dg/teaching/lis2014/modules/ifc-1-volpano96.pdf")

#anchor(id("secf-Bib-Volpano-and_Smith_1997"))[*\[Volpano and Smith 1997\]*] Eliminating Covert Flows with Minimum Typings. Dennis M. Volpano, Geoffrey Smith. Computer Security Foundations Workshop (CSFW). 1997. #link("https://ifc-challenge.appspot.com/static/pdfs/csfw97.pdf")

#anchor(id("secf-Bib-Zdancewic-et_al_2002"))[*\[Zdancewic et al 2002\]*] Secure Program Partitioning. Steve Zdancewic, Lantian Zheng, Nathaniel Nystrom, Andrew C. Myers. ACM Transactions on Computer Systems 20(3): 283\-328. 2002. #link("https://doi.org/10.1145/566340.566343")

#anchor(id("secf-Bib-Zhang-et_al_2023"))[*\[Zhang et al 2023\]*] Ultimate SLH: Taking Speculative Load Hardening to the Next Level. Zhiyuan Zhang, Gilles Barthe, Chitchanok Chuengsatiansup, Peter Schwabe, Yuval Yarom. USENIX Security Symposium. 2023. #link("https://www.usenix.org/conference/usenixsecurity23/presentation/zhang-zhiyuan-slh")

#part("이 권에서 인용한 자료 1")
]

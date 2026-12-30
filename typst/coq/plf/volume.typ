#import "/lib/sf.typ": *
#show: volume.with(
  id: "plf",
  title: [프로그래밍 언어 기초],
  authors: ("Benjamin C. Pierce", "Arthur Azevedo de Amorim", "Chris Casinghino", "Marco Gaboardi", "Michael Greenberg", "Cătălin Hriţcu", "Vilhelm Sjöberg", "Andrew Tolmach", "Brent Yorgey"),
  notes: [
    소프트웨어 기초 · 2권

    Software Foundations, Volume 2: Programming Language Foundations

    함께한 이들: Loris D'Antoni, Andrew W. Appel, Arthur Chargueraud, Michael Clarkson, Anthony Cowley, Jeffrey Foster, Dmitri Garbuzov, Michael Hicks, Ranjit Jhala, Ori Lahav, Yishuai Li, Greg Morrisett, Jennifer Paykin, Mukund Raghothaman, Chung-Chieh Shan, Leonid Spesivtsev, Caleb Stanford, Philip Wadler, Stephanie Weirich, Li-Yao Xia, and Steve Zdancewic

    원문 판: Version 7.1 (2026\-08\-24 10:07, Coq 9.0.0 or later)

    이 책은 원문을 AI(Claude)가 기계 번역한 비공식 한국어판입니다. 코드와 식별자는 원문 그대로이며, 번역 오류가 있을 수 있으니 의심스러운 곳은 원문과 대조해 주세요.

    이 번역본은 원본 라이선스를 존중해 원문과 동일한 MIT 라이선스로 배포됩니다. 자세한 내용은 #link(<plf-Colophon>)[판권 및 라이선스] 쪽에 있습니다.
  ],
)

#include "roadmap.typ"
#include "preface.typ"
#include "equiv.typ"
#include "hoare.typ"
#include "hoare2.typ"
#include "hoareaslogic.typ"
#include "smallstep.typ"
#include "types.typ"
#include "stlc.typ"
#include "stlcprop.typ"
#include "morestlc.typ"
#include "sub.typ"
#include "typechecking.typ"
#include "records.typ"
#include "references.typ"
#include "recordsub.typ"
#include "norm.typ"
#include "pe.typ"
#include "postscript.typ"
#include "bib.typ"
#include "libtactics.typ"
#include "usetactics.typ"
#include "useauto.typ"
#include "colophon.typ"

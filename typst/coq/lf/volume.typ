#import "/lib/sf.typ": *
#show: volume.with(
  id: "lf",
  title: [논리적 기초],
  authors: ("Benjamin C. Pierce", "Arthur Azevedo de Amorim", "Chris Casinghino", "Marco Gaboardi", "Michael Greenberg", "Cătălin Hriţcu", "Vilhelm Sjöberg", "Brent Yorgey"),
  notes: [
    소프트웨어 기초 · 1권

    Software Foundations, Volume 1: Logical Foundations

    함께한 이들: Loris D'Antoni, Andrew W. Appel, Arthur Charguéraud, Michael Clarkson, Anthony Cowley, Jeffrey Foster, Dmitri Garbuzov, Olek Gierczak, Michael Hicks, Ranjit Jhala, Ori Lahav, Yishuai Li, Greg Morrisett, Jennifer Paykin, Mukund Raghothaman, Chung-chieh Shan, Leonid Spesivtsev, Caleb Stanford, Andrew Tolmach, Philip Wadler, Stephanie Weirich, Li-Yao Xia, and Steve Zdancewic

    원문 판: Version 7.1 (2026\-08\-24 10:03, Coq 9.0.0 or later)

    이 책은 원문을 AI(Claude)가 기계 번역한 비공식 한국어판입니다. 코드와 식별자는 원문 그대로이며, 번역 오류가 있을 수 있으니 의심스러운 곳은 원문과 대조해 주세요.

    이 번역본은 원본 라이선스를 존중해 원문과 동일한 MIT 라이선스로 배포됩니다. 자세한 내용은 #link(<lf-Colophon>)[판권 및 라이선스] 쪽에 있습니다.
  ],
)

#include "roadmap.typ"
#include "preface.typ"
#include "basics.typ"
#include "induction.typ"
#include "lists.typ"
#include "poly.typ"
#include "tactics.typ"
#include "logic.typ"
#include "indprop.typ"
#include "maps.typ"
#include "proofobjects.typ"
#include "indprinciples.typ"
#include "curryhoward.typ"
#include "rel.typ"
#include "imp.typ"
#include "impparser.typ"
#include "impcevalfun.typ"
#include "extraction.typ"
#include "auto.typ"
#include "altauto.typ"
#include "postscript.typ"
#include "bib.typ"
#include "colophon.typ"

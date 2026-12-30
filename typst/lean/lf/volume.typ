#import "/lib/sf.typ": *
#show: volume.with(
  id: "lf",
  title: [논리적 기초],
  authors: ("Benjamin C. Pierce", "Arthur Azevedo de Amorim", "Chris Casinghino", "Marco Gaboardi", "Michael Greenberg", "Cătălin Hriţcu", "Vilhelm Sjöberg", "Brent Yorgey"),
  notes: [
    소프트웨어 기초 Lean 판 · 1권

    Software Foundations, Volume 1: Logical Foundations, Lean으로 옮김

    함께한 이들: Loris D'Antoni, Andrew W. Appel, Arthur Charguéraud, Michael Clarkson, Anthony Cowley, Jeffrey Foster, Dmitri Garbuzov, Olek Gierczak, Michael Hicks, Ranjit Jhala, Ori Lahav, Yishuai Li, Greg Morrisett, Jennifer Paykin, Mukund Raghothaman, Chung-chieh Shan, Leonid Spesivtsev, Caleb Stanford, Andrew Tolmach, Philip Wadler, Stephanie Weirich, Li-Yao Xia, and Steve Zdancewic

    Lean 코드의 바탕: _Software Foundations in Lean_: Mike Hicks, Benjamin C. Pierce, One An, Roger Burtonpatel, Jonathan Chan, Harry Goldstein, Niklas Halonen, Chris Henson, Kihong Heo, Yipeng Liu, Daniel Sainati (함께한 이들: Luisa Cicolini, Michael Clarkson, Robert Joseph, Sati, Shriya Thakur)

    원문 판: Version 7.1 (2026\-08\-24 10:03, Coq 9.0.0 or later) · _Software Foundations in Lean_ 0.1.0 (#link("https://github.com/plclub/sf-in-lean")[sf-in-lean] 커밋 `a911f31`, 2026\-12\-14), Lean 4.34.0 · 이 판의 Lean 코드: Lean 4.37.1

    이 권은 Coq(Rocq)로 쓴 원래 시리즈 _Software Foundations_의 1권을 Lean으로 옮긴 것으로, 장의 차례와 자리는 원래 시리즈를 따릅니다. 원래 시리즈를 Lean으로 다시 쓴 _Software Foundations in Lean_에 있는 장은 그 장을 번역했고(Lean 코드는 Lean 4.37.1에 맞게 고친 곳 말고는 그 판 그대로입니다), 거기에 없는 장은 원래 시리즈의 Coq 코드를 바탕으로 이 한국어판에서 Lean 코드를 새로 썼습니다. UsingLean, Automation, Typeclasses, Slang 장은 원래 시리즈에 없고 _Software Foundations in Lean_에만 있는 장으로, 이 판이 원래 시리즈에 더한 장입니다. 본문은 AI(Claude)가 기계 번역한 것이고, 연습문제의 해답은 원문처럼 비워 두었습니다. 원저자들이 검토하거나 승인한 판이 아니며, 번역 오류가 있을 수 있으니 의심스러운 곳은 원문과 대조해 주세요.

    원래 시리즈는 MIT 라이선스로, _Software Foundations in Lean_은 #link("https://www.apache.org/licenses/LICENSE-2.0")[Apache License 2.0]으로 배포되며, 이 권의 장도 각각 그 장이 온 원문과 같은 라이선스로 배포됩니다. 어느 장이 어느 쪽인지, 두 라이선스의 전문과 원문의 저작권 고지는 이 책 끝의 #link(<lf-License>)[라이선스] 장에 있습니다.
  ],
)

#include "roadmap.typ"
#include "preface.typ"
#include "basics.typ"
#include "induction.typ"
#include "usinglean.typ"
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
#include "automation.typ"
#include "typeclasses.typ"
#include "slang.typ"
#include "imp.typ"
#include "impparser.typ"
#include "impcevalfun.typ"
#include "extraction.typ"
#include "auto.typ"
#include "altauto.typ"
#include "postscript.typ"
#include "bib.typ"
#include "license.typ"

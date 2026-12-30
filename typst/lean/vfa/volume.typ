#import "/lib/sf.typ": *
#show: volume.with(
  id: "vfa",
  title: [검증된 함수형 알고리즘],
  authors: ("Andrew W. Appel",),
  notes: [
    소프트웨어 기초 Lean 판 · 3권

    Software Foundations, Volume 3: Verified Functional Algorithms, Lean으로 옮김

    도움을 준 이들: Andrew Tolmach and Michael Clarkson

    원문 판: Version 2.1 (2026\-08\-24 10:11, Coq 9.0.0 or later) · 이 판의 Lean 코드: Lean 4.37.1

    이 권은 _Software Foundations in Lean_에 없는 권입니다. Coq(Rocq)로 쓴 원래 시리즈 _Software Foundations_의 3권을 이 한국어판에서 Lean으로 옮겼습니다. 본문은 원문을 AI(Claude)가 기계 번역한 것이고, Lean 코드는 원문의 Coq 코드를 바탕으로 이 판에서 새로 쓴 것입니다. 연습문제의 해답은 원문처럼 비워 두었습니다. 원저자들이 검토하거나 승인한 판이 아니며, 번역 오류가 있을 수 있으니 의심스러운 곳은 원문과 대조해 주세요.

    원문은 MIT 라이선스로 배포되며, 이 권도 원문을 존중해 원문과 같은 MIT 라이선스로 배포됩니다. 자세한 내용은 이 책 끝의 #link(<vfa-License>)[라이선스] 장에 있습니다.
  ],
)

#include "roadmap.typ"
#include "preface.typ"
#include "perm.typ"
#include "sort.typ"
#include "multiset.typ"
#include "bagperm.typ"
#include "selection.typ"
#include "merge.typ"
#include "maps.typ"
#include "searchtree.typ"
#include "adt.typ"
#include "extract.typ"
#include "redblack.typ"
#include "trie.typ"
#include "priqueue.typ"
#include "binom.typ"
#include "decide.typ"
#include "color.typ"
#include "license.typ"

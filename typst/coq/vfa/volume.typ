#import "/lib/sf.typ": *
#show: volume.with(
  id: "vfa",
  title: [검증된 함수형 알고리즘],
  authors: ("Andrew W. Appel",),
  notes: [
    소프트웨어 기초 · 3권

    Software Foundations, Volume 3: Verified Functional Algorithms

    도움을 준 이들: Andrew Tolmach and Michael Clarkson

    원문 판: Version 2.1 (2026\-08\-24 10:11, Coq 9.0.0 or later)

    이 책은 원문을 AI(Claude)가 기계 번역한 비공식 한국어판입니다. 코드와 식별자는 원문 그대로이며, 번역 오류가 있을 수 있으니 의심스러운 곳은 원문과 대조해 주세요.

    이 번역본은 원본 라이선스를 존중해 원문과 동일한 MIT 라이선스로 배포됩니다. 자세한 내용은 #link(<vfa-Colophon>)[판권 및 라이선스] 쪽에 있습니다.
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
#include "colophon.typ"

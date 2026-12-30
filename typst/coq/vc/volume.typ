#import "/lib/sf.typ": *
#import "/common/vc/volume.typ": VC-TITLE
#show: volume.with(
  id: "vc",
  title: VC-TITLE,
  authors: ("Andrew W. Appel", "Lennart Beringer", "Qinxiang Cao"),
  notes: [
    소프트웨어 기초 · 5권

    Software Foundations, Volume 5: Verifiable C

    원문 판: Version 2.1 (2026\-08\-24 10:34, Rocq 9.0.0) Compatible with VST 2.16

    이 책은 원문을 AI(Claude)가 기계 번역한 비공식 한국어판입니다. 코드와 식별자는 원문 그대로이며, 번역 오류가 있을 수 있으니 의심스러운 곳은 원문과 대조해 주세요.

    이 번역본은 원본 라이선스를 존중해 원문과 동일한 MIT 라이선스로 배포됩니다. 자세한 내용은 #link(<vc-Colophon>)[판권 및 라이선스] 쪽에 있습니다.
  ],
)

#include "preface.typ"
#include "verif_sumarray.typ"
#include "verif_reverse.typ"
#include "verif_stack.typ"
#include "verif_triang.typ"
#include "verif_append1.typ"
#include "verif_append2.typ"
#include "verif_strlib.typ"
#include "hashfun.typ"
#include "verif_hash.typ"
#include "vsu_intro.typ"
#include "spec_stack.typ"
#include "spec_triang.typ"
#include "spec_stdlib.typ"
#include "vsu_stack.typ"
#include "vsu_triang.typ"
#include "vsu_stdlib.typ"
#include "vsu_main.typ"
#include "vsu_stdlib2.typ"
#include "vsu_main2.typ"
#include "postscript.typ"
#include "bib.typ"
#include "colophon.typ"

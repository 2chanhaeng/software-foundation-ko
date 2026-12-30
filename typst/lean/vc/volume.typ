// Verifiable C(5권): 이 판에 없는 권. 원래 시리즈의 5권을 옮기지 않고, 그 권이 무엇이며 왜
// 이 판에 없는지 알리는 안내 장(notice.typ)과 라이선스 장만 둡니다. 권 제목은 Coq 판과 함께
// 씁니다(/common/vc/volume.typ). 이 권에는 Lean 코드가 없어 chapter table(modules.toml)이
// 없고, lean/tools/sfl.py가 읽지 않습니다.
#import "/lib/sf.typ": *
#import "/common/vc/volume.typ": VC-TITLE
#show: volume.with(
  id: "vc",
  title: VC-TITLE,
  authors: ("Andrew W. Appel", "Lennart Beringer", "Qinxiang Cao"),
  notes: [
    소프트웨어 기초 Lean 판 · 5권

    Software Foundations, Volume 5: Verifiable C

    원문 판: Version 2.1 (2026\-08\-24 10:34, Rocq 9.0.0) Compatible with VST 2.16

    이 권은 Coq(Rocq)로 쓴 원래 시리즈 _Software Foundations_의 5권을 Lean으로 옮기지 않고, 그 권이 무엇이며 왜 이 판에 없는지 알리는 장 하나만 실은 것입니다. 원래 권은 Rocq용 도구 VST로 C 프로그램을 검증하는데, Lean에는 아직 VST에 해당하는 도구가 없습니다. 원래 권은 이 한국어판의 Coq(Rocq) 판 5권으로 읽을 수 있습니다.

    이 권의 글은 이 한국어판이 쓴 것이고, 원래 권의 글을 조금 인용합니다. 원래 시리즈와 같은 MIT 라이선스로 배포됩니다. 자세한 내용은 이 책 끝의 #link(<vc-License>)[라이선스] 장에 있습니다.
  ],
)

#include "notice.typ"
#include "license.typ"

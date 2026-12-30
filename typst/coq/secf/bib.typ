// Bib: 참고 문헌: 이 판의 몫. 본문은 /common/secf/bib.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/secf/bib.typ": bib
#show: chapter

#let ids = (
  "Bib": <secf-Bib>,
  "이 권에서 인용한 자료": <secf-Bib-lab144>,
  "secf-Bib-Algehed-and_Bernardy_2019": <secf-Bib-Algehed-and_Bernardy_2019>,
  "secf-Bib-Algehed-et_al_2021": <secf-Bib-Algehed-et_al_2021>,
  "secf-Bib-Almeida-et_al_2020": <secf-Bib-Almeida-et_al_2020>,
  "secf-Bib-Arranz-Olmos-et_al_2025": <secf-Bib-Arranz-Olmos-et_al_2025>,
  "secf-Bib-Arranz-Olmos-et_al_2025b": <secf-Bib-Arranz-Olmos-et_al_2025b>,
  "secf-Bib-Barthe-et_al_2004": <secf-Bib-Barthe-et_al_2004>,
  "secf-Bib-Barthe-et_al_2011": <secf-Bib-Barthe-et_al_2011>,
  "secf-Bib-Barthe-et_al_2019": <secf-Bib-Barthe-et_al_2019>,
  "secf-Bib-Barthe-et_al_2020": <secf-Bib-Barthe-et_al_2020>,
  "secf-Bib-Barthe-et_al_2021": <secf-Bib-Barthe-et_al_2021>,
  "secf-Bib-Baumann-et_al_2025": <secf-Bib-Baumann-et_al_2025>,
  "secf-Bib-Baumann-et_al_2026": <secf-Bib-Baumann-et_al_2026>,
  "secf-Bib-Carruth-2018": <secf-Bib-Carruth-2018>,
  "secf-Bib-Devriese-and_Piessens_2010": <secf-Bib-Devriese-and_Piessens_2010>,
  "secf-Bib-Fournet-et_al_2009": <secf-Bib-Fournet-et_al_2009>,
  "secf-Bib-Jasmin": <secf-Bib-Jasmin>,
  "secf-Bib-Kocher-et_al_2019": <secf-Bib-Kocher-et_al_2019>,
  "secf-Bib-Lau-et_al_2024": <secf-Bib-Lau-et_al_2024>,
  "secf-Bib-Molnar-et_al_2005": <secf-Bib-Molnar-et_al_2005>,
  "secf-Bib-Ngo-et_al_2018": <secf-Bib-Ngo-et_al_2018>,
  "secf-Bib-Sabelfeld-and_Myers_2003": <secf-Bib-Sabelfeld-and_Myers_2003>,
  "secf-Bib-Shivakumar-et_al_2022": <secf-Bib-Shivakumar-et_al_2022>,
  "secf-Bib-Shivakumar-et_al_2023a": <secf-Bib-Shivakumar-et_al_2023a>,
  "secf-Bib-Shivakumar-et_al_2023b": <secf-Bib-Shivakumar-et_al_2023b>,
  "secf-Bib-Volpano-et_al_1996": <secf-Bib-Volpano-et_al_1996>,
  "secf-Bib-Volpano-and_Smith_1997": <secf-Bib-Volpano-and_Smith_1997>,
  "secf-Bib-Zdancewic-et_al_2002": <secf-Bib-Zdancewic-et_al_2002>,
  "secf-Bib-Zhang-et_al_2023": <secf-Bib-Zhang-et_al_2023>,
)

#let parts = (
  // Bib
  // 이 권에서 인용한 자료
  "이 권에서 인용한 자료 1": ```coq
(* 2026-08-24 10:13 *)
```,
)

#bib(..side(ids, parts))

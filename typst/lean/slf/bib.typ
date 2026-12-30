// Bib: 참고 문헌: 이 판의 몫. 본문은 /common/slf/bib.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/slf/bib.typ": bib
#show: chapter

#let ids = (
  "Bib": <slf-Bib>,
  "이 권에서 인용한 자료": <slf-Bib--1>,
  "slf-Bib-Birkedal_2c_-Torp-Smith_and_Yang_2006": <slf-Bib-Birkedal_2c_-Torp-Smith_and_Yang_2006>,
  "slf-Bib-Burstall-1972": <slf-Bib-Burstall-1972>,
  "slf-Bib-Chargu_e9_raud-2010": <slf-Bib-Chargu_e9_raud-2010>,
  "slf-Bib-Chargu_e9_raud-2011": <slf-Bib-Chargu_e9_raud-2011>,
  "slf-Bib-Chargu_e9_raud-2020": <slf-Bib-Chargu_e9_raud-2020>,
  "slf-Bib-Chargu_e9_raud-2023": <slf-Bib-Chargu_e9_raud-2023>,
  "slf-Bib-Chargu_e9_raud-et_al_2023": <slf-Bib-Chargu_e9_raud-et_al_2023>,
  "slf-Bib-Chlipala-et_al_2009": <slf-Bib-Chlipala-et_al_2009>,
  "slf-Bib-Gu_e9_neau_2c_-Jourdan_2c__Chargu_e9_raud_2c__and_Pottier_2019": <slf-Bib-Gu_e9_neau_2c_-Jourdan_2c__Chargu_e9_raud_2c__and_Pottier_2019>,
  "slf-Bib-Gu_e9_neau_2c_-Myreen_2c__Kumar_and_Norrish_2017": <slf-Bib-Gu_e9_neau_2c_-Myreen_2c__Kumar_and_Norrish_2017>,
  "slf-Bib-Dijstra-1975": <slf-Bib-Dijstra-1975>,
  "slf-Bib-Gordon-1989": <slf-Bib-Gordon-1989>,
  "slf-Bib-Krishnaswami_2c_-Birkedal_2c__and_Aldrich_2010": <slf-Bib-Krishnaswami_2c_-Birkedal_2c__and_Aldrich_2010>,
  "slf-Bib-Hennessy-and_Milner_1985": <slf-Bib-Hennessy-and_Milner_1985>,
  "slf-Bib-Honda_2c_-Berger_2c__and_Yoshida_2006": <slf-Bib-Honda_2c_-Berger_2c__and_Yoshida_2006>,
  "slf-Bib-Hobor-and_Villard_2013": <slf-Bib-Hobor-and_Villard_2013>,
  "slf-Bib-Ishtiaq-and_O_27_Hearn_2001": <slf-Bib-Ishtiaq-and_O_27_Hearn_2001>,
  "slf-Bib-Jung-et_al_2018": <slf-Bib-Jung-et_al_2018>,
  "slf-Bib-O_27_Hearn-and_Pym_1999": <slf-Bib-O_27_Hearn-and_Pym_1999>,
  "slf-Bib-O_27_Hearn_2c_-Reynolds_2c__and_Yang_2001": <slf-Bib-O_27_Hearn_2c_-Reynolds_2c__and_Yang_2001>,
  "slf-Bib-Ni_2c_-Shao_2006": <slf-Bib-Ni_2c_-Shao_2006>,
  "slf-Bib-Reynolds-2002": <slf-Bib-Reynolds-2002>,
  "slf-Bib-Reynolds-2000": <slf-Bib-Reynolds-2000>,
  "slf-Bib-Sch_e4_fer-et_al_2016": <slf-Bib-Sch_e4_fer-et_al_2016>,
  "slf-Bib-Tuerk-2010": <slf-Bib-Tuerk-2010>,
  "slf-Bib-Weber-2004": <slf-Bib-Weber-2004>,
  "slf-Bib-Yu_2c_-Hamid_2c__and_Shao_2003": <slf-Bib-Yu_2c_-Hamid_2c__and_Shao_2003>,
)

#let tokens = (:)

#let parts = (
  // Bib
  // 이 권에서 인용한 자료
  "이 권에서 인용한 자료 1": none,
)

#bib(..side(ids, parts, tokens: tokens))

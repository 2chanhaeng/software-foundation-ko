// 후기: 이 판의 몫. 본문은 /common/secf/postscript.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/secf/postscript.typ": postscript
#show: chapter

#let ids = (
  "Postscript": <secf-Postscript>,
  "돌아보기": <secf-Postscript--1>,
  "비간섭성": <secf-Postscript--1-1>,
  "안전한 다중 실행": <secf-Postscript--1-2>,
  "정보 흐름 제어 타입 시스템": <secf-Postscript--1-3>,
  "부채널": <secf-Postscript--1-4>,
  "추측 실행 공격": <secf-Postscript--1-5>,
  "둘러보기": <secf-Postscript--2>,
  "매개변수성을 이용한 비간섭성 증명": <secf-Postscript--2-1>,
  "상수 시간을 보존하는 C 컴파일러의 형식 검증": <secf-Postscript--2-2>,
  "Jasmin 프로그래밍 언어와 컴파일러": <secf-Postscript--2-3>,
  "기계화된 추측 로드 강화": <secf-Postscript--2-4>,
  "하드웨어 엔클레이브의 강한 타이밍 격리": <secf-Postscript--2-5>,
  "내다보기": <secf-Postscript--3>,
  "StaticIFC": <secf-StaticIFC>,
  "secf-Bib-Algehed-and_Bernardy_2019": <secf-Bib-Algehed-and_Bernardy_2019>,
  "secf-Bib-Algehed-et_al_2021": <secf-Bib-Algehed-et_al_2021>,
  "secf-Bib-Barthe-et_al_2020": <secf-Bib-Barthe-et_al_2020>,
  "secf-Bib-Jasmin": <secf-Bib-Jasmin>,
  "secf-Bib-Almeida-et_al_2020": <secf-Bib-Almeida-et_al_2020>,
  "secf-Bib-Shivakumar-et_al_2022": <secf-Bib-Shivakumar-et_al_2022>,
  "secf-Bib-Shivakumar-et_al_2023b": <secf-Bib-Shivakumar-et_al_2023b>,
  "secf-Bib-Arranz-Olmos-et_al_2025b": <secf-Bib-Arranz-Olmos-et_al_2025b>,
  "secf-Bib-Barthe-et_al_2021": <secf-Bib-Barthe-et_al_2021>,
  "secf-Bib-Arranz-Olmos-et_al_2025": <secf-Bib-Arranz-Olmos-et_al_2025>,
  "secf-Bib-Zhang-et_al_2023": <secf-Bib-Zhang-et_al_2023>,
  "secf-Bib-Baumann-et_al_2025": <secf-Bib-Baumann-et_al_2025>,
  "secf-Bib-Baumann-et_al_2026": <secf-Bib-Baumann-et_al_2026>,
  "secf-Bib-Lau-et_al_2024": <secf-Bib-Lau-et_al_2024>,
)

#let tokens = (:)

#let parts = (
  // Postscript
  // 돌아보기
  // 비간섭성
  // 안전한 다중 실행
  // 정보 흐름 제어 타입 시스템
  // 부채널
  // 추측 실행 공격
  // 둘러보기
  // 매개변수성을 이용한 비간섭성 증명
  // 상수 시간을 보존하는 C 컴파일러의 형식 검증
  // Jasmin 프로그래밍 언어와 컴파일러
  // 기계화된 추측 로드 강화
  // 하드웨어 엔클레이브의 강한 타이밍 격리
  // 내다보기
  "내다보기 1": none,
  // 이 장보다 나중에 이 판에 들어온 장으로 가는 링크
  "링크 secf-SpecCT": body => link(<secf-SpecCT>, body),
)

#postscript(..side(ids, parts, tokens: tokens))

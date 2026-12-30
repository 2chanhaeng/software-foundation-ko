#import "/lib/sf.typ": *
#import "/lean/common/ported.typ": ported-chapters, MIT-NOTICE
#show: chapter.with(numbered: false)

= 라이선스 <slf-License>

이 권은 Coq(Rocq)로 쓴 #link("https://softwarefoundations.cis.upenn.edu")[_Software Foundations_]의 6권 #link("https://softwarefoundations.cis.upenn.edu/slf-current/")[_Separation Logic Foundations_]\(Version 3.1, 이하 "원문")을 바탕으로 한 2차적 저작물입니다. 원문에서 다음을 바꾸었습니다.

- 이 권에 든 원문의 장에서 본문의 글과 코드 안의 주석을 AI(Claude)가 한국어로 옮겼습니다.
- 원문의 Coq 코드를 바탕으로 Lean 코드를 새로 썼습니다(Lean 4.37.1). 원문이 쓰는 Coq 라이브러리 TLC는 옮기지 않았고, 그 기능 가운데 이 권의 Lean 코드가 쓰는 몇 가지는 이 판이 새로 쓴 작은 보조 모듈 `SLF.TLC`가 대신합니다. 이 모듈은 책의 본문이 아니어서 이 권에 싣지 않았습니다. 연습문제의 해답은 원문처럼 비워 두었습니다.
- Lean과 맞지 않는 설명은 Lean에 맞게 고쳐 썼습니다.
- 한국어판 표제지와 이 라이선스 장을 더했습니다.

이 권의 장과 원문의 장은 다음과 같이 대응합니다.

#ported-chapters("slf")

이 권은 원문을 존중해 원문과 같은 MIT 라이선스로 배포됩니다. 원문의 저작권 고지와 라이선스 전문은 다음과 같습니다(번역하지 않은 영어 원문).

#MIT-NOTICE

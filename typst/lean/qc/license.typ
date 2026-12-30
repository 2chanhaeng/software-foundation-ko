#import "/lib/sf.typ": *
#import "/lean/common/ported.typ": ported-chapters, MIT-NOTICE
#show: chapter.with(numbered: false)

= 라이선스 <qc-License>

이 권은 Coq(Rocq)로 쓴 #link("https://softwarefoundations.cis.upenn.edu")[_Software Foundations_]의 4권 #link("https://softwarefoundations.cis.upenn.edu/qc-current/")[_QuickChick: Property-Based Testing in Rocq_]\(Version 2.1, 이하 "원문")을 바탕으로 한 2차적 저작물입니다. 원문에서 다음을 바꾸었습니다.

- 이 권에 든 원문의 장에서 본문의 글과 코드 안의 주석을 AI(Claude)가 한국어로 옮겼습니다.
- 원문의 Coq 코드를 바탕으로 Lean 코드를 새로 썼습니다(Lean 4.37.1). 원문이 쓰는 Rocq용 도구 QuickChick 대신 Lean 라이브러리 Plausible을 쓰도록 고쳤습니다. QuickChick의 명령줄 도구를 다루는 원문의 QuickChickTool 장은, Plausible에 그런 도구가 없어 이 판에서 같은 일을 하는 도구 `qctool`(`lean/qctool/`)을 Lean으로 만들어 옮겼습니다. 연습문제의 해답은 원문처럼 비워 두었습니다.
- Lean과 Plausible에 맞지 않는 설명은 그에 맞게 고쳐 썼습니다.
- 한국어판 표제지와 이 라이선스 장을 더했습니다.

이 권의 장과 원문의 장은 다음과 같이 대응합니다.

#ported-chapters("qc")

이 권은 원문을 존중해 원문과 같은 MIT 라이선스로 배포됩니다. 원문의 저작권 고지와 라이선스 전문은 다음과 같습니다(번역하지 않은 영어 원문).

#MIT-NOTICE

이 권의 Lean 코드는 Lean 라이브러리 #link("https://github.com/leanprover-community/plausible")[Plausible]\(v4.37.0)을 가져다 씁니다. Plausible은 이 권의 일부가 아니며 Apache License 2.0으로 배포됩니다. 이 권에는 Plausible의 코드를 싣지 않았고, 본문에 보이는 Plausible의 정의와 메시지는 Lean이 출력한 것(`#print`와 `#check`의 출력, 테스트의 보고, 유도 처리기의 추적 메시지)입니다.

#link(<qc-QuickChickTool>)[QuickChickTool] 장이 소개하는 명령줄 도구 `qctool`(이 한국어판 저장소 #link(REPOSITORY-URL)의 `lean/qctool/`)은 QuickChick의 명령줄 도구를 본떠 이 한국어판이 Lean으로 새로 만든 것이며, 그 도구의 코드를 가져오지는 않았습니다. 그 예제 `stack-compiler`는 원문 장의 코드(QuickChick 저장소의 `examples/stack-compiler`)를 Lean으로 옮긴 것입니다. 둘 다 MIT 라이선스로 배포됩니다. `qctool`로 테스트하는 프로젝트는 Plausible을 의존성으로 받습니다.

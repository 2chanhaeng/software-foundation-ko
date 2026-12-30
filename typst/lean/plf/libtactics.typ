// LibTactics: 이 판의 안내 장. 원래 시리즈의 LibTactics 장을 옮기지 않고, 그 장이 무엇이며
// 왜 Lean 판에는 필요 없는지, 원래 장을 어디서 읽을 수 있는지 알립니다. 장 제목은 Coq 판과 함께
// 씁니다(/common/plf/libtactics.typ). 본문은 이 판이 쓴 글입니다(MIT).
#import "/lib/sf.typ": *
#import "/common/plf/libtactics.typ": LIBTACTICS-TITLE
#show: chapter

= #LIBTACTICS-TITLE <plf-LibTactics>

원래 시리즈의 이 장은 Arthur Charguéraud가 관리하는 Rocq 택틱 라이브러리 `LibTactics.v`의 소스 파일 그 자체입니다. Rocq 표준 배포판의 기본 택틱을 확장하는 택틱들의 구현과 자세한 문서가 들어 있습니다. 표준 택틱의 여러 한계를 넘어서, 더 짧고 더 견고한 증명 스크립트를 쓰도록 돕는 것이 목적입니다. 가설에만 이름을 붙이는 도입과 inversion, 등식을 치환해 주는 inversion, n항 논리곱·논리합·존재 양화를 다루는 택틱, 보조정리를 인스턴스화하는 순방향 연쇄 택틱, 택틱 뒤에 기호를 붙여 하위 목표마다 자동화를 부르는 문법, 가설을 지우고 이름을 바꾸고 정렬하는 택틱 등이 있습니다. 원래 시리즈도 독자가 이 파일을 읽을 필요는 없다고 하며, 그 대신 가장 쓸모 있는 택틱들을 소개하는 #link(<plf-UseTactics>)[UseTactics] 장을 읽기를 권합니다.

이 판에는 이 장을 옮기지 않았습니다. 이 장은 Rocq의 택틱 언어 Ltac으로 쓴 라이브러리 코드여서 Lean에서는 쓸 수 없습니다. 그리고 Lean 독자에게는 이런 라이브러리가 필요하지 않습니다. 이 라이브러리가 Rocq에 더해 주는 것 가운데 원래 시리즈가 가르치는 것은 대부분 Lean의 코어 택틱에 이미 있거나 가까운 것이 있습니다. 예를 들어 `rintro`와 `obtain`은 패턴으로 가설에 이름을 붙이면서 논리곱과 존재 양화를 한 번에 풀어 줍니다. 귀납적으로 정의된 가설에 `cases`를 쓰면, 인덱스를 맞추며 생기는 등식을 `cases`가 스스로 치환합니다. 택틱 조합자 `<;>`는 앞 택틱이 만든 하위 목표마다 같은 택틱을 실행합니다. 원래 시리즈가 가르치는 택틱이 하나하나 Lean에서 무엇에 해당하는지는 뒤의 두 장에 정리했습니다. #link(<plf-UseTactics>)[UseTactics] 장은 이 라이브러리의 택틱을, #link(<plf-UseAuto>)[UseAuto] 장은 자동화 택틱을 다룹니다. 꼭 맞는 것이 없는 택틱이 필요하다면 Lean에서 직접 만들 수 있습니다. 그 방법은 1권 AltAuto 장의 #xlink(<lf-AltAuto--5>)[택틱 만들기: 매크로와 메타프로그래밍] 절에서 배웁니다.

원래 장이 궁금하다면 이 한국어판의 Coq(Rocq) 판 2권 _프로그래밍 언어 기초_에 있는 "LibTactics: 쓸모 있는 범용 택틱 모음" 장을 읽거나, 원문 #link("https://softwarefoundations.cis.upenn.edu/plf-current/LibTactics.html")을 보세요.

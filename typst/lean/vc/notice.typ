// Verifiable C(5권)의 안내 장: 이 판이 쓴 글(MIT). 원래 권이 무엇이며 왜 이 판에 없는지,
// Lean 독자가 무엇을 읽으면 되는지 알립니다. VST를 소개하는 문단과 목록은 Coq 판
// Verif_sumarray 장의 글을 인용합니다(/common/vc/verif_sumarray.typ).
#import "/lib/sf.typ": *
#import "/common/vc/verif_sumarray.typ": VST-TOOLCHAIN
#show: chapter

= 이 권에 대하여 <vc-Notice>

원래 시리즈의 5권 _Verifiable C_는 실제 C 프로그램이 올바르다는 것을 Rocq에서 증명하는 법을 가르칩니다. 원래 권이 쓰는 도구는 Verified Software Toolchain(VST)입니다. 원래 권은 첫 장에서 VST를 이렇게 소개합니다.

#quote(block: true)[#VST-TOOLCHAIN]

원래 권의 장마다 작은 C 프로그램을 하나씩 골라 명세를 쓰고 Verifiable C로 증명합니다. 배열의 합, 연결 리스트 뒤집기와 이어 붙이기, 스택, 문자열 함수, 해시 테이블 같은 것들입니다. C 파일은 CompCert에 딸린 도구 clightgen으로 파싱해, 그 구문 트리를 Rocq의 귀납적 자료 구조로 적은 파일을 얻은 다음 증명합니다. 뒷부분에서는 프로그램을 모듈마다 따로 검증하고 그 증명을 합치는 검증된 소프트웨어 단위(VSU)를 다룹니다.

이 판에는 이 권을 옮기지 않았습니다. 원래 권은 처음부터 끝까지 VST를 씁니다. Verifiable C의 증명 규칙, VST-Floyd의 증명 택틱, CompCert의 C 의미론에 대한 건전성 증명은 모두 Rocq로 쓰여 있어서 Lean에서는 쓸 수 없습니다. 그리고 Lean에는 아직 VST에 해당하는 도구가 없습니다. 2권 끝의 안내 장 #xlink(<plf-LibTactics>)[LibTactics], #xlink(<plf-UseTactics>)[UseTactics], #xlink(<plf-UseAuto>)[UseAuto]가 알리는 장은 Lean에서는 필요 없어서 옮기지 않았지만, 이 권은 그렇지 않습니다. 필요 없어서가 아니라 Lean으로 옮길 바탕이 없어서 빠졌습니다.

Lean 독자는 다음을 읽으면 됩니다.

- 분리 논리 자체는 이 판의 6권 _분리 논리 기초_에서 Lean으로 배울 수 있습니다(#xlink(<slf-Preface>)[서문]). 그 권은 분리 논리의 기초와 그것으로 프로그램 검증 도구를 만드는 원리를 다룹니다. 분리 논리로 실제 자료 구조와 알고리즘을 검증하는 일은 원래 권이 다루는 몫입니다.
- 원래 권이 전제하는 호어 논리는 이 판의 2권 #xlink(<plf-Hoare>)[Hoare] 장과 #xlink(<plf-Hoare2>)[Hoare2] 장에서 배웁니다.
- 원래 권은 이 한국어판의 Coq(Rocq) 판 5권 _검증 가능한 C_로 읽을 수 있고, 원문은 #link("https://softwarefoundations.cis.upenn.edu/vc-current/index.html")에 있습니다. 그 권을 공부하려면 Rocq와 함께 VST를 설치해야 합니다.

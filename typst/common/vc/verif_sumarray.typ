// Verif_sumarray: 두 판이 함께 쓰는 글. Coq 판 Verif_sumarray 장(coq/vc/verif_sumarray.typ)의
// 첫 절에서 VST를 소개하는 문단과 목록입니다. Lean 판 5권의 안내 장(lean/vc/notice.typ)은 이
// 글을 원문의 말로 인용합니다(typst/README.md의 "공유 원고").

#let VST-TOOLCHAIN = [
Verified Software Toolchain은 C 프로그램의 기능적 정확성을 증명하기 위한 도구 모음으로, 다음으로 이루어져 있습니다.

- 분리 논리에 기반한 Verifiable C라는 _프로그램 논리_.
- 여러분이 자신의 프로그램에 프로그램 논리를 적용하도록 돕는 VST-Floyd라는 _증명 자동화 시스템_.
- Rocq로 작성된 건전성 증명. 이 증명은 여러분이 프로그램에 대해 증명한 성질이 무엇이든 C 소스 언어의 연산 의미론에 따른 어떤 실행에서도 실제로 성립함을 보장합니다. 게다가 이 증명은 검증된 최적화 C 컴파일러인 CompCert의 정확성 증명과 _합성_되므로, 어셈블리 언어 프로그램의 동작에 대한 보장도 얻을 수 있습니다.
]

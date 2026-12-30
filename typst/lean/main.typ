#import "/lib/sf.typ": *
#show: edition.with(
  key: "lean",
  title: [소프트웨어 기초: Lean 판],
  subtitle: [Software Foundations를 Lean으로 옮긴 한국어판: 1권 논리적 기초, 2권 프로그래밍 언어 기초, 3권 검증된 함수형 알고리즘, 4권 Plausible: Lean에서의 속성 기반 테스팅, 5권 검증 가능한 C(이 판에 없는 권을 알리는 안내), 6권 분리 논리 기초, 7권 보안 기초. 1권과 2권의 기본 장은 Software Foundations in Lean의 장을 번역한 것입니다],
  cover: image("cover.svg"),
  combined: true,
  numbered: true,
)

#include "lf/volume.typ"
#include "plf/volume.typ"
#include "vfa/volume.typ"
#include "qc/volume.typ"
#include "vc/volume.typ"
#include "slf/volume.typ"
#include "secf/volume.typ"

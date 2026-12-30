// LibSepMinimal: 부록 - 최소한의 건전성 증명: 여러 판이 함께 쓰는 본문. 판마다 이 함수를 부르는 장 파일이 있습니다:
// coq/slf/libsepminimal.typ, lean/<권>/libsepminimal.typ.
// 판이 제 것을 넣는 자리: #id("…")는 그 판의 레이블, #t[…]는 그 판이 달리 쓰는 인라인 코드,
// #part("…")는 그 판만의 블록 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *

#let libsepminimal(id, t, part) = [
= LibSepMinimal: 부록 - 최소한의 건전성 증명
#id("LibSepMinimal")

이 파일은 옴니 큰 걸음 의미론(omni-big-step semantics)에 대한 분리 논리 추론 규칙의 건전성을, 다른 파일에 의존하지 않는 최소한의 형태로 형식화한 것입니다. 작은 걸음 의미론에 기반한 전개를 보려면 #part("링크 slf-Triples")[Triples] 장에서 설명하는 두 가지 접근법을 참고하세요.

== 소스 언어
#id("소스 언어")

=== 구문
#id("구문")

#part("구문 1")

변수는 문자열로 정의하며, `var_eq`는 불리언 비교를 나타냅니다.

#part("var")

위치는 자연수로 정의합니다.

#part("loc")

기본 연산에는 메모리 연산과 함께, 전체 산술 연산과 부분 산술 연산의 예시로 덧셈과 나눗셈이 들어 있습니다.

#part("prim")

닫힌 값(자유 변수를 포함하지 않는다고 가정합니다)의 문법에는 기본 타입의 값, 기본 연산, 클로저가 들어 있습니다.

#part("val")

항의 문법에는 닫힌 값, 변수, 함수, 적용, let 바인딩, 조건문이 들어 있습니다.

#part("구문 2")

평가 규칙을 간결하게 진술하기 위해 강제 변환을 사용합니다.

#part("구문 3")

값의 타입은 원소가 있는(inhabited) 타입입니다(유한 맵 연산에 유용합니다).

#part("Inhab_val")

#part("구문 4")

#part("heap")

#part("구문 5")

#part("구문 6")

=== 의미론
#id("의미론")

표준적인 포획 회피 치환은 `subst` `y` `w` `t`로 적습니다.

#part("subst")

=== 옴니 큰 걸음 의미론의 정의
#id("옴니 큰 걸음 의미론의 정의")

#part("eval")

=== 힙 동등성과 힙 서로소성을 위한 자동화
#id("힙 동등성과 힙 서로소성을 위한 자동화")

#part("힙 동등성과 힙 서로소성을 위한 자동화 1")

#part("힙 동등성과 힙 서로소성을 위한 자동화 2")

#part("힙 동등성과 힙 서로소성을 위한 자동화 3")

#part("힙 동등성과 힙 서로소성을 위한 자동화 4")

== 힙 술어와 함축
#id("힙 술어와 함축")

=== 외연성 공리
#id("외연성 공리")

#part("외연성 공리 1")

#part("functional_extensionality")

=== 핵심 힙 술어
#id("핵심 힙 술어")

힙 술어의 타입은 #t[`hprop`][이라고] 부릅니다.

#part("hprop")

#part("핵심 힙 술어 1")

#part("핵심 힙 술어 2")

핵심 힙 술어와 그에 연관된 표기법은 다음과 같습니다.

- `\[]`는 빈 힙 술어를 나타냅니다
- `\[P]`는 순수 사실을 나타냅니다
- `p` `~~>` `v`는 원소가 하나인 힙(singleton heap)을 나타냅니다
- `H₁` `\*` `H₂`는 분리 논리곱을 나타냅니다
- `Q₁` `\*+` `H₂`는 사후 조건을 확장하는 분리 논리곱을 나타냅니다
- #t[`\∃` `x,` `H`][는] 존재 양화를 나타냅니다
- #t[`\∀` `x,` `H`][는] 전칭 양화를 나타냅니다.

#part("hempty")

=== 함축
#id("함축")

#part("함축 1")

힙 술어에 대한 함축이며, `H₁` `==>` `H₂`로 적습니다.

#part("himpl")

사후 조건 사이의 함축이며, `Q₁` `===>` `Q₂`로 적습니다

#part("qimpl")

함축은 힙 술어 위의 순서를 정의합니다

#part("himpl_refl")

=== `hstar`의 성질
#id("hstar의 성질")

#part("hstar_intro")

택틱에 유용한, 대칭적인 추가 결과

#part("hstar_hempty_r")

=== `hpure`의 성질
#id("hpure의 성질")

#part("hstar_hpure_l")

=== `hexists`의 성질
#id("hexists의 성질")

#part("himpl_hexists_l")

=== `hforall`의 성질
#id("hforall의 성질")

#part("himpl_hforall_r")

=== `hsingle`의 성질
#id("hsingle의 성질")

#part("hstar_hsingle_same_loc")

=== 함축을 단순화하는 기본 택틱
#id("함축을 단순화하는 기본 택틱")

`xsimpl`은 함축 관계에 대해 즉각적인 단순화를 수행합니다.

#part("함축을 단순화하는 기본 택틱 1")

`xchange`는 함축 안에서 재작성하는 것을 돕습니다.

#part("xchange_lemma")

== 분리 논리
#id("분리 논리")

=== 분리 논리 삼중쌍의 정의
#id("분리 논리 삼중쌍의 정의")

#part("triple")

=== 옴니 큰 걸음 의미론의 핵심 성질
#id("옴니 큰 걸음 의미론의 핵심 성질")

#part("eval_conseq")

=== 구조 규칙
#id("구조 규칙")

#part("triple_conseq")

=== 항에 대한 추론 규칙
#id("항에 대한 추론 규칙")

#part("triple_val")

=== 기본 연산의 명세
#id("기본 연산의 명세")

#part("triple_add")

== 보너스: 증명 예제
#id("보너스: 증명 예제")

이 증명에 대한 설명은 #part("링크 slf-Rules")[Rules] 장을 참고하세요.

```ocaml
let incr p =
   let n = !p in
   let m = n+1 in
   p := m
```

저수준 구문으로 작성한 함수 `incr`의 정의입니다.

#part("incr")

함수 `incr`의 명세입니다.

#part("triple_incr")

추론 규칙을 직접 적용해 `incr`을 검증합니다.

#part("보너스: 증명 예제 1")
]

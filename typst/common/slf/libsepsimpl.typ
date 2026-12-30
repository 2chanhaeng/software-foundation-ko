// LibSepSimpl: 부록 - 함축 단순화 택틱: 여러 판이 함께 쓰는 본문. 판마다 이 함수를 부르는 장 파일이 있습니다:
// coq/slf/libsepsimpl.typ, lean/<권>/libsepsimpl.typ.
// 판이 제 것을 넣는 자리: #id("…")는 그 판의 레이블, #t[…]는 그 판이 달리 쓰는 인라인 코드,
// #part("…")는 그 판만의 블록 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *

#let libsepsimpl(id, t, part) = [
= LibSepSimpl: 부록 - 함축 단순화 택틱
#id("LibSepSimpl")

#part("LibSepSimpl 1")

#part("LibSepSimpl 2")

#part("LibSepSimpl 3")

#part("LibSepSimpl 4")

- `xsimpl`은 힙 함축을 단순화합니다.
- `xpull`은 `xsimpl`의 제한된 버전으로, 함축의 좌변에만 작용하고 우변은 수정하지 않은 채로 둡니다.
- `xchange`는 함축에서 추이성 단계를 수행합니다. 즉 우변에 있는 힙 술어 중 일부를, 그것이 함축하는 다른 힙 술어 집합으로 바꿀 수 있게 해 줍니다.

보너스: `rew_heap` 택틱은 힙 술어 식을 정규화합니다. 이 택틱은 이 강의에서는 쓰이지 않습니다.

#part("LibSepSimpl 5")

#part("LibSepSimpl 6")

=== 연산자
#id("연산자")

힙 술어와 함축의 개념이 제공되어야 합니다.

#part("hprop")

분리 논리의 핵심 연산자들이 제공되어야 합니다.

#part("hempty")

술어 `haffine`이 제공되어야 합니다. 완전히 선형인 논리라면 항상 거짓인 술어를 쓰고, 완전히 아핀인 논리라면 항상 참인 술어를 씁니다.

#part("haffine")

=== 표기법
#id("표기법")

요구되는 성질을 진술하는 데 다음 표기법을 사용합니다.

#part("표기법 1")

#part("표기법 2")

다음 성질들이 만족되어야 합니다.

#part("표기법 3")

함축은 순서 관계여야 합니다.

#part("himpl_refl")

스타와 빈 힙 술어는 가환 모노이드를 이루어야 합니다.

#part("hstar_hempty_l")

함축에 대한 프레임 성질이 성립해야 합니다.

#part("himpl_frame_lr")

hpure의 특성화

#part("himpl_hempty_hpure")

`hexists`의 특성화

#part("himpl_hexists_l")

`hforall`의 특성화

#part("himpl_hforall_r")

`hwand`의 특성화

#part("hwand_equiv")

`qwand`의 특성화

#part("qwand_equiv")

`htop`의 특성화

#part("himpl_htop_r")

`hgc`의 특성화

#part("haffine_hempty")

#part("표기법 4")

#part("표기법 5")

#part("표기법 6")

=== `himpl`의 성질
#id("himpl의 성질")

#part("himpl_of_eq")

=== `qimpl`의 성질
#id("qimpl의 성질")

#part("qimpl_refl")

=== `hstar`의 성질
#id("hstar의 성질")

#part("hstar_comm_assoc")

=== 표현 술어
#id("표현 술어")

화살표 표기법은 보통 `x` `~>` `R` `x` 꼴로 쓰이며, 표현 술어 `R`에 따라 `X`가 힙 구조 `x`를 기술하는 논리적 값임을 나타냅니다. 이것은 힙 술어 `R` `X` `x`에 대한 표기법일 뿐입니다.

#part("repr")

`x` `~>` `Id` `X`는 빈 힙에서 `x`가 `X`와 같을 때 성립합니다. `Id`를 항등 표현 술어라고 부릅니다.

#part("Id")

`xrepr_clean`은 화살표를 펼쳐서 #t[`p` `~>` `(fun` `_` `⇒` `_)`]의 인스턴스를 단순화하는데, 본문이 지역적으로 속박된 변수를 포획하지 않을 때에만 그렇게 합니다. 이 택틱은 보통 직접 사용하지 않아야 합니다.

#part("xrepr_clean_core")

=== `hstar`로 이루어진 식을 정규화하는 `rew_heap` 택틱
#id("hstar로 이루어진 식을 정규화하는 rew_heap 택틱")

`rew_heap`은 빈 힙 술어를 제거하고, 스타의 결합성에 대해 정규화합니다.

`rew_heap_assoc`은 결합성에 대해서만 정규화합니다. (택틱 구현을 위해 내부적으로만 사용해야 합니다.

#part("star_post_empty")

=== `xpull`과 `xsimpl`이 사용하는 보조 택틱
#id("xpull과 xsimpl이 사용하는 보조 택틱")

#part("remove_empty_heaps_from")

=== 힙 함축을 위한 `xsimpl` 택틱과 `xpull` 택틱
#id("힙 함축을 위한 xsimpl 택틱과 xpull 택틱")

이 택틱들의 구현은 꽤 복잡합니다. 택틱의 고수준 명세는 다음 문서의 마지막 부록에 나와 있습니다: #link("http://www.chargueraud.org/research/2020/seq_seplogic/seq_seplogic.pdf")\.

==== `xaffine` 임시 정의
#id("xaffine 임시 정의")

#part("xaffine_core")

==== `xsimpl` 같은 택틱을 위한 힌트
#id("xsimpl 같은 택틱을 위한 힌트")

#part("Xsimpl_hint")

==== 반복된 `hstar`를 뒤집는 보조정리 `hstars_reorder_..`
#id("반복된 hstar를 뒤집는 보조정리 hstars_reorder_..")

#part("반복된 hstar를 뒤집는 보조정리 hstars_reorder_.. 1")

#part("hstars_flip_0")

==== 깊숙이 있는 가설을 꺼내는 보조정리 `hstars_pick_...`
#id("깊숙이 있는 가설을 꺼내는 보조정리 hstars_pick_...")

#part("깊숙이 있는 가설을 꺼내는 보조정리 hstars_pick_... 1")

#part("hstars_last")

`hstars_pick_lemma` `i`는 아래 보조정리 중 하나를 반환합니다. 이 보조정리들은 i번째 항목을 꺼내 맨 앞으로 가져옴으로써 반복된 스타 안의 순서를 바꿀 수 있게 해 줍니다.

#part("hstars_pick_1")

==== `xsimpl` 택틱에 대한 문서
#id("xsimpl 택틱에 대한 문서")

\... `xsimpl`에 대한 문서는 갱신 예정

마지막에는 좌변과 우변이 단순화되고 서로 상쇄되지 않은 항목들이 남은 힙 함축이 남습니다. 이 시점에서 목표가 `H` `==>` `\GC`나 `H` `==>` `\Top` 꼴이거나, 어떤 존재 변수 `H'`에 대해 `H` `==>` `?H'` 꼴이면 `xsimpl`이 목표를 해결합니다. 그렇지 않으면 남은 것을 그대로 둡니다.

상쇄 단계에서 `xsimpl`은 `H'` 자체가 `H`와 구문적으로 같거나, `H`와 `H'` 둘 다 같은 `x`에 대해 `x` `~>` `...` 꼴이면 좌변의 `H`와 우변의 `H'` 쌍을 서로 상쇄합니다. 좌변에는 `x` `~>` `R` `X`, 우변에는 `x` `~>` `R'` `X'` 꼴로 서로 맞지 않는 경우에는 `xsimpl`이 `(x` `~>` `R` `X)` `=` `(x` `~>` `R'` `X')` 꼴의 목표를 만들어 내는데, 이 목표는 아마 풀 수 없을 것이라는 점에 유의하세요. `xsimpl`을 호출하기 전에 적절한 변환 단계를 수행하는 것은 사용자의 몫입니다.

참고: `x` `~>` `...` 꼴을 특별하게 다루는 이유는, 좌변의 `x` `~>` `R` `X`를 어떤 존재 변수 `?Y`에 대한 `x` `~>` `R` `?Y`와 자동으로 상쇄할 수 있으면 매우 유용하기 때문입니다. 이 존재 변수는 보통 존재 양화에서 도입된 것으로, 예를 들어 #t[`\∃` `Y,` `x` `~>` `R` `Y`] 같은 데서 나옵니다.

참고: 중요한 점은, `?x`가 아직 인스턴스화되지 않은 존재 변수일 때 `xsimpl`이 `?x` `~>` `...` 꼴의 표현 술어에 대해서는 어떤 단순화도 시도하지 않는다는 것입니다. 이런 상황은 예를 들어 다음과 같은 우변에서 생길 수 있습니다: #t[`\∃` `p,` `(r` `~>` `Ref` `p)` `\*` `(p` `~>` `Ref` `3)`]\.

특별한 기능으로, `xsimpl`에는 (존재 변수를 도입하는 대신) 존재 양화된 변수를 인스턴스화할 선택적 인자를 줄 수 있습니다. 이 선택적 인자들은 왼쪽에서 오른쪽 순서로 주어야 하며, 먼저 맞는 것부터 쓰입니다. 즉 맨 앞의 값은 그 타입이 존재 양화사가 기대하는 타입과 맞으면 사용되고, 그렇지 않으면 그 존재 양화사에 대해서는 존재 변수가 도입됩니다.

`Xsimpl` `(Hla,` `Hlw,` `Hlt)` `(Hra,` `Hrg,` `Hrt)`는 함축 `Hla` `\*` `Hlw` `\*` `Hlt` `==>` `Hra` `\*` `Hrg` `\*` `Hrt`로 해석되며, 각 구성 요소는 다음과 같습니다.

- `Hla`는 좌변에서 "정리된" 항목을 나타냅니다
- `Hlw`는 좌변의 #t[`H₁` `\−∗` `H₂`] 및 #t[`Q₁` `\−−∗` `Q₂`] 항목을 나타냅니다
- `Hlt`는 좌변에서 아직 처리해야 할 나머지 항목을 나타냅니다
- `Hra`는 우변에서 "정리된" 항목을 나타냅니다
- `Hrg`는 우변의 `\GC` 및 `\Top` 항목을 나타냅니다
- `Hrt`는 우변에서 아직 처리해야 할 나머지 항목을 나타냅니다

참고: 모든 항목은 반복된 hstar로 이루어져 있고, 항상 빈 힙으로 끝난다고 가정합니다.

#part("Xsimpl")

`protect` `X`는 `xsimpl`이 `X` 내부를 들여다보지 못하게 막는 데 쓰입니다

#part("protect")

`xsimpl` 구현용 보조정리를 증명하기 위한 도우미 보조정리입니다.

#part("Xsimpl_trans_l")

==== `xsimpl`이 사용하는 보조정리를 세우기 위한 기본 상쇄 택틱
#id("xsimpl이 사용하는 보조정리를 세우기 위한 기본 상쇄 택틱")

#part("hstars_simpl_start")

==== 전이 보조정리
#id("전이 보조정리")

과정을 시작하기 위한 전이 보조정리

#part("xpull_protect")

좌변 추출 연산을 위한 전이 보조정리

#part("xsimpl_l_start")

좌변 상쇄 연산을 위한 전이 보조정리. 이때 Hlt는 비어 있는 것으로 봅니다

#part("xsimpl_l_cancel_hwand_hempty")

우변 추출 연산을 위한 전이 보조정리

#part("xsimpl_r_start")

`\Top`과 `\GC` 상쇄를 위한 전이 보조정리

#part("xsimpl_r_hgc_or_htop")

Hlw와 Hlt가 비어 있을 때 적용하도록 만든 좌변/우변 상쇄용 전이 보조정리

#part("xsimpl_lr_start")

누산기를 다시 제자리로 뒤집는 보조정리

#part("xsimpl_flip_acc_l")

==== 상쇄할 가설을 고르는 보조정리
#id("상쇄할 가설을 고르는 보조정리")

`xsimpl_pick` `i`는 `Xsimpl` `((H₁` `\*` `..` `\*` `Hi` `\*` `..` `\*` `Hn),` `Hlw,` `Hlt)` `HR` 꼴의 목표에 적용되어 그 목표를 `Xsimpl` `((Hi` `\*` `H₁` `..` `\*` `H{i-1}` `\*` `H{i+1}` `\*` `..` `\*` `Hn),` `Hlw,` `Hlt)` `HR`로 바꿉니다.

#part("xsimpl_pick_lemma")

`xsimpl_pick_st` `f`는 `Xsimpl` `((H₁` `\*` `..` `\*` `Hi` `\*` `..` `\*` `Hn),` `Hlw,` `Hlt)` `HR` 꼴의 목표에 적용되어, `f` `Hi`가 `true`를 반환하는 첫 번째 `i`에 대해 그 목표를 `Xsimpl` `((Hi` `\*` `H₁` `..` `\*` `H{i-1}` `\*` `H{i+1}` `\*` `..` `\*` `Hn),` `Hlw,` `Hlt)` `HR`로 바꿉니다.

#part("xsimpl_pick_st")

`xsimpl_pick_syntactically` `H`는 위 택틱의 변형으로, 단일화 가능성이 아니라 구문적 동등성만 검사합니다.

#part("xsimpl_pick_syntactically")

`xsimpl_pick_unifiable` `H`는 `Hla`가 `H₁` `\*` `..` `\*` `Hn` `\*` `\[]` 꼴일 때 `Xsimpl` `(Hla,` `Hlw,` `Hlt)` `HR` 꼴의 목표에 적용됩니다. 이 택틱은 `Hi`들 가운데에서 `H`를 찾습니다. 찾으면 그 `Hi`를 맨 앞, 즉 `H₁` 바로 앞으로 옮깁니다. 찾지 못하면 실패합니다.

#part("xsimpl_pick_unifiable")

`xsimpl_pick_same` `H`는 위의 두 가지 중 하나를 고른 것으로, `xsimpl`이 기본으로 사용하는 버전입니다. 구문적 매칭은 더 빠르지만 표현력이 떨어집니다.

#part("xsimpl_pick_same")

`xsimpl_pick_applied` `Q`는 `Hla`가 `H₁` `\*` `..` `\*` `Hn` `\*` `\[]` 꼴일 때 `Xsimpl` `(Hla,` `Hlw,` `Hlt)` `HR` 꼴의 목표에 적용됩니다. 이 택틱은 `Hi`들 가운데에서 `Q` `?x`를 찾습니다. 찾으면 그 `Hi`를 맨 앞, 즉 `H₁` 바로 앞으로 옮깁니다. 찾지 못하면 실패합니다.

#part("xsimpl_pick_applied")

`repr_get_predicate` `H`는 `p` `~>` `R` `_` `...` `_` 꼴의 `H`에 적용되어 `R`을 반환합니다.

#part("repr_get_predicate")

`xsimpl_pick_repr` `H`는 `Hla`가 `H₁` `\*` `..` `\*` `Hn` `\*` `\[]` 꼴이고 `H`가 `p` `~>` `R` `_` 꼴(`repr` `_` `p`와 같음)일 때 `Xsimpl` `(Hla,` `Hlw,` `Hlt)` `HR` 꼴의 목표에 적용됩니다. 이 택틱은 `Hi`들 가운데에서 `p` `~>` `R` `_` 꼴을 찾습니다. 찾으면 그 `Hi`를 맨 앞, 즉 `H₁` 바로 앞으로 옮깁니다. 찾지 못하면 실패합니다.

#part("xsimpl_pick_repr")

==== 택틱의 시작과 종료
#id("택틱의 시작과 종료")

#part("xsimpl_handle_qimpl")

==== 단계에 쓰이는 보조 함수
#id("단계에 쓰이는 보조 함수")

#part("단계에 쓰이는 보조 함수 1")

#part("xsimpl_lr_cancel_eq_repr_post")

#part("단계에 쓰이는 보조 함수 2")

#part("xsimpl_r_hexists_apply")

#part("단계에 쓰이는 보조 함수 3")

#part("xsimpl_hook")

==== 택틱의 단계
#id("택틱의 단계")

#part("xsimpl_hwand_hstars_l")

==== 택틱 표기법
#id("택틱 표기법")

#part("xpull_core")

==== `xchange` 택틱
#id("xchange 택틱")

`xchange`는 함축의 좌변에 대해 재작성을 수행합니다. 본질적으로 이 택틱은 `H₁` `\*` `H₂` `==>` `H₃` 꼴의 목표에 적용되어, 함축 `H₁` `==>` `H₁'`에 기대어 목표를 `H₁'` `\*` `H₂` `==>` `H₃` 꼴로 바꿉니다.

실제로 이 택틱은 두 가지 면에서 조금 더 유연합니다.

- 좌변이 정확히 `H₁` `\*` `H₂` 꼴일 것을 강요하지 않습니다
- 인스턴스화한 결과가 `H₁` `==>` `H₁'` 꼴의 힙 함축이 되는 보조정리라면 무엇이든 인자로 받습니다.

구체적으로 말하면, 이 택틱은 아래에 나오는 `xchange_lemma`라는 보조정리의 적용을 감싼 것일 뿐입니다.

`xchanges`는 `xchange` 호출에 하위 목표들에 대한 `xsimpl` 호출을 결합한 것입니다.

#part("xchange_lemma")

`xchange`를 위한 오류 보고 지원(`xchanges`에는 해당하지 않음)

#part("xchange_hidden")

== 데모
#id("데모")

=== `rew_heap` 데모
#id("rew_heap 데모")

#part("rew_heap_demo_with_evar")

=== `hstars` 데모
#id("hstars 데모")

#part("hstars_flip_demo")

=== `xsimpl_hint` 데모
#id("xsimpl_hint 데모")

#part("xsimpl_demo_hints")

=== `hstars_pick` 데모
#id("hstars_pick 데모")

#part("demo_hstars_pick_1")

=== `hstars_simpl` 데모
#id("hstars_simpl 데모")

#part("demo_hstars_simpl_1")

=== `xsimpl_pick` 데모
#id("xsimpl_pick 데모")

#part("xsimpl_pick_demo")

=== `xpull`과 `xsimpl` 데모
#id("xpull과 xsimpl 데모")

#part("xpull_demo")

=== `xchange` 데모
#id("xchange 데모")

#part("xchange_demo_1")
]

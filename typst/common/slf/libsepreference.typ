// LibSepReference: 부록 - 전체 구성: 여러 판이 함께 쓰는 본문. 판마다 이 함수를 부르는 장 파일이 있습니다:
// coq/slf/libsepreference.typ, lean/<권>/libsepreference.typ.
// 판이 제 것을 넣는 자리: #id("…")는 그 판의 레이블, #t[…]는 그 판이 달리 쓰는 인라인 코드,
// #part("…")는 그 판만의 블록 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *

#let libsepreference(id, t, part) = [
= LibSepReference: 부록 - 전체 구성
#id("LibSepReference")

이 파일은 최약 사전 조건 스타일의 특성식 생성기(#part("링크 slf-WPgen")[WPgen] 장에서 `wpgen`이라는 이름으로 소개한 함수)를 처음부터 끝까지 구성합니다. 대상은 프로그램이 A-정규형으로 되어 있다고 가정하는 핵심 프로그래밍 언어이며, 필드가 최대 3개인 레코드도 지원합니다.

#part("LibSepReference 1")

== 임포트
#id("임포트")

=== 외연성 공리
#id("외연성 공리")

#part("외연성 공리 1")

#part("functional_extensionality")

=== 변수
#id("변수")

이 파일의 머리말에서 정의를 임포트하는 #t[`LibSepVar.v`] 파일은 타입 #t[`var`][를] #t[`string`]의 별칭으로 정의합니다. 또한 두 변수를 비교하는 불리언 함수 `var_eq` `x` `y`와, 목표에 나타나는 `if` `var_eq` `x` `y` `then` `..` `else` `..` 꼴의 식에 대해 경우 분석을 수행하는 택틱 `case_var`도 제공합니다.

=== 유한 맵
#id("유한 맵")

#part("유한 맵 1")

== 소스 언어
#id("소스 언어")

=== 구문
#id("구문")

기본 연산의 문법에는 여러 연산이 들어 있습니다.

#part("prim")

위치는 자연수로 정의합니다.

#part("loc")

널 위치는 주소 0에 해당합니다.

#part("null")

닫힌 값의 문법에는 #t[`int`][와] #t[`bool`] 같은 기본 값뿐 아니라 위치와 클로저도 들어 있습니다. 또한 두 가지 특수한 값, 즉 배열의 형식화에 쓰이는 #t[`val_uninit`][와] 오류 전파를 다루는 의미론을 진술하는 데 쓰이는 #t[`val_error`]도 들어 있습니다.

#part("val")

항의 문법에는 값, 변수, 함수, 적용, 순차, let 바인딩, 조건문이 들어 있습니다. 순차는 let 바인딩으로 대신할 수 있어 중복이지만, 실제로는 쓸모없는 이름을 바인딩하지 않아도 되게 해 주어 유용하며, let 바인딩에 대한 결과를 증명하기 전에 몸풀기 역할을 하는 경우가 많습니다.

#part("구문 1")

상태, 다른 말로 #t[`heap`][은] 위치에서 값으로 가는 유한 맵으로 이루어집니다. 레코드와 배열은 연속된 셀들의 집합으로 표현되며, 그 앞에 블록의 길이를 나타내는 헤더 필드가 옵니다.

#part("heap")

=== #langname() 조정
#id("Rocq 조정")

`h₁` `\u` `h₂`는 두 힙의 합집합을 나타내는 표기법입니다.

#part("Rocq 조정 1")

#part("Rocq 조정 2")

#part("Rocq 조정 3")

값과 항의 타입은 원소가 있는(inhabited) 타입입니다.

#part("Inhab_val")

평가 규칙의 진술을 간결하게 하기 위한 강제 변환.

#part("Rocq 조정 4")

=== 값과 치환
#id("값과 치환")

술어 #t[`trm_is_val`] `t`는 `t`가 값임을 단언합니다.

#part("trm_is_val")

표준적인 포획 회피 치환으로, `subst` `x` `v` `t`로 적습니다.

#part("subst")

=== 작은 걸음 의미론
#id("작은 걸음 의미론")

판단 #t[`step`] `s` `t` `s'` `t'`는 구성 `(s,t)`가 프로그램 구성 `(s',t')`로 한 번의 축약 단계를 진행할 수 있음을 단언합니다.

#part("step")

판단 #t[`steps`] `s` `t` `s'` `t'`는 #t[`step`]의 반사 추이 폐포에 해당합니다. 구체적으로 말해, 이 판단은 구성 `(s,t)`가 0번, 1번, 또는 여러 번의 단계를 거쳐 `(s',t')`로 축약될 수 있음을 단언합니다.

#part("steps")

술어 #t[`reducible`] `s` `t`는 구성 `(s,t)`가 한 단계 진행할 수 있음을 단언합니다.

#part("reducible")

술어 #t[`notstuck`] `s` `t`는 `t`가 값이거나 축약 가능함을 단언합니다.

#part("notstuck")

=== 기본 연산의 옴니 큰 걸음 의미론
#id("기본 연산의 옴니 큰 걸음 의미론")

단항 연산의 평가 규칙은 술어 #t[`evalunop`] `op` `v₁` `P`로 표현됩니다. 이 술어는 `op` `v₁`이 `P`를 만족하는 값 `v₂`로 평가됨을 단언합니다.

#part("evalunop")

이항 연산의 평가 규칙은 술어 #t[`redupop`] `op` `v₁` `v₂` `P`로 표현됩니다. 이 술어는 `op` `v₁` `v₂`가 `P`를 만족하는 값 `v₃`로 평가됨을 단언합니다.

#part("evalbinop")

=== 옴니 큰 걸음 의미론
#id("옴니 큰 걸음 의미론")

#part("옴니 큰 걸음 의미론 1")

술어 `purepost` `s` `P`는 술어 #t[`P:val→Prop`][를] 상태 `s`에서 성립하는 #t[`val→heap→Prop`] 타입의 사후 조건으로 바꿉니다.

#part("purepost")

옴니 큰 걸음 평가 판단으로, #t[`eval`] `s` `t` `Q`로 적습니다.

#part("eval")

사후 조건을 인스턴스화하기 위한, 값에 대한 특수화된 규칙

#part("eval_val_minimal")

강의 중에 #t[`eval_unop`][과] #t[`eval_binop`][를] 거치는 간접 단계를 피하기 위한, 몇몇 연산에 대한 특수화된 평가 규칙.

#part("eval_add")

구성 요소가 이미 값인지에 대해 경우 분석을 하지 않고도 적용에 대해 추론할 수 있게 해 주는 유도 규칙.

#part("eval_app_arg1'")

#t[`eval_like`] `t₁` `t₂`는 `t₂`가 `t₁`처럼 평가됨을 단언합니다. 특히 이 관계는 `t₂`가 작은 걸음으로 `t₁`까지 축약될 때마다 성립합니다.

#part("eval_like")

== 힙 술어
#id("힙 술어")

#part("힙 술어 1")

#part("힙 술어 2")

=== Hprop과 함축
#id("Hprop과 함축")

#part("Hprop과 함축 1")

힙 술어의 타입은 #t[`hprop`][이라고] 부릅니다.

#part("hprop")

#part("Hprop과 함축 2")

#part("Hprop과 함축 3")

힙 술어에 대한 함축으로, `H₁` `==>` `H₂`로 적습니다. 이 함축은 선형입니다.

#part("himpl")

사후 조건 사이의 함축으로, `Q₁` `===>` `Q₂`로 적습니다.

#part("qimpl")

=== 힙 술어의 정의
#id("힙 술어의 정의")

다음으로 핵심 힙 술어들을 관련 표기법과 함께 정의합니다.

- `\[]`는 빈 힙 술어를 나타냅니다
- `\[P]`는 순수 사실을 나타냅니다
- `\Top`은 참인 힙 술어를 나타냅니다(아핀)
- `p` `~~>` `v`는 단일 셀 힙(singleton heap)을 나타냅니다
- `H₁` `\*` `H₂`는 분리 논리곱을 나타냅니다
- `Q₁` `\*+` `H₂`는 사후 조건을 확장하는 분리 논리곱을 나타냅니다
- #t[`\∃` `x,` `H`][는] 존재 양화사를 나타냅니다
- #t[`\∀` `x,` `H`][는] 전칭 양화사를 나타냅니다
- #t[`H₁` `\−∗` `H₂`][는] 힙 술어 사이의 마법 지팡이(magic wand)를 나타냅니다
- #t[`Q₁` `\−−∗` `Q₂`][는] 사후 조건 사이의 마법 지팡이를 나타냅니다.

#part("hempty")

나머지 연산자들은 힙에 대한 함수로 직접 정의하지 않고, 앞에서 정의한 연산자들을 써서 정의합니다. 이렇게 하면 택틱 `xsimpl`을 더 잘 활용할 수 있어서 증명의 양이 줄어듭니다.

#part("hpure")

=== 분리 논리 연산자의 기본 성질
#id("분리 논리 연산자의 기본 성질")

==== 자동화를 위한 택틱
#id("자동화를 위한 택틱")

#part("자동화를 위한 택틱 1")

#part("자동화를 위한 택틱 2")

#part("자동화를 위한 택틱 3")

#part("자동화를 위한 택틱 4")

==== `himpl`과 `qimpl`의 성질
#id("himpl과 qimpl의 성질")

#part("himpl_refl")

==== `hempty`의 성질
#id("hempty의 성질")

#part("hempty_intro")

==== `hstar`의 성질
#id("hstar의 성질")

#part("hstar_intro")

==== `hpure`의 성질
#id("hpure의 성질")

#part("hpure_intro")

==== `hexists`의 성질
#id("hexists의 성질")

#part("hexists_intro")

==== `hforall`의 성질
#id("hforall의 성질")

#part("hforall_intro")

==== `hwand`의 성질
#id("hwand의 성질")

#part("hwand_equiv")

==== qwand의 성질
#id("qwand의 성질")

#part("qwand_equiv")

==== `htop`의 성질
#id("htop의 성질")

#part("htop_intro")

==== `hsingle`의 성질
#id("hsingle의 성질")

#part("hsingle_intro")

==== `haffine`과 `hgc`의 정의와 성질
#id("haffine과 hgc의 정의와 성질")

#part("haffine")

#part("haffine과 hgc의 정의와 성질 1")

#part("haffine과 hgc의 정의와 성질 2")

#part("haffine과 hgc의 정의와 성질 3")

#part("haffine과 hgc의 정의와 성질 4")

이제부터 모든 연산자는 불투명한 정의를 가집니다.

#part("haffine과 hgc의 정의와 성질 5")

이 시점에서 택틱 `xsimpl`이 정의되었습니다. 남은 일은 이 택틱이 단순화를 수행할 때 술어 `p` `~~>` `v`를 특별하게 인식하도록 맞춤 설정하는 것입니다.

#part("haffine과 hgc의 정의와 성질 6")

#part("xsimpl_hook_hsingle")

택틱 `xsimpl_hook`은 `p` `~~>` `v` 꼴의 힙 술어의 상쇄를 처리합니다. 이 택틱은 등식 `v` `=` `w`를 단언함으로써 이런 술어들을 `p` `~~>` `w` 꼴의 힙 술어와 강제로 상쇄합니다. 참고: 이 택틱은 나중에 레코드도 처리하도록 개선됩니다.

#part("xsimpl_hook")

마지막 꼼수로, `math` 택틱을 개선하여 #t[`val_int`] `?n` `=` #t[`val_int`] `?m` 꼴의 목표와 가설에서 #t[`val_int`] 강제 변환을 처리할 수 있게 하고, 정수에 대한 귀납법에 쓰이는 정렬된(well-founded) 관계 #t[`dowto`][와] `upto`도 처리할 수 있게 합니다.

#part("math_0")

=== `haffine`의 성질
#id("haffine의 성질")

보조정리 #t[`haffine_any`][는] 모든 `H`에 대해 `haffine` `H`가 성립함을 단언합니다. 그렇지만 #part("링크 slf-Affine")[Affine] 장에서 `xaffine` 택틱이 어떻게 동작하는지 보여 주기 위해, 특정 힙 술어들에 대한 #t[`haffine_any`]의 따름정리들을 진술해 봅시다.

#part("haffine_hempty")

이 보조정리들을 사용하면 `xaffine` 택틱을 설정할 수 있습니다.

#part("xaffine_core")

== 추론 규칙
#id("추론 규칙")

#part("추론 규칙 1")

=== 분리 논리 삼중쌍의 정의
#id("분리 논리 삼중쌍의 정의")

분리 논리 삼중쌍 #t[`triple`] `t` `H` `Q`는 옴니 큰 걸음 의미론의 술어 #t[`eval`] `s` `t` `Q`를 써서 정의됩니다.

#part("triple")

#part("분리 논리 삼중쌍의 정의 1")

#part("분리 논리 삼중쌍의 정의 2")

=== 작은 걸음 의미론에 대한 삼중쌍의 건전성
#id("작은 걸음 의미론에 대한 삼중쌍의 건전성")

옴니 큰 걸음 의미론을 개발의 출발점으로 본다면, #t[`triple`]의 정의는 #t[`eval`] `s` `t` `Q`를 결론으로 내리므로 그 의미론에 대해 당연히 건전합니다. 그러나 작은 걸음 의미론을 출발점으로 본다면, 건전성을 확립하기 위해서는 #t[`triple`] `t` `H` `Q`가 다음을 보장함을 증명해야 합니다. 즉, `H`를 만족하는 힙에서 `t`를 평가하는 가능한 모든 실행이 (1) 종료하고, (2) 언제나 값에 도달하며, (3) 그 값과 얻어진 최종 상태가 사후 조건 `Q`를 만족해야 합니다.

판단 #t[`terminates`] `s` `t`는 귀납적으로 정의됩니다. `(s,t)`에서 시작하는 실행은, 가능한 모든 단계가 종료하는 구성으로 이어진다면 종료합니다. 값에 도달한 구성은 더 이상 단계를 진행할 수 없으므로 종료하는 것으로 간주된다는 점에 유의하세요.

#part("terminates")

판단 #t[`safe`] `s` `t`는 어떤 실행도 막힌 항에 도달하지 않음을 단언합니다. 다시 말해, `(s,t)`에서 도달할 수 있는 모든 구성 `(s',t')`에 대해, 구성 `(s',t')`는 값이거나 축약 가능합니다.

#part("safe")

판단 #t[`correct`] `s` `t` `Q`는 `(s,t)`의 실행이 최종 구성에 도달한다면 그 최종 구성이 `Q`를 만족함을 단언합니다.

#part("correct")

목표는 #t[`triple`] `t` `H` `Q`로부터, `H`를 만족하는 모든 `s`에 대해 #t[`terminates`] `s` `t`와 #t[`safe`] `s` `t`와 #t[`correct`] `s` `t` `Q`가 성립한다는 것이 따라 나옴을 보이는 것입니다.

판단 #t[`seval`] `s` `t` `Q`는 `(s,t)`의 모든 실행이 종료하고 `Q`를 만족하는 구성에 도달함을 단언합니다. "기저" 경우에는, 종료 구성 `(s,v)`가 `Q`를 만족하면 #t[`seval`] `s` `v` `Q`가 성립합니다. "단계" 경우에는, (1) 구성 `(s,t)`가 축약 가능하고, (2) `(s,t)`가 `(s',t')`로 진행할 수 있는 모든 단계에 대해 술어 #t[`seval`] `s'` `t'` `Q`가 성립하면 #t[`seval`] `s` `t` `Q`가 성립합니다.

#part("seval")

판단 #t[`seval`] `s` `t` `Q`는 목표로 하는 세 가지 건전성 성질을 만족합니다.

#part("seval_terminates")

`false_step`은 #t[`step`] `s` `v` `s'` `t'` 꼴이나, 이항 연산자 `op`에 대해 #t[`step`] `s` `(op` `v)` `s'` `t'` 꼴의 가정이 있는 목표를 없애 주는 편리한 택틱입니다.

#part("false_step")

#t[`eval`] `s` `t` `Q`로부터 #t[`seval`] `s` `t` `Q`가 따라 나온다는 증명은 여러 보조 보조정리들로 시작합니다.

#part("seval_fun")

작은 걸음 의미론에 대한 최종 건전성 정리.

#part("triple_sound")

=== #t[`eval`] 술어의 구조적 성질
#id("eval 술어의 구조적 성질")

#part("eval 술어의 구조적 성질 1")

공변성

#part("eval_conseq")

프레임 성질

#part("eval_frame")

=== 구조 규칙
#id("구조 규칙")

귀결 규칙과 프레임 규칙.

#part("triple_conseq")

추출 규칙

#part("triple_hpure")

강의에서 유용한 `triple_hpure`의 따름정리

#part("triple_hpure'")

힙 이름 붙이기 규칙

#part("triple_named_heap")

결합 규칙과 분기 규칙.

#part("triple_conseq_frame")

=== 항에 대한 규칙
#id("항에 대한 규칙")

#part("triple_eval_like")

=== 힙을 조작하는 기본 연산에 대한 규칙
#id("힙을 조작하는 기본 연산에 대한 규칙")

#part("triple_ref")

=== 그 밖의 기본 연산에 대한 규칙
#id("그 밖의 기본 연산에 대한 규칙")

#part("triple_unop'")

==== `wp`에 대한 구조 규칙
#id("wp에 대한 구조 규칙")

`wp`의 정의

#part("wp")

`wp`와 #t[`triple`]의 동치

#part("wp_equiv")

`wp`에 대한 귀결 규칙.

#part("wp_conseq")

`wp`에 대한 프레임 규칙.

#part("wp_frame")

분기 프레임 규칙(ramified frame rule)을 비롯한 따름정리들.

#part("wp_ramified")

==== 항에 대한 최약 사전 조건 스타일의 추론 규칙
#id("항에 대한 최약 사전 조건 스타일의 추론 규칙")

#part("wp_eval_like")

== WP 생성기
#id("WP 생성기")

이 절에서는 "최약 사전 조건 스타일의 특성식 생성기"를 정의합니다. 이 기술은 (원래 CFML 1.0에서 개발된) "특성식" 기법을 최약 사전 조건을 만들어 내도록 응용한 것입니다. (wp 스타일에서는 특성식 자체도, 그것을 다루는 일도, 그 정확성 증명도 더 간단합니다.)

이 절의 목표는 `wpgen` `t` `Q`가 `wp` `t` `Q`를 함축하도록, `t`의 구조에 대해 재귀적으로 함수 `wpgen` `t`를 정의하는 것입니다. 의미론적으로 정의되는 `wp` `t` `Q`와 달리, `wpgen` `t` `Q`는 `t`의 구문을 따라 정의됩니다.

기술적으로는, 바인딩의 리스트 `E`에 대해 `wpgen` `E` `t`를 정의하여 `wp` `(isubst` `E` `t)`를 함축하는 식을 계산합니다. 여기서 `isubst` `E` `t`는 `E`의 바인딩들을 `t` 안에 반복해서 치환한 것을 나타냅니다.

=== 바인딩의 리스트로서의 문맥 정의
#id("바인딩의 리스트로서의 문맥 정의")

구조적으로 재귀적이면서 비교적 효율적인 특성식 생성기를 정의하려면 문맥을 도입해야 합니다. 문맥은 본질적으로 치환을 지연시켜 적용하는 역할을 합니다.

#part("바인딩의 리스트로서의 문맥 정의 1")

문맥은 변수에서 값으로 가는 연관 리스트입니다.

#part("ctx")

`lookup` `x` `E`는 `x`가 값 `v`에 바인딩되어 있으면 `Some` `v`를, 그렇지 않으면 `None`을 반환합니다.

#part("lookup")

`rem` `x` `E`는 `E`에서 `x`에 대한 바인딩들을 제거한 것을 나타냅니다.

#part("rem")

#t[`ctx_disjoint`] `E₁` `E₂`는 두 문맥의 정의역이 서로소임을 단언합니다.

#part("ctx_disjoint")

#t[`ctx_equiv`] `E₁` `E₂`는 두 문맥이 같은 키를 같은 값에 바인딩함을 단언합니다.

#part("ctx_equiv")

다음은 문맥 연산의 기본 성질들입니다.

#part("lookup_app")

=== 다중 치환
#id("다중 치환")

==== 다중 치환의 정의
#id("다중 치환의 정의")

특성식 생성기의 명세는 바인딩의 리스트를 항 안에 치환하는 다중 치환 함수를 써서 표현됩니다.

#part("isubst")

==== 다중 치환의 성질
#id("다중 치환의 성질")

이 절 전체의 목표는 오로지 다음을 단언하는 `isubst_nil`과 `isubst_rem`를 확립하는 것입니다.

#part("다중 치환의 성질 1")

`isubst_nil`은 빈 치환이 항등 치환임을 말해 줍니다.

#part("isubst_nil")

`subst_eq_isubst_one`은 `subst`와 `isubst`를 연결합니다.

#part("subst_eq_isubst_one")

다음 보조정리는 동치인 문맥이 `isubst`에 대해 같은 결과를 낸다는 것을 보여 줍니다.

#part("isubst_ctx_equiv")

`isubst_app`은 `isubst`가 이어 붙이기에 대해 분배됨을 단언합니다.

#part("isubst_app")

`isubst_cons`는 그 따름정리입니다

#part("isubst_cons")

다음 보조정리는 문맥들의 정의역이 서로소이면 치환에서 이어 붙이는 순서가 상관없음을 단언합니다.

#part("isubst_app_swap")

이제 목표로 했던 `isubst`의 두 번째 성질을 유도할 준비가 되었습니다.

#part("isubst_rem")

다음으로 #t[`trm_fix`]에 유용한 변형을 증명합니다.

#part("isubst_rem_2")

=== `wpgen`의 정의
#id("wpgen의 정의")

다음은 `wpgen` `E` `t`의 정의입니다. 이 정의는 구조 규칙을 처리하기 위한 `mkstruct`라는 술어와, 항 규칙마다 하나씩 있는 보조 정의에 의존합니다.

==== `mkstruct`의 정의
#id("mkstruct의 정의")

#t[`formula`][가] `wp` `t`와 `wpgen` `t`의 타입을 나타낸다고 합시다.

#part("formula")

`mkstruct` `F`는 식 `F`를 분리 논리의 구조 규칙을 만족하는 식으로 변환합니다. 이 술어 변환기 덕분에 특성식 안에 프레임 규칙(및 다른 구조 규칙)에 대한 지원을 통합할 수 있습니다.

#part("mkstruct")

==== `wpgen`을 위한 보조 정의
#id("wpgen을 위한 보조 정의")

`wpgen`을 위한 보조 정의를 항 구성자마다 하나씩 진술합니다. 간단하게 하기 위해 여기서는 항 `t`가 A-정규형이라고 가정합니다. 그렇지 않으면 생성된 식은 불완전해서, 항 `t`에 대한 삼중쌍을 증명하는 데 쓸모가 없습니다. 참고로 CFML2의 실제 생성기는 A-정규형이 아닌 항도 지원합니다.

#part("wpgen_fail")

==== `wpgen`의 재귀적 정의
#id("wpgen의 재귀적 정의")

`wpgen` `E` `t`는 `t`에 대해 구조적으로 재귀적입니다. 이 함수는 값 안으로는 재귀하지 않는다는 점에 유의하세요. 또한 let 바인딩과 함수 경우에서 바인딩을 지나갈 때 문맥 `E`가 확장된다는 점에도 유의하세요.

#part("wpgen")

==== `wpgen`의 건전성
#id("wpgen의 건전성")

#t[`formula_sound`] `t` `F`는 모든 `Q`에 대해 분리 논리 판단 #t[`triple`] `(F` `Q)` `t` `Q`가 타당함을 단언합니다. 다시 말해, `F`가 `wp` `t`보다 강한 식이라는 것을 말합니다.

우리가 궁극적으로 관심을 두는 건전성 정리는 모든 `E`와 `t`에 대해 #t[`formula_sound`] `(isubst` `E` `t)` `(wpgen` `E` `t)`가 성립함을 단언합니다.

#part("formula_sound")

`mkstruct`에 대한 건전성 보조정리 하나.

#part("mkstruct_wp")

항 구성자마다 하나씩 있는 건전성 보조정리.

#part("wpgen_fail_sound")

건전성 정리에 대한 주된 귀납적 증명.

#part("wpgen_sound")

닫힌 항에 대한 최종 정리.

#part("triple_of_wpgen")

== 실용적인 증명
#id("실용적인 증명")

이 마지막 절에서는 간결한 증명 스크립트로 실제 검증을 수행하는 데 필요한 보조정리와 택틱을 갖추는 기법을 보여 줍니다.

=== `wpgen` 식을 다루는 택틱을 위한 보조정리
#id("wpgen 식을 다루는 택틱을 위한 보조정리")

#part("xstruct_lemma")

=== `wpgen` 식을 다루는 택틱
#id("wpgen 식을 다루는 택틱")

이 택틱들은 #part("링크 slf-WPgen")[WPgen] 장에서 소개합니다.

#part("wpgen 식을 다루는 택틱 1")

#part("wpgen 식을 다루는 택틱 2")

`xstruct`는 맨 앞의 `mkstruct`를 제거합니다.

#part("wpgen 식을 다루는 택틱 3")

`xstruct_if_needed`는 맨 앞에 `mkstruct`가 있으면 그것을 제거합니다.

#part("wpgen 식을 다루는 택틱 4")

`xapp_try_clear_unit_result`는 쓰이지 않는 변수를 정리하는 후처리를 구현합니다.

#part("wpgen 식을 다루는 택틱 5")

`xapp_simpl`은 택틱 `xapp`의 마지막 단계를 수행합니다. 이 택틱은 마법 지팡이를 상쇄하려 하지 않는 `xsimpl`의 제한된 버전인 #t[`xsimpl_no_cancel_wand` `tt`][를] 활용합니다.

#part("xapp_simpl_lemma")

#part("wpgen 식을 다루는 택틱 6")

#part("wpgen 식을 다루는 택틱 7")

#part("wpgen 식을 다루는 택틱 8")

#part("wpgen 식을 다루는 택틱 9")

`xapp_nosubst_for_records`는 레코드에 대한 `xapp`을 구현하기 위한 자리표시자입니다. 구현은 뒤에서 합니다.

#part("xapp_nosubst_for_records")

`xapp`은 목표가 `H` `==>` `wp` `t` `Q`가 아니라 #t[`triple`] `t` `H` `Q`이면 먼저 `xtriple`을 호출합니다.

#part("wpgen 식을 다루는 택틱 10")

`xapp_try_subst`는 목표가 다음 꼴인지 검사합니다.

- `∀` #t[`(r:val),`] `(r` `=` `...)` `→` `...` 꼴이거나
- `∀` #t[`(r:val),`] `∀` `x,` `(r` `=` `...)` `→` `...` 꼴이면

`r`을 치환하여 없앱니다.

#part("wpgen 식을 다루는 택틱 11")

#part("wpgen 식을 다루는 택틱 12")

`xfun`은 지역 함수를 처리하며, 인자가 하나인 함수만 다룹니다.

#part("wpgen 식을 다루는 택틱 13")

`xvars`는 #t[`Vars.x`] 꼴인 "정의로서의 프로그램 변수"를 펼쳐서 그 밑에 있는 문자열을 드러내고 싶을 때 호출할 수 있습니다.

#part("wpgen 식을 다루는 택틱 14")

`xwp_simpl`은 함수 `wp`가 제대로 계산되도록 하는 데 쓰이는 #t[`simpl`]의 특수화된 버전입니다.

#part("xwp_simpl")

`xwp`는 목표에 나타나는 항에 대해 `wpgen`을 평가합니다. 이 `xwp` 구현은 인자 수가 1인 함수만을 위한 것이며, 뒤에서 임의의 인자 수에 대해 개선됩니다.

#part("wpgen 식을 다루는 택틱 15")

=== `xapp`을 위한 추가 도구
#id("xapp을 위한 추가 도구")

#part("xapp을 위한 추가 도구 1")

#part("xapp을 위한 추가 도구 2")

`xapp_debug`는 `xapp` 호출을 디버깅하는 데 도움을 주는 택틱입니다.

#part("xapp을 위한 추가 도구 3")

=== 삼중쌍과 `wpgen`을 위한 표기법
#id("삼중쌍과 wpgen을 위한 표기법")

#part("삼중쌍과 wpgen을 위한 표기법 1")

`wpgen`에서 생겨나는 증명 의무를 출력하기 위한 표기법.

#part("삼중쌍과 wpgen을 위한 표기법 2")

특성식을 표시하기 위한 사용자 정의 문법.

#part("삼중쌍과 wpgen을 위한 표기법 3")

=== 구체적인 항을 위한 표기법
#id("구체적인 항을 위한 표기법")

#part("구체적인 항을 위한 표기법 1")

#part("구체적인 항을 위한 표기법 2")

항

#part("구체적인 항을 위한 표기법 3")

기본 연산을 위한 표기법.

#part("test_app1")

#part("구체적인 항을 위한 표기법 4")

#part("구체적인 항을 위한 표기법 5")

== 추가 분리 논리 연산자
#id("추가 분리 논리 연산자")

=== 논리합: `hor`의 정의와 성질
#id("논리합: hor의 정의와 성질")

#part("hor")

=== 논리곱: `hand`의 정의와 성질
#id("논리곱: hand의 정의와 성질")

#part("hand")

== N항 함수로의 일반화
#id("N항 함수로의 일반화")

=== N항 함수와 적용을 위한 스마트 생성자
#id("N항 함수와 적용을 위한 스마트 생성자")

#part("vars")

#t[`trm_apps`] `f` `ts`는 함수 `f`를 항의 리스트 `ts`에 적용한 것을 만듭니다.

#part("trm_apps")

#t[`trm_funs`] `xs` `t`는 이름이 `xs`인 인자들을 받고 본문이 `t`인 함수를 나타내는 항을 만듭니다.

#part("trm_funs")

#t[`val_funs`] `xs` `t`는 #t[`trm_funs`] `xs` `t`와 비슷하지만 값을 만들어 냅니다.

#part("val_funs")

#t[`trm_fixs`] `f` `xs` `t`는 이름이 `xs`인 인자들을 받고 본문이 `t`인, `f`라는 이름의 재귀 함수를 나타내는 항을 만듭니다.

#part("trm_fixs")

#t[`val_fixs`] `xs` `t`는 #t[`trm_fixs`] `xs` `t`와 비슷하지만 값을 만들어 냅니다.

#part("val_fixs")

#t[`var_funs`] `xs` `n`은 `xs`가 서로 다른 변수 이름 `n`개로 이루어진 비어 있지 않은 리스트임을 단언합니다.

#part("var_funs")

#t[`trms_vals`] `vs`는 값의 리스트 `vs`를, 각 값을 #t[`trm_val`][로] 변환한 항들로 이루어진 리스트로 바꿉니다.

#part("trms_vals_nil")

=== N항 구성 요소에 대한 평가 규칙
#id("N항 구성 요소에 대한 평가 규칙")

`subst_trm_funs`는 `subst`를 #t[`trm_funs`]에 대해 분배합니다.

#part("subst_trm_funs")

#t[`trm_funs`][를] #t[`val_funs`][로] 축약하기 위한 평가 규칙

#part("eval_like_trm_funs")

보조 보조정리: 인자에 적용된 #t[`val_funs`]의 첫 번째 인자를 축약하기 위한 평가 규칙.

#part("eval_like_app_val_funs_cons")

보조 보조정리: 마지막 인자에 적용된 #t[`val_funs`][를] 축약하기 위한 평가 규칙.

#part("eval_like_app_val_funs_one")

변수가 `n`개인 #t[`val_funs`][를] 값 `n`개로 이루어진 리스트에 적용하는 것에 대한 평가 규칙.

#part("eval_like_trm_apps_funs")

#t[`val_fix`] `f` #t[`(trm_funs`] `xs` `t₁)` 꼴의 재귀적 n항 함수를 알맞은 길이의 값 리스트에 적용하는 것에 대한 평가 규칙.

#part("eval_like_trm_apps_fixs")

=== N항 함수와 적용을 위한 도구
#id("N항 함수와 적용을 위한 도구")

#t[`var_funs_exec`] `xs` `n`은 #t[`var_funs`] `xs` `n`의 계산 가능한 버전입니다.

#part("var_funs_exec")

#t[`trms_to_vals`][는] #t[`trms_vals`]의 역으로, #t[`trms_to_vals`] `ts` `=` `Some` `vs`이면 `ts` `=` #t[`trms_vals`] `vs`가 보장된다는 의미입니다.

#part("trms_to_vals")

#part("N항 함수와 적용을 위한 도구 1")

#part("trm_apps_of_trm")

`prove_eq_trm_apps`는 `t` `=` #t[`trm_apps`] `?f` `?vs` 꼴의 목표에 적용되며, 가능하다는 가정 아래 `f`와 `vs`를 인스턴스화하여 그 목표를 풉니다.

#part("prove_eq_trm_apps")

#part("N항 함수와 적용을 위한 도구 2")

#part("trm_funs_of_trm")

#part("N항 함수와 적용을 위한 도구 3")

#part("val_funs_of_trm")

`prove_eq_val_funs`는 `v` `=` #t[`val_funs`] `?xs` `?t₁` 꼴의 목표에 적용되며, 가능하다면 `xs`와 `t₁`을 인스턴스화하여 그 목표를 풉니다

#part("prove_eq_val_funs")

#part("N항 함수와 적용을 위한 도구 4")

#part("val_fixs_of_trm")

`prove_eq_val_fix_trm_funs`는 `v` `=` #t[`val_fix`] `?f` #t[`(trm_funs`] `?xs` `?t₁)` 꼴의 목표에 적용되며, 가능하다면 그 목표를 풉니다.

#part("prove_eq_val_fix_trm_funs")

=== 택틱 `xwp`의 구현
#id("택틱 xwp의 구현")

#part("xwp_lemma_funs")

=== 배열 연산의 명세
#id("배열 연산의 명세")

#part("링크 slf-Arrays")[Array] 장을 보세요.

=== 레코드 연산의 명세
#id("레코드 연산의 명세")

Struct 장에서 이 명세들을 어떻게 실현할 수 있는지 보여 줍니다.

#part("레코드 연산의 명세 1")

==== 레코드의 표현
#id("레코드의 표현")

필드 이름은 자연수로 구현됩니다

#part("field")

레코드 필드는 필드와 그 필드에 저장된 값의 쌍으로 기술됩니다.

#part("hrecord_field")

레코드는 필드들의 리스트로 이루어집니다.

#part("hrecord_fields")

레코드 필드 구문. 예를 들어 #raw("`{") `head` `:=` `x;` `tail` `:=` `q` `}`.

#part("레코드의 표현 1")

`p` `~~~>` `kvs`로 적는 `hrecord` `kvs` `p`는 위치 `p`에 있는 레코드를 기술하며, 그 필드들은 리스트 `kvs`로 기술됩니다.

#part("hrecord")

힙 술어 `hrecord` `kvs` `p`는 특히 위치 `p`가 널이 아니라는 불변식을 담고 있습니다.

#part("hrecord_not_null")

==== 레코드 필드 읽기 연산
#id("레코드 필드 읽기 연산")

#part("레코드 필드 읽기 연산 1")

#part("val_get_field")

#t[`val_get_field`]의 명세 생성기.

#part("hfields_lookup")

`hrecord`를 써서 표현한 #t[`val_get_field`]의 명세.

#part("triple_get_field_hrecord")

==== 레코드 필드 쓰기 연산
#id("레코드 필드 쓰기 연산")

#part("레코드 필드 쓰기 연산 1")

#part("val_set_field")

#t[`val_set_field`][를] 위한 명세 생성기.

#part("hfields_update")

`hrecord`를 써서 표현한 #t[`val_set_field`]의 명세.

#part("triple_set_field_hrecord")

==== 레코드 할당
#id("레코드 할당")

#t[`val_alloc_hrecord`] `ks`는 필드가 `ks`인 레코드를 할당하며, 그 내용은 초기화되지 않은 상태로 저장됩니다.

#part("val_alloc_hrecord")

할당과 초기화를 결합한 정의를 인자 수에 대해 일반적으로 만드는 것은 이 강의의 범위를 벗어납니다. 여기서는 인자 수가 2와 3인 생성자만 포함합니다.

#part("레코드 할당 1")

#part("val_new_hrecord_2")

#part("레코드 할당 2")

#part("val_new_hrecord_3")

==== 레코드 해제
#id("레코드 해제")

`delete` `p`로 적는 #t[`val_dealloc_hrecord`] `p`는 위치 `p`에 있는 레코드를 해제합니다.

#part("val_dealloc_hrecord")

==== 레코드 접근 연산을 지원하도록 `xapp` 확장하기
#id("레코드 접근 연산을 지원하도록 xapp 확장하기")

택틱 `xapp`이 보조정리 `triple_get_field_hrecord`와 `triple_set_field_hrecord`를 자동으로 호출하도록 개선합니다.

#part("xapp_get_field_lemma")

==== 레코드 등식을 단순화하도록 `xsimpl` 확장하기
#id("레코드 등식을 단순화하도록 xsimpl 확장하기")

`fequals_fields`는 #t[`hrecord_fields`] 타입의 값, 즉 필드 이름과 값의 쌍으로 이루어진 리스트 사이의 등식을 단순화합니다.

#part("fequals_fields")

이 시점에서 택틱 `xsimpl`을 개선하여 `p` `~~~>` `kvs` 꼴의 술어에 대한 단순화를 고려하도록 합니다. 아이디어는 함축의 오른쪽에서 이에 대응하는 `p` `~~~>` `kvs'` 꼴의 술어를 찾은 다음, 리스트 등식 `kvs` `=` `kvs'`를 단순화하는 것입니다.

#part("xsimpl_hook_hrecord")

== 데모 프로그램
#id("데모 프로그램")

#part("데모 프로그램 1")

=== `incr`의 정의와 검증
#id("incr의 정의와 검증")

다음은 A-정규형으로 작성한 증가 함수의 구현입니다.

```ocaml
let incr p =
    let n = !p in
    let m = n + 1 in
    p := m
```

#part("incr의 정의와 검증 1")

#part("incr")

다음은 증가 연산을 명세하는 분리 논리 삼중쌍이고, 그 뒤에 증명이 이어집니다. 증명 스크립트에는 호출되는 함수들의 명세 보조정리에 대한 명시적인 참조(예를 들어 `get` 연산에 대한 `triple_get`)가 들어 있다는 점에 유의하세요. 실제 CFML2 환경에서는 이런 이름들을 자동으로 추론할 수 있습니다.

#part("triple_incr")

이후의 예제에서 자동으로 호출될 수 있도록 이 명세를 등록합니다.

#part("incr의 정의와 검증 2")

#part("incr의 정의와 검증 3")

#part("incr'")

=== 감소 함수
#id("감소 함수")

#part("decr")

=== `mysucc`의 정의와 검증
#id("mysucc의 정의와 검증")

`incr` 호출이 들어 있는 또 다른 예제.

#part("mysucc")

=== `myrec`의 정의와 검증
#id("myrec의 정의와 검증")

인자가 3개인 함수와 레코드 연산이 들어 있는 또 다른 예제.

```ocaml
let myrec r n₁ n₂ =
   r.myfield := r.myfield + n₁ + n₂
```

#part("myfield")

=== `myfun`의 정의와 검증
#id("myfun의 정의와 검증")

지역 함수 정의가 들어 있는 또 다른 예제.

#part("myfun")

=== 인자가 여러 개인 함수의 데모
#id("인자가 여러 개인 함수의 데모")

#part("project_32")
]

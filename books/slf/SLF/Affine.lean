import VersoManual
import SFVerso
import SLF.Affine.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Affine: 아핀 분리 논리" =>
%%%
tag := "Affine"
file := "Affine"
number := false
%%%

```coq (links := 1)
Set Implicit Arguments.
From SLF Require Rules.
From SLF Require Export LibSepReference.

Implicit Types f : var.
Implicit Types b : bool.
Implicit Types v : val.
Implicit Types h : heap.
Implicit Types P : Prop.
Implicit Types H : hprop.
Implicit Types Q : val→hprop.
```

# 첫 번째 훑어보기
%%%
tag := "Affine-lab387"
file := "First-Pass"
number := false
%%%

지금까지 구축한 분리 논리 프레임워크는 명시적 해제가 있는 언어에는 잘 맞지만, 가비지 컬렉터를 갖춘 언어에는 그대로 쓸 수 없습니다. {ref "Basic"}[Basic] 장에서 지적했듯이, 우리의 기본 분리 논리에는 사전 조건이나 사후 조건에서 힙 술어를 폐기할 수 있게 해 주는 규칙이 없습니다. 이론적인 관점에서는 사후 조건에서 술어를 폐기할 수 있는 것으로 충분합니다. 하지만 실용적인 관점에서는, 사전 조건에 나타나는 술어가 더 이상 쓸모없어지는 즉시 그것을 폐기하여 증명 의무를 깔끔하게 정리하고 싶을 수도 있습니다.

이 장에서는 분리 논리 프레임워크를 일반화하여, 사전 조건이나 사후 조건에서 힙 술어를 폐기할 때 쓸 수 있는 "폐기 규칙"을 지원하는 방법을 설명합니다.

폐기 규칙으로 확장한 프레임워크는 힙 술어를 자유롭게 폐기할 수 있는 "아핀(affine)" 논리에 해당하며, 힙 술어를 버릴 수 없는 "선형(linear)" 논리와 대비됩니다. 앞으로 논하겠지만, 프로그램 논리가 "아핀" 술어와 "선형" 술어를 모두 수용할 수 있다면 흥미로울 것입니다. 어떤 힙 술어를 자유롭게 폐기할 수 있는지를 세밀하게 조정하는 방법도 설명하겠습니다.

예를 들어, 가비지 컬렉터를 갖춘 프로그래밍 언어에서도 열린 파일 핸들은 모두 결국 닫히고, 획득한 락은 모두 결국 해제된다는 것을 보장할 수 있으면 유용할 것입니다. 파일 핸들과 락은 분리 논리로 기술할 수 있으면서도 자유롭게 폐기해서는 안 되는 자원의 예입니다.

가비지 컬렉션되는 데이터에 대해서는, 프로그래머에게 아무 일도 하지 않는 연산으로 정의된 "free" 연산을 코드에 넣도록 요구하여 메모리 셀을 폐기할 수 있고 또 폐기해야 하는 지점을 명시적으로 드러내는 방법도 생각해 볼 수 있습니다. 하지만 이 방법은 재귀적 자료 구조를 해제할 때 번거롭습니다. 예를 들어 가변 리스트를 해제하려면 프로그래머가 리스트를 순회하며 셀을 하나씩 해제해야 합니다. 반면 프로그램 논리에 "폐기 규칙"이 있으면, 사용자는 어떤 형태의 순회도 거치지 않고 리스트 전체에 대한 표현 술어를 한 번에 폐기할 수 있습니다.

이 장의 구성은 다음과 같습니다.

* 먼저, 가비지 컬렉션되는 언어에서 폐기 규칙이 없는 논리의 한계를 보여 주는 예제를 다시 살펴봅니다.

* 다음으로, "폐기 규칙"의 여러 버전을 소개합니다.

* 마지막으로, 특정 부류의 힙 술어에 대해 폐기 규칙이 만족되도록 분리 논리 삼중쌍의 정의를 다듬는 방법을 보입니다.

## 폐기 규칙의 필요성
%%%
tag := "Affine-lab388"
number := false
%%%

```coq (links := 2)
Module MotivatingExample.
Export DemoPrograms.
```

{ref "Basic"}[Basic] 장에 나온 함수 `succ_using_incr_attempt`의 예를 떠올려 봅시다. 이 함수는 내용이 `n`인 참조를 할당하고, 그 참조를 증가시킨 다음, 마지막으로 그 내용, 즉 `n+1`을 반환합니다. 이 예제를 다시 살펴보되, 이번에는 남은 참조 셀의 존재를 드러내지 않는 사후 조건을 세우는 것을 목표로 해 봅시다.

```coq (links := 3)
Definition succ_using_incr :=
  <{ fun 'n ⇒
       let 'p = ref 'n in
       incr 'p;
       ! 'p }>.
```

지금까지 개발한 프레임워크에서는 함수가 할당한 참조 셀을 기술하는 힙 술어를 폐기할 수 없습니다. 코드에 해제 연산이 없기 때문입니다. 따라서 사후 조건에 남은 참조를 기술하는 힙 술어, 예를 들어 `\∃` `p,` `p` `~~>` `(n+1)`이나 `\∃` `p` `m,` `p` `~~>` `m`을 어쩔 수 없이 포함해야 합니다.

```coq (links := 4)
Lemma triple_succ_using_incr : ∀ (n:int),
  triple (succ_using_incr n)
    \[]
    (fun r ⇒ \[r = n+1] \* \∃ p, (p ~~> (n+1))).
Proof using.
  xwp. xapp. intros p. xapp. xapp. xsimpl. auto.
Qed.
```

남은 참조를 언급하지 않는 명세를 증명하려고 하면, `p` `~~>` `(n+1)` `==>` `\[]` 형태의 증명 의무에서 막히고 맙니다.

```coq (links := 5)
Lemma triple_succ_using_incr' : ∀ (n:int),
  triple (succ_using_incr n)
    \[]
    (fun r ⇒ \[r = n+1]).
Proof using.
  xwp. xapp. intros p. xapp. xapp. xsimpl. { auto. } (* 여기서 막힘 *)
Abort.
```

이제부터 분리 논리를 "폐기 규칙"으로 확장하여, `succ_using_incr`에 대한 위의 명세를 증명할 수 있게 합니다.

```coq (links := 6)
End MotivatingExample.
```

## 폐기 규칙의 진술
%%%
tag := "Affine-lab389"
number := false
%%%

"폐기 규칙"을 진술하는 방법은 여러 가지입니다. 두 가지 변형부터 시작해 봅시다. 하나는 사후 조건에서 힙 술어 `H'`을 폐기하는 규칙이고, 다른 하나는 사전 조건에서 힙 술어 `H'`을 폐기하는 규칙입니다.

첫 번째 규칙인 `triple_hany_post`는 임의의 힙 술어 `H'`을 사후 조건에서 떨어뜨려, 사후 조건을 `Q` `\*+` `H'`에서 `Q`로 단순화할 수 있다고 말합니다.

```coq (links := 7)
Parameter triple_hany_post : ∀ t H H' Q,
  triple t H (Q \*+ H') →
  triple t H Q.
```

`triple_hany_post` 규칙을 사용하면, 남은 사후 조건을 언급하는 명세로부터 동기 예제에 대해 원하는 명세를 유도할 수 있음을 보여 봅시다.

```coq (links := 8)
Module MotivatingExampleSolved.
Export MotivatingExample.

Lemma triple_succ_using_incr' : ∀ (n:int),
  triple (succ_using_incr n)
    \[]
    (fun r ⇒ \[r = n+1]).
Proof using.
  intros. applys triple_hany_post. applys triple_succ_using_incr.
Qed.

End MotivatingExampleSolved.
```

이와 대칭인 규칙 `triple_hany_pre`는 임의의 힙 술어 `H'`을 사전 조건에서 떨어뜨려, 사전 조건을 `H` `\*` `H'`에서 `H`로 단순화할 수 있다고 말합니다.

```coq (links := 9)
Parameter triple_hany_pre : ∀ t H H' Q,
  triple t H Q →
  triple t (H \* H') Q.
```

두 규칙의 차이를 살펴봅시다. `triple_hany_post`에서는 폐기되는 술어 `H'`이 전제에 나타나는데, 이는 항 `t`를 평가한 뒤에 그 술어를 폐기한다는 사실을 반영합니다.

반대로 `triple_hany_pre`에서는 폐기되는 술어 `H'`이 결론에 나타나는데, 이는 `t`를 평가하기 전에 그 술어를 폐기한다는 사실을 반영합니다.

`triple_hany_pre` 규칙과 `triple_hany_post` 규칙은 서로에게서 유도할 수 있습니다. 뒤에서 보이겠지만, `triple_hany_pre`는 `triple_hany_post`로부터 프레임 규칙을 한 번 적용하는 것만으로 유도할 수 있습니다. 거꾸로 `triple_hany_post`도 `triple_hany_pre`로부터 유도할 수 있지만, 그 증명은 조금 더 복잡합니다. 이 증명은 "선택 자료" 절의 보조정리 `triple_hgc_post_from_hgc_pre`에 나옵니다.

## 수거 가능한 술어의 세밀한 제어
%%%
tag := "Affine-lab390"
number := false
%%%

### `heap_affine`과 `haffine`의 공리화
%%%
tag := "Affine-lab391"
number := false
%%%

도입부에서 언급했듯이, 폐기 규칙을 제한하여 임의의 힙 술어가 아니라 특정 종류의 힙 술어만 폐기하는 데 쓸 수 있게 하는 것이 유용할 수 있습니다.

핵심 아이디어는 폐기 규칙을 제한하여 `haffine`이라는 술어를 만족하는 술어만 폐기할 수 있게 하는 것입니다.

따라서 두 폐기 규칙에는 전제가 하나 더 붙어야 합니다. 힙 술어 `H'`을 폐기하려면 명제 `haffine` `H'`이 성립해야 합니다.

```coq (links := 10)
Module Preview.

Parameter haffine : hprop → Prop.

Parameter triple_haffine_post : ∀ t H H' Q,
  haffine H' →
  triple t H (Q \*+ H') →
  triple t H Q.

Parameter triple_haffine_pre : ∀ t H H' Q,
  haffine H' →
  triple t H Q →
  triple t (H \* H') Q.

End Preview.
```

술어 `haffine` `H`는 더 저수준의 술어 `heap_affine`을 이용해 정의됩니다. 명제 `heap_affine` `h`는 힙 조각 `h`를 자유롭게 폐기할 수 있다는 것, 즉 프로그램 논리에서 그 힙 조각을 계속 추적할 필요가 없다는 것을 뜻합니다. 어떤 힙이나 힙 술어를 아핀으로 볼지 말지는 경우에 따라 정해야 할 문제입니다. 이는 프로그램 논리를 설계하는 사람의 의도에 달려 있습니다. 당분간은 술어 `heap_affine`을 추상적인 채로 두고, 나중에 원하는 대로 정할 수 있게 해 둡니다.

```coq (links := 11)
Parameter heap_affine : heap → Prop.
```

`heap_affine`에 대해 필요한 가정은 그것이 빈 힙에 대해 성립한다는 것과 서로소 합집합 연산에 의해 보존된다는 것뿐입니다.

```coq (links := 12)
Parameter heap_affine_empty :
  heap_affine Fmap.empty.

Parameter heap_affine_union : ∀ h₁ h₂,
  heap_affine h₁ →
  heap_affine h₂ →
  Fmap.disjoint h₁ h₂ →
  heap_affine (Fmap.union h₁ h₂).
```

나중에 두 가지 극단적인 인스턴스화를 보일 것입니다. 하나는 모든 술어가 아핀인(즉, 자유롭게 폐기할 수 있는) 논리로 이어지고, 다른 하나는 모든 술어가 선형인(즉, 앞에서 다룬 설정처럼 어떤 술어도 자유롭게 폐기할 수 없는) 논리로 이어집니다.

### `heap_affine`의 정의와 성질
%%%
tag := "Affine-lab392"
number := false
%%%

술어 `haffine` `H`는 "아핀 힙 술어"라는 개념을 포착합니다.

힙 술어가 아핀일 필요충분조건은 그 술어가 아핀 힙에 대해서만 성립하는 것입니다.

```coq (links := 13)
Definition haffine (H:hprop) : Prop :=
  ∀ h, H h → heap_affine h.
```

술어 `haffine`은 분리 논리의 각 연산자에 대해 자연스러운 방식으로 분배됩니다. 즉, 아핀 힙 술어들을 조합하면 아핀 힙 술어가 됩니다. 구체적으로는 다음과 같습니다.

* 빈 힙을 기술하는 `\[]`와 `\[P]`는 언제나 폐기할 수 있습니다.

* `H₁` `\*` `H₂`는 `H₁`과 `H₂`를 모두 폐기할 수 있으면 폐기할 수 있습니다.

* `\∀` `x,` `H`는 적어도 하나의 `x`에 대해 `H`를 폐기할 수 있으면 폐기할 수 있습니다.

* `\∃` `x,` `H`는 모든 `x`에 대해 `H`를 폐기할 수 있으면 폐기할 수 있습니다.

전칭 양화사를 이렇게 다루는 이유는 다음과 같이 설명할 수 있습니다. `\∀` `(x:A),` `H`를 만족하는 힙 `h`와 타입 `A`의 특정한 값 `v`를 생각해 봅시다. 힙 `h`는 `[x:=v]H`도 만족합니다. 따라서 힙 술어 `[x:=v]H`를 폐기할 수 있다면, 그보다 강한 술어 `\∀` `(x:A),` `H`도 폐기할 수 있습니다.

존재 양화사는 다음과 같이 설명할 수 있습니다. `\∃` `(x:A),` `H`를 만족하는 힙 `h`를 생각해 봅시다. 우리는 `h`가 `[x:=v]H`를 만족하게 하는 타입 `A`의 값 `v`가 존재한다는 것을 압니다. 하지만 이 값 `v`에 대해서는 아무것도 모릅니다. 그러므로 `\∃` `(x:A),` `H`를 폐기하려면, 가능한 모든 `v`에 대해 `[x:=v]H`를 폐기할 수 있다는 것을 알아야 합니다.

```coq (links := 14)
Lemma haffine_hempty :
  haffine \[].
Proof using.
  introv K. lets E: hempty_inv K. subst. applys heap_affine_empty.
Qed.

Lemma haffine_hpure : ∀ P,
  haffine \[P].
Proof using.
  intros. intros h K. lets (HP&M): hpure_inv K.
  subst. applys heap_affine_empty.
Qed.

Lemma haffine_hstar : ∀ H₁ H₂,
  haffine H₁ →
  haffine H₂ →
  haffine (H₁ \* H₂).
Proof using.
  introv M₁ M₂ K. lets (h₁&h₂&K₁&K₂&D&U): hstar_inv K.
  subst. applys* heap_affine_union.
Qed.

Lemma haffine_hexists : ∀ A (J:A→hprop),
  (∀ x, haffine (J x)) →
  haffine (\∃ x, (J x)).
Proof using. introv F₁ (x&Hx). applys* F₁. Qed.

Lemma haffine_hforall' : ∀ A (J:A→hprop),
  (∃ x, haffine (J x)) →
  haffine (\∀ x, (J x)).
Proof using.
  introv (x&Hx) M. lets N: hforall_inv M. applys* Hx.
Qed.
```

규칙 `haffine_hforall'`을 쓰려면, `haffine` `(J` `x)`가 참이 되는 타입 `A`의 값 `x`가 적어도 하나 존재한다는 증거를 사용자가 제시해야 합니다. 실제로 사용자는 보통 특정한 값 `x`의 성질을 증명하는 데에는 관심이 없고, 임의의 `x`에 대해 `J` `x`가 아핀임을 정당화하는 것으로 만족합니다. 이에 해당하는 진술이 아래에 있으며, 여기에는 타입 `A`에 원소가 있음을 뜻하는 가정 `Inhab` `A`가 붙어 있습니다. 실제로 `\∀` 양화사는 언제나 원소가 있는 타입에 대해 쓰이므로, 이는 무해한 제약입니다.

```coq (links := 15)
Lemma haffine_hforall : ∀ A `{Inhab A} (J:A→hprop),
  (∀ x, haffine (J x)) →
  haffine (\∀ x, (J x)).
Proof using.
  introv IA M. applys haffine_hforall'. ∃ (arbitrary (A:=A)). applys M.
Qed.
```

`haffine`에 관한 또 하나의 유용한 사실은, `haffine` `(\[P]` `\*` `H)`를 증명하려면 `P`가 참이라는 가설 아래에서 `haffine` `H`를 증명하는 것으로 충분하다는 것입니다. 형식적으로는 다음과 같습니다.

```coq (links := 16)
Lemma haffine_hstar_hpure_l : ∀ P H,
  (P → haffine H) →
  haffine (\[P] \* H).
Proof using. introv M. intros h K. rewrite hstar_hpure_l in K. applys* M. Qed.
```

## 아핀 탑 힙 술어: `\GC`
%%%
tag := "Affine-lab393"
number := false
%%%

### 아핀 탑 술어의 정의
%%%
tag := "Affine-lab394"
number := false
%%%

다음으로 "아핀 탑(affine top)"이라는 새로운 힙 술어를 도입합니다. 이 술어는 "힙 술어를 폐기할 수 있는 가능성"을 기술하는 데 매우 편리합니다. 이 술어를 사용해 폐기 규칙을 더 간결하고 쓰기 좋은 형태로 다시 진술할 것입니다. 이 술어는 `\GC`로 표기하며, 형식화에서는 `hgc`라는 이름을 붙입니다. 술어 `\GC`는 모든 아핀 힙에 대해 성립합니다.

`\GC`를 "아핀 탑"이라고 부르는 까닭은, 이것이 "탑(top)"이라 불리며 `\Top`으로 표기되는 표현 술어를 세분한 것이기 때문입니다. 술어 `\Top`은 모든 힙에 대해 성립하는 힙 술어입니다. 이 술어는 `fun` `(h:heap)` `⇒` `True`로 정의할 수도 있고, 동치인 방식으로 `\∃` `(H:hprop),` `H`로 정의할 수도 있습니다. `\Top`의 특징적인 성질은 함축 `∀` `H,` `(H` `==>` `\Top)`입니다.

아핀 탑 술어 `\GC`는 `∃` `H,` `\[haffine` `H]` `\*` `H`로 정의할 수 있습니다. 뒤에서 증명하겠지만, 이 술어는 `fun` `h` `⇒` `heap_affine` `h`로 정의해도 동치입니다. 우리는 `xsimpl` 택틱으로 다루기 더 쉬운 앞의 정의를 택합니다.

```coq (links := 17)
Definition hgc : hprop :=
  \∃ H, \[haffine H] \* H.

Declare Scope hgc_scope.
Open Scope hgc_scope.

Notation "\GC" := (hgc) : hgc_scope.
```

다음 도입 보조정리는 `h`가 `heap_affine`을 만족할 때 `\GC` `h`가 성립한다고 말합니다.

#### 연습문제: 별 2개, 표준, 특히 유용 (triple\_frame)
%%%
tag := "Affine-lab395"
number := false
%%%

아핀 힙 술어가 모든 아핀 힙에 대해 성립함을 증명하세요.

```coq (links := 18)
Lemma hgc_intro : ∀ h,
  heap_affine h →
  \GC h.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

제거 보조정리는 그 역을 말합니다.

#### 연습문제: 별 2개, 표준, 선택 (hgc\_inv)
%%%
tag := "Affine-lab396"
number := false
%%%

`heap_affine`을 사용해 표현된 `\GC`의 제거 보조정리를 증명하세요.

```coq (links := 19)
Lemma hgc_inv : ∀ h,
  \GC h →
  heap_affine h.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

도입 규칙과 제거 규칙을 함께 보면, `hgc`를 `heap_affine`으로 정의했더라도 동치였으리라는 사실이 정당화됩니다.

```coq (links := 20)
Lemma hgc_eq_heap_affine :
  hgc = heap_affine.
Proof using.
  intros. applys himpl_antisym.
  { intros h M. applys* hgc_inv. }
  { intros h M. applys* hgc_intro. }
Qed.
```

### 아핀 탑 술어의 성질
%%%
tag := "Affine-lab397"
number := false
%%%

건전성 증명에서 유용한 `\GC`의 기본 성질 하나는, `\GC`가 두 번 나타나는 논리곱을 하나의 `\GC`로 합칠 수 있다는 것입니다.

```coq (links := 21)
Lemma hstar_hgc_hgc :
  (\GC \* \GC) = \GC.
Proof using.
  unfold hgc. applys himpl_antisym.
  { xpull. intros H₁ K₁ H₂ K₂. xsimpl (H₁ \* H₂). applys* haffine_hstar. }
  { xpull. intros H K. xsimpl H \[]. auto. applys haffine_hempty. }
Qed.
```

또 하나의 유용한 성질은 힙 술어 `\GC` 자체가 `haffine`을 만족한다는 것입니다.

```coq (links := 22)
Lemma haffine_hgc :
  haffine \GC.
Proof using.
  applys haffine_hexists. intros H. applys haffine_hstar_hpure_l. auto.
Qed.
```

`\GC`를 이용해 아핀 힙 술어를 "흡수"하는 과정은 다음 보조정리로 포착됩니다. 이 보조정리는 `H`가 아핀이면 언제나 힙 술어 `H`가 `\GC`를 함축한다고 말합니다.

```coq (links := 23)
Lemma himpl_hgc_r : ∀ H,
  haffine H →
  H ==> \GC.
Proof using. introv M. intros h K. applys hgc_intro. applys M K. Qed.
```

특히 빈 힙 술어 `\[]`는 `\GC`를 함축합니다. 빈 힙 술어는 아핀이기 때문입니다(보조정리 `haffine_hempty`).

```coq (links := 24)
Lemma hempty_himpl_hgc :
  \[] ==> \GC.
Proof using. applys himpl_hgc_r. applys haffine_hempty. Qed.
```

#### 연습문제: 별 3개, 표준, 특히 유용 (himpl\_hgc\_absorb)
%%%
tag := "Affine-lab398"
number := false
%%%

`haffine`을 만족하는 임의의 `H`에 대해 `\GC` `*` `H`가 `\GC`를 함축함을 보이세요.

```coq (links := 25)
Lemma himpl_hgc_absorb_r : ∀ H,
  haffine H →
  \GC \* H ==> \GC.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

술어 `\GC`를 사용하면 제한된 폐기 규칙 `triple_haffine_post`를 다음과 같이 다시 진술할 수 있습니다.

```coq (links := 26)
Parameter triple_hgc_post : ∀ t H Q,
  triple t H (Q \*+ \GC) →
  triple t H Q.
```

이 규칙은 `triple_haffine_post`보다 간결합니다. 게다가 이전에는 `H'`으로 기술했던, 폐기할 힙 조각을 규칙을 적용하는 시점에 미리 제시할 필요가 더 이상 없습니다. 그 대신 추론 과정에서 나중에 `himpl_hgc_r`를 이용해 `H'` `==>` `\GC` 형태의 함축을 증명함으로써 제시할 수 있습니다.

## `heap_affine`의 인스턴스화 예
%%%
tag := "Affine-lab399"
number := false
%%%

### 완전한 아핀 논리를 위한 `heap_affine`의 인스턴스화
%%%
tag := "Affine-lab400"
number := false
%%%

```coq (links := 27)
Module FullyAffineLogic.
```

완전한 아핀 논리를 구성하려면, 모든 힙에 대해 성립하도록 `heap_affine`을 정의합니다.

```coq (links := 28)
Parameter heap_affine_def : ∀ h,
  heap_affine h = True.
```

`heap_affine`이 빈 힙과 힙의 합집합에 대해 요구되는 분배 성질을 만족한다는 것은 쉽게 확인할 수 있습니다.

```coq (links := 29)
Lemma heap_affine_empty :
  heap_affine Fmap.empty.
Proof using. rewrite* heap_affine_def. Qed.

Lemma heap_affine_union : ∀ h₁ h₂,
  heap_affine h₁ →
  heap_affine h₂ →
  Fmap.disjoint h₁ h₂ →
  heap_affine (Fmap.union h₁ h₂).
Proof using. intros. rewrite* heap_affine_def. Qed.
```

이렇게 인스턴스화하면 `haffine`은 모든 힙 술어에 대해 성립합니다.

```coq (links := 30)
Lemma haffine_equiv : ∀ H,
  (haffine H) ↔ True.
Proof using.
  intros. iff M.
  { auto. }
  { unfold haffine. intros. rewrite* heap_affine_def. }
Qed.
```

게다가 아핀 탑 술어 `\GC`는 탑 술어 `htop`과 동치입니다. `htop`은 `fun` `h` `⇒` `True`로, 또는 동치인 방식으로 `\∃` `H,` `H`로 정의됩니다.

```coq (links := 31)
Definition htop : hprop :=
  \∃ H, H.

Lemma hgc_eq_htop : hgc = htop.
Proof using.
  unfold hgc, htop. applys himpl_antisym.
  { xsimpl. }
  { xsimpl. intros. rewrite* haffine_equiv. }
Qed.

End FullyAffineLogic.
```

### 완전한 선형 논리를 위한 `heap_affine`의 인스턴스화
%%%
tag := "Affine-lab401"
number := false
%%%

```coq (links := 32)
Module FullyLinearLogic.
```

완전한 아핀 논리를 구성하려면, 빈 힙에 대해서만 성립하도록 `heap_affine`을 정의합니다.

```coq (links := 33)
Parameter heap_affine_def : ∀ h,
  heap_affine h = (h = Fmap.empty).
```

이번에도 `heap_affine`이 요구되는 분배 성질을 만족한다는 것은 어렵지 않게 확인할 수 있습니다.

```coq (links := 34)
Lemma heap_affine_empty :
  heap_affine Fmap.empty.
Proof using. rewrite* heap_affine_def. Qed.

Lemma heap_affine_union : ∀ h₁ h₂,
  heap_affine h₁ →
  heap_affine h₂ →
  Fmap.disjoint h₁ h₂ →
  heap_affine (Fmap.union h₁ h₂).
Proof using.
  introv K₁ K₂ D. rewrite heap_affine_def in *.
  subst. rewrite* Fmap.union_empty_r.
Qed.
```

이렇게 인스턴스화하면 술어 `haffine` `H`는 `H` `==>` `\[]`와 동치입니다. 즉, 빈 힙에 대해 성립하는 힙 술어를 특징짓습니다.

```coq (links := 35)
Lemma haffine_equiv : ∀ H,
  haffine H ↔ (H ==> \[]).
Proof using.
  intros. unfold haffine. iff M.
  { intros h K. specializes M K. rewrite heap_affine_def in M.
    subst. applys hempty_intro. }
  { intros h K. specializes M K. rewrite heap_affine_def.
    applys hempty_inv M. }
Qed.
```

게다가 아핀 탑 술어 `\GC`는 빈 힙 술어 `hempty`와 동치입니다.

```coq (links := 36)
Lemma hgc_eq_hempty : hgc = hempty.
Proof using.
  unfold hgc. applys himpl_antisym.
  { xpull. introv N. rewrite* haffine_equiv in N. }
  { xsimpl \[]. applys haffine_hempty. }
Qed.

End FullyLinearLogic.
```

## 부분적 아핀 분리 논리의 정의
%%%
tag := "Affine-lab402"
number := false
%%%

### 삼중쌍 정의의 개선
%%%
tag := "Affine-lab403"
number := false
%%%

```coq (links := 37)
Module NewTriples.
```

이제 폐기 규칙을 수용할 수 있도록 분리 논리 삼중쌍의 개념을 다듬는 방법을 설명합니다. 선형 논리를 포착하던 이전의 삼중쌍 정의를 떠올려 봅시다.

```coq
Definition triple (t:trm) (H:hprop) (Q:val→hprop) : Prop :=
  ∀ s, H s → eval s t Q.
```

새로운 폐기 규칙 `triple_htop_post`는 사후 조건에 `\GC` 술어를 자유롭게 덧붙일 수 있다고 말합니다. 이 규칙을 지원하려면, 다음과 같이 `triple`의 정의를 고쳐 그 바탕이 되는 호어 삼중쌍의 사후 조건에 술어 `\GC`를 포함하기만 하면 됩니다.

```coq (links := 38)
Definition triple (t:trm) (H:hprop) (Q:val→hprop) : Prop :=
  ∀ s, H s → eval s t (Q \*+ \GC).
```

다음으로, `\GC`를 사용하도록 갱신한 `triple`의 정의에 대해 다음을 보입니다.

* 기존의 분리 논리 추론 규칙이 모두 여전히 건전하다는 것,

* 그리고 새로운 폐기 규칙 `triple_htop_post`, `triple_haffine_hpost`, `triple_haffine_hpre`를 증명할 수 있다는 것.

### 기존 규칙의 건전성
%%%
tag := "Affine-lab404"
number := false
%%%

`triples`의 정의에 `\GC`가 추가된 것을 반영하도록 분리 논리 규칙들의 건전성 증명을 갱신해 봅시다. 모든 규칙은 이전과 똑같은 증명 스크립트로 증명되며, 다만 `xsimpl`이 함축의 양쪽에 나타나는 `\GC`를 상쇄하기 위해 추가 작업을 할 수도 있습니다.

```coq (links := 39)
Lemma triple_conseq : ∀ t H' Q' H Q,
  triple t H' Q' →
  H ==> H' →
  Q' ===> Q →
  triple t H Q.
Proof using.
  unfolds triple. introv M MH MQ HF. applys* eval_conseq. xsimpl*.
Qed.

Lemma triple_frame : ∀ t H Q H',
  triple t H Q →
  triple t (H \* H') (Q \*+ H').
Proof using.
  introv M HF. lets (h₁&h₂&M₁&M₂&MD&MU): hstar_inv (rm HF).
  subst. specializes M M₁. applys eval_conseq.
  { applys eval_frame M MD. } { xsimpl. intros h' →. applys M₂. }
Qed.

Lemma triple_hpure : ∀ t (P:Prop) H Q,
  (P → triple t H Q) →
  triple t (\[P] \* H) Q.
Proof using.
  introv M. intros h (h₁&h₂&M₁&M₂&D&U). destruct M₁ as (M₁&HP).
  lets E: hempty_inv HP. subst. rewrite Fmap.union_empty_l. applys¬M.
Qed.

Lemma triple_hexists : ∀ t (A:Type) (J:A→hprop) Q,
  (∀ (x:A), triple t (J x) Q) →
  triple t (hexists J) Q.
Proof using. introv M (x&K). applys M K. Qed.
```

항에 대한 추론 규칙도 갱신해야 합니다. 대표적인 예로 순차에 대한 증명 규칙 하나를 보이겠습니다.

```coq (links := 40)
Lemma triple_seq : ∀ t₁ t₂ H Q H₁,
  triple t₁ H (fun v ⇒ H₁) →
  triple t₂ H₁ Q →
  triple (trm_seq t₁ t₂) H Q.
Proof using.
```

증명은 {ref "Rules"}[Rules] 장의 보조정리 `triple_seq`와 같은 구조로 이루어집니다.

```coq (links := 41)
  unfold triple. introv M₁ M₂. intros s Hs. applys eval_seq.
  { applys M₁ Hs. }
  { simpl. intros v₁ s₂ Hs₂. lets (h₁&h₂&N₁&N₂&D&->): hstar_inv (rm Hs₂).
    applys eval_conseq. { applys eval_frame D. applys* M₂. }
```

주된 차이점은 보조정리 `hstar_hgc_hgc`를 호출하여, `t₁`에서 비롯된 남은 부분과 `t₂`에서 비롯된 `\GC`를 하나의 `\GC`로 합쳐야 한다는 것입니다.

```coq (links := 42)
    asserts R: ((= h₂) ==> \GC). { intros ? →. auto. } xchange (rm R).
    xchange hstar_hgc_hgc. xsimpl. }
Qed.
```

### 폐기 규칙의 건전성
%%%
tag := "Affine-lab405"
number := false
%%%

먼저 폐기 규칙 `triple_htop_post`의 건전성을 확립해 봅시다.

#### 연습문제: 별 3개, 표준, 특히 유용 (triple\_hgc\_post)
%%%
tag := "Affine-lab406"
number := false
%%%

사후 조건에 `\GC`를 포함하도록 다듬은 `triple`의 정의에 대해 `triple_hgc_post`를 증명하세요. 힌트: `xchange` 택틱과 `xsimpl` 택틱의 도움을 받아 `hstar_hgc_hgc`를 활용하세요.

```coq (links := 43)
Lemma triple_hgc_post : ∀ t H Q,
  triple t H (Q \*+ \GC) →
  triple t H Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

#### 연습문제: 별 1개, 표준, 특히 유용 (triple\_haffine\_post)
%%%
tag := "Affine-lab407"
number := false
%%%

`triple_haffine_post`를 `triple_hgc_post`로부터 유도할 수 있음을 증명하세요. 힌트: `H'` `==>` `\GC`를 말하는 성질 `himpl_hgc_r`를 사용하세요.

```coq (links := 44)
Lemma triple_haffine_post : ∀ t H H' Q,
  haffine H' →
  triple t H (Q \*+ H') →
  triple t H Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

#### 연습문제: 별 1개, 표준, 선택 (triple\_hgc\_post\_from\_triple\_haffine\_post)
%%%
tag := "Affine-lab408"
number := false
%%%

거꾸로, `triple_hgc_post`를 `triple_haffine_post`로부터 유도할 수 있음을 증명하세요.

```coq (links := 45)
Lemma triple_hgc_post_from_triple_haffine_post : ∀ t H Q,
  triple t H (Q \*+ \GC) →
  triple t H Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

#### 연습문제: 별 1개, 표준, 선택 (triple\_haffine\_pre)
%%%
tag := "Affine-lab409"
number := false
%%%

`triple_haffine_pre`를 `triple_hgc_post`로부터 유도할 수 있음을 증명하세요. 힌트: 프레임 규칙을 활용하고, `triple_hgc_post`를 직접 쓰거나 그 따름정리인 `triple_haffine_post`를 호출하여 이용하세요.

```coq (links := 46)
Lemma triple_haffine_pre : ∀ t H H' Q,
  haffine H' →
  triple t H Q →
  triple t (H \* H') Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

### 결합된 구조 규칙
%%%
tag := "Affine-lab410"
number := false
%%%

#### 연습문제: 별 2개, 표준, 선택 (triple\_conseq\_frame\_hgc)
%%%
tag := "Affine-lab411"
number := false
%%%

`triple_conseq_frame`을 폐기 규칙으로 확장하여 `Q₁` `\*+` `H₂` `===>` `Q`를 `Q₁` `\*+` `H₂` `===>` `Q` `\*+` `\GC`로 바꾼 결합 구조 규칙 `triple_conseq_frame_hgc`를 증명하세요.

```coq (links := 47)
Lemma triple_conseq_frame_hgc : ∀ H₂ H₁ Q₁ t H Q,
  triple t H₁ Q₁ →
  H ==> H₁ \* H₂ →
  Q₁ \*+ H₂ ===> Q \*+ \GC →
  triple t H Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

#### 연습문제: 별 1개, 표준, 선택 (triple\_ramified\_frame\_hgc)
%%%
tag := "Affine-lab412"
number := false
%%%

폐기 규칙을 포함하도록 분기 프레임 규칙을 일반화한 다음 규칙을 증명하세요. 힌트: {ref "Wand"}[Wand] 장에서 제시한 `triple_ramified_frame`의 증명을 참고하세요.

```coq (links := 48)
Lemma triple_ramified_frame_hgc : ∀ H₁ Q₁ t H Q,
  triple t H₁ Q₁ →
  H ==> H₁ \* (Q₁ \−−∗ (Q \*+ \GC)) →
  triple t H Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

# 더 자세히
%%%
tag := "Affine-lab413"
file := "More-Details"
number := false
%%%

## WP 스타일의 폐기 규칙
%%%
tag := "Affine-lab414"
number := false
%%%

### 부분적 아핀 분리 논리를 위한 WP의 정의
%%%
tag := "Affine-lab415"
number := false
%%%

{ref "WPsem"}[WPsem] 장에서는 `wp` `t` `Q` `s`를 `eval` `s` `t` `Q`로 정의했습니다. 아핀 힙을 고려하기 위해 이 정의를 `eval` `s` `t` `(Q` `\*+` `\GC)`로 다듬습니다.

```coq (links := 49)
Definition wp (t:trm) (Q:val→hprop) : hprop :=
  fun s ⇒ eval s t (Q \*+ \GC).
```

`\GC`로 확장한 `wp`의 정의와 `\GC`로 확장한 `triple`의 정의에 대해서도 `wp`의 특징적인 동치 관계는 여전히 타당합니다.

```coq (links := 50)
Lemma wp_equiv : ∀ t H Q,
  (H ==> wp t Q) ↔ (triple t H Q).
Proof using. iff M; introv Hs; applys M Hs. Qed.
```

구조적 추론 규칙들도 여전히 타당합니다.

```coq (links := 51)
Lemma wp_conseq : ∀ t Q₁ Q₂,
  Q₁ ===> Q₂ →
  wp t Q₁ ==> wp t Q₂.
Proof using.
  unfold wp. introv M. intros s Hs. applys* eval_conseq. xsimpl*.
Qed.

Lemma wp_frame : ∀ t H Q,
  (wp t Q) \* H ==> wp t (Q \*+ H).
Proof using.
  intros. unfold wp. intros h HF.
  lets (h₁&h₂&M₁&M₂&MD&MU): hstar_inv (rm HF).
  subst. applys eval_conseq.
  { applys eval_frame M₁ MD. }
  { xsimpl. intros h' →. applys M₂. }
Qed.
```

최약 사전 조건 스타일에서 폐기 규칙 `triple_hgc_post`는 함축 `wp` `t` `(Q` `\*+` `\GC)` `==>` `wp` `t` `Q`로 옮겨집니다.

#### 연습문제: 별 1개, 표준, 선택 (wp\_hgc\_post)
%%%
tag := "Affine-lab416"
number := false
%%%

```coq (links := 52)
Lemma wp_hgc_post : ∀ t Q,
  wp t (Q \*+ \GC) ==> wp t Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

규칙 `triple_hgc_pre`의 wp 스타일 표현은 아래의 보조정리 `wp_haffine_pre`로 포착됩니다.

#### 연습문제: 별 3개, 표준, 선택 (wp\_haffine\_pre)
%%%
tag := "Affine-lab417"
number := false
%%%

`wp_haffine_pre`를 증명하세요. 힌트: 한 가지 방법은 `eval_conseq`와 `wp_frame`, 그리고 `himpl_hgc_r`와 `hstar_hgc_hgc`를 사용하는 것입니다. 또 다른 방법은 `wp_frame`의 증명을 다듬는 것입니다.

```coq (links := 53)
Lemma wp_haffine_pre : ∀ t H Q,
  haffine H →
  (wp t Q) \* H ==> wp t Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

wp 스타일의 분기 프레임 규칙을 고친 표현에는 `\GC` 술어가 하나 더 들어갑니다. 이 규칙은 폐기 규칙을 포함한 분리 논리의 모든 구조적 성질을 한꺼번에 포착합니다.

#### 연습문제: 별 3개, 표준, 선택 (wp\_haffine\_pre)
%%%
tag := "Affine-lab418"
number := false
%%%

`\GC`를 지원하는 `wp_ramified`를 증명하세요.

```coq (links := 54)
Lemma wp_ramified : ∀ Q₁ Q₂ t,
  (wp t Q₁) \* (Q₁ \−−∗ (Q₂ \*+ \GC)) ==> (wp t Q₂).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

### 증명에서 폐기 규칙 활용하기
%%%
tag := "Affine-lab419"
number := false
%%%

실제 검증 증명에서 더 이상 필요 없는 힙 술어를 폐기하는 유용한 방법은 두 가지입니다.

* `triple_haffine_pre`를 호출하여 현재 상태, 즉 사전 조건에서 특정 술어를 제거하는 방법,

* 또는 `triple_htop_post`를 호출하여 현재 사후 조건에 `\GC`를 추가해 두고, 최종 상태가 사후 조건을 만족함을 정당화하는 마지막 함축에서 남아 있을 수 있는 술어를 나중에 제거할 수 있게 하는 방법입니다.

현재 상태에서 술어를 서둘러 제거할 필요는 전혀 없습니다. 언제든 느긋하게 기다렸다가 추론의 마지막 단계까지 폐기 규칙의 적용을 미룰 수 있습니다.

함수의 증명을 시작하는 시점부터 함수 본문의 마지막 줄에서 힙 술어를 폐기해야 할지를 사용자가 미리 내다보는 것은 번거로운 일입니다. 사용자의 수고를 덜어 주려면, 모든 함수의 증명에서 맨 첫 단계로 규칙 `triple_htop_post`를 체계적으로 적용하기만 하면 됩니다. 그 결과 함수의 사후 조건이 `\GC` 술어로 확장됩니다. 이 술어는 함수 본문의 증명 끝에 남은 쓰레기를 무엇이든 흡수하는 데 쓸 수 있습니다. 그런 쓰레기가 없으면 `xsimpl` 택틱이 `\GC` 술어를 자동으로 폐기합니다.

이 전략은 규칙 `triple_htop_post`를 `xwp` 택틱에 통합하여 구현합니다. `xwp`는 특성식을 계산하여 검증 증명을 준비하는 택틱입니다. 이를 위해 `xwp` 택틱이 적용하는 보조정리 `xwp_lemma`를 일반화합니다. 원래의 진술은 다음과 같습니다.

```coq (links := 55)
Parameter xwp_lemma : ∀ v₁ v₂ x t₁ H Q,
  v₁ = val_fun x t₁ →
  H ==> wpgen ((x,v₂)::nil) t₁ Q →
  triple (trm_app v₁ v₂) H Q.
```

일반화된 형태는 아래와 같이 사후 조건을 `Q`에서 `Q` `\*+` `\GC`로 확장합니다.

```coq (links := 56)
Lemma xwp_lemma' : ∀ v₁ v₂ x t₁ H Q,
  v₁ = val_fun x t₁ →
  H ==> wpgen ((x,v₂)::nil) t₁ (Q \*+ \GC) →
  triple (trm_app v₁ v₂) H Q.
Proof using. introv E M. applys triple_hgc_post. applys* xwp_lemma. Qed.
```

`xwp_lemma` 대신 보조정리 `xwp_lemma'`을 활용하도록 `xwp` 택틱을 갱신합니다.

```coq (links := 57)
Tactic Notation "xwp" :=
  intros; applys xwp_lemma';
  [ reflexivity | simpl; unfold wpgen_var; simpl ].
```

### 아핀 분리 논리에서의 증명 예
%%%
tag := "Affine-lab420"
number := false
%%%

갱신한 버전의 `xwp`를 사용하여, 어떤 술어든 폐기할 수 있는 완전한 아핀 논리에서 동기 예제 `succ_using_incr`의 증명을 다시 살펴봅시다.

```coq (links := 58)
Module MotivatingExampleWithUpdatedXwp.
Export MotivatingExample.
```

완전한 아핀 논리를 가정합니다.

```coq (links := 59)
Parameter haffine_hany : ∀ (H:hprop),
  haffine H.
```

아래 증명에서 `xwp` 호출에 의해 사후 조건에 `\GC`가 도입되는 것을 살펴보세요.

```coq (links := 60)
Lemma triple_succ_using_incr : ∀ (n:int),
  triple (succ_using_incr n)
    \[]
    (fun r ⇒ \[r = n+1]).
Proof using.
  xwp. xapp. intros r. xapp. xapp. xsimpl. { auto. }
  (* 남은 참조를 \GC 술어에 흡수시키는 일만 남았습니다 *)
  applys himpl_hgc_r. applys haffine_hany.
Qed.
```

위 증명의 마지막 줄에서 한 작업을 자동화하는 방법은 뒤에서 보이겠습니다. `xsimpl`이 `H` `==>` `\GC` 형태의 목표를 자동으로 해결하도록 설정하면 됩니다.

```coq (links := 61)
End MotivatingExampleWithUpdatedXwp.
```

## `mkstruct`의 수정된 정의
%%%
tag := "Affine-lab421"
number := false
%%%

`wpgen`과 x-택틱을 구현하는 데 핵심이 되는 정의 `mkstruct`를 떠올려 봅시다.

```coq
Definition mkstruct (F:formula) : formula :=
  fun Q ⇒ \∃ Q', (F Q') \* (Q' \−−∗ Q).
```

이 정의를 일반화하면 귀결 규칙과 프레임 규칙뿐 아니라 폐기 규칙도 다룰 수 있습니다. 이를 위해 다음과 같이 `mkstruct`에 `\GC`를 하나 더 붙여 확장합니다.

```coq (links := 62)
Definition mkstruct (F:formula) : formula :=
  fun Q ⇒ \∃ Q', F Q' \* (Q' \−−∗ (Q \*+ \GC)).
```

이렇게 수정한 `mkstruct`의 정의가 실제로 폐기 규칙의 `wp` 스타일 진술을 만족함을 증명해 봅시다. 이 진술은 `wp_hgc_post`와 비슷한 방식으로 기술됩니다.

```coq (links := 63)
Lemma mkstruct_hgc : ∀ Q F,
  mkstruct F (Q \*+ \GC) ==> mkstruct F Q.
Proof using.
  intros. unfold mkstruct. set (X := hgc) at 3. replace X with (\GC \* \GC).
  { xsimpl. } { subst X. apply hstar_hgc_hgc. }
Qed.
```

더 나아가, 수정한 `mkstruct`의 정의가 원래 요구되던 네 가지 성질, 즉 소거, 귀결, 프레임, 단조성을 여전히 만족함을 증명해 봅시다.

```coq (links := 64)
Lemma mkstruct_erase : ∀ F Q,
  F Q ==> mkstruct F Q.
Proof using.
  intros. unfold mkstruct. xsimpl Q. apply himpl_hgc_r. apply haffine_hempty.
Qed.

Lemma mkstruct_conseq : ∀ F Q₁ Q₂,
  Q₁ ===> Q₂ →
  mkstruct F Q₁ ==> mkstruct F Q₂.
Proof using.
  introv WQ. unfold mkstruct. xpull. intros Q'. xsimpl Q'. xchange WQ.
Qed.

Lemma mkstruct_frame : ∀ F H Q,
  (mkstruct F Q) \* H ==> mkstruct F (Q \*+ H).
Proof using.
  intros. unfold mkstruct. xpull. intros Q'. xsimpl Q'.
Qed.

Lemma mkstruct_monotone : ∀ F₁ F₂ Q,
  (∀ Q, F₁ Q ==> F₂ Q) →
  mkstruct F₁ Q ==> mkstruct F₂ Q.
Proof using.
  introv WF. unfolds mkstruct. xpull. intros Q'. xchange WF. xsimpl Q'.
Qed.
```

### 연습문제: 별 2개, 표준, 선택 (mkstruct\_haffine\_post)
%%%
tag := "Affine-lab422"
number := false
%%%

사후 조건의 아핀 조각을 폐기하기 위해, `triple_haffine_post`를 `mkstruct`에 맞게 다시 진술한 것을 증명하세요.

```coq (links := 65)
Lemma mkstruct_haffine_post : ∀ H Q F,
  haffine H →
  mkstruct F (Q \*+ H) ==> mkstruct F Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준, 선택 (mkstruct\_haffine\_pre)
%%%
tag := "Affine-lab423"
number := false
%%%

사후 조건의 아핀 조각을 폐기하기 위해, `triple_haffine_pre`를 `mkstruct`에 맞게 다시 진술한 것을 증명하세요.

```coq (links := 66)
Lemma mkstruct_haffine_pre : ∀ H Q F,
  haffine H →
  (mkstruct F Q) \* H ==> mkstruct F Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 67)
End NewTriples.
```

## `xaffine` 택틱과 `\GC`에 대한 `xsimpl`의 동작
%%%
tag := "Affine-lab424"
number := false
%%%

```coq (links := 68)
Module Xaffine.
```

`xaffine` 택틱은 `haffine` `H` 형태의 목표에 적용됩니다. 이 택틱은 `haffine`에 연관된 모든 분배 규칙을 사용해 목표를 단순화합니다. 마지막에는 `eauto` `with` `haffine`를 호출하는데, 이를 통해 현재 쓰고 있는 분리 논리 설정에서 `haffine`의 정의에 특화된 지식을 활용할 수 있습니다.

```coq (links := 69)
Create HintDb haffine.

Tactic Notation "xaffine" :=
  repeat match goal with ⊢ haffine ?H ⇒
    match H with
    | (hempty) ⇒ apply haffine_hempty
    | (hpure _) ⇒ apply haffine_hpure
    | (hstar _ _) ⇒ apply haffine_hstar
    | (hexists _) ⇒ apply haffine_hexists
    | (hforall _) ⇒ apply haffine_hforall
    | (hgc) ⇒ apply haffine_hgc
    | _ ⇒ eauto with haffine
    end
  end.

Lemma xaffine_demo : ∀ H₁ H₂ H₃,
  haffine H₁ →
  haffine H₃ →
  haffine (H₁ \* H₂ \* H₃).
Proof using. introv K₁ KJ. xaffine. (* haffine H2 가 남음 *) Abort.

End Xaffine.

Module XsimplExtended.
Import LibSepReference.
```

`xsimpl` 택틱은 보조정리 `himpl_hgc_r`를 사용해 `H` `==>` `\GC` 형태의 목표를 `haffine` `H`로 단순화하는 기능을 갖추도록 확장되어 있습니다. 예를 들어 `xsimpl`은 목표 `H₁` `\*` `H₂` `==>` `H₂` `\*` `\GC`를 `haffine` `H₁` 하나로 단순화할 수 있습니다.

```coq (links := 70)
Lemma xsimpl_xgc_demo : ∀ H₁ H₂,
  H₁ \* H₂ ==> H₂ \* \GC.
Proof using. intros. xsimpl. (* haffine H1 이 남음 *) Abort.
```

또한 `xsimpl`은 `haffine` `H` 형태의 부수 조건을 단순화하기 위해 `xaffine` 택틱을 호출합니다. 예를 들어 `xsimpl`은 다음 보조정리를 증명할 수 있습니다.

```coq (links := 71)
Lemma xsimpl_xaffine_demo : ∀ H₁ H₂,
  haffine H₁ →
  H₁ \* H₂ ==> H₂ \* \GC.
Proof using. introv K₁. xsimpl. Qed.

End XsimplExtended.
```

## 폐기 규칙 적용을 위한 택틱
%%%
tag := "Affine-lab425"
number := false
%%%

```coq (links := 72)
Module XGC.
Import LibSepReference.
```

이 절에서는 폐기 택틱 `xgc`, `xc_keep`, `xgc_post`를 소개합니다. 이 택틱들의 구현은 아래에 다시 적은 `mkstruct`의 폐기 성질을 활용합니다.

```coq (links := 73)
Parameter mkstruct_hgc : ∀ Q F,
  mkstruct F (Q \*+ \GC) ==> mkstruct F Q.
```

`xgc` `H₁` 택틱은 `wpgen`이 만든 식을 활용하는 증명 도중에 사전 조건에서(즉, 현재 상태에서) `H₁`을 제거합니다. 더 정확히 말하면, `xgc` `H₁` 택틱은 현재 사전 조건 `H`에서 `H₁`을 제거합니다. 이 택틱은 `xsimpl`을 활용해 함축 `H` `==>` `H₁` `\*` `H₂`를 단순화하고 `H₂`를 추론하는데, `H₂`는 `H`에서 `H₁`을 제거하고 남은 것을 기술합니다.

```coq (links := 74)
Lemma xgc_lemma: ∀ H₁ H₂ H F Q,
  H ==> H₁ \* H₂ →
  haffine H₁ →
  H₂ ==> mkstruct F Q →
  H ==> mkstruct F Q.
Proof using.
  introv WH K M. xchange WH. xchange M.
  applys himpl_trans mkstruct_frame.
  applys himpl_trans_r mkstruct_hgc.
  applys mkstruct_conseq. xsimpl.
Qed.

Tactic Notation "xgc" constr(H) :=
  eapply (@xgc_lemma H); [ xsimpl | xaffine | ].

Lemma xgc_demo : ∀ H₁ H₂ H₃ F Q,
  haffine H₂ →
  (H₁ \* H₂ \* H₃) ==> mkstruct F Q.
Proof using. introv K₂. xgc H₂. (* H2 를 지움 *) Abort.
```

`xgc_keep` `H` 택틱은 `xgc`의 변형으로, 사전 조건에서 `H`를 제외한 모든 것을 폐기할 수 있게 해 줍니다.

이 택틱의 구현도 같은 보조정리 `xgc_lemma`를 활용하지만, `H₁` 대신 `H₂`를 제공합니다.

```coq (links := 75)
Tactic Notation "xgc_keep" constr(H) :=
  eapply (@xgc_lemma _ H); [ xsimpl | xaffine | ].

Lemma xgc_keep_demo : ∀ H₁ H₂ H₃ F Q,
  haffine H₁ →
  haffine H₃ →
  (H₁ \* H₂ \* H₃) ==> mkstruct F Q.
Proof using. introv K₁ K₃. xgc_keep H₂. Abort.
```

`xgc_post` 택틱은 단순히 사후 조건을 `\GC`로 확장하여, 마지막 함축에서 힙 술어를 나중에 폐기할 수 있게 합니다.

```coq (links := 76)
Lemma xgc_post_lemma : ∀ H Q F,
  H ==> mkstruct F (Q \*+ \GC) →
  H ==> mkstruct F Q.
Proof using. introv M. xchange M. applys mkstruct_hgc. Qed.

Tactic Notation "xgc_post" :=
  apply xgc_post_lemma.
```

아래 예제는 `xgc_post` 택틱의 사용법을 보여 줍니다.

```coq (links := 77)
Lemma xgc_keep_demo : ∀ H₁ H₂ H₃ F Q,
  haffine H₁ →
  haffine H₃ →
  H₁ ==> mkstruct F (Q \*+ H₂ \*+ H₃) →
  H₁ ==> mkstruct F Q.
Proof using.
  introv K₁ K₃ M.
  xgc_post. (* 사후 조건 Q 에 \GC 를 추가 *)
  xchange M. applys mkstruct_conseq.
  xsimpl.
Qed.

End XGC.
```

# 선택 자료
%%%
tag := "Affine-lab426"
file := "Optional-Material"
number := false
%%%

## 양화사에 대한 `haffine` 분배의 다른 진술
%%%
tag := "Affine-lab427"
number := false
%%%

```coq (links := 78)
Module HaffineQuantifiers.
```

보조정리 `haffine_hexists`와 `haffine_hforall`을 떠올려 봅시다.

```coq
Lemma haffine_hexists : ∀ A (J:A→hprop),
  (∀ x, haffine (J x)) →
  haffine (\∃ x, (J x)).
Lemma haffine_hforall : ∀ A `{Inhab A} (J:A→hprop),
  (∀ x, haffine (J x)) →
  haffine (\∀ x, (J x)).
```

다음에 설명하듯이, 이 보조정리들은 더 간결하게 다시 진술할 수 있습니다.

먼저 양화사에 대한 분배를 매끄럽게 다루기 위해 "아핀성"의 개념을 사후 조건으로 확장해 봅시다. 술어 `haffine_post` `J`는 모든 `x`에 대해 `J` `x`가 `haffine`을 만족한다고 말합니다.

```coq (links := 79)
Definition haffine_post (A:Type) (J:A→hprop) : Prop :=
  ∀ x, haffine (J x).
```

그러면 규칙들은 다음과 같이 다시 진술됩니다.

```coq (links := 80)
Lemma haffine_hexists : ∀ A (J:A→hprop),
  haffine_post J →
  haffine (hexists J).
Proof using. introv F₁ (x&Hx). applys* F₁. Qed.

Lemma haffine_hforall : ∀ A `{Inhab A} (J:A→hprop),
  haffine_post J →
  haffine (hforall J).
Proof using.
  introv IA F₁ Hx. lets N: hforall_inv Hx. applys* F₁ (arbitrary (A:=A)).
Qed.

End HaffineQuantifiers.
```

## GC-Pre 규칙에서 GC-Post 규칙 유도하기
%%%
tag := "Affine-lab428"
number := false
%%%

```coq (links := 81)
Module FromPreToPostGC.
Import Rules ProofsSameSemantics.
```

앞에서 우리는 프레임 규칙을 한 번 적용하는 것만으로 `triple_hgc_pre`를 `triple_hgc_post`로부터 유도할 수 있음을 증명했습니다. 그리고 거꾸로 규칙 `triple_hgc_post`도 `triple_hgc_pre`로부터 유도할 수 있지만 증명은 조금 더 복잡하다고 적었습니다. 이제 그 증명을 소개하겠습니다. 구체적으로, `triple_hgc_pre`를 가정하고 결과 `triple_hgc_post`를 증명해 봅시다.

```coq (links := 82)
Parameter triple_hgc_pre : ∀ t H Q,
  triple t H Q →
  triple t (H \* \GC) Q.

Parameter triple_hgc_post : ∀ t H Q,
  triple t H (Q \*+ \GC) →
  triple t H Q.
```

증명의 핵심 아이디어는 항 `t`가 `let` `x` `=` `t` `in` `x`와 같은 동작을 한다는 것입니다. {ref "Rules"}[Rules] 장에서 `t`와 `let` `x` `=` `t` `in` `x`의 동치를 말하는 보조정리 `eta_same_triples`를 보았던 것을 떠올려 봅시다.

```coq (links := 83)
Parameter eta_same_triples : ∀ (t:trm) (x:var) H Q,
   triple t H Q ↔ triple (trm_let x t x) H Q.
```

사전 조건에서 술어를 폐기하는 규칙만 가지고 있을 때 `t`의 사후 조건에서 술어를 폐기하려면, `t`를 `let` `x` `=` `t` `in` `x`로 바꾸고 `t`를 평가한 뒤 변수 `x`를 반환하기 전에 폐기 규칙을 적용합니다.

```coq (links := 84)
Lemma triple_hgc_post_from_hgc_pre : ∀ t H Q,
  triple t H (Q \*+ \GC) →
  triple t H Q.
Proof using.
  introv M. rewrite (eta_same_triples t "x"). applys triple_let.
  { applys M. }
  { intros v. simpl. applys triple_hgc_pre. applys triple_val. auto. }
Qed.

End FromPreToPostGC.
```

## 역사적 배경
%%%
tag := "Affine-lab429"
number := false
%%%

분리 논리를 처음 제시한 독창적인 연구는 명시적 해제가 있는 프로그래밍 언어를 위한 선형 논리를 다루었습니다. 가비지 컬렉터를 갖춘 ML 계열 언어를 위한 분리 논리에 관한 더 최근의 연구들은 아핀 논리를 고려합니다. 예를 들어 Iris 프레임워크의 최초 발표는 `H` `==>` `\[]`가 언제나 참인 아핀 함축을 제공합니다. Iris에 관한 후속 연구는 선형 자원, 즉 아무렇게나 버릴 수 없는 자원을 지원하기 위한 인코딩을 제공합니다.

이 장에서는 어떤 자원을 아핀으로 다루고 어떤 자원을 선형으로 다룰지 제어하기 위해, 원하는 대로 정할 수 있는 술어 `haffine`을 갖춘 분리 논리를 제시했습니다. 선형성을 제어하는 이 직접적인 접근법은 CFML의 맥락에서 {anchorRef "Bib-Gu_e9_neau_2c_-Jourdan_2c__Chargu_e9_raud_2c__and_Pottier_2019"}[\[Guéneau, Jourdan, Charguéraud, and Pottier 2019\]]의 연구로 도입되었습니다.

```coq
(* 2026-08-24 10:09 *)
```

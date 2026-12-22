import VersoManual
import SFVerso
import SLF.Repr.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Repr: 표현 술어" =>
%%%
tag := "Repr"
file := "Repr"
number := false
%%%

```coq (links := 1)
Set Implicit Arguments.
From SLF Require Import LibSepReference.
Import ProgramSyntax DemoPrograms.
From SLF Require Import Basic.
Open Scope liblist_scope.

Implicit Types n m : int.
Implicit Types p q s c : loc.
Implicit Types x : val.
```

# 첫 번째 훑어보기
%%%
tag := "Repr-lab53"
file := "First-Pass"
number := false
%%%

앞 장({ref "Basic"}[Basic])에서는 개별 가변 셀을 조작하는 간단한 프로그램을 다루었습니다. 이 장에서는 리스트나 트리 같은 가변 자료 구조를 조작하는 프로그램의 명세와 검증에 집중합니다. 분리 논리에서는 이런 자료 구조를 _표현 술어(representation predicate)_를 사용해 명세합니다.

표현 술어는 가변 자료 구조를 기술하는 힙 술어입니다. 예를 들어 힙 술어 `MList` `L` `p`는 머리 셀이 위치 `p`에 있고 원소들이 Rocq 리스트 `L`로 기술되는 가변 연결 리스트를 나타냅니다. 이 장에서는 `MList`를 어떻게 정의하는지, 그리고 이 술어를 사용해 가변 연결 리스트를 다루는 함수를 어떻게 명세하고 검증하는지 살펴봅니다. 또한 가변 트리에 대한 표현 술어와, 내부 상태를 가진 카운터 함수에 대한 표현 술어도 공부합니다.

{ref "Preface"}[Preface]에서 설명했듯이, 이 장은 이후의 모든 장과 마찬가지로 세 부분으로 구성됩니다.

* _첫 번째 훑어보기_ 절에서는 가장 중요한 아이디어만 소개합니다.

* _더 자세히_ 절에서는 핵심 결과의 의미와 그 결과로부터 따라 나오는 것들을 더 깊이 설명하는 추가 자료를 제시합니다. 기본적으로 독자는 결국 이 자료를 모두 읽게 될 것입니다.

* _선택 자료_ 절에는 이 주제에 시간을 더 투자할 여유가 있는 독자를 위한 고급 자료가 들어 있습니다.

증명을 진행하면서 몇 가지 택틱을 추가로 소개합니다.

* `xpull`: `==>`의 좌변에서 순수 사실과 양화사를 추출합니다.

* `xchange` `E`: 결론이 `H₁` `==>` `H₂` 또는 `H₁` `=` `H₂` 꼴인 보조정리 `E`를 활용합니다.

* `xchange` `<-` `E`: `E`가 결론이 `H₁` `=` `H₂` 꼴인 보조정리일 때 함축 `H₂` `==>` `H₁`을 활용합니다.

* `xchanges`는 `xchange` 뒤에 `xsimpl`을 붙인 것의 약칭입니다.

* `xfun`: 함수 정의에 대해 추론합니다.

* `xtriple`: 추상 함수에 대한 명세를 확립합니다.

* `introv`(TLC 택틱): `intros`와 비슷하지만, 모든 변수가 아니라 가설의 이름만 인자로 받습니다.

* `rew_list`(TLC 택틱): 리스트 식을 정규화합니다.

또한 TLC 택틱과 대부분의 x-택틱 뒤에는 별표 기호를 붙여 `eauto`를 호출하게 할 수 있습니다. 예를 들어 `xsimpl*`은 `xsimpl;` `eauto`의 약칭입니다. 별표 기호는 증명 스크립트를 더 간결하게 만들기 위해 쓰지만, 연습문제는 모두 이 기능 없이도 풀 수 있습니다.

## 리스트 표현 술어
%%%
tag := "Repr-lab54"
number := false
%%%

가변 리스트와 트리를 구현하려면 레코드를 사용해야 합니다. 단순하게 하기 위해 필드 이름은 자연수로 나타냅니다. 예를 들어 머리 필드와 꼬리 필드를 가진 리스트 셀을 표현하기 위해 `head`를 상수 0으로, `tail`을 상수 1로 정의합니다.

```coq (links := 2)
Definition head : field := 0%nat.
Definition tail : field := 1%nat.
```

힙 술어 `p` ``~~~>`{`` `head` `:=` `x;` `tail` `:=` `q` `}`는 위치 `p`에 할당된 레코드로서, 머리 필드에 `x`를, 꼬리 필드에 `q`를 저장하는 레코드를 기술합니다. 화살표 `~~~>`는 레코드를 기술하기 위해 프레임워크가 제공하는 것입니다. 표기법 `` `{...} ``은 필드 이름과 임의 타입의 값으로 이루어진 쌍의 리스트를 적기 위한 편리한 표기법입니다. (레코드의 형식화에 대한 더 자세한 내용은 {ref "Records"}[Records] 장에서 다룹니다.)

가변 리스트는 셀들의 사슬로 이루어집니다. 각 셀은 사슬의 다음 셀의 위치를 알려 주는 꼬리 포인터를 저장합니다. 마지막 셀은 꼬리 필드에 `null` 값을 저장합니다.

힙 술어 `MList` `L` `p`는 머리 셀이 위치 `p`에 있고 원소들이 리스트 `L`로 기술되는 리스트를 나타냅니다. 이 술어는 `L`의 구조에 대해 재귀적으로 정의됩니다.

* `L`이 비어 있으면 `p`는 널 포인터입니다.

* `L`이 `x::L'` 꼴이면 `p`는 널이 아니고, `p`의 머리 필드에는 `x`가 들어 있으며, `p`의 꼬리 필드에는 포인터 `q`가 들어 있는데, 이 `q`에 대해 `MList` `L'` `q`가 리스트의 꼬리를 기술합니다.

이 정의는 다음과 같이 형식화됩니다.

```coq (links := 3)
Fixpoint MList (L:list val) (p:loc) : hprop :=
  match L with
  | nil ⇒ \[p = null]
  | x::L' ⇒ \∃ q, (p ~~~> `{ head := x; tail := q}) \* (MList L' q)
  end.
```

## `MList`의 다른 특성화
%%%
tag := "Repr-lab55"
number := false
%%%

`MList`로 직접 증명을 진행하는 것은 약간 번거로울 수 있는데, 주된 이유는 Rocq가 정의를 다시 접는 기능을 제한적으로만 지원하기 때문입니다. 그래서 `MList`의 정의를 바꿔 말하는 등식을 명시적으로 진술해 두는 편이 더 실용적입니다. `nil` 경우에 대한 등식 하나와 `cons` 경우에 대한 등식 하나가 있습니다.

```coq (links := 4)
Lemma MList_nil : ∀ p,
  (MList nil p) = \[p = null].
Proof using. auto. Qed.

Lemma MList_cons : ∀ p x L',
  MList (x::L') p =
  \∃ q, (p ~~~> `{ head := x; tail := q}) \* (MList L' q).
Proof using. auto. Qed.
```

게다가 증명에서는 `MList` `L` `p`의 정의를 포인터 `p`가 널인지 아닌지에 대한 경우 분석의 형태로 다시 표현해 두는 것도 매우 유용합니다. 이는 `if` `p` `==` `null` `then` `...` `else` `...`라는 프로그래밍 패턴에 대응합니다. `MList` `L` `p`의 이 다른 특성화는 다음을 단언합니다.

* `p`가 널이면 `L`은 비어 있습니다.

* 그렇지 않으면 `L`은 `x::L'`로 분해되고, `p`의 머리 필드에는 `x`가 들어 있으며, `p`의 꼬리 필드에는 포인터 `q`가 들어 있는데, 이 포인터에 대해 `MList` `L'` `q`가 리스트의 꼬리를 기술합니다.

아래에 보인 해당 보조정리는 `If` `P` `then` `X` `else` `Y` 구문을 사용해 진술되어 있는데, 이 구문은 Rocq의 `if` `b` `then` `X` `else` `Y` 구문을 일반화하여 불리언 값 `b` 대신 명제 `P`에 따라 분기할 수 있게 해 줍니다. `If` 구문은 고전 논리를 활용하며 TLC 라이브러리에서 제공됩니다. `case_if` 택틱을 쓰면 `P`가 참인지 거짓인지에 대한 경우 분석을 편리하게 수행할 수 있습니다.

```coq (links := 5)
Lemma MList_if : ∀ (p:loc) (L:list val),
      (MList L p)
  ==> (If p = null
        then \[L = nil]
        else \∃ x q L', \[L = x::L']
             \* (p ~~~> `{ head := x; tail := q}) \* (MList L' q)).
```

이 증명은 다소 기술적이므로 처음 읽을 때는 건너뛰어도 됩니다.

```coq
Proof using. (* 여기를 채우세요 *) Admitted.
```

`MList_if`에서 진술한 함축의 역방향 함축도 참이지만, 필요하지 않으므로 여기서 굳이 증명하지 않는다는 점에 유의하세요. 이 과정의 나머지 부분에서는 `MList`의 정의를 결코 펼치지 않고 `MList_nil`, `MList_cons`, `MList_if`만 가지고 작업합니다. 따라서 Rocq가 원치 않는 단순화를 수행하지 못하도록 `MList`의 정의를 불투명하게 만듭니다.

```coq (links := 6)
Global Opaque MList.
```

## 두 가변 리스트의 제자리 연결
%%%
tag := "Repr-lab56"
number := false
%%%

함수 `append`는 인자 두 개를 받습니다. 하나는 비어 있지 않은 리스트를 가리키는 포인터 `p₁`이고, 다른 하나는 비어 있을 수도 있는 또 다른 리스트를 가리키는 포인터 `p₂`입니다. 이 함수는 첫 번째 리스트의 마지막 셀을 갱신하여 그 꼬리가 `p₂`의 머리 셀을 가리키게 합니다. 이 연산이 끝나면 포인터 `p₁`은 두 입력 리스트를 연결한 것에 해당하는 리스트를 가리킵니다.

```ocaml
let rec append p₁ p₂ =
  if p₁.tail == null
    then p₁.tail <- p₂
    else append p₁.tail p₂
```

```coq (links := 7)
Definition append : val :=
  <{ fix 'f 'p₁ 'p₂ ⇒
       let 'q₁ = 'p₁`.tail in
       let 'b = ('q₁ = null) in
       if 'b
         then 'p₁`.tail := 'p₂
         else 'f 'q₁ 'p₂ }>.
```

append 함수는 아래와 같이 명세되고 검증됩니다. 이 증명 패턴은 리스트를 조작하는 여러 함수의 증명 패턴을 대표하므로, 시간을 들여 이 증명의 모든 단계를 직접 따라가 보는 것이 꼭 필요합니다. 여러 연습문제에서 이와 매우 비슷한 증명 패턴이 필요합니다.

```coq (links := 8)
Lemma triple_append : ∀ (L₁ L₂:list val) (p₁ p₂:loc),
  p₁ ≠ null →
  triple (append p₁ p₂)
    (MList L₁ p₁ \* MList L₂ p₂)
    (fun _ ⇒ MList (L₁++L₂) p₁).
Proof using.
```

TLC 택틱 `introv`는 보조정리 진술에서 이미 이름이 붙은 변수들에 이름을 줄 필요 없이 가설에만 명시적인 이름을 붙일 수 있어 매우 편리합니다.

```coq
  introv N.
```

귀납 원리는 `L₁`의 꼬리에 대한 가설을 제공합니다. 술어 `list_sub` `L₁'` `L₁`은 어떤 `x`에 대해 `L₁`이 `x::L₁'`로 분해됨을 단언합니다.

```coq
  gen p₁. induction_wf IH: list_sub L₁. intros. xwp.
```

증명을 시작하기 위해 `p₁` `≠` `null`이라는 가정을 활용하여 `p₁`의 머리 셀을 드러냅니다.

```coq (links := 9)
  xchange (MList_if p₁). case_if.
```

`xpull`을 사용해 존재 양화된 변수들을 추출합니다. `q₁`은 `p₁`의 꼬리를, `x`는 `L₁`의 머리 원소를, `L₁'`은 `L₁`의 꼬리를 나타내도록 합니다.

```coq
  xpull.
```

`intros` `→` 택틱은 `intros` `E;` `rewrite` `E;` `clear` `E`의 약칭입니다.

```coq
  intros x q₁ L₁' →.
```

그다음 if 문에 대해 추론합니다.

```coq
  xapp. xapp. xif; intros Cq₁.
```

`q₁`이 널이면 `L₁'`은 비어 있습니다.

```coq (links := 10)
  { xchange (MList_if q₁). case_if. xpull.
    intros →.
```

이 경우에는 대입에 대해 추론한 다음 머리 셀을 다시 접습니다. 이를 위해 `xchange` `<-` `MList_cons` 택틱을 활용하는데, 이 택틱은 `xchange` `MList_cons`와 비슷하지만 `MList_cons`가 단언하는 등식을 반대 방향으로 활용합니다.

```coq (links := 11)
    xapp. xchange <- MList_cons.
```

위에서 `xchange` 택틱은 연산을 마친 뒤 좌변이 우변과 일치하므로 목표를 해소합니다. 자세한 과정을 보려면 스크립트의 해당 줄을 `xapp.` `eapply` `himpl_trans.` `xchange` `<-` `MList_cons.` `apply` `himpl_refl.`로 바꿔 보세요.

```coq
    }
```

그렇지 않고 `q₁`이 널이 아니면, 귀납 가설을 사용해 재귀 호출에 대해 추론한 다음 머리 셀을 다시 접습니다.

```coq (links := 12)
  { xapp. xchange <- MList_cons. }
Qed.
```

## 연결 리스트를 위한 스마트 생성자
%%%
tag := "Repr-lab57"
number := false
%%%

다음으로 연결 리스트를 위한 두 스마트 생성자 `mnil`과 `mcons`를 소개합니다. 연산 `mnil()`은 빈 리스트를 만듭니다. 그 구현은 단순히 값 `null`을 반환합니다. 그 명세는 반환값이 `MList` `nil` `p`를 만족하는 포인터 `p`임을 단언합니다. 아래 명세에서 `funloc` `p` `⇒` `H`가 `fun` `(r:val)` `⇒` `\∃` `(p:loc),` `\[r` `=` `val_loc` `p]` `\*` `H`를 나타내는 표기법임을 떠올려 봅시다.

```coq (links := 13)
Definition mnil : val :=
  <{ fun 'u ⇒
       null }>.
```

참고: 이론적으로는 `mnil`을 unit을 인자로 받는 함수가 아니라 상수로 제시할 수도 있습니다. 하지만 다른 모든 예제 프로그램처럼 함수로 보면 프레임워크를 최소한으로 유지하는 데 도움이 됩니다.

```coq (links := 14)
Lemma triple_mnil :
  triple (mnil ())
    \[]
    (funloc p ⇒ MList nil p).
Proof using.
  xwp.
```

우리가 증명해야 하는 것은 빈 사전 조건 아래에서 값 `null`이 사후 조건 `fun` `(r:val)` `⇒` `\∃` `(p:loc),` `\[r` `=` `val_loc` `p]` `\*` `(MList` `nil` `p)`를 만족한다는 것입니다. `xval` 택틱이 보여 주듯이, 이는 사전 조건 `\[]`가 `∃` `p,` `\[null` `=` `val_loc` `p]` `\*` `(MList` `nil` `p))`를 함축함을 증명하는 것과 동치입니다.

```coq
  xval.
```

증명을 마무리하려면 `p`를 `null`로 인스턴스화하고, `MList` `nil` `null`을 무에서 만들어 낼 수 있음을 논증하면 됩니다. `MList` `nil` `null`은 `\[]`와 동치이므로 실제로 그렇습니다. 첫 단계는 이 동치를 `E`라는 이름의 가설 형태로 명시적으로 진술하는 것입니다. `∀` `p,` `MList` `nil` `p` `=` `\[p` `=` `null]`임을 단언하는 보조정리 `MList_nil`을 인스턴스화하면 등식 `MList` `nil` `null` `=` `\[null` `=` `null]`을 얻습니다.

```coq (links := 15)
  generalize (MList_nil null). intros E.
```

그다음 `xchange` `<-` `E`를 호출합니다. 이 택틱은 `null` `=` `null`을 증명하는 대가로 빈 힙 술어 `\[]`를 `MList` `nil` `null`로 바꿔 줍니다.

```coq
  xchange <- E. { auto. }
```

이 단계에서 `xsimpl` 택틱은 `p`를 `null`로 자동으로 인스턴스화할 수 있고, `auto`는 `null` `=` `null`임을 확인합니다.

```coq
   xsimpl. auto.
Qed.
```

위의 증명은 `xchanges` 택틱을 사용하면 크게 줄일 수 있습니다. 이 택틱은 `xchange` `<-` `E` 뒤에 `xsimpl`을 붙인 것의 약칭입니다. 실제로는 한 걸음 더 나아가 `xchanges*` `<-` `E`를 사용하여 `xchanges` `<-` `E` 뒤에 `eauto`까지 호출합니다.

```coq (links := 16)
Lemma triple_mnil' :
  triple (mnil ())
    \[]
    (funloc p ⇒ MList nil p).
Proof using. xwp. xval. xchanges* <- (MList_nil null). Qed.

#[global] Hint Resolve triple_mnil : triple.
```

명세 `triple_mnil`이 `null` 포인터를 어디에서도 언급하지 않는다는 점을 눈여겨보세요. 따라서 이 명세는 가변 리스트가 내부적으로 어떻게 표현되는지에 대한 구현 세부 사항을 추상화합니다.

연산 `mcons` `x` `q`는 머리 필드에 `x`를, 꼬리에 `q`를 담은 새 리스트 셀을 만듭니다. 그 구현은 필드 두 개로 이루어진 새 레코드를 할당하고 초기화합니다. 할당 연산에는 코드에서 `` `{ `` `head` `:=` `'x;` `tail` `:=` `'q` `}`로 적는 할당 구문을 활용합니다. 이 구문은 사실 `val_new_hrecord_2`라는 기본 연산을 나타내는 표기법입니다. 레코드 생성의 세부 사항은 {ref "Records"}[Record] 장에서 설명합니다. 지금 단계에서 그 세부 사항을 이해할 필요는 없습니다.

```coq (links := 17)
Definition mcons : val :=
  <{ fun 'x 'q ⇒
       `{ head := 'x; tail := 'q } }>.
```

연산 `mcons`는 두 가지 명세를 가집니다. 첫 번째 명세는 이 연산이 레코드 힙 술어로 기술되는 레코드를 만들어 낸다고 말합니다.

```coq (links := 18)
Lemma triple_mcons : ∀ x q,
  triple (mcons x q)
    \[]
    (funloc p ⇒ p ~~~> `{ head := x ; tail := q }).
```

이 보조정리를 증명하려면 레코드 할당 연산이 사실은 `val_new_hrecord_2` 호출을 나타내는 표기법임을 알아야 하므로, 이 호출에 대해 추론하기 위해 `triple_new_hrecord_2`라는 라이브러리 보조정리를 호출해야 합니다. (걱정하지 마세요. 이 증명 패턴은 연습문제에 나오지 않습니다!)

```coq (links := 19)
Proof using. xwp. xapp triple_new_hrecord_2; auto. xsimpl*. Qed.
```

두 번째 명세는 `mcons`를 사용해 가변 리스트를 확장할 수 있음을 단언합니다. 이 명세는 인자 `q`에 `Mlist` `q` `L` 꼴의 리스트 표현이 딸려 있다고 가정하고, 함수 `mcons`가 표현 술어 `Mlist` `p` `(x::L)`를 만들어 낸다고 명세합니다. 이 두 번째 명세는 `xchange` 택틱으로 표현 술어 `MList`를 접음으로써 첫 번째 명세로부터 유도할 수 있습니다.

```coq (links := 20)
Lemma triple_mcons' : ∀ L x q,
  triple (mcons x q)
    (MList L q)
    (funloc p ⇒ MList (x::L) p).
Proof using.
  intros. xapp triple_mcons.
  intros p. xchange <- MList_cons. xsimpl*.
Qed.
```

실제로는 이 두 번째 명세가 첫 번째 명세보다 더 자주 유용하므로, 이것을 `xapp`용 데이터베이스에 등록합니다. 필요한 곳에서는 여전히 `xapp` `triple_mcons`를 호출하여 첫 번째 명세를 활용할 수 있습니다.

```coq
#[global] Hint Resolve triple_mcons' : triple.
```

이어지는 내용에서는 가변 리스트에 대한 고전적인 연산 몇 가지를 살펴보는데, 각각은 관용적인 증명 패턴을 하나씩 보여 줍니다.

## 리스트 복사 함수
%%%
tag := "Repr-lab58"
number := false
%%%

함수 `mcopy`는 가변 연결 리스트를 받아서 함수 `mnil`과 `mcons`의 도움을 받아 그 리스트의 독립적인 사본을 만듭니다.

```ocaml
let rec mcopy p =
  if p == null
    then mnil ()
    else mcons (p.head) (mcopy p.tail)
```

```coq (links := 21)
Definition mcopy : val :=
  <{ fix 'f 'p ⇒
       let 'b = ('p = null) in
       if 'b
         then mnil ()
         else
           let 'x = 'p`.head in
           let 'q = 'p`.tail in
           let 'q₂ = ('f 'q) in
           mcons 'x 'q₂ }>.
```

`mcopy`의 사전 조건은 `MList` `L` `p`로 기술되는 연결 리스트를 요구합니다. 사후 조건은 이 함수가 원래 리스트 `MList` `L` `p`에 더해 포인터 `p'`과 `MList` `L` `p'`으로 기술되는 리스트를 반환한다고 단언합니다. 분리 논리곱 기호(스타)가 나타내듯이, 두 리스트는 완전히 서로소이며 서로 독립적입니다.

```coq (links := 22)
Lemma triple_mcopy : ∀ L p,
  triple (mcopy p)
    (MList L p)
    (funloc p' ⇒ (MList L p) \* (MList L p')).
```

증명 구조는 앞의 것들과 비슷합니다. 스크립트를 실행해 보면서 다음 지점들을 찾아보세요. - `mnil`이 `MList` `nil` `p'` 꼴의 빈 리스트를 만들어 내는 곳, - 재귀 호출이 `MList` `L'` `q'` 꼴의 리스트를 만들어 내는 곳, - `mcons`가 `MList` `(x::L')` `p'` 꼴의 리스트를 만들어 내는 곳.

```coq (links := 23)
Proof using.
  intros. gen p. induction_wf IH: list_sub L.
  xwp. xapp. xchange MList_if. xif.
  { intros C.
```

`C`는 단순히 `p` `=` `null`이 아니라 사실은 `val_loc` `p` `=` `val_loc` `null`이라는 점에 유의하세요. `subst`를 호출해도 아무 일도 일어나지 않는 이유가 이 때문입니다. 필요하다면 TLC 택틱인 `inverts` `C`나 `invert` `C`를 사용해 이 등식을 활용하세요. 다만 이 증명에서는 그럴 필요가 없습니다.

```coq (links := 24)
    case_if. (* p ≠ null 인 경우를 자동으로 배제합니다 *)
    xpull. intros E. subst L.
    xapp. xsimpl. { auto. }
    subst. xchange <- MList_nil. auto. }
  { intros C. case_if. (* p = null 인 경우를 자동으로 배제합니다 *)
    xpull. intros x q L' E. subst L.
    xapp. xapp. xapp. intros q'.
    xapp. intros p'.
    xchange <- MList_cons. xsimpl. auto. }
Qed.
```

Rocq 전문가라면 보통 같은 증명 스크립트를 다음과 같이 더 간결하게 작성할 것입니다. 새 이름 대신 토큰 `→`을 주면 즉석에서 치환하라는 뜻이 되고, 택틱 뒤의 별표 토큰은 `eauto` 호출을 뜻한다는 것을 떠올려 봅시다.

```coq (links := 25)
Lemma triple_mcopy' : ∀ L p,
  triple (mcopy p)
    (MList L p)
    (funloc p' ⇒ (MList L p) \* (MList L p')).
Proof using.
  intros. gen p. induction_wf IH: list_sub L.
  xwp. xapp. xchange MList_if. xif; intros C; case_if; xpull.
  { intros →. xapp. xsimpl*. subst. xchange* <- MList_nil. }
  { intros x q L' →. xapp. xapp. xapp. intros q'.
    xapp. intros p'. xchange <- MList_cons. xsimpl*. }
Qed.
```

## 리스트 길이 함수
%%%
tag := "Repr-lab59"
number := false
%%%

함수 `mlength`는 가변 연결 리스트의 길이를 계산합니다.

```ocaml
let rec mlength p =
  if p == null
    then 0
    else 1 + mlength p.tail
```

```coq (links := 26)
Definition mlength : val :=
  <{ fix 'f 'p ⇒
       let 'b = ('p = null) in
       if 'b
         then 0
         else (let 'q = 'p`.tail in
               let 'n = 'f 'q in
               'n + 1) }>.
```

### 연습문제: 별 3개, 표준, 특히 유용 (triple\_mlength)
%%%
tag := "Repr-lab60"
number := false
%%%

함수 `mlength`의 정확성을 증명하세요. 힌트: 리스트 식을 정규화하려면, 특히 `length` `L'` `+` `1` `=` `length` `(x` `::` `L')`을 증명하려면 `rew_list` 택틱을 사용하세요.

```coq (links := 27)
Lemma triple_mlength : ∀ L p,
  triple (mlength p)
    (MList L p)
    (fun r ⇒ \[r = val_int (length L)] \* (MList L p)).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

## 리스트 길이 함수의 다른 구현
%%%
tag := "Repr-lab61"
number := false
%%%

이 절에서는 지금까지 지나온 셀의 개수를 기록하기 위해 보조 참조 셀을 사용하는 `mlength`의 다른 구현을 살펴봅니다. 리스트를 재귀적으로 순회하면서 셀 하나마다 참조의 내용을 한 번씩 증가시킵니다.

```ocaml
let rec listacc c p =
  if p == null
    then ()
    else (incr c; listacc c p.tail)

let mlength' p =
  let c = ref 0 in
  listacc c p;
  !c
```

```coq (links := 28)
Definition acclength : val :=
  <{ fix 'f 'c 'p ⇒
       let 'b = ('p ≠ null) in
       if 'b then
         incr 'c;
         let 'q = 'p`.tail in
         'f 'c 'q
       end }>.

Definition mlength' : val :=
  <{ fun 'p ⇒
       let 'c = ref 0 in
       acclength 'c 'p;
       get_and_free 'c }>.
```

(`get_and_free`는 {ref "Basic"}[Basic] 장에서 정의했음을 떠올려 봅시다.

### 연습문제: 별 3개, 표준, 특히 유용 (triple\_mlength')
%%%
tag := "Repr-lab62"
number := false
%%%

함수 `mlength'`의 정확성을 증명하세요. 힌트: 먼저 재귀 함수 `acclength`의 명세를 표현하는 보조정리 `triple_acclength`를 진술하는 것부터 시작하세요. 정초 귀납법 택틱을 적용하기 전에 적절한 변수들을 반드시 일반화하세요. 그다음 보조 함수 호출에 대해 추론할 때 `xapp` `triple_acclength`를 사용하여 명세 `triple_mlength'`의 증명을 완성하세요. `rew_list`를 사용하면 `length` `(x` `::` `L')`을 `length` `L'` `+` `1`로 단순화할 수 있고, `math`를 사용하면 `(n` `+` `1)` `+` `m` `=` `n` `+` `(m` `+` `1)` 같은 산술 등식을 증명할 수 있음을 떠올려 봅시다.

```coq (links := 29)
(* 여기를 채우세요 *)

Lemma triple_mlength' : ∀ L p,
  triple (mlength' p)
    (MList L p)
    (fun r ⇒ \[r = val_int (length L)] \* (MList L p)).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

## 리스트 해제 함수
%%%
tag := "Repr-lab63"
number := false
%%%

연산 `mfree`는 주어진 리스트의 모든 셀을 해제합니다. 각 셀은 기본 연산 `delete`로 해제할 수 있는 레코드로 이루어져 있습니다. 리스트 해제는 리스트를 재귀적으로 순회하면서, 각 셀의 꼬리 포인터를 읽은 뒤 그 셀에 대해 `delete`를 호출하는 방식으로 구현됩니다.

```ocaml
let rec mfree p =
  if p != null then begin
    let q = p.tail in
    delete p;
    mfree q
  end
```

```coq (links := 30)
Definition mfree : val :=
  <{ fix 'f 'p ⇒
       let 'b = ('p ≠ null) in
       if 'b then
         let 'q = 'p`.tail in
         delete 'p;
         'f 'q
       end }>.
```

`mfree`의 사전 조건은 리스트 전체 `MList` `L` `p`를 요구합니다. 사후 조건은 비어 있습니다. 리스트 전체가 파괴되기 때문입니다.

### 연습문제: 별 3개, 표준, 특히 유용 (Triple\_mfree)
%%%
tag := "Repr-lab64"
number := false
%%%

함수 `mfree`를 검증하세요.

```coq (links := 31)
Lemma triple_mfree : ∀ L p,
  triple (mfree p)
    (MList L p)
    (fun _ ⇒ \[]).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

## 리스트 제자리 뒤집기 함수
%%%
tag := "Repr-lab65"
number := false
%%%

함수 `mrev`는 가변 리스트를 가리키는 포인터를 인자로 받아, 뒤집힌 리스트, 즉 원소들이 역순으로 놓인 리스트를 가리키는 포인터를 반환합니다. 출력 리스트를 구성할 때 입력 리스트의 셀들을 재사용하므로, 이 연산을 "제자리(in place)" 연산이라고 합니다.

```ocaml
let rec mrev_aux p₁ p₂ =
  if p₂ == null
    then p₁
    else (let p₃ = p₂.tail in
          p₂.tail <- p₁;
          mrev_aux p₂ p₃)

let mrev p =
  mrev_aux null p
```

```coq (links := 32)
Definition mrev_aux : val :=
  <{ fix 'f 'p₁ 'p₂ ⇒
       let 'b = ('p₂ = null) in
       if 'b
         then 'p₁
         else (
           let 'p₃ = 'p₂`.tail in
           'p₂`.tail := 'p₁;
           'f 'p₂ 'p₃) }>.

Definition mrev : val :=
  <{ fun 'p ⇒
       mrev_aux null 'p }>.
```

### 연습문제: 별 4개, 표준, 선택 (triple\_mrev)
%%%
tag := "Repr-lab66"
number := false
%%%

함수 `mrev_aux`와 `mrev`의 정확성을 증명하세요. 힌트: 여기서도 먼저 재귀 함수 `mrev_aux`의 명세를 표현하는 보조정리 `triple_mrev_aux`를 진술하는 것부터 시작하세요. 정초 귀납법 택틱을 적용하기 전에 적절한 변수들을 반드시 일반화하세요.

그다음 `xapp` `triple_mrev_aux`를 사용하여 `triple_mrev`의 증명을 완성하세요. 힌트: `triple_mrev`에서는 `xchange` `<-` `(MList_nil` `null)`을 사용해 빈 리스트를 무에서 만들어 내야 합니다. 또한 `xsimpl` 전에 반드시 `rew_list`를 호출하세요. 그렇지 않으면 `xsimpl`이 올바른 존재 변수를 추측하지 못할 수도 있습니다. `H₁` `==>` `(\∃` `x,` `H₂)` 꼴의 목표 안에서 증인 `x`를 직접 지정하고 싶다면 `xsimpl` `v` 구문을 사용할 수도 있습니다.

```coq (links := 33)
(* 여기를 채우세요 *)

Lemma triple_mrev : ∀ L p,
  triple (mrev p)
    (MList L p)
    (funloc q ⇒ MList (rev L) q).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

# 더 자세히
%%%
tag := "Repr-lab67"
file := "More-Details"
number := false
%%%

이 장의 나머지 부분에서는 더 고급 자료 구조와 알고리즘의 형식적 검증을 제시합니다. 이 책의 나머지 장들에서는 지금까지 사용해 온 프로그램 검증 프레임워크를 어떻게 구축하는지 설명합니다.

이 두 측면은 서로 완전히 독립적입니다. 따라서 시간이 있고 프로그램 검증의 실용적인 측면에 관심이 있다면 다음으로 넘어가기 전에 이 장을 끝까지 마치는 것이 좋습니다. 반면 분리 논리의 구축 과정에 어서 뛰어들고 싶다면 안심하고 다음 장으로 넘어갔다가 나중에 이 장으로 돌아와도 됩니다.

## 리스트와 크기로 표현한 스택
%%%
tag := "Repr-lab68"
number := false
%%%

```coq (links := 34)
Module SizedStack.
```

이 절에서는 스택의 크기에 상수 시간에 접근할 수 있는 가변 스택의 구현을 살펴봅니다. 이 스택 구조는 가변 연결 리스트를 가리키는 포인터와 그 리스트의 길이를 기록하는 정수를 저장하는, 필드 두 개짜리 레코드로 이루어집니다. 구현에는 빈 스택을 할당하는 함수 `create`, 크기를 읽는 함수 `sizeof`, 그리고 스택의 맨 위를 조작하는 함수 `push`, `top`, `pop`이 포함됩니다.

```ocaml
type 'a stack = {
  data : 'a list;
  size : int }

let create () =
  { data = null;
    size = 0 }

let sizeof s =
  s.size

let push p x =
  s.data <- mcons x s.data;
  s.size <- s.size + 1

let top s =
  let p = s.data in
  p.head

let pop s =
  let p = s.data in
  let x = p.head in
  let q = p.tail in
  delete p;
  s.data <- q in
  s.size <- s.size - 1;
  x
```

상수 `data`와 `size`는 타입 `'a` `stack`의 레코드 필드를 가리키는 식별자로 도입됩니다.

```coq (links := 35)
Definition data : field := 0%nat.
Definition size : field := 1%nat.
```

스택의 표현 술어는 `Stack` `L` `s` 꼴이며, 여기서 `s`는 스택을 기술하는 레코드의 위치를, `L`은 스택에 저장된 항목들의 리스트를 나타냅니다. 바탕이 되는 가변 리스트는 `MList` `L` `p`로 기술되는데, 여기서 `p`는 레코드의 첫 번째 필드에 저장된 위치 `p`입니다. `Stack`의 정의는 다음과 같습니다.

```coq (links := 36)
Definition Stack (L:list val) (s:loc) : hprop :=
  \∃ p, s ~~~>`{ data := p; size := length L } \* (MList L p).
```

술어 `Stack`이 가변 리스트의 위치를 드러내지 않는다는 점을 눈여겨보세요. 이 위치는 정의 안에서 존재 양화되어 있습니다. 또한 스택의 크기도 드러내지 않는데, 이 값은 `length` `L`로부터 얻을 수 있기 때문입니다. `create`와 `sizeof`의 명세와 검증부터 시작해 봅시다.

```coq (links := 37)
Definition create : val :=
  <{ fun 'u ⇒
      `{ data := null; size := 0 } }>.

Lemma triple_create :
  triple (create ())
    \[]
    (funloc s ⇒ Stack nil s).
Proof using.
  xwp. xapp triple_new_hrecord_2; auto. intros s.
  unfold Stack. xsimpl*. xchange* <- (MList_nil null).
Qed.
```

`sizeof` 연산은 스택의 `size` 필드의 내용을 반환합니다.

```coq (links := 38)
Definition sizeof : val :=
  <{ fun 'p ⇒
      'p`.size }>.

Lemma triple_sizeof : ∀ L s,
  triple (sizeof s)
    (Stack L s)
    (fun r ⇒ \[r = length L] \* Stack L s).
Proof using.
  xwp. unfold Stack. xpull. intros p. xapp. xsimpl*.
Qed.
```

`push` 연산은 리스트의 머리 쪽을 확장하고 크기 필드를 증가시킵니다.

```coq (links := 39)
Definition push : val :=
  <{ fun 's 'x ⇒
       let 'p = 's`.data in
       let 'p₂ = mcons 'x 'p in
       's`.data := 'p₂;
       let 'n = 's`.size in
       let 'n₂ = 'n + 1 in
       's`.size := 'n₂ }>.
```

### 연습문제: 별 3개, 표준, 특히 유용 (triple\_push)
%%%
tag := "Repr-lab69"
number := false
%%%

`push` 연산에 대한 다음 명세를 증명하세요.

```coq (links := 40)
Lemma triple_push : ∀ L s x,
  triple (push s x)
    (Stack L s)
    (fun u ⇒ Stack (x::L) s).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

`pop` 연산은 리스트 머리에 있는 원소를 꺼내고, `data` 필드를 리스트의 꼬리로 갱신하며, 크기 필드를 감소시킵니다.

```coq (links := 41)
Definition pop : val :=
  <{ fun 's ⇒
       let 'p = 's`.data in
       let 'x = 'p`.head in
       let 'p₂ = 'p`.tail in
       delete 'p;
       's`.data := 'p₂;
       let 'n = 's`.size in
       let 'n₂ = 'n - 1 in
       's`.size := 'n₂;
       'x }>.
```

### 연습문제: 별 4개, 표준, 특히 유용 (triple\_pop)
%%%
tag := "Repr-lab70"
number := false
%%%

`pop` 연산에 대한 다음 명세를 증명하세요. 힌트: 위의 증명들에서처럼 `Stack`의 정의를 펼쳐야 하고, 어느 시점에서는 `L`을 destruct하고 싶어질 것입니다.

```coq (links := 42)
Lemma triple_pop : ∀ L s,
  L ≠ nil →
  triple (pop s)
    (Stack L s)
    (fun x ⇒ \∃ L', \[L = x::L'] \* Stack L' s).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

`top` 연산은 리스트 머리에 있는 원소를 꺼냅니다.

```coq (links := 43)
Definition top : val :=
  <{ fun 's ⇒
       let 'p = 's`.data in
       'p`.head }>.
```

### 연습문제: 별 2개, 표준, 선택 (triple\_top)
%%%
tag := "Repr-lab71"
number := false
%%%

`top` 연산에 대한 다음 명세를 증명하세요.

```coq (links := 44)
Lemma triple_top : ∀ L s,
  L ≠ nil →
  triple (top s)
    (Stack L s)
    (fun x ⇒ \∃ L', \[L = x::L'] \* Stack L s).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 45)
End SizedStack.
```

## 트리 표현 술어 `MTree`의 형식화
%%%
tag := "Repr-lab72"
number := false
%%%

이 절에서는 연결 리스트에 대해 제시한 아이디어를 노드에 정수 값을 저장하는 이진 트리로 일반화합니다. 가변 리스트를 Rocq의 순수 함수형 리스트를 기준으로 명세했던 것처럼, 가변 이진 트리는 Rocq 트리를 기준으로 명세합니다.

타입 `tree`에 대한 다음 귀납적 정의를 생각해 봅시다. 리프는 생성자 `Leaf`로 표현하고, 노드는 `Node` `n` `T₁` `T₂` 꼴을 띠는데, 여기서 `n`은 정수이고 `T₁`과 `T₂`는 그 노드의 두 하위 트리입니다.

```coq (links := 46)
Inductive tree : Type :=
  | Leaf : tree
  | Node : int → tree → tree → tree.

Implicit Types T : tree.
```

가변 트리를 조작하는 프로그램에서 빈 트리는 `null` 포인터로 표현하고, 노드는 메모리에서 셀 세 개짜리 레코드로 표현합니다. 첫 번째 필드 "item"은 정수를 저장합니다. 나머지 두 필드 "left"와 "right"는 각각 왼쪽 하위 트리와 오른쪽 하위 트리를 가리키는 포인터를 저장합니다.

```coq (links := 47)
Definition item : field := 0%nat.
Definition left : field := 1%nat.
Definition right : field := 2%nat.
```

힙 술어 `p` ``~~~>`{`` `item` `:=` `n;` `left` `:=` `p₁;` `right` `:=` `p₂` `}`는 위치 `p`에 할당되어 정수 `n`과 두 포인터 `p₁`, `p₂`를 저장하는 레코드를 기술합니다.

`hprop` 타입의 표현 술어 `MTree` `T` `p`는 위치 `p`에 루트가 있는 가변 트리 구조가 논리적 트리 `T`를 나타낸다고 단언합니다. 이 술어는 `T`의 구조에 대해 재귀적으로 정의됩니다.

* `T`가 `Leaf`이면 `p`는 널 포인터입니다.

* `T`가 노드 `Node` `n` `T₁` `T₂`이면 `p`는 널이 아니고, 위치 `p`에는 필드 내용이 `n`, `p₁`, `p₂`인 레코드가 있으며, `MTree` `T₁` `p₁`과 `MTree` `T₂` `p₂`가 두 하위 트리를 기술합니다.

```coq (links := 48)
Fixpoint MTree (T:tree) (p:loc) : hprop :=
  match T with
  | Leaf ⇒ \[p = null]
  | Node n T₁ T₂ ⇒ \∃ p₁ p₂,
         (p ~~~>`{ item := n; left := p₁; right := p₂ })
      \* (MTree T₁ p₁)
      \* (MTree T₂ p₂)
  end.
```

## `MTree`의 다른 특성화
%%%
tag := "Repr-lab73"
number := false
%%%

`MList`의 경우와 마찬가지로, `MTree`의 정의를 바꿔 말하는 보조정리 세 개를 진술해 두면 증명에 매우 유용합니다. 처음 두 보조정리는 리프와 노드에 대한 접기/펼치기 규칙에 해당합니다.

```coq (links := 49)
Lemma MTree_Leaf : ∀ p,
  (MTree Leaf p) = \[p = null].
Proof using. auto. Qed.

Lemma MTree_Node : ∀ p n T₁ T₂,
  (MTree (Node n T₁ T₂) p) =
  \∃ p₁ p₂,
       (p ~~~>`{ item := n; left := p₁; right := p₂ })
    \* (MTree T₁ p₁) \* (MTree T₂ p₂).
Proof using. auto. Qed.
```

세 번째 보조정리는 `p`가 널 포인터인지 아닌지에 대한 경우 분석을 사용해 `MTree` `T` `p`를 다시 표현합니다. 이 표현은 트리를 다루는 함수의 코드에서 흔히 수행하는 경우 분석과 맞아떨어집니다.

```coq (links := 50)
Lemma MTree_if : ∀ (p:loc) (T:tree),
      (MTree T p)
  ==> (If p = null
        then \[T = Leaf]
        else \∃ n p₁ p₂ T₁ T₂, \[T = Node n T₁ T₂]
             \* (p ~~~>`{ item := n; left := p₁; right := p₂ })
             \* (MTree T₁ p₁) \* (MTree T₂ p₂)).
Proof using.
  intros. destruct T as [|n T₁ T₂].
  { xchange MTree_Leaf. intros M. case_if. xsimpl*. }
  { xchange MTree_Node. intros p₁ p₂.
    xchange hrecord_not_null. intros N. case_if. xsimpl*. }
Qed.
```

이 시점부터는 `Mtree`의 정의를 더 이상 펼칠 필요가 없으므로 불투명하게 만듭니다.

```coq (links := 51)
Opaque MTree.
```

## `MTree`를 위한 추가 도구
%%%
tag := "Repr-lab74"
number := false
%%%

트리에 대한 재귀 함수를 추론할 때는 "직속 하위 트리"에 연관된 정초 순서를 활용하면 유용합니다. 구체적으로, `tree_sub` `T₁` `T`는 트리 `T₁`이 트리 `T`의 왼쪽 또는 오른쪽 하위 트리임을 단언합니다. 이 순서는 `induction_wf` `IH:` `tree_sub` `T` 택틱을 사용해 트리에 대한 재귀 함수를 검증할 때 활용할 수 있습니다. 관계 `tree_sub`는 다음과 같이 정의됩니다.

```coq (links := 52)
Inductive tree_sub : binary (tree) :=
  | tree_sub_1 : ∀ n T₁ T₂,
      tree_sub T₁ (Node n T₁ T₂)
  | tree_sub_2 : ∀ n T₁ T₂,
      tree_sub T₂ (Node n T₁ T₂).

Lemma tree_sub_wf : wf tree_sub.
Proof using.
  intros T. induction T; constructor; intros t' H; inversions¬H.
Qed.

#[global] Hint Resolve tree_sub_wf : wf.
```

새 트리 노드를 필드 세 개짜리 레코드로 할당하기 위해 연산 `mnode` `n` `p₁` `p₂`를 도입하며, 이 연산은 다음과 같이 정의되고 명세됩니다.

```coq (links := 53)
Definition mnode : val :=
  val_new_hrecord_3 item left right.
```

`mnode`의 첫 번째 명세는 레코드의 할당을 기술합니다.

```coq (links := 54)
Lemma triple_mnode : ∀ n p₁ p₂,
  triple (mnode n p₁ p₂)
    \[]
    (funloc p ⇒ p ~~~> `{ item := n ; left := p₁ ; right := p₂ }).
Proof using. intros. apply triple_new_hrecord_3; auto. Qed.
```

첫 번째 명세로부터 유도되는 두 번째 명세는, 위치 `p₁`과 `p₂`에 있는 두 하위 트리 `T₁`과 `T₂`가 주어지면 연산 `mnode` `n` `p₁` `p₂`가 새 위치 `p`에 `Mtree` `[Node` `n` `T₁` `T₂]` `p`로 기술되는 트리를 만든다고 단언합니다. 첫 번째 명세와 비교하여, 이 두 번째 명세는 두 하위 트리의 "소유권을 이전한다"고 합니다.

### 연습문제: 별 2개, 표준, 선택 (triple\_mnode')
%%%
tag := "Repr-lab75"
number := false
%%%

노드 할당에 대한 명세 `triple_mnode'`을 증명하세요. 이 명세는 앞의 명세 `triple_mnode`를 정제한 것이므로, 증명은 `xapp` `triple_mnode`로 시작해야 합니다.

```coq (links := 55)
Lemma triple_mnode' : ∀ T₁ T₂ n p₁ p₂,
  triple (mnode n p₁ p₂)
    (MTree T₁ p₁ \* MTree T₂ p₂)
    (funloc p ⇒ MTree (Node n T₁ T₂) p).
Proof using. (* 여기를 채우세요 *) Admitted.

#[global] Hint Resolve triple_mnode' : triple.
☐
```

`mnil`에 대해 했던 것과 비슷하게, `null` 포인터를 반환하는 함수 `mleaf`를 구현하고 그에 대한 명세를 `MTree`로 유도할 수도 있습니다. 그 대신 다음 예제들을 통해 트리를 조작하는 코드에 나타나는 `null`에 대해 `xchange` `<-` `(MTree_Leaf` `null)`을 직접 사용하여 곧바로 추론하는 방법을 살펴보겠습니다.

## 트리의 깊은 복사
%%%
tag := "Repr-lab76"
number := false
%%%

연산 `tree_copy`는 가변 트리를 가리키는 포인터 `p`를 인자로 받아 그 트리의 새 사본을 반환합니다. 이 연산은 리스트에 대한 함수 `mcopy`와 비슷한 방식으로 정의됩니다.

```ocaml
let rec tree_copy p =
  if p = null
    then null
    else mnode p.item (tree_copy p.left) (tree_copy p.right)
```

```coq (links := 56)
Definition tree_copy :=
  <{ fix 'f 'p ⇒
       let 'b = ('p = null) in
       if 'b then null else (
         let 'n = 'p`.item in
         let 'p₁ = 'p`.left in
         let 'p₂ = 'p`.right in
         let 'q₁ = 'f 'p₁ in
         let 'q₂ = 'f 'p₂ in
         mnode 'n 'q₁ 'q₂
      ) }>.
```

### 연습문제: 별 3개, 표준, 특히 유용 (triple\_tree\_copy)
%%%
tag := "Repr-lab77"
number := false
%%%

`tree_copy`의 명세를 증명하세요. 힌트: `xchange` `<-` `(MTree_Leaf` `null)`을 두 번 사용해야 합니다.

```coq (links := 57)
Lemma triple_tree_copy : ∀ p T,
  triple (tree_copy p)
    (MTree T p)
    (funloc q ⇒ (MTree T p) \* (MTree T q)).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

## 트리 항목의 합 계산
%%%
tag := "Repr-lab78"
number := false
%%%

연산 `mtreesum`은 가변 트리의 위치 `p`를 인자로 받아, 그 트리의 노드들에 저장된 모든 정수의 합을 반환합니다. 구현은 트리를 순회하면서, 지금까지 방문한 모든 항목의 합을 유지하기 위해 보조 참조 셀을 사용합니다.

```ocaml
let rec treeacc c p =
  if p ≠ null then (
    c := !c + p.item;
    treeacc c p.left;
    treeacc c p.right)

let mtreesum p =
  let c = ref 0 in
  treeacc c p;
  !c
```

```coq (links := 58)
Definition treeacc : val :=
  <{ fix 'f 'c 'p ⇒
       let 'b = ('p ≠ null) in
       if 'b then
         let 'm = ! 'c in
         let 'x = 'p`.item in
         let 'm₂ = 'm + 'x in
         'c := 'm₂;
         let 'p₁ = 'p`.left in
         'f 'c 'p₁;
         let 'p₂ = 'p`.right in
         'f 'c 'p₂
       end }>.

Definition mtreesum : val :=
  <{ fun 'p ⇒
       let 'c = ref 0 in
       treeacc 'c 'p;
       get_and_free 'c }>.
```

`mtreesum`의 명세는 논리적 트리에 저장된 노드 항목들의 합을 계산하는 Rocq 함수 `treesum`을 사용해 표현됩니다. 이 연산은 트리에 대한 재귀로 정의됩니다.

```coq (links := 59)
Fixpoint treesum (T:tree) : int :=
  match T with
  | Leaf ⇒ 0
  | Node n T₁ T₂ ⇒ n + treesum T₁ + treesum T₂
  end.
```

### 연습문제: 별 4개, 표준, 선택 (triple\_mtreesum)
%%%
tag := "Repr-lab79"
number := false
%%%

함수 `mtreesum`의 정확성을 증명하세요. 힌트: 먼저 명세 보조정리 `triple_treeacc`를 진술하고 증명하세요.

```coq (links := 60)
(* 여기를 채우세요 *)

Lemma triple_mtreesum : ∀ T p,
  triple (mtreesum p)
    (MTree T p)
    (fun r ⇒ \[r = treesum T] \* (MTree T p)).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

## 지역 상태를 가진 카운터 함수의 검증
%%%
tag := "Repr-lab80"
number := false
%%%

이 절에서는 내부 가변 상태를 가진 카운터 함수의 검증을 다룹니다. 카운터 함수 `f`는 호출될 때마다 다음 정수를 반환하는 함수입니다. 구체적으로, `f()`의 첫 번째 호출은 `1`을, 두 번째 호출은 `2`를, 세 번째 호출은 `3`을 반환하는 식입니다.

카운터 함수는 카운터가 마지막으로 반환한 정수를 저장하는 참조 셀 `p`를 사용해 구현할 수 있습니다. 처음에 셀의 내용은 0입니다. 카운터 함수가 호출될 때마다 내용이 1만큼 증가하고, 증가한 새 내용 값이 호출자에게 반환됩니다.

함수 `create_counter`는 새 카운터 함수를 만들어 냅니다. 구체적으로, `create_counter()`는 이전에 존재하던 다른 어떤 카운터 함수와도 독립적인 카운터 함수 `f`를 반환합니다.

```ocaml
let create_counter () =
   let p = ref 0 in
   (fun () → (incr p; !p))
```

```coq (links := 61)
Definition create_counter : val :=
  <{ fun 'u ⇒
       let 'p = ref 0 in
       (fun_ 'u ⇒ (incr 'p; !'p)) }>.
```

이 절에서는 카운터 함수에 대한 명세 두 가지를 제시합니다. 첫 번째 명세는 가장 직접적이지만 참조 셀의 존재를 드러내므로 카운터 함수의 구현 세부 사항을 노출합니다. 두 번째 명세는 더 추상적이어서, 추상 표현 술어를 사용해 카운터의 내부 표현을 클라이언트에게 감춥니다.

단순하고 직접적인 명세부터 시작해 봅시다. 명제 `CounterSpec` `f` `p`는 `f`가 내부 상태를 위치 `p`의 참조 셀에 저장하는 카운터 함수 `f`임을 단언합니다. 따라서 상태 `p` `~~>` `m`에서 `f`를 호출하면 상태가 `p` `~~>` `(m+1)`로 갱신되고 출력 값 `m+1`이 만들어집니다.

```coq (links := 62)
Definition CounterSpec (f:val) (p:loc) : Prop :=
  ∀ m, triple (f ())
                    (p ~~> m)
                    (fun r ⇒ \[r = m+1] \* p ~~> (m+1)).

Implicit Type f : val.
```

함수 `create_counter`는 새 카운터를 만듭니다. 그 사전 조건은 비어 있습니다. 그 사후 조건은 반환되는 함수 `f`가 `CounterSpec` `f` `p`를 만족하고, 출력 상태에 어떤 존재 양화된 위치 `p`에 대한 셀 `p` `~~>` `0`이 들어 있다고 단언합니다.

```coq (links := 63)
Lemma triple_create_counter :
  triple (create_counter ())
    \[]
    (fun f ⇒ \∃ p, (p ~~> 0) \* \[CounterSpec f p]).
```

위의 삼중쌍에 나타나는 사후 조건이 `CounterSpec`을 참조하고, 이것 자체가 다시 삼중쌍을 포함한다는 점을 눈여겨보세요. 다시 말해 삼중쌍 안에 또 다른 삼중쌍이 중첩되어 나타납니다. 전문 용어로 말하면, 우리는 "삼중쌍의 비서술성(impredicativity)"을 활용하고 있으며, 이 성질은 Rocq 논리의 "술어의 비서술성"의 귀결로 성립합니다.

이 증명에서는 지역 함수 정의에 대해 추론하기 위한 `xfun`이라는 새 택틱을 사용합니다. 여기서 `xfun`은 `f`의 코드를 명세하는 가설 `Hf`를 제공합니다. 이 가설은 `∀` `v` `H'` `Q',` `(PRE` `H'` `CODE` `B` `POST` `Q')` `→` `triple` `(f` `v)` `H'` `Q'` 꼴인데, 여기서 `B`는 함수 `f`의 본문 코드를 인자 `v`로 인스턴스화한 것을 나타내고, `H'`과 `Q'`은 임의의 사전 조건과 사후 조건을 나타냅니다. 이 가정을 활용하면 사용자는 이후에 `f`의 코드에 대해 추론함으로써 지역 함수 `f`에 대한 삼중쌍을 유도할 수 있는데, 이는 최상위 함수에 대해 추론하기 위해 `xwp`를 호출할 때와 정확히 같은 방식입니다.

```coq
Proof using.
  xwp. xapp. intros p.
  xfun. intros f Hf.
  xsimpl.
  { intros m.
    (* 함수 f 호출에 대해 추론하려면 Hf를 활용하면 되는데, apply Hf를 호출하여
       명시적으로 활용하거나 xapp을 호출하여 자동으로 활용할 수 있습니다. *)
    xapp.
    xapp. xapp. xsimpl. auto. }
Qed.
```

이제 더 추상적인 명세를 소개하는 단계로 넘어가 봅시다. 이 명세의 목적은 카운터 함수의 내부 상태를 표현하는 데 쓰이는 참조 셀의 존재를 클라이언트에게 감추는 것입니다. 이를 위해 힙 술어 `IsCounter` `f` `n`을 도입하는데, 이 술어는 함수 `f`, 그 함수의 현재 값 `n`, 그리고 이 함수의 구현에 관여하는 메모리 상태 조각을 서로 연관 짓습니다. 이 메모리 조각은 `CounterSpec` `f` `p`가 성립하는 어떤 위치 `p`에 대해 `p` `~~>` `n` 꼴입니다.

```coq (links := 64)
Definition IsCounter (f:val) (n:int) : hprop :=
  \∃ p, p ~~> n \* \[CounterSpec f p].
```

`IsCounter`를 사용하면, 출력 함수 `f`가 힙 술어 `IsCounter` `f` `0`으로 기술된다고 단언하는 사후 조건을 써서 `create_counter`의 명세를 다시 표현할 수 있습니다.

```coq (links := 65)
Lemma triple_create_counter_abstract :
  triple (create_counter ())
    \[]
    (fun f ⇒ IsCounter f 0).
```

이 보조정리는 사후 조건에서 참조 셀 `p`를 더 이상 명시적으로 언급하지 않는다는 점만 빼면 `triple_create_counter`와 같습니다. 다시 말해 카운터가 내부적으로 사용하는 참조 셀 `p`의 주소가 사용자에게 감춰집니다.

```coq (links := 66)
Proof using. unfold IsCounter. apply triple_create_counter. Qed.
```

다음으로 카운터 함수 호출의 명세를 다시 표현합니다. `IsCounter` `f` `n`을 만족하는 상태에서 `f()`를 호출하면 `IsCounter` `f` `(n+1)`을 만족하는 상태가 만들어지고 `n+1`이 반환됩니다.

### 연습문제: 별 4개, 표준, 특히 유용 (triple\_apply\_counter\_abstract)
%%%
tag := "Repr-lab81"
number := false
%%%

카운터 함수에 대한 추상 명세를 증명하세요. 증명은 `xtriple` 택틱으로 시작해서 목표를 다른 x-택틱을 호출할 수 있는 형태로 바꿔야 합니다. 그다음 `xpull`을 사용해 사전 조건에서 사실들을 추출하세요.

```coq (links := 67)
Lemma triple_apply_counter_abstract : ∀ f n,
  triple (f ())
    (IsCounter f n)
    (fun r ⇒ \[r = n+1] \* (IsCounter f (n+1))).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 68)
Opaque IsCounter.
```

마지막으로 클라이언트가 카운터 함수를 어떻게 다룰 수 있는지 보여 봅시다.

```ocaml
let test_counter () =
   let c₁ = create_counter () in
   let c₂ = create_counter () in
   let n₁ = c₁() in
   let n₂ = c₂() in
   let n₃ = c₁() in
   n₂ + n₃
```

```coq (links := 69)
Definition test_counter : val :=
  <{ fun 'u ⇒
       let 'c₁ = create_counter () in
       let 'c₂ = create_counter () in
       let 'n₁ = 'c₁ () in
       let 'n₂ = 'c₂ () in
       let 'n₃ = 'c₁ () in
       'n₂ + 'n₃ }>.
```

### 연습문제: 별 2개, 표준, 선택 (triple\_test\_counter)
%%%
tag := "Repr-lab82"
number := false
%%%

추상 카운터를 조작하는 예제 함수를 증명하세요. 아래 명세에서 힙 술어 `\∃` `H,` `H`는 두 카운터에 해당하는데, 지금으로서는 이들을 해제할 방법이 없습니다. 가비지 컬렉션에 필요한 메커니즘은 나중에 {ref "Affine"}[Affine] 장에서 소개합니다.

힌트: 명세를 적용하려면 `xapp` `triple_create_counter_abstract`와 `xapp` `triple_apply_counter_abstract`를 사용하세요.

```coq (links := 70)
Lemma triple_test_counter :
  triple (test_counter ())
    \[]
    (fun r ⇒ \[r = 3] \* (\∃ H, H)).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

# 선택 자료
%%%
tag := "Repr-lab83"
file := "Optional-Material"
number := false
%%%

고차 함수, 그리고 고차 함수와 가변 상태 사이의 상호 작용을 검증하는 일은 분리 논리가 도입되기 전까지 엄청나게 어려운 과제였습니다. 이 장의 나머지 부분에서는 명령형 고차 프로그램에 대해 어떻게 추론하는지 보여 줍니다.

## 고차 반복 연산자의 명세
%%%
tag := "Repr-lab84"
number := false
%%%

고차 반복자 `repeat`를 생각해 봅시다. `repeat` `f` `n`을 호출하면 `f()` 호출을 `n`번 실행합니다.

```ocaml
let rec repeat f n =
  if n > 0 then (f(); repeat f (n-1))
```

```coq (links := 71)
Definition repeat : val :=
  <{ fix 'g 'f 'n ⇒
       let 'b = ('n > 0) in
       if 'b then
         'f ();
         let 'n₂ = 'n - 1 in
         'g 'f 'n₂
       end }>.
```

단순하게 하기 위해 지금은 `n` `≥` `0`이라고 가정합시다. `repeat` `n` `f`의 명세는 `f`의 연속된 두 호출 사이의 상태를 기술하는 불변식 `I`를 사용해 표현할 수 있습니다. 초기 상태는 `I` `0`을 만족한다고 가정합니다. 또한 `0`(포함)부터 `n`(제외)까지 범위의 모든 인덱스 `i`에 대해, `I` `i`를 만족하는 상태에서 `f()` 호출을 실행할 수 있고 그 결과 `I` `(i+1)`을 만족하는 상태가 만들어진다고 가정합니다. 아래 명세는 이 두 가정 아래에서 `f()`를 `n`번 호출한 뒤의 최종 상태가 `I` `n`을 만족한다고 단언합니다. 명세는 다음과 같은 꼴입니다.

```coq
n ≥ 0 →
Hypothesis_on_f →
triple (repeat f n)
  (I 0)
  (fun u ⇒ I n)
```

여기서 `Hypothesis_on_f`는 다음 명세를 나타내는 명제입니다.

```coq
∀ i,
0 ≤ i < n →
triple (f ())
  (I i)
  (fun u ⇒ I (i+1))
```

따라서 `repeat` `n` `f`의 완전한 명세는 아래와 같습니다.

```coq (links := 72)
Lemma triple_repeat : ∀ (I:int→hprop) (f:val) (n:int),
  n ≥ 0 →
  (∀ i, 0 ≤ i < n →
    triple (f ())
      (I i)
      (fun u ⇒ I (i+1))) →
  triple (repeat f n)
    (I 0)
    (fun u ⇒ I n).
Proof using.
  introv Hn Hf.
```

이 명세를 확립하기 위해, `0`과 `n` 사이(양 끝 포함)의 임의의 `m` 값에 대해 수행할 반복이 `m`번 남아 있는 경우를 포괄하는 일반화된 명세에 대해 귀납법에 의한 증명을 수행합니다.

```coq
∀ m, 0 ≤ m ≤ n →
triple (repeat f m)
  (I (n-m))
  (fun u ⇒ I n))
```

일반화된 명세가 `triple_repeat`의 진술을 함축함을 보이기 위해, `cut`의 변형인 TLC 택틱 `cuts`를 사용합니다.

```coq (links := 73)
  cuts G: (∀ m, 0 ≤ m ≤ n →
    triple (repeat f m)
      (I (n-m))
      (fun u ⇒ I n)).
  { replace 0 with (n - n). { eapply G. math. } { math. } }
```

그다음 귀납법에 의한 증명을 수행합니다. 실행 도중에 `m`의 값은 한 단계씩 감소하여 `0`까지 내려갑니다.

```coq
  intros m. induction_wf IH: (downto 0) m. intros Hm.
  xwp. xapp. xif; intros C.
```

`f` 호출에 대해 추론합니다

```coq
  { xapp. { math. } xapp.
```

다음으로 재귀 호출에 대해 추론합니다.

```coq
    xapp. { math. } { math. }
```

산술 등식 하나를 활용해야 합니다. 이를 위해 `math_rewrite`를 사용하는데, 이는 `math` 택틱으로 증명한 등식을 단언한 뒤 곧바로 그 등식으로 `rewrite`를 호출해 주는 편리한 TLC 택틱입니다.

```coq (links := 74)
    math_rewrite ((n - m) + 1 = n - (m - 1)). xsimpl. }
```

마지막으로 `m`이 0에 도달하면 `I` `n`을 얻는지 확인합니다.

```coq (links := 75)
  { xval. math_rewrite (n - m = n). xsimpl. }
Qed.
```

## 가변 리스트에 대한 반복자의 명세
%%%
tag := "Repr-lab85"
number := false
%%%

연산 `miter`는 함수 `f`와 가변 리스트를 가리키는 포인터 `p`를 인자로 받아, 그 리스트에 저장된 각 항목에 대해 `f`를 호출합니다.

```ocaml
let rec miter f p =
  if p ≠ null then (f p.head; miter f p.tail)
```

```coq (links := 76)
Definition miter : val :=
  <{ fix 'g 'f 'p ⇒
       let 'b = ('p ≠ null) in
       if 'b then
         let 'x = 'p`.head in
         'f 'x;
         let 'q = 'p`.tail in
         'g 'f 'q
       end }>.
```

`miter`의 명세는 앞 절의 함수 `repeat`의 명세와 같은 구조를 따르지만, 주요한 차이점이 두 가지 있습니다. 첫 번째 차이점은 불변식이 `0`부터 `n`까지 변하는 인덱스 `i`가 아니라 순회 중인 리스트 `L`의 접두부를 사용해 표현된다는 것입니다. 이 접두부는 `nil`부터 리스트 전체 `L`까지 변합니다. 두 번째 차이점은 연산 `miter` `f` `p`가 사전 조건에서 `I` `nil`에 더해 가변 리스트에 대한 기술 `MList` `L` `p`도 요구한다는 것입니다. 이 술어는 사후 조건에서 바뀌지 않은 채 반환되는데, 이는 반복 과정이 리스트의 내용을 변경하지 않는다는 사실을 반영합니다.

### 연습문제: 별 5개, 표준, 특히 유용 (triple\_miter)
%%%
tag := "Repr-lab86"
number := false
%%%

`triple_miter`의 정확성을 증명하세요.

```coq (links := 77)
Lemma triple_miter : ∀ (I:list val→hprop) L (f:val) p,
  (∀ x L₁ L₂, L = L₁++x::L₂ →
    triple (f x)
      (I L₁)
      (fun u ⇒ I (L₁++(x::nil)))) →
  triple (miter f p)
    (MList L p \* I nil)
    (fun u ⇒ MList L p \* I L).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

명세 `triple_miter`를 활용해 `miter` 호출에 대해 추론하려면 `list` `val` `→` `hprop` 타입의 불변식 `I`, 즉 `fun` `(K:list` `val)` `⇒` `...` 꼴의 불변식을 제공해야 합니다. 일반적으로 자동으로 추론될 수 없는 이 불변식은, 반복이 리스트 `L`의 접두부 `K`를 순회한 시점의 상태를 기술해야 합니다. 구체적으로, `miter` 호출에 대해 추론하려면 `xapp` `(triple_miter` `(fun` `K` `⇒` `...))` 택틱을 활용해야 합니다. 바로 다음에 예제가 나옵니다.

## 반복자를 사용한 가변 리스트의 길이 계산
%%%
tag := "Repr-lab87"
number := false
%%%

함수 `mlength_using_miter`는 항목 하나마다 참조 셀을 한 번씩 증가시키는 함수를 리스트에 대해 반복 적용함으로써 가변 리스트의 길이를 계산합니다.

```ocaml
let mlength_using_miter p =
  let c = ref 0 in
  miter (fun x → incr c) p;
  !c
```

### 연습문제: 별 4개, 표준, 특히 유용 (triple\_mlength\_using\_miter)
%%%
tag := "Repr-lab88"
number := false
%%%

`mlength_using_iter`의 정확성을 증명하세요. 힌트: 앞에서 설명했듯이 함수 정의에 대해 추론할 때는 `xfun;` `intros` `f` `Hf`를 사용하고, 그다음 `f` 호출에 대해 추론할 때는 `xapp`을 사용하세요. `xlet`의 사용은 선택 사항입니다.

```coq (links := 78)
Definition mlength_using_miter : val :=
  <{ fun 'p ⇒
       let 'c = ref 0 in
       let 'f = (fun_ 'x ⇒ incr 'c) in
       miter 'f 'p;
       get_and_free 'c }>.

Lemma triple_mlength_using_miter : ∀ p L,
  triple (mlength_using_miter p)
    (MList L p)
    (fun r ⇒ \[r = length L] \* MList L p).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

## 연속 전달 스타일의 팩토리얼 함수
%%%
tag := "Repr-lab89"
number := false
%%%

이 절과 다음 절에서는 "연속(continuation)"이 관여하는 함수의 예를 제시합니다. 준비 운동으로, 먼저 가변 상태가 전혀 관여하지 않는 함수를 살펴봅니다.

함수 `cps_facto_aux` `n` `k`는 값 `facto` `n`에 대해 함수 `k`를 호출합니다. 함수 `cps_facto` `n`은 `cps_facto_aux`를 항등 함수에 적용하여 `facto` `n`의 값을 계산합니다.

```ocaml
let rec cps_facto_aux n k =
  if n ≤ 1
    then k 1
    else cps_facto_aux (n-1) (fun r → k (n * r))

let cps_facto n =
  cps_facto_aux n (fun r → r)
```

```coq (links := 79)
Definition cps_facto_aux : val :=
  <{ fix 'f 'n 'k ⇒
       let 'b = 'n ≤ 1 in
       if 'b
         then 'k 1
         else let 'k₂ = (fun_ 'r ⇒ let 'r₂ = 'n * 'r in 'k 'r₂) in
              let 'n₂ = 'n - 1 in
              'f 'n₂ 'k₂ }>.

Definition cps_facto : val :=
  <{ fun 'n  ⇒
       let 'k = (fun_ 'r ⇒ 'r) in
       cps_facto_aux 'n 'k }>.

Import Facto.
```

### 연습문제: 별 4개, 표준, 선택 (triple\_cps\_facto\_aux)
%%%
tag := "Repr-lab90"
number := false
%%%

`cps_facto_aux`를 검증하세요. 힌트: 귀납법을 준비하려면 늘 쓰던 패턴인 `induction_wf` `IH:` `(downto` `0)` `n`을 사용하세요. 함수 정의에 대해 추론하려면 `xfun`을 사용하세요. 재귀 호출에 대해 추론하려면 귀납 가설 `IH`를 활용해야 하는데, 이 가설은 `int→int` 타입의 함수 `F`에 대해 전칭 양화되어 있습니다. 이를 활용하려면 `xapp` `(>>` `IH` `(fun` `a` `⇒` `..))` 구문을 사용하세요. 여기에 제공하는 함수는 코드에 나타나는 연속 `k₂`의 동작을 기술해야 합니다. 수학적 추론에는 `factorec`의 증명에서와 같은 패턴을 사용하여 `rewrite` `facto_init`과 `rewrite` `(@facto_step` `n)` 택틱을 적용하세요.

```coq (links := 80)
Lemma triple_cps_facto_aux : ∀ (n:int) (k:val) (F:int→int),
  n ≥ 0 →
  (∀ (a:int), triple (k a) \[] (fun r ⇒ \[r = F a])) →
  triple (cps_facto_aux n k)
    \[]
    (fun r ⇒ \[r = F (facto n)]).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준, 선택 (triple\_cps\_facto)
%%%
tag := "Repr-lab91"
number := false
%%%

`cps_facto`를 검증하세요. 힌트: `xapp` `(>>` `triple_cps_append_aux` `F)` 구문을 사용하여 항등 연속의 동작을 기술하는 함수 `F`를 제공하세요.

```coq (links := 81)
Lemma triple_cps_facto : ∀ n,
  n ≥ 0 →
  triple (cps_facto n)
    \[]
    (fun r ⇒ \[r = facto n]).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

## 연속 전달 스타일의 제자리 연결 함수
%%%
tag := "Repr-lab92"
number := false
%%%

이 절에서는 "연속"이 관여하는 함수를 검증하는 예를 하나 제시합니다. 함수 `cps_append`는 앞에서 소개한 함수 `append`와 비슷하게 두 리스트를 제자리에서 연결합니다. 주된 차이점은 이 함수가 "연속 전달 스타일(continuation-passing style, CPS)"로 작성된 보조 재귀 함수를 사용해 구현된다는 것입니다.

`cps_append` `p₁` `p₂`의 형태도 약간 다릅니다. 이 연산은 연결 결과의 머리를 나타내는 포인터 `p₃`을 반환합니다. 일반적인 경우 `p₃`은 `p₁`과 같지만, `p₁`이 널 포인터이면, 즉 첫 번째 리스트가 비어 있으면 `p₃`은 `p₂`와 같습니다.

`cps_append`의 코드에는 보조 함수 `cps_append_aux` `p₁` `p₂` `k`가 관여하는데, 이 함수는 위치 `p₁`과 `p₂`에 있는 두 리스트를 연결한 결과에 대해 연속 함수 `k`를 호출합니다. 재귀 호출이 연속 안에서 수행되기 때문에 이 코드는 처음에는 꽤 아리송해 보입니다. 이 함수가 어떻게 동작하는지 파악하려면 그림을 잘 그려 보면서 적어도 몇 분은 고민해야 합니다.

```ocaml
let rec cps_append_aux p₁ p₂ k =
  if p₁ == null
    then k p₂
    else cps_append_aux p₁.tail p₂ (fun r ⇒ (p₁.tail <- r); k p₁)

let cps_append p₁ p₂ =
  cps_append_aux p₁ p₂ (fun r ⇒ r)
```

```coq (links := 82)
Definition cps_append_aux : val :=
  <{ fix 'f 'p₁ 'p₂ 'k ⇒
       let 'b = ('p₁ = null) in
       if 'b
         then 'k 'p₂
         else
           let 'q₁ = 'p₁`.tail in
           let 'k₂ = (fun_ 'r ⇒ ('p₁`.tail := 'r; 'k 'p₁)) in
           'f 'q₁ 'p₂ 'k₂ }>.

Definition cps_append : val :=
  <{ fun 'p₁ 'p₂ ⇒
      let 'f = (fun_ 'r ⇒ 'r) in
      cps_append_aux 'p₁ 'p₂ 'f }>.
```

목표는 `cps_append`에 대한 다음 명세를 확립하는 것입니다.

```coq
Lemma triple_cps_append : ∀ (L₁ L₂:list val) (p₁ p₂:loc),
  triple (cps_append p₁ p₂)
    (MList L₁ p₁ \* MList L₂ p₂)
    (funloc p₃ ⇒ MList (L₁++L₂) p₃).
```

별 6개짜리 연습문제를 풀어 보는 도전에 관심이 있다면, 더 읽지 말고 위의 명세를 증명해 보세요. 하지만 별 5개짜리 연습문제를 원할 뿐이라면 계속 읽으세요.

### 연습문제: 별 5개, 표준, 선택 (triple\_cps\_append\_aux)
%%%
tag := "Repr-lab93"
number := false
%%%

`cps_append_aux`의 명세에는 연속 `k`의 동작을 기술하는 가설이 들어 있습니다. 이 함수에 대해서는, 그리고 더 일반적으로 CPS 형태의 코드에 대해서는 프레임 성질을 쉽게 활용할 수 없으므로, "상태의 나머지 부분"을 기술하기 위해 힙 술어 `H`에 대해 명시적으로 양화해야 합니다. 이 명세를 증명하세요. 힌트: `xapp` `(>>` `IH` `H')` 구문을 사용하면 귀납 가설 `IH`를 특정 힙 술어 `H'`에 대해 인스턴스화할 수 있습니다.

```coq (links := 83)
Lemma triple_cps_append_aux : ∀ H Q (L₁ L₂:list val) (p₁ p₂:loc) (k:val),
  (∀ (p₃:loc), triple (k p₃) (MList (L₁ ++ L₂) p₃ \* H) Q) →
  triple (cps_append_aux p₁ p₂ k)
    (MList L₁ p₁ \* MList L₂ p₂ \* H)
    Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 3개, 표준, 선택 (triple\_cps\_append)
%%%
tag := "Repr-lab94"
number := false
%%%

`cps_append`를 검증하세요. 힌트: `@triple_cps_append_aux` `H'` `Q'` 구문을 사용하여 보조 함수의 명세를 특정 사전 조건과 사후 조건으로 특수화하세요.

```coq (links := 84)
Lemma triple_cps_append : ∀ (L₁ L₂:list val) (p₁ p₂:loc),
  triple (cps_append p₁ p₂)
    (MList L₁ p₁ \* MList L₂ p₂)
    (funloc p₃ ⇒ MList (L₁++L₂) p₃).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```

## 역사적 배경
%%%
tag := "Repr-lab95"
number := false
%%%

리스트에 대한 표현 술어는 분리 논리에 관한 선구적인 문헌들에 등장합니다. 1999년 여름에 작성되어 이듬해 여름에 갱신된 Reynolds의 노트 {anchorRef "Bib-Reynolds-2000"}[\[Reynolds 2000\]], 그리고 {anchorRef "Bib-O_27_Hearn_2c_-Reynolds_2c__and_Yang_2001"}[\[O’Hearn, Reynolds, and Yang 2001\]]의 논문이 그것입니다. 함수 `cps_append`는 Reynolds의 논문에서 검증을 위한 미해결 과제로 제안되었습니다. Zhaozhong Ni와 Zhong Shao는 내장된 코드 포인터에 대한 추론을 처음으로 지원한 프레임워크 XCAP를 발표했습니다 {anchorRef "Bib-Ni_2c_-Shao_2006"}[\[Ni, Shao 2006\]]. 23줄짜리 어셈블리 프로그램에 대해 수행된 이들의 증명은 1500줄이 넘는 Rocq 코드로 이루어져 있습니다. 이후 Charguéraud는 `cps_append` 함수의 고수준 구현에 대한 간결한 증명을 발표했는데, 이는 본질적으로 위에서 제시한 형식화와 동등합니다 {anchorRef "Bib-Chargu_e9_raud-2011"}[\[Charguéraud 2011\]].

고차 반복자를 명세하려면 고차 분리 논리가 필요합니다. 우리가 다루는 분리 논리는 Rocq의 고차 논리 안에 내장되어 있으므로 본질적으로 고차 논리입니다. 고차 프로그램을 위한 고차 분리 논리의 역사에 대한 더 많은 정보는 {ref "Preface"}[Preface]에 링크된 동반 강의 노트에서 찾아볼 수 있습니다.

```coq
(* 2026-08-24 10:09 *)
```

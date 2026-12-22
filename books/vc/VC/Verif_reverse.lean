import VersoManual
import SFVerso
import VC.Verif_reverse.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Verif\\_reverse: Verifiable C의 연결 리스트" =>
%%%
tag := "Verif_reverse"
file := "Verif_reverse"
number := false
%%%

이 장에서는 Verifiable C의 몇 가지 기능을 더 보여 줍니다. 이 장에는 연습문제가 없습니다.

# 예제 프로그램
%%%
tag := "Verif_reverse-lab36"
file := "Running-Example"
number := false
%%%

다음은 작은 C 프로그램 `reverse.c`입니다.

```
    #include <stddef.h>

    struct list {unsigned head; struct list *tail;};

    struct list *reverse (struct list *p) {
      struct list *w, *t, *v;
      w = NULL;
      v = p;
      while (v) {
        t = v->tail;
        v->tail = w;
        w = v;
        v = t;
      }
      return w;
    }
```

이 프로그램은 `head` 값은 하나도 건드리지 않고 모든 `tail` 포인터를 갱신하여 연결 리스트 `p`를 뒤집습니다. 이 장과 함께 배포되는 Reverse-Slides.pdf의 슬라이드를 넘겨 보면 프로그램이 "실행되는 모습"을 볼 수 있습니다. 이 프로그램이 올바르다는 것을 증명해 봅시다!

함께 보기: VC.pdf 50장(_Proof of the reverse program_)

늘 그렇듯이 Verifiable C 시스템 `VST.floyd.proofauto`를 임포트한 다음, 검증할 프로그램(이 경우에는 `reverse`)을 임포트합니다. 그러고 나서 `CompSpecs`와 `Vprog`의 표준적인 상투 정의를 적습니다.

```coq (links := 1)
Require VC.Preface. (* VST 버전이 올바른지 확인합니다 *)
Require Import VST.floyd.proofauto.
Require Import VC.reverse.
#[export] Instance CompSpecs : compspecs. make_compspecs prog. Defined.
Definition Vprog : varspecs. mk_varspecs prog. Defined.
```

# 연결 리스트의 귀납적 정의
%%%
tag := "Verif_reverse-lab37"
file := "Inductive-definition-of-linked-lists"
number := false
%%%

`Tstruct` `_list` `noattr`는 C 언어 타입 `struct` `list`를 AST(추상 구문 트리)로 기술한 것입니다. 이것을 자주 쓸 것이므로 t\_list라는 약칭을 만들어 둡니다.

```coq (links := 2)
Definition t_list := Tstruct _list noattr.
```

메모리의 주소 `p`가 수학적 수열 `sigma`를 표현하는 연결 리스트라는 개념을 기술하기 위해 분리 논리 술어 `listrep` `sigma` `p`를 정의하겠습니다. 여기서 `sigma`는 `val`의 리스트인데, `val`은 정수, 포인터, 부동소수점 수 등을 아우르는 C의 "값" 타입입니다.

```coq (links := 3)
Fixpoint listrep (sigma: list val) (p: val) : mpred :=
 match sigma with
 | h::hs ⇒
    EX y:val, data_at Tsh t_list (h,y) p  ×  listrep hs y
 | nil ⇒
    !! (p = nullval) && emp
 end.
```

이 정의의 뜻은 이렇습니다. `sigma`의 머리가 `h`이고 꼬리가 `hs`라면, 주소 `p`에 성분이 `(h,y)`인 cons 셀이 있습니다. 이 cons 셀은 `data_at` `Tsh` `t_list` `(h,y)` `p`로 기술됩니다. 그와 분리되어 주소 `y`에는 리스트의 나머지 부분의 표현인 `listrep` `hs` `y`가 있습니다. `listrep` `(h::hs)` `p`의 메모리 풋프린트는 주소 `p`에 있는 첫 번째 cons 셀과, 주소 `y`에서 시작하는 리스트의 나머지 cons 셀들로 이루어집니다.

그러나 `sigma`가 `nil`이면 `p`는 널 포인터이고 메모리 풋프린트는 비어 있습니다(`emp`). 사실 `p=nullval`은 순수 명제(Rocq `Prop`)이며, `!!` 연산자를 써서 이것을 단언 언어(Rocq `mpred`)로 주입합니다.

(명제 `P`에 대한) `!!P`는 비어 있든 아니든 어떤 풋프린트도 지정하지 않으므로, 이것을 `emp`와 결합할 때 분리 논리곱 `×`를 쓰지 않습니다. `!!P`에는 분리해 낼 _공간적_ 명세가 없기 때문입니다. 대신 보통의 논리곱 `&&`를 씁니다.

이제 `simpl` 택틱이 `listrep`을 자동으로 펼치지 못하게 막고 싶습니다. 이것은 설계상의 선택이며 여러분은 다르게 선택할 수도 있는데, 그럴 때는 `Arguments` 명령을 빼면 됩니다.

```coq (links := 4)
Arguments listrep sigma p : simpl never.
```

# 공간 연산자를 위한 힌트 데이터베이스
%%%
tag := "Verif_reverse-lab38"
file := "Hint-databases-for-spatial-operators"
number := false
%%%

새로운 공간 연산자, 즉 `listrep`처럼 타입이 `mpred`인 정의를 만들 때마다 힌트 데이터베이스 두 개를 채워 두면 유용합니다.

* `saturate_local` 힌트는 공간적 사실에서 순수 명제적 사실을 추출하는 보조정리입니다.

* `valid_pointer` 힌트는 공간적 보조정리에서 유효 포인터(valid-pointer) 사실을 추출하는 보조정리입니다.

  다음 증명 목표를 생각해 봅시다.

```coq (links := 5)
Lemma data_at_isptr_example1:
  ∀ (h y p : val) ,
   data_at Tsh t_list (h,y) p |-- !! isptr p.
Proof.
intros.
```

`isptr` `p`는 `p`가 널이 아닌 포인터라는 뜻입니다. 즉 NULL도, Vundef도, 부동소수점 수도 아닙니다.

```coq
Print isptr.
  (* = fun v : val => match v with Vptr _ _ => True | _ => False end *)
```

이 목표는 `entailer!`를 쓰면 자동으로 풀립니다.

```coq (links := 6)
entailer!.
Qed.

Lemma data_at_isptr_example2:
  ∀ (h y p : val) ,
   data_at Tsh t_list (h,y) p |-- !! isptr p.
Proof.
intros.
```

`entailer!`가 이 목표를 어떻게 푸는지 더 자세히 살펴봅시다. 먼저 이 택틱은 왼쪽의 `mpred` 논리곱 항들로부터 연역할 수 있는 순수 명제(`Prop`)를 모두 찾아 선 위에 올려 둡니다.

```coq
saturate_local.
```

`saturate_local` 택틱은 (역시 `saturate_local`이라는 이름의) 힌트 데이터베이스를 사용해 왼쪽의 논리곱 항을 하나씩 조회합니다(이 함축에는 논리곱 항이 하나뿐입니다).

```coq
Print HintDb saturate_local.
```

이 경우 선 위에 새로 생긴 명제에는 `H`와 `H₀`라는 이름이 붙습니다. 다음으로, 증명 목표의 오른쪽에 명제 `!!P` 하나만 있으면 `entailer!`는 왼쪽을 버리고 `P`를 증명하려고 합니다. (이것은 꽤 공격적인 방식이라 때로는 정보를 잃을 수 있습니다. 즉 `entailer!`가 증명 가능한 목표를 증명할 수 없는 목표로 바꿔 버리는 일이 가끔 생깁니다.)

```coq
apply prop_right.
```

마침 `field_compatible` `_` `_` `p`는 `isptr` `p`를 함의합니다.

```coq
Check field_compatible_isptr.
   (* : forall (t : type) (path : list gfield) (p : val),
       field_compatible t path p -> isptr p *)
```

따라서 `field_compatible_isptr`로 목표가 풀립니다.

```coq
eapply field_compatible_isptr; eauto.
```

이제 `entailer!`가 어떻게 동작하는지 어느 정도 감이 잡혔을 것입니다.

```coq
Qed.
```

하지만 `listrep`처럼 새로운 공간 술어(`mpred`)를 정의하면, `saturate_local` 택틱은 `listrep` 논리곱 항으로부터 `Prop` 사실을 연역하는 방법을 알지 못합니다.

```coq (links := 7)
Lemma listrep_facts_example:
 ∀ sigma p,
   listrep sigma p |-- !! (isptr p ∨ p=nullval).
Proof.
intros.
entailer!.
```

여기서 `entailer!`는 왼쪽을 버리고 증명할 수 없는 목표를 남겼습니다. 왜 그런지 살펴봅시다.

```coq (links := 8)
Abort.

Lemma listrep_facts_example:
 ∀ sigma p,
   listrep sigma p |-- !! (isptr p ∨ p=nullval).
Proof.
intros.
```

먼저 `entailer!`는 `saturate_local`을 사용해 `listrep` `sigma` `p`로부터 무엇을 연역할 수 있는지 (힌트 데이터베이스에서) 알아봅니다.

```coq
saturate_local.
```

그런데 `saturate_local`은 선 위에 아무것도 추가하지 않았습니다. 힌트 데이터베이스에 `listrep`에 대한 힌트가 없기 때문입니다. 그러므로 힌트를 하나 추가해야 합니다. 새 술어의 이름이 `f`라면, 이런 보조정리에는 관례적으로 `f_local_facts`라는 이름을 붙입니다.

```coq (links := 9)
Abort.

Lemma listrep_local_facts:
  ∀ sigma p,
   listrep sigma p |--
   !! (is_pointer_or_null p ∧ (p=nullval ↔ sigma=nil)).
```

공간 술어 `Definition` `f(_):` `mpred`마다 `f(_)` `|--` `!!` `_` 형태의 보조정리인 "지역 사실(local fact)"이 _하나_ 있어야 합니다. 오른쪽에는 `f(_)`로부터 유도할 수 있는 명제를 모두 적습니다. 이 경우에는 다음을 알고 있습니다.

* `p`는 포인터이거나 널입니다(`Vundef`나 `Vfloat`, 0이 아닌 `Vint`일 수는 없습니다).

* `p`가 널인 것은 `sigma`가 nil일 때 그리고 그때에만입니다.

```coq
Proof.
intros.
```

이 함축을 sigma에 대한 귀납법으로 증명하겠습니다.

```coq
revert p; induction sigma; intros p.
- 
```

기저 경우에는 `sigma`가 nil입니다. `listrep`의 정의를 펼쳐서 이것이 무슨 뜻인지 볼 수 있습니다.

```coq (links := 10)
 unfold listrep.
```

이제 왼쪽에 명제 `p=nullval`이 있는 함축이 생겼습니다. 이 명제를 선 위로 옮기려면 `Intros`를 쓸 수도 있지만, 그냥 `entailer!`를 불러서 이 함축 목표를 어떻게 단순화하는지(그리고 어쩌면 일부를 풀어 주는지) 보는 편이 더 쉽습니다.

```coq
  entailer!.
 (* entailer!가 평범한 명제를 남겼는데, 이것은 쉽게 풀 수 있습니다. *)
  split; auto.
- 
```

귀납 경우에도 `listrep` `(a::sigma)`의 정의를 펼칠 수 있습니다. 다만 그 뒤에 `listrep` `sigma`를 접어 두는 것이 좋습니다. 왜 그런지 보려면 다음 줄의 세미콜론 `;`을 마침표로 바꿔 보세요.

```coq (links := 11)
 unfold listrep; fold listrep.
```

경고! `entailer!`는 때때로 너무 공격적입니다. 여기서 이것을 쓰면 존재 양화사(EX) 안쪽을 들여다보는 방법을 모르기 때문에 왼쪽을 버려 버립니다. 느낌표 `!`는 `entailer!`가 증명 가능한 목표를 증명할 수 없는 목표로 바꿀 수 있다는 경고 표시입니다. 다음 줄의 주석을 풀고 어떻게 되는지 보세요. 그런 다음 주석 표시를 다시 붙여 두세요.

```coq
 (* entailer!. *)
```

함축의 왼쪽에 있는 `EX` `y:t`를 다루는 바람직한 방법은 `Intros` `y.`를 쓰는 것입니다. 주석을 풀어 직접 해 본 다음, 주석 표시를 다시 붙여 두세요.

```coq
 (* Intros y. *)
```

덜 공격적인 함축 축약 도구로는 느낌표가 없는 `entailer`가 있습니다. 이 택틱은 증명 가능한 목표를 증명할 수 없는 목표로 바꾸는 일이 결코 없습니다. 여기서는 EX로 속박된 변수 y를 Intro합니다.

```coq
 entailer.
```

평소 증명에서는 `entailer!`와 `entailer` 중 무엇을 써야 할까요? 보통은 `entailer!`가 가장 좋습니다. 더 빠르고, 더 많은 일을 대신해 주기 때문입니다. `entailer!`가 막다른 길로 들어섰다는 것을 알게 되었을 때에만 대신 `entailer`를 쓰면 됩니다.

여기서는 `entailer!`를 써도 안전합니다.

```coq
 entailer!.
```

entailer!가 선 위에 여러 사실을 올려 두었다는 점에 주목하세요. `field_compatible` `t_list` `[]` `p`와 `value_fits` `t_list` `(a,y)`는 `data_at` 논리곱 항으로부터 `saturate_local` 힌트 데이터베이스를 통해 얻은 것이고, `is_pointer_or_null` `y`와 `y=nullval` `↔` `sigma=[]`는 귀납 가설 `IHsigma`를 이용해 `listrep` 논리곱 항으로부터 얻은 것입니다.

이제 목표를 나누어 두 경우를 따로 다뤄 봅시다.

```coq
 split; intro.
 +
  clear - H H₂.
  subst p.
```

마침 `field_compatible` `_` `_` `p`는 `isptr` `p`를 함의합니다.

```coq
Check field_compatible_isptr.
   (* : forall (t : type) (path : list gfield) (p : val),
       field_compatible t path p -> isptr p *)
```

술어 isptr는 널 포인터를 배제합니다.

```coq
Print isptr.
  (* = fun v : val => match v with Vptr _ _ => True | _ => False end *)
Print nullval.
  (* = if Archi.ptr64 then Vlong Int64.zero else Vint Int.zero *)
```

그러므로 `H`는 모순입니다. 다음과 같이 진행할 수 있습니다.

```coq
Check field_compatible_nullval.
  (* = forall (CS : compspecs) (t : type) (f : list gfield) (P : Type),
       field_compatible t f nullval -> P *)
  eapply field_compatible_nullval; eauto.
 + (* a::sigma=[] → p=nullval 인 경우는 inversion으로 쉽게 풀립니다: *)
   inversion H₂.
Qed.
```

이제 이 보조정리를 `saturate_local`이라는 힌트 데이터베이스에 추가합니다.

```coq
#[export] Hint Resolve listrep_local_facts : saturate_local.
```

## 유효 포인터와 `valid_pointer` 힌트 데이터베이스
%%%
tag := "Verif_reverse-lab39"
number := false
%%%

C 언어에서 `p!=NULL`이나 `p==q` 같은 포인터 비교는 `p`가 _유효 포인터_일 때, 즉 NULL이거나 할당된 객체 안을 실제로 가리킬 때에만 할 수 있습니다. `p`가 유효하다는 것을 증명하는 한 가지 방법은, 예를 들어 `data_at` `Tsh` `t_list` `(h,y)` `p`가 성립하는 경우, 즉 `p`가 리스트 셀을 가리키는 경우입니다. 술어 `valid_pointer` `p`를 자동으로 증명할 수 있게 해 주는 힌트 데이터베이스 `valid_pointer`가 있습니다. 예를 들면 다음과 같습니다.

```coq (links := 12)
Lemma struct_list_valid_pointer_example:
  ∀ h y p,
   data_at Tsh t_list (h,y) p |-- valid_pointer p.
Proof.
  intros.
  auto with valid_pointer.
Qed.
```

하지만 이 힌트 데이터베이스는 `listrep`처럼 사용자가 정의한 분리 논리 술어(`mpred`)에 대해서는 알지 못합니다. 예를 들면 다음과 같습니다.

```coq (links := 13)
Lemma listrep_valid_pointer_example:
 ∀ sigma p,
   listrep sigma p |-- valid_pointer p.
Proof.
 intros.
 auto with valid_pointer.
```

`auto` `with...`가 증명 목표를 풀지 못했다는 점에 주목하세요.

```coq
Abort.
```

따라서 알맞은 보조정리를 증명해서 힌트 데이터베이스에 추가해야 합니다.

```coq (links := 14)
Lemma listrep_valid_pointer:
  ∀ sigma p,
   listrep sigma p |-- valid_pointer p.
Proof.
 intros.
```

핵심은 listrep을 펼치는 것입니다.

```coq (links := 15)
 unfold listrep.
```

이제 sigma에 대한 경우 분석으로 증명할 수 있습니다. 귀납법조차 필요 없습니다.

```coq
 destruct sigma; simpl.
- 
```

nil 경우는 쉽습니다.

```coq
  hint.
  entailer!.
- 
```

cons 경우

```coq
  Intros y.
```

이제 힌트 데이터베이스 `valid_pointer`를 사용해 이 목표가 풀립니다. 왼쪽에 있는 `data_at` `Tsh` `t_list` `(v,y)` `p`만으로도 목표를 증명하기에 충분하기 때문입니다.

```coq
  auto with valid_pointer.
Qed.
```

이제 이 보조정리를 힌트 데이터베이스에 추가합니다.

```coq
#[export] Hint Resolve listrep_valid_pointer : valid_pointer.
```

# `reverse` 함수의 명세
%%%
tag := "Verif_reverse-lab40"
file := "Specification-of-the-reverse-function"
number := false
%%%

`funspec`은 함수를 호출하는 데 필요한 사전 조건과 함수가 보장하는 사후 조건을 규정합니다.

```coq (links := 16)
Definition reverse_spec : ident × funspec :=
 DECLARE _reverse
  WITH sigma : list val, p: val
  PRE  [ tptr t_list ]
     PROP ()  PARAMS (p)  SEP (listrep sigma p)
  POST [ (tptr t_list) ]
    EX q:val,
     PROP ()  RETURN (q)  SEP (listrep(rev sigma) q).
```

* WITH 절은 사전 조건과 사후 조건 양쪽에서 볼 수 있는 값 `sigma:` `list` `val`과 값 `p:` `val`이 있다는 뜻입니다.

* 사전 조건(PREcondition)의 뜻은 다음과 같습니다.

  * 함수 매개변수가 하나 있으며, 그 C 타입은 "struct list를 가리키는 포인터"입니다.

  * PARAMS: 이 매개변수에는 Rocq 값 `p`가 들어 있습니다.

  * SEP: 메모리의 주소 `p`에 `sigma`를 표현하는 연결 리스트가 있습니다.

* 사후 조건(POSTcondition)의 뜻은 다음과 같습니다.

  * 함수는 C 타입이 "struct list를 가리키는 포인터"인 값을 반환하고,

  * 다음을 만족하는 값 `q:` `val`이 존재합니다.

  * RETURN: 함수의 반환값은 `q`입니다.

  * SEP: 메모리의 주소 `q`에 `rev` `sigma`를 표현하는 연결 리스트가 있습니다.

전역 함수 명세는 정확성을 증명한 여러분의 프로그램이 호출할 모든 함수의 사전 조건과 사후 조건을 규정합니다. 보통은 여기에 모든 함수를 넣지만, 이 튜토리얼 예제에서는 하나만 넣습니다.

```coq (links := 17)
Definition Gprog : funspecs := [ reverse_spec ].
```

# `reverse` 함수의 증명
%%%
tag := "Verif_reverse-lab41"
file := "Proof-of-the-reverse-function"
number := false
%%%

C 프로그램의 각 함수 정의에 대해, 그 함수 본문(이 경우에는 f\_reverse)이 명세(이 경우에는 reverse\_spec)를 만족함을 증명합니다.

```coq (links := 18)
Lemma body_reverse: semax_body Vprog Gprog f_reverse reverse_spec.
Proof.
```

start\_function 택틱은 semax\_body 증명 목표를 "열어서" 호어 삼중쌍으로 만듭니다.

```coq
start_function.
```

늘 그렇듯이 현재 단언(사전 조건)은 함수 명세 `reverse_spec`의 PRE 절에서 유도된 것이고, 현재 명령 `w=0;` `...more...` 는 `f_reverse`의 함수 본문입니다.

함수 본문의 첫 번째 문(명령)은 대입문 `w=NULL;`입니다. 여기서 `NULL`은 "0을 void 포인터로 캐스트한 것", 즉 `(void` `×` `)0`으로 확장되는 C의 `#define`이며, 여기서는 `(tptr` `tvoid)(0)`이라는 보기 흉한 형태로 출력됩니다. 이 명령에 분리 논리의 대입 규칙을 적용하려면 그냥 `forward` 택틱을 쓰면 됩니다.

```coq
forward. (* w = NULL; *)
```

새로운 `semax` 판단은 명령 `w=NULL` _이후_의 나머지 함수 본문에 대한 것입니다. 이 `semax`의 사전 조건은 사실 `w=NULL` 문의 사후 조건입니다. `w=NULL`의 사전 조건과 거의 같지만, LOCAL 사실 `temp` `_w` `(Vint` `(Int.repr` `0))`, 즉 변수 `_w`에 `nullval`이 들어 있다는 사실이 추가되어 있습니다.

이 프로그램의 호어 논리 증명은 기호 상태가 단언인 "기호 실행"으로 볼 수 있습니다. `forward`를 한 번 더 쓰면 다음 명령을 기호적으로 실행할 수 있습니다.

```coq
forward. (* v = p; *)
```

사전 조건을 살펴보면 이제 `temp` `_v` `p`라는 사실이 추가되었음을 알 수 있습니다.

`forward`로는 다음 단계를 진행할 수 없습니다...

```coq
Fail forward.
```

...다음 명령이 `while` 루프이기 때문입니다.

# 루프 불변식
%%%
tag := "Verif_reverse-lab42"
file := "The-loop-invariant"
number := false
%%%

while 루프를 증명하려면 다음과 같은 루프 불변식을 제공해야 합니다.

```coq
(EX s₁ ... PROP(...)LOCAL(...)SEP(...).
```

```coq (links := 19)
forward_while
   (EX s₁: list val, EX s₂ : list val,
    EX w: val, EX v: val,
     PROP (sigma = rev s₁ ++ s₂)
     LOCAL (temp _w w; temp _v v)
     SEP (listrep s₁ w; listrep s₂ v)).
```

forward\_while 택틱은 하위 목표를 네 개 남기는데, 이것들을 -(Rocq의 "불릿")로 표시합니다.

```coq
- (* (현재의) 사전 조건이 루프 불변식을 함의함을 증명합니다 *)
hint.
```

이 함축의 왼쪽은 while 루프 전체에 대한 사전 조건(지금까지 순방향 기호 실행으로 이미 확립한 것)입니다. 오른쪽은 방금 `forward_while` 택틱에 넘겨준 루프 불변식입니다. 오른쪽에 존재 양화사가 네 개 있으므로, `Exists` 택틱을 써서 그 값들을 골라 주는 것이 좋은 증명 전략입니다.

```coq (links := 20)
Exists (@nil val) sigma nullval p.
```

이제 양화사가 없는 증명 목표가 되었습니다. `entailer!`가 그중 일부를 풀 수 있는지 봅시다.

```coq
entailer!.
```

과연 `entailer!`가 일을 잘 해냈습니다. 남은 것은 사용자가 정의한 `listrep` 술어의 성질인 `emp` `|--` `listrep` `[]` `nullval`입니다.

```coq (links := 21)
unfold listrep.
```

사용자 정의 술어를 펼쳤으니 이제 `entailer!`가 남은 함축을 풀 수 있습니다.

```coq
entailer!.

- (* 루프 불변식이 루프 조건의 타입 검사를 함의함을 증명합니다 *)
hint.
```

`forward_while`의 두 번째 하위 목표는 루프 조건 검사가 충돌 없이 실행될 수 있음을 증명하는 것입니다. 예를 들어 C 언어의 while 루프 `while` `(a[i]>0)` `...`에서 `i`의 값이 배열의 경계를 넘을 수도 있다고 해 봅시다. 그러면 이것은 "버퍼 오버런"이 되며, C 의미론에서는 "정의되지 않은 동작"("막힌" 상태)입니다. 현재 사전 조건(이 경우에는 루프 불변식)이 주어졌을 때 루프 조건 검사가 "정의되지 않은 동작"이 아님을 증명해야 합니다. 이 증명 목표는 `current-precondition` `|--` `tc_expr` `Delta` `e` 형태이며, 여기서 `e`는 루프 조건 식입니다. Verifiable C의 타입 검사기가 이런 식이 안전함을 보장하므로(때로는 여러분이 증명할 하위 목표를 남기기도 합니다) `tc_expr`는 "type-check expression"(식 타입 검사)이라고 읽으면 됩니다.

다행히 대부분의 경우 `entailer!`는 `tc_expr` 목표를 완전히 자동으로 풀어 줍니다.

```coq
entailer!.

- (* 루프 본문이 불변식을 보존함을 증명합니다 *)
hint.
```

(분리 논리를 포함한) 모든 호어 논리에서 늘 그렇듯이, 루프 본문이 루프 불변식을 보존함을 증명해야 합니다. 더 정확히 말하면 다음과 같습니다.

* \{Inv /\\ Test\} body \{Inv\}

여기서 Test는 루프 조건입니다. 이 경우 원래 C 코드의 루프 조건은 `(v)`이고, 선 위에서는 이것이 가설 `HRE:` `isptr` `v`로 나타나는데, 이는 `v`가 (널이 아닌) 포인터라는 뜻입니다.

루프 불변식은 `EX` `s₁:_,` `EX` `s₂:_,` `EX` `w:_,` `EX` `v:_,` `...`였는데, 여기서는 함축의 왼쪽에 있던 존재 양화된 변수들이 모두 선 위로 옮겨졌습니다. 바로 `s₁,` `s₂:` `val`과 `w,v:` `val`입니다.

루프 불변식의 PROP 부분은 `sigma` `=` `rev` `s₁` `++` `s₂`였고, 이것 역시 가설 `H`로 선 위에 옮겨졌습니다.

이제 루프 본문의 대입문 네 개를 차례로 순방향 기호 실행하고 싶습니다.

```coq
Fail forward.
```

하지만 `t=v→tail;`을 지나 forward로 나아갈 수는 없습니다. 그러려면 사전 조건에 `data_at` `sh` `t_list` `(_,_)` `v` 형태의 SEP 논리곱 항이 있어야 하는데, 그런 항이 없기 때문입니다. 사실은 그런 항이 있긴 하지만 `listrep` `s₂` `v` 안에 숨어 있습니다. 즉 `s₂`가 `nil`이 아닌 한 그런 논리곱 항이 존재합니다. s₂에 대해 경우 분석을 해 봅시다.

```coq
destruct s₂ as [ | h r].
 + (* s2=nil *)

   
```

`s₂=nil`이라고 합시다. `listrep`을 펼치면 . . .

```coq (links := 22)
   unfold listrep at 2.
```

그러면 `v=nullval`임을 알게 됩니다. 이 사실(또는 어떤 명제든)을 사전 조건에서 선 위로 옮기려면 `Intros`를 씁니다.

```coq
   Intros.
```

이제 선 위에 `v=nullval`과 `isptr` `v`가 있습니다. 이것은 모순입니다.

```coq
   subst. contradiction.

 + (* s₂=h::r *)

   
```

`s₂=h::r`이라고 합시다. `h::r`에 대한 `listrep` 논리곱 항을 펼친 뒤 다시 접을 수 있습니다. 왜 `unfold/fold`를 하는지 기억나지 않는다면, (fold와 unfold 사이의) 세미콜론을 마침표로 바꾸고 어떻게 되는지 보세요.

```coq (links := 23)
   unfold listrep at 2; fold listrep.
```

`listrep`의 정의에 따르면 주소 `v`에는 어떤 값 `y`와 (h,y)를 담은 리스트 셀이 존재해야 합니다. 그러니 `y`를 선 위로 옮겨 봅시다.

```coq
   Intros y.
```

이제 루프 본문을 `forward`로 지나갈 수 있을 만큼 적절한 SEP 논리곱 항들이 갖춰졌습니다.

```coq
   forward. (* t = v->tail *)
   forward. (* v->tail = w; *)
   forward. (* w = v; *)
   forward. (* v = t; *)
```

루프 본문의 끝에서는 루프 불변식을 다시 확립해야 합니다. 이 함축의 왼쪽은 (루프 본문을 실행한 뒤의) 현재 단언이고, 오른쪽은 그냥 우리의 루프 불변식입니다. (아쉽게도 `forward_while` 택틱은 존재 양화사들을 "언커링"해서 4-튜플을 바인딩하는 EX 하나로 만들어 놓았습니다.) 증명 목표가 복잡해 보이는 함축이니, `entailer!`가 이것을 조금 단순화할 수 있는지 봅시다.

```coq
   entailer!.
```

이제 네 개의 존재 양화사를 인스턴스화하도록 `s₁,s₂,w,v`에 새 값을 줄 수 있습니다. 각각 `h::s₁,r,v,y`입니다.

```coq (links := 24)
   Exists (h::s₁,r,v,y).
```

또다시 복잡해 보이는 함축이 나왔습니다. `entailer!`에게 이것을 좀 더 축약해 달라고 합시다.

```coq (links := 25)
   entailer!.
   × simpl. rewrite app_ass. auto.
   × unfold listrep at 3; fold listrep.
     Exists w. entailer!.

- (* 루프 이후 *)
  
```

(분리 논리를 포함한) 모든 호어 논리에서 늘 그렇듯이, while 루프의 사후 조건은 \{Inv /\\ not Test\}입니다. 여기서 Inv는 루프 불변식이고 Test는 루프 조건입니다. 여기서는 루프 불변식의 존재 양화 변수(EX)와 PROP가 모두 `s₁,s₂,w,v,HRE,H`로 선 위에 옮겨졌습니다.

`return` 문은 언제든 `forward`로 지나갈 수 있습니다.

```coq
forward. (* return w; *)
```

이제 (while 루프 이후의) 현재 단언이 함수의 사후 조건을 함축함을 증명해야 합니다. 이 함축의 왼쪽은 `return`을 `forward`로 지나가기 직전에 있던 것이고, 오른쪽은 지역 변수 등을 단순화해 없앤 뒤의 `reverse_spec` 사후 조건입니다. 여러 조건을 만족하는 포인터 `q`(여기서는 `x`라고 불립니다)를 제시해야 합니다. 여기서는 `x`가 `w`와 같아야 한다는 제약이 있으므로 쉽게 찾을 수 있습니다.

```coq (links := 26)
Exists w; entailer!.
rewrite (proj1 H₁) by auto.
unfold listrep at 2; fold listrep.
entailer!.
rewrite app_nil_r, rev_involutive.
auto.
Qed.
```

# 왜 분리 논리인가?
%%%
tag := "Verif_reverse-lab43"
file := "Why-separation-logic"
number := false
%%%

`reverse.c`에 대한 함수적 정확성 증명을 다시 살펴보면, 애초에 분리 논리가 왜 필요한지 분명하지 않을 수도 있습니다. 자세히 살펴봅시다.

먼저 우리는 `listrep`의 정의 안에 "분리"를 넣어 두었습니다. 우리의 정의는 다음과 같습니다.

```coq
Fixpoint listrep (sigma: list val) (p: val) : mpred :=
 match sigma with
 | h::hs ⇒ EX y:val, data_at Tsh t_list (h,y) p  ×  listrep hs y
 | nil ⇒  !! (p = nullval) && emp
 end.
```

비어 있지 않은 리스트의 경우, 머리 원소는

```coq
data_at Tsh t_list (h,y) p
```

로 기술되며, 이것은 (분리 논리곱 \* 에 의해) 리스트의 나머지 부분인

```coq
listrep hs y.
```

와 분리되어 있습니다. 이 분리 덕분에 연결 리스트 안에서 어떤 주소도 두 번 이상 쓰일 수 없습니다. 예를 들어 길이가 2 이상인 연결 리스트

```coq
listrep (a :: b :: l) x.
```

를 생각해 봅시다. 그러면 다음을 만족하는 두 주소 `y`와 `z`가 반드시 존재합니다.

```coq
data_at Tsh t_list (a,y) x ×
data_at Tsh t_list (b,z) y ×
listrep l z.
```

"분리 논리곱" `×`는 `x`와 `y`가 서로 달라야 한다는 것을 알려 줍니다! 형식적으로는 다음 두 보조정리를 증명할 수 있습니다.

```coq (links := 27)
Lemma listrep_len_ge2_fact: ∀ (a b x: val) (l: list val),
  listrep (a :: b :: l) x |--
  EX y: val, EX z: val,
      data_at Tsh t_list (a,y) x ×
      data_at Tsh t_list (b,z) y ×
      listrep l z.
Proof.
  intros.
  unfold listrep; fold listrep.
  Intros y z.
  Exists y z.
  cancel.
Qed.

Lemma listrep_len_ge2_address_different: ∀ (a b x y z: val) (l: list val),
  data_at Tsh t_list (a,y) x ×
  data_at Tsh t_list (b,z) y ×
  listrep l z |--
  !! (x ≠ y).
Proof.
  intros.
```

두 주소가 다르다는 것을 증명하기 위해 먼저 경우 분석을 합니다. `x` `=` `y`라면 다음 정리를 사용합니다.

```coq
  Check data_at_conflict.
    (* : forall (sh : Share.t) (t : type) (v v' : reptype t) (p : val),
         sepalg.nonidentity sh -> 0 < sizeof t ->
         data_at sh t v p * data_at sh t v' p |-- FF *)
```

이 정리는 `×`로 정의된 "분리"로부터 주소 별칭 배제(address anti-aliasing)를 유도할 수 있다는 뜻입니다. `x` `≠` `y`라면 오른쪽은 이미 증명된 것입니다.

```coq (links := 28)
  destruct (Val.eq x y); [| apply prop_right; auto].
  subst x.
  sep_apply (data_at_conflict Tsh t_list (a, y)).
  + auto.
  + entailer!.
Qed.
```

사실 `x≠y`라는 성질조차 충분히 강하지 않습니다! `x`가 레코드 `y`의 _어떤 필드_와도 겹치지 않는다는 것, 예를 들어 (C 표기법으로) `x` `!=` `&(y→tail)`이고 `&(x→tail)` `!=` `y`라는 것을 알아야 합니다. 그렇지 않으면 `y→tail`에 값을 저장할 때 `x→head`가 바뀌지 않는다는 것을 알 수 없습니다.

분리 논리 없이도 주소 별칭 배제를 위한 절을 추가로 써서 `listrep'`를 정의할 수는 있습니다. 예를 들어 길이가 3인 연결 리스트 `listrep` `(a` `::` `b` `::` `c` `::` `nil)` `x`는 다음과 같이 정의할 수 있습니다. `y`와 `z`가 존재하여, `x`에 `(a,` `y)`가 저장되어 있고, `y`에 `(b,` `z)`가 저장되어 있고, `z`에 `(c,` `nullval)`이 저장되어 있으며, `x`, `y`, `z`는 서로 다릅니다. 일반적으로 이런 단언은 (연결 리스트 길이의 함수로서) 길이의 제곱에 비례하여 길어집니다. 게다가 `x→head`가 `y→tail`과 같은 주소에 있지 않음을 보장하려면 단언이 훨씬 더 많이 필요합니다.

우리의 프로그램 정확성 증명에서는 서로 다른 `SEP` 절이 서로소인 힙 조각(heaplet)을 기술한다는 사실을 (암묵적으로) 실제로 사용합니다. 다음은 `body_reverse` 증명의 중간 단계 하나입니다.

(이처럼 중간 증명 목표를 따로 진술하는 일은 드뭅니다. 여기서는 분리 논리곱에 관한 요점을 보여 주기 위해 그렇게 합니다.)

```coq (links := 29)
Lemma body_reverse_step: ∀
  {Espec : OracleKind}
  (sigma : list val)
  (s₁ : list val)
  (h : val)
  (r : list val)
  (w v : val)
  (HRE : isptr v)
  (H : sigma = rev s₁ ++ h :: r)
  (y : val),
  semax (func_tycontext f_reverse Vprog Gprog nil)
    (PROP ( )
     LOCAL (temp _t y; temp _w w; temp _v v)
     SEP (listrep s₁ w; data_at Tsh t_list (h, y) v; listrep r y))
    (Ssequence
       (Sassign
          (Efield
             (Ederef (Etempvar _v (tptr (Tstruct _list noattr)))
                     (Tstruct _list noattr))
             _tail (tptr (Tstruct _list noattr)))
          (Etempvar _w (tptr (Tstruct _list noattr))))
       (Ssequence (Sset _w (Etempvar _v (tptr (Tstruct _list noattr))))
                  (Sset _v (Etempvar _t (tptr (Tstruct _list noattr))))))
    (normal_ret_assert
       (PROP ( )
        LOCAL (temp _v y; temp _w v; temp _t y)
        SEP (listrep s₁ w; data_at Tsh t_list (h, w) v; listrep r y))).
Proof.
  intros.
  abbreviate_semax.
```

이제 증명 목표는 다음과 같습니다.

```coq
semax Delta
  (PROP ( )
   LOCAL (temp _t y; temp _w w; temp _v v)
   SEP (listrep s₁ w; data_at Tsh t_list (h, y) v; listrep r y))
  ((_v → _tail) = _w; MORE_COMMANDS)
  POSTCONDITION.
```

다음 `forward` 택틱은 `v→tail` `=` `w`를 기호 실행합니다.

```coq
   forward. (* v->tail = w; *)
```

이 택틱은 사전 조건을 다음과 같이 바꿉니다.

```coq
PROP ( )
LOCAL (temp _t y; temp _w w; temp _v v)
SEP (listrep s₁ w; data_at Tsh t_list (h, w) v; listrep r y).
```

분리 논리곱 항 `data_at` `Tsh` `t_list` `(h,` `y)` `v`가 `data_at` `Tsh` `t_list` `(h,` `w)` `v`로 바뀌는 것은 문제가 없습니다. 그런데 `listrep` `s₁` `w` 같은 다른 분리 논리곱 항들은 왜 영향을 받지 않았을까요?

분리되어 있기 때문입니다! 분리 덕분에 주소 `v`는 `listrep` `s₁` `w`가 기술하는 연결 리스트에서 쓰이지 않음이 보장됩니다.

```coq
Abort.
```

C 프로그램이 포인터 자료 구조(또는 배열의 조각)를 조작할 때, 주소 별칭 배제는 그 정확성 증명에서 중요한 역할을 합니다. 분리 논리는 이런 구조의 갱신에 대해 추론하는 데 필수적입니다. Verifiable C의 SEP 절은 그 안의 모든 논리곱 항 사이의 분리를 보장합니다.

```coq
(* 2026-08-24 10:27 *)
```

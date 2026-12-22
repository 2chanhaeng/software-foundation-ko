import VersoManual
import SFVerso
import VC.Verif_append2.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Verif\\_append2: 마법 지팡이, 부분 자료 구조" =>
%%%
tag := "Verif_append2"
file := "Verif_append2"
number := false
%%%

# 분리 함의
%%%
tag := "Verif_append2-lab88"
file := "Separating-Implication"
number := false
%%%

분리 함의(separating implication)는 분리 논리의 또 다른 연산자입니다. Verifiable C에서는 `−∗`로 적습니다. 생김새 때문에 보통 "마법 지팡이(magic wand)"라고 부릅니다. 다음 `Locate` 명령과 `Check` 명령은 이 표기법의 정의와 타입 정보를 보여 줍니다.

```coq (links := 1)
Require VC.Preface. (* VST 버전이 올바른지 확인 *)

Require Import VST.floyd.proofauto.

Locate "−∗".
   (* Notation "P '−∗' Q" := wand P Q : logic (default interpretation) *)
Check wand. (* : mpred -> mpred -> mpred *)
```

분리 논리에서 힙 조각(heaplet, 메모리의 일부) `m`이 `P` `−∗` `Q`를 만족하는 필요충분조건은 다음과 같습니다. 가능한 모든 힙 조각 `n`에 대해, `n`과 `m`이 서로소이고 `n`이 `P`를 만족하면, `n`과 `m`을 합친 것이 `Q`를 만족합니다.

분리 함의에 관한 가장 중요한 증명 규칙은 수반 성질(adjoint property)입니다. 이 성질에 따르면 `P×Q`가 `R`을 유도하는 것과 `P`가 `Q−∗R`을 유도하는 것은 서로 필요충분조건입니다. Verifiable C에서는 이 규칙을 `wand_sepcon_adjoint`라고 부릅니다.

```coq
Check wand_sepcon_adjoint.
  (* : forall P Q R : mpred, P * Q |-- R   <->   P |-- Q −∗ R *)
```

이 성질 때문에 `−∗`를 `×`의 오른쪽 수반(right adjoint)이라고도 부릅니다. 명제 논리에서는 함의 `→`가 논리곱 `∧`의 오른쪽 수반입니다.

```coq (links := 2)
Lemma implies_and_adjoint:
   ∀ P Q R : Prop, (P ∧ Q → R)  ↔  (P → (Q → R)).
Proof. intuition. Qed.
```

이런 본질적인 유사성 때문에 `−∗`에 "분리 함의"라는 이름이 붙었습니다. 다음은 `−∗`의 또 다른 중요한 성질 두 가지인데, 명제 논리의 "함의"에 관한 대응 성질을 쉽게 찾아볼 수 있습니다.

분리 함의의 증명 규칙:

```coq
Check wand_derives.
  (* : forall P P' Q Q' : mpred,
       P' |-- P -> Q |-- Q' -> P −∗ Q |-- P' −∗ Q' *)

Check modus_ponens_wand.
  (*   : forall P Q : mpred, P * (P −∗ Q) |-- Q  *)
```

이제 수반 성질을 이용해 `−∗`에 관한 다른 분리 논리 규칙들을 증명하는 법을 익혀 봅시다. 쉬운 것부터 시작하겠습니다.

```coq (links := 3)
Lemma wand_trivial: ∀ P Q: mpred, P |-- Q −∗ (P × Q).
Proof.
  intros.
  rewrite <- wand_sepcon_adjoint.
  apply derives_refl.
Qed.
```

다음으로, `−∗`와 `×`에 대한 모두스 포넨스(modus ponens) 규칙을 수반 성질로부터 다시 증명해 보겠습니다.

```coq (links := 4)
Lemma modus_ponens_wand_from_adjoint: ∀ P Q : mpred, P × (P −∗ Q) |-- Q.
Proof.
  intros.
  rewrite sepcon_comm.
  rewrite → wand_sepcon_adjoint.
  apply derives_refl.
Qed.
```

이제 `wand_sepcon_adjoint`와 `modus_ponens_wand`를 이용해 `wand_derives`를 증명하세요. `sepcon_derives` 같은, `×`에 관한 다른 증명 규칙을 써도 됩니다. 또 `sep_apply` 택틱이 유용할 수도 있습니다.

## 연습문제: 별 2개, 표준: (wand\_derives)
%%%
tag := "Verif_append2-lab89"
number := false
%%%

```coq (links := 5)
Lemma wand_derives_from_adjoint_and_modus_ponens:
  ∀ P P' Q Q' : mpred, 
   P' |-- P  →  Q |-- Q'  →  P −∗ Q |-- P' −∗ Q'.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

정리 `wand_frame_ver`는 함의의 추이성에 대응하는 정리입니다. 뒤에서 보겠지만, 이 정리를 쓰면 마법 지팡이 프레임을 "수직으로 합성"할 수 있습니다.

```coq
Check wand_frame_ver.
  (*   : forall P Q R : mpred, (P −∗ Q) * (Q −∗ R) |-- P −∗ R  *)
```

`wand_sepcon_adjoint`와 `sep_apply` `(modus_ponens_wand` `...)`로 증명하세요.

## 연습문제: 별 2개, 표준: (wand\_frame\_ver)
%%%
tag := "Verif_append2-lab90"
number := false
%%%

```coq (links := 6)
Lemma wand_frame_ver_from_adjoint_and_modus_ponens:
  ∀ P Q R : mpred, (P −∗ Q) × (Q −∗ R) |-- P −∗ R.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

연습문제를 더 풀어 봅시다. `emp` `−∗` `emp`와 `emp`가 동치임을 증명하세요.

## 연습문제: 별 3개, 표준: (emp\_wand\_emp)
%%%
tag := "Verif_append2-lab91"
number := false
%%%

```coq (links := 7)
Lemma emp_wand_emp_right: emp |-- emp −∗ emp.
Proof.
(* 여기를 채우세요 *) Admitted.

Lemma emp_wand_emp_left: emp −∗ emp |-- emp.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

# 마법 지팡이로 표현한 리스트 세그먼트
%%%
tag := "Verif_append2-lab92"
file := "List-segments-by-magic-wand"
number := false
%%%

```coq (links := 8)
Require Import VC.append.
Require Import VC.Verif_append1.
```

{ref "Verif_append1"}[Verif\_append1]에서는 새로운 분리 논리 술어인 리스트 세그먼트를 재귀적으로 정의했습니다. 그 술어는 부분 연결 리스트를 담고 있는 힙 조각을 기술합니다.

이 장에서는 부분 자료 구조를 기술하는 다른 방법을 배웁니다. 바로 마법 지팡이를 양화사와 함께 쓰는 방법입니다.

이것은 자연스러운 발상입니다. 연결 리스트를 예로 들면, 부분 연결 리스트(즉 리스트 세그먼트)의 꼬리에 연결 리스트를 덧붙이면 머리에서 시작하는 완전한 연결 리스트가 됩니다. 따라서 부분 연결 리스트는 "덧붙인 리스트 −∗ 완전한 리스트"로 기술할 수 있습니다. 형식적으로는 다음과 같습니다.

```coq (links := 9)
Definition wlseg (contents: list val) (x y: val) : mpred :=
  ALL tail: list val, listrep tail y −∗ listrep (contents ++ tail) x.
```

여기서 "wlseg"의 "w"는 "wand"를 뜻합니다.

이 정의는 `lseg`와 아주 다르며 아름다울 만큼 간결하고, 트리 같은 다른 자료 구조로도 깔끔하게 일반화됩니다.

`wlseg`의 기본 성질 몇 가지를 증명해 봅시다. 다음 보조정리들은 마법 지팡이 식을 도입하는 방법(`emp_wlseg`와 `singleton_wlseg`), 마법 지팡이 식을 제거하는 방법(`wlseg_list`), 그리고 두 마법 지팡이 식을 합치는 방법(`wlseg_wlseg`)을 보여 줍니다.

이 정의에는 `−∗`와 전칭 양화사, 두 가지 논리 연산자가 있습니다. 앞에서 `×`와 `−∗`에 관한 성질을 증명하는 법을 배웠습니다. 전칭 양화사에 관한 성질을 증명할 때는 `allp_left`와 `allp_right`를 사용합니다.

```coq
Check allp_left.
  (*  : forall (P : ?B -> mpred) (x : ?B) (Q : mpred),
       P x |-- Q -> ALL x : _ , P x |-- Q   *)
Check allp_right.
  (*  : forall (P : mpred) (Q : ?B -> mpred),
       (forall v : ?B, P |-- Q v) -> P |-- ALL x : _ , Q x  *)
```

`wlseg`의 첫 번째 성질은 `emp`로부터 `wlseg`를 도입할 수 있다는 것입니다.

```coq (links := 10)
Lemma emp_wlseg: ∀ (x: val),
  emp |-- wlseg [] x x.
Proof.
  intros.
  unfold wlseg.
  apply allp_right; intro tail.
  rewrite <- wand_sepcon_adjoint.
  rewrite emp_sepcon.
  simpl app.
  apply derives_refl.
Qed.
```

다음으로, 두 `wlseg` 술어를 하나로 합칠 수 있음을 보입니다.

```coq (links := 11)
Lemma wlseg_wlseg: ∀ (s₁ s₂: list val) (x y z: val),
  wlseg s₂ y z × wlseg s₁ x y |-- wlseg (s₁ ++ s₂) x z.
Proof.
 intros.
 unfold wlseg.
```

먼저 오른쪽에 있는 전칭 양화된 변수 `tail`을 꺼냅니다.

```coq
 apply allp_right; intro tail.
```

다음으로, 왼쪽에서 양화된 첫 번째 `tail0`을 `tail`로 인스턴스화합니다.

```coq
 rewrite → wand_sepcon_adjoint.
 apply (allp_left _ tail).
 rewrite <- wand_sepcon_adjoint.
```

그런 다음, 왼쪽에서 양화된 나머지 `tail0`을 `s₂` `++` `tail`로 인스턴스화합니다.

```coq (links := 12)
 rewrite sepcon_comm, → wand_sepcon_adjoint.
 apply (allp_left _ (s₂ ++ tail)).
 rewrite <- wand_sepcon_adjoint, sepcon_comm.
```

마지막으로 wand\_frame\_ver로 증명을 마칩니다.

```coq (links := 13)
 rewrite <- app_assoc.
 apply wand_frame_ver.
Qed.
```

이 정리 `wlseg_wlseg`는 `lseg_lseg`와 같은 형태입니다. 사실 `lseg`에 관한 성질과 `wlseg`에 관한 성질은 매우 비슷합니다. 다음 연습문제는 `singleton_lseg`와 `lseg_list`에 대응하는 성질을 증명하는 것입니다.

## 연습문제: 별 2개, 표준: (singleton\_wlseg)
%%%
tag := "Verif_append2-lab93"
number := false
%%%

```coq (links := 14)
Lemma singleton_wlseg: ∀ (a: val) (x y: val),
  data_at Tsh t_list (a, y) x |-- wlseg [a] x y.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준: (wlseg\_list)
%%%
tag := "Verif_append2-lab94"
number := false
%%%

```coq (links := 15)
Lemma wlseg_list: ∀ (s₁ s₂: list val) (x y: val),
  wlseg s₁ x y × listrep s₂ y |-- listrep (s₁ ++ s₂) x.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

# `wlseg`를 이용한 `append` 함수의 증명
%%%
tag := "Verif_append2-lab95"
file := "Proof-of-the-append-function-by-wlseg"
number := false
%%%

이제 C 프로그램 `append`의 정확성을 다시 증명할 준비가 되었습니다. 이번에는 `wlseg`를 써서 루프 불변식을 적겠습니다.

## 연습문제: 별 3개, 표준: (body\_append\_alter2)
%%%
tag := "Verif_append2-lab96"
number := false
%%%

```coq (links := 16)
Lemma body_append_alter2: semax_body Vprog Gprog f_append append_spec.
Proof.
start_function.
forward_if. (* if (x == NULL) *)
- (* if-then 경우 *)
  rewrite (listrep_null _ x) by auto.
  (* 여기를 채우세요 *) admit.
- (* if-else 경우 *)
  rewrite (listrep_nonnull _ x) by auto.
  Intros h r u.
  forward. (* t = x; *)
  forward. (* u = t -> tail; *)
```

여기서는 `wlseg`로 리스트 세그먼트를 표현합니다.

```coq (links := 17)
  forward_while
    (EX s1a: list val, EX b: val, EX s1c: list val, EX t: val, EX u: val,
       PROP (s₁ = s1a ++ b :: s1c)
       LOCAL (temp _x x; temp _t t; temp _u u; temp _y y)
       SEP (wlseg s1a x t;
            data_at Tsh t_list (b, u) t;
            listrep s1c u;
            listrep s₂ y))%assert.
 + (* 현재 단언이 루프 불변식을 함의함 *)
   
```

현재 단언으로부터 루프 불변식을 유도할 때 핵심은 `wlseg`를 도입하는 것입니다. 여기서는 `emp_wlseg`가 도움이 될 것입니다.

```coq
  (* 여기를 채우세요 *) admit.
 + (* 루프 조건 검사를 안전하게 실행할 수 있음 *)
     entailer!.
 + (* 루프 본문이 불변식을 보존함 *)
   
```

루프 본문을 한 단계씩 진행하세요. 그 과정에서 `forward`로 진행할 기회를 드러내기 위해 현재 단언에 다른 변환도 가해야 할 것입니다. 루프 본문의 끝에서는 `s1a`에 대한 리스트 세그먼트와 `b`에 대한 단일 셀이 내용이 `s1a` `++` `b` `::` `nil`인 더 긴 리스트 세그먼트를 이룬다는 것을 증명해야 합니다. 이때 `singleton_wlseg`와 `wlseg_wlseg`가 유용할 것입니다.

```coq
  (* 여기를 채우세요 *) admit.
 + (* 루프 이후 *)
   
```

return 명령을 기호 실행한 뒤에는 `s1a`에 대한 리스트 세그먼트, `b`에 대한 단일 셀, 그리고 `s₂`에 대한 또 다른 연결 리스트로부터 내용이 `s1a` `++` `b` `::` `s₂`인 하나의 연결 리스트를 만들어 내야 합니다. 이때 `singleton_wlseg`와 `wlseg_list`가 유용할 것입니다.

```coq
  (* 여기를 채우세요 *) admit.
(* 여기를 채우세요 *) Admitted.
☐
```

# 일반적인 아이디어: 프레임으로서의 마법 지팡이
%%%
tag := "Verif_append2-lab97"
file := "The-general-idea-magic-wand-as-frame"
number := false
%%%

위의 증명 스크립트를 되짚어 봅시다. 루프에 들어가기 전에 먼저 `emp`로부터 `wlseg` `[]` `x` `x`를 유도합니다. 루프 본문을 한 번 반복할 때마다 단일 원소 리스트 세그먼트 조각 `wlseg` `[b]` `t` `u`를 여기에 합칩니다. 루프를 빠져나오면 `s₁` `=` `s1a` `++` `[b]`인 `wlseg` `[s1a]` `x` `t`를 얻습니다. 마지막으로 이 리스트 세그먼트를 꼬리 `listrep` `([b]` `++` `s₂)` `t`와 합치면 `listrep` `(s₁` `++` `s₂)` `x`가 됩니다.

증명에서 리스트 세그먼트가 도입되는 곳부터 합치기를 통해 리스트 세그먼트가 제거되는 곳까지, C 프로그램은 그 `wlseg` 술어가 기술하는 부분 메모리를 전혀 수정하지 않습니다. 분리 논리에서는 이런 분리 논리곱 항을 "프레임"이라고 부릅니다. 따라서 여기서의 일반적인 아이디어는 마법 지팡이 식으로 부분 자료 구조를 기술하고, 이 마법 지팡이 식이 프로그램 검증에서 프레임 역할을 하게 한다는 것입니다.

`body_append_alter2`의 증명에는 `wlseg`의 성질 네 가지, 즉 `emp_wlseg`, `singleton_wlseg`, `wlseg_wlseg`, `wlseg_list`만 있으면 됩니다. 이 성질들은 `wlseg` 술어를 도입하고, 합치고, 제거하는 데 쓰입니다. 다음은 이런 구체적인 규칙을 넘어서는 일반적인 패턴 몇 가지입니다.

```coq (links := 18)
Lemma wandQ_frame_elim_mpred: ∀ {A: Type} (P Q: A → mpred) (a: A),
  (ALL x : A, P x −∗ Q x) × P a |-- Q a.
Proof.
  intros.
  rewrite → wand_sepcon_adjoint.
  apply (allp_left _ a).
  apply derives_refl.
Qed.
```

다음 보조정리 이름의 "ver"는 마법 지팡이 프레임의 "수직 합성(vertical composition)"을 뜻합니다. 한 마법 지팡이 프레임이 다른 마법 지팡이 프레임 안에 중첩됩니다.

```coq (links := 19)
Lemma wandQ_frame_ver_mpred: ∀ {A: Type} (P Q R: A → mpred),
  (ALL x : A, P x −∗ Q x) × (ALL x: A, Q x −∗ R x) |-- ALL x: A, P x −∗ R x.
Proof.
  intros.
  apply allp_right; intro a.
  rewrite → wand_sepcon_adjoint.
  apply (allp_left _ a).
  rewrite <- wand_sepcon_adjoint.
  rewrite sepcon_comm, → wand_sepcon_adjoint.
  apply (allp_left _ a).
  rewrite <- wand_sepcon_adjoint, sepcon_comm.
  apply wand_frame_ver.
Qed.
```

# 사례 연구: 연결 리스트 상자에 대한 리스트 세그먼트
%%%
tag := "Verif_append2-lab98"
file := "Case-study-list-segments-for-linked-list-box"
number := false
%%%

다음 연습문제에서는 프레임으로서의 마법 지팡이 기법을 조금 다른 자료 구조에 적용해 봅니다.

다음 C 함수 `append2`를 생각해 봅시다.

```
struct list * append2 (struct list * x, struct list * y) {
  struct list **retp, **curp;
  retp = & x;
  curp = & x;
  while ( *curp != NULL ) {
    curp = & (( *curp ) -> tail);
  }
  *curp = y;
  return *retp;
}
```

비교를 위해, 이것이 `append`입니다.

```
struct list *append (struct list *x, struct list *y) {
  struct list *t, *u;
  if (x==NULL)
    return y;
  else {
    t = x;
    u = t->tail;
    while (u!=NULL) {
      t = u;
      u = t->tail;
    }
    t->tail = y;
    return x;
  }
}
```

`append`에서 `u`는 매 반복이 끝날 때마다 항상 `t` `→` `tail`과 같습니다. 루프를 빠져나올 때 `u`의 값은 항상 널이지만, 그것은 중요하지 않습니다. 더 중요한 것은 그 널 값을 읽어 온 주소입니다. 메모리의 그 위치에 새 값이 저장될 것이기 때문입니다. 프로그램 변수 `t`는 그 주소를 기억하는 데 쓰입니다.

C 함수 `append2`는 연결 리스트 이어 붙이기를 다른 방식으로 구현합니다. 이 함수에서 `curp`의 값은 연결 리스트 안의 주소가 아닙니다. 대신 연결 리스트의 주소가 메모리의 어디에 저장되어 있는지를 기록합니다. 구체적으로 말하면, `curp`가 머리 포인터 `x`를 가리킬 때 `curp`의 값은 `x`의 주소입니다. `curp`가 연결 리스트 중간의 어떤 노드를 가리킬 때 `curp`의 값은 바로 앞 노드의 `tail` 필드의 주소입니다. 이렇게 구현하면 처음에 `x`가 널인지 검사할 필요가 없습니다.

다음 분리 논리 술어가 이 자료 구조를 정의합니다.

```coq (links := 20)
Definition t_list_box := tptr t_list.

Definition listboxrep (contents: list val) (x: val) :=
  EX y: val, data_at Tsh t_list_box y x × listrep contents x.

Definition lbseg (contents: list val) (x y: val) :=
  ALL tail: list val, listboxrep tail y −∗ listboxrep (contents ++ tail) x.
```

앞에서 `emp_wlseg`, `singleton_wlseg`, `wlseg_list`, `wlseg_wlseg`를 증명하여 마법 지팡이 식을 도입하고, 제거하고, 합칠 수 있음을 보였습니다. 이제 여러분이 할 일은 `lbseg`의 성질을 증명하는 것입니다. 힌트: `wlseg`의 성질을 증명하는 것과 `lbseg`의 성질을 증명하는 것은 매우 비슷할 것입니다.

## 연습문제: 별 1개, 표준: (emp\_lbseg)
%%%
tag := "Verif_append2-lab99"
number := false
%%%

`emp`로부터 마법 지팡이 식 `lbseg`를 도입하기.

```coq (links := 21)
Lemma emp_lbseg: ∀ (x: val),
  emp |-- lbseg [] x x.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준: (lbseg\_lbseg)
%%%
tag := "Verif_append2-lab100"
number := false
%%%

두 마법 지팡이 식을 합치기.

```coq (links := 22)
Lemma lbseg_lbseg: ∀ (s₁ s₂: list val) (x y z: val),
  lbseg s₂ y z × lbseg s₁ x y |-- lbseg (s₁ ++ s₂) x z.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준: (listbox\_lbseg)
%%%
tag := "Verif_append2-lab101"
number := false
%%%

마법 지팡이 식을 제거하기.

```coq (links := 23)
Lemma listbox_lbseg: ∀ (s₁ s₂: list val) (x y: val),
  lbseg s₁ x y × listboxrep s₂ y |-- listboxrep (s₁ ++ s₂) x.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

# 비교와 연결: `lseg` 대 `wlseg`
%%%
tag := "Verif_append2-lab102"
file := "Comparison-and-connection-lseg-vs-wlseg"
number := false
%%%

지금까지 리스트 세그먼트에 대한 분리 논리 술어를 정의하는 서로 다른 두 가지 방법을 살펴보았습니다. {ref "Verif_append1"}[Verif\_append1]에서는 리스트에 대한 재귀적 정의로 이 술어를 정의했습니다. 이 장에서는 양화된 마법 지팡이 식을 사용합니다. 그렇다면 자연스럽게 이런 질문이 떠오릅니다. `lseg`와 `wlseg`는 어떤 관계일까요? 둘은 서로 동치일까요? 다음 정리들이 간단한 답을 줍니다.

우선, 재귀적으로 정의된 `lseg`는 `wlseg`보다 논리적으로 더 강한 술어입니다.

```coq (links := 24)
Lemma lseg2wlseg: ∀ s x y, lseg s x y |-- wlseg s x y.
Proof.
  intros.
  unfold wlseg.
  apply allp_right; intros tail.
  rewrite <- wand_sepcon_adjoint.
  sep_apply (lseg_list s tail x y).
  apply derives_refl.
Qed.
```

몇몇 특수한 경우에는 `wlseg`도 `lseg`를 유도합니다.

```coq (links := 25)
Lemma wlseg2lseg_nullval: ∀ s x, wlseg s x nullval |-- lseg s x nullval.
Proof.
  intros.
  unfold wlseg.
  apply allp_left with (@nil val).
  unfold listrep at 1.
  rewrite prop_true_andp by auto.
  entailer!.
  rewrite app_nil_r.
```

이제 증명 목표는 "마법 지팡이 식이 마법 지팡이가 없는 어떤 단언을 유도한다"는 형태입니다. 왼쪽에 있는 마법 지팡이를 제거할 좋은 방법이 없기 때문에 보통 이런 목표는 어려운 과제입니다. 하지만 이 증명 목표는 특별합니다. 왼쪽에 분리 논리곱 항 `emp`를 하나 더 붙이고 `modus_ponens_wand`를 써서 마법 지팡이를 제거할 수 있습니다.

```coq (links := 26)
  rewrite <- (emp_sepcon (emp −∗ listrep s x)).
  sep_apply (modus_ponens_wand emp (listrep s x)).
```

그러면 나머지는 쉽습니다!

```coq (links := 27)
  apply listrep2lseg.
Qed.
```

위의 두 보조정리를 합치면, 널을 향하는 `wlseg`가 `lseg`와 같다는 것을 알 수 있습니다.

```coq (links := 28)
Lemma wlseg_nullval: ∀ s x, wlseg s x nullval = lseg s x nullval.
Proof.
  intros.
  apply pred_ext.
  + apply wlseg2lseg_nullval.
  + apply lseg2wlseg.
Qed.

Corollary wlseg_listrep_equiv: ∀ s x, wlseg s x nullval = listrep s x.
Proof.
  intros.
  rewrite wlseg_nullval, lseg_listrep_equiv.
  reflexivity.
Qed.
```

하지만 일반적으로 `wlseg`가 `lseg`를 유도하지는 않습니다. 앞서 말했듯이 왼쪽의 마법 지팡이를 제거하기는 어렵습니다. `y` `≠` `nullval`일 때는 `(wlseg` `s` `x` `y)` 안의 전칭 양화된 변수 `tail`을 인스턴스화해서 `emp` `−∗` `_` 꼴을 얻을 수 없습니다. 다음은 `wlseg`에서 `lseg`로의 일반적인 함축에 대한 반례입니다. 한편으로는 `data_at_` `Tsh` `t_list` `y` `⊢/-` `lseg` `[a]` `x` `y`임이 자명합니다. 다른 한편으로는 `data_at_` `Tsh` `t_list` `y` `|--` `wlseg` `[a]` `x` `y`가 성립합니다. 다음 정리를 보세요.

```coq (links := 29)
Lemma wlseg_weird: ∀ a x y,
  data_at_ Tsh t_list y |-- wlseg [a] x y.
Proof.
  intros.
  unfold wlseg.
  apply allp_right; intros s.
  rewrite <- wand_sepcon_adjoint.
  destruct s.
  + unfold listrep at 1.
    entailer!.
    destruct H as [H _].
    contradiction.
  + unfold listrep at 1; fold listrep.
    Intros u.
    sep_apply (data_at_conflict Tsh t_list (default_val t_list) (v, u) y); auto.
    entailer!.
Qed.

(* 2026-08-24 10:27 *)
```

import VersoManual
import SFVerso
import VC.Verif_triang.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Verif\\_triang: 스택 함수의 클라이언트" =>
%%%
tag := "Verif_triang"
file := "Verif_triang"
number := false
%%%

```coq (links := 1)
Require VC.Preface. (* 올바른 버전의 VST인지 확인합니다 *)
Require Import VST.floyd.proofauto.
Require Import VST.floyd.library.
Require Import VC.stack.
#[export] Instance CompSpecs : compspecs. make_compspecs prog. Defined.
Definition Vprog : varspecs. mk_varspecs prog. Defined.
```

다음은 스택 ADT의 클라이언트인 몇 가지 함수(`stack.c`에 있음)입니다. 먼저 수 1,2,...,n을 스택에 푸시한 다음, 스택에서 그 수들을 팝하면서 모두 더합니다. 이렇게 하면 n번째 삼각수 1+2+...+n = n(n+1)/2를 계산하게 됩니다.

```
void push_increasing (struct stack *st, int n) {
  int i;
  i=0;
  while (i<n) {
     i++;
     push(st,i);
  }
}

int pop_and_add (struct stack *st, int n) {
  int i=0;
  int t, s=0;
  while (i<n) {
    t=pop(st);
    s += t;
    i++;
  }
  return s;
}

int main (void) {
  struct stack *st;
  int i,t,s;
  st = newstack();
  push_increasing(st, 10);
  s = pop_and_add(st, 10);
  return s;
}
```

이 프로그램을 검증해 봅시다!

# 정수를 사용한 증명
%%%
tag := "Verif_triang-lab55"
file := "Proofs-with-integers"
number := false
%%%

자연수의 산술 공리는 그리 깔끔하지 않습니다. 예를 들어 `a-b+b=a`가 성립하리라 기대할 수도 있지만, 사실은 그렇지 않습니다.

```coq (links := 2)
Lemma nat_sub_add_yuck:
  ¬ (∀ a b: nat, a-b+b=a)%nat.
Proof.
intros.
intro.
specialize (H 0 1)%nat.
simpl in H. inversion H.
Qed.
```

이것만 봐도, 음수가 존재하지 않았다면 음수를 만들어 내야 했을 것임을 알 수 있습니다! 다른 많은 분야의 수학에서처럼, 프로그램에 대해 추론할 때도 정수를 사용해야 합니다. Rocq에서는 이 타입을 `Z`라고 부릅니다.

```coq (links := 3)
Lemma Z_sub_add_ok:
  ∀ a b : Z, a-b+b=a.
Proof. intros. lia. Qed.
```

Z 타입에도 귀납적 정의가 있기는 합니다...

```coq
Print Z.
(* Inductive Z : Set := Z0 : Z | Zpos : positive -> Z | Zneg : positive -> Z *)
```

하지만 우리는 대개 Rocq 라이브러리에 있는 보조정리(Rocq 개발자들이 귀납적 정의로부터 증명해 둔 것)를 사용해서 Z에 대해 _추상적으로_ 추론하는 편을 선호합니다. 이 Inductive 정의로부터 자동으로 유도되는 Z의 귀납 원리는 우리가 보통 쓰고 싶은 귀납 원리가 아닙니다!

Z 위의 재귀 함수 하나를 생각해 봅시다. `5`를 리스트 `5::4::3::2::1::nil`로 바꾸는 함수입니다. 자연수에서는 이런 함수를 쉽게 정의할 수 있습니다.

```coq (links := 4)
Fixpoint decreasing_nat (n: nat) : list nat :=
 match n with S n' ⇒ n :: decreasing_nat n' | O ⇒ nil end.
```

하지만 정수 `Z`에서는 후속자(successor)에 대해 단순히 패턴 매칭을 할 수 없습니다...

```coq (links := 5)
Fail Fixpoint decreasing_Z (n: Z) : list Z :=
 match n with Z.succ n' ⇒ n :: decreasing_Z n' | 0 ⇒ nil end.
```

... Z.succ는 생성자가 아니라 함수이기 때문입니다.

Z의 감소하는 리스트를 만드는 함수를 정의하는 방법은 두 가지가 있습니다. 첫째로, `Z.of_nat`과 `Z.to_nat`을 사용할 수 있습니다.

```coq (links := 6)
Fixpoint decreasing_Z1_aux (n: nat) : list Z :=
  match n with
  | S n' ⇒ Z.of_nat n :: decreasing_Z1_aux n'
  | O ⇒ nil
  end.
Definition decreasing_Z₁ (n: Z) : list Z :=
     decreasing_Z1_aux (Z.to_nat n).
```

이 방법도 동작하기는 하지만, 증명할 때 Z와 nat 사이를 자주 오가야 해서 번거로울 것입니다. 가능하다면 되도록 정수 안에 머무르고 싶습니다. 그래서 다른 방법을 소개합니다.

```coq (links := 7)
Check Z_gt_dec. (*   : forall x y : Z, {x > y} + {~ x > y} *)

Function decreasing (n: Z) {measure Z.to_nat n}:=
 if Z_gt_dec n 0 then n :: decreasing (n-1) else nil.
Proof.
```

Function을 정의할 때는 `measure`, 즉 인자 타입(이 경우 Z)에서 자연수로 가는 함수를 제공해야 하고, 그다음에는 함수 본문 안의 각 재귀 호출이 이 measure를 감소시킨다는 것을 증명해야 합니다. 이 경우에는 재귀 호출이 하나뿐이므로 증명 의무도 하나뿐입니다. `n>0`이면 `Z.to_nat` `(n-1)` `<` `Z.to_nat` `n`임을 보이면 됩니다.

```coq
lia.
Defined. (* Function 선언은 Qed 대신 Defined로 끝내세요.
 그래야 Rocq가 계산에서 여러분의 함수를 사용할 수 있습니다. *)
```

## 연습문제: 별 2개, 표준 (Zinduction)
%%%
tag := "Verif_triang-lab56"
number := false
%%%

Rocq의 Z에 대한 표준 귀납 원리는 우리가 보통 원하는 것이 아니므로, 좀 더 자연스러운 귀납 원리(induction scheme)를 정의해 봅시다.

```coq (links := 8)
Lemma Zinduction: ∀  (P: Z → Prop),
  P 0 →
  (∀ i, 0 < i → P (i-1) → P i) →
  ∀ n, 0 ≤ n → P n.
Proof.
intros.
rewrite <- (Z2Nat.id n) in × by lia.
set (j := Z.to_nat n) in ×. clearbody j.
Check inj_S. (* 힌트! 이것이 유용할 수 있습니다 *)
Print Z.succ. (* 힌트! Z.succ(x)를 펼치면 x+1이 됩니다 *)
(* 여기를 채우세요 *) Admitted.
☐
```

## n번째 삼각수에 관한 정리
%%%
tag := "Verif_triang-lab57"
number := false
%%%

```coq (links := 9)
Definition add_list: list Z → Z := fold_right Z.add 0.
```

### 연습문제: 별 2개, 표준 (add\_list\_decreasing)
%%%
tag := "Verif_triang-lab58"
number := false
%%%

정리: 리스트 `(n)::(n-1)::` `...` `::` `2::1`의 합은 `n*(n+1)/2`입니다.

```coq (links := 10)
Lemma add_list_decreasing_eq_alt: ∀ n,
  0 ≤ n →
  (2 × (add_list (decreasing n)))%Z = (n × (n+1))%Z.
Proof.
  intros.
  pattern n; apply Zinduction.
  - reflexivity.
  - intros.
```

경고! `Function`으로 정의한 함수는 펼치지 마세요! 다음 줄에서 `(* 주석 *)` 괄호를 잠시 지우고 어떤 일이 일어나는지 확인해 보세요!

```coq
(*  unfold decreasing. *)
```

`decreasing`을 펼치는 대신, Rocq가 이 Function에 대해 마법처럼 자동으로 정의해 주는 등식을 사용합니다. `Search` `decreasing.` 명령을 실행해서 Rocq가 새 `Function`에 대해 정의해 준 추론 원리를 모두 살펴보세요. 우리는 다음 것을 사용하겠습니다.

```coq (links := 11)
Check decreasing_equation.

    rewrite decreasing_equation.
```

이 보조정리를 증명하는 동안 `ring_simplify` 택틱이 유용할 수 있습니다. Rocq 참조 매뉴얼에서 이 택틱에 대해 읽어 보세요. 간단히 말하면, 곱셈과 덧셈이 들어 있는 식을 받아서 단순화해 줍니다. 하지만 `ring_simplify` 없이도 Z.add와 Z.mul에 관한 보조정리로 평범하게 재작성하는 것만으로 이 증명을 해낼 수 있습니다.

```coq (links := 12)
(* 여기를 채우세요 *) Admitted.

Lemma add_list_decreasing_eq: ∀ n,
  0 ≤ n →
  add_list (decreasing n) = n × (n+1) / 2.
Proof.
  intros.
  apply Z.div_unique_exact.
(* 여기를 채우세요 *) Admitted.
☐
```

## Verif\_stack.v에서 복사한 정의
%%%
tag := "Verif_triang-lab59"
number := false
%%%

여기서는 Verif\_stack.v의 내용 일부를 반복합니다. 보통은 .c 파일을 별도의 모듈로 나누고 Verifiable C 증명도 별도의 모듈에서 하겠지만, 이 예제에서는 모듈을 생략합니다. "Verif\_stack.v에서 반복한 내용 끝"까지 그냥 건너뛰세요.

분리 논리로 작성한 연결 리스트의 명세

```coq (links := 13)
Fixpoint listrep (il: list Z) (p: val) : mpred :=
 match il with
 | i::il' ⇒ EX y: val,
        malloc_token Ews (Tstruct _cons noattr) p ×
        data_at Ews (Tstruct _cons noattr) (Vint (Int.repr i),y) p ×
        listrep il' y
 | nil ⇒ !! (p = nullval) && emp
 end.

Lemma listrep_local_prop: ∀ il p, listrep il p |--
        !! (is_pointer_or_null p  ∧ (p=nullval ↔ il=nil)).
Proof.
induction il; intro; simpl.
entailer!. intuition.
Intros y.
entailer!.
split; intros. subst.
eapply field_compatible_nullval; eauto.
inversion H₃.
Qed.
#[export] Hint Resolve listrep_local_prop : saturate_local.

Lemma listrep_valid_pointer:
  ∀ il p,
   listrep il p |-- valid_pointer p.
Proof.
(* 여기를 채우세요 *) Admitted.
#[export] Hint Resolve listrep_valid_pointer : valid_pointer.
```

스택 자료 구조의 명세

```coq (links := 14)
Definition stack (il: list Z) (p: val) :=
 EX q: val,
  malloc_token Ews (Tstruct _stack noattr) p ×
  data_at Ews (Tstruct _stack noattr) q p × listrep il q.

Lemma stack_local_prop: ∀ il p, stack il p |--  !! (isptr p).
Proof.
(* 여기를 채우세요 *) Admitted.
#[export] Hint Resolve stack_local_prop : saturate_local.

Lemma stack_valid_pointer:
  ∀ il p,
   stack il p |-- valid_pointer p.
Proof.
(* 여기를 채우세요 *) Admitted.
#[export] Hint Resolve stack_valid_pointer : valid_pointer.

Definition newstack_spec : ident × funspec :=
 DECLARE _newstack
 WITH gv: globals
 PRE [ ]
    PROP () PARAMS() GLOBALS(gv) SEP (mem_mgr gv)
 POST [ tptr (Tstruct _stack noattr) ]
    EX p: val, PROP ( ) RETURN (p) SEP (stack nil p; mem_mgr gv).

Definition push_spec : ident × funspec :=
 DECLARE _push
 WITH p: val, i: Z, il: list Z, gv: globals
 PRE [ tptr (Tstruct _stack noattr), tint ]
    PROP (Int.min_signed ≤ i ≤ Int.max_signed)
    PARAMS (p; Vint (Int.repr i)) GLOBALS(gv)
    SEP (stack il p; mem_mgr gv)
 POST [ tvoid ]
    PROP ( ) RETURN() SEP (stack (i::il) p; mem_mgr gv).

Definition pop_spec : ident × funspec :=
 DECLARE _pop
 WITH p: val, i: Z, il: list Z, gv: globals
 PRE [ tptr (Tstruct _stack noattr) ]
    PROP ()
    PARAMS (p) GLOBALS(gv)
    SEP (stack (i::il) p; mem_mgr gv)
 POST [ tint ]
    PROP ( ) RETURN (Vint (Int.repr i)) SEP (stack il p; mem_mgr gv).
```

(Verif\_stack.v에서 반복한 내용 끝)

# 스택 클라이언트 함수의 명세
%%%
tag := "Verif_triang-lab60"
file := "Specification-of-the-stack-client-functions"
number := false
%%%

몇 분 정도 시간을 들여 이 함수 명세(funspec)들을 살펴보고 stack.c의 구현과 비교하면서, 왜 이것들이 적절한 명세일 수 있는지 이해해 보세요.

```coq (links := 15)
Definition push_increasing_spec :=
 DECLARE _push_increasing
 WITH st: val, n: Z, gv: globals
 PRE [ tptr (Tstruct _stack noattr), tint ]
   PROP (0 ≤ n ≤ Int.max_signed)
   PARAMS (st; Vint (Int.repr n)) GLOBALS(gv)
   SEP (stack nil st; mem_mgr gv)
 POST [ tvoid ]
   PROP() RETURN() SEP (stack (decreasing n) st; mem_mgr gv).

Definition pop_and_add_spec :=
 DECLARE _pop_and_add
 WITH st: val, il: list Z, gv: globals
 PRE [ tptr (Tstruct _stack noattr), tint ]
   PROP (Zlength il ≤ Int.max_signed;
         Forall (Z.le 0) il;
         add_list il ≤ Int.max_signed)
   PARAMS (st; Vint (Int.repr (Zlength il))) GLOBALS(gv)
   SEP (stack il st; mem_mgr gv)
 POST [ tint ]
   PROP()
   RETURN (Vint (Int.repr (add_list il)))
   SEP (stack nil st; mem_mgr gv).

Definition main_spec :=
 DECLARE _main
 WITH gv: globals
 PRE [ ] main_pre prog tt gv
 POST [ tint ]
   PROP( ) RETURN (Vint (Int.repr 55)) SEP( TT ).
```

모든 함수 명세를 한데 모으기

```coq (links := 16)
Definition Gprog : funspecs :=
        ltac:(with_library prog [
                   newstack_spec; push_spec; pop_spec;
                   push_increasing_spec; pop_and_add_spec; main_spec
 ]).
```

# 스택 클라이언트 함수 본문의 증명
%%%
tag := "Verif_triang-lab61"
file := "Proofs-of-the-stack-client-function-bodies"
number := false
%%%

## 연습문제: 별 3개, 표준 (body\_push\_increasing)
%%%
tag := "Verif_triang-lab62"
number := false
%%%

```coq (links := 17)
Lemma body_push_increasing: semax_body Vprog Gprog
                         f_push_increasing push_increasing_spec.
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준 (add\_list\_lemmas)
%%%
tag := "Verif_triang-lab63"
number := false
%%%

```coq (links := 18)
Lemma add_list_app:
  ∀ al bl, add_list (al++bl) = add_list al + add_list bl.
(* 여기를 채우세요 *) Admitted.

Lemma add_list_nonneg:
 ∀ il,
  Forall (Z.le 0) il →
  0 ≤ add_list il.
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준 (add\_list\_sublist\_bounds)
%%%
tag := "Verif_triang-lab64"
number := false
%%%

```coq (links := 19)
Lemma add_list_sublist_bounds:
 ∀ lo hi K il,
  0 ≤ lo ≤ hi →
  hi ≤ Zlength il →
  Forall (Z.le 0) il →
  0 ≤ add_list il ≤ K →
  0 ≤ add_list (sublist lo hi il) ≤ K.
Proof.
```

힌트: 귀납법은 필요 없습니다. 유용한 보조정리는 `sublist_same,` `sublist_split,` `add_list_nonneg,` `add_list_app,` `Forall_sublist`입니다. 그리고 `hint` 택틱을 사용해서 `list_solve` 택틱이 언제 유용한지 알아보세요.

```coq
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 표준 (add\_another)
%%%
tag := "Verif_triang-lab65"
number := false
%%%

정수 리스트 `il`이 있다고 해 봅시다. `il` `=` `[5;4;3;2;1]`이고, `Znth` `0` `il` `=` `5`, `Znth` `4` `il` `=` `1`, `Zlength` `il` `=` `5`입니다. 이제 이 원소들을 모두 더해서 5+4+3+2+1=15를 구하려고 합니다. 앞의 `i`개 원소(예를 들어 `i=2`라고 합시다)를 이미 더해서 5+4=9를 얻었고, 이제 그다음 원소, 즉 `ith` 원소를 더하려 한다고 합시다. 다시 말해 `9+3`을 계산하려는 것입니다. 이 덧셈이 C 언어의 부호 있는 정수 산술 범위를 넘치지(overflow) 않는다는 것을 어떻게 알 수 있을까요?

증명은 다음과 같습니다. 리스트의 모든 원소는 음이 아닙니다. 리스트 전체를 더한 값은 Int.max\_signed 이하(<=)입니다. 그리고 모든 원소가 음이 아닌 리스트라면, 그 리스트의 어떤 부분 리스트를 더한 값도 전체 리스트를 더한 값보다 작거나 같습니다.

```coq (links := 20)
Lemma add_another:
 ∀ il,
   Forall (Z.le 0) il →
   add_list il ≤ Int.max_signed →
  ∀ i : Z,
  0 ≤ i < Zlength il →
  Int.min_signed ≤ Int.signed (Int.repr (add_list (sublist 0 i il))) +
           Int.signed (Int.repr (Znth i il)) ≤ Int.max_signed.
Proof.
intros.
assert (0 ≤ add_list il). {
  (* 여기를 채우세요 *) admit.
}
 assert (0 ≤ add_list (sublist 0 i il) ≤ Int.max_signed). {
  (* 여기를 채우세요 *) admit.
 }
 assert (H₄: 0 ≤ add_list (sublist 0 (i+1) il) ≤ Int.max_signed). {
  (* 여기를 채우세요 *) admit.
 }
 assert (0 ≤ Znth i il ≤ Int.max_signed). {
  replace (Znth i il) with (add_list (sublist i (i+1) il)).
  -
   (* 여기를 채우세요 *) admit.
  -
   (* 여기를 채우세요 *) admit.
}
```

다음은 `Int.signed` `(Int.repr` `(add_list` `(sublist` `0` `i` `il)))` `=` `add_list` `(sublist` `0` `i` `il)`입니다. 이것을 증명하기 위해 `Int.signed_repr`를 사용하겠습니다.

```coq
Check Int.signed_repr.
(*   :   forall z : Z,   Int.min_signed <= z <= Int.max_signed ->
                     Int.signed (Int.repr z) = z. *)
rewrite Int.signed_repr by rep_lia.
```

`rep_lia`는 `lia`와 똑같지만, Int.min\_signed처럼 표현과 관련된 상수의 수치 값도 알고 있습니다.

```coq (links := 21)
rewrite Int.signed_repr by rep_lia.

rewrite (sublist_split 0 i (i+1)) in H₄ by list_solve.
rewrite add_list_app in H₄.
rewrite sublist_len_1 in H₄ by list_solve.
simpl in H₄.
rep_lia.
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 표준 (body\_pop\_and\_add)
%%%
tag := "Verif_triang-lab66"
number := false
%%%

```coq (links := 22)
Lemma body_pop_and_add: semax_body Vprog Gprog f_pop_and_add pop_and_add_spec.
Proof.
start_function.
forward.
forward.
forward_while (EX i:Z,
   PROP(0 ≤ i ≤ Zlength il)
   LOCAL (temp _st st;
          temp _i (Vint (Int.repr i));
          temp _n (Vint (Int.repr (Zlength il)));
         gvars gv)
   SEP (stack (sublist i (Zlength il) il) st; mem_mgr gv)).
+ (* 사전 조건이 루프 불변식을 함의함을 증명합니다 *)
(* 여기를 채우세요 *) admit.
+ (* "식의 타입 검사": 루프 조건이 평가됨을 증명합니다 *)
entailer!.
+ (* 루프 본문이 루프 불변식을 보존함을 증명합니다 *)
forward_call (st, Znth i il, sublist (i+1) (Zlength il) il, gv).
```

이 `forward_call`은 함수 호출의 "Frame"을 제대로 알아내지 못했습니다. 즉, `stack` `(sublist` `i` `(Zlength` `il)` `il)` `st`와

```coq
stack (Znth i il :: sublist (i + 1) (Zlength il) il) st.
```

를 서로 맞추지 못한 것입니다. 여러분이 도와주어야 합니다. `sublist_split,` `sublist_len_1`을 사용해 몇 번 재작성해서 다음 등식을 증명하세요.

```coq
sublist i (Zlength il) il = Znth i il :: sublist (i+1) (Zlength il) il.
```

목표를 다음과 같이 재작성했다면,

```coq
stack (Znth i il :: sublist (i + 1) (Zlength il) il) st
|-- stack (Znth i il :: sublist (i + 1) (Zlength il) il) st × fold_right_sepcon Frame
```

그다음에는 `cancel`만 하면 됩니다.

```coq
(* 여기를 채우세요 *) admit.
```

이제 C 문 `_s` `=` `_s` `+` `_t;` 에 대해 forward로 나아갈 준비가 되었습니다.

```coq
Fail forward.
```

이런! 루프 불변식에서 `temp` `_s`를 언급하는 것을 잊었기 때문에 `_s` `=` `_s` `+` `_t;` 에 대해 `forward`로 나아갈 수 없습니다! 처음부터 다시 시작할 때입니다.

덧붙여, 바로 이 문 `_s` `=` `_s` `+` `_t` 에서 `forward`가 하위 목표 하나를 증명하라고 요구할 텐데, 그 하위 목표에서 보조정리 `add_another`를 사용할 수 있습니다.

```coq
Abort.
```

이 보조정리에 바로 위의 실패한 증명을 붙여 넣되, 루프 불변식을 조정하세요. `_s`에 대한 LOCAL 단언을 추가하면 됩니다.

```coq (links := 23)
Lemma body_pop_and_add: semax_body Vprog Gprog f_pop_and_add pop_and_add_spec.
Proof.
```

힌트: 보조정리 add\_another를 활용할 수 있도록 `temp` `_s` `???`에 대한 루프 불변식을 고르세요.

```coq
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 표준 (body\_main)
%%%
tag := "Verif_triang-lab67"
number := false
%%%

```coq (links := 24)
Lemma body_main: semax_body Vprog Gprog f_main main_spec.
Proof.
start_function.
```

여기서는 `triang.c`가 malloc/free의 구현과 링킹된다고 가정합니다. 이 가정은 `create_mem_mgr` 공리로 표현되며, 여기서 이 공리를 `sep_apply`할 수 있습니다. 반면에 라이브러리까지 포함해 완전히 검증된 시스템을 원한다면, `floyd.library`를 임포트하는 대신 실제 malloc/free 구현과 링킹하겠지만, 이는 이 장의 범위를 벗어납니다.

```coq
sep_apply (create_mem_mgr gv).
```

이렇게 해서 SEP 논리곱 항 `mem_mgr` `gv`가 만들어졌음을 볼 수 있습니다. 이 항은 `newstack`, `push`, `pop` 등의 사전 조건을 만족시키는 데 유용합니다. 이제 이 증명을 마무리할 수 있습니다.

```coq
(* 여기를 채우세요 *) Admitted.
☐
```

```coq
(* 2026-08-24 10:27 *)
```

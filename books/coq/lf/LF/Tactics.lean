import VersoManual
import SFVerso
import LF.Tactics.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Tactics: 더 많은 기본 택틱" =>
%%%
tag := "Tactics"
file := "Tactics"
number := false
%%%

이 장에서는 함수형 프로그램의 더 흥미로운 성질을 증명하기 시작할 수 있게 해 주는 몇 가지 증명 전략과 택틱을 추가로 소개합니다.

다음과 같은 내용을 살펴봅니다.

* "순방향 방식"과 "역방향 방식" 증명 양쪽에서 보조적인 보조정리를 활용하는 방법

* 데이터 생성자에 대해 추론하는 방법 — 특히 생성자가 단사이고 서로 구별된다는 사실을 활용하는 방법

* 귀납 가설을 강화하는 방법, 그리고 그런 강화가 언제 필요한지

* 경우 분석으로 추론하는 방법에 관한 더 자세한 내용

```coq (links := 1)
From LF Require Export Poly.
```

# `apply` 택틱
%%%
tag := "Tactics-lab157"
file := "The-apply-Tactic"
number := false
%%%

증명해야 할 목표가 문맥 안의 어떤 가설이나 앞에서 증명한 어떤 보조정리와 _정확히_ 같은 상황을 자주 만나게 됩니다.

```coq (links := 2)
Theorem silly1 : ∀ (n m : nat),
  n = m →
  n = m.
Proof.
  intros n m eq.
```

여기서는 앞에서 여러 번 했던 것처럼 "`rewrite` `→` `eq.` `reflexivity.`"로 증명을 마칠 수도 있습니다. 또는 `apply`를 사용해 한 단계로 끝낼 수도 있습니다.

```coq
  apply eq. Qed.
```

`apply` 택틱은 _조건부_ 가설과 보조정리에도 사용할 수 있습니다. 적용하는 진술이 함의라면, 그 함의의 전제들이 증명해야 할 하위 목표 목록에 추가됩니다. `apply`는 _조건부_ 가설에도 쓸 수 있습니다.

```coq (links := 3)
Theorem silly2 : ∀ (n m o p : nat),
  n = m →
  (n = m → [n;o] = [m;p]) →
  [n;o] = [m;p].
Proof.
  intros n m o p eq₁ eq₂.
  apply eq₂. apply eq₁. Qed.
```

보통 `apply` `H`를 사용할 때 진술 `H`는 몇 개의 _전칭 양화된 변수_를 도입하는 `∀`로 시작합니다.

Rocq은 현재 목표를 `H`의 결론과 맞춰 볼 때 이 변수들에 알맞은 값을 찾으려고 합니다. 예를 들어 다음 증명에서 `apply` `eq₂`를 하면 `eq₂`의 전칭 변수 `q`는 `n`으로, `r`은 `m`으로 인스턴스화됩니다.

```coq (links := 4)
Theorem silly2a : ∀ (n m : nat),
  (n,n) = (m,m)  →
  (∀ (q r : nat), (q,q) = (r,r) → [q] = [r]) →
  [n] = [m].
Proof.
  intros n m eq₁ eq₂.
  apply eq₂. apply eq₁. Qed.
```

## 연습문제: 별 2개, 표준, 선택 (silly\_ex)
%%%
tag := "Tactics-lab158"
number := false
%%%

다음 증명을 `intros`와 `apply`만 사용해 완성하세요.

```coq (links := 5)
Theorem silly_ex : ∀ p,
  (∀ n, even n = true → even (S n) = false) →
  (∀ n, even n = false → odd n = true) →
  even p = true →
  odd (S p) = true.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

`apply` 택틱을 사용하려면 적용하는 사실(의 결론)이 목표와 (아마도 단순화한 뒤에) 정확히 일치해야 합니다. 예를 들어 등식의 왼쪽과 오른쪽이 뒤바뀌어 있으면 `apply`는 동작하지 않습니다.

```coq (links := 6)
Theorem silly3 : ∀ (n m : nat),
  n = m →
  m = n.
Proof.
  intros n m H.
```

여기서는 `apply`를 바로 사용할 수 없지만...

```coq
  Fail apply H.
```

...목표에 있는 등식의 왼쪽과 오른쪽을 맞바꾸는 `symmetry` 택틱을 사용할 수는 있습니다.

```coq
  symmetry. apply H. Qed.
```

## 연습문제: 별 2개, 표준 (apply\_exercise1)
%%%
tag := "Tactics-lab159"
number := false
%%%

`apply`는 문맥 안의 가설뿐 아니라 앞에서 정의한 정리에도 사용할 수 있습니다. `Search`를 사용해 {ref "Lists"}[Lists]에서 앞서 정의한 `rev`에 관한 정리를 찾아보세요. 그 정리를 이 연습문제의 (비교적 짧은) 해답의 일부로 사용하세요. `induction`은 필요하지 않습니다.

```coq (links := 7)
Theorem rev_exercise1 : ∀ (l l' : list nat),
  l = rev l' →
  l' = rev l.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 1개, 표준, 선택 (apply\_rewrite)
%%%
tag := "Tactics-lab160"
number := false
%%%

`apply` 택틱과 `rewrite` 택틱의 차이를 간단히 설명하세요. 두 택틱을 모두 유용하게 적용할 수 있는 상황은 어떤 것입니까?

```coq
(* 여기를 채우세요 *)
☐
```

# `apply` `with` 택틱
%%%
tag := "Tactics-lab161"
file := "The-apply-with-Tactic"
number := false
%%%

다음의 단순한 예는 재작성을 연달아 두 번 사용해 `[a;b]`에서 `[e;f]`에 이릅니다.

```coq (links := 8)
Example trans_eq_example : ∀ (a b c d e f : nat),
     [a;b] = [c;d] →
     [c;d] = [e;f] →
     [a;b] = [e;f].
Proof.
  intros a b c d e f eq₁ eq₂.
  rewrite → eq₁. apply eq₂. Qed.
```

이것은 흔히 나오는 패턴이므로, 동등성이 추이적이라는 사실을 한 번에 영원히 기록해 두는 보조정리로 뽑아내고 싶을 것입니다.

```coq (links := 9)
Theorem trans_eq : ∀ (X:Type) (x y z : X),
  x = y → y = z → x = z.
Proof.
  intros X x y z eq₁ eq₂. rewrite → eq₁. rewrite → eq₂.
  reflexivity. Qed.
```

이제 `trans_eq`를 사용해 위의 예를 증명할 수 있어야 합니다. 그런데 그렇게 하려면 `apply` 택틱을 약간 다듬어야 합니다.

```coq (links := 10)
Example trans_eq_example' : ∀ (a b c d e f : nat),
     [a;b] = [c;d] →
     [c;d] = [e;f] →
     [a;b] = [e;f].
Proof.
  intros a b c d e f eq₁ eq₂.
```

이 시점에서 Rocq에게 그냥 `apply` `trans_eq`라고 하면, Rocq은 (목표를 보조정리의 결론과 맞춰 보아) `X`를 `[nat]`으로, `x`를 `[a,b]`로, `z`를 `[e,f]`로 인스턴스화해야 한다는 것을 알아낼 수 있습니다. 하지만 이 맞춰 보는 과정으로는 `y`의 인스턴스화가 정해지지 않습니다. 그래서 `apply`를 호출할 때 "`with` `(y:=[c,d])`"를 덧붙여 명시적으로 지정해 주어야 합니다.

```coq (links := 11)
  apply trans_eq with (y:=[c;d]).
  apply eq₁. apply eq₂. Qed.
```

사실 Rocq은 우리가 어떤 변수를 인스턴스화하는지 알아낼 만큼 똑똑할 때가 많으므로 `with` 절에서 이름 `y`를 꼭 써야 하는 것은 아닙니다. 대신 간단히 `apply` `trans_eq` `with` `[c;d]`라고 쓸 수도 있습니다.

Rocq에는 `trans_eq`를 적용하는 것과 같은 일을 하는 내장 택틱 `transitivity`도 있습니다. 이 택틱도 `apply` `with`와 마찬가지로 원하는 인스턴스화를 명시해 주어야 합니다.

```coq (links := 12)
Example trans_eq_example'' : ∀ (a b c d e f : nat),
     [a;b] = [c;d] →
     [c;d] = [e;f] →
     [a;b] = [e;f].
Proof.
  intros a b c d e f eq₁ eq₂.
  transitivity [c;d].
  apply eq₁. apply eq₂. Qed.
```

## 연습문제: 별 3개, 표준, 선택 (trans\_eq\_exercise)
%%%
tag := "Tactics-lab162"
number := false
%%%

```coq (links := 13)
Example trans_eq_exercise : ∀ (n m o p : nat),
     m = (minustwo o) →
     (n + p) = m →
     (n + p) = (minustwo o).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

# `injection` 택틱과 `discriminate` 택틱
%%%
tag := "Tactics-lab163"
file := "The-injection-and-discriminate-Tactics"
number := false
%%%

자연수의 정의를 떠올려 봅시다.

```coq
Inductive nat : Type :=
  | O
  | S (n : nat).
```

이 정의에서 모든 수가 두 가지 형태 중 하나라는 것은 분명합니다. 생성자 `O`이거나, 다른 수에 생성자 `S`를 적용해 만든 것입니다. 그런데 여기에는 눈에 보이는 것보다 더 많은 것이 있습니다. 이 정의에는 두 가지 사실이 더 암묵적으로 담겨 있습니다.

* 생성자 `S`는 _단사_(_일대일_)입니다. 즉 `S` `n` `=` `S` `m`이면 `n` `=` `m`이어야 합니다.

* 생성자 `O`와 `S`는 _서로 구별됩니다_(disjoint). 즉 어떤 `n`에 대해서도 `O`는 `S` `n`과 같지 않습니다.

귀납적으로 정의된 모든 타입에 비슷한 원리가 적용됩니다. 모든 생성자는 단사이고, 서로 다른 생성자로 만든 값은 결코 같지 않습니다. 리스트의 경우 `cons` 생성자는 단사이고 빈 리스트 `nil`은 비어 있지 않은 모든 리스트와 다릅니다. 불리언의 경우 `true`와 `false`는 다릅니다. (`true`와 `false`는 인자를 받지 않으므로 이들의 단사성은 이렇다 할 의미가 없습니다.) 다른 타입도 마찬가지입니다.

`Basics.v`에서 정의한 `pred` 함수를 사용하면 `S`의 단사성을 _증명_할 수 있습니다.

```coq (links := 14)
Theorem S_injective : ∀ (n m : nat),
  S n = S m →
  n = m.
Proof.
  intros n m H₁.
  assert (H₂: n = pred (S n)). { reflexivity. }
  rewrite H₂. rewrite H₁. simpl. reflexivity.
Qed.
```

위에서 사용한 Rocq의 `assert` 택틱은 주어진 가설을 문맥에 추가하지만, 먼저 그 가설을 새 목표로서 증명하도록 요구합니다.

단사성을 다루는 이 기법은 `pred`에 해당하는 함수, 즉 생성자 적용 한 번을 "되돌리는" 함수를 작성함으로써 어떤 생성자에든 일반화할 수 있습니다.

더 편리한 대안으로, Rocq은 임의의 생성자의 단사성을 활용할 수 있게 해 주는 `injection`이라는 택틱을 제공합니다. 다음은 `injection`을 사용해 위의 정리를 다르게 증명한 것입니다.

```coq (links := 15)
Theorem S_injective' : ∀ (n m : nat),
  S n = S m →
  n = m.
Proof.
  intros n m H.
```

이 시점에서 `injection` `H` `as` `Hmn`이라고 쓰면, 생성자의 단사성을 이용해 `H`에서 추론할 수 있는 모든 등식(지금 예에서는 등식 `n` `=` `m`)을 만들어 내라고 Rocq에게 요청하는 것입니다. 그렇게 얻은 각 등식은 가설(이 경우 이름은 `Hmn`)로서 문맥에 추가됩니다.

```coq
  injection H as Hnm. apply Hnm.
Qed.
```

다음은 `injection`이 여러 등식을 한꺼번에 이끌어 낼 수 있음을 보여 주는 더 흥미로운 예입니다.

```coq (links := 16)
Theorem injection_ex₁ : ∀ (n m o : nat),
  [n;m] = [o;o] →
  n = m.
Proof.
  intros n m o H.
  (* 수업 시간에 풀이함 *)
  injection H as H₁ H₂.
  rewrite H₁. rewrite H₂. reflexivity.
Qed.
```

## 연습문제: 별 3개, 표준 (injection\_ex₃)
%%%
tag := "Tactics-lab164"
number := false
%%%

```coq (links := 17)
Example injection_ex₃ : ∀ (X : Type) (x y z : X) (l j : list X),
  x :: y :: l = z :: j →
  j = z :: l →
  x = y.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

생성자의 단사성에 대해서는 이 정도로 해 둡시다. 생성자가 서로 구별된다는 성질은 어떨까요?

서로 구별됨의 원리는 서로 다른 생성자로 시작하는 두 항(`O`와 `S`, 또는 `true`와 `false` 등)은 결코 같을 수 없다는 것입니다. 이는 그런 두 항이 같다고 _가정_한 문맥에 놓이게 되면 언제든 원하는 어떤 결론이든 내릴 수 있다는 뜻입니다. 그 가정 자체가 말이 안 되기 때문입니다.

`discriminate` 택틱은 이 원리를 구현한 것입니다. 이 택틱은 서로 다른 생성자 사이의 등식(예를 들어 `false` `=` `true`)을 담은 가설에 사용하며, 현재 목표를 즉시 해결합니다. 몇 가지 예를 보겠습니다.

```coq (links := 18)
Theorem discriminate_ex₁ : ∀ (n m : nat),
  false = true →
  n = m.
Proof.
  intros n m contra. discriminate contra. Qed.

Theorem discriminate_ex₂ : ∀ (n : nat),
  S n = O →
  2 + 2 = 5.
Proof.
  intros n contra. discriminate contra. Qed.
```

이 예들은 _폭발 원리_라고 알려진 논리 원리의 사례입니다. 폭발 원리는 모순된 가설에서는 무엇이든(심지어 명백히 거짓인 것까지도!) 따라 나온다고 말합니다.

폭발 원리가 헷갈린다면, 이 증명들이 진술의 결론이 성립한다는 것을 보이는 것이 _아니라는_ 점을 기억하세요. 오히려 이 증명들은 전제가 묘사하는 말도 안 되는 상황이 _만약_ 어떻게든 성립한다면 _그때는_ 말도 안 되는 결론도 성립한다는 것을 보여 줍니다. 모든 진술이 참인, 일관되지 않은 세계에 살고 있는 셈이 될 테니까요.

폭발 원리는 다음 장에서 더 자세히 살펴보겠습니다.

## 연습문제: 별 1개, 표준 (discriminate\_ex₃)
%%%
tag := "Tactics-lab165"
number := false
%%%

```coq (links := 19)
Example discriminate_ex₃ :
  ∀ (X : Type) (x y z : X) (l j : list X),
    x :: y :: l = [] →
    x = z.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

더 쓸모 있는 예로, `discriminate`를 사용하면 지금까지 자연수에 대해 본 두 가지 서로 다른 동등성 개념(`=`와 `=?`)을 연결할 수 있습니다.

```coq (links := 20)
Theorem eqb_0_l : ∀ n,
   0 =? n = true → n = 0.
Proof.
  intros n.
```

`n`에 대한 경우 분석으로 진행할 수 있습니다. 첫 번째 경우는 자명합니다.

```coq
  destruct n as [| n'] eqn:E.
  - (* n = 0 *)
    intros H. reflexivity.
```

하지만 두 번째 경우는 그리 간단해 보이지 않습니다. `0` `=?` `(S` `n')` `=` `true`라고 가정하고 `S` `n'` `=` `0`을 보여야 합니다! 돌파구는 그 가정 자체가 말이 안 된다는 점을 알아차리는 것입니다.

```coq
  - (* n = S n' *)
    simpl.
```

이 가설에 `discriminate`를 사용하면 Rocq은 지금 다루고 있는 하위 목표가 불가능하다는 것을 확인하고 그 하위 목표를 더 이상 고려하지 않도록 제거합니다.

```coq
    intros H. discriminate H.
Qed.
```

생성자의 단사성 덕분에 `∀` `(n` `m` `:` `nat),` `S` `n` `=` `S` `m` `→` `n` `=` `m`이라고 추론할 수 있습니다. 이 함의의 역은 생성자와 함수 모두에 관한 더 일반적인 사실의 한 사례이며, 이 사실은 아래에서 유용하게 쓰입니다.

```coq (links := 21)
Theorem f_equal : ∀ (A B : Type) (f: A → B) (x y: A),
  x = y → f x = f y.
Proof. intros A B f x y eq. rewrite eq. reflexivity. Qed.

Theorem eq_implies_succ_equal : ∀ (n m : nat),
  n = m → S n = S m.
Proof. intros n m H. apply f_equal. apply H. Qed.
```

실제로 이런 정리를 바로 증명할 수 있는 \`f\_equal\`이라는 택틱도 있습니다. `f` `a₁` `...` `an` `=` `g` `b₁` `...` `bn` 꼴의 목표가 주어지면 `f_equal` 택틱은 `f` `=` `g`, `a₁` `=` `b₁`, ..., `an` `=` `bn` 꼴의 하위 목표를 만들어 냅니다. 이와 동시에, 이 하위 목표 중 충분히 간단한 것(예를 들어 `reflexivity`로 바로 증명할 수 있는 것)은 자동으로 해결됩니다.

```coq (links := 22)
Theorem eq_implies_succ_equal' : ∀ (n m : nat),
  n = m → S n = S m.
Proof. intros n m H. f_equal. apply H. Qed.
```

# 가설에 택틱 사용하기
%%%
tag := "Tactics-lab166"
file := "Using-Tactics-on-Hypotheses"
number := false
%%%

기본적으로 대부분의 택틱은 목표 식에 작용하고 문맥은 그대로 둡니다. 하지만 대부분의 택틱에는 문맥 안의 진술에 비슷한 작업을 하는 변형도 있습니다.

예를 들어 "`simpl` `in` `H`" 택틱은 문맥 안의 가설 `H`를 단순화합니다.

```coq (links := 23)
Theorem S_inj : ∀ (n m : nat) (b : bool),
  ((S n) =? (S m)) = b  →
  (n =? m) = b.
Proof.
  intros n m b H. simpl in H. apply H. Qed.
```

마찬가지로 `apply` `L` `in` `H`는 (예를 들어 `X` `→` `Y` 꼴의) 어떤 조건부 진술 `L`을 문맥 안의 가설 `H`와 맞춰 봅니다. 하지만 (`Y`와 일치하는 목표를 하위 목표 `X`로 바꾸는) 보통의 `apply`와 달리, `apply` `L` `in` `H`는 `H`를 `X`와 맞춰 보고, 성공하면 그것을 `Y`로 바꿉니다.

다시 말해 `apply` `L` `in` `H`는 일종의 "순방향 추론"을 제공합니다. `X` `→` `Y`와 `X`에 일치하는 가설이 주어지면 `Y`에 일치하는 가설을 만들어 냅니다.

반면 `apply` `L`은 "역방향 추론"입니다. `X` `→` `Y`를 알고 있고 `Y`를 증명하려 할 때 `X`를 증명하면 충분하다고 말해 주는 것이지요.

다음은 앞에서 본 증명을 변형해 역방향 추론 대신 처음부터 끝까지 순방향 추론을 사용한 것입니다.

```coq (links := 24)
Theorem silly4 : ∀ (n m p q : nat),
  (n = m → p = q) →
  m = n →
  q = p.
Proof.
  intros n m p q EQ H.
  symmetry in H. apply EQ in H. symmetry in H.
  apply H. Qed.
```

순방향 추론은 _주어진_ 것(전제, 앞서 증명한 정리)에서 출발해 목표에 도달할 때까지 거기서 결론을 거듭 이끌어 냅니다. 역방향 추론은 _목표_에서 출발해, 전제나 앞서 증명한 정리에 도달할 때까지 무엇이 그 목표를 함의하는지 거듭 따져 봅니다.

수학이나 전산학 수업에서 보는 비형식적 증명은 순방향 추론을 쓰는 경향이 있습니다. 반면 Rocq을 관용적으로 사용할 때는 일반적으로 역방향 추론을 선호합니다. 다만 상황에 따라서는 순방향 방식이 생각하기 더 쉬울 때도 있습니다.

# 가설 특수화하기
%%%
tag := "Tactics-lab167"
file := "Specializing-Hypotheses"
number := false
%%%

가설을 다루는 또 하나의 편리한 택틱은 `specialize`입니다. 이 택틱은 본질적으로 `assert`와 `apply`를 조합한 것일 뿐이지만, 지나치게 일반적인 가정을 구체적으로 못 박는 깔끔하고 매끄러운 방법이 되어 줄 때가 많습니다. 동작 방식은 다음과 같습니다.

`H`가 현재 문맥 안의 양화된 가설, 즉 `H` `:` `∀` `(x:T),` `P`라면 `specialize` `H` `with` `(x` `:=` `e)`는 `H`를 `P`에서 `x`를 `e`로 바꾼 모양이 되도록 변경합니다.

예를 들면 다음과 같습니다.

```coq (links := 25)
Theorem specialize_example: ∀ n,
     (∀ m, m×n = 0)
  → n = 0.
Proof.
  intros n H.
  specialize H with (m := 1).
  rewrite mult_1_l in H.
  apply H. Qed.
```

## 연습문제: 별 3개, 표준 (nth\_error\_always\_none)
%%%
tag := "Tactics-lab168"
number := false
%%%

위의 `specialize_example`를 본보기로 삼아 `specialize`를 사용해 다음 보조정리를 증명하세요. `induction`은 사용하지 마세요.

```coq (links := 26)
Lemma nth_error_always_none: ∀ (l : list nat),
  (∀ i, nth_error l i = None) →
  l = [].
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

`apply` 전에 `specialize`를 사용하면 `apply`가 작용할 곳을 제어하는 또 다른 방법이 생깁니다.

```coq (links := 27)
Example trans_eq_example''' : ∀ (a b c d e f : nat),
     [a;b] = [c;d] →
     [c;d] = [e;f] →
     [a;b] = [e;f].
Proof.
  intros a b c d e f eq₁ eq₂.
  specialize trans_eq with (y:=[c;d]) as H.
  apply H.
  apply eq₁.
  apply eq₂. Qed.
```

유의할 점은 다음과 같습니다.

* 지역 가설뿐 아니라 전역 문맥에 있는 사실도 `specialize`할 수 있습니다.

* 끝에 있는 `as...` 절은 이 경우 새 가설의 이름을 무엇으로 할지 `specialize`에게 알려 줍니다.

# 귀납 가설 바꾸기
%%%
tag := "Tactics-lab169"
file := "Varying-the-Induction-Hypothesis"
number := false
%%%

Rocq에서 귀납적 증명을 할 때는 귀납 가설의 정확한 형태를 제어하는 것이 중요할 때가 있습니다. 특히 `induction` 택틱을 호출하기 전에 어떤 가정을 (`intros`를 사용해) 목표에서 문맥으로 옮길지 주의해야 할 수 있습니다.

예를 들어 `double`이 단사라는 것, 즉 서로 다른 인자를 서로 다른 결과로 보낸다는 것을 보이고 싶다고 합시다.

```coq
Theorem double_injective: ∀ n m,
  double n = double m →
  n = m.
```

이 증명을 시작하는 방법은 조금 까다롭습니다.

```coq
intros n. induction n.
```

으로 시작하면 아무 문제가 없습니다. 하지만 변수 _둘 다_ 도입하면서

```coq
intros n m. induction n.
```

으로 시작하면 귀납 경우 중간에서 막히게 됩니다...

```coq (links := 28)
Theorem double_injective_FAILED : ∀ n m,
  double n = double m →
  n = m.
Proof.
  intros n m. induction n as [| n' IHn'].
  - (* n = O *) simpl. intros eq. destruct m as [| m'] eqn:E.
    + (* m = O *) reflexivity.
    + (* m = S m' *) discriminate eq.
  - (* n = S n' *) intros eq. destruct m as [| m'] eqn:E.
    + (* m = O *) discriminate eq.
    + (* m = S m' *) f_equal.
```

이 시점에서 귀납 가설(`IHn'`)은 `n'` `=` `m'`을 주지 _않습니다_. 여분의 `S`가 걸림돌이 되기 때문입니다. 그래서 이 목표는 증명할 수 없습니다.

```coq
Abort.
```

무엇이 잘못되었을까요?

문제는 귀납 가설을 불러내는 시점에 이미 `m`을 문맥에 도입해 버렸다는 것입니다. 직관적으로 말하면 우리는 Rocq에게 "어떤 특정한 `n`과 `m`을 생각해 봅시다..."라고 말한 것이고, 이제 _이 특정한_ `n`과 `m`에 대해 `double` `n` `=` `double` `m`이면 `n` `=` `m`임을 증명해야 합니다.

그다음 택틱인 `induction` `n`은 Rocq에게 이렇게 말합니다. 목표를 `n`에 대한 귀납법으로 보이겠다. 즉 _모든_ `n`에 대해 다음 명제

* `P` `n` = "`double` `n` `=` `double` `m`이면 `n` `=` `m`이다"

가 성립함을 다음 두 가지를 보여서 증명하겠다는 것입니다.

* `P` `O`

  (즉 "`double` `O` `=` `double` `m`이면 `O` `=` `m`이다"), 그리고

* `P` `n` `→` `P` `(S` `n)`

  (즉 "`double` `n` `=` `double` `m`이면 `n` `=` `m`이다"가 "`double` `(S` `n)` `=` `double` `m`이면 `S` `n` `=` `m`이다"를 함의한다).

두 번째 진술을 자세히 들여다보면 꽤 이상한 말을 하고 있습니다. _특정한_ `m`에 대해, 우리가

* "`double` `n` `=` `double` `m`이면 `n` `=` `m`이다"

를 알고 있다면 다음을 증명할 수 있다는 것입니다.

* "`double` `(S` `n)` `=` `double` `m`이면 `S` `n` `=` `m`이다".

이것이 왜 이상한지 알아보기 위해 특정한 `m`, 예를 들어 `5`를 생각해 봅시다. 그러면 이 진술은 우리가

* `Q` = "`double` `n` `=` `10`이면 `n` `=` `5`이다"

를 알고 있다면 다음을 증명할 수 있다고 말하는 셈입니다.

* `R` = "`double` `(S` `n)` `=` `10`이면 `S` `n` `=` `5`이다".

하지만 `Q`를 안다고 해서 `R`을 증명하는 데 조금이라도 도움이 되지는 않습니다! `Q`로부터 `R`을 증명하려 한다면 "`double` `(S` `n)` `=` `10`이라고 가정하자..." 같은 식으로 시작하겠지만 거기서 막히고 맙니다. `double` `(S` `n)`이 `10`이라는 사실은 `double` `n`이 `10`인지에 대해 쓸모 있는 정보를 전혀 주지 않으므로(사실 오히려 `double` `n`이 `10`이 _아니라는_ 것을 강하게 시사하지요!!) `Q`는 쓸모가 없습니다.

`m`이 이미 문맥에 있을 때 이 증명을 `n`에 대한 귀납법으로 해내려 하면 잘 되지 않습니다. 그렇게 하면 _모든_ `n`에 관한 진술이지만 `m`은 _특정한_ 하나뿐인 진술을 증명하려 하는 셈이기 때문입니다.

`double_injective`를 성공적으로 증명하려면, `n`에 대해 `induction` 택틱을 호출하는 시점에 목표 진술에서 `m`을 전칭 양화된 채로 남겨 두어야 합니다.

```coq (links := 29)
Theorem double_injective : ∀ n m,
  double n = double m →
  n = m.
Proof.
  intros n. induction n as [| n' IHn'].
  - (* n = O *) simpl. intros m eq. destruct m as [| m'] eqn:E.
    + (* m = O *) reflexivity.
    + (* m = S m' *) discriminate eq.
  - (* n = S n' *)
```

이번에는 목표와 귀납 가설이 모두 달라졌다는 점에 유의하세요. 목표는 더 일반적인 것을 증명하라고 요구하지만(즉 _모든_ `m`에 대해 진술을 증명해야 합니다), 그에 맞추어 귀납 가설 `IH'`도 더 유연해져서, 귀납 가설을 적용할 때 원하는 어떤 `m`이든 고를 수 있습니다.

```coq
    intros m eq.
```

이제 특정한 `m`을 골랐고 `double` `n` `=` `double` `m`이라는 가정을 도입했습니다. `n`에 대해 경우 분석을 하고 있으므로, 둘을 맞춰 나가려면 `m`에 대해서도 경우 분석이 필요합니다.

```coq
    destruct m as [| m'] eqn:E.
    + (* m = O *)
```

0인 경우는 자명합니다.

```coq
    discriminate eq.
    + (* m = S m' *)
      f_equal.
```

지금은 `destruct` `m`의 두 번째 갈래에 있으므로, 문맥에 나오는 `m'`은 처음에 이야기하던 `m`의 바로 앞 수(predecessor)입니다. 또 귀납법의 `S` 갈래에 있으므로 상황이 딱 들어맞습니다. 귀납 가설의 일반적인 `m`을 현재의 `m'`으로 인스턴스화하면(이 인스턴스화는 다음 단계의 `apply`가 자동으로 해 줍니다) `IHn'`이 증명을 마치는 데 필요한 것을 정확히 제공합니다.

```coq
      apply IHn'. simpl in eq. injection eq as goal. apply goal. Qed.
```

이 모든 것에서 얻어야 할 교훈은, 귀납법을 사용할 때 너무 구체적인 것을 증명하려 하지 않도록 주의해야 한다는 것입니다. 변수 `n`과 `m`에 대해 양화된 성질을 `n`에 대한 귀납법으로 증명할 때는 `m`을 "일반적인" 상태로 남겨 두는 것이 결정적으로 중요할 때가 있습니다.

다음 연습문제는 `=?`와 `=` 사이의 연결을 더욱 강화하며, 같은 패턴을 따릅니다.

## 연습문제: 별 2개, 표준 (eqb\_true)
%%%
tag := "Tactics-lab170"
number := false
%%%

```coq (links := 30)
Theorem eqb_true : ∀ n m,
  n =? m = true → n = m.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 고급, 선택 (eqb\_true\_informal)
%%%
tag := "Tactics-lab171"
number := false
%%%

`eqb_true`의 비형식적 증명을 꼼꼼하게 작성하세요. 귀납 가설을 명시적으로 진술하고, 모든 곳에서 양화사를 가능한 한 명시적으로 밝히세요.

```coq (links := 31)
(* 여기를 채우세요 *)

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_informal_proof : option (nat×string) := None.
☐
```

## 연습문제: 별 3개, 표준, 특히 유용 (plus\_n\_n\_injective)
%%%
tag := "Tactics-lab172"
number := false
%%%

`intros`를 사용하는 방식에 주의하는 것과 더불어, 이 증명에서는 "in" 변형을 사용하는 연습을 해 보세요. (힌트: `plus_n_Sm`을 사용하세요.)

```coq (links := 32)
Theorem plus_n_n_injective : ∀ n m,
  n + n = m + m →
  n = m.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

더 일반적인 귀납 가설을 얻기 위해 `induction` 전에 `intros`를 덜 하는 전략이 늘 통하는 것은 아닙니다. 때로는 양화된 변수들의 _순서를 다시 배치_해야 합니다. 예를 들어 `double_injective`를 `n` 대신 `m`에 대한 귀납법으로 증명하고 싶다고 해 봅시다.

```coq (links := 33)
Theorem double_injective_take2_FAILED : ∀ n m,
  double n = double m →
  n = m.
Proof.
  intros n m. induction m as [| m' IHm'].
  - (* m = O *) simpl. intros eq. destruct n as [| n'] eqn:E.
    + (* n = O *) reflexivity.
    + (* n = S n' *) discriminate eq.
  - (* m = S m' *) intros eq. destruct n as [| n'] eqn:E.
    + (* n = O *) discriminate eq.
    + (* n = S n' *) f_equal.
        (* 앞에서와 똑같이 여기서 막힙니다. *)
Abort.
```

문제는 `m`에 대해 귀납법을 하려면 먼저 `n`을 도입해야 한다는 것입니다. (아무것도 먼저 도입하지 않고 그냥 `induction` `m`이라고 하면 Rocq이 알아서 `n`을 도입해 버립니다!)

어떻게 하면 될까요? 한 가지 방법은 `m`이 `n`보다 먼저 양화되도록 보조정리의 진술을 다시 쓰는 것입니다. 이렇게 해도 되지만 보기 좋지는 않습니다. 보조정리를 증명하는 특정한 전략에 맞추려고 보조정리의 진술을 비틀고 싶지는 않습니다! 오히려 가장 명확하고 자연스러운 방식으로 진술하고 싶습니다.

대신 할 수 있는 일은 먼저 양화된 변수를 모두 도입한 뒤 그중 하나 이상을 _다시 일반화_하는 것입니다. 즉 변수를 골라서 문맥에서 꺼내 목표의 맨 앞에 되돌려 놓는 것이지요. `generalize` `dependent` 택틱이 바로 이 일을 합니다.

```coq (links := 34)
Theorem double_injective_take2 : ∀ n m,
  double n = double m →
  n = m.
Proof.
  intros n m.
  (* n과 m이 모두 문맥에 있습니다 *)
  generalize dependent n.
  (* 이제 n이 목표로 돌아왔으므로 m에 대해
     귀납법을 하여 충분히 일반적인 귀납 가설을 얻을 수 있습니다. *)
  induction m as [| m' IHm'].
  - (* m = O *) simpl. intros n eq. destruct n as [| n'] eqn:E.
    + (* n = O *) reflexivity.
    + (* n = S n' *) discriminate eq.
  - (* m = S m' *) intros n eq. destruct n as [| n'] eqn:E.
    + (* n = O *) discriminate eq.
    + (* n = S n' *) f_equal.
      apply IHm'. injection eq as goal. apply goal. Qed.
```

이 정리의 비형식적 증명을 살펴봅시다. 귀납법으로 증명하는 명제가 `n`을 양화된 채로 남겨 둔다는 점에 유의하세요. 이는 형식적 증명에서 generalize dependent를 사용한 것에 대응합니다.

_정리_: 임의의 자연수 `n`과 `m`에 대해, `double` `n` `=` `double` `m`이면 `n` `=` `m`이다.

_증명_: `m`을 `nat`이라고 하자. 임의의 `n`에 대해 `double` `n` `=` `double` `m`이면 `n` `=` `m`임을 `m`에 대한 귀납법으로 증명한다.

* 먼저 `m` `=` `0`이라고 하고, `n`은 `double` `n` `=` `double` `m`을 만족하는 수라고 하자. `n` `=` `0`임을 보여야 한다.

  `m` `=` `0`이므로 `double`의 정의에 의해 `double` `n` `=` `0`이다. `n`에 대해 고려할 경우가 두 가지 있다. `n` `=` `0`이면 요구한 대로 `m` `=` `0` `=` `n`이므로 증명이 끝난다. 그렇지 않고 어떤 `n'`에 대해 `n` `=` `S` `n'`이면 모순을 이끌어 낸다. `double`의 정의에 의해 `double` `n` `=` `S` `(S` `(double` `n'))`임을 계산할 수 있는데, 이는 `double` `n` `=` `0`이라는 가정에 모순된다.

* 다음으로 `m` `=` `S` `m'`이고, `n`은 역시 `double` `n` `=` `double` `m`을 만족하는 수라고 하자. 모든 수 `s`에 대해 `double` `s` `=` `double` `m'`이면 `s` `=` `m'`이라는 귀납 가설을 가지고 `n` `=` `S` `m'`임을 보여야 한다.

  `m` `=` `S` `m'`이라는 사실과 `double`의 정의에 의해 `double` `n` `=` `S` `(S` `(double` `m'))`이다. `n`에 대해 고려할 경우가 두 가지 있다.

  `n` `=` `0`이면 정의에 의해 `double` `n` `=` `0`이 되어 모순이다.

  따라서 어떤 `n'`에 대해 `n` `=` `S` `n'`이라고 가정할 수 있고, 다시 `double`의 정의에 의해 `S` `(S` `(double` `n'))` `=` `S` `(S` `(double` `m'))`이며, 단사성에 의해 이로부터 `double` `n'` `=` `double` `m'`이 따라 나온다. 그러므로 귀납 가설을 `n'`으로 인스턴스화하면 `n'` `=` `m'`이라고 결론 내릴 수 있고, 따라서 곧바로 `S` `n'` `=` `S` `m'`이다. `S` `n'` `=` `n`이고 `S` `m'` `=` `m`이므로, 이것이 바로 우리가 보이려던 것이다. ☐

# 조건부 진술로 재작성하기
%%%
tag := "Tactics-lab173"
file := "Rewriting-with-conditional-statements"
number := false
%%%

`plus`가 `minus`의 역연산임을 보이고 싶다고 합시다. 자연수를 다루고 있으므로 `minus`가 결과를 잘라 버리지 않도록 막는 가정이 필요합니다. 이 가정이 있으면 귀납 가설은 `∀` `m,` `n'` `<=?` `m` `=` `true` `→` `(m` `-` `n')` `+` `n'` `=` `m`이 됩니다. 증명의 앞부분은 이미 본 기법을 사용합니다. 특히 귀납 가설이 충분히 일반적이 되도록 `m`을 도입하기 전에 `n`에 대해 귀납법을 적용한다는 점에 주목하세요.

```coq (links := 35)
Lemma sub_add_leb : ∀ n m, n <=? m = true → (m - n) + n = m.
Proof.
  intros n.
  induction n as [| n' IHn'].
  - (* n = 0 *)
    intros m H. rewrite add_0_r. destruct m as [| m'].
    + (* m = 0 *)
      reflexivity.
    + (* m = S m' *)
      reflexivity.
  - (* n = S n' *)
    intros m H. destruct m as [| m'].
    + (* m = 0 *)
      discriminate.
    + (* m = S m' *)
      simpl in H. simpl. rewrite <- plus_n_Sm.
```

이 시점에서는 `(n'` `<=?` `m')` `=` `true`라는 가정으로부터 `S` `((m'` `-` `n')` `+` `n')` `=` `S` `m'`을 보여야 합니다. `assert` 택틱을 사용해 귀납 가설로부터 `(m'` `-` `n')` `+` `n'` `=` `m'`을 증명할 수도 있습니다. 하지만 그냥 `rewrite`를 바로 사용할 수도 있습니다. `P` `→` `a` `=` `b` 꼴의 조건부 진술로 재작성하면 Rocq은 `a` `=` `b`로 재작성을 시도한 뒤 새 하위 목표에서 `P`를 증명하라고 요구합니다. 진술에 가정이 둘 이상 있으면 가정마다 하위 목표가 하나씩 생깁니다.

```coq
      rewrite IHn'.
      × reflexivity.
      × apply H.
Qed.
```

## 연습문제: 별 3개, 표준, 특히 유용 (gen\_dep\_practice)
%%%
tag := "Tactics-lab174"
number := false
%%%

`l`에 대한 귀납법으로 이것을 증명하세요.

```coq (links := 36)
Theorem nth_error_after_last: ∀ (n : nat) (X : Type) (l : list X),
  length l = n →
  nth_error l n = None.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

# 정의 펼치기
%%%
tag := "Tactics-lab175"
file := "Unfolding-Definitions"
number := false
%%%

`Definition`으로 도입한 이름이 나타내는 식을 다룰 수 있도록 그 이름을 직접 펼쳐야 할 때가 있습니다.

예를 들어 다음과 같이 정의하고...

```coq (links := 37)
Definition square n := n × n.
```

...`square`에 관한 간단한 사실을 증명하려 하면...

```coq (links := 38)
Lemma square_mult : ∀ n m, square (n × m) = square n × square m.
Proof.
  intros n m.
  simpl.
```

...막힌 것처럼 보입니다. `simpl`은 아무것도 단순화하지 않고, `square`에 관한 다른 사실을 증명해 둔 것도 없으니 `apply`하거나 `rewrite`할 거리가 없습니다.

진행하려면 `square`의 정의를 직접 `unfold`하면 됩니다.

```coq (links := 39)
  unfold square.
```

이제 다룰 거리가 많아졌습니다. 등식의 양변이 모두 곱셈을 포함하는 식이고, 우리는 곱셈에 관한 사실을 많이 알고 있습니다. 특히 곱셈이 교환 법칙과 결합 법칙을 만족한다는 것을 알고 있으며, 이로부터 증명을 마치는 것은 어렵지 않습니다.

```coq (links := 40)
  rewrite mult_assoc.
  assert (H : n × m × n = n × n × m).
    { rewrite mul_comm. apply mult_assoc. }
  rewrite H. rewrite mult_assoc. reflexivity.
Qed.
```

이쯤에서 펼치기와 단순화에 대해 조금 더 깊이 이야기해 볼 필요가 있습니다.

`simpl`, `reflexivity`, `apply` 같은 택틱은 함수의 정의를 펼쳐서 진행할 수 있을 때 그 정의를 자동으로 펼치는 경우가 많다는 것을 이미 보았습니다. 예를 들어 `foo` `m`을 상수 `5`로 정의하면...

```coq (links := 41)
Definition foo (x: nat) := 5.
```

....다음 증명의 `simpl`(또는 `simpl`을 생략했다면 `reflexivity`)은 `foo` `m`을 `(fun` `x` `⇒` `5)` `m`으로 펼치고, 이 식을 더 단순화해 그냥 `5`로 만듭니다.

```coq (links := 42)
Fact silly_fact_1 : ∀ m, foo m + 1 = foo (m + 1) + 1.
Proof.
  intros m.
  simpl.
  reflexivity.
Qed.
```

하지만 이 자동 펼치기는 다소 보수적입니다. 예를 들어 패턴 매칭을 포함하는 조금 더 복잡한 함수를 정의하면...

```coq (links := 43)
Definition bar x :=
  match x with
  | O ⇒ 5
  | S _ ⇒ 5
  end.
```

...비슷한 증명이 막혀 버립니다.

```coq (links := 44)
Fact silly_fact_2_FAILED : ∀ m, bar m + 1 = bar (m + 1) + 1.
Proof.
  intros m.
  simpl. (* 아무 일도 하지 않습니다! *)
Abort.
```

여기서 `simpl`이 진행하지 못하는 이유는, `bar` `m`을 시험 삼아 펼쳐 보니 검사 대상 식(scrutinee)인 `m`이 변수인 match가 남아서 그 `match`를 더 단순화할 수 없다는 것을 알아차리기 때문입니다. `match`의 두 갈래가 똑같다는 것을 알아챌 만큼 똑똑하지는 않으므로, `bar` `m`을 펼치는 것을 포기하고 그대로 둡니다.

마찬가지로 `bar` `(m+1)`을 시험 삼아 펼쳐 보면 검사 대상 식이 함수 적용인 `match`가 남는데, 이 함수 적용은 `+`의 정의를 펼친 뒤에도 그 자체로 단순화할 수 없으므로 `simpl`은 이것을 그대로 둡니다.

이 시점에서 진행할 방법은 두 가지입니다. 하나는 `destruct` `m`을 사용해 증명을 두 경우로 나누고, 각 경우에서 `m`의 더 구체적인 선택(`O` 또는 `S` `_`)에 집중하는 것입니다. 각 경우에서 `bar` 안의 `match`가 이제 진행할 수 있으므로 증명을 쉽게 완성할 수 있습니다.

```coq (links := 45)
Fact silly_fact_2 : ∀ m, bar m + 1 = bar (m + 1) + 1.
Proof.
  intros m.
  destruct m eqn:E.
  - simpl. reflexivity.
  - simpl. reflexivity.
Qed.
```

이 방법도 통하지만, `bar` 안에 숨어 있는 `match`가 진행을 가로막고 있었다는 것을 우리가 알아차려야만 쓸 수 있습니다.

더 직접적인 방법은 Rocq에게 `bar`를 펼치라고 명시적으로 지시하는 것입니다.

```coq (links := 46)
Fact silly_fact_2' : ∀ m, bar m + 1 = bar (m + 1) + 1.
Proof.
  intros m.
  unfold bar.
```

이제 `=` 양쪽의 `match` 식에서 막혀 있다는 것이 분명해졌으므로, 크게 고민하지 않고 `destruct`를 사용해 증명을 마칠 수 있습니다.

```coq
  destruct m eqn:E.
  - reflexivity.
  - reflexivity.
Qed.
```

# 복합 식에 `destruct` 사용하기
%%%
tag := "Tactics-lab176"
file := "Using-destruct-on-Compound-Expressions"
number := false
%%%

지금까지 `destruct`를 사용해 어떤 변수의 값에 대해 경우 분석을 하는 예를 많이 보았습니다. 때로는 어떤 _식_의 결과에 대해 경우를 나누어 추론해야 할 때가 있습니다. 이것도 `destruct`로 할 수 있습니다.

몇 가지 예를 보겠습니다.

```coq (links := 47)
Definition sillyfun (n : nat) : bool :=
  if n =? 3 then false
  else if n =? 5 then false
  else false.

Theorem sillyfun_false : ∀ (n : nat),
  sillyfun n = false.
Proof.
  intros n. unfold sillyfun.
  destruct (n =? 3) eqn:E₁.
    - (* n =? 3 = true *) reflexivity.
    - (* n =? 3 = false *) destruct (n =? 5) eqn:E₂.
      + (* n =? 5 = true *) reflexivity.
      + (* n =? 5 = false *) reflexivity. Qed.
```

위 증명에서 `sillyfun`을 펼치고 나면 `if` `(n` `=?` `3)` `then` `...` `else` `...`에서 막혀 있음을 알게 됩니다. 하지만 `n`은 `3`과 같거나 같지 않거나 둘 중 하나이므로, `destruct` `(eqb` `n` `3)`을 사용해 두 경우에 대해 추론할 수 있습니다.

일반적으로 `destruct` 택틱은 임의의 계산 결과에 대해 경우 분석을 하는 데 사용할 수 있습니다. `e`가 어떤 귀납적으로 정의된 타입 `T`를 타입으로 가지는 식이라면, `destruct` `e`는 `T`의 각 생성자 `c`마다 (목표와 문맥에 있는) `e`의 모든 출현을 `c`로 바꾼 하위 목표를 하나씩 만들어 냅니다.

## 연습문제: 별 3개, 표준 (combine\_split)
%%%
tag := "Tactics-lab177"
number := false
%%%

다음은 {ref "Poly"}[Poly] 장에서 언급한 `split` 함수의 구현입니다.

```coq (links := 48)
Fixpoint split {X Y : Type} (l : list (X×Y))
               : (list X) × (list Y) :=
  match l with
  | [] ⇒ ([], [])
  | (x, y) :: t ⇒
      match split t with
      | (lx, ly) ⇒ (x :: lx, y :: ly)
      end
  end.
```

`split`과 `combine`이 다음과 같은 의미에서 서로 역함수임을 증명하세요.

```coq (links := 49)
Theorem combine_split : ∀ X Y (l : list (X × Y)) l₁ l₂,
  split l = (l₁, l₂) →
  combine l₁ l₂ = l.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

`destruct` 택틱의 `eqn:` 부분은 선택 사항입니다. 우리는 기록을 남기기 위해 대부분 이 부분을 넣어 왔지만, 많은 경우 생략해도 아무 해가 없습니다.

생략할 수 _없는_ 경우의 한 예는 복합 식을 `destruct`할 때입니다. 이때는 `eqn:`이 기록해 두는 정보가 실제로 결정적일 수 있으며, 이를 빼 버리면 `destruct`가 증명을 완성하는 데 필요한 정보를 지워 버릴 수 있습니다. 예를 들어 함수 `sillyfun1`을 다음과 같이 정의했다고 합시다.

```coq (links := 50)
Definition sillyfun1 (n : nat) : bool :=
  if n =? 3 then true
  else if n =? 5 then true
  else false.
```

이제 `n`이 홀수일 때에만 `sillyfun1` `n`이 `true`를 내놓는다는 것을 Rocq에게 납득시키고 싶다고 합시다. 다음과 같이 (`destruct`에 `eqn:` 없이) 증명을 시작하면...

```coq (links := 51)
Theorem sillyfun1_odd_FAILED : ∀ (n : nat),
  sillyfun1 n = true →
  odd n = true.
Proof.
  intros n eq. unfold sillyfun1 in eq.
  destruct (n =? 3).
  (* 막혔습니다... *)
Abort.
```

... 이 시점에서 막히게 됩니다. 문맥에 목표를 증명하기에 충분한 정보가 없기 때문입니다! 문제는 `destruct`가 수행하는 치환이 꽤 무자비하다는 것입니다. 이 경우 `n` `=?` `3`의 모든 출현을 버려 버리는데, 우리에게는 이 식과 그것이 어떻게 분해되었는지에 대한 기억이 어느 정도 남아 있어야 합니다. 경우 분석의 이 갈래에서는 `n` `=?` `3` `=` `true`라고 가정하고 있으므로 `n` `=` `3`이어야 하고, 따라서 `n`이 홀수라고 추론할 수 있어야 하기 때문입니다.

여기서 원하는 것은 기존의 `n` `=?` `3` 출현을 모두 치환해 없애되, 동시에 지금 어떤 경우에 있는지를 기록하는 등식을 문맥에 추가하는 것입니다. `eqn:` 한정자가 바로 이 일을 합니다.

```coq (links := 52)
Theorem sillyfun1_odd : ∀ (n : nat),
  sillyfun1 n = true →
  odd n = true.
Proof.
  intros n eq. unfold sillyfun1 in eq.
  destruct (n =? 3) eqn:Heqe3.
```

이제 위에서 막혔던 시점과 같은 상태가 되었지만, 문맥에 등식 가정이 하나 더 들어 있다는 점이 다릅니다. 이 가정이 바로 진행하는 데 필요한 것입니다.

```coq (links := 53)
    - (* e3 = true *) apply eqb_true in Heqe3.
      rewrite → Heqe3. reflexivity.
    - (* e3 = false *)
     
```

추론 대상인 함수 본문에서 두 번째 동등성 검사에 이르면, 같은 방식으로 다시 `eqn:`을 사용해 증명을 마칠 수 있습니다.

```coq (links := 54)
      destruct (n =? 5) eqn:Heqe5.
        + (* e5 = true *)
          apply eqb_true in Heqe5.
          rewrite → Heqe5. reflexivity.
        + (* e5 = false *) discriminate eq. Qed.
```

## 연습문제: 별 2개, 표준 (destruct\_eqn\_practice)
%%%
tag := "Tactics-lab178"
number := false
%%%

```coq (links := 55)
Theorem bool_fn_applied_thrice :
  ∀ (f : bool → bool) (b : bool),
  f (f (f b)) = f b.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

# 복습
%%%
tag := "Tactics-lab179"
file := "Review"
number := false
%%%

지금까지 Rocq의 가장 기본적인 택틱을 많이 다루었습니다. 앞으로 이어지는 장에서 몇 가지를 더 소개하고, 나중에는 Rocq이 저수준의 세부 사항을 처리하도록 도와주는 더 강력한 _자동화_ 택틱도 보게 될 것입니다. 하지만 기본적으로 일을 해내는 데 필요한 것은 이미 갖추었습니다.

지금까지 본 택틱은 다음과 같습니다.

* `intros`: 가설이나 변수를 목표에서 문맥으로 옮깁니다

* `reflexivity`: (목표가 `e` `=` `e` 꼴일 때) 증명을 마칩니다

* `apply`: 가설, 보조정리, 생성자를 사용해 목표를 증명합니다

* `apply...` `in` `H`: 가설, 보조정리, 생성자를 문맥 안의 가설에 적용합니다(순방향 추론)

* `apply...` `with...`: 패턴 매칭으로 정해지지 않는 변수의 값을 명시적으로 지정합니다

* `specialize` `(H` `...)`: 가설의 변수 일부를 고정해 가설을 구체화합니다

* `simpl`: 목표 안의 계산을 단순화합니다

* `simpl` `in` `H`: ... 또는 가설 안의 계산을 단순화합니다

* `rewrite`: 등식 가설(또는 보조정리)을 사용해 목표를 재작성합니다

* `rewrite` `...` `in` `H`: ... 또는 가설을 재작성합니다

* `symmetry`: `t=u` 꼴의 목표를 `u=t`로 바꿉니다

* `symmetry` `in` `H`: `t=u` 꼴의 가설을 `u=t`로 바꿉니다

* `transitivity` `y`: 새 하위 목표 `x=y`와 `y=z` 두 개를 증명해 목표 `x=z`를 증명합니다

* `unfold`: 목표 안에서 정의된 상수를 그 정의의 우변으로 바꿉니다

* `unfold...` `in` `H`: ... 또는 가설 안에서 바꿉니다

* `destruct...` `as...`: 귀납적으로 정의된 타입의 값에 대해 경우 분석을 합니다

* `destruct...` `eqn:...`: 경우 분석의 결과를 기록하는, 문맥에 추가할 등식의 이름을 지정합니다

* `induction...` `as...`: 귀납적으로 정의된 타입의 값에 대해 귀납법을 적용합니다

* `injection...` `as...`: 귀납적으로 정의된 타입의 값 사이의 등식에 대해 단사성으로 추론합니다

* `discriminate`: 귀납적으로 정의된 타입의 값 사이의 등식에 대해 생성자가 서로 구별된다는 성질로 추론합니다

* `replace` `x` `with` `y`: 현재 목표의 모든 곳에서 `x`를 `y`로 바꾸고, `x` `=` `y`라는 하위 목표를 만듭니다.

* `assert` `(H:` `e)`(또는 `assert` `(e)` `as` `H`): "지역 보조정리" `e`를 도입하고 그 이름을 `H`라고 붙입니다

* `generalize` `dependent` `x`: 변수 `x`(와 그것에 의존하는 다른 모든 것)를 문맥에서 꺼내 목표 식 안의 명시적인 가설로 되돌려 놓습니다

* `f_equal`: `f` `x` `=` `f` `y` 꼴의 목표를 `x` `=` `y`로 바꿉니다

# 추가 연습문제
%%%
tag := "Tactics-lab180"
file := "Additional-Exercises"
number := false
%%%

## 연습문제: 별 3개, 표준 (eqb\_sym)
%%%
tag := "Tactics-lab181"
number := false
%%%

```coq (links := 56)
Theorem eqb_sym : ∀ (n m : nat),
  (n =? m) = (m =? n).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 고급, 선택 (eqb\_sym\_informal)
%%%
tag := "Tactics-lab182"
number := false
%%%

위의 형식적 증명에 대응하는 이 보조정리의 비형식적 증명을 작성하세요.

정리: 임의의 `nat` `n` `m`에 대해 `(n` `=?` `m)` `=` `(m` `=?` `n)`이다.

증명:

```coq
   (* 여기를 채우세요 *)
☐
```

## 연습문제: 별 3개, 표준, 선택 (eqb\_trans)
%%%
tag := "Tactics-lab183"
number := false
%%%

```coq (links := 57)
Theorem eqb_trans : ∀ n m p,
  n =? m = true →
  m =? p = true →
  n =? p = true.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 고급 (split\_combine)
%%%
tag := "Tactics-lab184"
number := false
%%%

앞의 연습문제에서 `combine`이 `split`의 역함수임을 증명했습니다. 아래 `split_combine_statement`의 정의를 `split`이 `combine`의 역함수라는 성질로 완성하세요. 그런 다음 그 성질이 성립함을 증명하세요.

힌트: {ref "Poly"}[Poly]에 있는 `combine`의 정의를 살펴보세요. 여러분이 진술할 성질은 기저 경우에서 리스트 원소 일부를 버릴 수도 있는 `combine`의 동작을 고려해야 합니다.

```coq (links := 58)
Definition split_combine_statement : Prop
  (* (": Prop"은 여기서 논리적 명제에
     이름을 붙인다는 뜻입니다.) *)
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Theorem split_combine : split_combine_statement.
Proof.
(* 여기를 채우세요 *) Admitted.

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_split_combine : option (nat×string) := None.
☐
```

## 연습문제: 별 3개, 고급 (filter\_exercise)
%%%
tag := "Tactics-lab185"
number := false
%%%

```coq (links := 59)
Theorem filter_exercise : ∀ (X : Type) (test : X → bool)
                                 (x : X) (l lf : list X),
  filter test l = x :: lf →
  test x = true.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 4개, 고급, 특히 유용 (forall\_exists\_challenge)
%%%
tag := "Tactics-lab186"
number := false
%%%

재귀적인 `Fixpoints` 두 개, `forallb`와 `existsb`를 정의하세요. 첫 번째는 리스트의 모든 원소가 주어진 술어를 만족하는지 검사합니다.

```coq
forallb odd [1;3;5;7;9] = true
forallb negb [false;false] = true
forallb even [0;2;4;5] = false
forallb (eqb 5) [] = true
```

두 번째는 리스트에 주어진 술어를 만족하는 원소가 존재하는지 검사합니다.

```coq
existsb (eqb 5) [0;2;3;6] = false
existsb (andb true) [true;true;false] = true
existsb odd [1;0;0;0;0;3] = true
existsb even [] = false
```

다음으로 `forallb`와 `negb`를 사용해 `existsb`의 _비재귀적_ 버전을 정의하고, 이름을 `existsb'`이라고 하세요.

마지막으로 `existsb'`과 `existsb`가 같은 동작을 한다는 정리 `existsb_existsb'`을 증명하세요.

```coq (links := 60)
Fixpoint forallb {X : Type} (test : X → bool) (l : list X) : bool
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Example test_forallb_1 : forallb odd [1;3;5;7;9] = true.
Proof. (* 여기를 채우세요 *) Admitted.

Example test_forallb_2 : forallb negb [false;false] = true.
Proof. (* 여기를 채우세요 *) Admitted.

Example test_forallb_3 : forallb even [0;2;4;5] = false.
Proof. (* 여기를 채우세요 *) Admitted.

Example test_forallb_4 : forallb (eqb 5) [] = true.
Proof. (* 여기를 채우세요 *) Admitted.

Fixpoint existsb {X : Type} (test : X → bool) (l : list X) : bool
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Example test_existsb_1 : existsb (eqb 5) [0;2;3;6] = false.
Proof. (* 여기를 채우세요 *) Admitted.

Example test_existsb_2 : existsb (andb true) [true;true;false] = true.
Proof. (* 여기를 채우세요 *) Admitted.

Example test_existsb_3 : existsb odd [1;0;0;0;0;3] = true.
Proof. (* 여기를 채우세요 *) Admitted.

Example test_existsb_4 : existsb even [] = false.
Proof. (* 여기를 채우세요 *) Admitted.

Definition existsb' {X : Type} (test : X → bool) (l : list X) : bool
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Theorem existsb_existsb' : ∀ (X : Type) (test : X → bool) (l : list X),
  existsb test l = existsb' test l.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```

```coq
(* 2026-08-24 10:03 *)
```

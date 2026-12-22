import VersoManual
import SFVerso
import VFA.Maps.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Maps: 전체 맵과 부분 맵" =>
%%%
tag := "Maps"
file := "Maps"
number := false
%%%

이 짧은 장에서는 두 종류의 맵을 정의합니다. 하나는 조회하려는 키가 없을 때 돌려줄 _기본_ 원소를 갖춘 _전체_ 맵이고, 다른 하나는 성공이나 실패를 나타내는 `option`을 돌려주는 _부분_ 맵입니다. 앞으로 이어질 장들에서는 맵을 사용해 다른 자료 구조를 검증할 것입니다.

# 전체 맵
%%%
tag := "Maps-lab107"
file := "Total-Maps"
number := false
%%%

1권의 [Lists](../lf/Lists/) 장에서는 키-값 쌍의 리스트로 맵을 구현했습니다. 여기서는 그 대신 함수로 맵을 구현합니다. 함수를 쓰면 맵을 _외연적(extensional)_으로 다룰 수 있습니다. 즉 두 맵이 각 키를 같은 값으로 보낸다면 두 맵은 같습니다. 중복된 키나 리스트 안에서 쌍의 순서처럼 리스트를 쓸 때 생기는 문제는 걱정하지 않아도 됩니다. 따라서 맵을 사용하는 증명도 더 간단해집니다.

직관적으로 말하면, 타입 `A`에 대한 전체 맵은 키를 조회해 `A` 타입의 값을 내놓는 데 쓸 수 있는 함수 _그 자체_입니다. 간단하게 하기 위해 우리 맵의 키는 자연수로 정합니다.

```coq (links := 1)
Definition total_map (A : Type) : Type := nat → A.
```

함수 `t_empty`는 기본 원소를 받아 빈 전체 맵을 내놓습니다. 이 맵은 어떤 id에 적용하든 언제나 그 기본 원소를 돌려줍니다.

```coq (links := 2)
Definition t_empty {A : Type} (v : A) : total_map A :=
  (fun _ ⇒ v).
```

더 흥미로운 것은 `update` 함수입니다. 이 함수는 (전과 마찬가지로) 맵 `m`, 키 `x`, 값 `v`를 받아서, `x`는 `v`로 보내고 나머지 모든 키는 `m`이 보내는 곳으로 그대로 보내는 새 맵을 돌려줍니다.

```coq (links := 3)
Definition t_update {A : Type}
           (m : total_map A) (x : nat) (v : A) : total_map A :=
  fun x' ⇒ if x =? x' then v else m x'.
```

이 정의는 고차 프로그래밍의 좋은 예입니다. `t_update` 함수는 _함수_ `m`을 받아서, 원하는 맵처럼 동작하는 새 함수, 즉 `fun` `x'` `⇒` `...` 꼴의 함수를 내놓습니다.

예를 들어 `id`를 `bool`로 보내는 맵 가운데 `Id` `3`은 `true`로, 나머지 모든 키는 `false`로 보내는 맵을 다음과 같이 만들 수 있습니다.

```coq (links := 4)
Definition examplemap :=
  t_update (t_update (t_empty false) 1 false) 3 true.
```

이것으로 전체 맵의 정의가 끝났습니다. 참고로 `find` 연산은 따로 정의할 필요가 없습니다. 그냥 함수 적용이니까요!

```coq (links := 5)
Example update_example1 : examplemap 0 = false.
Proof. reflexivity. Qed.

Example update_example2 : examplemap 1 = false.
Proof. reflexivity. Qed.

Example update_example3 : examplemap 2 = false.
Proof. reflexivity. Qed.

Example update_example4 : examplemap 3 = true.
Proof. reflexivity. Qed.
```

이후 장들에서 맵을 사용하려면 맵이 어떻게 동작하는지에 관한 몇 가지 기본 사실이 필요합니다. 아래 연습문제를 풀지 않더라도 보조정리의 진술만큼은 확실히 이해해 두세요! (일부 증명에는 [Logic](../lf/Logic/) 장에서 다룬 `functional_extensionality` 공리가 필요합니다.)

## 연습문제: 별 1개, 표준 (t\_apply\_empty)
%%%
tag := "Maps-lab108"
number := false
%%%

빈 맵은 모든 키에 대해 기본 원소를 돌려줍니다.

```coq (links := 6)
Lemma t_apply_empty:  ∀ A x v, @t_empty A v x = v.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 1개, 표준 (t\_update\_eq)
%%%
tag := "Maps-lab109"
number := false
%%%

맵 `m`의 키 `x`를 새 값 `v`로 갱신한 뒤, 그 `update`로 얻은 맵에서 `x`를 조회하면 `v`가 돌아옵니다.

```coq (links := 7)
Lemma t_update_eq : ∀ A (m: total_map A) x v,
  (t_update m x v) x = v.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 1개, 표준 (t\_update\_neq)
%%%
tag := "Maps-lab110"
number := false
%%%

맵 `m`의 키 `x₁`을 갱신한 뒤, 그 결과 맵에서 _다른_ 키 `x₂`를 조회하면 `m`이 내놓았을 결과와 같은 결과를 얻습니다.

```coq (links := 8)
Theorem t_update_neq : ∀ (X:Type) v x₁ x₂
                         (m : total_map X),
  x₁ ≠ x₂ →
  (t_update m x₁ v) x₂ = m x₂.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 1개, 표준 (t\_update\_shadow)
%%%
tag := "Maps-lab111"
number := false
%%%

맵 `m`의 키 `x`를 값 `v₁`으로 갱신하고, 다시 같은 키 `x`를 다른 값 `v₂`로 갱신하면, 그 결과 맵은 `m`에 두 번째 `update`만 수행해 얻은 더 단순한 맵과 똑같이 동작합니다(어떤 키에 적용하든 같은 결과를 냅니다).

```coq (links := 9)
Lemma t_update_shadow : ∀ A (m: total_map A) v₁ v₂ x,
    t_update (t_update m x v₁) x v₂
  = t_update m x v₂.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 1개, 표준 (t\_update\_same)
%%%
tag := "Maps-lab112"
number := false
%%%

맵의 키 `x`에 `m`에서 이미 가지고 있는 값과 같은 값을 넣도록 갱신하면, 그 결과는 `m`과 같습니다.

```coq (links := 10)
Theorem t_update_same : ∀ X x (m : total_map X),
  t_update m x (m x) = m.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 1개, 표준 (t\_update\_permute)
%%%
tag := "Maps-lab113"
number := false
%%%

맵 `m`을 서로 다른 두 키에서 갱신할 때는 어떤 순서로 갱신하든 상관없습니다.

```coq (links := 11)
Theorem t_update_permute : ∀ (X:Type) v₁ v₂ x₁ x₂
                             (m : total_map X),
  x₂ ≠ x₁ →
    (t_update (t_update m x₂ v₂) x₁ v₁)
  = (t_update (t_update m x₁ v₁) x₂ v₂).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

# 부분 맵
%%%
tag := "Maps-lab114"
file := "Partial-Maps"
number := false
%%%

원소 타입이 `A`인 부분 맵은 그저 원소 타입이 `option` `A`이고 기본 원소가 `None`인 전체 맵일 뿐입니다.

```coq (links := 12)
Definition partial_map (A : Type) := total_map (option A).

Definition empty {A : Type} : partial_map A :=
  t_empty None.

Definition update {A : Type}
           (m : partial_map A) (x : nat) (v : A) : partial_map A :=
  t_update m x (Some v).
```

전체 맵에 관한 기본 보조정리들은 모두 쉽게 부분 맵으로 끌어올릴 수 있습니다.

```coq (links := 13)
Lemma apply_empty : ∀ A x, @empty A x = None.
Proof.
  intros. unfold empty. rewrite t_apply_empty.
  reflexivity.
Qed.

Lemma update_eq : ∀ A (m: partial_map A) x v,
  (update m x v) x = Some v.
Proof.
  intros. unfold update. rewrite t_update_eq.
  reflexivity.
Qed.

Theorem update_neq : ∀ (X:Type) v x₁ x₂
                       (m : partial_map X),
  x₂ ≠ x₁ →
  (update m x₂ v) x₁ = m x₁.
Proof.
  intros X v x₁ x₂ m H.
  unfold update. rewrite t_update_neq; auto.
Qed.

Lemma update_shadow : ∀ A (m: partial_map A) v₁ v₂ x,
  update (update m x v₁) x v₂ = update m x v₂.
Proof.
  intros A m v₁ v₂ x₁. unfold update. rewrite t_update_shadow.
  reflexivity.
Qed.

Theorem update_same : ∀ X v x (m : partial_map X),
  m x = Some v →
  update m x v = m.
Proof.
  intros X v x m H. unfold update. rewrite <- H.
  apply t_update_same.
Qed.

Theorem update_permute : ∀ (X:Type) v₁ v₂ x₁ x₂
                                (m : partial_map X),
  x₂ ≠ x₁ →
    (update (update m x₂ v₂) x₁ v₁)
  = (update (update m x₁ v₁) x₂ v₂).
Proof.
  intros X v₁ v₂ x₁ x₂ m. unfold update.
  apply t_update_permute.
Qed.

(* 2026-08-24 09:43 *)
```

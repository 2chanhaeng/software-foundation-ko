// Maps: 전체 맵과 부분 맵: 이 판의 몫. 본문은 /common/vfa/maps.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/vfa/maps.typ": maps
#show: chapter
#let linked = link-table(read("maps.links.tsv"))

#let ids = (
  "Maps": <vfa-Maps>,
  "전체 맵": <vfa-Maps-lab107>,
  "부분 맵": <vfa-Maps-lab114>,
  "Lists": <lf-Lists>,
)

#let parts = (
  // Maps
  // 전체 맵
  "total_map": linked(1)[```coq
Definition total_map (A : Type) : Type := nat → A.
```],
  "t_empty": linked(2)[```coq
Definition t_empty {A : Type} (v : A) : total_map A :=
  (fun _ ⇒ v).
```],
  "t_update": linked(3)[```coq
Definition t_update {A : Type}
           (m : total_map A) (x : nat) (v : A) : total_map A :=
  fun x' ⇒ if x =? x' then v else m x'.
```],
  "전체 맵 1": [
예를 들어 `id`를 `bool`로 보내는 맵 가운데 `Id` `3`은 `true`로, 나머지 모든 키는 `false`로 보내는 맵을 다음과 같이 만들 수 있습니다.
],
  "examplemap": linked(4)[```coq
Definition examplemap :=
  t_update (t_update (t_empty false) 1 false) 3 true.
```],
  "update_example1": linked(5)[```coq
Example update_example1 : examplemap 0 = false.
Proof. reflexivity. Qed.

Example update_example2 : examplemap 1 = false.
Proof. reflexivity. Qed.

Example update_example3 : examplemap 2 = false.
Proof. reflexivity. Qed.

Example update_example4 : examplemap 3 = true.
Proof. reflexivity. Qed.
```],
  "전체 맵 2": [
이후 장들에서 맵을 사용하려면 맵이 어떻게 동작하는지에 관한 몇 가지 기본 사실이 필요합니다. 아래 연습문제를 풀지 않더라도 보조정리의 진술만큼은 확실히 이해해 두세요! (일부 증명에는 #xlink(<lf-Logic>)[Logic] 장에서 다룬 `functional_extensionality` 공리가 필요합니다.)
],
  "연습문제 t_apply_empty": body => [
=== 연습문제: 별 1개, 표준 (t\_apply\_empty) <vfa-Maps-lab108>

#body
],
  "t_apply_empty": linked(6)[```coq
Lemma t_apply_empty:  ∀ A x v, @t_empty A v x = v.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 t_update_eq": body => [
=== 연습문제: 별 1개, 표준 (t\_update\_eq) <vfa-Maps-lab109>

#body
],
  "t_update_eq": linked(7)[```coq
Lemma t_update_eq : ∀ A (m: total_map A) x v,
  (t_update m x v) x = v.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 t_update_neq": body => [
=== 연습문제: 별 1개, 표준 (t\_update\_neq) <vfa-Maps-lab110>

#body
],
  "t_update_neq": linked(8)[```coq
Theorem t_update_neq : ∀ (X:Type) v x₁ x₂
                         (m : total_map X),
  x₁ ≠ x₂ →
  (t_update m x₁ v) x₂ = m x₂.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 t_update_shadow": body => [
=== 연습문제: 별 1개, 표준 (t\_update\_shadow) <vfa-Maps-lab111>

#body
],
  "t_update_shadow": linked(9)[```coq
Lemma t_update_shadow : ∀ A (m: total_map A) v₁ v₂ x,
    t_update (t_update m x v₁) x v₂
  = t_update m x v₂.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 t_update_same": body => [
=== 연습문제: 별 1개, 표준 (t\_update\_same) <vfa-Maps-lab112>

#body
],
  "t_update_same": linked(10)[```coq
Theorem t_update_same : ∀ X x (m : total_map X),
  t_update m x (m x) = m.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 t_update_permute": body => [
=== 연습문제: 별 1개, 표준 (t\_update\_permute) <vfa-Maps-lab113>

#body
],
  "t_update_permute": linked(11)[```coq
Theorem t_update_permute : ∀ (X:Type) v₁ v₂ x₁ x₂
                             (m : total_map X),
  x₂ ≠ x₁ →
    (t_update (t_update m x₂ v₂) x₁ v₁)
  = (t_update (t_update m x₁ v₁) x₂ v₂).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 부분 맵
  "partial_map": linked(12)[```coq
Definition partial_map (A : Type) := total_map (option A).

Definition empty {A : Type} : partial_map A :=
  t_empty None.

Definition update {A : Type}
           (m : partial_map A) (x : nat) (v : A) : partial_map A :=
  t_update m x (Some v).
```],
  "apply_empty": linked(13)[```coq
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
```],
)

#maps(..side(ids, parts))

// LibSepMinimal: 부록 - 최소한의 건전성 증명: 이 판의 몫. 본문은 /common/slf/libsepminimal.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/slf/libsepminimal.typ": libsepminimal
#show: chapter
#let linked = link-table(read("libsepminimal.links.tsv"))

#let ids = (
  "LibSepMinimal": <slf-LibSepMinimal>,
  "소스 언어": <slf-LibSepMinimal-lab629>,
  "구문": <slf-LibSepMinimal-lab630>,
  "의미론": <slf-LibSepMinimal-lab631>,
  "옴니 큰 걸음 의미론의 정의": <slf-LibSepMinimal-lab632>,
  "힙 동등성과 힙 서로소성을 위한 자동화": <slf-LibSepMinimal-lab633>,
  "힙 술어와 함축": <slf-LibSepMinimal-lab634>,
  "외연성 공리": <slf-LibSepMinimal-lab635>,
  "핵심 힙 술어": <slf-LibSepMinimal-lab636>,
  "함축": <slf-LibSepMinimal-lab637>,
  "hstar의 성질": <slf-LibSepMinimal-lab638>,
  "hpure의 성질": <slf-LibSepMinimal-lab639>,
  "hexists의 성질": <slf-LibSepMinimal-lab640>,
  "hforall의 성질": <slf-LibSepMinimal-lab641>,
  "hsingle의 성질": <slf-LibSepMinimal-lab642>,
  "함축을 단순화하는 기본 택틱": <slf-LibSepMinimal-lab643>,
  "분리 논리": <slf-LibSepMinimal-lab644>,
  "분리 논리 삼중쌍의 정의": <slf-LibSepMinimal-lab645>,
  "옴니 큰 걸음 의미론의 핵심 성질": <slf-LibSepMinimal-lab646>,
  "구조 규칙": <slf-LibSepMinimal-lab647>,
  "항에 대한 추론 규칙": <slf-LibSepMinimal-lab648>,
  "기본 연산의 명세": <slf-LibSepMinimal-lab649>,
  "보너스: 증명 예제": <slf-LibSepMinimal-lab650>,
)

#let parts = (
  // LibSepMinimal
  // 소스 언어
  // 구문
  "구문 1": linked(1)[```coq
Set Implicit Arguments.
From SLF Require Export LibString LibCore.
From SLF Require Export LibSepTLCbuffer LibSepFmap.
Module Fmap := LibSepFmap.
```],
  "var": linked(2)[```coq
Definition var : Type := string.

Definition var_eq := String.string_dec.
```],
  "loc": linked(3)[```coq
Definition loc : Type := nat.
```],
  "prim": linked(4)[```coq
Inductive prim : Type :=
  | val_ref : prim
  | val_get : prim
  | val_set : prim
  | val_free : prim
  | val_add : prim
  | val_div : prim
  | val_rand : prim.
```],
  "val": linked(5)[```coq
Inductive val : Type :=
  | val_unit : val
  | val_bool : bool → val
  | val_int : int → val
  | val_loc : loc → val
  | val_prim : prim → val
  | val_fix : var → var → trm → val
```],
  "구문 2": linked(6)[```coq
with trm : Type :=
  | trm_val : val → trm
  | trm_var : var → trm
  | trm_fix : var → var → trm → trm
  | trm_app : trm → trm → trm
  | trm_let : var → trm → trm → trm
  | trm_if : trm → trm → trm → trm.
```],
  "구문 3": linked(7)[```coq
Coercion val_bool : bool >-> val.
Coercion val_int : Z >-> val.
Coercion val_loc : loc >-> val.
Coercion val_prim : prim >-> val.
Coercion trm_val : val >-> trm.
Coercion trm_var : var >-> trm.
Coercion trm_app : trm >-> Funclass.
```],
  "Inhab_val": linked(8)[```coq
Global Instance Inhab_val : Inhab val.
Proof. apply (Inhab_of_val val_unit). Qed.
```],
  "구문 4": [
힙, 다른 말로 힙은 위치에서 값으로 가는 유한 맵으로 이루어집니다. 유한 맵은 `LibSepFmap.v` 파일에서 형식화합니다. (타입클래스로 인한 복잡함을 피하려고 일부러 TLC의 유한 맵 라이브러리를 쓰지 않습니다.)
],
  "heap": linked(9)[```coq
Definition heap : Type := fmap loc val.
```],
  "구문 5": [
암묵적 타입(implicit types) 선언으로 메타변수를 타입과 연관 짓습니다.
],
  "구문 6": linked(10)[```coq
Implicit Types f : var.
Implicit Types b : bool.
Implicit Types p : loc.
Implicit Types n : int.
Implicit Types v w r : val.
Implicit Types t : trm.
Implicit Types s h : heap.
```],
  // 의미론
  "subst": linked(11)[```coq
Fixpoint subst (y:var) (w:val) (t:trm) : trm :=
  let aux t := subst y w t in
  let if_y_eq x t₁ t₂ := if var_eq x y then t₁ else t₂ in
  match t with
  | trm_val v ⇒ trm_val v
  | trm_var x ⇒ if_y_eq x (trm_val w) t
  | trm_fix f x t₁ ⇒ trm_fix f x (if_y_eq f t₁ (if_y_eq x t₁ (aux t₁)))
  | trm_app t₁ t₂ ⇒ trm_app (aux t₁) (aux t₂)
  | trm_let x t₁ t₂ ⇒ trm_let x (aux t₁) (if_y_eq x t₂ (aux t₂))
  | trm_if t₀ t₁ t₂ ⇒ trm_if (aux t₀) (aux t₁) (aux t₂)
  end.
```],
  // 옴니 큰 걸음 의미론의 정의
  "eval": linked(12)[```coq
Implicit Types Q : val→heap→Prop.

Inductive eval : heap → trm → (val→heap→Prop) → Prop :=
  | eval_val : ∀ s v Q,
      Q v s →
      eval s (trm_val v) Q
  | eval_fix : ∀ s f x t₁ Q,
      Q (val_fix f x t₁) s →
      eval s (trm_fix f x t₁) Q
  | eval_app_fix : ∀ s v₁ v₂ f x t₁ Q,
      v₁ = val_fix f x t₁ →
      eval s (subst x v₂ (subst f v₁ t₁)) Q →
      eval s (trm_app v₁ v₂) Q
  | eval_let : ∀ Q₁ s x t₁ t₂ Q,
      eval s t₁ Q₁ →
      (∀ v₁ s₂, Q₁ v₁ s₂ → eval s₂ (subst x v₁ t₂) Q) →
      eval s (trm_let x t₁ t₂) Q
  | eval_if : ∀ s (b:bool) t₁ t₂ Q,
      eval s (if b then t₁ else t₂) Q →
      eval s (trm_if (val_bool b) t₁ t₂) Q
  | eval_add : ∀ s n₁ n₂ Q,
      Q (val_int (n₁ + n₂)) s →
      eval s (val_add (val_int n₁) (val_int n₂)) Q
  | eval_div : ∀ s n₁ n₂ Q,
      n₂ ≠ 0 →
      Q (val_int (Z.quot n₁ n₂)) s →
      eval s (val_div (val_int n₁) (val_int n₂)) Q
  | eval_rand : ∀ s n Q,
      n > 0 →
      (∀ n₁, 0 ≤ n₁ < n → Q n₁ s) →
      eval s (val_rand (val_int n)) Q
  | eval_ref : ∀ s v Q,
      (∀ p, ¬ Fmap.indom s p →
          Q (val_loc p) (Fmap.update s p v)) →
      eval s (val_ref v) Q
  | eval_get : ∀ s p Q,
      Fmap.indom s p →
      Q (Fmap.read s p) s →
      eval s (val_get (val_loc p)) Q
  | eval_set : ∀ s p v Q,
      Fmap.indom s p →
      Q val_unit (Fmap.update s p v) →
      eval s (val_set (val_loc p) v) Q
  | eval_free : ∀ s p Q,
      Fmap.indom s p →
      Q val_unit (Fmap.remove s p) →
      eval s (val_free (val_loc p)) Q.
```],
  // 힙 동등성과 힙 서로소성을 위한 자동화
  "힙 동등성과 힙 서로소성을 위한 자동화 1": [
힙 사이의 동등성을 단언하는 목표, 즉 `h₁` `=` `h₂` 꼴의 목표에 대해서는 몇 가지 정리 작업을 수행하도록 자동화를 설정합니다. 치환, 빈 힙 제거, 결합 법칙에 따른 정규화가 그것입니다.
],
  "힙 동등성과 힙 서로소성을 위한 자동화 2": linked(13)[```coq
#[global] Hint Rewrite union_assoc union_empty_l union_empty_r : fmap.
#[global] Hint Extern 1 (_ = _ :> heap) ⇒ subst; autorewrite with fmap.
```],
  "힙 동등성과 힙 서로소성을 위한 자동화 3": [
힙 사이의 서로소성을 단언하는 목표, 즉 `Fmap.disjoint` `h₁` `h₂` 꼴의 목표에 대해서는 단순화를 수행하도록 자동화를 설정합니다. 치환, 힙의 합집합에 대한 서로소 술어의 분배 법칙 활용, 빈 힙과의 서로소성 활용이 그것입니다. 여기서 쓰는 택틱 `jauto_set`은 TLC 라이브러리에서 온 것으로, 본질적으로 논리곱과 존재 양화를 분해합니다.
],
  "힙 동등성과 힙 서로소성을 위한 자동화 4": linked(14)[```coq
#[global] Hint Resolve Fmap.disjoint_empty_l Fmap.disjoint_empty_r.
#[global] Hint Rewrite disjoint_union_eq_l disjoint_union_eq_r : disjoint.
#[global] Hint Extern 1 (Fmap.disjoint _ _) ⇒
  subst; autorewrite with rew_disjoint in *; jauto_set.
```],
  // 힙 술어와 함축
  // 외연성 공리
  "외연성 공리 1": [
외연성 공리는 `hprop` 타입의 힙 술어 사이의 동등성, 그리고 `val→hprop` 타입의 사후 조건 사이의 동등성을 단언하는 데 꼭 필요합니다.
],
  "functional_extensionality": linked(15)[```coq
Axiom functional_extensionality : ∀ A B (f g:A→B),
  (∀ x, f x = g x) →
  f = g.

Axiom propositional_extensionality : ∀ (P Q:Prop),
  (P ↔ Q) →
  P = Q.
```],
  // 핵심 힙 술어
  "hprop": linked(16)[```coq
Definition hprop := heap → Prop.
```],
  "핵심 힙 술어 1": [
메타변수를 몇 개 더 바인딩합니다.
],
  "핵심 힙 술어 2": linked(17)[```coq
Implicit Types P : Prop.
Implicit Types H : hprop.
```],
  "hempty": linked(18)[```coq
Definition hempty : hprop :=
  fun h ⇒ (h = Fmap.empty).

Definition hsingle (p:loc) (v:val) : hprop :=
  fun h ⇒ (h = Fmap.single p v).

Definition hstar (H₁ H₂ : hprop) : hprop :=
  fun h ⇒ ∃ h₁ h₂, H₁ h₁
                              ∧ H₂ h₂
                              ∧ Fmap.disjoint h₁ h₂
                              ∧ h = Fmap.union h₁ h₂.

Definition hexists A (J:A→hprop) : hprop :=
  fun h ⇒ ∃ x, J x h.

Definition hforall (A : Type) (J : A → hprop) : hprop :=
  fun h ⇒ ∀ x, J x h.

Definition hpure (P:Prop) : hprop := (* \∃ (p:P), \[] 로 인코딩함 *)
  hexists (fun (p:P) ⇒ hempty).

Declare Scope hprop_scope.

Notation "\[]" := (hempty)
  (at level 0) : hprop_scope.

Notation "\[ P ]" := (hpure P)
  (at level 0, format "\[ P ]") : hprop_scope.

Notation "p '~~>' v" := (hsingle p v) (at level 32) : hprop_scope.

Notation "H₁ '\*' H₂" := (hstar H₁ H₂)
  (at level 41, right associativity) : hprop_scope.

Notation "Q \*+ H" := (fun x ⇒ hstar (Q x) H)
  (at level 40) : hprop_scope.

Notation "'\exists' x₁ .. xn , H" :=
  (hexists (fun x₁ ⇒ .. (hexists (fun xn ⇒ H)) ..))
  (at level 39, x₁ binder, H at level 50, right associativity,
   format "'[' '\exists' '/ '  x₁  ..  xn , '/ '  H ']'") : hprop_scope.

Notation "'\forall' x₁ .. xn , H" :=
  (hforall (fun x₁ ⇒ .. (hforall (fun xn ⇒ H)) ..))
  (at level 39, x₁ binder, H at level 50, right associativity,
   format "'[' '\forall' '/ '  x₁  ..  xn , '/ '  H ']'") : hprop_scope.
```],
  // 함축
  "함축 1": ```coq
Declare Scope hprop_scope.
Open Scope hprop_scope.
```,
  "himpl": linked(19)[```coq
Definition himpl (H₁ H₂:hprop) : Prop :=
  ∀ h, H₁ h → H₂ h.

Notation "H₁ ==> H₂" := (himpl H₁ H₂) (at level 55) : hprop_scope.
```],
  "qimpl": linked(20)[```coq
Definition qimpl A (Q₁ Q₂:A→hprop) : Prop :=
  ∀ (v:A), Q₁ v ==> Q₂ v.

Notation "Q₁ ===> Q₂" := (qimpl Q₁ Q₂) (at level 55) : hprop_scope.
```],
  "himpl_refl": linked(21)[```coq
Lemma himpl_refl : ∀ H,
  H ==> H.
Proof. introv M. auto. Qed.

Lemma himpl_trans : ∀ H₂ H₁ H₃,
  (H₁ ==> H₂) →
  (H₂ ==> H₃) →
  (H₁ ==> H₃).
Proof. introv M₁ M₂. unfolds* himpl. Qed.

Lemma himpl_antisym : ∀ H₁ H₂,
  (H₁ ==> H₂) →
  (H₂ ==> H₁) →
  (H₁ = H₂).
Proof. introv M₁ M₂. applys pred_ext_1. intros h. iff*. Qed.

Lemma qimpl_refl : ∀ Q,
  Q ===> Q.
Proof. intros Q v. applys himpl_refl. Qed.

#[global] Hint Resolve himpl_refl qimpl_refl.
```],
  // hstar의 성질
  "hstar_intro": linked(22)[```coq
Lemma hstar_intro : ∀ H₁ H₂ h₁ h₂,
  H₁ h₁ →
  H₂ h₂ →
  Fmap.disjoint h₁ h₂ →
  (H₁ \* H₂) (Fmap.union h₁ h₂).
Proof. intros. ∃* h₁ h₂. Qed.

Lemma hstar_comm : ∀ H₁ H₂,
   H₁ \* H₂ = H₂ \* H₁.
Proof.
  unfold hprop, hstar. intros H₁ H₂. applys himpl_antisym.
  { intros h (h₁&h₂&M₁&M₂&D&U).
    rewrite* Fmap.union_comm_of_disjoint in U. ∃* h₂ h₁. }
  { intros h (h₁&h₂&M₁&M₂&D&U).
    rewrite* Fmap.union_comm_of_disjoint in U. ∃* h₂ h₁. }
Qed.

Lemma hstar_assoc : ∀ H₁ H₂ H₃,
  (H₁ \* H₂) \* H₃ = H₁ \* (H₂ \* H₃).
Proof.
  intros H₁ H₂ H₃. applys himpl_antisym; intros h.
  { intros (h'&h₃&(h₁&h₂&M₃&M₄&D'&U')&M₂&D&U). subst h'.
    ∃ h₁ (h₂ \+ h₃). splits*. { applys* hstar_intro. } }
  { intros (h₁&h'&M₁&(h₂&h₃&M₃&M₄&D'&U')&D&U). subst h'.
    ∃ (h₁ \+ h₂) h₃. splits*. { applys* hstar_intro. } }
Qed.

Lemma hstar_hempty_l : ∀ H,
  \[] \* H = H.
Proof.
  intros. applys himpl_antisym; intros h.
  { intros (h₁&h₂&M₁&M₂&D&U). hnf in M₁. subst. rewrite* Fmap.union_empty_l. }
  { intros M. ∃ (@Fmap.empty loc val) h. splits*. { hnfs*. } }
Qed.

Lemma hstar_hexists : ∀ A (J:A→hprop) H,
  (hexists J) \* H = hexists (fun x ⇒ (J x) \* H).
Proof.
  intros. applys himpl_antisym; intros h.
  { intros (h₁&h₂&(x&M₁)&M₂&D&U). ∃* x h₁ h₂. }
  { intros (x&(h₁&h₂&M₁&M₂&D&U)). ∃ h₁ h₂. splits*. { ∃* x. } }
Qed.

Lemma hstar_hforall : ∀ H A (J:A→hprop),
  (hforall J) \* H ==> hforall (J \*+ H).
Proof.
  intros. intros h M. destruct M as (h₁&h₂&M₁&M₂&D&U). intros x. ∃* h₁ h₂.
Qed.

Lemma himpl_frame_l : ∀ H₂ H₁ H₁',
  H₁ ==> H₁' →
  (H₁ \* H₂) ==> (H₁' \* H₂).
Proof. introv W (h₁&h₂&?). ∃* h₁ h₂. Qed.
```],
  "hstar_hempty_r": linked(23)[```coq
Lemma hstar_hempty_r : ∀ H,
  H \* \[] = H.
Proof.
  applys neutral_r_of_comm_neutral_l. applys* hstar_comm. applys* hstar_hempty_l.
Qed.

Lemma himpl_frame_r : ∀ H₁ H₂ H₂',
  H₂ ==> H₂' →
  (H₁ \* H₂) ==> (H₁ \* H₂').
Proof.
  introv M. do 2 rewrite (@hstar_comm H₁). applys* himpl_frame_l.
Qed.
```],
  // hpure의 성질
  "hstar_hpure_l": linked(24)[```coq
Lemma hstar_hpure_l : ∀ P H h,
  (\[P] \* H) h = (P ∧ H h).
Proof.
  intros. apply prop_ext. unfold hpure.
  rewrite hstar_hexists. rewrite* hstar_hempty_l.
  iff (p&M) (p&M). { split*. } { ∃* p. }
Qed.

Lemma himpl_hstar_hpure_r : ∀ P H H',
  P →
  (H ==> H') →
  H ==> (\[P] \* H').
Proof. introv HP W. intros h K. rewrite* hstar_hpure_l. Qed.

Lemma himpl_hstar_hpure_l : ∀ P H H',
  (P → H ==> H') →
  (\[P] \* H) ==> H'.
Proof. introv W Hh. rewrite hstar_hpure_l in Hh. applys* W. Qed.
```],
  // hexists의 성질
  "himpl_hexists_l": linked(25)[```coq
Lemma himpl_hexists_l : ∀ A H (J:A→hprop),
  (∀ x, J x ==> H) →
  (hexists J) ==> H.
Proof. introv W. intros h (x&Hh). applys* W. Qed.

Lemma himpl_hexists_r : ∀ A (x:A) H J,
  (H ==> J x) →
  H ==> (hexists J).
Proof. introv W. intros h. ∃ x. apply* W. Qed.

Lemma himpl_hexists : ∀ A (J₁ J₂:A→hprop),
  J₁ ===> J₂ →
  hexists J₁ ==> hexists J₂.
Proof.
  introv W. applys himpl_hexists_l. intros x. applys himpl_hexists_r W.
Qed.
```],
  // hforall의 성질
  "himpl_hforall_r": linked(26)[```coq
Lemma himpl_hforall_r : ∀ A (J:A→hprop) H,
  (∀ x, H ==> J x) →
  H ==> (hforall J).
Proof. introv M. intros h Hh x. apply* M. Qed.

Lemma himpl_hforall_l : ∀ A x (J:A→hprop) H,
  (J x ==> H) →
  (hforall J) ==> H.
Proof. introv M. intros h Hh. apply* M. Qed.

Lemma himpl_hforall : ∀ A (J₁ J₂:A→hprop),
  J₁ ===> J₂ →
  hforall J₁ ==> hforall J₂.
Proof.
  introv W. applys himpl_hforall_r. intros x. applys himpl_hforall_l W.
Qed.
```],
  // hsingle의 성질
  "hstar_hsingle_same_loc": linked(27)[```coq
Lemma hstar_hsingle_same_loc : ∀ p v₁ v₂,
  (p ~~> v₁) \* (p ~~> v₂) ==> \[False].
Proof.
  intros. unfold hsingle. intros h (h₁&h₂&E₁&E₂&D&E). false.
  subst. applys* Fmap.disjoint_single_single_same_inv.
Qed.
```],
  // 함축을 단순화하는 기본 택틱
  "함축을 단순화하는 기본 택틱 1": linked(28)[```coq
#[global] Hint Rewrite hstar_assoc hstar_hempty_l hstar_hempty_r : hstar.

Tactic Notation "xsimpl" :=
  try solve [ apply qimpl_refl ];
  try match goal with ⊢ _ ===> _ ⇒ intros ? end;
  autorewrite with hstar; repeat match goal with
  | ⊢ ?H \* _ ==> ?H \* _ ⇒ apply himpl_frame_r
  | ⊢ _ \* ?H ==> _ \* ?H ⇒ apply himpl_frame_l
  | ⊢ _ \* ?H ==> ?H \* _ ⇒ rewrite hstar_comm; apply himpl_frame_r
  | ⊢ ?H \* _ ==> _ \* ?H ⇒ rewrite hstar_comm; apply himpl_frame_l
  | ⊢ ?H ==> ?H ⇒ apply himpl_refl
  | ⊢ ?H ==> ?H' ⇒ is_evar H'; apply himpl_refl end.

Tactic Notation "xsimpl" "*" := xsimpl; auto_star.
```],
  "xchange_lemma": linked(29)[```coq
Lemma xchange_lemma : ∀ H₁ H₁',
  H₁ ==> H₁' → ∀ H H' H₂,
  H ==> H₁ \* H₂ →
  H₁' \* H₂ ==> H' →
  H ==> H'.
Proof.
  introv M₁ M₂ M₃. applys himpl_trans M₂. applys himpl_trans.
  { applys himpl_frame_l. applys M₁. } { applys M₃. }
Qed.

Tactic Notation "xchange" constr(M) :=
  forwards_nounfold_then M ltac:(fun K ⇒
    eapply xchange_lemma; [ eapply K | xsimpl | ]).
```],
  // 분리 논리
  // 분리 논리 삼중쌍의 정의
  "triple": linked(30)[```coq
Definition triple (t:trm) (H:hprop) (Q:val→hprop) : Prop :=
  ∀ s, H s → eval s t Q.
```],
  // 옴니 큰 걸음 의미론의 핵심 성질
  "eval_conseq": linked(31)[```coq
Lemma eval_conseq : ∀ s t Q₁ Q₂,
  eval s t Q₁ →
  Q₁ ===> Q₂ →
  eval s t Q₂.
Proof using.
  introv M W.
  asserts W': (∀ v h, Q₁ v h → Q₂ v h). { auto. } clear W.
  induction M; try solve [ constructors* ].
Qed.

Lemma eval_frame : ∀ h₁ h₂ t Q,
  eval h₁ t Q →
  Fmap.disjoint h₁ h₂ →
  eval (Fmap.union h₁ h₂) t (Q \*+ (= h₂)).
Proof using.
  introv M HD. gen h₂. induction M; intros;
    try solve [ hint hstar_intro; constructors* ].
  { rename M into M₁, H into M₂, IHM into IH₁, H₀ into IH₂.
    specializes IH₁ HD. applys eval_let IH₁. introv HK.
    lets (h₁'&h₂'&K₁'&K₂'&KD&KU): HK. subst. applys* IH₂. }
  { rename H into M. applys eval_ref. intros p Hp.
    rewrite Fmap.indom_union_eq in Hp. rew_logic in Hp.
    destruct Hp as [Hp₁ Hp₂].
    rewrite* Fmap.update_union_not_r. applys hstar_intro.
    { applys* M. } { auto. } { applys* Fmap.disjoint_update_not_r. } }
  { applys eval_get. { rewrite* Fmap.indom_union_eq. }
    { rewrite* Fmap.read_union_l. applys* hstar_intro. } }
  { applys eval_set. { rewrite* Fmap.indom_union_eq. }
    { rewrite* Fmap.update_union_l. applys hstar_intro.
      { auto. } { auto. } { applys* Fmap.disjoint_update_l. } } }
  { applys eval_free. { rewrite* Fmap.indom_union_eq. }
    { rewrite* Fmap.remove_disjoint_union_l. applys hstar_intro.
      { auto. } { auto. } { applys* Fmap.disjoint_remove_l. } } }
Qed.
```],
  // 구조 규칙
  "triple_conseq": linked(32)[```coq
Lemma triple_conseq : ∀ t H' Q' H Q,
  triple t H' Q' →
  H ==> H' →
  Q' ===> Q →
  triple t H Q.
Proof using. unfolds triple. introv M MH MQ HF. applys* eval_conseq. Qed.

Lemma triple_frame : ∀ t H Q H',
  triple t H Q →
  triple t (H \* H') (Q \*+ H').
Proof.
  introv M. intros h HF. lets (h₁&h₂&M₁&M₂&MD&MU): (rm HF).
  subst. specializes M M₁. applys eval_conseq.
  { applys eval_frame M MD. } { xsimpl. intros h' →. applys M₂. }
Qed.

Lemma triple_hexists : ∀ t (A:Type) (J:A→hprop) Q,
  (∀ (x:A), triple t (J x) Q) →
  triple t (hexists J) Q.
Proof using. introv M. intros h (x&Hh). applys M Hh. Qed.

Lemma triple_hpure : ∀ t (P:Prop) H Q,
  (P → triple t H Q) →
  triple t (\[P] \* H) Q.
Proof using.
  introv M. intros h (h₁&h₂&M₁&M₂&D&U). destruct M₁ as (M₁&HP).
  inverts HP. subst. rewrite Fmap.union_empty_l. applys¬M.
Qed.
```],
  // 항에 대한 추론 규칙
  "triple_val": linked(33)[```coq
Lemma triple_val : ∀ v H Q,
  H ==> Q v →
  triple (trm_val v) H Q.
Proof using. introv M Hs. applys* eval_val. Qed.

Lemma triple_fix : ∀ f x t₁ H Q,
  H ==> Q (val_fix f x t₁) →
  triple (trm_fix f x t₁) H Q.
Proof using. introv M Hs. applys* eval_fix. Qed.

Lemma triple_if : ∀ (b:bool) t₁ t₂ H Q,
  triple (if b then t₁ else t₂) H Q →
  triple (trm_if b t₁ t₂) H Q.
Proof using. introv M Hs. applys* eval_if. Qed.

Lemma triple_app_fix : ∀ v₁ v₂ f x t₁ H Q,
  v₁ = val_fix f x t₁ →
  triple (subst x v₂ (subst f v₁ t₁)) H Q →
  triple (trm_app v₁ v₂) H Q.
Proof using. introv E M Hs. applys* eval_app_fix. Qed.

Lemma triple_let : ∀ x t₁ t₂ Q₁ H Q,
  triple t₁ H Q₁ →
  (∀ v₁, triple (subst x v₁ t₂) (Q₁ v₁) Q) →
  triple (trm_let x t₁ t₂) H Q.
Proof using. introv M₁ M₂ Hs. applys* eval_let. Qed.
```],
  // 기본 연산의 명세
  "triple_add": linked(34)[```coq
Lemma triple_add : ∀ n₁ n₂,
  triple (val_add n₁ n₂)
    \[]
    (fun r ⇒ \[r = val_int (n₁ + n₂)]).
Proof using.
  introv Hs. applys* eval_add. inverts Hs. ∃*. hnfs*.
Qed.

Lemma triple_div : ∀ n₁ n₂,
  n₂ ≠ 0 →
  triple (val_div n₁ n₂)
    \[]
    (fun r ⇒ \[r = val_int (Z.quot n₁ n₂)]).
Proof using.
  introv Hn₂ Hs. applys* eval_div. inverts Hs. ∃*. hnfs*.
Qed.

Lemma triple_rand : ∀ n,
  n > 0 →
  triple (val_rand n)
    \[]
    (fun r ⇒ \[∃ n₁, r = val_int n₁ ∧ 0 ≤ n₁ < n]).
Proof using.
  introv Hn₂ Hs. applys* eval_rand. inverts Hs.
  intros n₁ Hn₁. hnfs. ∃*. hnfs*.
Qed.

Lemma triple_ref : ∀ v,
  triple (val_ref v)
    \[]
    (fun r ⇒ \∃ p, \[r = val_loc p] \* p ~~> v).
Proof using.
  intros. intros s₁ K. applys eval_ref. intros p D.
  inverts K. rewrite Fmap.update_empty. ∃ p.
  rewrite hstar_hpure_l. split*. hnfs*.
Qed.

Lemma triple_get : ∀ v p,
  triple (val_get p)
    (p ~~> v)
    (fun r ⇒ \[r = v] \* (p ~~> v)).
Proof using.
  intros. intros s K. inverts K. applys eval_get.
  { applys* Fmap.indom_single. }
  { rewrite hstar_hpure_l. split*. rewrite* Fmap.read_single. hnfs*. }
Qed.

Lemma triple_set : ∀ w p v,
  triple (val_set (val_loc p) v)
    (p ~~> w)
    (fun r ⇒ (p ~~> v)).
Proof using.
  intros. intros s₁ K. inverts K. applys eval_set.
  { applys* Fmap.indom_single. }
  { rewrite Fmap.update_single. hnfs*. }
Qed.

Lemma triple_free : ∀ p v,
  triple (val_free (val_loc p))
    (p ~~> v)
    (fun r ⇒ \[]).
Proof using.
  intros. intros s₁ K. inverts K. applys eval_free.
  { applys* Fmap.indom_single. }
  { rewrite* Fmap.remove_single. hnfs*. }
Qed.
```],
  // 보너스: 증명 예제
  "incr": linked(35)[```coq
Open Scope string_scope.

Definition incr : val :=
  val_fix "f" "p" (
    trm_let "n" (trm_app val_get (trm_var "p")) (
    trm_let "m" (trm_app (trm_app val_add
                             (trm_var "n")) (val_int 1)) (
    trm_app (trm_app val_set (trm_var "p")) (trm_var "m")))).
```],
  "triple_incr": linked(36)[```coq
Lemma triple_incr : ∀ (p:loc) (n:int),
  triple (trm_app incr p)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n+1)).
```],
  "보너스: 증명 예제 1": linked(37)[```coq
Proof using.
  intros. applys triple_app_fix. { reflexivity. } simpl.
  applys triple_let. { apply triple_get. }
  intros n'. simpl. apply triple_hpure. intros →.
  applys triple_let. { applys triple_conseq.
    { applys triple_frame. applys triple_add. }
    { xsimpl. }
    { xsimpl. } }
  intros m'. simpl. apply triple_hpure. intros →.
  { apply triple_set. }
Qed.

(* 2026-08-24 10:09 *)
```],
  // Lean 판에 처음에 없던 장으로 가는 링크 (Lean 판은 그 장이 들어오기 전까지 글자만 씁니다)
  "링크 slf-Triples": body => link(<slf-Triples>, body),
  "링크 slf-Rules": body => link(<slf-Rules>, body),
)

#libsepminimal(..side(ids, parts))

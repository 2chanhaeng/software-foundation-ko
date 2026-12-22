import VersoManual
import SFVerso
import SLF.LibSepMinimal.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "LibSepMinimal: 부록 - 최소한의 건전성 증명" =>
%%%
tag := "LibSepMinimal"
file := "LibSepMinimal"
number := false
%%%

이 파일은 옴니 큰 걸음 의미론(omni-big-step semantics)에 대한 분리 논리 추론 규칙의 건전성을, 다른 파일에 의존하지 않는 최소한의 형태로 형식화한 것입니다. 작은 걸음 의미론에 기반한 전개를 보려면 {ref "Triples"}[Triples] 장에서 설명하는 두 가지 접근법을 참고하세요.

# 소스 언어
%%%
tag := "LibSepMinimal-lab629"
file := "Source-Language"
number := false
%%%

## 구문
%%%
tag := "LibSepMinimal-lab630"
number := false
%%%

```coq (links := 1)
Set Implicit Arguments.
From SLF Require Export LibString LibCore.
From SLF Require Export LibSepTLCbuffer LibSepFmap.
Module Fmap := LibSepFmap.
```

변수는 문자열로 정의하며, `var_eq`는 불리언 비교를 나타냅니다.

```coq (links := 2)
Definition var : Type := string.

Definition var_eq := String.string_dec.
```

위치는 자연수로 정의합니다.

```coq (links := 3)
Definition loc : Type := nat.
```

기본 연산에는 메모리 연산과 함께, 전체 산술 연산과 부분 산술 연산의 예시로 덧셈과 나눗셈이 들어 있습니다.

```coq (links := 4)
Inductive prim : Type :=
  | val_ref : prim
  | val_get : prim
  | val_set : prim
  | val_free : prim
  | val_add : prim
  | val_div : prim
  | val_rand : prim.
```

닫힌 값(자유 변수를 포함하지 않는다고 가정합니다)의 문법에는 기본 타입의 값, 기본 연산, 클로저가 들어 있습니다.

```coq (links := 5)
Inductive val : Type :=
  | val_unit : val
  | val_bool : bool → val
  | val_int : int → val
  | val_loc : loc → val
  | val_prim : prim → val
  | val_fix : var → var → trm → val
```

항의 문법에는 닫힌 값, 변수, 함수, 적용, let 바인딩, 조건문이 들어 있습니다.

```coq (links := 6)
with trm : Type :=
  | trm_val : val → trm
  | trm_var : var → trm
  | trm_fix : var → var → trm → trm
  | trm_app : trm → trm → trm
  | trm_let : var → trm → trm → trm
  | trm_if : trm → trm → trm → trm.
```

평가 규칙을 간결하게 진술하기 위해 강제 변환을 사용합니다.

```coq (links := 7)
Coercion val_bool : bool >-> val.
Coercion val_int : Z >-> val.
Coercion val_loc : loc >-> val.
Coercion val_prim : prim >-> val.
Coercion trm_val : val >-> trm.
Coercion trm_var : var >-> trm.
Coercion trm_app : trm >-> Funclass.
```

값의 타입은 원소가 있는(inhabited) 타입입니다(유한 맵 연산에 유용합니다).

```coq (links := 8)
Global Instance Inhab_val : Inhab val.
Proof. apply (Inhab_of_val val_unit). Qed.
```

힙, 다른 말로 힙은 위치에서 값으로 가는 유한 맵으로 이루어집니다. 유한 맵은 `LibSepFmap.v` 파일에서 형식화합니다. (타입클래스로 인한 복잡함을 피하려고 일부러 TLC의 유한 맵 라이브러리를 쓰지 않습니다.)

```coq (links := 9)
Definition heap : Type := fmap loc val.
```

암묵적 타입(implicit types) 선언으로 메타변수를 타입과 연관 짓습니다.

```coq (links := 10)
Implicit Types f : var.
Implicit Types b : bool.
Implicit Types p : loc.
Implicit Types n : int.
Implicit Types v w r : val.
Implicit Types t : trm.
Implicit Types s h : heap.
```

## 의미론
%%%
tag := "LibSepMinimal-lab631"
number := false
%%%

표준적인 포획 회피 치환은 `subst` `y` `w` `t`로 적습니다.

```coq (links := 11)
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
```

## 옴니 큰 걸음 의미론의 정의
%%%
tag := "LibSepMinimal-lab632"
number := false
%%%

```coq (links := 12)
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
```

## 힙 동등성과 힙 서로소성을 위한 자동화
%%%
tag := "LibSepMinimal-lab633"
number := false
%%%

힙 사이의 동등성을 단언하는 목표, 즉 `h₁` `=` `h₂` 꼴의 목표에 대해서는 몇 가지 정리 작업을 수행하도록 자동화를 설정합니다. 치환, 빈 힙 제거, 결합 법칙에 따른 정규화가 그것입니다.

```coq (links := 13)
#[global] Hint Rewrite union_assoc union_empty_l union_empty_r : fmap.
#[global] Hint Extern 1 (_ = _ :> heap) ⇒ subst; autorewrite with fmap.
```

힙 사이의 서로소성을 단언하는 목표, 즉 `Fmap.disjoint` `h₁` `h₂` 꼴의 목표에 대해서는 단순화를 수행하도록 자동화를 설정합니다. 치환, 힙의 합집합에 대한 서로소 술어의 분배 법칙 활용, 빈 힙과의 서로소성 활용이 그것입니다. 여기서 쓰는 택틱 `jauto_set`은 TLC 라이브러리에서 온 것으로, 본질적으로 논리곱과 존재 양화를 분해합니다.

```coq (links := 14)
#[global] Hint Resolve Fmap.disjoint_empty_l Fmap.disjoint_empty_r.
#[global] Hint Rewrite disjoint_union_eq_l disjoint_union_eq_r : disjoint.
#[global] Hint Extern 1 (Fmap.disjoint _ _) ⇒
  subst; autorewrite with rew_disjoint in *; jauto_set.
```

# 힙 술어와 함축
%%%
tag := "LibSepMinimal-lab634"
file := "Heap-Predicates-and-Entailment"
number := false
%%%

## 외연성 공리
%%%
tag := "LibSepMinimal-lab635"
number := false
%%%

외연성 공리는 `hprop` 타입의 힙 술어 사이의 동등성, 그리고 `val→hprop` 타입의 사후 조건 사이의 동등성을 단언하는 데 꼭 필요합니다.

```coq (links := 15)
Axiom functional_extensionality : ∀ A B (f g:A→B),
  (∀ x, f x = g x) →
  f = g.

Axiom propositional_extensionality : ∀ (P Q:Prop),
  (P ↔ Q) →
  P = Q.
```

## 핵심 힙 술어
%%%
tag := "LibSepMinimal-lab636"
number := false
%%%

힙 술어의 타입은 `hprop`이라고 부릅니다.

```coq (links := 16)
Definition hprop := heap → Prop.
```

메타변수를 몇 개 더 바인딩합니다.

```coq (links := 17)
Implicit Types P : Prop.
Implicit Types H : hprop.
```

핵심 힙 술어와 그에 연관된 표기법은 다음과 같습니다.

* `\[]`는 빈 힙 술어를 나타냅니다

* `\[P]`는 순수 사실을 나타냅니다

* `p` `~~>` `v`는 원소가 하나인 힙(singleton heap)을 나타냅니다

* `H₁` `\*` `H₂`는 분리 논리곱을 나타냅니다

* `Q₁` `\*+` `H₂`는 사후 조건을 확장하는 분리 논리곱을 나타냅니다

* `\∃` `x,` `H`는 존재 양화를 나타냅니다

* `\∀` `x,` `H`는 전칭 양화를 나타냅니다.

```coq (links := 18)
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
```

## 함축
%%%
tag := "LibSepMinimal-lab637"
number := false
%%%

```coq
Declare Scope hprop_scope.
Open Scope hprop_scope.
```

힙 술어에 대한 함축이며, `H₁` `==>` `H₂`로 적습니다.

```coq (links := 19)
Definition himpl (H₁ H₂:hprop) : Prop :=
  ∀ h, H₁ h → H₂ h.

Notation "H₁ ==> H₂" := (himpl H₁ H₂) (at level 55) : hprop_scope.
```

사후 조건 사이의 함축이며, `Q₁` `===>` `Q₂`로 적습니다

```coq (links := 20)
Definition qimpl A (Q₁ Q₂:A→hprop) : Prop :=
  ∀ (v:A), Q₁ v ==> Q₂ v.

Notation "Q₁ ===> Q₂" := (qimpl Q₁ Q₂) (at level 55) : hprop_scope.
```

함축은 힙 술어 위의 순서를 정의합니다

```coq (links := 21)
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
```

## `hstar`의 성질
%%%
tag := "LibSepMinimal-lab638"
number := false
%%%

```coq (links := 22)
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
```

택틱에 유용한, 대칭적인 추가 결과

```coq (links := 23)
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
```

## `hpure`의 성질
%%%
tag := "LibSepMinimal-lab639"
number := false
%%%

```coq (links := 24)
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
```

## `hexists`의 성질
%%%
tag := "LibSepMinimal-lab640"
number := false
%%%

```coq (links := 25)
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
```

## `hforall`의 성질
%%%
tag := "LibSepMinimal-lab641"
number := false
%%%

```coq (links := 26)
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
```

## `hsingle`의 성질
%%%
tag := "LibSepMinimal-lab642"
number := false
%%%

```coq (links := 27)
Lemma hstar_hsingle_same_loc : ∀ p v₁ v₂,
  (p ~~> v₁) \* (p ~~> v₂) ==> \[False].
Proof.
  intros. unfold hsingle. intros h (h₁&h₂&E₁&E₂&D&E). false.
  subst. applys* Fmap.disjoint_single_single_same_inv.
Qed.
```

## 함축을 단순화하는 기본 택틱
%%%
tag := "LibSepMinimal-lab643"
number := false
%%%

`xsimpl`은 함축 관계에 대해 즉각적인 단순화를 수행합니다.

```coq (links := 28)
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
```

`xchange`는 함축 안에서 재작성하는 것을 돕습니다.

```coq (links := 29)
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
```

# 분리 논리
%%%
tag := "LibSepMinimal-lab644"
file := "Separation-Logic"
number := false
%%%

## 분리 논리 삼중쌍의 정의
%%%
tag := "LibSepMinimal-lab645"
number := false
%%%

```coq (links := 30)
Definition triple (t:trm) (H:hprop) (Q:val→hprop) : Prop :=
  ∀ s, H s → eval s t Q.
```

## 옴니 큰 걸음 의미론의 핵심 성질
%%%
tag := "LibSepMinimal-lab646"
number := false
%%%

```coq (links := 31)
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
```

## 구조 규칙
%%%
tag := "LibSepMinimal-lab647"
number := false
%%%

```coq (links := 32)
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
```

## 항에 대한 추론 규칙
%%%
tag := "LibSepMinimal-lab648"
number := false
%%%

```coq (links := 33)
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
```

## 기본 연산의 명세
%%%
tag := "LibSepMinimal-lab649"
number := false
%%%

```coq (links := 34)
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
```

# 보너스: 증명 예제
%%%
tag := "LibSepMinimal-lab650"
file := "Bonus-Example-Proof"
number := false
%%%

이 증명에 대한 설명은 {ref "Rules"}[Rules] 장을 참고하세요.

```ocaml
let incr p =
   let n = !p in
   let m = n+1 in
   p := m
```

저수준 구문으로 작성한 함수 `incr`의 정의입니다.

```coq (links := 35)
Open Scope string_scope.

Definition incr : val :=
  val_fix "f" "p" (
    trm_let "n" (trm_app val_get (trm_var "p")) (
    trm_let "m" (trm_app (trm_app val_add
                             (trm_var "n")) (val_int 1)) (
    trm_app (trm_app val_set (trm_var "p")) (trm_var "m")))).
```

함수 `incr`의 명세입니다.

```coq (links := 36)
Lemma triple_incr : ∀ (p:loc) (n:int),
  triple (trm_app incr p)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n+1)).
```

추론 규칙을 직접 적용해 `incr`을 검증합니다.

```coq (links := 37)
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
```

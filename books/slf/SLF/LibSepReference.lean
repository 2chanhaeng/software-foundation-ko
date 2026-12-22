import VersoManual
import SFVerso
import SLF.LibSepReference.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "LibSepReference: 부록 - 전체 구성" =>
%%%
tag := "LibSepReference"
file := "LibSepReference"
number := false
%%%

이 파일은 최약 사전 조건 스타일의 특성식 생성기({ref "WPgen"}[WPgen] 장에서 `wpgen`이라는 이름으로 소개한 함수)를 처음부터 끝까지 구성합니다. 대상은 프로그램이 A-정규형으로 되어 있다고 가정하는 핵심 프로그래밍 언어이며, 필드가 최대 3개인 레코드도 지원합니다.

```coq (links := 1)
Set Implicit Arguments.
From SLF Require Export LibCore.
From SLF Require Export LibSepTLCbuffer LibSepVar LibSepFmap.
From SLF Require LibSepSimpl.
Module Fmap := LibSepFmap. (* Fmap 모듈의 짧은 이름. *)
```

# 임포트
%%%
tag := "LibSepReference-lab475"
file := "Imports"
number := false
%%%

## 외연성 공리
%%%
tag := "LibSepReference-lab476"
number := false
%%%

이 표준 외연성 공리들은 TLC 라이브러리에 딸린 `LibAxiom.v` 파일에서도 찾을 수 있습니다.

```coq (links := 2)
Axiom functional_extensionality : ∀ A B (f g:A→B),
  (∀ x, f x = g x) →
  f = g.

Axiom propositional_extensionality : ∀ (P Q:Prop),
  (P ↔ Q) →
  P = Q.
```

## 변수
%%%
tag := "LibSepReference-lab477"
number := false
%%%

이 파일의 머리말에서 정의를 임포트하는 `LibSepVar.v` 파일은 타입 `var`를 `string`의 별칭으로 정의합니다. 또한 두 변수를 비교하는 불리언 함수 `var_eq` `x` `y`와, 목표에 나타나는 `if` `var_eq` `x` `y` `then` `..` `else` `..` 꼴의 식에 대해 경우 분석을 수행하는 택틱 `case_var`도 제공합니다.

## 유한 맵
%%%
tag := "LibSepReference-lab478"
number := false
%%%

머리말에서 `Fmap`이라는 짧은 이름으로 바인딩한 `LibSepFmap.v` 파일은 유한 맵의 형식화를 제공합니다. 이 맵들은 의미론에서 힙을 표현하는 데 쓰입니다. 이 라이브러리는 서로소임을 보이는 증명을 자동화하는 `fmap_disjoint` 택틱과, 결합법칙과 교환법칙을 무시하고 힙 사이의 등식을 증명하는 `fmap_eq` 택틱을 제공합니다. 이 두 택틱이 없다면 유한 맵이 관련된 증명은 훨씬 더 지루하고 깨지기 쉬울 것입니다.

# 소스 언어
%%%
tag := "LibSepReference-lab479"
file := "Source-Language"
number := false
%%%

## 구문
%%%
tag := "LibSepReference-lab480"
number := false
%%%

기본 연산의 문법에는 여러 연산이 들어 있습니다.

```coq (links := 3)
Inductive prim : Type :=
  | val_ref : prim
  | val_get : prim
  | val_set : prim
  | val_free : prim
  | val_neg : prim
  | val_opp : prim
  | val_eq : prim
  | val_add : prim
  | val_neq : prim
  | val_sub : prim
  | val_mul : prim
  | val_div : prim
  | val_mod : prim
  | val_rand : prim
  | val_le : prim
  | val_lt : prim
  | val_ge : prim
  | val_gt : prim
  | val_ptr_add : prim.
```

위치는 자연수로 정의합니다.

```coq (links := 4)
Definition loc : Type := nat.
```

널 위치는 주소 0에 해당합니다.

```coq (links := 5)
Definition null : loc := 0%nat.
```

닫힌 값의 문법에는 `int`와 `bool` 같은 기본 값뿐 아니라 위치와 클로저도 들어 있습니다. 또한 두 가지 특수한 값, 즉 배열의 형식화에 쓰이는 `val_uninit`와 오류 전파를 다루는 의미론을 진술하는 데 쓰이는 `val_error`도 들어 있습니다.

```coq (links := 6)
Inductive val : Type :=
  | val_unit : val
  | val_bool : bool → val
  | val_int : int → val
  | val_loc : loc → val
  | val_prim : prim → val
  | val_fun : var → trm → val
  | val_fix : var → var → trm → val
  | val_uninit : val
  | val_error : val
```

항의 문법에는 값, 변수, 함수, 적용, 순차, let 바인딩, 조건문이 들어 있습니다. 순차는 let 바인딩으로 대신할 수 있어 중복이지만, 실제로는 쓸모없는 이름을 바인딩하지 않아도 되게 해 주어 유용하며, let 바인딩에 대한 결과를 증명하기 전에 몸풀기 역할을 하는 경우가 많습니다.

```coq (links := 7)
with trm : Type :=
  | trm_val : val → trm
  | trm_var : var → trm
  | trm_fun : var → trm → trm
  | trm_fix : var → var → trm → trm
  | trm_app : trm → trm → trm
  | trm_seq : trm → trm → trm
  | trm_let : var → trm → trm → trm
  | trm_if : trm → trm → trm → trm.
```

상태, 다른 말로 `heap`은 위치에서 값으로 가는 유한 맵으로 이루어집니다. 레코드와 배열은 연속된 셀들의 집합으로 표현되며, 그 앞에 블록의 길이를 나타내는 헤더 필드가 옵니다.

```coq (links := 8)
Definition heap : Type := fmap loc val.
```

## Rocq 조정
%%%
tag := "LibSepReference-lab481"
number := false
%%%

`h₁` `\u` `h₂`는 두 힙의 합집합을 나타내는 표기법입니다.

```coq (links := 9)
Notation "h₁ \u h₂" := (Fmap.union h₁ h₂)
  (at level 37, right associativity).
```

메타 변수에 연관된 암묵적 타입.

```coq (links := 10)
Implicit Types f : var.
Implicit Types b : bool.
Implicit Types p : loc.
Implicit Types n : int.
Implicit Types v w r vf vx : val.
Implicit Types t : trm.
Implicit Types h s : heap.
```

값과 항의 타입은 원소가 있는(inhabited) 타입입니다.

```coq (links := 11)
Global Instance Inhab_val : Inhab val.
Proof using. apply (Inhab_of_val val_unit). Qed.

Global Instance Inhab_trm : Inhab trm.
Proof using. apply (Inhab_of_val (trm_val val_unit)). Qed.
```

평가 규칙의 진술을 간결하게 하기 위한 강제 변환.

```coq (links := 12)
Coercion val_bool : bool >-> val.
Coercion val_int : Z >-> val.
Coercion val_loc : loc >-> val.
Coercion val_prim : prim >-> val.

Coercion trm_val : val >-> trm.
Coercion trm_var : var >-> trm.
Coercion trm_app : trm >-> Funclass.
```

## 값과 치환
%%%
tag := "LibSepReference-lab482"
number := false
%%%

술어 `trm_is_val` `t`는 `t`가 값임을 단언합니다.

```coq (links := 13)
Definition trm_is_val (t:trm) : Prop :=
  match t with trm_val v ⇒ True | _ ⇒ False end.
```

표준적인 포획 회피 치환으로, `subst` `x` `v` `t`로 적습니다.

```coq (links := 14)
Fixpoint subst (y:var) (v':val) (t:trm) : trm :=
  let aux t := subst y v' t in
  let if_y_eq x t₁ t₂ := if var_eq x y then t₁ else t₂ in
  match t with
  | trm_val v ⇒ trm_val v
  | trm_var x ⇒ if_y_eq x (trm_val v') t
  | trm_fun x t₁ ⇒ trm_fun x (if_y_eq x t₁ (aux t₁))
  | trm_fix f x t₁ ⇒ trm_fix f x (if_y_eq f t₁ (if_y_eq x t₁ (aux t₁)))
  | trm_app t₁ t₂ ⇒ trm_app (aux t₁) (aux t₂)
  | trm_seq t₁ t₂ ⇒ trm_seq  (aux t₁) (aux t₂)
  | trm_let x t₁ t₂ ⇒ trm_let x (aux t₁) (if_y_eq x t₂ (aux t₂))
  | trm_if t₀ t₁ t₂ ⇒ trm_if (aux t₀) (aux t₁) (aux t₂)
  end.
```

## 작은 걸음 의미론
%%%
tag := "LibSepReference-lab483"
number := false
%%%

판단 `step` `s` `t` `s'` `t'`는 구성 `(s,t)`가 프로그램 구성 `(s',t')`로 한 번의 축약 단계를 진행할 수 있음을 단언합니다.

```coq (links := 15)
Inductive step : heap → trm → heap → trm → Prop :=

  (* 문맥 규칙 *)
  | step_seq_ctx : ∀ s₁ s₂ t₁ t₁' t₂,
      step s₁ t₁ s₂ t₁' →
      step s₁ (trm_seq t₁ t₂) s₂ (trm_seq t₁' t₂)
  | step_let_ctx : ∀ s₁ s₂ x t₁ t₁' t₂,
      step s₁ t₁ s₂ t₁' →
      step s₁ (trm_let x t₁ t₂) s₂ (trm_let x t₁' t₂)
  | step_app_arg1 : ∀ s₁ s₂ t₁ t₁' t₂,
      step s₁ t₁ s₂ t₁' →
      step s₁ (trm_app t₁ t₂) s₂ (trm_app t₁' t₂)
  | step_app_arg2 : ∀ s₁ s₂ v₁ t₂ t₂',
      step s₁ t₂ s₂ t₂' →
      step s₁ (trm_app v₁ t₂) s₂ (trm_app v₁ t₂')

  (* 축약 *)
  | step_fun : ∀ s x t₁,
      step s (trm_fun x t₁) s (val_fun x t₁)
  | step_fix : ∀ s f x t₁,
      step s (trm_fix f x t₁) s (val_fix f x t₁)
  | step_app_fun : ∀ s v₁ v₂ x t₁,
      v₁ = val_fun x t₁ →
      step s (trm_app v₁ v₂) s (subst x v₂ t₁)
  | step_app_fix : ∀ s v₁ v₂ f x t₁,
      v₁ = val_fix f x t₁ →
      step s (trm_app v₁ v₂) s (subst x v₂ (subst f v₁ t₁))
  | step_if : ∀ s b t₁ t₂,
      step s (trm_if (val_bool b) t₁ t₂) s (if b then t₁ else t₂)
  | step_seq : ∀ s t₂ v₁,
      step s (trm_seq v₁ t₂) s t₂
  | step_let : ∀ s x t₂ v₁,
      step s (trm_let x v₁ t₂) s (subst x v₁ t₂)

  (* 단항 연산 *)
  | step_neg : ∀ s b,
      step s (val_neg (val_bool b)) s (val_bool (neg b))
  | step_opp : ∀ s n,
      step s (val_opp (val_int n)) s (val_int (- n))
  | step_rand : ∀ s n n₁,
      0 ≤ n₁ < n →
      step s (val_rand (val_int n)) s (val_int n₁)

  (* 이항 연산 *)
  | step_eq : ∀ s v₁ v₂,
      step s (val_eq v₁ v₂) s (val_bool (isTrue (v₁ = v₂)))
  | step_neq : ∀ s v₁ v₂,
      step s (val_neq v₁ v₂) s (val_bool (isTrue (v₁ ≠ v₂)))
  | step_add : ∀ s n₁ n₂,
      step s (val_add (val_int n₁) (val_int n₂)) s (val_int (n₁ + n₂))
  | step_sub : ∀ s n₁ n₂,
      step s (val_sub (val_int n₁) (val_int n₂)) s (val_int (n₁ - n₂))
  | step_mul : ∀ s n₁ n₂,
      step s (val_mul (val_int n₁) (val_int n₂)) s (val_int (n₁ * n₂))
  | step_div : ∀ s n₁ n₂,
      n₂ ≠ 0 →
      step s (val_div (val_int n₁) (val_int n₂)) s (Z.quot n₁ n₂)
  | step_mod : ∀ s n₁ n₂,
      n₂ ≠ 0 →
      step s (val_mod (val_int n₁) (val_int n₂)) s (Z.rem n₁ n₂)
  | step_le : ∀ s n₁ n₂,
      step s (val_le (val_int n₁) (val_int n₂)) s (val_bool (isTrue (n₁ ≤ n₂)))
  | step_lt : ∀ s n₁ n₂,
      step s (val_lt (val_int n₁) (val_int n₂)) s (val_bool (isTrue (n₁ < n₂)))
  | step_ge : ∀ s n₁ n₂,
      step s (val_ge (val_int n₁) (val_int n₂)) s (val_bool (isTrue (n₁ ≥ n₂)))
  | step_gt : ∀ s n₁ n₂,
      step s (val_gt (val_int n₁) (val_int n₂)) s (val_bool (isTrue (n₁ > n₂)))
  | step_ptr_add : ∀ s p₁ p₂ n,
      (p₂:int) = p₁ + n →
      step s (val_ptr_add (val_loc p₁) (val_int n)) s (val_loc p₂)

  (* 힙 연산 *)
  | step_ref : ∀ s v p,
      ¬ Fmap.indom s p →
      step s (val_ref v) (Fmap.update s p v) (val_loc p)
  | step_get : ∀ s p,
      Fmap.indom s p →
      step s (val_get (val_loc p)) s (Fmap.read s p)
  | step_set : ∀ s p v,
      Fmap.indom s p →
      step s (val_set (val_loc p) v) (Fmap.update s p v) val_unit
  | step_free : ∀ s p,
      Fmap.indom s p →
      step s (val_free (val_loc p)) (Fmap.remove s p) val_unit.
```

판단 `steps` `s` `t` `s'` `t'`는 `step`의 반사 추이 폐포에 해당합니다. 구체적으로 말해, 이 판단은 구성 `(s,t)`가 0번, 1번, 또는 여러 번의 단계를 거쳐 `(s',t')`로 축약될 수 있음을 단언합니다.

```coq (links := 16)
Inductive steps : heap → trm → heap → trm → Prop :=
  | steps_refl : ∀ s t,
      steps s t s t
  | steps_step : ∀ s₁ s₂ s₃ t₁ t₂ t₃,
      step s₁ t₁ s₂ t₂ →
      steps s₂ t₂ s₃ t₃ →
      steps s₁ t₁ s₃ t₃.

Lemma steps_of_step : ∀ s₁ s₂ t₁ t₂,
  step s₁ t₁ s₂ t₂ →
  steps s₁ t₁ s₂ t₂.
Proof using. introv M. applys steps_step M. applys steps_refl. Qed.

Lemma steps_trans : ∀ s₁ s₂ s₃ t₁ t₂ t₃,
  steps s₁ t₁ s₂ t₂ →
  steps s₂ t₂ s₃ t₃ →
  steps s₁ t₁ s₃ t₃.
Proof using. introv M₁. induction M₁; introv M₂. { auto. } { constructors*. } Qed.
```

술어 `reducible` `s` `t`는 구성 `(s,t)`가 한 단계 진행할 수 있음을 단언합니다.

```coq (links := 17)
Definition reducible (s:heap) (t:trm) : Prop :=
  ∃ s' t', step s t s' t'.
```

술어 `notstuck` `s` `t`는 `t`가 값이거나 축약 가능함을 단언합니다.

```coq (links := 18)
Definition notstuck (s:heap) (t:trm) : Prop :=
  trm_is_val t ∨ reducible s t.
```

## 기본 연산의 옴니 큰 걸음 의미론
%%%
tag := "LibSepReference-lab484"
number := false
%%%

단항 연산의 평가 규칙은 술어 `evalunop` `op` `v₁` `P`로 표현됩니다. 이 술어는 `op` `v₁`이 `P`를 만족하는 값 `v₂`로 평가됨을 단언합니다.

```coq (links := 19)
Inductive evalunop : prim → val → (val→Prop) → Prop :=
  | evalunop_neg : ∀ b₁,
      evalunop val_neg (val_bool b₁) (= val_bool (neg b₁))
  | evalunop_opp : ∀ n₁,
      evalunop val_opp (val_int n₁) (= val_int (- n₁))
  | evalunop_rand : ∀ n,
      n > 0 →
      evalunop val_rand (val_int n) (fun r ⇒ ∃ n₁, r = val_int n₁ ∧ 0 ≤ n₁ < n).
```

이항 연산의 평가 규칙은 술어 `redupop` `op` `v₁` `v₂` `P`로 표현됩니다. 이 술어는 `op` `v₁` `v₂`가 `P`를 만족하는 값 `v₃`로 평가됨을 단언합니다.

```coq (links := 20)
Inductive evalbinop : val → val → val → (val→Prop) → Prop :=
  | evalbinop_eq : ∀ v₁ v₂,
      evalbinop val_eq v₁ v₂ (= val_bool (isTrue (v₁ = v₂)))
  | evalbinop_neq : ∀ v₁ v₂,
      evalbinop val_neq v₁ v₂ (= val_bool (isTrue (v₁ ≠ v₂)))
  | evalbinop_add : ∀ n₁ n₂,
      evalbinop val_add (val_int n₁) (val_int n₂) (= val_int (n₁ + n₂))
  | evalbinop_sub : ∀ n₁ n₂,
      evalbinop val_sub (val_int n₁) (val_int n₂) (= val_int (n₁ - n₂))
  | evalbinop_mul : ∀ n₁ n₂,
      evalbinop val_mul (val_int n₁) (val_int n₂) (= val_int (n₁ * n₂))
  | evalbinop_div : ∀ n₁ n₂,
      n₂ ≠ 0 →
      evalbinop val_div (val_int n₁) (val_int n₂) (= val_int (Z.quot n₁ n₂))
  | evalbinop_mod : ∀ n₁ n₂,
      n₂ ≠ 0 →
      evalbinop val_mod (val_int n₁) (val_int n₂) (= val_int (Z.rem n₁ n₂))
  | evalbinop_le : ∀ n₁ n₂,
      evalbinop val_le (val_int n₁) (val_int n₂) (= val_bool (isTrue (n₁ ≤ n₂)))
  | evalbinop_lt : ∀ n₁ n₂,
      evalbinop val_lt (val_int n₁) (val_int n₂) (= val_bool (isTrue (n₁ < n₂)))
  | evalbinop_ge : ∀ n₁ n₂,
      evalbinop val_ge (val_int n₁) (val_int n₂) (= val_bool (isTrue (n₁ ≥ n₂)))
  | evalbinop_gt : ∀ n₁ n₂,
      evalbinop val_gt (val_int n₁) (val_int n₂) (= val_bool (isTrue (n₁ > n₂)))
  | evalbinop_ptr_add : ∀ p₁ p₂ n,
      (p₂:int) = p₁ + n →
      evalbinop val_ptr_add (val_loc p₁) (val_int n) (= val_loc p₂).
```

## 옴니 큰 걸음 의미론
%%%
tag := "LibSepReference-lab485"
number := false
%%%

```coq (links := 21)
Section Eval.
```

술어 `purepost` `s` `P`는 술어 `P:val→Prop`를 상태 `s`에서 성립하는 `val→heap→Prop` 타입의 사후 조건으로 바꿉니다.

```coq (links := 22)
Definition purepost (s:heap) (P:val→Prop) : val→heap→Prop :=
  fun v s' ⇒ P v ∧ s' = s.

Definition purepostin (s:heap) (P:val→Prop) (Q:val→heap→Prop) : Prop :=
  (* purepost S P ===> Q 와 동치 *)
  ∀ v, P v → Q v s.
```

옴니 큰 걸음 평가 판단으로, `eval` `s` `t` `Q`로 적습니다.

```coq (links := 23)
Implicit Types Q : val→heap→Prop.

Inductive eval : heap → trm → (val→heap→Prop) → Prop :=
  | eval_val : ∀ s v Q,
      Q v s →
      eval s (trm_val v) Q
  | eval_fun : ∀ s x t₁ Q,
      Q (val_fun x t₁) s →
      eval s (trm_fun x t₁) Q
  | eval_fix : ∀ s f x t₁ Q,
      Q (val_fix f x t₁) s →
      eval s (trm_fix f x t₁) Q
  | eval_app_arg1 : ∀ s₁ t₁ t₂ Q₁ Q,
      ¬ trm_is_val t₁ →
      eval s₁ t₁ Q₁ →
      (∀ v₁ s₂, Q₁ v₁ s₂ → eval s₂ (trm_app v₁ t₂) Q) →
      eval s₁ (trm_app t₁ t₂) Q
  | eval_app_arg2 : ∀ s₁ v₁ t₂ Q₁ Q,
      ¬ trm_is_val t₂ →
      eval s₁ t₂ Q₁ →
      (∀ v₂ s₂, Q₁ v₂ s₂ → eval s₂ (trm_app v₁ v₂) Q) →
      eval s₁ (trm_app v₁ t₂) Q
  | eval_app_fun : ∀ s₁ v₁ v₂ x t₁ Q,
      v₁ = val_fun x t₁ →
      eval s₁ (subst x v₂ t₁) Q →
      eval s₁ (trm_app v₁ v₂) Q
  | eval_app_fix : ∀ s v₁ v₂ f x t₁ Q,
      v₁ = val_fix f x t₁ →
      eval s (subst x v₂ (subst f v₁ t₁)) Q →
      eval s (trm_app v₁ v₂) Q
  | eval_seq : ∀ Q₁ s t₁ t₂ Q,
      eval s t₁ Q₁ →
      (∀ v₁ s₂, Q₁ v₁ s₂ → eval s₂ t₂ Q) →
      eval s (trm_seq t₁ t₂) Q
  | eval_let : ∀ Q₁ s x t₁ t₂ Q,
      eval s t₁ Q₁ →
      (∀ v₁ s₂, Q₁ v₁ s₂ → eval s₂ (subst x v₁ t₂) Q) →
      eval s (trm_let x t₁ t₂) Q
  | eval_if : ∀ s (b:bool) t₁ t₂ Q,
      eval s (if b then t₁ else t₂) Q →
      eval s (trm_if (val_bool b) t₁ t₂) Q
  | eval_unop : ∀ op s v₁ P Q,
      evalunop op v₁ P →
      purepostin s P Q →
      eval s (op v₁) Q
  | eval_binop : ∀ op s v₁ v₂ P Q,
      evalbinop op v₁ v₂ P →
      purepostin s P Q →
      eval s (op v₁ v₂) Q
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

사후 조건을 인스턴스화하기 위한, 값에 대한 특수화된 규칙

```coq (links := 24)
Lemma eval_val_minimal : ∀ s v,
  eval s (trm_val v) (fun v' s' ⇒ (v' = v) ∧ (s' = s)).
Proof using. intros. applys* eval_val. Qed.
```

강의 중에 `eval_unop`과 `eval_binop`를 거치는 간접 단계를 피하기 위한, 몇몇 연산에 대한 특수화된 평가 규칙.

```coq (links := 25)
Lemma eval_add : ∀ s n₁ n₂ Q,
  Q (val_int (n₁ + n₂)) s →
  eval s (val_add (val_int n₁) (val_int n₂)) Q.
Proof using.
  intros. applys* eval_binop.
  { applys* evalbinop_add. }
  { intros ? →. auto. }
Qed.

Lemma eval_div : ∀ s n₁ n₂ Q,
  n₂ ≠ 0 →
  Q (val_int (Z.quot n₁ n₂)) s →
  eval s (val_div (val_int n₁) (val_int n₂)) Q.
Proof using.
  intros. applys* eval_binop.
  { applys* evalbinop_div. }
  { intros ? →. auto. }
Qed.

Lemma eval_rand : ∀ s n Q,
  n > 0 →
  (∀ n₁, 0 ≤ n₁ < n → Q n₁ s) →
  eval s (val_rand (val_int n)) Q.
Proof using.
  intros. applys* eval_unop.
  { applys* evalunop_rand. }
  { intros ? (?&->&?). auto. }
Qed.
```

구성 요소가 이미 값인지에 대해 경우 분석을 하지 않고도 적용에 대해 추론할 수 있게 해 주는 유도 규칙.

```coq (links := 26)
Lemma eval_app_arg1' : ∀ s₁ t₁ t₂ Q₁ Q,
  eval s₁ t₁ Q₁ →
  (∀ v₁ s₂, Q₁ v₁ s₂ → eval s₂ (trm_app v₁ t₂) Q) →
  eval s₁ (trm_app t₁ t₂) Q.
Proof using.
  introv M₁ M₂. tests C₁: (trm_is_val t₁).
  { destruct t₁; tryfalse. inverts M₁. applys* M₂. }
  { applys* eval_app_arg1. }
Qed.

Lemma eval_app_arg2' : ∀ s₁ v₁ t₂ Q₁ Q,
  eval s₁ t₂ Q₁ →
  (∀ v₂ s₂, eval s₂ (trm_app v₁ v₂) Q) →
  eval s₁ (trm_app v₁ t₂) Q.
Proof using.
  introv M₁ M₂. tests C₁: (trm_is_val t₂).
  { destruct t₂; tryfalse. inverts M₁. applys* M₂. }
  { applys* eval_app_arg2. }
Qed.
```

`eval_like` `t₁` `t₂`는 `t₂`가 `t₁`처럼 평가됨을 단언합니다. 특히 이 관계는 `t₂`가 작은 걸음으로 `t₁`까지 축약될 때마다 성립합니다.

```coq (links := 27)
Definition eval_like (t₁ t₂:trm) : Prop :=
  ∀ s Q, eval s t₁ Q → eval s t₂ Q.

End Eval.
```

# 힙 술어
%%%
tag := "LibSepReference-lab486"
file := "Heap-Predicates"
number := false
%%%

다음으로 힙 술어를 정의하고 그 성질들을 확립합니다. 이 내용은 모두 하나의 모듈로 감싸여 있어서, 택틱 `xsimpl`을 정의하는 {ref "LibSepSimpl"}[LibSepSimpl] 장의 펑터를 인스턴스화할 수 있습니다.

```coq (links := 28)
Module SepSimplArgs.
```

## Hprop과 함축
%%%
tag := "LibSepReference-lab487"
number := false
%%%

```coq
Declare Scope hprop_scope.
Open Scope hprop_scope.
```

힙 술어의 타입은 `hprop`이라고 부릅니다.

```coq (links := 29)
Definition hprop := heap → Prop.
```

메타 변수에 대한 암묵적 타입.

```coq (links := 30)
Implicit Types P : Prop.
Implicit Types H : hprop.
Implicit Types Q : val→hprop.
```

힙 술어에 대한 함축으로, `H₁` `==>` `H₂`로 적습니다. 이 함축은 선형입니다.

```coq (links := 31)
Definition himpl (H₁ H₂:hprop) : Prop :=
  ∀ h, H₁ h → H₂ h.

Notation "H₁ ==> H₂" := (himpl H₁ H₂) (at level 55) : hprop_scope.
```

사후 조건 사이의 함축으로, `Q₁` `===>` `Q₂`로 적습니다.

```coq (links := 32)
Definition qimpl A (Q₁ Q₂:A→hprop) : Prop :=
  ∀ (v:A), Q₁ v ==> Q₂ v.

Notation "Q₁ ===> Q₂" := (qimpl Q₁ Q₂) (at level 55) : hprop_scope.
```

## 힙 술어의 정의
%%%
tag := "LibSepReference-lab488"
number := false
%%%

다음으로 핵심 힙 술어들을 관련 표기법과 함께 정의합니다.

* `\[]`는 빈 힙 술어를 나타냅니다

* `\[P]`는 순수 사실을 나타냅니다

* `\Top`은 참인 힙 술어를 나타냅니다(아핀)

* `p` `~~>` `v`는 단일 셀 힙(singleton heap)을 나타냅니다

* `H₁` `\*` `H₂`는 분리 논리곱을 나타냅니다

* `Q₁` `\*+` `H₂`는 사후 조건을 확장하는 분리 논리곱을 나타냅니다

* `\∃` `x,` `H`는 존재 양화사를 나타냅니다

* `\∀` `x,` `H`는 전칭 양화사를 나타냅니다

* `H₁` `\−∗` `H₂`는 힙 술어 사이의 마법 지팡이(magic wand)를 나타냅니다

* `Q₁` `\−−∗` `Q₂`는 사후 조건 사이의 마법 지팡이를 나타냅니다.

```coq (links := 33)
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

Notation "\[]" := (hempty)
  (at level 0) : hprop_scope.

Notation "p '~~>' v" := (hsingle p v) (at level 32) : hprop_scope.

Notation "H₁ '\*' H₂" := (hstar H₁ H₂)
  (at level 41, right associativity) : hprop_scope.

Notation "'\exists' x₁ .. xn , H" :=
  (hexists (fun x₁ ⇒ .. (hexists (fun xn ⇒ H)) ..))
  (at level 39, x₁ binder, H at level 50, right associativity,
   format "'[' '\exists' '/ '  x₁  ..  xn , '/ '  H ']'") : hprop_scope.

Notation "'\forall' x₁ .. xn , H" :=
  (hforall (fun x₁ ⇒ .. (hforall (fun xn ⇒ H)) ..))
  (at level 39, x₁ binder, H at level 50, right associativity,
   format "'[' '\forall' '/ '  x₁  ..  xn , '/ '  H ']'") : hprop_scope.
```

나머지 연산자들은 힙에 대한 함수로 직접 정의하지 않고, 앞에서 정의한 연산자들을 써서 정의합니다. 이렇게 하면 택틱 `xsimpl`을 더 잘 활용할 수 있어서 증명의 양이 줄어듭니다.

```coq (links := 34)
Definition hpure (P:Prop) : hprop :=
  \∃ (p:P), \[].

Definition htop : hprop :=
  \∃ (H:hprop), H.

Definition hwand (H₁ H₂ : hprop) : hprop :=
  \∃ H₀, H₀ \* hpure ((H₁ \* H₀) ==> H₂).

Definition qwand A (Q₁ Q₂:A→hprop) : hprop :=
  \∀ x, hwand (Q₁ x) (Q₂ x).

Notation "\[ P ]" := (hpure P)
  (at level 0, format "\[ P ]") : hprop_scope.

Notation "\Top" := (htop) : hprop_scope.

Notation "Q \*+ H" := (fun x ⇒ hstar (Q x) H)
  (at level 40) : hprop_scope.

Notation "H₁ \−∗ H₂" := (hwand H₁ H₂)
  (at level 43, right associativity) : hprop_scope.

Notation "Q₁ \−−∗ Q₂" := (qwand Q₁ Q₂)
  (at level 43) : hprop_scope.
```

## 분리 논리 연산자의 기본 성질
%%%
tag := "LibSepReference-lab489"
number := false
%%%

### 자동화를 위한 택틱
%%%
tag := "LibSepReference-lab490"
number := false
%%%

`h₁` `=` `h₂` 꼴의 목표를 `fmap_eq`를 호출하여 처리하도록 `auto`를 설정합니다. `fmap_eq`는 결합법칙과 교환법칙을 무시하고 동등성을 증명합니다.

```coq (links := 35)
#[global] Hint Extern 1 (_ = _ :> heap) ⇒ fmap_eq.
```

또한 `Fmap.disjoint` `h₁` `h₂` 꼴의 목표를 택틱 `fmap_disjoint`를 호출하여 처리하도록 `auto`를 설정합니다. 이 택틱은 본질적으로 서로소에 관한 모든 목표와 가설을 정규화하고, 모든 논리곱을 쪼갠 뒤, `LibSepFmap.v`에 지정된 힌트 기반으로 증명 탐색을 수행합니다.

```coq (links := 36)
Import Fmap.DisjointHints.

Tactic Notation "fmap_disjoint_pre" :=
  subst; rew_disjoint; jauto_set.

#[global] Hint Extern 1 (Fmap.disjoint _ _) ⇒ fmap_disjoint_pre.
```

### `himpl`과 `qimpl`의 성질
%%%
tag := "LibSepReference-lab491"
number := false
%%%

```coq (links := 37)
Lemma himpl_refl : ∀ H,
  H ==> H.
Proof using. introv M. auto. Qed.

#[global] Hint Resolve himpl_refl.

Lemma himpl_trans : ∀ H₂ H₁ H₃,
  (H₁ ==> H₂) →
  (H₂ ==> H₃) →
  (H₁ ==> H₃).
Proof using. introv M₁ M₂. unfolds* himpl. Qed.

Lemma himpl_trans_r : ∀ H₂ H₁ H₃,
   H₂ ==> H₃ →
   H₁ ==> H₂ →
   H₁ ==> H₃.
Proof using. introv M₁ M₂. applys* himpl_trans M₂ M₁. Qed.

Lemma himpl_antisym : ∀ H₁ H₂,
  (H₁ ==> H₂) →
  (H₂ ==> H₁) →
  (H₁ = H₂).
Proof using. introv M₁ M₂. applys pred_ext_1. intros h. iff*. Qed.

Lemma hprop_op_comm : ∀ (op:hprop→hprop→hprop),
  (∀ H₁ H₂, op H₁ H₂ ==> op H₂ H₁) →
  (∀ H₁ H₂, op H₁ H₂ = op H₂ H₁).
Proof using. introv M. intros. applys himpl_antisym; applys M. Qed.

Lemma qimpl_refl : ∀ A (Q:A→hprop),
  Q ===> Q.
Proof using. intros. unfolds*. Qed.

#[global] Hint Resolve qimpl_refl.
```

### `hempty`의 성질
%%%
tag := "LibSepReference-lab492"
number := false
%%%

```coq (links := 38)
Lemma hempty_intro :
  \[] Fmap.empty.
Proof using. unfolds*. Qed.

Lemma hempty_inv : ∀ h,
  \[] h →
  h = Fmap.empty.
Proof using. auto. Qed.
```

### `hstar`의 성질
%%%
tag := "LibSepReference-lab493"
number := false
%%%

```coq (links := 39)
Lemma hstar_intro : ∀ H₁ H₂ h₁ h₂,
  H₁ h₁ →
  H₂ h₂ →
  Fmap.disjoint h₁ h₂ →
  (H₁ \* H₂) (Fmap.union h₁ h₂).
Proof using. intros. ∃¬h₁ h₂. Qed.

Lemma hstar_inv : ∀ H₁ H₂ h,
  (H₁ \* H₂) h →
  ∃ h₁ h₂, H₁ h₁ ∧ H₂ h₂ ∧ Fmap.disjoint h₁ h₂ ∧ h = Fmap.union h₁ h₂.
Proof using. introv M. applys M. Qed.

Lemma hstar_comm : ∀ H₁ H₂,
   H₁ \* H₂ = H₂ \* H₁.
Proof using.
  applys hprop_op_comm. unfold hprop, hstar. intros H₁ H₂.
  intros h (h₁&h₂&M₁&M₂&D&U). rewrite¬Fmap.union_comm_of_disjoint in U.
  ∃* h₂ h₁.
Qed.

Lemma hstar_assoc : ∀ H₁ H₂ H₃,
  (H₁ \* H₂) \* H₃ = H₁ \* (H₂ \* H₃).
Proof using.
  intros H₁ H₂ H₃. applys himpl_antisym; intros h.
  { intros (h'&h₃&(h₁&h₂&M₃&M₄&D'&U')&M₂&D&U). subst h'.
    ∃ h₁ (h₂ \+ h₃). splits¬. { applys* hstar_intro. } }
  { intros (h₁&h'&M₁&(h₂&h₃&M₃&M₄&D'&U')&D&U). subst h'.
    ∃ (h₁ \+ h₂) h₃. splits¬. { applys* hstar_intro. } }
Qed.

Lemma hstar_hempty_l : ∀ H,
  \[] \* H = H.
Proof using.
  intros. applys himpl_antisym; intros h.
  { intros (h₁&h₂&M₁&M₂&D&U). forwards E: hempty_inv M₁. subst.
    rewrite¬Fmap.union_empty_l. }
  { intros M. ∃ (Fmap.empty:heap) h. splits¬. { applys hempty_intro. } }
Qed.

Lemma hstar_hempty_r : ∀ H,
  H \* \[] = H.
Proof using.
  applys neutral_r_of_comm_neutral_l. applys¬hstar_comm. applys¬hstar_hempty_l.
Qed.

Lemma hstar_hexists : ∀ A (J:A→hprop) H,
  (hexists J) \* H = hexists (fun x ⇒ (J x) \* H).
Proof using.
  intros. applys himpl_antisym; intros h.
  { intros (h₁&h₂&(x&M₁)&M₂&D&U). ∃¬x h₁ h₂. }
  { intros (x&(h₁&h₂&M₁&M₂&D&U)). ∃ h₁ h₂. splits¬. { ∃¬x. } }
Qed.

Lemma hstar_hforall : ∀ H A (J:A→hprop),
  (hforall J) \* H ==> hforall (J \*+ H).
Proof using.
  intros. intros h M. destruct M as (h₁&h₂&M₁&M₂&D&U). intros x. ∃¬h₁ h₂.
Qed.

Lemma himpl_frame_l : ∀ H₂ H₁ H₁',
  H₁ ==> H₁' →
  (H₁ \* H₂) ==> (H₁' \* H₂).
Proof using. introv W (h₁&h₂&?). ∃* h₁ h₂. Qed.

Lemma himpl_frame_r : ∀ H₁ H₂ H₂',
  H₂ ==> H₂' →
  (H₁ \* H₂) ==> (H₁ \* H₂').
Proof using.
  introv M. do 2 rewrite (@hstar_comm H₁). applys¬himpl_frame_l.
Qed.

Lemma himpl_frame_lr : ∀ H₁ H₁' H₂ H₂',
  H₁ ==> H₁' →
  H₂ ==> H₂' →
  (H₁ \* H₂) ==> (H₁' \* H₂').
Proof using.
  introv M₁ M₂. applys himpl_trans. applys¬himpl_frame_l M₁. applys¬himpl_frame_r.
Qed.

Lemma himpl_hstar_trans_l : ∀ H₁ H₂ H₃ H₄,
  H₁ ==> H₂ →
  H₂ \* H₃ ==> H₄ →
  H₁ \* H₃ ==> H₄.
Proof using.
  introv M₁ M₂. applys himpl_trans_r M₂. applys himpl_frame_l M₁.
Qed.

Lemma himpl_hstar_trans_r : ∀ H₁ H₂ H₃ H₄,
  H₁ ==> H₂ →
  H₃ \* H₂ ==> H₄ →
  H₃ \* H₁ ==> H₄.
Proof using.
  introv M₁ M₂. applys himpl_trans_r M₂. applys himpl_frame_r M₁.
Qed.
```

### `hpure`의 성질
%%%
tag := "LibSepReference-lab494"
number := false
%%%

```coq (links := 40)
Lemma hpure_intro : ∀ P,
  P →
  \[P] Fmap.empty.
Proof using. introv M. ∃ M. unfolds*. Qed.

Lemma hpure_inv : ∀ P h,
  \[P] h →
  P ∧ h = Fmap.empty.
Proof using. introv (p&M). split¬. Qed.

Lemma hstar_hpure_l : ∀ P H h,
  (\[P] \* H) h = (P ∧ H h).
Proof using.
  intros. apply prop_ext. unfold hpure.
  rewrite hstar_hexists. rewrite* hstar_hempty_l.
  iff (p&M) (p&M). { split¬. } { ∃¬p. }
Qed.

Lemma hstar_hpure_r : ∀ P H h,
  (H \* \[P]) h = (H h ∧ P).
Proof using.
  intros. rewrite hstar_comm. rewrite hstar_hpure_l. apply* prop_ext.
Qed.

Lemma himpl_hstar_hpure_r : ∀ P H H',
  P →
  (H ==> H') →
  H ==> (\[P] \* H').
Proof using. introv HP W. intros h K. rewrite* hstar_hpure_l. Qed.

Lemma hpure_inv_hempty : ∀ P h,
  \[P] h →
  P ∧ \[] h.
Proof using.
  introv M. rewrite <- hstar_hpure_l. rewrite¬hstar_hempty_r.
Qed.

Lemma hpure_intro_hempty : ∀ P h,
  \[] h →
  P →
  \[P] h.
Proof using.
  introv M N. rewrite <- (hstar_hempty_l \[P]). rewrite¬hstar_hpure_r.
Qed.

Lemma himpl_hempty_hpure : ∀ P,
  P →
  \[] ==> \[P].
Proof using. introv HP. intros h Hh. applys* hpure_intro_hempty. Qed.

Lemma himpl_hstar_hpure_l : ∀ P H H',
  (P → H ==> H') →
  (\[P] \* H) ==> H'.
Proof using.
  introv W Hh. rewrite hstar_hpure_l in Hh. applys* W.
Qed.

Lemma hempty_eq_hpure_true :
  \[] = \[True].
Proof using.
  applys himpl_antisym; intros h M.
  { applys* hpure_intro_hempty. }
  { forwards*: hpure_inv_hempty M. }
Qed.

Lemma hfalse_hstar_any : ∀ H,
  \[False] \* H = \[False].
Proof using.
  intros. applys himpl_antisym; intros h; rewrite hstar_hpure_l; intros M.
  { false*. } { lets: hpure_inv_hempty M. false*. }
Qed.
```

### `hexists`의 성질
%%%
tag := "LibSepReference-lab495"
number := false
%%%

```coq (links := 41)
Lemma hexists_intro : ∀ A (x:A) (J:A→hprop) h,
  J x h →
  (hexists J) h.
Proof using. intros. ∃¬x. Qed.

Lemma hexists_inv : ∀ A (J:A→hprop) h,
  (hexists J) h →
  ∃ x, J x h.
Proof using. intros. destruct H as [x H]. ∃¬x. Qed.

Lemma himpl_hexists_l : ∀ A H (J:A→hprop),
  (∀ x, J x ==> H) →
  (hexists J) ==> H.
Proof using. introv W. intros h (x&Hh). applys* W. Qed.

Lemma himpl_hexists_r : ∀ A (x:A) H J,
  (H ==> J x) →
  H ==> (hexists J).
Proof using. introv W. intros h. ∃ x. apply¬W. Qed.

Lemma himpl_hexists : ∀ A (J₁ J₂:A→hprop),
  J₁ ===> J₂ →
  hexists J₁ ==> hexists J₂.
Proof using.
  introv W. applys himpl_hexists_l. intros x. applys himpl_hexists_r W.
Qed.
```

### `hforall`의 성질
%%%
tag := "LibSepReference-lab496"
number := false
%%%

```coq (links := 42)
Lemma hforall_intro : ∀ A (J:A→hprop) h,
  (∀ x, J x h) →
  (hforall J) h.
Proof using. introv M. applys* M. Qed.

Lemma hforall_inv : ∀ A (J:A→hprop) h,
  (hforall J) h →
  ∀ x, J x h.
Proof using. introv M. applys* M. Qed.

Lemma himpl_hforall_r : ∀ A (J:A→hprop) H,
  (∀ x, H ==> J x) →
  H ==> (hforall J).
Proof using. introv M. intros h Hh x. apply¬M. Qed.

Lemma himpl_hforall_l : ∀ A x (J:A→hprop) H,
  (J x ==> H) →
  (hforall J) ==> H.
Proof using. introv M. intros h Hh. apply¬M. Qed.

Lemma hforall_specialize : ∀ A (x:A) (J:A→hprop),
  (hforall J) ==> (J x).
Proof using. intros. applys* himpl_hforall_l x. Qed.

Lemma himpl_hforall : ∀ A (J₁ J₂:A→hprop),
  J₁ ===> J₂ →
  hforall J₁ ==> hforall J₂.
Proof using.
  introv W. applys himpl_hforall_r. intros x. applys himpl_hforall_l W.
Qed.
```

### `hwand`의 성질
%%%
tag := "LibSepReference-lab497"
number := false
%%%

```coq (links := 43)
Lemma hwand_equiv : ∀ H₀ H₁ H₂,
  (H₀ ==> H₁ \−∗ H₂) ↔ (H₁ \* H₀ ==> H₂).
Proof using.
  unfold hwand. iff M.
  { rewrite hstar_comm. applys himpl_hstar_trans_l (rm M).
    rewrite hstar_hexists. applys himpl_hexists_l. intros H.
    rewrite (hstar_comm H). rewrite hstar_assoc.
    rewrite (hstar_comm H H₁). applys¬himpl_hstar_hpure_l. }
  { applys himpl_hexists_r H₀.
    rewrite <- (hstar_hempty_r H₀) at 1.
    applys himpl_frame_r. applys himpl_hempty_hpure M. }
Qed.

Lemma himpl_hwand_r : ∀ H₁ H₂ H₃,
  H₂ \* H₁ ==> H₃ →
  H₁ ==> (H₂ \−∗ H₃).
Proof using. introv M. rewrite¬hwand_equiv. Qed.

Lemma himpl_hwand_r_inv : ∀ H₁ H₂ H₃,
  H₁ ==> (H₂ \−∗ H₃) →
  H₂ \* H₁ ==> H₃.
Proof using. introv M. rewrite¬<- hwand_equiv. Qed.

Lemma hwand_cancel : ∀ H₁ H₂,
  H₁ \* (H₁ \−∗ H₂) ==> H₂.
Proof using. intros. applys himpl_hwand_r_inv. applys himpl_refl. Qed.

Arguments hwand_cancel : clear implicits.

Lemma himpl_hempty_hwand_same : ∀ H,
  \[] ==> (H \−∗ H).
Proof using. intros. apply himpl_hwand_r. rewrite¬hstar_hempty_r. Qed.

Lemma hwand_hempty_l : ∀ H,
  (\[] \−∗ H) = H.
Proof using.
  intros. applys himpl_antisym.
  { rewrite <- hstar_hempty_l at 1. applys hwand_cancel. }
  { rewrite hwand_equiv. rewrite¬hstar_hempty_l. }
Qed.

Lemma hwand_hpure_l : ∀ P H,
  P →
  (\[P] \−∗ H) = H.
Proof using.
  introv HP. applys himpl_antisym.
  { lets K: hwand_cancel \[P] H. applys himpl_trans_r K.
    applys* himpl_hstar_hpure_r. }
  { rewrite hwand_equiv. applys* himpl_hstar_hpure_l. }
Qed.

Lemma hwand_curry : ∀ H₁ H₂ H₃,
  (H₁ \* H₂) \−∗ H₃ ==> H₁ \−∗ (H₂ \−∗ H₃).
Proof using.
  intros. apply himpl_hwand_r. apply himpl_hwand_r.
  rewrite <- hstar_assoc. rewrite (hstar_comm H₁ H₂).
  applys hwand_cancel.
Qed.

Lemma hwand_uncurry : ∀ H₁ H₂ H₃,
  H₁ \−∗ (H₂ \−∗ H₃) ==> (H₁ \* H₂) \−∗ H₃.
Proof using.
  intros. rewrite hwand_equiv. rewrite (hstar_comm H₁ H₂).
  rewrite hstar_assoc. applys himpl_hstar_trans_r.
  { applys hwand_cancel. } { applys hwand_cancel. }
Qed.

Lemma hwand_curry_eq : ∀ H₁ H₂ H₃,
  (H₁ \* H₂) \−∗ H₃ = H₁ \−∗ (H₂ \−∗ H₃).
Proof using.
  intros. applys himpl_antisym.
  { applys hwand_curry. }
  { applys hwand_uncurry. }
Qed.

Lemma hwand_inv : ∀ h₁ h₂ H₁ H₂,
  (H₁ \−∗ H₂) h₂ →
  H₁ h₁ →
  Fmap.disjoint h₁ h₂ →
  H₂ (h₁ \u h₂).
Proof using.
  introv M₂ M₁ D. unfolds hwand. lets (H₀&M₃): hexists_inv M₂.
  lets (h₀&h₃&P₁&P₃&D'&U): hstar_inv M₃. lets (P₄&E₃): hpure_inv P₃.
  subst h₂ h₃. rewrite union_empty_r in *. applys P₄. applys* hstar_intro.
Qed.
```

### qwand의 성질
%%%
tag := "LibSepReference-lab498"
number := false
%%%

```coq (links := 44)
Lemma qwand_equiv : ∀ H A (Q₁ Q₂:A→hprop),
  H ==> (Q₁ \−−∗ Q₂) ↔ (Q₁ \*+ H) ===> Q₂.
Proof using.
  unfold qwand. iff M.
  { intros x. rewrite hstar_comm. applys himpl_hstar_trans_l (rm M).
    applys himpl_trans. applys hstar_hforall. simpl.
    applys himpl_hforall_l x. rewrite hstar_comm. applys hwand_cancel. }
  { applys himpl_hforall_r. intros x. rewrite* hwand_equiv. }
Qed.

Lemma qwand_cancel : ∀ A (Q₁ Q₂:A→hprop),
  Q₁ \*+ (Q₁ \−−∗ Q₂) ===> Q₂.
Proof using. intros. rewrite <- qwand_equiv. applys qimpl_refl. Qed.

Lemma himpl_qwand_r : ∀ A (Q₁ Q₂:A→hprop) H,
  Q₁ \*+ H ===> Q₂ →
  H ==> (Q₁ \−−∗ Q₂).
Proof using. introv M. rewrite¬qwand_equiv. Qed.

Arguments himpl_qwand_r [A].

Lemma qwand_specialize : ∀ A (x:A) (Q₁ Q₂:A→hprop),
  (Q₁ \−−∗ Q₂) ==> (Q₁ x \−∗ Q₂ x).
Proof using. intros. applys* himpl_hforall_l x. Qed.

Arguments qwand_specialize [ A ].
```

### `htop`의 성질
%%%
tag := "LibSepReference-lab499"
number := false
%%%

```coq (links := 45)
Lemma htop_intro : ∀ h,
  \Top h.
Proof using. intros. ∃¬(=h). Qed.

Lemma himpl_htop_r : ∀ H,
  H ==> \Top.
Proof using. intros. intros h Hh. applys* htop_intro. Qed.

Lemma htop_eq :
  \Top = (\∃ H, H).
Proof using. auto. Qed.

Lemma hstar_htop_htop :
  \Top \* \Top = \Top.
Proof using.
  applys himpl_antisym.
  { applys himpl_htop_r. }
  { rewrite <- hstar_hempty_r at 1. applys himpl_frame_r. applys himpl_htop_r. }
Qed.
```

### `hsingle`의 성질
%%%
tag := "LibSepReference-lab500"
number := false
%%%

```coq (links := 46)
Lemma hsingle_intro : ∀ p v,
  (p ~~> v) (Fmap.single p v).
Proof using. intros. hnfs*. Qed.

Lemma hsingle_inv: ∀ p v h,
  (p ~~> v) h →
  h = Fmap.single p v.
Proof using. auto. Qed.

Lemma hstar_hsingle_same_loc : ∀ p w₁ w₂,
  (p ~~> w₁) \* (p ~~> w₂) ==> \[False].
Proof using.
  intros. unfold hsingle. intros h (h₁&h₂&E₁&E₂&D&E). false.
  subst. applys* Fmap.disjoint_single_single_same_inv.
Qed.

Arguments hstar_hsingle_same_loc : clear implicits.
```

### `haffine`과 `hgc`의 정의와 성질
%%%
tag := "LibSepReference-lab501"
number := false
%%%

```coq (links := 47)
Definition haffine (H:hprop) :=
  True.

Lemma haffine_hany : ∀ (H:hprop),
  haffine H.
Proof using. unfold haffine. auto. Qed.

Lemma haffine_hempty :
  haffine \[].
Proof using. applys haffine_hany. Qed.

Definition hgc := (* \∃ H, \[haffine H] \* H 와 동치 *)
  htop.

Notation "\GC" := (hgc) : hprop_scope.

Lemma haffine_hgc :
  haffine \GC.
Proof using. applys haffine_hany. Qed.

Lemma himpl_hgc_r : ∀ H,
  haffine H →
  H ==> \GC.
Proof using. introv M. applys himpl_htop_r. Qed.

Lemma hstar_hgc_hgc :
  \GC \* \GC = \GC.
Proof using. applys hstar_htop_htop. Qed.
```

### `xsimpl`을 얻기 위한 펑터 인스턴스화
%%%
tag := "LibSepReference-lab502"
number := false
%%%

```coq (links := 48)
End SepSimplArgs.
```

이제 `xsimpl`을 정의하는 펑터를 인스턴스화할 준비가 되었습니다. `xsimpl`의 사용 예는 {ref "Himpl"}[Himpl.v] 장에 나와 있습니다.

```coq (links := 49)
Module Export HS := LibSepSimpl.XsimplSetup(SepSimplArgs).

Export SepSimplArgs.
```

이제부터 모든 연산자는 불투명한 정의를 가집니다.

```coq (links := 50)
Global Opaque hempty hpure hstar hsingle hexists hforall
              hwand qwand htop hgc haffine.
```

이 시점에서 택틱 `xsimpl`이 정의되었습니다. 남은 일은 이 택틱이 단순화를 수행할 때 술어 `p` `~~>` `v`를 특별하게 인식하도록 맞춤 설정하는 것입니다.

택틱 `xsimpl_hook_hsingle` `p` `v`는 `xsimpl`의 일부로 동작합니다. 아래의 명세는 `LibSepSimpl.v`에서 설명하는 `xsimpl`의 불변식들을 염두에 두어야만 이해할 수 있습니다. 이 택틱은 `Xsimpl` `(Hla,` `Hlw,` `Hlt)` `HR` 꼴의 목표에 대해 호출되며, 여기서 `Hla`는 `H₁` `\*` `..` `\*` `Hn` `\*` `\[]` 꼴입니다. 택틱 `xsimpl_hook_hsingle` `p` `v`는 `Hi`들 가운데에서 `p` `~~>` `v'` 꼴의 힙 술어를 찾습니다. 하나를 찾으면 그 `Hi`를 맨 앞, 즉 `H₁` 바로 앞으로 옮깁니다. 그런 다음 그것을 `HR`에 나타나는 `p` `~~>` `v`와 상쇄합니다. 찾지 못하면 택틱은 실패합니다.

```coq (links := 51)
Ltac xsimpl_hook_hsingle p :=
  xsimpl_pick_st ltac:(fun H' ⇒
    match H' with (hsingle p ?v') ⇒
      constr:(true) end);
  apply xsimpl_lr_cancel_eq;
  [ xsimpl_lr_cancel_eq_repr_post tt | ].
```

택틱 `xsimpl_hook`은 `p` `~~>` `v` 꼴의 힙 술어의 상쇄를 처리합니다. 이 택틱은 등식 `v` `=` `w`를 단언함으로써 이런 술어들을 `p` `~~>` `w` 꼴의 힙 술어와 강제로 상쇄합니다. 참고: 이 택틱은 나중에 레코드도 처리하도록 개선됩니다.

```coq (links := 52)
Ltac xsimpl_hook H ::=
  match H with
  | hsingle ?p ?v ⇒ xsimpl_hook_hsingle p
  end.
```

마지막 꼼수로, `math` 택틱을 개선하여 `val_int` `?n` `=` `val_int` `?m` 꼴의 목표와 가설에서 `val_int` 강제 변환을 처리할 수 있게 하고, 정수에 대한 귀납법에 쓰이는 정렬된(well-founded) 관계 `dowto`와 `upto`도 처리할 수 있게 합니다.

```coq (links := 53)
Ltac math_0 ::=
  unfolds downto, upto;
  repeat match goal with
  | ⊢ val_int _ = val_int _ ⇒ fequal
  | H: val_int _ = val_int _ ⊢ _ ⇒ inverts H
  end.
```

## `haffine`의 성질
%%%
tag := "LibSepReference-lab503"
number := false
%%%

보조정리 `haffine_any`는 모든 `H`에 대해 `haffine` `H`가 성립함을 단언합니다. 그렇지만 {ref "Affine"}[Affine] 장에서 `xaffine` 택틱이 어떻게 동작하는지 보여 주기 위해, 특정 힙 술어들에 대한 `haffine_any`의 따름정리들을 진술해 봅시다.

```coq (links := 54)
Lemma haffine_hempty :
  haffine \[].
Proof using. intros. applys haffine_hany. Qed.

Lemma haffine_hpure : ∀ P,
  haffine \[P].
Proof using. intros. applys haffine_hany. Qed.

Lemma haffine_hstar : ∀ H₁ H₂,
  haffine H₁ →
  haffine H₂ →
  haffine (H₁ \* H₂).
Proof using. intros. applys haffine_hany. Qed.

Lemma haffine_hexists : ∀ A (J:A→hprop),
  (∀ x, haffine (J x)) →
  haffine (\∃ x, (J x)).
Proof using. intros. applys haffine_hany. Qed.

Lemma haffine_hforall : ∀ A `{Inhab A} (J:A→hprop),
  (∀ x, haffine (J x)) →
  haffine (\∀ x, (J x)).
Proof using. intros. applys haffine_hany. Qed.

Lemma haffine_hstar_hpure : ∀ (P:Prop) H,
  (P → haffine H) →
  haffine (\[P] \* H).
Proof using. intros. applys haffine_hany. Qed.

Lemma haffine_hgc :
  haffine \GC.
Proof using. intros. applys haffine_hany. Qed.
```

이 보조정리들을 사용하면 `xaffine` 택틱을 설정할 수 있습니다.

```coq (links := 55)
Ltac xaffine_core tt ::=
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
```

# 추론 규칙
%%%
tag := "LibSepReference-lab504"
file := "Reasoning-Rules"
number := false
%%%

```coq (links := 56)
Implicit Types P : Prop.
Implicit Types H : hprop.
Implicit Types Q : val→hprop.
```

## 분리 논리 삼중쌍의 정의
%%%
tag := "LibSepReference-lab505"
number := false
%%%

분리 논리 삼중쌍 `triple` `t` `H` `Q`는 옴니 큰 걸음 의미론의 술어 `eval` `s` `t` `Q`를 써서 정의됩니다.

```coq (links := 57)
Definition triple (t:trm) (H:hprop) (Q:val→hprop) : Prop :=
  ∀ s, H s → eval s t Q.
```

포인터를 반환하는 함수의 사후 조건을 위한 편리한 표기법을 도입합니다. `funloc` `p` `⇒` `H`는 `fun` `(r:val)` `⇒` `\∃` `(p:loc),` `\[r` `=` `val_loc` `p]` `\*` `H)`의 줄임말입니다.

```coq (links := 58)
Notation "'funloc' p '=>' H" :=
  (fun (r:val) ⇒ \∃ p, \[r = val_loc p] \* H)
  (at level 200, p name, format "'funloc'  p  '=>'  H") : hprop_scope.
```

## 작은 걸음 의미론에 대한 삼중쌍의 건전성
%%%
tag := "LibSepReference-lab506"
number := false
%%%

옴니 큰 걸음 의미론을 개발의 출발점으로 본다면, `triple`의 정의는 `eval` `s` `t` `Q`를 결론으로 내리므로 그 의미론에 대해 당연히 건전합니다. 그러나 작은 걸음 의미론을 출발점으로 본다면, 건전성을 확립하기 위해서는 `triple` `t` `H` `Q`가 다음을 보장함을 증명해야 합니다. 즉, `H`를 만족하는 힙에서 `t`를 평가하는 가능한 모든 실행이 (1) 종료하고, (2) 언제나 값에 도달하며, (3) 그 값과 얻어진 최종 상태가 사후 조건 `Q`를 만족해야 합니다.

판단 `terminates` `s` `t`는 귀납적으로 정의됩니다. `(s,t)`에서 시작하는 실행은, 가능한 모든 단계가 종료하는 구성으로 이어진다면 종료합니다. 값에 도달한 구성은 더 이상 단계를 진행할 수 없으므로 종료하는 것으로 간주된다는 점에 유의하세요.

```coq (links := 59)
Inductive terminates : heap→trm→Prop :=
  | terminates_step : ∀ s t,
      (∀ s' t', step s t s' t' → terminates s' t') →
      terminates s t.
```

판단 `safe` `s` `t`는 어떤 실행도 막힌 항에 도달하지 않음을 단언합니다. 다시 말해, `(s,t)`에서 도달할 수 있는 모든 구성 `(s',t')`에 대해, 구성 `(s',t')`는 값이거나 축약 가능합니다.

```coq (links := 60)
Definition safe (s:heap) (t:trm) : Prop :=
  ∀ s' t', steps s t s' t' → notstuck s' t'.
```

판단 `correct` `s` `t` `Q`는 `(s,t)`의 실행이 최종 구성에 도달한다면 그 최종 구성이 `Q`를 만족함을 단언합니다.

```coq (links := 61)
Definition correct (s:heap) (t:trm) (Q:val→hprop) : Prop :=
  ∀ s' v, steps s t s' v → Q v s'.
```

목표는 `triple` `t` `H` `Q`로부터, `H`를 만족하는 모든 `s`에 대해 `terminates` `s` `t`와 `safe` `s` `t`와 `correct` `s` `t` `Q`가 성립한다는 것이 따라 나옴을 보이는 것입니다.

판단 `seval` `s` `t` `Q`는 `(s,t)`의 모든 실행이 종료하고 `Q`를 만족하는 구성에 도달함을 단언합니다. "기저" 경우에는, 종료 구성 `(s,v)`가 `Q`를 만족하면 `seval` `s` `v` `Q`가 성립합니다. "단계" 경우에는, (1) 구성 `(s,t)`가 축약 가능하고, (2) `(s,t)`가 `(s',t')`로 진행할 수 있는 모든 단계에 대해 술어 `seval` `s'` `t'` `Q`가 성립하면 `seval` `s` `t` `Q`가 성립합니다.

```coq (links := 62)
Inductive seval : heap→trm->(val→hprop)->Prop :=
  | seval_val : ∀ s v Q,
      Q v s →
      seval s v Q
  | seval_step : ∀ s t Q,
      reducible s t → (* (exists s' t', step s t s' t') *)
      (∀ s' t', step s t s' t' → seval s' t' Q) →
      seval s t Q.
```

판단 `seval` `s` `t` `Q`는 목표로 하는 세 가지 건전성 성질을 만족합니다.

```coq (links := 63)
Lemma seval_terminates : ∀ s t Q,
  seval s t Q →
  terminates s t.
Proof using.
  introv M. induction M; constructors; introv R.
  { inverts R. }
  { eauto. }
Qed.

Lemma seval_safe : ∀ s t Q,
  seval s t Q →
  safe s t.
Proof using.
  introv M R. gen Q. induction R; intros.
  { inverts M. { left. hnfs*. } { right*. } }
  { rename H into S. inverts M. { inverts S. } { applys* IHR. } }
Qed.

Lemma seval_correct : ∀ s t Q,
  seval s t Q →
  correct s t Q.
Proof using.
  introv M. induction M; introv R.
  { inverts R as. { auto. } { introv S. inverts S. } }
  { rename H₁ into IH. inverts R. { lets (?&?&R): H. inverts R. } applys* IH. }
Qed.
```

`false_step`은 `step` `s` `v` `s'` `t'` 꼴이나, 이항 연산자 `op`에 대해 `step` `s` `(op` `v)` `s'` `t'` 꼴의 가정이 있는 목표를 없애 주는 편리한 택틱입니다.

```coq (links := 64)
Ltac false_step :=
  solve [ match goal with
  | K: step _ (trm_app (trm_val (val_prim _)) (trm_val _)) _ _ ⊢ _ ⇒
      inversion K; clear K; subst; false_step
  | K: step _ (trm_val _) _ _ ⊢ _ ⇒
      inversion K; clear K; subst
  | _ ⇒ false
  end ].
```

`eval` `s` `t` `Q`로부터 `seval` `s` `t` `Q`가 따라 나온다는 증명은 여러 보조 보조정리들로 시작합니다.

```coq (links := 65)
Lemma seval_fun : ∀ s x t₁ Q,
  Q (val_fun x t₁) s →
  seval s (trm_fun x t₁) Q.
Proof using.
  introv M. applys seval_step.
  { do 2 esplit. constructor. }
  { introv R. inverts R. { applys seval_val. applys M. } }
Qed.

Lemma seval_fix : ∀ s f x t₁ Q,
  Q (val_fix f x t₁) s →
  seval s (trm_fix f x t₁) Q.
Proof using.
  introv M. applys seval_step.
  { do 2 esplit. constructor. }
  { introv R. inverts R. { applys seval_val. applys M. } }
Qed.

Lemma seval_app_fun : ∀ s x v₁ v₂ t₁ Q,
  v₁ = val_fun x t₁ →
  seval s (subst x v₂ t₁) Q →
  seval s (trm_app v₁ v₂) Q.
Proof using.
  introv E M. applys seval_step.
  { do 2 esplit. applys* step_app_fun. }
  { introv R. invert R; try solve [intros; false | introv R; inverts R]. introv → → → → → R. inverts E. applys M. }
Qed.

Lemma seval_app_fix : ∀ s f x v₁ v₂ t₁ Q,
  v₁ = val_fix f x t₁ →
  seval s (subst x v₂ (subst f v₁ t₁)) Q →
  seval s (trm_app v₁ v₂) Q.
Proof using.
  introv E M. applys seval_step.
  { do 2 esplit. applys* step_app_fix. }
  { introv R. invert R; try solve [intros; false | introv R; inverts R]. introv → → → → → R. inverts E. applys M. }
Qed.

Lemma seval_seq : ∀ s t₁ t₂ Q₁ Q,
  seval s t₁ Q₁ →
  (∀ s₁ v₁, Q₁ v₁ s₁ → seval s₁ t₂ Q) →
  seval s (trm_seq t₁ t₂) Q.
Proof using.
  introv M₁ M₂. gen_eq Q₁': Q₁.
  induction M₁; intros; subst.
  { apply seval_step.
    { do 2 esplit. applys step_seq. }
    { introv R. inverts R as R'. { inverts R'. } applys* M₂. } }
  { rename t into t₁, H₁ into IH.
    destruct H as (s'&t'&RE). applys seval_step.
    { do 2 esplit. constructors. applys RE. }
    { introv R. inverts R as R'.
      { applys* IH R' M₂. }
      { false. inverts RE. } } }
Qed.

Lemma seval_let : ∀ s x t₁ t₂ Q₁ Q,
  seval s t₁ Q₁ →
  (∀ s₁ v₁, Q₁ v₁ s₁ → seval s₁ (subst x v₁ t₂) Q) →
  seval s (trm_let x t₁ t₂) Q.
Proof using.
  introv M₁ M₂. gen_eq Q₁': Q₁.
  induction M₁; intros; subst.
  { apply seval_step.
    { do 2 esplit. applys step_let. }
    { introv R. inverts R as R'. { inverts R'. } applys* M₂. } }
  { rename t into t₁, H₁ into IH.
    destruct H as (s'&t'&RE). applys seval_step.
    { do 2 esplit. constructors. applys RE. }
    { introv R. inverts R as R'.
      { applys* IH R' M₂. }
      { false. inverts RE. } } }
Qed.

Lemma seval_app_arg1 : ∀ t₁ t₂ Q₁ s₁ Q,
  seval s₁ t₁ Q₁ →
  (∀ v₁ s₂, Q₁ v₁ s₂ → seval s₂ (v₁ t₂) Q) →
  seval s₁ (t₁ t₂) Q.
Proof using.
  introv M₁ M₂. gen_eq Q₁': Q₁.
  induction M₁; intros; subst.
  { applys* M₂. }
  { rename t into t₁, H₁ into IH.
    destruct H as (s'&t'&RE). applys seval_step.
    { do 2 esplit. applys step_app_arg1. applys RE. }
    { introv R. inverts R as R'; try solve [inverts RE]; try false_step.
      { applys* IH R'. } } }
Qed.

Lemma seval_app_arg2 : ∀ v₁ t₂ Q₁ s₁ Q,
  seval s₁ t₂ Q₁ →
  (∀ v₂ s₂, Q₁ v₂ s₂ → seval s₂ (v₁ v₂) Q) →
  seval s₁ (v₁ t₂) Q.
Proof using.
  introv M₁ M₂. gen_eq Q₁': Q₁.
  induction M₁; intros; subst.
  { applys* M₂. }
  { rename t into t₁, H₁ into IH.
    destruct H as (s'&t'&RE). applys seval_step.
    { do 2 esplit. applys step_app_arg2. applys RE. }
    { introv R. inverts R as R'; try solve [inverts RE]; try false_step.
      { applys* IH R'. } } }
Qed.

Lemma seval_if : ∀ s b t₁ t₂ Q,
  seval s (if b then t₁ else t₂) Q →
  seval s (trm_if b t₁ t₂) Q.
Proof using.
  introv M. applys seval_step.
  { do 2 esplit. constructors*. }
  { introv R. inverts R; tryfalse. { applys M. } }
Qed.

Lemma seval_of_eval : ∀ s t Q,
  eval s t Q →
  seval s t Q.
Proof using.
  introv M. induction M.
  { applys* seval_val. }
  { applys* seval_fun. }
  { applys* seval_fix. }
  { applys* seval_app_arg1. }
  { applys* seval_app_arg2. }
  { applys* seval_app_fun. }
  { applys* seval_app_fix. }
  { applys* seval_seq. }
  { applys* seval_let. }
  { applys* seval_if. }
  { rename H into HE, H₀ into K. unfolds purepostin.
    applys seval_step.
    { inverts HE; try solve [do 2 esplit; constructor; eauto].
      { ∃ s 0. applys step_rand. math. } }
    { introv R. inverts R; try false_step; inverts HE; applys* seval_val. } }
   { rename H into HE, H₀ into K. unfolds purepostin.
    applys seval_step.
    { inverts HE; try solve [do 2 esplit; constructor; eauto]. }
    { introv R. inverts R; do 2 (try inverts_if_head step); inverts HE; applys* seval_val.
      (* 다른 방법: inverts HE; inverts R; try false_step; applys* seval_val. *)
      { math_rewrite (p₂ = p₃). { applys eq_nat_of_eq_int. math. } eauto. } } }
  { applys seval_step.
    { forwards¬(p&D&N): (exists_fresh null s).
      do 2 esplit. applys* step_ref. }
    { introv R. do 2 (try inverts_if_head step). applys* seval_val. } }
  { applys seval_step.
    { do 2 esplit. applys* step_get. }
    { introv R. do 2 (try inverts_if_head step). applys* seval_val. } }
  { applys seval_step.
    { do 2 esplit. applys* step_set. }
    { introv R. do 3 (try inverts_if_head step). applys* seval_val. } }
  { applys seval_step.
    { do 2 esplit. applys* step_free. }
    { introv R. do 2 (try inverts_if_head step). applys* seval_val. } }
Qed.
```

작은 걸음 의미론에 대한 최종 건전성 정리.

```coq (links := 66)
Lemma triple_sound : ∀ t H Q,
  triple t H Q →
  ∀ s, H s → terminates s t ∧ safe s t ∧ correct s t Q.
Proof using.
  introv M Hs. specializes M Hs. lets M': seval_of_eval M. splits.
  { applys* seval_terminates. }
  { applys* seval_safe. }
  { applys* seval_correct. }
Qed.
```

## `eval` 술어의 구조적 성질
%%%
tag := "LibSepReference-lab507"
number := false
%%%

```coq (links := 67)
Section EvalProp.
Hint Constructors eval.
```

공변성

```coq (links := 68)
Lemma eval_conseq : ∀ s t Q₁ Q₂,
  eval s t Q₁ →
  Q₁ ===> Q₂ →
  eval s t Q₂.
Proof using.
  introv M W.
  asserts W': (∀ v h, Q₁ v h → Q₂ v h). { auto. } clear W.
  induction M; try solve [ constructors* ].
  { applys* eval_unop. unfolds* purepostin. }
  { applys* eval_binop. unfolds* purepostin. }
Qed.
```

프레임 성질

```coq (links := 69)
Lemma eval_frame : ∀ h₁ h₂ t Q,
  eval h₁ t Q →
  Fmap.disjoint h₁ h₂ →
  eval (h₁ \u h₂) t (Q \*+ (= h₂)).
Proof using.
  introv M HD. gen h₂. induction M; intros;
    try solve [ hint hstar_intro; constructors* ].
  { rename M into M₁, H into M₂, IHM into IH₁, H₁ into IH₂.
    specializes IH₁ HD. applys* eval_app_arg1 IH₁. introv HK.
    lets (h₁'&h₂'&K₁'&K₂'&KD&KU): hstar_inv HK. subst. applys* IH₂. }
  { rename M into M₁, H into M₂, IHM into IH₁, H₁ into IH₂.
    specializes IH₁ HD. applys* eval_app_arg2 IH₁. introv HK.
    lets (h₁'&h₂'&K₁'&K₂'&KD&KU): hstar_inv HK. subst. applys* IH₂. }
  { rename M into M₁, H into M₂, IHM into IH₁, H₀ into IH₂.
    specializes IH₁ HD. applys eval_seq IH₁. introv HK.
    lets (h₁'&h₂'&K₁'&K₂'&KD&KU): hstar_inv HK. subst. applys* IH₂. }
  { rename M into M₁, H into M₂, IHM into IH₁, H₀ into IH₂.
    specializes IH₁ HD. applys eval_let IH₁. introv HK.
    lets (h₁'&h₂'&K₁'&K₂'&KD&KU): hstar_inv HK. subst. applys* IH₂. }
  { applys* eval_unop. unfolds* purepostin. introv Hv. applys* hstar_intro. }
  { applys* eval_binop. unfolds* purepostin. introv Hv. applys* hstar_intro. }
  { rename H into M. applys eval_ref. intros p Hp.
    rewrite Fmap.indom_union_eq in Hp. rew_logic in Hp. destruct Hp as [Hp₁ Hp₂].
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

End EvalProp.
```

## 구조 규칙
%%%
tag := "LibSepReference-lab508"
number := false
%%%

귀결 규칙과 프레임 규칙.

```coq (links := 70)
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
  introv M. intros h HF. lets (h₁&h₂&M₁&M₂&MD&MU): hstar_inv (rm HF).
  subst. specializes M M₁. applys eval_conseq.
  { applys eval_frame M MD. } { xsimpl. intros h' →. applys M₂. }
Qed.
```

추출 규칙

```coq (links := 71)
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
Proof using. introv M. intros h (x&Hh). applys M Hh. Qed.

Lemma triple_hforall : ∀ t (A:Type) (x:A) (J:A→hprop) Q,
  triple t (J x) Q →
  triple t (hforall J) Q.
Proof using. introv M. applys* triple_conseq M. applys hforall_specialize. Qed.

Lemma triple_hwand_hpure_l : ∀ t (P:Prop) H Q,
  P →
  triple t H Q →
  triple t (\[P] \−∗ H) Q.
Proof using. introv HP M. applys* triple_conseq M. rewrite* hwand_hpure_l. Qed.
```

강의에서 유용한 `triple_hpure`의 따름정리

```coq (links := 72)
Parameter triple_hpure' : ∀ t (P:Prop) Q,
  (P → triple t \[] Q) →
  triple t \[P] Q.
```

힙 이름 붙이기 규칙

```coq (links := 73)
Lemma triple_named_heap : ∀ t H Q,
  (∀ h, H h → triple t (= h) Q) →
  triple t H Q.
Proof using. introv M Hs. applys M Hs. auto. Qed.
```

결합 규칙과 분기 규칙.

```coq (links := 74)
Lemma triple_conseq_frame : ∀ H₂ H₁ Q₁ t H Q,
  triple t H₁ Q₁ →
  H ==> H₁ \* H₂ →
  Q₁ \*+ H₂ ===> Q →
  triple t H Q.
Proof using.
  introv M WH WQ. applys triple_conseq WH WQ. applys triple_frame M.
Qed.

Lemma triple_ramified_frame : ∀ H₁ Q₁ t H Q,
  triple t H₁ Q₁ →
  H ==> H₁ \* (Q₁ \−−∗ Q) →
  triple t H Q.
Proof using.
  introv M W. applys triple_conseq_frame (Q₁ \−−∗ Q) M W.
  { rewrite¬<- qwand_equiv. }
Qed.
```

## 항에 대한 규칙
%%%
tag := "LibSepReference-lab509"
number := false
%%%

```coq (links := 75)
Lemma triple_eval_like : ∀ t₁ t₂ H Q,
  eval_like t₁ t₂ →
  triple t₁ H Q →
  triple t₂ H Q.
Proof using. introv E M₁ Hv. applys* E. Qed.

Lemma triple_val : ∀ v H Q,
  H ==> Q v →
  triple (trm_val v) H Q.
Proof using. introv M Hs. applys* eval_val. Qed.

Lemma triple_val_minimal : ∀ v,
  triple (trm_val v) \[] (fun r ⇒ \[r = v]).
Proof using. intros. applys triple_val. xsimpl*. Qed.

Lemma triple_fun : ∀ x t₁ H Q,
  H ==> Q (val_fun x t₁) →
  triple (trm_fun x t₁) H Q.
Proof using. introv M Hs. applys* eval_fun. Qed.

Lemma triple_fix : ∀ f x t₁ H Q,
  H ==> Q (val_fix f x t₁) →
  triple (trm_fix f x t₁) H Q.
Proof using. introv M Hs. applys* eval_fix. Qed.

Lemma triple_seq : ∀ t₁ t₂ H Q H₁,
  triple t₁ H (fun v ⇒ H₁) →
  triple t₂ H₁ Q →
  triple (trm_seq t₁ t₂) H Q.
Proof using. introv M₁ M₂ Hs. applys* eval_seq. Qed.

Lemma triple_let : ∀ x t₁ t₂ Q₁ H Q,
  triple t₁ H Q₁ →
  (∀ v₁, triple (subst x v₁ t₂) (Q₁ v₁) Q) →
  triple (trm_let x t₁ t₂) H Q.
Proof using. introv M₁ M₂ Hs. applys* eval_let. Qed.

Lemma triple_let_val : ∀ x v₁ t₂ H Q,
  triple (subst x v₁ t₂) H Q →
  triple (trm_let x v₁ t₂) H Q.
Proof using.
  introv M. applys triple_let (fun v ⇒ \[v = v₁] \* H).
  { applys triple_val. xsimpl*. }
  { intros v. applys triple_hpure. intros →. applys M. }
Qed.

Lemma triple_if : ∀ (b:bool) t₁ t₂ H Q,
  triple (if b then t₁ else t₂) H Q →
  triple (trm_if b t₁ t₂) H Q.
Proof using. introv M Hs. applys* eval_if. Qed.

Lemma triple_app_fun : ∀ x v₁ v₂ t₁ H Q,
  v₁ = val_fun x t₁ →
  triple (subst x v₂ t₁) H Q →
  triple (trm_app v₁ v₂) H Q.
Proof using. introv E M Hs. applys* eval_app_fun. Qed.

Lemma triple_app_fun_direct : ∀ x v₂ t₁ H Q,
  triple (subst x v₂ t₁) H Q →
  triple (trm_app (val_fun x t₁) v₂) H Q.
Proof using. introv M. applys* triple_app_fun. Qed.

Lemma triple_app_fix : ∀ v₁ v₂ f x t₁ H Q,
  v₁ = val_fix f x t₁ →
  triple (subst x v₂ (subst f v₁ t₁)) H Q →
  triple (trm_app v₁ v₂) H Q.
Proof using. introv E M Hs. applys* eval_app_fix. Qed.

Lemma triple_app_fix_direct : ∀ v₂ f x t₁ H Q,
  f ≠ x →
  triple (subst x v₂ (subst f (val_fix f x t₁) t₁)) H Q →
  triple (trm_app (val_fix f x t₁) v₂) H Q.
Proof using. introv N M. applys* triple_app_fix. Qed.
```

## 힙을 조작하는 기본 연산에 대한 규칙
%%%
tag := "LibSepReference-lab510"
number := false
%%%

```coq (links := 76)
Lemma triple_ref : ∀ v,
  triple (val_ref v)
    \[]
    (fun r ⇒ \∃ p, \[r = val_loc p] \* p ~~> v).
Proof using.
  intros. intros s₁ K. applys eval_ref. intros p D.
  lets ->: hempty_inv K. rewrite Fmap.update_empty.
  applys hexists_intro p. rewrite hstar_hpure_l. split*.
  applys hsingle_intro.
Qed.

Lemma triple_get : ∀ v p,
  triple (val_get p)
    (p ~~> v)
    (fun r ⇒ \[r = v] \* (p ~~> v)).
Proof using.
  intros. intros s K. lets ->: hsingle_inv K.
  applys eval_get.
  { applys* Fmap.indom_single. }
  { rewrite hstar_hpure_l. split*. rewrite* Fmap.read_single. }
Qed.

Lemma triple_set : ∀ w p v,
  triple (val_set (val_loc p) v)
    (p ~~> w)
    (fun r ⇒ \[r = val_unit] \* (p ~~> v)).
Proof using.
  intros. intros s₁ K. lets ->: hsingle_inv K. lets Hp: indom_single p v.
  applys eval_set.
  { applys* Fmap.indom_single. }
  { rewrite hstar_hpure_l. split*. rewrite Fmap.update_single. applys hsingle_intro. }
Qed.

Lemma triple_free' : ∀ p v,
  triple (val_free (val_loc p))
    (p ~~> v)
    (fun r ⇒ \[r = val_unit]).
Proof using.
  intros. intros s₁ K. lets ->: hsingle_inv K. lets Hp: indom_single p v.
  applys eval_free.
  { applys* Fmap.indom_single. }
  { rewrite* Fmap.remove_single. applys* hpure_intro. }
Qed.

Lemma triple_free : ∀ p v,
  triple (val_free (val_loc p))
    (p ~~> v)
    (fun r ⇒ \[]).
Proof using. intros. applys triple_conseq triple_free'; xsimpl*. Qed.
```

## 그 밖의 기본 연산에 대한 규칙
%%%
tag := "LibSepReference-lab511"
number := false
%%%

```coq (links := 77)
Lemma triple_unop' : ∀ op v₁ (P:val→Prop) Q, (* 폐기 예정? *)
  evalunop op v₁ P →
  (∀ v, P v → Q v Fmap.empty) → (* purepostin heap_empty P Q ->*)
  triple (op v₁) \[] Q.
Proof using.
  introv M R Hs. lets ->: hempty_inv Hs. applys eval_unop M. hnfs*.
Qed.

Lemma triple_binop' : ∀ op v₁ v₂ (P:val→Prop) Q, (* 폐기 예정? *)
  evalbinop op v₁ v₂ P →
  (∀ v, P v → Q v Fmap.empty) →
  triple (op v₁ v₂) \[] Q.
Proof using.
  introv M R Hs. lets ->: hempty_inv Hs. applys eval_binop M. hnfs*.
Qed.

Lemma triple_unop : ∀ op v₁ (P:val→Prop),
  evalunop op v₁ P →
  triple (op v₁) \[] (fun r ⇒ \[P r]).
Proof using.
  introv M Hs. lets ->: hempty_inv Hs.
  applys eval_conseq (fun v s ⇒ P v ∧ s = Fmap.empty).
  { applys* eval_unop M. hnfs*. }
  { intros v s (?&->). applys* hpure_intro. }
Qed.

Lemma triple_binop : ∀ op v₁ v₂ (P:val→Prop),
  evalbinop op v₁ v₂ P →
  triple (op v₁ v₂) \[] (fun r ⇒ \[P r]).
Proof using.
  introv M Hs. lets ->: hempty_inv Hs.
  applys eval_conseq (fun v s ⇒ P v ∧ s = Fmap.empty).
  { applys* eval_binop M. hnfs*. }
  { intros v s (?&->). applys* hpure_intro. }
Qed.

Lemma triple_add : ∀ n₁ n₂,
  triple (val_add n₁ n₂)
    \[]
    (fun r ⇒ \[r = val_int (n₁ + n₂)]).
Proof using. intros. applys* triple_binop. applys* evalbinop_add. Qed.

Lemma triple_div : ∀ n₁ n₂,
  n₂ ≠ 0 →
  triple (val_div n₁ n₂)
    \[]
    (fun r ⇒ \[r = val_int (Z.quot n₁ n₂)]).
Proof using. intros. applys* triple_binop. applys* evalbinop_div. Qed.

Lemma triple_rand : ∀ n,
  n > 0 →
  triple (val_rand n)
    \[]
    (fun r ⇒ \[∃ n₁, r = val_int n₁ ∧ 0 ≤ n₁ < n]).
Proof using. intros. applys* triple_unop. applys* evalunop_rand. Qed.

Lemma triple_neg : ∀ (b₁:bool),
  triple (val_neg b₁)
    \[]
    (fun r ⇒ \[r = val_bool (neg b₁)]).
Proof using. intros. applys* triple_unop. applys* evalunop_neg. Qed.

Lemma triple_opp : ∀ n₁,
  triple (val_opp n₁)
    \[]
    (fun r ⇒ \[r = val_int (- n₁)]).
Proof using. intros. applys* triple_unop. applys* evalunop_opp. Qed.

Lemma triple_eq : ∀ v₁ v₂,
  triple (val_eq v₁ v₂)
    \[]
    (fun r ⇒ \[r = isTrue (v₁ = v₂)]).
Proof using. intros. applys* triple_binop. applys evalbinop_eq. Qed.

Lemma triple_neq : ∀ v₁ v₂,
  triple (val_neq v₁ v₂)
    \[]
    (fun r ⇒ \[r = isTrue (v₁ ≠ v₂)]).
Proof using. intros. applys* triple_binop. applys evalbinop_neq. Qed.

Lemma triple_sub : ∀ n₁ n₂,
  triple (val_sub n₁ n₂)
    \[]
    (fun r ⇒ \[r = val_int (n₁ - n₂)]).
Proof using. intros. applys* triple_binop. applys* evalbinop_sub. Qed.

Lemma triple_mul : ∀ n₁ n₂,
  triple (val_mul n₁ n₂)
    \[]
    (fun r ⇒ \[r = val_int (n₁ * n₂)]).
Proof using. intros. applys* triple_binop. applys* evalbinop_mul. Qed.

Lemma triple_mod : ∀ n₁ n₂,
  n₂ ≠ 0 →
  triple (val_mod n₁ n₂)
    \[]
    (fun r ⇒ \[r = val_int (Z.rem n₁ n₂)]).
Proof using. intros. applys* triple_binop. applys* evalbinop_mod. Qed.

Lemma triple_le : ∀ n₁ n₂,
  triple (val_le n₁ n₂)
    \[]
    (fun r ⇒ \[r = isTrue (n₁ ≤ n₂)]).
Proof using. intros. applys* triple_binop. applys* evalbinop_le. Qed.

Lemma triple_lt : ∀ n₁ n₂,
  triple (val_lt n₁ n₂)
    \[]
    (fun r ⇒ \[r = isTrue (n₁ < n₂)]).
Proof using. intros. applys* triple_binop. applys* evalbinop_lt. Qed.

Lemma triple_ge : ∀ n₁ n₂,
  triple (val_ge n₁ n₂)
    \[]
    (fun r ⇒ \[r = isTrue (n₁ ≥ n₂)]).
Proof using. intros. applys* triple_binop. applys* evalbinop_ge. Qed.

Lemma triple_gt : ∀ n₁ n₂,
  triple (val_gt n₁ n₂)
    \[]
    (fun r ⇒ \[r = isTrue (n₁ > n₂)]).
Proof using. intros. applys* triple_binop. applys* evalbinop_gt. Qed.

Lemma triple_ptr_add : ∀ p n,
  p + n ≥ 0 →
  triple (val_ptr_add p n)
    \[]
    (fun r ⇒ \[r = val_loc (abs (p + n))]).
Proof using.
  intros. applys* triple_binop. applys* evalbinop_ptr_add.
  { rewrite¬abs_nonneg. }
Qed.

Lemma triple_ptr_add_nat : ∀ p (f:nat),
  triple (val_ptr_add p f)
    \[]
    (fun r ⇒ \[r = val_loc (p+f)%nat]).
Proof using.
  intros. applys triple_conseq triple_ptr_add. { math. } { xsimpl. }
  { xsimpl. intros. subst. fequals.
    applys eq_nat_of_eq_int. rewrite abs_nonneg; math. }
Qed.
```

### `wp`에 대한 구조 규칙
%%%
tag := "LibSepReference-lab512"
number := false
%%%

`wp`의 정의

```coq (links := 78)
Definition wp (t:trm) (Q:val→hprop) : hprop :=
  fun s ⇒ eval s t Q.
```

`wp`와 `triple`의 동치

```coq (links := 79)
Lemma wp_equiv : ∀ t H Q,
  (H ==> wp t Q) ↔ (triple t H Q).
Proof using. intros. unfold wp, triple. iff*. Qed.
```

`wp`에 대한 귀결 규칙.

```coq (links := 80)
Lemma wp_conseq : ∀ t Q₁ Q₂,
  Q₁ ===> Q₂ →
  wp t Q₁ ==> wp t Q₂.
Proof using. unfold wp. introv M. intros s Hs. applys* eval_conseq. Qed.
```

`wp`에 대한 프레임 규칙.

```coq (links := 81)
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

분기 프레임 규칙(ramified frame rule)을 비롯한 따름정리들.

```coq (links := 82)
Lemma wp_ramified : ∀ t Q₁ Q₂,
  (wp t Q₁) \* (Q₁ \−−∗ Q₂) ==> (wp t Q₂).
Proof using.
  intros. applys himpl_trans.
  { applys wp_frame. }
  { applys wp_conseq. xsimpl. }
Qed.

Lemma wp_conseq_frame : ∀ t H Q₁ Q₂,
  Q₁ \*+ H ===> Q₂ →
  (wp t Q₁) \* H ==> (wp t Q₂).
Proof using.
  introv M. rewrite <- qwand_equiv in M. xchange M. applys wp_ramified.
Qed.

Lemma wp_ramified_trans : ∀ t H Q₁ Q₂,
  H ==> (wp t Q₁) \* (Q₁ \−−∗ Q₂) →
  H ==> (wp t Q₂).
Proof using. introv M. xchange M. applys wp_ramified. Qed.
```

### 항에 대한 최약 사전 조건 스타일의 추론 규칙
%%%
tag := "LibSepReference-lab513"
number := false
%%%

```coq (links := 83)
Lemma wp_eval_like : ∀ t₁ t₂ Q,
  eval_like t₁ t₂ →
  wp t₁ Q ==> wp t₂ Q.
Proof using. introv E Hs. applys* E Hs. Qed.

Lemma wp_val : ∀ v Q,
  Q v ==> wp (trm_val v) Q.
Proof using. unfold wp. intros. intros h K. applys* eval_val. Qed.

Lemma wp_fun : ∀ x t Q,
  Q (val_fun x t) ==> wp (trm_fun x t) Q.
Proof using. unfold wp. intros. intros h K. applys* eval_fun. Qed.

Lemma wp_fix : ∀ f x t Q,
  Q (val_fix f x t) ==> wp (trm_fix f x t) Q.
Proof using. unfold wp. intros. intros h K. applys* eval_fix. Qed.

Lemma wp_app_fun : ∀ x v₁ v₂ t₁ Q,
  v₁ = val_fun x t₁ →
  wp (subst x v₂ t₁) Q ==> wp (trm_app v₁ v₂) Q.
Proof using. unfold wp. intros. intros h K. applys* eval_app_fun. Qed.

Lemma wp_app_fix : ∀ f x v₁ v₂ t₁ Q,
  v₁ = val_fix f x t₁ →
  wp (subst x v₂ (subst f v₁ t₁)) Q ==> wp (trm_app v₁ v₂) Q.
Proof using. unfold wp. intros. intros h K. applys* eval_app_fix. Qed.

Lemma wp_seq : ∀ t₁ t₂ Q,
  wp t₁ (fun r ⇒ wp t₂ Q) ==> wp (trm_seq t₁ t₂) Q.
Proof using. unfold wp. intros. intros h K. applys* eval_seq. Qed.

Lemma wp_let : ∀ x t₁ t₂ Q,
  wp t₁ (fun v ⇒ wp (subst x v t₂) Q) ==> wp (trm_let x t₁ t₂) Q.
Proof using. unfold wp. intros. intros h K. applys* eval_let. Qed.

Lemma wp_if : ∀ b t₁ t₂ Q,
  wp (if b then t₁ else t₂) Q ==> wp (trm_if b t₁ t₂) Q.
Proof using. unfold wp. intros. intros h K. applys* eval_if. Qed.

Lemma wp_if_case : ∀ b t₁ t₂ Q,
  (if b then wp t₁ Q else wp t₂ Q) ==> wp (trm_if b t₁ t₂) Q.
Proof using. intros. applys himpl_trans_r wp_if. case_if¬. Qed.
```

# WP 생성기
%%%
tag := "LibSepReference-lab514"
file := "WP-Generator"
number := false
%%%

이 절에서는 "최약 사전 조건 스타일의 특성식 생성기"를 정의합니다. 이 기술은 (원래 CFML 1.0에서 개발된) "특성식" 기법을 최약 사전 조건을 만들어 내도록 응용한 것입니다. (wp 스타일에서는 특성식 자체도, 그것을 다루는 일도, 그 정확성 증명도 더 간단합니다.)

이 절의 목표는 `wpgen` `t` `Q`가 `wp` `t` `Q`를 함축하도록, `t`의 구조에 대해 재귀적으로 함수 `wpgen` `t`를 정의하는 것입니다. 의미론적으로 정의되는 `wp` `t` `Q`와 달리, `wpgen` `t` `Q`는 `t`의 구문을 따라 정의됩니다.

기술적으로는, 바인딩의 리스트 `E`에 대해 `wpgen` `E` `t`를 정의하여 `wp` `(isubst` `E` `t)`를 함축하는 식을 계산합니다. 여기서 `isubst` `E` `t`는 `E`의 바인딩들을 `t` 안에 반복해서 치환한 것을 나타냅니다.

## 바인딩의 리스트로서의 문맥 정의
%%%
tag := "LibSepReference-lab515"
number := false
%%%

구조적으로 재귀적이면서 비교적 효율적인 특성식 생성기를 정의하려면 문맥을 도입해야 합니다. 문맥은 본질적으로 치환을 지연시켜 적용하는 역할을 합니다.

```coq
Open Scope liblist_scope.
```

문맥은 변수에서 값으로 가는 연관 리스트입니다.

```coq (links := 84)
Definition ctx : Type := list (var*val).
```

`lookup` `x` `E`는 `x`가 값 `v`에 바인딩되어 있으면 `Some` `v`를, 그렇지 않으면 `None`을 반환합니다.

```coq (links := 85)
Fixpoint lookup (x:var) (E:ctx) : option val :=
  match E with
  | nil ⇒ None
  | (y,v)::E₁ ⇒ if var_eq x y
                   then Some v
                   else lookup x E₁
  end.
```

`rem` `x` `E`는 `E`에서 `x`에 대한 바인딩들을 제거한 것을 나타냅니다.

```coq (links := 86)
Fixpoint rem (x:var) (E:ctx) : ctx :=
  match E with
  | nil ⇒ nil
  | (y,v)::E₁ ⇒
      let E₁' := rem x E₁ in
      if var_eq x y then E₁' else (y,v)::E₁'
  end.
```

`ctx_disjoint` `E₁` `E₂`는 두 문맥의 정의역이 서로소임을 단언합니다.

```coq (links := 87)
Definition ctx_disjoint (E₁ E₂:ctx) : Prop :=
  ∀ x v₁ v₂, lookup x E₁ = Some v₁ → lookup x E₂ = Some v₂ → False.
```

`ctx_equiv` `E₁` `E₂`는 두 문맥이 같은 키를 같은 값에 바인딩함을 단언합니다.

```coq (links := 88)
Definition ctx_equiv (E₁ E₂:ctx) : Prop :=
  ∀ x, lookup x E₁ = lookup x E₂.
```

다음은 문맥 연산의 기본 성질들입니다.

```coq (links := 89)
Section CtxOps.

Lemma lookup_app : ∀ E₁ E₂ x,
  lookup x (E₁ ++ E₂) = match lookup x E₁ with
                         | None ⇒ lookup x E₂
                         | Some v ⇒ Some v
                         end.
Proof using.
  introv. induction E₁ as [|(y,w) E₁']; rew_list; simpl; intros.
  { auto. } { case_var¬. }
Qed.

Lemma lookup_rem : ∀ x y E,
  lookup x (rem y E) = If x = y then None else lookup x E.
Proof using.
  intros. induction E as [|(z,v) E'].
  { simpl. case_var¬. }
  { simpl. case_var~; simpl; case_var¬. }
Qed.

Lemma rem_app : ∀ x E₁ E₂,
  rem x (E₁ ++ E₂) = rem x E₁ ++ rem x E₂.
Proof using.
  intros. induction E₁ as [|(y,w) E₁']; rew_list; simpl. { auto. }
  { case_var¬. { rew_list. fequals. } }
Qed.

Lemma ctx_equiv_rem : ∀ x E₁ E₂,
  ctx_equiv E₁ E₂ →
  ctx_equiv (rem x E₁) (rem x E₂).
Proof using.
  introv M. unfolds ctx_equiv. intros y.
  do 2 rewrite lookup_rem. case_var¬.
Qed.

Lemma ctx_disjoint_rem : ∀ x E₁ E₂,
  ctx_disjoint E₁ E₂ →
  ctx_disjoint (rem x E₁) (rem x E₂).
Proof using.
  introv D. intros y v₁ v₂ K₁ K₂. rewrite lookup_rem in *.
  case_var¬. applys* D K₁ K₂.
Qed.

Lemma ctx_disjoint_equiv_app : ∀ E₁ E₂,
  ctx_disjoint E₁ E₂ →
  ctx_equiv (E₁ ++ E₂) (E₂ ++ E₁).
Proof using.
  introv D. intros x. do 2 rewrite¬lookup_app.
  case_eq (lookup x E₁); case_eq (lookup x E₂); auto.
  { intros v₂ K₂ v₁ K₁. false* D. }
Qed.

End CtxOps.
```

## 다중 치환
%%%
tag := "LibSepReference-lab516"
number := false
%%%

### 다중 치환의 정의
%%%
tag := "LibSepReference-lab517"
number := false
%%%

특성식 생성기의 명세는 바인딩의 리스트를 항 안에 치환하는 다중 치환 함수를 써서 표현됩니다.

```coq (links := 90)
Fixpoint isubst (E:ctx) (t:trm) : trm :=
  match t with
  | trm_val v ⇒
       v
  | trm_var x ⇒
       match lookup x E with
       | None ⇒ t
       | Some v ⇒ v
       end
  | trm_fun x t₁ ⇒
       trm_fun x (isubst (rem x E) t₁)
  | trm_fix f x t₁ ⇒
       trm_fix f x (isubst (rem x (rem f E)) t₁)
  | trm_if t₀ t₁ t₂ ⇒
       trm_if (isubst E t₀) (isubst E t₁) (isubst E t₂)
  | trm_seq t₁ t₂ ⇒
       trm_seq (isubst E t₁) (isubst E t₂)
  | trm_let x t₁ t₂ ⇒
       trm_let x (isubst E t₁) (isubst (rem x E) t₂)
  | trm_app t₁ t₂ ⇒
       trm_app (isubst E t₁) (isubst E t₂)
  end.
```

### 다중 치환의 성질
%%%
tag := "LibSepReference-lab518"
number := false
%%%

이 절 전체의 목표는 오로지 다음을 단언하는 `isubst_nil`과 `isubst_rem`를 확립하는 것입니다.

```coq
    isubst nil t = t
and
    isubst ((x,v)::E) t = subst x v (isubst (rem x E) t)
```

`isubst_nil`은 빈 치환이 항등 치환임을 말해 줍니다.

```coq (links := 91)
Lemma isubst_nil : ∀ t,
  isubst nil t = t.
Proof using. intros t. induction t; simpl; fequals. Qed.
```

`subst_eq_isubst_one`은 `subst`와 `isubst`를 연결합니다.

```coq (links := 92)
Lemma subst_eq_isubst_one : ∀ x v t,
  subst x v t = isubst ((x,v)::nil) t.
Proof using.
  intros. induction t; simpl.
  { fequals. }
  { case_var¬. }
  { fequals. case_var¬. { rewrite¬isubst_nil. } }
  { fequals. case_var; try case_var; simpl; try case_var; try rewrite isubst_nil; auto. }
  { fequals*. }
  { fequals*. }
  { fequals*. case_var¬. { rewrite¬isubst_nil. } }
  { fequals*. }
Qed.
```

다음 보조정리는 동치인 문맥이 `isubst`에 대해 같은 결과를 낸다는 것을 보여 줍니다.

```coq (links := 93)
Lemma isubst_ctx_equiv : ∀ t E₁ E₂,
  ctx_equiv E₁ E₂ →
  isubst E₁ t = isubst E₂ t.
Proof using.
  hint ctx_equiv_rem.
  intros t. induction t; introv EQ; simpl; fequals¬.
  { rewrite¬EQ. }
Qed.
```

`isubst_app`은 `isubst`가 이어 붙이기에 대해 분배됨을 단언합니다.

```coq (links := 94)
Lemma isubst_app : ∀ t E₁ E₂,
  isubst (E₁ ++ E₂) t = isubst E₂ (isubst E₁ t).
Proof using.
  hint ctx_disjoint_rem.
  intros t. induction t; simpl; intros.
  { fequals. }
  { rename v into x. rewrite¬lookup_app.
    case_eq (lookup x E₁); introv K₁; case_eq (lookup x E₂); introv K₂; auto.
    { simpl. rewrite¬K₂. }
    { simpl. rewrite¬K₂. } }
  { fequals. rewrite* rem_app. }
  { fequals. do 2 rewrite* rem_app. }
  { fequals*. }
  { fequals*. }
  { fequals*. { rewrite* rem_app. } }
  { fequals*. }
Qed.
```

`isubst_cons`는 그 따름정리입니다

```coq (links := 95)
Lemma isubst_cons : ∀ x v xvs t,
  isubst ((x,v)::xvs) t = isubst xvs (subst x v t).
Proof using.
  intros. rewrite <- app_cons_one_r. rewrite isubst_app.
  rewrite* <- subst_eq_isubst_one.
Qed.
```

다음 보조정리는 문맥들의 정의역이 서로소이면 치환에서 이어 붙이는 순서가 상관없음을 단언합니다.

```coq (links := 96)
Lemma isubst_app_swap : ∀ t E₁ E₂,
  ctx_disjoint E₁ E₂ →
  isubst (E₁ ++ E₂) t = isubst (E₂ ++ E₁) t.
Proof using.
  introv D. applys isubst_ctx_equiv. applys¬ctx_disjoint_equiv_app.
Qed.
```

이제 목표로 했던 `isubst`의 두 번째 성질을 유도할 준비가 되었습니다.

```coq (links := 97)
Lemma isubst_rem : ∀ x v E t,
  isubst ((x, v)::E) t = subst x v (isubst (rem x E) t).
Proof using.
  intros. rewrite subst_eq_isubst_one. rewrite <- isubst_app.
  rewrite isubst_app_swap.
  { applys isubst_ctx_equiv. intros y. rew_list. simpl. rewrite lookup_rem. case_var¬. }
  { intros y v₁ v₂ K₁ K₂. simpls. rewrite lookup_rem in K₁. case_var. }
Qed.
```

다음으로 `trm_fix`에 유용한 변형을 증명합니다.

```coq (links := 98)
Lemma isubst_rem_2 : ∀ f x vf vx E t,
  isubst ((f,vf)::(x,vx)::E) t = subst x vx (subst f vf (isubst (rem x (rem f E)) t)).
Proof using.
  intros. do 2 rewrite subst_eq_isubst_one. do 2 rewrite <- isubst_app.
  rewrite isubst_app_swap.
  { applys isubst_ctx_equiv. intros y. rew_list. simpl. do 2 rewrite lookup_rem. case_var¬. }
  { intros y v₁ v₂ K₁ K₂. rew_listx in *. simpls. do 2 rewrite lookup_rem in K₁. case_var. }
Qed.
```

## `wpgen`의 정의
%%%
tag := "LibSepReference-lab519"
number := false
%%%

다음은 `wpgen` `E` `t`의 정의입니다. 이 정의는 구조 규칙을 처리하기 위한 `mkstruct`라는 술어와, 항 규칙마다 하나씩 있는 보조 정의에 의존합니다.

### `mkstruct`의 정의
%%%
tag := "LibSepReference-lab520"
number := false
%%%

`formula`가 `wp` `t`와 `wpgen` `t`의 타입을 나타낸다고 합시다.

```coq (links := 99)
Definition formula := (val → hprop) → hprop.

Implicit Type F : formula.
```

`mkstruct` `F`는 식 `F`를 분리 논리의 구조 규칙을 만족하는 식으로 변환합니다. 이 술어 변환기 덕분에 특성식 안에 프레임 규칙(및 다른 구조 규칙)에 대한 지원을 통합할 수 있습니다.

```coq (links := 100)
Definition mkstruct (F:formula) : formula :=
  fun Q ⇒ \∃ Q', F Q' \* (Q' \−−∗ Q).

Lemma mkstruct_ramified : ∀ Q₁ Q₂ F,
  (mkstruct F Q₁) \* (Q₁ \−−∗ Q₂) ==> (mkstruct F Q₂).
Proof using. unfold mkstruct. xsimpl. Qed.

Arguments mkstruct_ramified : clear implicits.

Lemma mkstruct_erase : ∀ Q F,
  F Q ==> mkstruct F Q.
Proof using. unfolds mkstruct. xsimpl. Qed.

Arguments mkstruct_erase : clear implicits.

Lemma mkstruct_conseq : ∀ F Q₁ Q₂,
  Q₁ ===> Q₂ →
  mkstruct F Q₁ ==> mkstruct F Q₂.
Proof using.
  introv WQ. unfolds mkstruct. xpull. intros Q. xsimpl Q. xchanges WQ.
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

### `wpgen`을 위한 보조 정의
%%%
tag := "LibSepReference-lab521"
number := false
%%%

`wpgen`을 위한 보조 정의를 항 구성자마다 하나씩 진술합니다. 간단하게 하기 위해 여기서는 항 `t`가 A-정규형이라고 가정합니다. 그렇지 않으면 생성된 식은 불완전해서, 항 `t`에 대한 삼중쌍을 증명하는 데 쓸모가 없습니다. 참고로 CFML2의 실제 생성기는 A-정규형이 아닌 항도 지원합니다.

```coq (links := 101)
Definition wpgen_fail : formula := fun Q ⇒
  \[False].

Definition wpgen_val (v:val) : formula := fun Q ⇒
  Q v.

Definition wpgen_fun (Fof:val→formula) : formula := fun Q ⇒
  \∀ vf, \[∀ vx Q', Fof vx Q' ==> wp (trm_app vf vx) Q'] \−∗ Q vf.

Definition wpgen_fix (Fof:val→val→formula) : formula := fun Q ⇒
  \∀ vf, \[∀ vx Q', Fof vf vx Q' ==> wp (trm_app vf vx) Q'] \−∗ Q vf.

Definition wpgen_var (E:ctx) (x:var) : formula :=
  match lookup x E with
  | None ⇒ wpgen_fail
  | Some v ⇒ wpgen_val v
  end.

Definition wpgen_seq (F₁ F₂:formula) : formula := fun Q ⇒
  F₁ (fun v ⇒ F₂ Q).

Definition wpgen_let (F₁:formula) (F2of:val→formula) : formula := fun Q ⇒
  F₁ (fun v ⇒ F2of v Q).

Definition wpgen_if (t:trm) (F₁ F₂:formula) : formula := fun Q ⇒
  \∃ (b:bool), \[t = trm_val (val_bool b)] \* (if b then F₁ Q else F₂ Q).

Definition wpgen_if_trm (F₀ F₁ F₂:formula) : formula :=
  wpgen_let F₀ (fun v ⇒ mkstruct (wpgen_if v F₁ F₂)).

Definition wpgen_app (t:trm) : formula := fun Q ⇒
  \∃ H, H \* \[triple t H Q].
```

### `wpgen`의 재귀적 정의
%%%
tag := "LibSepReference-lab522"
number := false
%%%

`wpgen` `E` `t`는 `t`에 대해 구조적으로 재귀적입니다. 이 함수는 값 안으로는 재귀하지 않는다는 점에 유의하세요. 또한 let 바인딩과 함수 경우에서 바인딩을 지나갈 때 문맥 `E`가 확장된다는 점에도 유의하세요.

```coq (links := 102)
Fixpoint wpgen (E:ctx) (t:trm) : formula :=
  mkstruct match t with
  | trm_val v ⇒ wpgen_val v
  | trm_var x ⇒ wpgen_var E x
  | trm_fun x t₁ ⇒ wpgen_fun (fun v ⇒ wpgen ((x,v)::E) t₁)
  | trm_fix f x t₁ ⇒ wpgen_fix (fun vf v ⇒ wpgen ((f,vf)::(x,v)::E) t₁)
  | trm_if t₀ t₁ t₂ ⇒ wpgen_if (isubst E t₀) (wpgen E t₁) (wpgen E t₂)
  | trm_seq t₁ t₂ ⇒ wpgen_seq (wpgen E t₁) (wpgen E t₂)
  | trm_let x t₁ t₂ ⇒ wpgen_let (wpgen E t₁) (fun v ⇒ wpgen ((x,v)::E) t₂)
  | trm_app t₁ t₂ ⇒ wpgen_app (isubst E t)
  end.
```

### `wpgen`의 건전성
%%%
tag := "LibSepReference-lab523"
number := false
%%%

`formula_sound` `t` `F`는 모든 `Q`에 대해 분리 논리 판단 `triple` `(F` `Q)` `t` `Q`가 타당함을 단언합니다. 다시 말해, `F`가 `wp` `t`보다 강한 식이라는 것을 말합니다.

우리가 궁극적으로 관심을 두는 건전성 정리는 모든 `E`와 `t`에 대해 `formula_sound` `(isubst` `E` `t)` `(wpgen` `E` `t)`가 성립함을 단언합니다.

```coq (links := 103)
Definition formula_sound (t:trm) (F:formula) : Prop :=
  ∀ Q, F Q ==> wp t Q.

Lemma wp_sound : ∀ t,
  formula_sound t (wp t).
Proof using. intros. intros Q. applys himpl_refl. Qed.
```

`mkstruct`에 대한 건전성 보조정리 하나.

```coq (links := 104)
Lemma mkstruct_wp : ∀ t,
  mkstruct (wp t) = (wp t).
Proof using.
  intros. applys fun_ext_1. intros Q. applys himpl_antisym.
  { unfold mkstruct. xpull. intros Q'. applys wp_ramified. }
  { applys mkstruct_erase. }
Qed.

Lemma mkstruct_sound : ∀ t F,
  formula_sound t F →
  formula_sound t (mkstruct F).
Proof using.
  introv M. unfolds formula_sound. intros Q'.
  rewrite <- mkstruct_wp. applys* mkstruct_monotone M.
Qed.
```

항 구성자마다 하나씩 있는 건전성 보조정리.

```coq (links := 105)
Lemma wpgen_fail_sound : ∀ t,
  formula_sound t wpgen_fail.
Proof using. intros. intros Q. unfold wpgen_fail. xpull. Qed.

Lemma wpgen_val_sound : ∀ v,
  formula_sound (trm_val v) (wpgen_val v).
Proof using. intros. intros Q. unfolds wpgen_val. applys wp_val. Qed.

Lemma wpgen_fun_sound : ∀ x t₁ Fof,
  (∀ vx, formula_sound (subst x vx t₁) (Fof vx)) →
  formula_sound (trm_fun x t₁) (wpgen_fun Fof).
Proof using.
  introv M. intros Q. unfolds wpgen_fun. applys himpl_hforall_l (val_fun x t₁).
  xchange hwand_hpure_l.
  { intros. applys himpl_trans_r. { applys* wp_app_fun. } { applys* M. } }
  { applys wp_fun. }
Qed.

Lemma wpgen_fix_sound : ∀ f x t₁ Fof,
  (∀ vf vx, formula_sound (subst x vx (subst f vf t₁)) (Fof vf vx)) →
  formula_sound (trm_fix f x t₁) (wpgen_fix Fof).
Proof using.
  introv M. intros Q. unfolds wpgen_fix.
  applys himpl_hforall_l (val_fix f x t₁). xchange hwand_hpure_l.
  { intros. applys himpl_trans_r. { applys* wp_app_fix. } { applys* M. } }
  { applys wp_fix. }
Qed.

Lemma wpgen_seq_sound : ∀ F₁ F₂ t₁ t₂,
  formula_sound t₁ F₁ →
  formula_sound t₂ F₂ →
  formula_sound (trm_seq t₁ t₂) (wpgen_seq F₁ F₂).
Proof using.
  introv S₁ S₂. intros Q. unfolds wpgen_seq. applys himpl_trans_r wp_seq.
  applys himpl_trans S₁. applys wp_conseq. intros v. applys S₂.
Qed.

Lemma wpgen_let_sound : ∀ F₁ F2of x t₁ t₂,
  formula_sound t₁ F₁ →
  (∀ v, formula_sound (subst x v t₂) (F2of v)) →
  formula_sound (trm_let x t₁ t₂) (wpgen_let F₁ F2of).
Proof using.
  introv S₁ S₂. intros Q. unfolds wpgen_let. applys himpl_trans_r wp_let.
  applys himpl_trans S₁. applys wp_conseq. intros v. applys S₂.
Qed.

Lemma wpgen_if_sound : ∀ F₁ F₂ t₀ t₁ t₂,
  formula_sound t₁ F₁ →
  formula_sound t₂ F₂ →
  formula_sound (trm_if t₀ t₁ t₂) (wpgen_if t₀ F₁ F₂).
Proof using.
  introv S₁ S₂. intros Q. unfold wpgen_if. xpull. intros b →.
  applys himpl_trans_r wp_if. case_if. { applys S₁. } { applys S₂. }
Qed.

Lemma wpgen_app_sound : ∀ t,
  formula_sound t (wpgen_app t).
Proof using.
  intros t Q. unfold wpgen_app. xpull. intros H M. rewrite wp_equiv. apply M.
Qed.
```

건전성 정리에 대한 주된 귀납적 증명.

```coq (links := 106)
Lemma wpgen_sound : ∀ E t,
  formula_sound (isubst E t) (wpgen E t).
Proof using.
  intros. gen E. induction t; intros; simpl;
   try applys mkstruct_sound.
  { applys wpgen_val_sound. }
  { rename v into x. unfold wpgen_var. case_eq (lookup x E).
    { intros v EQ. applys wpgen_val_sound. }
    { intros N. applys wpgen_fail_sound. } }
  { applys wpgen_fun_sound.
    { intros vx. rewrite* <- isubst_rem. } }
  { applys* wpgen_fix_sound.
    { fold isubst. intros vf vx. rewrite* <- isubst_rem_2. } }
  { applys wpgen_app_sound. }
  { applys* wpgen_seq_sound. }
  { rename v into x. applys* wpgen_let_sound.
    { intros v. rewrite* <- isubst_rem. } }
  { applys* wpgen_if_sound. }
Qed.

Lemma himpl_wpgen_wp : ∀ t Q,
  wpgen nil t Q ==> wp t Q.
Proof using.
  introv M. lets N: (wpgen_sound nil t). rewrite isubst_nil in N. applys* N.
Qed.
```

닫힌 항에 대한 최종 정리.

```coq (links := 107)
Lemma triple_of_wpgen : ∀ t H Q,
  H ==> wpgen nil t Q →
  triple t H Q.
Proof using.
  introv M. rewrite <- wp_equiv. xchange M. applys himpl_wpgen_wp.
Qed.
```

# 실용적인 증명
%%%
tag := "LibSepReference-lab524"
file := "Practical-Proofs"
number := false
%%%

이 마지막 절에서는 간결한 증명 스크립트로 실제 검증을 수행하는 데 필요한 보조정리와 택틱을 갖추는 기법을 보여 줍니다.

## `wpgen` 식을 다루는 택틱을 위한 보조정리
%%%
tag := "LibSepReference-lab525"
number := false
%%%

```coq (links := 108)
Lemma xstruct_lemma : ∀ F H Q,
  H ==> F Q →
  H ==> mkstruct F Q.
Proof using. introv M. xchange M. applys mkstruct_erase. Qed.

Lemma xval_lemma : ∀ v H Q,
  H ==> Q v →
  H ==> wpgen_val v Q.
Proof using. introv M. applys M. Qed.

Lemma xlet_lemma : ∀ H F₁ F2of Q,
  H ==> F₁ (fun v ⇒ F2of v Q) →
  H ==> wpgen_let F₁ F2of Q.
Proof using. introv M. xchange M. Qed.

Lemma xseq_lemma : ∀ H F₁ F₂ Q,
  H ==> F₁ (fun v ⇒ F₂ Q) →
  H ==> wpgen_seq F₁ F₂ Q.
Proof using. introv M. xchange M. Qed.

Lemma xif_lemma : ∀ b H F₁ F₂ Q,
  (b = true → H ==> F₁ Q) →
  (b = false → H ==> F₂ Q) →
  H ==> wpgen_if b F₁ F₂ Q.
Proof using. introv M₁ M₂. unfold wpgen_if. xsimpl* b. case_if*. Qed.

Lemma xapp_lemma : ∀ t Q₁ H₁ H Q,
  triple t H₁ Q₁ →
  H ==> H₁ \* (Q₁ \−−∗ protect Q) →
  H ==> wpgen_app t Q.
Proof using.
  introv M W. unfold wpgen_app. xsimpl.
  applys triple_ramified_frame M. applys W.
Qed.

Lemma xfun_spec_lemma : ∀ (S:val→Prop) H Q Fof,
  (∀ vf,
    (∀ vx H' Q', (H' ==> Fof vx Q') → triple (trm_app vf vx) H' Q') →
    S vf) →
  (∀ vf, S vf → (H ==> Q vf)) →
  H ==> wpgen_fun Fof Q.
Proof using.
  introv M₁ M₂. unfold wpgen_fun. xsimpl. intros vf N.
  applys M₂. applys M₁. introv K. rewrite <- wp_equiv. xchange K. applys N.
Qed.

Lemma xfun_nospec_lemma : ∀ H Q Fof,
  (∀ vf,
     (∀ vx H' Q', (H' ==> Fof vx Q') → triple (trm_app vf vx) H' Q') →
     (H ==> Q vf)) →
  H ==> wpgen_fun Fof Q.
Proof using.
  introv M. unfold wpgen_fun. xsimpl. intros vf N. applys M.
  introv K. rewrite <- wp_equiv. xchange K. applys N.
Qed.

Lemma xfix_spec_lemma : ∀ (S:val→Prop) H Q Fof,
  (∀ vf,
    (∀ vx H' Q', (H' ==> Fof vf vx Q') → triple (trm_app vf vx) H' Q') →
    S vf) →
  (∀ vf, S vf → (H ==> Q vf)) →
  H ==> wpgen_fix Fof Q.
Proof using.
  introv M₁ M₂. unfold wpgen_fix. xsimpl. intros vf N.
  applys M₂. applys M₁. introv K. rewrite <- wp_equiv. xchange K. applys N.
Qed.

Lemma xfix_nospec_lemma : ∀ H Q Fof,
  (∀ vf,
     (∀ vx H' Q', (H' ==> Fof vf vx Q') → triple (trm_app vf vx) H' Q') →
     (H ==> Q vf)) →
  H ==> wpgen_fix Fof Q.
Proof using.
  introv M. unfold wpgen_fix. xsimpl. intros vf N. applys M.
  introv K. rewrite <- wp_equiv. xchange K. applys N.
Qed.

Lemma xwp_lemma_fun : ∀ v₁ v₂ x t H Q,
  v₁ = val_fun x t →
  H ==> wpgen ((x,v₂)::nil) t Q →
  triple (trm_app v₁ v₂) H Q.
Proof using.
  introv M₁ M₂. rewrite <- wp_equiv. xchange M₂.
  xchange (>> wpgen_sound ((x,v₂)::nil) t Q).
  rewrite <- subst_eq_isubst_one. applys* wp_app_fun.
Qed.

Lemma xwp_lemma_fix : ∀ v₁ v₂ f x t H Q,
  v₁ = val_fix f x t →
  f ≠ x →
  H ==> wpgen ((f,v₁)::(x,v₂)::nil) t Q →
  triple (trm_app v₁ v₂) H Q.
Proof using.
  introv M₁ N M₂. rewrite <- wp_equiv. xchange M₂.
  xchange (>> wpgen_sound (((f,v₁)::nil) ++ (x,v₂)::nil) t Q).
  rewrite isubst_app. do 2 rewrite <- subst_eq_isubst_one.
  applys* wp_app_fix.
Qed.

Lemma xtriple_lemma : ∀ t H (Q:val→hprop),
  H ==> mkstruct (wpgen_app t) Q →
  triple t H Q.
Proof using.
  introv M. rewrite <- wp_equiv. xchange M. unfold mkstruct, wpgen_app.
  xpull. intros Q' H' N. rewrite <- wp_equiv in N. xchange N.
  applys wp_ramified.
Qed.
```

## `wpgen` 식을 다루는 택틱
%%%
tag := "LibSepReference-lab526"
number := false
%%%

이 택틱들은 {ref "WPgen"}[WPgen] 장에서 소개합니다.

`xapp`을 위한 힌트 데이터베이스.

```coq
#[global] Hint Resolve triple_get triple_set triple_ref triple_free : triple.

#[global] Hint Resolve triple_add triple_div triple_neg triple_opp triple_eq
   triple_neq triple_sub triple_mul triple_mod triple_le triple_lt
   triple_ge triple_gt triple_ptr_add triple_ptr_add_nat : triple.
```

`xstruct`는 맨 앞의 `mkstruct`를 제거합니다.

```coq (links := 109)
Tactic Notation "xstruct" :=
  applys xstruct_lemma.
```

`xstruct_if_needed`는 맨 앞에 `mkstruct`가 있으면 그것을 제거합니다.

```coq (links := 110)
Tactic Notation "xstruct_if_needed" :=
  try match goal with ⊢ ?H ==> mkstruct ?F ?Q ⇒ xstruct end.

Tactic Notation "xval" :=
  xstruct_if_needed; applys xval_lemma.

Tactic Notation "xlet" :=
  xstruct_if_needed; applys xlet_lemma.

Tactic Notation "xseq" :=
  xstruct_if_needed; applys xseq_lemma.

Tactic Notation "xseq_xlet_if_needed" :=
  try match goal with ⊢ ?H ==> mkstruct ?F ?Q ⇒
  match F with
  | wpgen_seq ?F₁ ?F₂ ⇒ xseq
  | wpgen_let ?F₁ ?F2of ⇒ xlet
  end end.

Tactic Notation "xif" :=
  xseq_xlet_if_needed; xstruct_if_needed;
  applys xif_lemma; rew_bool_eq.
```

`xapp_try_clear_unit_result`는 쓰이지 않는 변수를 정리하는 후처리를 구현합니다.

```coq (links := 111)
Tactic Notation "xapp_try_clear_unit_result" :=
  try match goal with ⊢ val → _ ⇒ intros _ end.

Tactic Notation "xtriple" :=
  intros; applys xtriple_lemma.

Tactic Notation "xtriple_if_needed" :=
  try match goal with ⊢ triple ?t ?H ?Q ⇒ applys xtriple_lemma end.
```

`xapp_simpl`은 택틱 `xapp`의 마지막 단계를 수행합니다. 이 택틱은 마법 지팡이를 상쇄하려 하지 않는 `xsimpl`의 제한된 버전인 `xsimpl_no_cancel_wand` `tt`를 활용합니다.

```coq (links := 112)
Lemma xapp_simpl_lemma : ∀ F H Q,
  H ==> F Q →
  H ==> F Q \* (Q \−−∗ protect Q).
Proof using. introv M. xchange M. unfold protect. xsimpl. Qed.

Tactic Notation "xapp_simpl" :=
  first [ eapply xapp_simpl_lemma (* xfun에서 오는 명세를 처리함 *)
        | xsimpl_no_cancel_wand tt; unfold protect; xapp_try_clear_unit_result ].

Tactic Notation "xapp_pre" :=
  xtriple_if_needed; xseq_xlet_if_needed; xstruct_if_needed.
```

`xapp_nosubst` `E`는 `xapp` `E`의 핵심을 구현합니다. 인자 `E`가 언제나 삼중쌍이라면 `applys` `xapp_lemma` `E;` `xapp_simpl`을 실행하는 것으로 충분할 것입니다. 하지만 `E`는 양화사가 포함된 명세일 수도 있습니다. 이런 양화사들은 먼저 인스턴스화해야 합니다. 이 인스턴스화는 TLC 라이브러리가 제공하는 택틱 `forwards_nounfold_then`을 써서 이루어집니다.

```coq (links := 113)
Tactic Notation "xapp_nosubst" constr(E) :=
  xapp_pre;
  forwards_nounfold_then E ltac:(fun K ⇒ applys xapp_lemma K; xapp_simpl).
```

`xapp_apply_spec`은 인자 없이 호출된 `xapp`의 핵심을 구현합니다. 이 택틱은 명세 삼중쌍을 `triple`이라는 이름의 힌트 데이터베이스에서 찾거나, 문맥에서 귀납 가설을 찾아봄으로써 알아냅니다. 주의 사항: {ref "WPgen"}[WPgen] 장에서 설명했듯이, 여기서 사용하는 `xapp_apply_spec`의 단순한 구현은 명세에 `eauto`로 풀 수 없는 전제가 포함되어 있으면 적용되지 않습니다. 그런 경우에는 명세 `E`를 명시적으로 제공하여 택틱 `xapp` `E`를 호출해야 합니다. CFML 2.0에서는 더 복잡한 `Hint` `Extern` 기법을 써서 이 제약을 극복합니다.

```coq
Tactic Notation "xapp_apply_spec" :=
  first [ solve [ eauto with triple ]
        | match goal with H: _ ⊢ _ ⇒ eapply H end ].
```

`xapp_nosubst_for_records`는 레코드에 대한 `xapp`을 구현하기 위한 자리표시자입니다. 구현은 뒤에서 합니다.

```coq
Ltac xapp_nosubst_for_records tt :=
 fail.
```

`xapp`은 목표가 `H` `==>` `wp` `t` `Q`가 아니라 `triple` `t` `H` `Q`이면 먼저 `xtriple`을 호출합니다.

```coq (links := 114)
Tactic Notation "xapp_nosubst" :=
  xapp_pre;
  first [ applys xapp_lemma; [ xapp_apply_spec | xapp_simpl ]
        | xapp_nosubst_for_records tt ].
```

`xapp_try_subst`는 목표가 다음 꼴인지 검사합니다.

* `∀` `(r:val),` `(r` `=` `...)` `→` `...` 꼴이거나

* `∀` `(r:val),` `∀` `x,` `(r` `=` `...)` `→` `...` 꼴이면

`r`을 치환하여 없앱니다.

```coq (links := 115)
Tactic Notation "xapp_try_subst" :=
  try match goal with
  | ⊢ ∀ (r:val), (r = _) → _ ⇒ intros ? →
  | ⊢ ∀ (r:val), ∀ x, (r = _) → _ ⇒
      let y := fresh x in intros ? y ->; revert y
  end.

Tactic Notation "xapp" constr(E) :=
  xapp_nosubst E; xapp_try_subst.

Tactic Notation "xapp" :=
  xapp_nosubst; xapp_try_subst.

Tactic Notation "xapp_view" :=
  xseq_xlet_if_needed; xstruct_if_needed; applys xapp_lemma.
```

`xapp`은 본질적으로 `xapp_view;` `[` `xapp_apply_spec` `|` `xapp_simpl` `]` 와 동치입니다.

`xfun`은 지역 함수를 처리하며, 인자가 하나인 함수만 다룹니다.

```coq (links := 116)
Tactic Notation "xfun" constr(S) :=
  xseq_xlet_if_needed; xstruct_if_needed;
  first [ applys xfun_spec_lemma S
        | applys xfix_spec_lemma S ].

Tactic Notation "xfun" :=
  xseq_xlet_if_needed; xstruct_if_needed;
  first [ applys xfun_nospec_lemma
        | applys xfix_nospec_lemma ].
```

`xvars`는 `Vars.x` 꼴인 "정의로서의 프로그램 변수"를 펼쳐서 그 밑에 있는 문자열을 드러내고 싶을 때 호출할 수 있습니다.

```coq
Tactic Notation "xvars" :=
  DefinitionsForVariables.libsepvar_unfold.
```

`xwp_simpl`은 함수 `wp`가 제대로 계산되도록 하는 데 쓰이는 `simpl`의 특수화된 버전입니다.

```coq (links := 117)
From Stdlib Require Bool.

Ltac xwp_simpl :=
  xvars;
  cbn beta delta [
     LibListExec.combine List.combine
     wpgen wpgen_var isubst lookup var_eq
     string_dec string_rec string_rect
     sumbool_rec sumbool_rect
     Ascii.ascii_dec Ascii.ascii_rec Ascii.ascii_rect
     Bool.bool_dec bool_rec bool_rect ] iota zeta;
  simpl.
```

`xwp`는 목표에 나타나는 항에 대해 `wpgen`을 평가합니다. 이 `xwp` 구현은 인자 수가 1인 함수만을 위한 것이며, 뒤에서 임의의 인자 수에 대해 개선됩니다.

```coq (links := 118)
Tactic Notation "xwp_arity_one_only" :=
  intros;
  first [ applys xwp_lemma_fun; [ reflexivity | ]
        | applys xwp_lemma_fix; [ reflexivity | ] ];
  xwp_simpl.
```

## `xapp`을 위한 추가 도구
%%%
tag := "LibSepReference-lab527"
number := false
%%%

`xapp*`는 `xapp;` `auto_star`를 편리하게 쓰기 위한 표기법입니다. `xapp*` `E`는 `xapp` `E;` `auto_star`를 편리하게 쓰기 위한 표기법입니다.

```coq
Tactic Notation "xapp" "*" :=
  xapp; auto_star.

Tactic Notation "xapp" "*" constr(E) :=
  xapp E; auto_star.
```

`xapp_debug`는 `xapp` 호출을 디버깅하는 데 도움을 주는 택틱입니다.

```coq (links := 119)
Tactic Notation "xapp_debug" :=
  let step msg := (idtac msg; match goal with ⊢ ?H ⇒ idtac H end) in
  xapp_pre;
  step "============= goal after [xapp_pre] ==============";
  first
  [ applys xapp_lemma;
     [ step "============= triple for [xapp_apply_spec] ==============";
       first [ xapp_apply_spec; fail 1
             | idtac "=====================================================";
               idtac "===> [xapp_apply_spec] failed!";
               idtac "===> [eauto with triple] could not solve find a specification";
               idtac "===> try [xapp_view. eapply myspec.] or [xapp myspec]. ";
               idtac "===> if side-conditions are not solved by [eauto], [xapp] won't work."]
     | idtac ]
  | applys xapp_lemma;
    [ xapp_apply_spec
    | step "============= entailment for [xapp_simpl] ==============";
       xapp_simpl  ] ].
```

## 삼중쌍과 `wpgen`을 위한 표기법
%%%
tag := "LibSepReference-lab528"
number := false
%%%

```coq
Declare Scope wp_scope.
```

`wpgen`에서 생겨나는 증명 의무를 출력하기 위한 표기법.

```coq (links := 120)
Notation "'PRE' H 'CODE' F 'POST' Q" :=
  (H ==> (mkstruct F) Q)
  (at level 8, H at level 0, F, Q at level 0,
   format "'[v' 'PRE'  H  '/' 'CODE'  F '/' 'POST'  Q ']'") : wp_scope.

Notation "` F" :=
  (mkstruct F)
  (at level 10,
   format "` F") : wp_scope.
```

특성식을 표시하기 위한 사용자 정의 문법.

```coq (links := 121)
Declare Custom Entry wp.

Notation "<[ e ]>" :=
  e
  (at level 0, e custom wp at level 99) : wp_scope.

Notation "` F" :=
  (mkstruct F)
  (in custom wp at level 10,
   format "` F") : wp_scope.

Notation "( x )" :=
  x
  (in custom wp,
   x at level 99) : wp_scope.

Notation "{ x }" :=
  x
  (in custom wp at level 0,
   x constr,
   only parsing) : wp_scope.

Notation "x" :=
  x
  (in custom wp at level 0,
   x constr at level 0) : wp_scope.

Notation "'Fail'" :=
  ((wpgen_fail))
  (in custom wp at level 69) : wp_scope.

Notation "'Val' v" :=
  ((wpgen_val v))
  (in custom wp at level 69) : wp_scope.

Notation "'Let' x ':=' F₁ 'in' F₂" :=
  ((wpgen_let F₁ (fun x ⇒ F₂)))
  (in custom wp at level 69,
   x name, (* 참고: Rocq 8.12로 컴파일하려면, 여기와 이 절의 나머지 부분에 나오는 다음 3곳에서
               "name"을 "ident"로 바꾸세요. *)
   F₁ custom wp at level 99,
   F₂ custom wp at level 99,
   right associativity,
  format "'[v' '[' 'Let'  x  ':='  F₁  'in' ']' '/' '[' F₂ ']' ']'") : wp_scope.

Notation "'Seq' F₁ ; F₂" :=
  ((wpgen_seq F₁ F₂))
  (in custom wp at level 68,
   F₁ custom wp at level 99,
   F₂ custom wp at level 99,
   right associativity,
   format "'[v' 'Seq'  '[' F₁ ']'  ; '/' '[' F₂ ']' ']'") : wp_scope.

Notation "'App' t₀ t₁ .. tn" :=
 ((wpgen_app (trm_app .. (trm_app t₀ t₁) .. tn)))
  (in custom wp at level 68,
   t₀ constr at level 0,
   t₁ constr at level 0,
   tn constr at level 0)
  : wp_scope.

Notation "'If_' v 'Then' F₁ 'Else' F₂" :=
  ((wpgen_if v F₁ F₂))
  (in custom wp at level 69,
   F₁ custom wp at level 99,
   F₂ custom wp at level 99,
   left associativity,
   format "'[v' '[' 'If_'  v  'Then'  ']' '/' '['   F₁ ']' '/' 'Else' '/' '['   F₂ ']' ']'") : wp_scope.

Notation "'Fun' x '=>' F₁" :=
  ((wpgen_fun (fun x ⇒ F₁)))
  (in custom wp at level 69,
   x name,
   F₁ custom wp at level 99,
   right associativity,
  format "'[v' '[' 'Fun'  x  '=>'  F₁  ']' ']'") : wp_scope.

Notation "'Fix' vf x '=>' F₁" :=
  ((wpgen_fix (fun vf x ⇒ F₁)))
  (in custom wp at level 69,
   vf name, x name,
   F₁ custom wp at level 99,
   right associativity,
   format "'[v' '[' 'Fix'  vf  x  '=>'  F₁  ']' ']'") : wp_scope.
```

## 구체적인 항을 위한 표기법
%%%
tag := "LibSepReference-lab529"
number := false
%%%

`trm`을 위한 사용자 정의 문법은 `LibSepVar`에 정의되어 있습니다.

```coq
Declare Scope val_scope.
```

항

```coq (links := 122)
Notation "<{ e }>" :=
  e
  (at level 0, e custom trm at level 99) : trm_scope.

Notation "( x )" :=
  x
  (in custom trm, x at level 99) : trm_scope.

Notation "'begin' e 'end'" :=
  e
  (in custom trm, e custom trm at level 99, only parsing) : trm_scope.

Notation "{ x }" :=
  x
  (in custom trm, x constr) : trm_scope.

Notation "x" := x
  (in custom trm at level 0,
   x constr at level 0) : trm_scope.

Notation "t₁ t₂" := (trm_app t₁ t₂)
  (in custom trm at level 30,
   left associativity,
   only parsing) : trm_scope.

Notation "'if' t₀ 'then' t₁ 'else' t₂" :=
  (trm_if t₀ t₁ t₂)
  (in custom trm at level 69,
   t₀ custom trm at level 99,
   t₁ custom trm at level 99,
   t₂ custom trm at level 99,
   left associativity,
   format "'[v' '[' 'if'  t₀  'then'  ']' '/' '['   t₁ ']' '/' 'else' '/' '['   t₂ ']' ']'") : trm_scope.

Notation "'if' t₀ 'then' t₁ 'end'" :=
  (trm_if t₀ t₁ (trm_val val_unit))
  (in custom trm at level 69,
   t₀ custom trm at level 99, (* level 0으로 해야 하나? *)
   t₁ custom trm at level 99,
   left associativity,
   format "'[v' '[' 'if'  t₀  'then'  ']' '/' '['   t₁ ']' '/' 'end' ']'") : trm_scope.

Notation "t₁ ';' t₂" :=
  (trm_seq t₁ t₂)
  (in custom trm at level 68,
   t₂ custom trm at level 99,
   right associativity,
   format "'[v' '[' t₁ ']' ';' '/' '[' t₂ ']' ']'") : trm_scope.

Notation "'let' x '=' t₁ 'in' t₂" :=
  (trm_let x t₁ t₂)
  (in custom trm at level 69,
   x at level 0,
   t₁ custom trm at level 99,
   t₂ custom trm at level 99,
   right associativity,
   format "'[v' '[' 'let'  x  '='  t₁  'in' ']' '/' '[' t₂ ']' ']'") : trm_scope.

(* let 함수 *)

Notation "'let' f x₁ '=' t₁ 'in' t₂" :=
  (trm_let f (trm_fun x₁ t₁) t₂)
  (in custom trm at level 69,
   t₁ custom trm,
   t₂ custom trm,
   f, x₁ at level 0,
   format "'let'  f  x₁  '='  t₁  'in'  t₂") : val_scope.

Notation "'let' f x₁ .. xn '=' t₁ 'in' t₂" :=
  (trm_let f (trm_fun x₁ .. (trm_fun xn t₁) ..) t₂)
  (in custom trm at level 69,
   t₁ custom trm,
   t₂ custom trm,
   f, x₁, xn at level 0,
   format "'let'  f  x₁  ..  xn  '='  t₁  'in'  t₂") : val_scope.

Notation "'let' 'rec' f x₁ '=' t₁ 'in' t₂" :=
  (trm_let f (trm_fix f x₁ t₁) t₂)
  (in custom trm at level 69,
   t₁ custom trm,
   t₂ custom trm,
   f, x₁ at level 0,
   format "'let'  'rec'  f  x₁  '='  t₁  'in'  t₂") : val_scope.

Notation "'let' 'rec' f x₁ x₂ .. xn '=' t₁ 'in' t₂" :=
  (trm_let f (trm_fix f x₁ (trm_fun x₂ .. (trm_fun xn t₁) ..)) t₂)
  (in custom trm at level 69,
   t₁ custom trm,
   t₂ custom trm,
   f, x₁, x₂, xn at level 0,
   format "'let'  'rec'  f  x₁  x₂  ..  xn  '='  t₁  'in'  t₂") : val_scope.

(* 값으로서의 즉석 함수 *)

Notation "'fun' x₁ '=>' t" :=
  (val_fun x₁ t)
  (in custom trm at level 69,
   x₁ at level 0,
   t custom trm at level 99,
   format "'fun'  x₁  '=>'  t") : val_scope.

Notation "'fun' x₁ x₂ .. xn '=>' t" :=
  (val_fun x₁ (trm_fun x₂ .. (trm_fun xn t) ..))
  (in custom trm at level 69,
   t custom trm,
   x₁, x₂, xn at level 0,
   format "'fun'  x₁  x₂  ..  xn  '=>'  t") : val_scope.

Notation "'fix' f x₁ '=>' t" :=
  (val_fix f x₁ t)
  (in custom trm at level 69,
   f, x₁ at level 0,
   t custom trm at level 99,
   format "'fix'  f  x₁  '=>'  t") : val_scope.

Notation "'fix' f x₁ x₂ .. xn '=>' t" :=
  (val_fix f x₁ (trm_fun x₂ .. (trm_fun xn t) ..))
  (in custom trm at level 69,
   t custom trm,
   f, x₁, x₂, xn at level 0,
   format "'fix'  f  x₁  x₂  ..  xn  '=>'  t") : val_scope.

(* 항으로서의 즉석 함수 *)

Notation "'fun_' x₁ '=>' t" :=
  (trm_fun x₁ t)
  (in custom trm at level 69,
   x₁ at level 0,
   t custom trm at level 99,
   format "'fun_'  x₁  '=>'  t") : trm_scope.

Notation "'fun_' x₁ .. xn '=>' t" :=
  (trm_fun x₁ .. (trm_fun xn t) ..)
  (in custom trm at level 69,
   t custom trm,
   x₁, xn at level 0,
   format "'fun_'  x₁  ..  xn  '=>'  t") : trm_scope.

Notation "'fix_' vf x₁ '=>' t" :=
  (trm_fix vf x₁ t)
  (in custom trm at level 69,
   vf, x₁ at level 0,
   t custom trm at level 99,
   format "'fix_'  vf x₁  '=>'  t") : trm_scope.

Notation "'fix_' vf x₁ x₂ .. xn '=>' t" :=
  (trm_fix vf x₁ (trm_fun x₂ .. (trm_fun xn t) ..))
  (in custom trm at level 69,
   t custom trm,
   vf, x₁, x₂, xn at level 0,
   format "'fix_'  vf  x₁  x₂  ..  xn  '=>'  t") : trm_scope.

Notation "()" :=
  (trm_val val_unit)
  (in custom trm at level 0) : trm_scope.

Notation "()" :=
  (val_unit)
  (at level 0) : val_scope.
```

기본 연산을 위한 표기법.

```coq (links := 123)
Notation "'ref'" :=
  (trm_val (val_prim val_ref))
  (in custom trm at level 0, only parsing) : trm_scope.

Notation "'free'" :=
  (trm_val (val_prim val_free))
  (in custom trm at level 0, only parsing) : trm_scope.

Notation "'not'" :=
  (trm_val (val_prim val_neg))
  (in custom trm at level 0, only parsing) : trm_scope.

Notation "! t" :=
  (val_get t)
  (in custom trm at level 67,
   t custom trm at level 99) : trm_scope.

Notation "t₁ := t₂" :=
  (val_set t₁ t₂)
  (in custom trm at level 67) : trm_scope.

Notation "t₁ + t₂" :=
  (val_add t₁ t₂)
  (in custom trm at level 58) : trm_scope.

Notation "'- t" :=
  (val_opp t)
  (in custom trm at level 57,
   t custom trm at level 99) : trm_scope.

Notation "t₁ - t₂" :=
  (val_sub t₁ t₂)
  (in custom trm at level 58) : trm_scope.

Notation "t₁ * t₂" :=
  (val_mul t₁ t₂)
  (in custom trm at level 57) : trm_scope.

Notation "t₁ / t₂" :=
  (val_div t₁ t₂)
  (in custom trm at level 57) : trm_scope.

Notation "t₁ 'mod' t₂" :=
  (val_mod t₁ t₂)
  (in custom trm at level 57) : trm_scope.

Notation "t₁ = t₂" :=
  (val_eq t₁ t₂)
  (in custom trm at level 58) : trm_scope.

Notation "t₁ <> t₂" :=
  (val_neq t₁ t₂)
  (in custom trm at level 58) : trm_scope.

Notation "t₁ <= t₂" :=
  (val_le t₁ t₂)
  (in custom trm at level 60) : trm_scope.

Notation "t₁ < t₂" :=
  (val_lt t₁ t₂)
  (in custom trm at level 60) : trm_scope.

Notation "t₁ >= t₂" :=
  (val_ge t₁ t₂)
  (in custom trm at level 60) : trm_scope.

Notation "t₁ > t₂" :=
  (val_gt t₁ t₂)
  (in custom trm at level 60) : trm_scope.

(* TESTING
Module TestingNotation.
Local Open Scope val_scope.
Local Open Scope trm_scope.

Definition test_app1 t1 t2 : trm :=
  <{ t1 t2 }>.

Definition test_app2 t1 t2 t3 : trm :=
  <{ t1 t2 t3 }>.

Definition test_fun1 x1 t : val :=
  <{ fun x1 => t }>.

Definition test_fun2 x1 x2 t : val :=
  <{ fun x1 x2 => t }>.

Definition test_fun3 x1 x2 x3 t : val :=
  <{ fun x1 x2 x3 => t }>.

Definition test_fix1 f x1 t : val :=
  <{ fun f x1 => t }>.

Definition test_fix2 f x1 x2 t : val :=
  <{ fun f x1 x2 => t }>.

Definition test_fix3 f x1 x2 x3 t : val :=
  <{ fun f x1 x2 x3 => t }>.

Definition test_trmfun_1 f x1 : trm :=
  <{ fun_ f x1 => x1 }>.

Definition test_trmfun_2 f x1 x2 : trm :=
  <{ fun_ f x1 x2 => x1 }>.

Definition test_trmfun_3 f x1 x2 x3 : trm :=
  <{ fun_ f x1 x2 x3 => x1 }>.

Definition test_trmfix1 f x1 t : trm :=
  <{ fix_ f x1 => t }>.

Definition test_trmfix2 f x1 x2 t : trm :=
  <{ fix_ f x1 x2 => t }>.

Definition test_trmfix3 f x1 x2 x3 t : trm :=
  <{ fix_ f x1 x2 x3 => t }>.

Definition test_letfun_1 f x1 t : trm :=
  <{ let f x1 = x1 in t }>.

Definition test_letfun_2 f x1 x2 t : trm :=
  <{ let f x1 x2 = x1 in t }>.

Definition test_letfun_3 f x1 x2 x3 t : trm :=
  <{ let f x1 x2 x3 = x1 in t }>.

Definition test_letfix_1 f x1 t : trm :=
  <{ let rec f x1 = x1 in t }>.

Definition test_letfix_2 f x1 x2 t : trm :=
  <{ let rec f x1 x2 = x1 in t }>.

Definition test_letfix_3 f x1 x2 x3 t : trm :=
  <{ let rec f x1 x2 x3 = x1 in t }>.

Print test_app1.
Print test_app2.
Print test_trmfix3.
Print test_fun3.

End TestingNotation.
*)
```

## 구체적인 프로그램을 위한 스코프, 강제 변환, 표기법
%%%
tag := "LibSepReference-lab530"
number := false
%%%

```coq (links := 124)
Module ProgramSyntax.

Export NotationForVariables.

Module Vars := DefinitionsForVariables.

Close Scope fmap_scope.
Open Scope string_scope.
Open Scope val_scope.
Open Scope trm_scope.
Open Scope wp_scope.
Coercion string_to_var (x:string) : var := x.

End ProgramSyntax.
```

# 추가 분리 논리 연산자
%%%
tag := "LibSepReference-lab531"
file := "Additional-Separation-Logic-Operators"
number := false
%%%

## 논리합: `hor`의 정의와 성질
%%%
tag := "LibSepReference-lab532"
number := false
%%%

```coq (links := 125)
Definition hor (H₁ H₂ : hprop) : hprop :=
  \∃ (b:bool), if b then H₁ else H₂.

Lemma hor_sym : ∀ H₁ H₂,
  hor H₁ H₂ = hor H₂ H₁.
Proof using.
  intros. unfold hor. applys himpl_antisym.
  { applys himpl_hexists_l. intros b.
    applys himpl_hexists_r (neg b). destruct* b. }
  { applys himpl_hexists_l. intros b.
    applys himpl_hexists_r (neg b). destruct* b. }
Qed.

Lemma himpl_hor_r_l : ∀ H₁ H₂,
  H₁ ==> hor H₁ H₂.
Proof using. intros. unfolds hor. ∃* true. Qed.

Lemma himpl_hor_r_r : ∀ H₁ H₂,
  H₂ ==> hor H₁ H₂.
Proof using. intros. unfolds hor. ∃* false. Qed.

Lemma himpl_hor_l : ∀ H₁ H₂ H₃,
  H₁ ==> H₃ →
  H₂ ==> H₃ →
  hor H₁ H₂ ==> H₃.
Proof using.
  introv M₁ M₂. unfolds hor. applys himpl_hexists_l. intros b. case_if*.
Qed.

Lemma triple_hor : ∀ t H₁ H₂ Q,
  triple t H₁ Q →
  triple t H₂ Q →
  triple t (hor H₁ H₂) Q.
Proof using.
  introv M₁ M₂. unfold hor. applys triple_hexists.
  intros b. destruct* b.
Qed.
```

## 논리곱: `hand`의 정의와 성질
%%%
tag := "LibSepReference-lab533"
number := false
%%%

```coq (links := 126)
Definition hand (H₁ H₂ : hprop) : hprop :=
  \∀ (b:bool), if b then H₁ else H₂.

Lemma hand_sym : ∀ H₁ H₂,
  hand H₁ H₂ = hand H₂ H₁.
Proof using.
  intros. unfold hand. applys himpl_antisym.
  { applys himpl_hforall_r. intros b.
    applys himpl_hforall_l (neg b). destruct* b. }
  { applys himpl_hforall_r. intros b.
    applys himpl_hforall_l (neg b). destruct* b. }
Qed.

Lemma himpl_hand_l_r : ∀ H₁ H₂,
  hand H₁ H₂ ==> H₁.
Proof using. intros. unfolds hand. applys* himpl_hforall_l true. Qed.

Lemma himpl_hand_l_l : ∀ H₁ H₂,
  hand H₁ H₂ ==> H₂.
Proof using. intros. unfolds hand. applys* himpl_hforall_l false. Qed.

Lemma himpl_hand_r : ∀ H₁ H₂ H₃,
  H₁ ==> H₂ →
  H₁ ==> H₃ →
  H₁ ==> hand H₂ H₃.
Proof using.
  introv M₁ M₂. unfold hand. applys himpl_hforall_r. intros b. case_if*.
Qed.

Lemma triple_hand_l : ∀ t H₁ H₂ Q,
  triple t H₁ Q →
  triple t (hand H₁ H₂) Q.
Proof using. introv M₁. unfold hand. applys¬triple_hforall true. Qed.

Lemma triple_hand_r : ∀ t H₁ H₂ Q,
  triple t H₂ Q →
  triple t (hand H₁ H₂) Q.
Proof using. introv M₁. unfold hand. applys¬triple_hforall false. Qed.
```

# N항 함수로의 일반화
%%%
tag := "LibSepReference-lab534"
file := "Generalization-to-N-ary-Functions"
number := false
%%%

## N항 함수와 적용을 위한 스마트 생성자
%%%
tag := "LibSepReference-lab535"
number := false
%%%

```coq (links := 127)
Definition vars : Type := list var.
Definition vals : Type := list val.
Definition trms : Type := list trm.
```

`trm_apps` `f` `ts`는 함수 `f`를 항의 리스트 `ts`에 적용한 것을 만듭니다.

```coq (links := 128)
Fixpoint trm_apps (f:trm) (ts:trms) : trm :=
  match ts with
  | nil ⇒ f
  | ti::ts' ⇒ trm_apps (trm_app f ti) ts'
  end.
```

`trm_funs` `xs` `t`는 이름이 `xs`인 인자들을 받고 본문이 `t`인 함수를 나타내는 항을 만듭니다.

```coq (links := 129)
Fixpoint trm_funs (xs:vars) (t:trm) : trm :=
  match xs with
  | nil ⇒ t
  | x₁::xs' ⇒ trm_fun x₁ (trm_funs xs' t)
  end.
```

`val_funs` `xs` `t`는 `trm_funs` `xs` `t`와 비슷하지만 값을 만들어 냅니다.

```coq (links := 130)
Definition val_funs (xs:vars) (t:trm) : val :=
  match xs with
  | nil ⇒ arbitrary
  | x₁::xs' ⇒ val_fun x₁ (trm_funs xs' t)
  end.
```

`trm_fixs` `f` `xs` `t`는 이름이 `xs`인 인자들을 받고 본문이 `t`인, `f`라는 이름의 재귀 함수를 나타내는 항을 만듭니다.

```coq (links := 131)
Definition trm_fixs (f:var) (xs:vars) (t:trm) : trm :=
  match xs with
  | nil ⇒ arbitrary
  | x₁::xs' ⇒ trm_fix f x₁ (trm_funs xs' t)
  end.
```

`val_fixs` `xs` `t`는 `trm_fixs` `xs` `t`와 비슷하지만 값을 만들어 냅니다.

```coq (links := 132)
Definition val_fixs (f:var) (xs:vars) (t:trm) : val :=
  match xs with
  | nil ⇒ arbitrary
  | x₁::xs' ⇒ val_fix f x₁ (trm_funs xs' t)
  end.
```

`var_funs` `xs` `n`은 `xs`가 서로 다른 변수 이름 `n`개로 이루어진 비어 있지 않은 리스트임을 단언합니다.

```coq (links := 133)
Definition var_funs (xs:vars) (n:nat) : Prop :=
     LibList.noduplicates xs
  ∧ length xs = n
  ∧ xs ≠ nil.
```

`trms_vals` `vs`는 값의 리스트 `vs`를, 각 값을 `trm_val`로 변환한 항들로 이루어진 리스트로 바꿉니다.

```coq (links := 134)
Coercion trms_vals (vs:vals) : trms :=
  LibList.map trm_val vs.

Lemma trms_vals_nil :
  trms_vals nil = nil.
Proof using. auto. Qed.

Lemma trms_vals_cons : ∀ v vs,
  trms_vals (v :: vs) = trm_val v :: trms_vals vs.
Proof using. intros. unfold trms_vals. rew_listx*. Qed.

#[local] Hint Rewrite trms_vals_nil trms_vals_cons : rew_listx.
```

## N항 구성 요소에 대한 평가 규칙
%%%
tag := "LibSepReference-lab536"
number := false
%%%

`subst_trm_funs`는 `subst`를 `trm_funs`에 대해 분배합니다.

```coq (links := 135)
Lemma subst_trm_funs : ∀ xs x v t₁,
  ¬ mem x xs →
  subst x v (trm_funs xs t₁) = trm_funs xs (subst x v t₁).
Proof using.
  intros xs. induction xs as [|x xs']; introv N.
  { auto. }
  { rew_listx in N. rew_logic in N. destruct N. simpl. case_var. fequals*. }
Qed.
```

`trm_funs`를 `val_funs`로 축약하기 위한 평가 규칙

```coq (links := 136)
Lemma eval_like_trm_funs : ∀ xs t₁,
  xs ≠ nil →
  eval_like (val_funs xs t₁) (trm_funs xs t₁).
Proof using.
  introv N M. destruct xs; tryfalse. simpls. inverts M. applys* eval_fun.
Qed.
```

보조 보조정리: 인자에 적용된 `val_funs`의 첫 번째 인자를 축약하기 위한 평가 규칙.

```coq (links := 137)
Lemma eval_like_app_val_funs_cons : ∀ x xs t₁ t₀ v,
  eval_like (val_funs (x :: xs) t₁) t₀ →
  ¬ mem x xs →
  xs ≠ nil →
  eval_like (val_funs xs (subst x v t₁)) (t₀ v).
Proof using.
  introv R Nx Hx M. unfolds eval_like. applys eval_app_arg1'.
  { applys R. applys eval_val_minimal. }
  { simpl. intros ? ? (->&->). applys* eval_app_fun.
    rewrite* subst_trm_funs. applys* eval_like_trm_funs. }
Qed.
```

보조 보조정리: 마지막 인자에 적용된 `val_funs`를 축약하기 위한 평가 규칙.

```coq (links := 138)
Lemma eval_like_app_val_funs_one : ∀ x t₁ t₀ v,
  eval_like ((val_funs (x::nil) t₁)) t₀ →
  eval_like (subst x v t₁) (trm_app t₀ v).
Proof using.
  introv R N. applys eval_app_arg1'.
  { applys R. applys eval_val_minimal. }
  { simpl. intros ? ? (->&->). applys* eval_app_fun. }
Qed.
```

변수가 `n`개인 `val_funs`를 값 `n`개로 이루어진 리스트에 적용하는 것에 대한 평가 규칙.

```coq (links := 139)
Lemma eval_like_trm_apps_funs : ∀ xs t₀ vs t₁,
  eval_like (val_funs xs t₁) t₀ →
  var_funs xs (length vs) →
  eval_like (isubst (combine xs vs) t₁) (trm_apps t₀ (trms_vals vs)).
Proof using.
  introv E (R₁&R₂&R₃). gen t₁ t₀ vs. induction xs; intros.
  { false*. }
  { inverts R₁. destruct vs as [|v vs]; rew_list in *; tryfalse.
    rew_listx. rewrite isubst_cons. simpl.
    tests: (xs = nil).
    { destruct vs as [|]; tryfalse.
      rew_listx. rewrite isubst_nil. simpl.
      applys* eval_like_app_val_funs_one. }
    { applys* IHxs. applys* eval_like_app_val_funs_cons. } }
Qed.
```

`val_fix` `f` `(trm_funs` `xs` `t₁)` 꼴의 재귀적 n항 함수를 알맞은 길이의 값 리스트에 적용하는 것에 대한 평가 규칙.

```coq (links := 140)
Lemma eval_like_trm_apps_fixs : ∀ f xs vs t₁ v₀,
  v₀ = val_fixs f xs t₁ →
  var_funs xs (length vs) →
  ¬ mem f xs →
  xs ≠ nil →
  eval_like (isubst (combine (f::xs) (v₀::vs)) t₁) (trm_apps v₀ (trms_vals vs)).
Proof using.
  introv E F N₁ N₂. rew_listx. rewrite isubst_cons.
  destruct F as (F₁&F₂&F₃).
  destruct xs as [|x xs']; tryfalse.
  destruct vs as [|v vs']; tryfalse.
  tests C: (xs' = nil).
  { destruct vs' as [|]; tryfalse.
    rew_listx. rewrite isubst_cons, isubst_nil. simpl.
    introv M. applys* eval_app_fix. }
  { rew_listx. rewrite isubst_cons. simpl. rew_listx in N₁.
    rew_logic in N₁. destruct N₁ as (Nf&N₁). inverts F₁ as (Fx&F₁).
    applys eval_like_trm_apps_funs.
    { introv M. applys* eval_app_fix.
      inverts M. rewrite* subst_trm_funs. rewrite* subst_trm_funs.
      applys* eval_like_trm_funs. applys* eval_val. }
    { rew_list in F₂. splits*. } }
Qed.
```

## N항 함수와 적용을 위한 도구
%%%
tag := "LibSepReference-lab537"
number := false
%%%

`var_funs_exec` `xs` `n`은 `var_funs` `xs` `n`의 계산 가능한 버전입니다.

```coq (links := 141)
Section Var_funs_exec.
Import LibListExec.RewListExec.

Definition var_funs_exec (xs:vars) (n:nat) : bool :=
     LibListExec.noduplicates var_eq xs
  && (LibNat.beq (LibListExec.length xs) n
  && LibListExec.is_not_nil xs).

Lemma var_funs_exec_eq : ∀ xs (n:nat),
  var_funs_exec xs n = isTrue (var_funs xs n).
Proof using.
  intros. hint var_eq_spec.
  unfold var_funs_exec, var_funs.
  rewrite LibNat.beq_eq. rew_list_exec; auto.
  extens; rew_istrue. splits*.
Qed.

End Var_funs_exec.
```

`trms_to_vals`는 `trms_vals`의 역으로, `trms_to_vals` `ts` `=` `Some` `vs`이면 `ts` `=` `trms_vals` `vs`가 보장된다는 의미입니다.

```coq (links := 142)
Fixpoint trms_to_vals (ts:trms) : option vals :=
  match ts with
  | nil ⇒ Some nil
  | (trm_val v)::ts' ⇒
      match trms_to_vals ts' with
      | None ⇒ None
      | Some vs' ⇒ Some (v::vs')
      end
  | _ ⇒ None
  end.

Lemma trms_to_vals_spec : ∀ ts vs,
  trms_to_vals ts = Some vs →
  ts = trms_vals vs.
Proof using.
  intros ts. induction ts as [|t ts']; simpl; introv E.
  { inverts E. auto. }
  { destruct t; inverts E as E. cases (trms_to_vals ts') as C; inverts E.
    rename v₀ into vs'. rewrite* (IHts' vs'). }
Qed.
```

`trm_apps_of_trm` `t`는 항 `t`를 받아, 가능하다는 가정 아래 그에 대응하는 `trm_apps` `f` `ts` 꼴의 항을 반환하는 택틱입니다.

```coq (links := 143)
Ltac trm_apps_of_trm t :=
  let rec aux acc t :=
    match t with
    | trm_app ?t₀ ?t₁ ⇒
        let acc' := constr:(t₁::acc) in
        aux acc' t₀
    | _ ⇒ constr:(trm_apps t acc)
    end in
  aux (@nil trm) t.

Lemma trm_apps_of_trm_demo : ∀ (f x₁ x₂ x₃:trm) H Q,
  triple (f x₁ x₂ x₃) H Q.
Proof using.
  intros.
  match goal with ⊢ triple ?t _ _ ⇒
    let r := trm_apps_of_trm t in
    change t with r end.
Abort.
```

`prove_eq_trm_apps`는 `t` `=` `trm_apps` `?f` `?vs` 꼴의 목표에 적용되며, 가능하다는 가정 아래 `f`와 `vs`를 인스턴스화하여 그 목표를 풉니다.

```coq (links := 144)
Ltac prove_eq_trm_apps :=
  match goal with ⊢ ?t = trm_apps _ _ ⇒
    let r := trm_apps_of_trm t in
    apply (refl_equal r) end.

Lemma prove_eq_trm_apps_demo : ∀ (f x₁ x₂ x₃:trm),
  (∀ t ts, f x₁ x₂ x₃ = trm_apps t ts → (t,ts) = (t,ts) → True) →
  True.
Proof using. intros. eapply H. prove_eq_trm_apps. Abort.
```

`trm_funs_of_trm` `t`는 항 `t`를 받아, 가능하다는 가정 아래 그에 대응하는 `trm_funs` `xs` `t₁` 꼴의 항을 반환하는 택틱입니다.

```coq (links := 145)
Ltac trm_funs_of_trm t :=
  let rec aux t :=
    match t with
    | trm_fun ?x ?t₁ ⇒
        match aux t₁ with
        | trm_funs ?xs ?t₀ ⇒ constr:(trm_funs (x::xs) t₀)
        | ?t₀ ⇒ constr:(trm_funs (x::nil) t₀)
        end
    | _ ⇒ constr:(t)
    end in
  let t := eval hnf in t in
  aux t.
```

`val_funs_of_trm` `t`는 항 `t`를 받아, 가능하다는 가정 아래 그에 대응하는 `val_funs` `xs` `t₁` 꼴의 항을 반환하는 택틱입니다.

```coq (links := 146)
Ltac val_funs_of_trm t :=
  let t := eval hnf in t in
  match t with
  | val_fun ?x ?t₁ ⇒
      match trm_funs_of_trm t₁ with
      | trm_funs ?xs ?t₀ ⇒ constr:(val_funs (x::xs) t₀)
      | ?t₀ ⇒ constr:(val_funs (x::nil) t₀)
      end
  | _ ⇒ constr:(t)
  end.
```

`prove_eq_val_funs`는 `v` `=` `val_funs` `?xs` `?t₁` 꼴의 목표에 적용되며, 가능하다면 `xs`와 `t₁`을 인스턴스화하여 그 목표를 풉니다

```coq (links := 147)
Ltac prove_eq_val_funs :=
  match goal with ⊢ ?t = val_funs _ _ ⇒
    let r := val_funs_of_trm t in
    apply (refl_equal r) end.

Lemma prove_eq_val_funs_demo : ∀ (x₁ x₂:var) (t₀:trm),
  (∀ xs t, val_fun x₁ (trm_fun x₂ t₀) = val_funs xs t → (xs,t) = (xs,t) → True) →
  True.
Proof using. intros. eapply H. prove_eq_val_funs. Abort.
```

`val_fixs_of_trm` `t`는 항 `t`를 받아, 가능하다면 그에 대응하는 `val_fixs` `xs` `t₁` 꼴의 항을 반환하는 택틱입니다.

```coq (links := 148)
Ltac val_fixs_of_trm t :=
  let t := eval hnf in t in
  match t with
  | val_fix ?f ?x ?t₁ ⇒
      match trm_funs_of_trm t₁ with
      | trm_funs ?xs ?t₀ ⇒ constr:(val_fixs f (x::xs) t₀)
      | _ ⇒ constr:(val_fixs f (x::nil) t₁)
      end
  | _ ⇒ constr:(t)
  end.
```

`prove_eq_val_fix_trm_funs`는 `v` `=` `val_fix` `?f` `(trm_funs` `?xs` `?t₁)` 꼴의 목표에 적용되며, 가능하다면 그 목표를 풉니다.

```coq (links := 149)
Ltac prove_eq_val_fix_trm_funs :=
  match goal with ⊢ ?t = val_fixs _ _ _ ⇒
    let r := val_fixs_of_trm t in
    apply (refl_equal r) end.

Lemma prove_eq_val_fix_trm_funs_demo : ∀ (x₁ x₂:var) (t₀:trm),
  (∀ f xs t, val_fix f x₁ (trm_fun x₂ t₀) = val_fixs f xs t → (f,xs,t) = (f,xs,t) → True) →
  True.
Proof using. intros. eapply H. prove_eq_val_fix_trm_funs. Abort.
```

## 택틱 `xwp`의 구현
%%%
tag := "LibSepReference-lab538"
number := false
%%%

```coq (links := 150)
Lemma xwp_lemma_funs : ∀ t v₀ ts vs xs t₁ H Q,
  t = trm_apps v₀ ts →
  v₀ = val_funs xs t₁ →
  trms_to_vals ts = Some vs →
  var_funs_exec xs (LibList.length vs) →
  H ==> (wpgen (LibListExec.combine xs vs) t₁) Q →
  triple t H Q.
Proof using.
  introv → E M₁ F M₂. rewrite var_funs_exec_eq in F. rew_bool_eq in F.
  lets HL: (proj32 F). rewrite* LibListExec.combine_eq in M₂.
  lets ->: trms_to_vals_spec (rm M₁).
  rewrite <- wp_equiv. xchange (rm M₂). xchange wpgen_sound.
  applys wp_eval_like. applys* eval_like_trm_apps_funs.
  { subst. introv M. applys M. }
Qed.

Lemma xwp_lemma_fixs : ∀ t v₀ ts vs f xs t₁ H Q,
  t = trm_apps v₀ ts →
  v₀ = val_fixs f xs t₁ →
  trms_to_vals ts = Some vs →
  var_funs_exec xs (LibList.length vs) →
  negb (LibListExec.mem var_eq f xs) →
  H ==> (wpgen (LibListExec.combine (f::xs) (v₀::vs)) t₁) Q →
  triple t H Q.
Proof using.
  introv → E M₁ F N₁ M₂. rewrite var_funs_exec_eq in F. rew_bool_eq in F.
  lets HL: (proj32 F). rewrite* LibListExec.combine_eq in M₂; [|rew_list*].
  lets Nxs: (proj33 F). lets ->: trms_to_vals_spec (rm M₁).
  rewrite LibListExec.mem_eq in N₁; [| applys var_eq_spec ]. rew_bool_eq in N₁.
  rewrite <- wp_equiv. xchange (rm M₂). xchange wpgen_sound.
  applys wp_eval_like. applys* eval_like_trm_apps_fixs.
Qed.

Tactic Notation "xwp" :=
  intros;
  first [ applys xwp_lemma_funs;
          [ prove_eq_trm_apps
          | prove_eq_val_funs
          | reflexivity
          | try reflexivity
          | ]
        | applys xwp_lemma_fixs;
          [ prove_eq_trm_apps
          | prove_eq_val_fix_trm_funs
          | reflexivity
          | try reflexivity
          | try reflexivity
          | ] ];
  xwp_simpl.
```

## 배열 연산의 명세
%%%
tag := "LibSepReference-lab539"
number := false
%%%

{ref "Arrays"}[Array] 장을 보세요.

## 레코드 연산의 명세
%%%
tag := "LibSepReference-lab540"
number := false
%%%

Struct 장에서 이 명세들을 어떻게 실현할 수 있는지 보여 줍니다.

```coq (links := 151)
Implicit Types k : nat.
```

### 레코드의 표현
%%%
tag := "LibSepReference-lab541"
number := false
%%%

필드 이름은 자연수로 구현됩니다

```coq (links := 152)
Definition field : Type := nat.
```

레코드 필드는 필드와 그 필드에 저장된 값의 쌍으로 기술됩니다.

```coq (links := 153)
Definition hrecord_field : Type := (field * val).
```

레코드는 필드들의 리스트로 이루어집니다.

```coq (links := 154)
Definition hrecord_fields : Type := list hrecord_field.

Implicit Types kvs : hrecord_fields.
```

레코드 필드 구문. 예를 들어 `` `{ `` `head` `:=` `x;` `tail` `:=` `q` `}`.

```coq (links := 155)
Notation "`{ k₁ := v₁ }" :=
  ((k₁,(v₁:val))::nil)
  (at level 0, k₁ at level 0, only parsing)
  : val_scope.

Notation "`{ k₁ := v₁ ; k₂ := v₂ }" :=
  ((k₁,(v₁:val))::(k₂,(v₂:val))::nil)
  (at level 0, k₁, k₂ at level 0, only parsing)
  : val_scope.

Notation "`{ k₁ := v₁ ; k₂ := v₂ ; k₃ := v₃ }" :=
  ((k₁,(v₁:val))::(k₂,(v₂:val))::(k₃,(v₃:val))::nil)
  (at level 0, k₁, k₂, k₃ at level 0, only parsing)
  : val_scope.

Notation "`{ k₁ := v₁ }" :=
  ((k₁,v₁)::nil)
  (at level 0, k₁ at level 0, only printing)
  : val_scope.

Notation "`{ k₁ := v₁ ; k₂ := v₂ }" :=
  ((k₁,v₁)::(k₂,v₂)::nil)
  (at level 0, k₁, k₂ at level 0, only printing)
  : val_scope.

Notation "`{ k₁ := v₁ ; k₂ := v₂ ; k₃ := v₃ }" :=
  ((k₁,v₁)::(k₂,v₂)::(k₃,v₃)::nil)
  (at level 0, k₁, k₂, k₃ at level 0, only printing)
  : val_scope.

Open Scope val_scope.
```

`p` `~~~>` `kvs`로 적는 `hrecord` `kvs` `p`는 위치 `p`에 있는 레코드를 기술하며, 그 필드들은 리스트 `kvs`로 기술됩니다.

```coq (links := 156)
Parameter hrecord : ∀ (kvs:hrecord_fields) (p:loc), hprop.

Notation "p '~~~>' kvs" := (hrecord kvs p)
  (at level 32) : hprop_scope.
```

힙 술어 `hrecord` `kvs` `p`는 특히 위치 `p`가 널이 아니라는 불변식을 담고 있습니다.

```coq (links := 157)
Parameter hrecord_not_null : ∀ p kvs,
  hrecord kvs p ==> hrecord kvs p \* \[p ≠ null].
```

### 레코드 필드 읽기 연산
%%%
tag := "LibSepReference-lab542"
number := false
%%%

`p'.k`로 적는 `val_get_field` `k` `p`는 위치 `p`에 있는 레코드에서 필드 `k`를 읽습니다.

```coq (links := 158)
Parameter val_get_field : field → val.

Notation "t₁ '`.' k" :=
  (val_get_field k t₁)
  (in custom trm at level 56, k at level 0, format "t₁ '`.' k" ) : trm_scope.
```

`val_get_field`의 명세 생성기.

```coq (links := 159)
Fixpoint hfields_lookup (k:field) (kvs:hrecord_fields) : option val :=
  match kvs with
  | nil ⇒ None
  | (ki,vi)::kvs' ⇒ if Nat.eq_dec k ki
                       then Some vi
                       else hfields_lookup k kvs'
  end.
```

`hrecord`를 써서 표현한 `val_get_field`의 명세.

```coq (links := 160)
Parameter triple_get_field_hrecord : ∀ kvs p k v,
  hfields_lookup k kvs = Some v →
  triple (val_get_field k p)
    (hrecord kvs p)
    (fun r ⇒ \[r = v] \* hrecord kvs p).
```

### 레코드 필드 쓰기 연산
%%%
tag := "LibSepReference-lab543"
number := false
%%%

`Set` `p'.k` `':=` `v`로 적는 `val_set_field` `k` `p` `v`는 위치 `p`에 있는 레코드의 필드 `k`의 내용을 값 `v`로 갱신합니다.

```coq (links := 161)
Parameter val_set_field : field → val.

Notation "t₁ '`.' k ':=' t₂" :=
  (val_set_field k t₁ t₂)
  (in custom trm at level 56,
   k at level 0, format "t₁ '`.' k  ':='  t₂")
   : trm_scope.
```

`val_set_field`를 위한 명세 생성기.

```coq (links := 162)
Fixpoint hfields_update (k:field) (v:val) (kvs:hrecord_fields)
                        : option hrecord_fields :=
  match kvs with
  | nil ⇒ None
  | (ki,vi)::kvs' ⇒ if Nat.eq_dec k ki
                   then Some ((k,v)::kvs')
                   else match hfields_update k v kvs' with
                        | None ⇒ None
                        | Some LR ⇒ Some ((ki,vi)::LR)
                        end
  end.
```

`hrecord`를 써서 표현한 `val_set_field`의 명세.

```coq (links := 163)
Parameter triple_set_field_hrecord : ∀ kvs kvs' k p v,
  hfields_update k v kvs = Some kvs' →
  triple (val_set_field k p v)
    (hrecord kvs p)
    (fun _ ⇒ hrecord kvs' p).
```

### 레코드 할당
%%%
tag := "LibSepReference-lab544"
number := false
%%%

`val_alloc_hrecord` `ks`는 필드가 `ks`인 레코드를 할당하며, 그 내용은 초기화되지 않은 상태로 저장됩니다.

```coq (links := 164)
Parameter val_alloc_hrecord : ∀ (ks:list field), trm.

Parameter triple_alloc_hrecord : ∀ ks,
  ks = nat_seq 0 (LibListExec.length ks) →
  triple (val_alloc_hrecord ks)
    \[]
    (funloc p ⇒ hrecord (LibListExec.map (fun k ⇒ (k,val_uninit)) ks) p).
```

할당과 초기화를 결합한 정의를 인자 수에 대해 일반적으로 만드는 것은 이 강의의 범위를 벗어납니다. 여기서는 인자 수가 2와 3인 생성자만 포함합니다.

`` `{ `` `k₁` `:=` `v₁` `;` `k₂` `:=` `v₂` `}`로 적는 `val_new_record_2` `k₁` `k₂` `v₁` `v₂`는 필드가 두 개인 레코드를 할당하고 그 필드들을 초기화합니다.

```coq (links := 165)
Parameter val_new_hrecord_2 : ∀ (k₁:field) (k₂:field), val.

Notation "`{ k₁ := v₁ ; k₂ := v₂ }" :=
  (val_new_hrecord_2 k₁ k₂ v₁ v₂)
  (in custom trm at level 65,
   k₁, k₂ at level 0,
   v₁, v₂ at level 65) : trm_scope.

Open Scope trm_scope.

Parameter triple_new_hrecord_2 : ∀ k₁ k₂ v₁ v₂,
  k₁ = 0%nat →
  k₂ = 1%nat →
  triple <{ `{ k₁ := v₁; k₂ := v₂ } }>
    \[]
    (funloc p ⇒ p ~~~> `{ k₁ := v₁ ; k₂ := v₂ }).

#[global] Hint Resolve val_new_hrecord_2 : triple.
```

`` `{ `` `k₁` `:=` `v₁` `;` `k₂` `:=` `v₂` `;` `k₃` `:=` `v₃` `}`로 적는 `val_new_record_3` `k₁` `k₂` `k₃` `v₁` `v₂` `v₃`는 필드가 세 개인 레코드를 할당하고 그 필드들을 초기화합니다.

```coq (links := 166)
Parameter val_new_hrecord_3 : ∀ (k₁:field) (k₂:field) (k₃:field), val.

Notation "`{ k₁ := v₁ ; k₂ := v₂ ; k₃ := v₃ }" :=
  (val_new_hrecord_3 k₁ k₂ k₃ v₁ v₂ v₃)
  (in custom trm at level 65,
   k₁, k₂, k₃ at level 0,
   v₁, v₂, v₃ at level 65) : trm_scope.

Parameter triple_new_hrecord_3 : ∀ k₁ k₂ k₃ v₁ v₂ v₃,
  k₁ = 0%nat →
  k₂ = 1%nat →
  k₃ = 2%nat →
  triple <{ `{ k₁ := v₁; k₂ := v₂; k₃ := v₃ } }>
    \[]
    (funloc p ⇒ p ~~~> `{ k₁ := v₁ ; k₂ := v₂ ; k₃ := v₃ }).

#[global] Hint Resolve val_new_hrecord_3 : triple.
```

### 레코드 해제
%%%
tag := "LibSepReference-lab545"
number := false
%%%

`delete` `p`로 적는 `val_dealloc_hrecord` `p`는 위치 `p`에 있는 레코드를 해제합니다.

```coq (links := 167)
Parameter val_dealloc_hrecord : val.

Notation "'delete'" :=
  (trm_val val_dealloc_hrecord)
  (in custom trm at level 0) : trm_scope.

Parameter triple_dealloc_hrecord : ∀ kvs p,
  triple (val_dealloc_hrecord p)
    (hrecord kvs p)
    (fun _ ⇒ \[]).

#[global] Hint Resolve triple_dealloc_hrecord : triple.
```

### 레코드 접근 연산을 지원하도록 `xapp` 확장하기
%%%
tag := "LibSepReference-lab546"
number := false
%%%

택틱 `xapp`이 보조정리 `triple_get_field_hrecord`와 `triple_set_field_hrecord`를 자동으로 호출하도록 개선합니다.

```coq (links := 168)
Parameter xapp_get_field_lemma : ∀ H k p Q,
  H ==> \∃ kvs, (hrecord kvs p) \*
     match hfields_lookup k kvs with
     | None ⇒ \[False]
     | Some v ⇒ ((fun r ⇒ \[r = v] \* hrecord kvs p) \−−∗ protect Q) end →
  H ==> wpgen_app (val_get_field k p) Q.

Parameter xapp_set_field_lemma : ∀ H k p v Q,
  H ==> \∃ kvs, (hrecord kvs p) \*
     match hfields_update k v kvs with
     | None ⇒ \[False]
     | Some kvs' ⇒ ((fun _ ⇒ hrecord kvs' p) \−−∗ protect Q) end →
  H ==> wpgen_app (val_set_field k p v) Q.

Ltac xapp_nosubst_for_records tt ::=
  first [ applys xapp_set_field_lemma; xsimpl; simpl; xapp_simpl
        | applys xapp_get_field_lemma; xsimpl; simpl; xapp_simpl ].
```

### 레코드 등식을 단순화하도록 `xsimpl` 확장하기
%%%
tag := "LibSepReference-lab547"
number := false
%%%

`fequals_fields`는 `hrecord_fields` 타입의 값, 즉 필드 이름과 값의 쌍으로 이루어진 리스트 사이의 등식을 단순화합니다.

```coq (links := 169)
Ltac fequals_fields :=
  match goal with
  | ⊢ nil = nil ⇒ reflexivity
  | ⊢ cons _ _ = cons _ _ ⇒ applys args_eq_2; [ fequals | fequals_fields ]
  end.
```

이 시점에서 택틱 `xsimpl`을 개선하여 `p` `~~~>` `kvs` 꼴의 술어에 대한 단순화를 고려하도록 합니다. 아이디어는 함축의 오른쪽에서 이에 대응하는 `p` `~~~>` `kvs'` 꼴의 술어를 찾은 다음, 리스트 등식 `kvs` `=` `kvs'`를 단순화하는 것입니다.

```coq (links := 170)
Ltac xsimpl_hook_hrecord p :=
  xsimpl_pick_st ltac:(fun H' ⇒
    match H' with hrecord ?kvs' p ⇒
      constr:(true) end);
  apply xsimpl_lr_cancel_eq;
  [ fequal; first [ reflexivity | try fequals_fields ] | ].

Ltac xsimpl_hook H ::=
  match H with
  | hsingle ?p ?v ⇒ xsimpl_hook_hsingle p
  | hrecord ?kvs ?p ⇒ xsimpl_hook_hrecord p
  end.
```

# 데모 프로그램
%%%
tag := "LibSepReference-lab548"
file := "Demo-Programs"
number := false
%%%

```coq (links := 171)
Module DemoPrograms.
Export ProgramSyntax.
```

## `incr`의 정의와 검증
%%%
tag := "LibSepReference-lab549"
number := false
%%%

다음은 A-정규형으로 작성한 증가 함수의 구현입니다.

```ocaml
let incr p =
    let n = !p in
    let m = n + 1 in
    p := m
```

표기법 `'p`는 `("x":var)`를 나타냅니다. 이 표기법은 `LibSepVar.v`에 정의되어 있습니다.

```coq (links := 172)
Definition incr : val :=
  <{ fun 'p ⇒
     let 'n = ! 'p in
     let 'm = 'n + 1 in
     'p := 'm }>.
```

다음은 증가 연산을 명세하는 분리 논리 삼중쌍이고, 그 뒤에 증명이 이어집니다. 증명 스크립트에는 호출되는 함수들의 명세 보조정리에 대한 명시적인 참조(예를 들어 `get` 연산에 대한 `triple_get`)가 들어 있다는 점에 유의하세요. 실제 CFML2 환경에서는 이런 이름들을 자동으로 추론할 수 있습니다.

```coq (links := 173)
Lemma triple_incr : ∀ (p:loc) (n:int),
  triple (incr p)
    (p ~~> n)
    (fun _ ⇒ (p ~~> (n+1))).
Proof using.
  xwp. xapp. xapp. xapp. xsimpl*.
Qed.
```

이후의 예제에서 자동으로 호출될 수 있도록 이 명세를 등록합니다.

```coq
#[global] Hint Resolve triple_incr : triple.
```

`LibSepVar.v`의 모듈 `Vars`를 임포트하여 얻은, 따옴표 없는 변수 이름을 사용하는 다른 정의.

```coq (links := 174)
Module Export Def_incr. Import Vars.

Definition incr' : val :=
  <{ fun p ⇒
       let n = ! p in
       let m = n + 1 in
       p := m }>.

End Def_incr.

Lemma triple_incr' : ∀ (p:loc) (n:int),
  triple (incr' p)
    (p ~~> n)
    (fun _ ⇒ (p ~~> (n+1))).
Proof using.
  xwp. xapp. xapp. xapp. xsimpl*.
Qed.
```

## 감소 함수
%%%
tag := "LibSepReference-lab550"
number := false
%%%

```coq (links := 175)
Definition decr : val :=
  <{ fun 'p ⇒
       let 'n = ! 'p in
       let 'm = 'n - 1 in
       'p := 'm }>.

Module Export Def_decr. Import Vars.

Definition decr : val :=
  <{ fun p ⇒
       let n = !p in
       let m = n - 1 in
       p := m }>.

End Def_decr.

Lemma triple_decr : ∀ (p:loc) (n:int),
  triple (trm_app decr p)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n-1)).
Proof using.
  xwp. xapp. xapp. xapp. xsimpl*.
Qed.

#[global] Hint Resolve triple_decr : triple.
```

## `mysucc`의 정의와 검증
%%%
tag := "LibSepReference-lab551"
number := false
%%%

`incr` 호출이 들어 있는 또 다른 예제.

```coq (links := 176)
Module Export Def_mysucc. Import Vars.

Definition mysucc : val :=
  <{ fun n ⇒
       let r = ref n in
       incr r;
       let x = !r in
       free r;
       x }>.

End Def_mysucc.

Lemma triple_mysucc : ∀ n,
  triple (trm_app mysucc n)
    \[]
    (fun v ⇒ \[v = n+1]).
Proof using.
  xwp. xapp. intros r. xapp. xapp. xapp. xval. xsimpl. auto.
Qed.
```

## `myrec`의 정의와 검증
%%%
tag := "LibSepReference-lab552"
number := false
%%%

인자가 3개인 함수와 레코드 연산이 들어 있는 또 다른 예제.

```ocaml
let myrec r n₁ n₂ =
   r.myfield := r.myfield + n₁ + n₂
```

```coq (links := 177)
Definition myfield : field := 0%nat.

Module Export Def_myrec. Import Vars.

Definition myrec : val :=
  <{ fun p n₁ n₂ ⇒
       let n = (p`.myfield) in
       let m₁ = n + n₁ in
       let m₂ = m₁ + n₂ in
       p`.myfield := m₂ }>.

Lemma triple_myrec : ∀ (p:loc) (n n₁ n₂:int),
  triple (myrec p n₁ n₂)
    (p ~~~> `{ myfield := n})
    (fun _ ⇒ p ~~~> `{ myfield := (n+n₁+n₂) }).
Proof using.
  xwp. xapp. xapp. xapp. xapp. xsimpl.
Qed.

End Def_myrec.
```

## `myfun`의 정의와 검증
%%%
tag := "LibSepReference-lab553"
number := false
%%%

지역 함수 정의가 들어 있는 또 다른 예제.

```coq (links := 178)
Module Export Def_myfun. Import Vars.

Definition myfun : val :=
  <{ fun p ⇒
       let f = (fun_ u ⇒ incr p) in
       f();
       f() }>.

End Def_myfun.

Lemma triple_myfun : ∀ (p:loc) (n:int),
  triple (myfun p)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n+2)).
Proof using.
  xwp.
  xfun (fun (f:val) ⇒ ∀ (m:int),
    triple (f())
      (p ~~> m)
      (fun _ ⇒ p ~~> (m+1))); intros f Hf.
  { intros. applys Hf. clear Hf. xapp. xsimpl. }
  xapp. xapp.
  replace (n+1+1) with (n+2); [|math]. xsimpl.
Qed.
```

## 인자가 여러 개인 함수의 데모
%%%
tag := "LibSepReference-lab554"
number := false
%%%

```coq (links := 179)
Definition project_32 : val :=
  <{ fun 'a 'b 'c ⇒ 'b }>.

Lemma triple_project_32 : ∀ (a b c : int),
  triple (project_32 a b c)
    \[]
    (fun r ⇒ \[r = b]).
Proof using. xwp. xval. xsimpl*. Qed.

Definition project_32_rec : val :=
  <{ fix 'f 'a 'b 'c ⇒ if false then 'f 'b end }>.

Lemma triple_project_32_rec : ∀ (a b c : int),
  triple (project_32_rec a b c)
    \[]
    (fun _ ⇒ \[]).
Proof using. xwp. xif; auto_false. intros _. xval. xsimpl. Qed.

End DemoPrograms.

(* 2026-08-24 10:09 *)
```

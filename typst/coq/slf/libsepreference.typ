// LibSepReference: 부록 - 전체 구성: 이 판의 몫. 본문은 /common/slf/libsepreference.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/slf/libsepreference.typ": libsepreference
#show: chapter
#let linked = link-table(read("libsepreference.links.tsv"))

#let ids = (
  "LibSepReference": <slf-LibSepReference>,
  "임포트": <slf-LibSepReference-lab475>,
  "외연성 공리": <slf-LibSepReference-lab476>,
  "변수": <slf-LibSepReference-lab477>,
  "유한 맵": <slf-LibSepReference-lab478>,
  "소스 언어": <slf-LibSepReference-lab479>,
  "구문": <slf-LibSepReference-lab480>,
  "Rocq 조정": <slf-LibSepReference-lab481>,
  "값과 치환": <slf-LibSepReference-lab482>,
  "작은 걸음 의미론": <slf-LibSepReference-lab483>,
  "기본 연산의 옴니 큰 걸음 의미론": <slf-LibSepReference-lab484>,
  "옴니 큰 걸음 의미론": <slf-LibSepReference-lab485>,
  "힙 술어": <slf-LibSepReference-lab486>,
  "Hprop과 함축": <slf-LibSepReference-lab487>,
  "힙 술어의 정의": <slf-LibSepReference-lab488>,
  "분리 논리 연산자의 기본 성질": <slf-LibSepReference-lab489>,
  "자동화를 위한 택틱": <slf-LibSepReference-lab490>,
  "himpl과 qimpl의 성질": <slf-LibSepReference-lab491>,
  "hempty의 성질": <slf-LibSepReference-lab492>,
  "hstar의 성질": <slf-LibSepReference-lab493>,
  "hpure의 성질": <slf-LibSepReference-lab494>,
  "hexists의 성질": <slf-LibSepReference-lab495>,
  "hforall의 성질": <slf-LibSepReference-lab496>,
  "hwand의 성질": <slf-LibSepReference-lab497>,
  "qwand의 성질": <slf-LibSepReference-lab498>,
  "htop의 성질": <slf-LibSepReference-lab499>,
  "hsingle의 성질": <slf-LibSepReference-lab500>,
  "haffine과 hgc의 정의와 성질": <slf-LibSepReference-lab501>,
  "xsimpl을 얻기 위한 펑터 인스턴스화": <slf-LibSepReference-lab502>,
  "haffine의 성질": <slf-LibSepReference-lab503>,
  "추론 규칙": <slf-LibSepReference-lab504>,
  "분리 논리 삼중쌍의 정의": <slf-LibSepReference-lab505>,
  "작은 걸음 의미론에 대한 삼중쌍의 건전성": <slf-LibSepReference-lab506>,
  "eval 술어의 구조적 성질": <slf-LibSepReference-lab507>,
  "구조 규칙": <slf-LibSepReference-lab508>,
  "항에 대한 규칙": <slf-LibSepReference-lab509>,
  "힙을 조작하는 기본 연산에 대한 규칙": <slf-LibSepReference-lab510>,
  "그 밖의 기본 연산에 대한 규칙": <slf-LibSepReference-lab511>,
  "wp에 대한 구조 규칙": <slf-LibSepReference-lab512>,
  "항에 대한 최약 사전 조건 스타일의 추론 규칙": <slf-LibSepReference-lab513>,
  "WP 생성기": <slf-LibSepReference-lab514>,
  "바인딩의 리스트로서의 문맥 정의": <slf-LibSepReference-lab515>,
  "다중 치환": <slf-LibSepReference-lab516>,
  "다중 치환의 정의": <slf-LibSepReference-lab517>,
  "다중 치환의 성질": <slf-LibSepReference-lab518>,
  "wpgen의 정의": <slf-LibSepReference-lab519>,
  "mkstruct의 정의": <slf-LibSepReference-lab520>,
  "wpgen을 위한 보조 정의": <slf-LibSepReference-lab521>,
  "wpgen의 재귀적 정의": <slf-LibSepReference-lab522>,
  "wpgen의 건전성": <slf-LibSepReference-lab523>,
  "실용적인 증명": <slf-LibSepReference-lab524>,
  "wpgen 식을 다루는 택틱을 위한 보조정리": <slf-LibSepReference-lab525>,
  "wpgen 식을 다루는 택틱": <slf-LibSepReference-lab526>,
  "xapp을 위한 추가 도구": <slf-LibSepReference-lab527>,
  "삼중쌍과 wpgen을 위한 표기법": <slf-LibSepReference-lab528>,
  "구체적인 항을 위한 표기법": <slf-LibSepReference-lab529>,
  "구체적인 프로그램을 위한 스코프, 강제 변환, 표기법": <slf-LibSepReference-lab530>,
  "추가 분리 논리 연산자": <slf-LibSepReference-lab531>,
  "논리합: hor의 정의와 성질": <slf-LibSepReference-lab532>,
  "논리곱: hand의 정의와 성질": <slf-LibSepReference-lab533>,
  "N항 함수로의 일반화": <slf-LibSepReference-lab534>,
  "N항 함수와 적용을 위한 스마트 생성자": <slf-LibSepReference-lab535>,
  "N항 구성 요소에 대한 평가 규칙": <slf-LibSepReference-lab536>,
  "N항 함수와 적용을 위한 도구": <slf-LibSepReference-lab537>,
  "택틱 xwp의 구현": <slf-LibSepReference-lab538>,
  "배열 연산의 명세": <slf-LibSepReference-lab539>,
  "레코드 연산의 명세": <slf-LibSepReference-lab540>,
  "레코드의 표현": <slf-LibSepReference-lab541>,
  "레코드 필드 읽기 연산": <slf-LibSepReference-lab542>,
  "레코드 필드 쓰기 연산": <slf-LibSepReference-lab543>,
  "레코드 할당": <slf-LibSepReference-lab544>,
  "레코드 해제": <slf-LibSepReference-lab545>,
  "레코드 접근 연산을 지원하도록 xapp 확장하기": <slf-LibSepReference-lab546>,
  "레코드 등식을 단순화하도록 xsimpl 확장하기": <slf-LibSepReference-lab547>,
  "데모 프로그램": <slf-LibSepReference-lab548>,
  "incr의 정의와 검증": <slf-LibSepReference-lab549>,
  "감소 함수": <slf-LibSepReference-lab550>,
  "mysucc의 정의와 검증": <slf-LibSepReference-lab551>,
  "myrec의 정의와 검증": <slf-LibSepReference-lab552>,
  "myfun의 정의와 검증": <slf-LibSepReference-lab553>,
  "인자가 여러 개인 함수의 데모": <slf-LibSepReference-lab554>,
)

#let parts = (
  // LibSepReference
  "LibSepReference 1": linked(1)[```coq
Set Implicit Arguments.
From SLF Require Export LibCore.
From SLF Require Export LibSepTLCbuffer LibSepVar LibSepFmap.
From SLF Require LibSepSimpl.
Module Fmap := LibSepFmap. (* Fmap 모듈의 짧은 이름. *)
```],
  // 임포트
  // 외연성 공리
  "외연성 공리 1": [
이 표준 외연성 공리들은 TLC 라이브러리에 딸린 `LibAxiom.v` 파일에서도 찾을 수 있습니다.
],
  "functional_extensionality": linked(2)[```coq
Axiom functional_extensionality : ∀ A B (f g:A→B),
  (∀ x, f x = g x) →
  f = g.

Axiom propositional_extensionality : ∀ (P Q:Prop),
  (P ↔ Q) →
  P = Q.
```],
  // 변수
  // 유한 맵
  "유한 맵 1": [
머리말에서 `Fmap`이라는 짧은 이름으로 바인딩한 `LibSepFmap.v` 파일은 유한 맵의 형식화를 제공합니다. 이 맵들은 의미론에서 힙을 표현하는 데 쓰입니다. 이 라이브러리는 서로소임을 보이는 증명을 자동화하는 `fmap_disjoint` 택틱과, 결합법칙과 교환법칙을 무시하고 힙 사이의 등식을 증명하는 `fmap_eq` 택틱을 제공합니다. 이 두 택틱이 없다면 유한 맵이 관련된 증명은 훨씬 더 지루하고 깨지기 쉬울 것입니다.
],
  // 소스 언어
  // 구문
  "prim": linked(3)[```coq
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
```],
  "loc": linked(4)[```coq
Definition loc : Type := nat.
```],
  "null": linked(5)[```coq
Definition null : loc := 0%nat.
```],
  "val": linked(6)[```coq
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
```],
  "구문 1": linked(7)[```coq
with trm : Type :=
  | trm_val : val → trm
  | trm_var : var → trm
  | trm_fun : var → trm → trm
  | trm_fix : var → var → trm → trm
  | trm_app : trm → trm → trm
  | trm_seq : trm → trm → trm
  | trm_let : var → trm → trm → trm
  | trm_if : trm → trm → trm → trm.
```],
  "heap": linked(8)[```coq
Definition heap : Type := fmap loc val.
```],
  // Rocq 조정
  "Rocq 조정 1": linked(9)[```coq
Notation "h₁ \u h₂" := (Fmap.union h₁ h₂)
  (at level 37, right associativity).
```],
  "Rocq 조정 2": [
메타 변수에 연관된 암묵적 타입.
],
  "Rocq 조정 3": linked(10)[```coq
Implicit Types f : var.
Implicit Types b : bool.
Implicit Types p : loc.
Implicit Types n : int.
Implicit Types v w r vf vx : val.
Implicit Types t : trm.
Implicit Types h s : heap.
```],
  "Inhab_val": linked(11)[```coq
Global Instance Inhab_val : Inhab val.
Proof using. apply (Inhab_of_val val_unit). Qed.

Global Instance Inhab_trm : Inhab trm.
Proof using. apply (Inhab_of_val (trm_val val_unit)). Qed.
```],
  "Rocq 조정 4": linked(12)[```coq
Coercion val_bool : bool >-> val.
Coercion val_int : Z >-> val.
Coercion val_loc : loc >-> val.
Coercion val_prim : prim >-> val.

Coercion trm_val : val >-> trm.
Coercion trm_var : var >-> trm.
Coercion trm_app : trm >-> Funclass.
```],
  // 값과 치환
  "trm_is_val": linked(13)[```coq
Definition trm_is_val (t:trm) : Prop :=
  match t with trm_val v ⇒ True | _ ⇒ False end.
```],
  "subst": linked(14)[```coq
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
```],
  // 작은 걸음 의미론
  "step": linked(15)[```coq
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
```],
  "steps": linked(16)[```coq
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
```],
  "reducible": linked(17)[```coq
Definition reducible (s:heap) (t:trm) : Prop :=
  ∃ s' t', step s t s' t'.
```],
  "notstuck": linked(18)[```coq
Definition notstuck (s:heap) (t:trm) : Prop :=
  trm_is_val t ∨ reducible s t.
```],
  // 기본 연산의 옴니 큰 걸음 의미론
  "evalunop": linked(19)[```coq
Inductive evalunop : prim → val → (val→Prop) → Prop :=
  | evalunop_neg : ∀ b₁,
      evalunop val_neg (val_bool b₁) (= val_bool (neg b₁))
  | evalunop_opp : ∀ n₁,
      evalunop val_opp (val_int n₁) (= val_int (- n₁))
  | evalunop_rand : ∀ n,
      n > 0 →
      evalunop val_rand (val_int n) (fun r ⇒ ∃ n₁, r = val_int n₁ ∧ 0 ≤ n₁ < n).
```],
  "evalbinop": linked(20)[```coq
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
```],
  // 옴니 큰 걸음 의미론
  "옴니 큰 걸음 의미론 1": linked(21)[```coq
Section Eval.
```],
  "purepost": linked(22)[```coq
Definition purepost (s:heap) (P:val→Prop) : val→heap→Prop :=
  fun v s' ⇒ P v ∧ s' = s.

Definition purepostin (s:heap) (P:val→Prop) (Q:val→heap→Prop) : Prop :=
  (* purepost S P ===> Q 와 동치 *)
  ∀ v, P v → Q v s.
```],
  "eval": linked(23)[```coq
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
```],
  "eval_val_minimal": linked(24)[```coq
Lemma eval_val_minimal : ∀ s v,
  eval s (trm_val v) (fun v' s' ⇒ (v' = v) ∧ (s' = s)).
Proof using. intros. applys* eval_val. Qed.
```],
  "eval_add": linked(25)[```coq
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
```],
  "eval_app_arg1'": linked(26)[```coq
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
```],
  "eval_like": linked(27)[```coq
Definition eval_like (t₁ t₂:trm) : Prop :=
  ∀ s Q, eval s t₁ Q → eval s t₂ Q.

End Eval.
```],
  // 힙 술어
  "힙 술어 1": [
다음으로 힙 술어를 정의하고 그 성질들을 확립합니다. 이 내용은 모두 하나의 모듈로 감싸여 있어서, 택틱 `xsimpl`을 정의하는 #link(<slf-LibSepSimpl>)[LibSepSimpl] 장의 펑터를 인스턴스화할 수 있습니다.
],
  "힙 술어 2": linked(28)[```coq
Module SepSimplArgs.
```],
  // Hprop과 함축
  "Hprop과 함축 1": ```coq
Declare Scope hprop_scope.
Open Scope hprop_scope.
```,
  "hprop": linked(29)[```coq
Definition hprop := heap → Prop.
```],
  "Hprop과 함축 2": [
메타 변수에 대한 암묵적 타입.
],
  "Hprop과 함축 3": linked(30)[```coq
Implicit Types P : Prop.
Implicit Types H : hprop.
Implicit Types Q : val→hprop.
```],
  "himpl": linked(31)[```coq
Definition himpl (H₁ H₂:hprop) : Prop :=
  ∀ h, H₁ h → H₂ h.

Notation "H₁ ==> H₂" := (himpl H₁ H₂) (at level 55) : hprop_scope.
```],
  "qimpl": linked(32)[```coq
Definition qimpl A (Q₁ Q₂:A→hprop) : Prop :=
  ∀ (v:A), Q₁ v ==> Q₂ v.

Notation "Q₁ ===> Q₂" := (qimpl Q₁ Q₂) (at level 55) : hprop_scope.
```],
  // 힙 술어의 정의
  "hempty": linked(33)[```coq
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
```],
  "hpure": linked(34)[```coq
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
```],
  // 분리 논리 연산자의 기본 성질
  // 자동화를 위한 택틱
  "자동화를 위한 택틱 1": [
`h₁` `=` `h₂` 꼴의 목표를 `fmap_eq`를 호출하여 처리하도록 `auto`를 설정합니다. `fmap_eq`는 결합법칙과 교환법칙을 무시하고 동등성을 증명합니다.
],
  "자동화를 위한 택틱 2": linked(35)[```coq
#[global] Hint Extern 1 (_ = _ :> heap) ⇒ fmap_eq.
```],
  "자동화를 위한 택틱 3": [
또한 `Fmap.disjoint` `h₁` `h₂` 꼴의 목표를 택틱 `fmap_disjoint`를 호출하여 처리하도록 `auto`를 설정합니다. 이 택틱은 본질적으로 서로소에 관한 모든 목표와 가설을 정규화하고, 모든 논리곱을 쪼갠 뒤, `LibSepFmap.v`에 지정된 힌트 기반으로 증명 탐색을 수행합니다.
],
  "자동화를 위한 택틱 4": linked(36)[```coq
Import Fmap.DisjointHints.

Tactic Notation "fmap_disjoint_pre" :=
  subst; rew_disjoint; jauto_set.

#[global] Hint Extern 1 (Fmap.disjoint _ _) ⇒ fmap_disjoint_pre.
```],
  // himpl과 qimpl의 성질
  "himpl_refl": linked(37)[```coq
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
```],
  // hempty의 성질
  "hempty_intro": linked(38)[```coq
Lemma hempty_intro :
  \[] Fmap.empty.
Proof using. unfolds*. Qed.

Lemma hempty_inv : ∀ h,
  \[] h →
  h = Fmap.empty.
Proof using. auto. Qed.
```],
  // hstar의 성질
  "hstar_intro": linked(39)[```coq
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
```],
  // hpure의 성질
  "hpure_intro": linked(40)[```coq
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
```],
  // hexists의 성질
  "hexists_intro": linked(41)[```coq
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
```],
  // hforall의 성질
  "hforall_intro": linked(42)[```coq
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
```],
  // hwand의 성질
  "hwand_equiv": linked(43)[```coq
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
```],
  // qwand의 성질
  "qwand_equiv": linked(44)[```coq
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
```],
  // htop의 성질
  "htop_intro": linked(45)[```coq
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
```],
  // hsingle의 성질
  "hsingle_intro": linked(46)[```coq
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
```],
  // haffine과 hgc의 정의와 성질
  "haffine": linked(47)[```coq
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
```],
  "haffine과 hgc의 정의와 성질 1": [
==== `xsimpl`을 얻기 위한 펑터 인스턴스화 <slf-LibSepReference-lab502>
],
  "haffine과 hgc의 정의와 성질 2": linked(48)[```coq
End SepSimplArgs.
```],
  "haffine과 hgc의 정의와 성질 3": [
이제 `xsimpl`을 정의하는 펑터를 인스턴스화할 준비가 되었습니다. `xsimpl`의 사용 예는 #link(<slf-Himpl>)[Himpl.v] 장에 나와 있습니다.
],
  "haffine과 hgc의 정의와 성질 4": linked(49)[```coq
Module Export HS := LibSepSimpl.XsimplSetup(SepSimplArgs).

Export SepSimplArgs.
```],
  "haffine과 hgc의 정의와 성질 5": linked(50)[```coq
Global Opaque hempty hpure hstar hsingle hexists hforall
              hwand qwand htop hgc haffine.
```],
  "haffine과 hgc의 정의와 성질 6": [
택틱 `xsimpl_hook_hsingle` `p` `v`는 `xsimpl`의 일부로 동작합니다. 아래의 명세는 `LibSepSimpl.v`에서 설명하는 `xsimpl`의 불변식들을 염두에 두어야만 이해할 수 있습니다. 이 택틱은 `Xsimpl` `(Hla,` `Hlw,` `Hlt)` `HR` 꼴의 목표에 대해 호출되며, 여기서 `Hla`는 `H₁` `\*` `..` `\*` `Hn` `\*` `\[]` 꼴입니다. 택틱 `xsimpl_hook_hsingle` `p` `v`는 `Hi`들 가운데에서 `p` `~~>` `v'` 꼴의 힙 술어를 찾습니다. 하나를 찾으면 그 `Hi`를 맨 앞, 즉 `H₁` 바로 앞으로 옮깁니다. 그런 다음 그것을 `HR`에 나타나는 `p` `~~>` `v`와 상쇄합니다. 찾지 못하면 택틱은 실패합니다.
],
  "xsimpl_hook_hsingle": linked(51)[```coq
Ltac xsimpl_hook_hsingle p :=
  xsimpl_pick_st ltac:(fun H' ⇒
    match H' with (hsingle p ?v') ⇒
      constr:(true) end);
  apply xsimpl_lr_cancel_eq;
  [ xsimpl_lr_cancel_eq_repr_post tt | ].
```],
  "xsimpl_hook": linked(52)[```coq
Ltac xsimpl_hook H ::=
  match H with
  | hsingle ?p ?v ⇒ xsimpl_hook_hsingle p
  end.
```],
  "math_0": linked(53)[```coq
Ltac math_0 ::=
  unfolds downto, upto;
  repeat match goal with
  | ⊢ val_int _ = val_int _ ⇒ fequal
  | H: val_int _ = val_int _ ⊢ _ ⇒ inverts H
  end.
```],
  // haffine의 성질
  "haffine_hempty": linked(54)[```coq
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
```],
  "xaffine_core": linked(55)[```coq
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
```],
  // 추론 규칙
  "추론 규칙 1": linked(56)[```coq
Implicit Types P : Prop.
Implicit Types H : hprop.
Implicit Types Q : val→hprop.
```],
  // 분리 논리 삼중쌍의 정의
  "triple": linked(57)[```coq
Definition triple (t:trm) (H:hprop) (Q:val→hprop) : Prop :=
  ∀ s, H s → eval s t Q.
```],
  "분리 논리 삼중쌍의 정의 1": [
포인터를 반환하는 함수의 사후 조건을 위한 편리한 표기법을 도입합니다. `funloc` `p` `⇒` `H`는 `fun` `(r:val)` `⇒` `\∃` `(p:loc),` `\[r` `=` `val_loc` `p]` `\*` `H)`의 줄임말입니다.
],
  "분리 논리 삼중쌍의 정의 2": linked(58)[```coq
Notation "'funloc' p '=>' H" :=
  (fun (r:val) ⇒ \∃ p, \[r = val_loc p] \* H)
  (at level 200, p name, format "'funloc'  p  '=>'  H") : hprop_scope.
```],
  // 작은 걸음 의미론에 대한 삼중쌍의 건전성
  "terminates": linked(59)[```coq
Inductive terminates : heap→trm→Prop :=
  | terminates_step : ∀ s t,
      (∀ s' t', step s t s' t' → terminates s' t') →
      terminates s t.
```],
  "safe": linked(60)[```coq
Definition safe (s:heap) (t:trm) : Prop :=
  ∀ s' t', steps s t s' t' → notstuck s' t'.
```],
  "correct": linked(61)[```coq
Definition correct (s:heap) (t:trm) (Q:val→hprop) : Prop :=
  ∀ s' v, steps s t s' v → Q v s'.
```],
  "seval": linked(62)[```coq
Inductive seval : heap→trm->(val→hprop)->Prop :=
  | seval_val : ∀ s v Q,
      Q v s →
      seval s v Q
  | seval_step : ∀ s t Q,
      reducible s t → (* (exists s' t', step s t s' t') *)
      (∀ s' t', step s t s' t' → seval s' t' Q) →
      seval s t Q.
```],
  "seval_terminates": linked(63)[```coq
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
```],
  "false_step": linked(64)[```coq
Ltac false_step :=
  solve [ match goal with
  | K: step _ (trm_app (trm_val (val_prim _)) (trm_val _)) _ _ ⊢ _ ⇒
      inversion K; clear K; subst; false_step
  | K: step _ (trm_val _) _ _ ⊢ _ ⇒
      inversion K; clear K; subst
  | _ ⇒ false
  end ].
```],
  "seval_fun": linked(65)[```coq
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
```],
  "triple_sound": linked(66)[```coq
Lemma triple_sound : ∀ t H Q,
  triple t H Q →
  ∀ s, H s → terminates s t ∧ safe s t ∧ correct s t Q.
Proof using.
  introv M Hs. specializes M Hs. lets M': seval_of_eval M. splits.
  { applys* seval_terminates. }
  { applys* seval_safe. }
  { applys* seval_correct. }
Qed.
```],
  // eval 술어의 구조적 성질
  "eval 술어의 구조적 성질 1": linked(67)[```coq
Section EvalProp.
Hint Constructors eval.
```],
  "eval_conseq": linked(68)[```coq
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
```],
  "eval_frame": linked(69)[```coq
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
```],
  // 구조 규칙
  "triple_conseq": linked(70)[```coq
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
```],
  "triple_hpure": linked(71)[```coq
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
```],
  "triple_hpure'": linked(72)[```coq
Parameter triple_hpure' : ∀ t (P:Prop) Q,
  (P → triple t \[] Q) →
  triple t \[P] Q.
```],
  "triple_named_heap": linked(73)[```coq
Lemma triple_named_heap : ∀ t H Q,
  (∀ h, H h → triple t (= h) Q) →
  triple t H Q.
Proof using. introv M Hs. applys M Hs. auto. Qed.
```],
  "triple_conseq_frame": linked(74)[```coq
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
```],
  // 항에 대한 규칙
  "triple_eval_like": linked(75)[```coq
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
```],
  // 힙을 조작하는 기본 연산에 대한 규칙
  "triple_ref": linked(76)[```coq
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
```],
  // 그 밖의 기본 연산에 대한 규칙
  "triple_unop'": linked(77)[```coq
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
```],
  // wp에 대한 구조 규칙
  "wp": linked(78)[```coq
Definition wp (t:trm) (Q:val→hprop) : hprop :=
  fun s ⇒ eval s t Q.
```],
  "wp_equiv": linked(79)[```coq
Lemma wp_equiv : ∀ t H Q,
  (H ==> wp t Q) ↔ (triple t H Q).
Proof using. intros. unfold wp, triple. iff*. Qed.
```],
  "wp_conseq": linked(80)[```coq
Lemma wp_conseq : ∀ t Q₁ Q₂,
  Q₁ ===> Q₂ →
  wp t Q₁ ==> wp t Q₂.
Proof using. unfold wp. introv M. intros s Hs. applys* eval_conseq. Qed.
```],
  "wp_frame": linked(81)[```coq
Lemma wp_frame : ∀ t H Q,
  (wp t Q) \* H ==> wp t (Q \*+ H).
Proof using.
  intros. unfold wp. intros h HF.
  lets (h₁&h₂&M₁&M₂&MD&MU): hstar_inv (rm HF).
  subst. applys eval_conseq.
  { applys eval_frame M₁ MD. }
  { xsimpl. intros h' →. applys M₂. }
Qed.
```],
  "wp_ramified": linked(82)[```coq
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
```],
  // 항에 대한 최약 사전 조건 스타일의 추론 규칙
  "wp_eval_like": linked(83)[```coq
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
```],
  // WP 생성기
  // 바인딩의 리스트로서의 문맥 정의
  "바인딩의 리스트로서의 문맥 정의 1": ```coq
Open Scope liblist_scope.
```,
  "ctx": linked(84)[```coq
Definition ctx : Type := list (var*val).
```],
  "lookup": linked(85)[```coq
Fixpoint lookup (x:var) (E:ctx) : option val :=
  match E with
  | nil ⇒ None
  | (y,v)::E₁ ⇒ if var_eq x y
                   then Some v
                   else lookup x E₁
  end.
```],
  "rem": linked(86)[```coq
Fixpoint rem (x:var) (E:ctx) : ctx :=
  match E with
  | nil ⇒ nil
  | (y,v)::E₁ ⇒
      let E₁' := rem x E₁ in
      if var_eq x y then E₁' else (y,v)::E₁'
  end.
```],
  "ctx_disjoint": linked(87)[```coq
Definition ctx_disjoint (E₁ E₂:ctx) : Prop :=
  ∀ x v₁ v₂, lookup x E₁ = Some v₁ → lookup x E₂ = Some v₂ → False.
```],
  "ctx_equiv": linked(88)[```coq
Definition ctx_equiv (E₁ E₂:ctx) : Prop :=
  ∀ x, lookup x E₁ = lookup x E₂.
```],
  "lookup_app": linked(89)[```coq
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
```],
  // 다중 치환
  // 다중 치환의 정의
  "isubst": linked(90)[```coq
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
```],
  // 다중 치환의 성질
  "다중 치환의 성질 1": ```coq
    isubst nil t = t
and
    isubst ((x,v)::E) t = subst x v (isubst (rem x E) t)
```,
  "isubst_nil": linked(91)[```coq
Lemma isubst_nil : ∀ t,
  isubst nil t = t.
Proof using. intros t. induction t; simpl; fequals. Qed.
```],
  "subst_eq_isubst_one": linked(92)[```coq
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
```],
  "isubst_ctx_equiv": linked(93)[```coq
Lemma isubst_ctx_equiv : ∀ t E₁ E₂,
  ctx_equiv E₁ E₂ →
  isubst E₁ t = isubst E₂ t.
Proof using.
  hint ctx_equiv_rem.
  intros t. induction t; introv EQ; simpl; fequals¬.
  { rewrite¬EQ. }
Qed.
```],
  "isubst_app": linked(94)[```coq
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
```],
  "isubst_cons": linked(95)[```coq
Lemma isubst_cons : ∀ x v xvs t,
  isubst ((x,v)::xvs) t = isubst xvs (subst x v t).
Proof using.
  intros. rewrite <- app_cons_one_r. rewrite isubst_app.
  rewrite* <- subst_eq_isubst_one.
Qed.
```],
  "isubst_app_swap": linked(96)[```coq
Lemma isubst_app_swap : ∀ t E₁ E₂,
  ctx_disjoint E₁ E₂ →
  isubst (E₁ ++ E₂) t = isubst (E₂ ++ E₁) t.
Proof using.
  introv D. applys isubst_ctx_equiv. applys¬ctx_disjoint_equiv_app.
Qed.
```],
  "isubst_rem": linked(97)[```coq
Lemma isubst_rem : ∀ x v E t,
  isubst ((x, v)::E) t = subst x v (isubst (rem x E) t).
Proof using.
  intros. rewrite subst_eq_isubst_one. rewrite <- isubst_app.
  rewrite isubst_app_swap.
  { applys isubst_ctx_equiv. intros y. rew_list. simpl. rewrite lookup_rem. case_var¬. }
  { intros y v₁ v₂ K₁ K₂. simpls. rewrite lookup_rem in K₁. case_var. }
Qed.
```],
  "isubst_rem_2": linked(98)[```coq
Lemma isubst_rem_2 : ∀ f x vf vx E t,
  isubst ((f,vf)::(x,vx)::E) t = subst x vx (subst f vf (isubst (rem x (rem f E)) t)).
Proof using.
  intros. do 2 rewrite subst_eq_isubst_one. do 2 rewrite <- isubst_app.
  rewrite isubst_app_swap.
  { applys isubst_ctx_equiv. intros y. rew_list. simpl. do 2 rewrite lookup_rem. case_var¬. }
  { intros y v₁ v₂ K₁ K₂. rew_listx in *. simpls. do 2 rewrite lookup_rem in K₁. case_var. }
Qed.
```],
  // wpgen의 정의
  // mkstruct의 정의
  "formula": linked(99)[```coq
Definition formula := (val → hprop) → hprop.

Implicit Type F : formula.
```],
  "mkstruct": linked(100)[```coq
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
```],
  // wpgen을 위한 보조 정의
  "wpgen_fail": linked(101)[```coq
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
```],
  // wpgen의 재귀적 정의
  "wpgen": linked(102)[```coq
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
```],
  // wpgen의 건전성
  "formula_sound": linked(103)[```coq
Definition formula_sound (t:trm) (F:formula) : Prop :=
  ∀ Q, F Q ==> wp t Q.

Lemma wp_sound : ∀ t,
  formula_sound t (wp t).
Proof using. intros. intros Q. applys himpl_refl. Qed.
```],
  "mkstruct_wp": linked(104)[```coq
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
```],
  "wpgen_fail_sound": linked(105)[```coq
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
```],
  "wpgen_sound": linked(106)[```coq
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
```],
  "triple_of_wpgen": linked(107)[```coq
Lemma triple_of_wpgen : ∀ t H Q,
  H ==> wpgen nil t Q →
  triple t H Q.
Proof using.
  introv M. rewrite <- wp_equiv. xchange M. applys himpl_wpgen_wp.
Qed.
```],
  // 실용적인 증명
  // wpgen 식을 다루는 택틱을 위한 보조정리
  "xstruct_lemma": linked(108)[```coq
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
```],
  // wpgen 식을 다루는 택틱
  "wpgen 식을 다루는 택틱 1": [
`xapp`을 위한 힌트 데이터베이스.
],
  "wpgen 식을 다루는 택틱 2": ```coq
#[global] Hint Resolve triple_get triple_set triple_ref triple_free : triple.

#[global] Hint Resolve triple_add triple_div triple_neg triple_opp triple_eq
   triple_neq triple_sub triple_mul triple_mod triple_le triple_lt
   triple_ge triple_gt triple_ptr_add triple_ptr_add_nat : triple.
```,
  "wpgen 식을 다루는 택틱 3": linked(109)[```coq
Tactic Notation "xstruct" :=
  applys xstruct_lemma.
```],
  "wpgen 식을 다루는 택틱 4": linked(110)[```coq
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
```],
  "wpgen 식을 다루는 택틱 5": linked(111)[```coq
Tactic Notation "xapp_try_clear_unit_result" :=
  try match goal with ⊢ val → _ ⇒ intros _ end.

Tactic Notation "xtriple" :=
  intros; applys xtriple_lemma.

Tactic Notation "xtriple_if_needed" :=
  try match goal with ⊢ triple ?t ?H ?Q ⇒ applys xtriple_lemma end.
```],
  "xapp_simpl_lemma": linked(112)[```coq
Lemma xapp_simpl_lemma : ∀ F H Q,
  H ==> F Q →
  H ==> F Q \* (Q \−−∗ protect Q).
Proof using. introv M. xchange M. unfold protect. xsimpl. Qed.

Tactic Notation "xapp_simpl" :=
  first [ eapply xapp_simpl_lemma (* xfun에서 오는 명세를 처리함 *)
        | xsimpl_no_cancel_wand tt; unfold protect; xapp_try_clear_unit_result ].

Tactic Notation "xapp_pre" :=
  xtriple_if_needed; xseq_xlet_if_needed; xstruct_if_needed.
```],
  "wpgen 식을 다루는 택틱 6": [
`xapp_nosubst` `E`는 `xapp` `E`의 핵심을 구현합니다. 인자 `E`가 언제나 삼중쌍이라면 `applys` `xapp_lemma` `E;` `xapp_simpl`을 실행하는 것으로 충분할 것입니다. 하지만 `E`는 양화사가 포함된 명세일 수도 있습니다. 이런 양화사들은 먼저 인스턴스화해야 합니다. 이 인스턴스화는 TLC 라이브러리가 제공하는 택틱 `forwards_nounfold_then`을 써서 이루어집니다.
],
  "wpgen 식을 다루는 택틱 7": linked(113)[```coq
Tactic Notation "xapp_nosubst" constr(E) :=
  xapp_pre;
  forwards_nounfold_then E ltac:(fun K ⇒ applys xapp_lemma K; xapp_simpl).
```],
  "wpgen 식을 다루는 택틱 8": [
`xapp_apply_spec`은 인자 없이 호출된 `xapp`의 핵심을 구현합니다. 이 택틱은 명세 삼중쌍을 `triple`이라는 이름의 힌트 데이터베이스에서 찾거나, 문맥에서 귀납 가설을 찾아봄으로써 알아냅니다. 주의 사항: #link(<slf-WPgen>)[WPgen] 장에서 설명했듯이, 여기서 사용하는 `xapp_apply_spec`의 단순한 구현은 명세에 `eauto`로 풀 수 없는 전제가 포함되어 있으면 적용되지 않습니다. 그런 경우에는 명세 `E`를 명시적으로 제공하여 택틱 `xapp` `E`를 호출해야 합니다. CFML 2.0에서는 더 복잡한 `Hint` `Extern` 기법을 써서 이 제약을 극복합니다.
],
  "wpgen 식을 다루는 택틱 9": ```coq
Tactic Notation "xapp_apply_spec" :=
  first [ solve [ eauto with triple ]
        | match goal with H: _ ⊢ _ ⇒ eapply H end ].
```,
  "xapp_nosubst_for_records": ```coq
Ltac xapp_nosubst_for_records tt :=
 fail.
```,
  "wpgen 식을 다루는 택틱 10": linked(114)[```coq
Tactic Notation "xapp_nosubst" :=
  xapp_pre;
  first [ applys xapp_lemma; [ xapp_apply_spec | xapp_simpl ]
        | xapp_nosubst_for_records tt ].
```],
  "wpgen 식을 다루는 택틱 11": linked(115)[```coq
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
```],
  "wpgen 식을 다루는 택틱 12": [
`xapp`은 본질적으로 `xapp_view;` `[` `xapp_apply_spec` `|` `xapp_simpl` `]` 와 동치입니다.
],
  "wpgen 식을 다루는 택틱 13": linked(116)[```coq
Tactic Notation "xfun" constr(S) :=
  xseq_xlet_if_needed; xstruct_if_needed;
  first [ applys xfun_spec_lemma S
        | applys xfix_spec_lemma S ].

Tactic Notation "xfun" :=
  xseq_xlet_if_needed; xstruct_if_needed;
  first [ applys xfun_nospec_lemma
        | applys xfix_nospec_lemma ].
```],
  "wpgen 식을 다루는 택틱 14": ```coq
Tactic Notation "xvars" :=
  DefinitionsForVariables.libsepvar_unfold.
```,
  "xwp_simpl": linked(117)[```coq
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
```],
  "wpgen 식을 다루는 택틱 15": linked(118)[```coq
Tactic Notation "xwp_arity_one_only" :=
  intros;
  first [ applys xwp_lemma_fun; [ reflexivity | ]
        | applys xwp_lemma_fix; [ reflexivity | ] ];
  xwp_simpl.
```],
  // xapp을 위한 추가 도구
  "xapp을 위한 추가 도구 1": [
`xapp*`는 `xapp;` `auto_star`를 편리하게 쓰기 위한 표기법입니다. `xapp*` `E`는 `xapp` `E;` `auto_star`를 편리하게 쓰기 위한 표기법입니다.
],
  "xapp을 위한 추가 도구 2": ```coq
Tactic Notation "xapp" "*" :=
  xapp; auto_star.

Tactic Notation "xapp" "*" constr(E) :=
  xapp E; auto_star.
```,
  "xapp을 위한 추가 도구 3": linked(119)[```coq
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
```],
  // 삼중쌍과 wpgen을 위한 표기법
  "삼중쌍과 wpgen을 위한 표기법 1": ```coq
Declare Scope wp_scope.
```,
  "삼중쌍과 wpgen을 위한 표기법 2": linked(120)[```coq
Notation "'PRE' H 'CODE' F 'POST' Q" :=
  (H ==> (mkstruct F) Q)
  (at level 8, H at level 0, F, Q at level 0,
   format "'[v' 'PRE'  H  '/' 'CODE'  F '/' 'POST'  Q ']'") : wp_scope.

Notation "` F" :=
  (mkstruct F)
  (at level 10,
   format "` F") : wp_scope.
```],
  "삼중쌍과 wpgen을 위한 표기법 3": linked(121)[```coq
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
```],
  // 구체적인 항을 위한 표기법
  "구체적인 항을 위한 표기법 1": [
`trm`을 위한 사용자 정의 문법은 `LibSepVar`에 정의되어 있습니다.
],
  "구체적인 항을 위한 표기법 2": ```coq
Declare Scope val_scope.
```,
  "구체적인 항을 위한 표기법 3": linked(122)[```coq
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
```],
  "test_app1": linked(123)[```coq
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
```],
  "구체적인 항을 위한 표기법 4": [
=== 구체적인 프로그램을 위한 스코프, 강제 변환, 표기법 <slf-LibSepReference-lab530>
],
  "구체적인 항을 위한 표기법 5": linked(124)[```coq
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
```],
  // 추가 분리 논리 연산자
  // 논리합: hor의 정의와 성질
  "hor": linked(125)[```coq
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
```],
  // 논리곱: hand의 정의와 성질
  "hand": linked(126)[```coq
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
```],
  // N항 함수로의 일반화
  // N항 함수와 적용을 위한 스마트 생성자
  "vars": linked(127)[```coq
Definition vars : Type := list var.
Definition vals : Type := list val.
Definition trms : Type := list trm.
```],
  "trm_apps": linked(128)[```coq
Fixpoint trm_apps (f:trm) (ts:trms) : trm :=
  match ts with
  | nil ⇒ f
  | ti::ts' ⇒ trm_apps (trm_app f ti) ts'
  end.
```],
  "trm_funs": linked(129)[```coq
Fixpoint trm_funs (xs:vars) (t:trm) : trm :=
  match xs with
  | nil ⇒ t
  | x₁::xs' ⇒ trm_fun x₁ (trm_funs xs' t)
  end.
```],
  "val_funs": linked(130)[```coq
Definition val_funs (xs:vars) (t:trm) : val :=
  match xs with
  | nil ⇒ arbitrary
  | x₁::xs' ⇒ val_fun x₁ (trm_funs xs' t)
  end.
```],
  "trm_fixs": linked(131)[```coq
Definition trm_fixs (f:var) (xs:vars) (t:trm) : trm :=
  match xs with
  | nil ⇒ arbitrary
  | x₁::xs' ⇒ trm_fix f x₁ (trm_funs xs' t)
  end.
```],
  "val_fixs": linked(132)[```coq
Definition val_fixs (f:var) (xs:vars) (t:trm) : val :=
  match xs with
  | nil ⇒ arbitrary
  | x₁::xs' ⇒ val_fix f x₁ (trm_funs xs' t)
  end.
```],
  "var_funs": linked(133)[```coq
Definition var_funs (xs:vars) (n:nat) : Prop :=
     LibList.noduplicates xs
  ∧ length xs = n
  ∧ xs ≠ nil.
```],
  "trms_vals_nil": linked(134)[```coq
Coercion trms_vals (vs:vals) : trms :=
  LibList.map trm_val vs.

Lemma trms_vals_nil :
  trms_vals nil = nil.
Proof using. auto. Qed.

Lemma trms_vals_cons : ∀ v vs,
  trms_vals (v :: vs) = trm_val v :: trms_vals vs.
Proof using. intros. unfold trms_vals. rew_listx*. Qed.

#[local] Hint Rewrite trms_vals_nil trms_vals_cons : rew_listx.
```],
  // N항 구성 요소에 대한 평가 규칙
  "subst_trm_funs": linked(135)[```coq
Lemma subst_trm_funs : ∀ xs x v t₁,
  ¬ mem x xs →
  subst x v (trm_funs xs t₁) = trm_funs xs (subst x v t₁).
Proof using.
  intros xs. induction xs as [|x xs']; introv N.
  { auto. }
  { rew_listx in N. rew_logic in N. destruct N. simpl. case_var. fequals*. }
Qed.
```],
  "eval_like_trm_funs": linked(136)[```coq
Lemma eval_like_trm_funs : ∀ xs t₁,
  xs ≠ nil →
  eval_like (val_funs xs t₁) (trm_funs xs t₁).
Proof using.
  introv N M. destruct xs; tryfalse. simpls. inverts M. applys* eval_fun.
Qed.
```],
  "eval_like_app_val_funs_cons": linked(137)[```coq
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
```],
  "eval_like_app_val_funs_one": linked(138)[```coq
Lemma eval_like_app_val_funs_one : ∀ x t₁ t₀ v,
  eval_like ((val_funs (x::nil) t₁)) t₀ →
  eval_like (subst x v t₁) (trm_app t₀ v).
Proof using.
  introv R N. applys eval_app_arg1'.
  { applys R. applys eval_val_minimal. }
  { simpl. intros ? ? (->&->). applys* eval_app_fun. }
Qed.
```],
  "eval_like_trm_apps_funs": linked(139)[```coq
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
```],
  "eval_like_trm_apps_fixs": linked(140)[```coq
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
```],
  // N항 함수와 적용을 위한 도구
  "var_funs_exec": linked(141)[```coq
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
```],
  "trms_to_vals": linked(142)[```coq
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
```],
  "N항 함수와 적용을 위한 도구 1": [
`trm_apps_of_trm` `t`는 항 `t`를 받아, 가능하다는 가정 아래 그에 대응하는 `trm_apps` `f` `ts` 꼴의 항을 반환하는 택틱입니다.
],
  "trm_apps_of_trm": linked(143)[```coq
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
```],
  "prove_eq_trm_apps": linked(144)[```coq
Ltac prove_eq_trm_apps :=
  match goal with ⊢ ?t = trm_apps _ _ ⇒
    let r := trm_apps_of_trm t in
    apply (refl_equal r) end.

Lemma prove_eq_trm_apps_demo : ∀ (f x₁ x₂ x₃:trm),
  (∀ t ts, f x₁ x₂ x₃ = trm_apps t ts → (t,ts) = (t,ts) → True) →
  True.
Proof using. intros. eapply H. prove_eq_trm_apps. Abort.
```],
  "N항 함수와 적용을 위한 도구 2": [
`trm_funs_of_trm` `t`는 항 `t`를 받아, 가능하다는 가정 아래 그에 대응하는 `trm_funs` `xs` `t₁` 꼴의 항을 반환하는 택틱입니다.
],
  "trm_funs_of_trm": linked(145)[```coq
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
```],
  "N항 함수와 적용을 위한 도구 3": [
`val_funs_of_trm` `t`는 항 `t`를 받아, 가능하다는 가정 아래 그에 대응하는 `val_funs` `xs` `t₁` 꼴의 항을 반환하는 택틱입니다.
],
  "val_funs_of_trm": linked(146)[```coq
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
```],
  "prove_eq_val_funs": linked(147)[```coq
Ltac prove_eq_val_funs :=
  match goal with ⊢ ?t = val_funs _ _ ⇒
    let r := val_funs_of_trm t in
    apply (refl_equal r) end.

Lemma prove_eq_val_funs_demo : ∀ (x₁ x₂:var) (t₀:trm),
  (∀ xs t, val_fun x₁ (trm_fun x₂ t₀) = val_funs xs t → (xs,t) = (xs,t) → True) →
  True.
Proof using. intros. eapply H. prove_eq_val_funs. Abort.
```],
  "N항 함수와 적용을 위한 도구 4": [
`val_fixs_of_trm` `t`는 항 `t`를 받아, 가능하다면 그에 대응하는 `val_fixs` `xs` `t₁` 꼴의 항을 반환하는 택틱입니다.
],
  "val_fixs_of_trm": linked(148)[```coq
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
```],
  "prove_eq_val_fix_trm_funs": linked(149)[```coq
Ltac prove_eq_val_fix_trm_funs :=
  match goal with ⊢ ?t = val_fixs _ _ _ ⇒
    let r := val_fixs_of_trm t in
    apply (refl_equal r) end.

Lemma prove_eq_val_fix_trm_funs_demo : ∀ (x₁ x₂:var) (t₀:trm),
  (∀ f xs t, val_fix f x₁ (trm_fun x₂ t₀) = val_fixs f xs t → (f,xs,t) = (f,xs,t) → True) →
  True.
Proof using. intros. eapply H. prove_eq_val_fix_trm_funs. Abort.
```],
  // 택틱 xwp의 구현
  "xwp_lemma_funs": linked(150)[```coq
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
```],
  // 배열 연산의 명세
  // 레코드 연산의 명세
  "레코드 연산의 명세 1": linked(151)[```coq
Implicit Types k : nat.
```],
  // 레코드의 표현
  "field": linked(152)[```coq
Definition field : Type := nat.
```],
  "hrecord_field": linked(153)[```coq
Definition hrecord_field : Type := (field * val).
```],
  "hrecord_fields": linked(154)[```coq
Definition hrecord_fields : Type := list hrecord_field.

Implicit Types kvs : hrecord_fields.
```],
  "레코드의 표현 1": linked(155)[```coq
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
```],
  "hrecord": linked(156)[```coq
Parameter hrecord : ∀ (kvs:hrecord_fields) (p:loc), hprop.

Notation "p '~~~>' kvs" := (hrecord kvs p)
  (at level 32) : hprop_scope.
```],
  "hrecord_not_null": linked(157)[```coq
Parameter hrecord_not_null : ∀ p kvs,
  hrecord kvs p ==> hrecord kvs p \* \[p ≠ null].
```],
  // 레코드 필드 읽기 연산
  "레코드 필드 읽기 연산 1": [
`p'.k`로 적는 `val_get_field` `k` `p`는 위치 `p`에 있는 레코드에서 필드 `k`를 읽습니다.
],
  "val_get_field": linked(158)[```coq
Parameter val_get_field : field → val.

Notation "t₁ '`.' k" :=
  (val_get_field k t₁)
  (in custom trm at level 56, k at level 0, format "t₁ '`.' k" ) : trm_scope.
```],
  "hfields_lookup": linked(159)[```coq
Fixpoint hfields_lookup (k:field) (kvs:hrecord_fields) : option val :=
  match kvs with
  | nil ⇒ None
  | (ki,vi)::kvs' ⇒ if Nat.eq_dec k ki
                       then Some vi
                       else hfields_lookup k kvs'
  end.
```],
  "triple_get_field_hrecord": linked(160)[```coq
Parameter triple_get_field_hrecord : ∀ kvs p k v,
  hfields_lookup k kvs = Some v →
  triple (val_get_field k p)
    (hrecord kvs p)
    (fun r ⇒ \[r = v] \* hrecord kvs p).
```],
  // 레코드 필드 쓰기 연산
  "레코드 필드 쓰기 연산 1": [
`Set` `p'.k` `':=` `v`로 적는 `val_set_field` `k` `p` `v`는 위치 `p`에 있는 레코드의 필드 `k`의 내용을 값 `v`로 갱신합니다.
],
  "val_set_field": linked(161)[```coq
Parameter val_set_field : field → val.

Notation "t₁ '`.' k ':=' t₂" :=
  (val_set_field k t₁ t₂)
  (in custom trm at level 56,
   k at level 0, format "t₁ '`.' k  ':='  t₂")
   : trm_scope.
```],
  "hfields_update": linked(162)[```coq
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
```],
  "triple_set_field_hrecord": linked(163)[```coq
Parameter triple_set_field_hrecord : ∀ kvs kvs' k p v,
  hfields_update k v kvs = Some kvs' →
  triple (val_set_field k p v)
    (hrecord kvs p)
    (fun _ ⇒ hrecord kvs' p).
```],
  // 레코드 할당
  "val_alloc_hrecord": linked(164)[```coq
Parameter val_alloc_hrecord : ∀ (ks:list field), trm.

Parameter triple_alloc_hrecord : ∀ ks,
  ks = nat_seq 0 (LibListExec.length ks) →
  triple (val_alloc_hrecord ks)
    \[]
    (funloc p ⇒ hrecord (LibListExec.map (fun k ⇒ (k,val_uninit)) ks) p).
```],
  "레코드 할당 1": [
#raw("`{") `k₁` `:=` `v₁` `;` `k₂` `:=` `v₂` `}`로 적는 `val_new_record_2` `k₁` `k₂` `v₁` `v₂`는 필드가 두 개인 레코드를 할당하고 그 필드들을 초기화합니다.
],
  "val_new_hrecord_2": linked(165)[```coq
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
```],
  "레코드 할당 2": [
#raw("`{") `k₁` `:=` `v₁` `;` `k₂` `:=` `v₂` `;` `k₃` `:=` `v₃` `}`로 적는 `val_new_record_3` `k₁` `k₂` `k₃` `v₁` `v₂` `v₃`는 필드가 세 개인 레코드를 할당하고 그 필드들을 초기화합니다.
],
  "val_new_hrecord_3": linked(166)[```coq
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
```],
  // 레코드 해제
  "val_dealloc_hrecord": linked(167)[```coq
Parameter val_dealloc_hrecord : val.

Notation "'delete'" :=
  (trm_val val_dealloc_hrecord)
  (in custom trm at level 0) : trm_scope.

Parameter triple_dealloc_hrecord : ∀ kvs p,
  triple (val_dealloc_hrecord p)
    (hrecord kvs p)
    (fun _ ⇒ \[]).

#[global] Hint Resolve triple_dealloc_hrecord : triple.
```],
  // 레코드 접근 연산을 지원하도록 xapp 확장하기
  "xapp_get_field_lemma": linked(168)[```coq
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
```],
  // 레코드 등식을 단순화하도록 xsimpl 확장하기
  "fequals_fields": linked(169)[```coq
Ltac fequals_fields :=
  match goal with
  | ⊢ nil = nil ⇒ reflexivity
  | ⊢ cons _ _ = cons _ _ ⇒ applys args_eq_2; [ fequals | fequals_fields ]
  end.
```],
  "xsimpl_hook_hrecord": linked(170)[```coq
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
```],
  // 데모 프로그램
  "데모 프로그램 1": linked(171)[```coq
Module DemoPrograms.
Export ProgramSyntax.
```],
  // incr의 정의와 검증
  "incr의 정의와 검증 1": [
표기법 `'p`는 `("x":var)`를 나타냅니다. 이 표기법은 `LibSepVar.v`에 정의되어 있습니다.
],
  "incr": linked(172)[```coq
Definition incr : val :=
  <{ fun 'p ⇒
     let 'n = ! 'p in
     let 'm = 'n + 1 in
     'p := 'm }>.
```],
  "triple_incr": linked(173)[```coq
Lemma triple_incr : ∀ (p:loc) (n:int),
  triple (incr p)
    (p ~~> n)
    (fun _ ⇒ (p ~~> (n+1))).
Proof using.
  xwp. xapp. xapp. xapp. xsimpl*.
Qed.
```],
  "incr의 정의와 검증 2": ```coq
#[global] Hint Resolve triple_incr : triple.
```,
  "incr의 정의와 검증 3": [
`LibSepVar.v`의 모듈 `Vars`를 임포트하여 얻은, 따옴표 없는 변수 이름을 사용하는 다른 정의.
],
  "incr'": linked(174)[```coq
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
```],
  // 감소 함수
  "decr": linked(175)[```coq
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
```],
  // mysucc의 정의와 검증
  "mysucc": linked(176)[```coq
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
```],
  // myrec의 정의와 검증
  "myfield": linked(177)[```coq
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
```],
  // myfun의 정의와 검증
  "myfun": linked(178)[```coq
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
```],
  // 인자가 여러 개인 함수의 데모
  "project_32": linked(179)[```coq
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
```],
  // Lean 판에 처음에 없던 장으로 가는 링크 (Lean 판은 그 장이 들어오기 전까지 글자만 씁니다)
  "링크 slf-WPgen": body => link(<slf-WPgen>, body),
  "링크 slf-Affine": body => link(<slf-Affine>, body),
  "링크 slf-Arrays": body => link(<slf-Arrays>, body),
)

#libsepreference(..side(ids, parts))

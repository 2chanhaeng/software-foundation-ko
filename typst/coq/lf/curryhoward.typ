// CurryHoward: 커리-하워드 대응의 형식적 전개: 이 판의 몫. 본문은 /common/lf/curryhoward.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/lf/curryhoward.typ": curryhoward
#show: chapter
#let linked = link-table(read("curryhoward.links.tsv"))

#let ids = (
  "CurryHoward": <lf-CurryHoward>,
  "논리": <lf-CurryHoward-lab372>,
  "명제": <lf-CurryHoward-lab373>,
  "증명": <lf-CurryHoward-lab374>,
  "프로그램": <lf-CurryHoward-lab377>,
  "구문": <lf-CurryHoward-lab378>,
  "타입 검사": <lf-CurryHoward-lab379>,
  "대응": <lf-CurryHoward-lab382>,
  "화살표 제거": <lf-CurryHoward-lab383>,
  "화살표 도입": <lf-CurryHoward-lab384>,
  "가정": <lf-CurryHoward-lab385>,
  "대응의 증명": <lf-CurryHoward-lab386>,
  "더 큰 체계로 대응 확장하기": <lf-CurryHoward-lab389>,
  "논리: 논리곱과 논리합 추가하기": <lf-CurryHoward-lab390>,
  "프로그램: 곱, 합, 빈 타입 추가하기": <lf-CurryHoward-lab396>,
  "확장된 대응의 증명": <lf-CurryHoward-lab400>,
  "대응의 두 번째 주요 정리 (고급)": <lf-CurryHoward-lab402>,
  "더 나아간 확장": <lf-CurryHoward-lab404>,
  "lf-Bib-S_f8_rensen-and_Urzyczyn_2006": <lf-Bib-S_f8_rensen-and_Urzyczyn_2006>,
  "Logic": <lf-Logic>,
)

#let parts = (
  // CurryHoward
  "CurryHoward 1": [
#link(<lf-ProofObjects>)[ProofObjects] 장에서 우리는 Rocq 택틱이 _증명 객체_를 구성한다는 것을 배웠습니다. 증명 객체란 Rocq의 프로그래밍 언어인 Gallina로 증거를 다루는 프로그램입니다. 택틱의 각 단계는 프로그램의 한 조각을 만드는 일에 해당하고, 완성된 증명은 증명하려는 진술을 타입으로 가지는, 완전히 구성된 항입니다. 이런 의미에서 정리를 증명하는 일은 단순히 논리적 추론의 문제가 아니라 프로그램을 작성하는 행위이기도 합니다.
],
  "CurryHoward 2": linked(1)[```coq
From Stdlib Require Import List String.
Import ListNotations.
```],
  "CurryHoward 3": linked(2)[```coq
Module Implicational.
```],
  // 논리
  // 명제
  "proposition": linked(3)[```coq
Inductive proposition :=
  | atom (id : string)
  | implies (p q : proposition)
  | false.
```],
  "not": linked(4)[```coq
Definition not (p : proposition) : proposition :=
  implies p false.

Definition true : proposition :=
  implies false false.
```],
  "ex_P": linked(5)[```coq
Definition ex_P :=
  (* P -> P *)
  implies (atom "P") (atom "P").

Definition ex_PQ :=
  (* P -> Q -> P *)
  implies (atom "P") (implies (atom "Q") (atom "P")).

Definition ex_PQR :=
  (* (P -> Q -> R) -> (P -> Q) -> P -> R *)
  implies
    (implies (atom "P") (implies (atom "Q") (atom "R")))
    (implies (implies (atom "P") (atom "Q")) (implies (atom "P") (atom "R"))).
```],
  // 증명
  "provable": linked(6)[```coq
Inductive provable : list proposition → proposition → Prop :=
  | axiom : ∀ A p,
      In p A →
      provable A p
  | implies_intro : ∀ A p q,
      provable (p :: A) q →
      provable A (implies p q)
  | implies_elim : ∀ A p q,
      provable A (implies p q) →
      provable A p →
      provable A q
  | false_elim : ∀ A p,
      provable A false →
      provable A p.
```],
  "ex_P_provable": linked(7)[```coq
Example ex_P_provable : provable [] ex_P.
(*
         -------------------- (axiom)
                p ⊢ p
         -------------------- (implies intro)
              ⊢ p -> p
*)
Proof.
  unfold ex_P. apply implies_intro.
  apply axiom. simpl. left. reflexivity.
Qed.

Example ex_PQ_provable : provable [] ex_PQ.
(*
      ------------------- (axiom)
           P, Q ⊢ P
      ------------------- (implies intro)
          P ⊢ Q -> P
      ------------------- (implies intro)
        ⊢ P -> Q -> P
*)
Proof.
  (* 수업 시간에 풀이함 *)
  unfold ex_PQ. apply implies_intro. apply implies_intro.
  apply axiom. simpl. right. left. reflexivity.
Qed.

Example ex_mp : ∀ (P Q : string),
  provable [implies (atom P) (atom Q); (atom P)] (atom Q).
(*
    ------------------- (axiom)     -------------- (axiom)
    P -> Q, P ⊢ P -> Q             P -> Q, P ⊢ P
    ---------------------------------------------- (implies elim)
                   P -> Q, P ⊢ Q
*)
Proof.
  (* 수업 시간에 풀이함 *)
  intros P Q. apply implies_elim with (atom P).
  - apply axiom. simpl. left. reflexivity.
  - apply axiom. simpl. right. left. reflexivity.
Qed.
```],
  "증명 1": [
`axiom` 규칙을 쓰고 나서 `In`에 대해 추론하는 일은 금세 지루해집니다. 다음과 같은 작은 사용자 정의 택틱으로 이를 자동화할 수 있습니다. 이 택틱에 쓰인 기법은 #link(<lf-Auto>)[Auto] 장(또는 #link(<lf-AltAuto>)[AltAuto] 장)에서 설명합니다.
],
  "by_assumption": linked(8)[```coq
Ltac by_assumption :=
  constructor;
  repeat match goal with
  | ⊢ In ?p (?h :: ?t) ⇒ simpl
  | ⊢ (?x = ?y) ∨ ?p ⇒ first [left; reflexivity | right]
  | ⊢ False ⇒ idtac "by_assumption failed: not in assumptions"; fail
  end.

Example in_assumptions : provable [atom "P"] (atom "P").
Proof.
  by_assumption.
Qed.

Example not_in_assumptions : provable [atom "Q"] (atom "P").
Proof.
  by_assumption.
Abort.

Example ex_P_provable' : provable [] ex_P.
Proof.
  unfold ex_P. apply implies_intro.
  by_assumption.
Qed.
```],
  "연습문제 ex_PQR_provable": body => [
==== 연습문제: 별 2개, 표준 (ex\_PQR\_provable) <lf-CurryHoward-lab375>

#body
],
  "ex_PQR_provable_rocq": linked(9)[```coq
Theorem ex_PQR_provable_rocq : ∀ (P Q R : Prop),
  (P → Q → R) → (P → Q) → P → R.
Proof.
  (* 여기를 채우세요 *) Admitted.
```],
  "ex_PQR_provable_nd": linked(10)[```coq
Theorem ex_PQR_provable_nd : provable [] ex_PQR.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 more_provable_propositions": body => [
==== 연습문제: 별 3개, 표준 (more\_provable\_propositions) <lf-CurryHoward-lab376>

#body
],
  "implies_trans": linked(11)[```coq
Theorem implies_trans : ∀ (P Q R : string),
  provable []
  (implies (implies (atom P) (atom Q))
           (implies (implies (atom Q) (atom R))
                    (implies (atom P) (atom R)))).
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem exfalso_quodlibet : ∀ (P : string),
  provable [] (implies false (atom P)).
Proof.
  (* 여기를 채우세요 *) Admitted.

Theorem contrapositive : ∀ (P Q : string),
  provable []
  (implies (implies (atom P) (atom Q))
           (implies (not (atom Q)) (not (atom P)))).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 프로그램
  // 구문
  "구문 1": [
- _타입 변수_는 알려지지 않은 타입을 나타내며, Rocq에서 다형적 리스트를 정의할 때 쓴 `X` `:` `Type`의 `X`와 매우 비슷합니다. 이번에도 식별자로는 Rocq의 `string`을 사용합니다.
- _화살표_는 Rocq의 `t₁` `→` `t₂`처럼 함수 타입을 나타냅니다.
],
  "type": linked(12)[```coq
Inductive type :=
  | tvar (id : string)
  | arrow (t₁ t₂ : type).
```],
  "expr": linked(13)[```coq
Inductive expr :=
  | var (id : string)
  | abs (id : string) (t : type) (e : expr)
  | app (e₁ e₂ : expr).
```],
  "e_I": linked(14)[```coq
Definition e_I : expr :=
  (* fun (x:T) => x *)
  abs "x" (tvar "T") (var "x").

Definition e_K : expr :=
  (* fun (x:T) (y:U) => x *)
  abs "x" (tvar "T") (abs "y" (tvar "U") (var "x")).

Definition e_S : expr :=
  (* fun (x:T->U->V) (y:T->U) (z:T) => x z (y z) *)
  abs "x" (arrow (tvar "T") (arrow (tvar "U") (tvar "V")))
    (abs "y" (arrow (tvar "T") (tvar "U"))
      (abs "z" (tvar "T")
        (app (app (var "x") (var "z"))
             (app (var "y") (var "z"))))).
```],
  // 타입 검사
  "tenv": linked(15)[```coq
Definition tenv := list (string × type).
```],
  "hastype": linked(16)[```coq
Inductive hastype : tenv → expr → type → Prop :=
  | t_var : ∀ E x t,
      In (x, t) E →
      hastype E (var x) t
  | t_abs : ∀ E x t₁ e t₂,
      hastype ((x, t₁) :: E) e t₂ →
      hastype E (abs x t₁ e) (arrow t₁ t₂)
  | t_app : ∀ E e₁ t₁ t₂ e₂,
      hastype E e₁ (arrow t₁ t₂) →
      hastype E e₂ t₁ →
      hastype E (app e₁ e₂) t₂.
```],
  "e_I_typable": linked(17)[```coq
Example e_I_typable :
  hastype [] e_I (arrow (tvar "T") (tvar "T")).
(*
        ---------------------------- (t-var)
               x : T ⊢ x : T
        ---------------------------- (t-abs)
        ⊢ fun (x : T) => x : T -> T
*)
Proof.
  unfold e_I. apply t_abs. by_assumption.
Qed.

Example e_K_typable :
  hastype [] e_K (arrow (tvar "T") (arrow (tvar "U") (tvar "T"))).
(*
      ------------------------------------------------ (t-var)
                   x : T, y : U ⊢ x : T
      ------------------------------------------------ (t-abs)
            x : T ⊢ fun (y : U) => x : U -> T
      ------------------------------------------------ (t-abs)
      ⊢ fun (x : T) => fun (y : U) => x : T -> U -> T
*)
Proof.
  (* 수업 시간에 풀이함 *)
  unfold e_K. apply t_abs. apply t_abs. by_assumption.
Qed.
```],
  "연습문제 e_S_typable": body => [
==== 연습문제: 별 2개, 표준 (e\_S\_typable) <lf-CurryHoward-lab380>

#body
],
  "e_S_typable": linked(18)[```coq
Theorem e_S_typable :
  hastype [] e_S
    (arrow (arrow (tvar "T") (arrow (tvar "U") (tvar "V")))
           (arrow (arrow (tvar "T") (tvar "U"))
                  (arrow (tvar "T") (tvar "V")))).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 more_typable_programs": body => [
==== 연습문제: 별 3개, 표준 (more\_typable\_programs) <lf-CurryHoward-lab381>

#body
],
  "prog_B": linked(19)[```coq
Definition prog_B :=
  (abs "g" (arrow (tvar "Y") (tvar "Z"))
    (abs "f" (arrow (tvar "X") (tvar "Y"))
      (abs "x" (tvar "X")
        (app (var "g") (app (var "f") (var "x")))))).

Theorem prog_B_typable : ∃ (T : type),
  hastype [] prog_B T.
Proof.
  (* 여기를 채우세요 *) Admitted.

Definition prog_C :=
  (abs "f" (arrow (tvar "X") (arrow (tvar "Y") (tvar "Z" )))
    (abs "y" (tvar "Y")
      (abs "x" (tvar "X")
        (app (app (var "f") (var "x")) (var "y"))))).

Theorem prog_C_typable : ∃ (T : type),
  hastype [] prog_C T.
Proof.
  (* 여기를 채우세요 *) Admitted.

Definition prog_W_type :=
  arrow (arrow (tvar "X") (arrow (tvar "X") (tvar "Y")))
        (arrow (tvar "X") (tvar "Y")).

Theorem prog_W_typable : ∃ (e : expr),
  hastype [] e prog_W_type.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 대응
  // 화살표 제거
  // 화살표 도입
  // 가정
  // 대응의 증명
  "proposition_of_type": linked(20)[```coq
Fixpoint proposition_of_type (t : type) : proposition :=
  match t with
  | tvar x ⇒ atom x
  | arrow t₁ t₂ ⇒
    implies (proposition_of_type t₁) (proposition_of_type t₂)
  end.

Example pot_XY :
  proposition_of_type
    (arrow (tvar "X") (arrow (tvar "Y") (tvar "X")))
  =
    (implies (atom "X") (implies (atom "Y") (atom "X"))).
Proof. reflexivity. Qed.
```],
  "assumptions_of_tenv": linked(21)[```coq
Definition assumptions_of_tenv (E : tenv) : list proposition :=
  map proposition_of_type (map snd E).

Example aot_XY :
  assumptions_of_tenv
    [("x"%string, tvar "X"); ("y"%string, tvar "Y")]
  =
    [atom "X"; atom "Y"].
Proof. reflexivity. Qed.
```],
  "연습문제 in_snd": body => [
==== 연습문제: 별 2개, 표준 (in\_snd) <lf-CurryHoward-lab387>

#body
],
  "in_snd": linked(22)[```coq
Lemma in_snd : ∀ (X Y Z : Type) (x : X) (y : Y) (f : Y → Z) (l : list (X×Y)),
  In (x, y) l → In (f y) (map f (map snd l)).
Proof. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 curry_howard": body => [
==== 연습문제: 별 3개, 표준 (curry\_howard) <lf-CurryHoward-lab388>

#body
],
  "curry_howard": linked(23)[```coq
Theorem curry_howard : ∀ E e t,
  hastype E e t →
  provable (assumptions_of_tenv E) (proposition_of_type t).
Proof. (* 여기를 채우세요 *) Admitted.
☐
```],
  "대응의 증명 1": linked(24)[```coq
End Implicational.
```],
  // 더 큰 체계로 대응 확장하기
  "더 큰 체계로 대응 확장하기 1": linked(25)[```coq
Module Propositional.
```],
  // 논리: 논리곱과 논리합 추가하기
  "true": linked(26)[```coq
Inductive proposition :=
  | atom (id : string)
  | implies (p q : proposition)
  | and (p q : proposition)
  | or (p q : proposition)
  | false.

Definition not (f : proposition) : proposition :=
  implies f false.

Definition true : proposition :=
  implies false false.

Definition iff (p q : proposition) :=
  and (implies p q) (implies q p).
```],
  "논리: 논리곱과 논리합 추가하기 1": linked(27)[```coq
Inductive provable : list proposition → proposition → Prop :=
  (* 처음 네 규칙은 앞에서 전개한 내용에 있던 것입니다. *)
  | axiom : ∀ A p,
      In p A →
      provable A p
  | implies_intro : ∀ A p q,
      provable (p :: A) q →
      provable A (implies p q)
  | implies_elim : ∀ A p q,
      provable A (implies p q) →
      provable A p →
      provable A q
  | false_elim : ∀ A p,
      provable A false →
      provable A p
  (* 다음 여섯 규칙은 새로운 것입니다. *)
  | and_intro : ∀ A p q,
      provable A p →
      provable A q →
      provable A (and p q)
  | and_elim_L : ∀ A p q,
      provable A (and p q) →
      provable A p
  | and_elim_R : ∀ A p q,
      provable A (and p q) →
      provable A q
  | or_intro_L : ∀ A p q,
      provable A p →
      provable A (or p q)
  | or_intro_R : ∀ A p q,
      provable A q →
      provable A (or p q)
  | or_elim : ∀ A p q r,
      provable (p :: A) r →
      provable (q :: A) r →
      provable A (or p q) →
      provable A r.

Ltac by_assumption :=
  constructor;
  repeat match goal with
  | ⊢ In ?p (?h :: ?t) ⇒ simpl
  | ⊢ (?x = ?y) ∨ ?p ⇒ first [left; reflexivity | right]
  | ⊢ False ⇒ idtac "by_assumption failed: not in assumptions"; fail
  end.
```],
  "연습문제 false_iff_inconsistency": body => [
==== 연습문제: 별 2개, 표준 (false\_iff\_inconsistency) <lf-CurryHoward-lab391>

#body
],
  "false_iff_inconsistency": linked(28)[```coq
Theorem false_iff_inconsistency : ∀ (p : proposition),
  provable [] (iff false (and p (not p))).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 and_comm": body => [
==== 연습문제: 별 2개, 표준 (and\_comm) <lf-CurryHoward-lab392>

#body
],
  "and_comm": linked(29)[```coq
Theorem and_comm : ∀ (p q : proposition),
  provable [] (iff (and p q) (and q p)).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 or_comm": body => [
==== 연습문제: 별 2개, 표준 (or\_comm) <lf-CurryHoward-lab393>

#body
],
  "or_comm": linked(30)[```coq
Theorem or_comm : ∀ (p q : proposition),
  provable [] (iff (or p q) (or q p)).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 and_distr_or": body => [
==== 연습문제: 별 3개, 표준 (and\_distr\_or) <lf-CurryHoward-lab394>

#body
],
  "and_distr_or": linked(31)[```coq
Theorem and_distr_or : ∀ (p q r : proposition),
  provable [] (iff (and p (or q r)) (or (and p q) (and p r))).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 or_distr_and": body => [
==== 연습문제: 별 3개, 표준, 선택 (or\_distr\_and) <lf-CurryHoward-lab395>

#body
],
  "or_distr_and": linked(32)[```coq
Theorem or_distr_and : ∀ (p q r : proposition),
  provable [] (iff (or p (and q r)) (and (or p q) (or p r))).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 프로그램: 곱, 합, 빈 타입 추가하기
  "sum": ```coq
Inductive sum (T₁ T₂ : Type) :=
| inl : T₁ → sum T₁ T₂
| inr : T₂ → sum T₁ T₂.
```,
  "프로그램: 곱, 합, 빈 타입 추가하기 1": ```coq
match e with (x₁ : t₁) ⇒ e₁ | (x₂ : t₂) ⇒ e₂ end
```,
  "프로그램: 곱, 합, 빈 타입 추가하기 2": linked(33)[```coq
Inductive type :=
  | tvar (id : string)
  | arrow (t₁ t₂ : type)
  | product (t₁ t₂ : type)
  | sum (t₁ t₂ : type)
  | empty.

Inductive expr :=
  | var (id : string)
  | abs (id : string) (t : type) (e : expr)
  | app (e₁ e₂ : expr)
  | magic (t : type) (e : expr)
  | pair (e₁ e₂ : expr)
  | fst (e : expr)
  | snd (e : expr)
  | inl (e₁ : expr)
  | inr (e₂ : expr)
  | case (e : expr) (id₁ : string) (t₁ : type) (e₁ : expr)
                    (id₂ : string) (t₂ : type) (e₂ : expr).
```],
  "프로그램: 곱, 합, 빈 타입 추가하기 3": linked(34)[```coq
Definition tenv := list (string × type).

Inductive hastype : tenv → expr → type → Prop :=
  (* 처음 세 규칙은 앞에서 전개한 내용에 있던 것입니다. *)
  | t_var : ∀ E x t,
      In (x, t) E →
      hastype E (var x) t
  | t_abs : ∀ E x t₁ e t₂,
      hastype ((x, t₁) :: E) e t₂ →
      hastype E (abs x t₁ e) (arrow t₁ t₂)
  | t_app : ∀ E e₁ t₁ t₂ e₂,
      hastype E e₁ (arrow t₁ t₂) →
      hastype E e₂ t₁ →
      hastype E (app e₁ e₂) t₂
  (* 다음 일곱 규칙은 새로운 것입니다. *)
  | t_magic : ∀ E e t,
      hastype E e empty →
      hastype E (magic t e) t
  | t_pair : ∀ E e₁ e₂ t₁ t₂,
      hastype E e₁ t₁ →
      hastype E e₂ t₂ →
      hastype E (pair e₁ e₂) (product t₁ t₂)
  | t_fst : ∀ E e t₁ t₂,
      hastype E e (product t₁ t₂) →
      hastype E (fst e) t₁
  | t_snd : ∀ E e t₁ t₂,
      hastype E e (product t₁ t₂) →
      hastype E (snd e) t₂
  | t_inl : ∀ E e t₁ t₂,
      hastype E e t₁ →
      hastype E (inl e) (sum t₁ t₂)
  | t_inr : ∀ E e t₁ t₂,
      hastype E e t₂ →
      hastype E (inr e) (sum t₁ t₂)
  | t_case : ∀ E e x₁ t₁ e₁ x₂ t₂ e₂ t,
      hastype E e (sum t₁ t₂) →
      hastype ((x₁, t₁) :: E) e₁ t →
      hastype ((x₂, t₂) :: E) e₂ t →
      hastype E (case e x₁ t₁ e₁ x₂ t₂ e₂) t.
```],
  "연습문제 swap_product": body => [
==== 연습문제: 별 2개, 표준 (swap\_product) <lf-CurryHoward-lab397>

#body
],
  "swap_product": linked(35)[```coq
Theorem swap_product :
  ∀ (t₁ t₂ : type), ∃ (e : expr),
    hastype [] e (arrow (product t₁ t₂) (product t₂ t₁)).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 swap_sum": body => [
==== 연습문제: 별 2개, 표준 (swap\_sum) <lf-CurryHoward-lab398>

#body
],
  "swap_sum": linked(36)[```coq
Theorem swap_sum :
  ∀ (t₁ t₂ : type), ∃ (e : expr),
    hastype [] e (arrow (sum t₁ t₂) (sum t₂ t₁)).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 product_of_sum__sum_of_product": body => [
==== 연습문제: 별 3개, 표준 (product\_of\_sum\_\_sum\_of\_product) <lf-CurryHoward-lab399>

#body
],
  "product_of_sum__sum_of_product": linked(37)[```coq
Theorem product_of_sum__sum_of_product :
  ∀ (t₁ t₂ t₃ : type), ∃ (e : expr),
    hastype [] e (arrow (product t₁ (sum t₂ t₃))
                        (sum (product t₁ t₂) (product t₁ t₃))).
Proof. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 확장된 대응의 증명
  "확장된 대응의 증명 1": linked(38)[```coq
Fixpoint proposition_of_type (t : type) : proposition :=
  match t with
  | tvar x ⇒ atom x
  | arrow t₁ t₂ ⇒
    implies (proposition_of_type t₁) (proposition_of_type t₂)
  | product t₁ t₂ ⇒
    and (proposition_of_type t₁) (proposition_of_type t₂)
  | sum t₁ t₂ ⇒
    or (proposition_of_type t₁) (proposition_of_type t₂)
  | empty ⇒ false
  end.

Definition assumptions_of_tenv (E : tenv) : list proposition :=
  map proposition_of_type (map Datatypes.snd E).
```],
  "연습문제 curry_howard_extended": body => [
==== 연습문제: 별 3개, 표준 (curry\_howard\_extended) <lf-CurryHoward-lab401>

#body
],
  "curry_howard_extended": linked(39)[```coq
Theorem curry_howard_extended : ∀ E e t,
  hastype E e t →
  provable (assumptions_of_tenv E) (proposition_of_type t).
Proof. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 대응의 두 번째 주요 정리 (고급)
  "string_of_proposition": linked(40)[```coq
Fixpoint string_of_proposition (p : proposition) : string :=
  match p with
  | atom id ⇒ "(" ++ id ++ ")"
  | implies p q ⇒
    "(implies " ++ (string_of_proposition p) ++ " "
                ++ (string_of_proposition q) ++ ")"
  | and p q ⇒
    "(and " ++ (string_of_proposition p) ++ " "
            ++ (string_of_proposition q) ++ ")"
  | or p q ⇒
    "(or " ++ (string_of_proposition p) ++ " "
           ++ (string_of_proposition q) ++ ")"
  | false ⇒ "(false)"
  end.
```],
  "type_of_proposition": linked(41)[```coq
Fixpoint type_of_proposition (p : proposition) : type :=
  match p with
  | atom id ⇒ tvar id
  | implies p q ⇒ arrow (type_of_proposition p) (type_of_proposition q)
  | and p q ⇒ product (type_of_proposition p) (type_of_proposition q)
  | or p q ⇒ sum (type_of_proposition p) (type_of_proposition q)
  | false ⇒ empty
  end.
```],
  "tenv_of_assumptions": linked(42)[```coq
Definition tenv_of_assumptions (A : list proposition) : tenv :=
  map (fun p ⇒ (string_of_proposition p, type_of_proposition p)) A.
```],
  "연습문제 curry_howard_converse": body => [
=== 연습문제: 별 4개, 고급 (curry\_howard\_converse) <lf-CurryHoward-lab403>

#body
],
  "대응의 두 번째 주요 정리 (고급) 1": [
힌트: `p`가 증명 가능하다는 증거에 대한 귀납법으로 진행하세요. (여러 개의) 귀납 경우에서는 귀납 가설을 사용해 몇몇 부분식이 존재함을 이끌어 낸 다음, 그것들을 조립해 필요한 타입을 가진 식을 만드세요.
],
  "curry_howard_converse": linked(43)[```coq
Theorem curry_howard_converse : ∀ A p,
  provable A p →
  ∃ e, hastype (tenv_of_assumptions A) e (type_of_proposition p).
Proof. (* 여기를 채우세요 *) Admitted.
☐
```],
  "대응의 두 번째 주요 정리 (고급) 2": linked(44)[```coq
End Propositional.
```],
  // 더 나아간 확장
  "더 나아간 확장 1": ```coq
(* 2026-08-24 09:55 *)
```,
)

#curryhoward(..side(ids, parts))

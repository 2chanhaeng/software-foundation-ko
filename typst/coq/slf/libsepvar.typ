// LibSepVar: 부록 - 프로그램 변수: 이 판의 몫. 본문은 /common/slf/libsepvar.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/slf/libsepvar.typ": libsepvar
#show: chapter
#let linked = link-table(read("libsepvar.links.tsv"))

#let ids = (
  "LibSepVar": <slf-LibSepVar>,
  "프로그램 변수의 표현": <slf-LibSepVar-lab583>,
  "변수의 표현": <slf-LibSepVar-lab584>,
  "case_var 택틱": <slf-LibSepVar-lab585>,
  "변수 리스트의 표현": <slf-LibSepVar-lab586>,
  "서로 다른 변수의 정의": <slf-LibSepVar-lab587>,
  "서로 다른 변수 n개 생성하기": <slf-LibSepVar-lab588>,
  "프로그램 변수를 위한 표기법": <slf-LibSepVar-lab589>,
  "정의로 표현한 프로그램 변수": <slf-LibSepVar-lab590>,
  "따옴표 기호를 쓰는 표기법으로 표현한 프로그램 변수": <slf-LibSepVar-lab591>,
  "선택 사항": <slf-LibSepVar-lab592>,
  "보너스: var_neq 택틱": <slf-LibSepVar-lab593>,
)

#let parts = (
  // LibSepVar
  "LibSepVar 1": linked(1)[```coq
Set Implicit Arguments.
From SLF Require LibListExec.
From SLF Require Export LibString LibList LibCore.
From SLF Require Import LibSepFmap LibSepTLCbuffer.
Open Scope string_scope.
Generalizable Variables A.
```],
  // 프로그램 변수의 표현
  // 변수의 표현
  "var": linked(2)[```coq
Definition var : Type := string.
```],
  "var_eq": linked(3)[```coq
Definition var_eq (s₁:var) (s₂:var) : bool :=
  if String.string_dec s₁ s₂ then true else false.
```],
  "var_eq_spec": linked(4)[```coq
Lemma var_eq_spec : ∀ s₁ s₂,
  var_eq s₁ s₂ = isTrue (s₁ = s₂).
Proof using.
  intros. unfold var_eq. case_if; rew_bool_eq¬.
Qed.

Global Opaque var.
```],
  // case_var 택틱
  "case_var 택틱 1": linked(5)[```coq
Tactic Notation "case_var" :=
  repeat rewrite var_eq_spec in *; repeat case_if.

Tactic Notation "case_var" "~" :=
  case_var; auto_tilde.

Tactic Notation "case_var" "*" :=
  case_var; auto_star.
```],
  // 변수 리스트의 표현
  // 서로 다른 변수의 정의
  "vars": linked(6)[```coq
Definition vars : Type := list var.
```],
  "var_fresh": linked(7)[```coq
Definition var_fresh (y:var) (xs:vars) : Prop := 
  ¬ mem y xs.
```],
  "var_fresh_mem_inv": linked(8)[```coq
Lemma var_fresh_mem_inv : ∀ y x xs,
  var_fresh x xs →
  mem y xs →
  x ≠ y.
Proof using. introv H M N. unfolds var_fresh. subst*. Qed.
```],
  // 서로 다른 변수 n개 생성하기
  "dummy_char": linked(9)[```coq
Definition dummy_char :=
  Ascii.ascii_of_nat 0%nat.

Fixpoint nat_to_var (n:nat) : var :=
  match n with
  | O ⇒ String.EmptyString
  | S n' ⇒ String.String dummy_char (nat_to_var n')
  end.

Lemma injective_nat_to_var :
  injective nat_to_var.
Proof using.
  intros n. induction n as [|n']; intros m E; destruct m as [|m']; tryfalse.
  { auto. }
  { inverts E. fequals¬. }
Qed.
```],
  "var_seq": linked(10)[```coq
Fixpoint var_seq (start:nat) (nb:nat) : vars :=
  match nb with
  | O ⇒ nil
  | S nb' ⇒ (nat_to_var start) :: var_seq (S start) nb'
  end.
```],
  "var_fresh_var_seq_lt": linked(11)[```coq
Section Var_seq.
Implicit Types start nb : nat.

Lemma var_fresh_var_seq_lt : ∀ (x:nat) start nb,
  (x < start)%nat →
  var_fresh (nat_to_var x) (var_seq start nb).
Proof using.
  intros. unfold var_fresh. gen start. induction nb; simpl; introv N; rew_listx.
  { auto. }
  { simpl. case_var. rew_logic. split.
    { intros E. lets: injective_nat_to_var E. math. }
    { applys IHnb. math. } }
Qed.

Lemma var_fresh_var_seq_ge : ∀ (x:nat) start nb,
  (x ≥ start+nb)%nat →
  var_fresh (nat_to_var x) (var_seq start nb).
Proof using.
  intros. unfold var_fresh. gen start. induction nb; simpl; introv N; rew_listx.
  { auto. }
  { simpl. case_var. rew_logic. split.
    { intros E. lets: injective_nat_to_var E. math. }
    { applys IHnb. math. } }
Qed.

Lemma noduplicates_var_seq : ∀ start nb,
  LibList.noduplicates (var_seq start nb).
Proof using.
  intros. gen start. induction nb; intros; simpl; rew_listx.
  { auto. }
  { split.
    { applys var_fresh_var_seq_lt. math. }
    { auto. } }
Qed.

Lemma length_var_seq : ∀ start nb,
  length (var_seq start nb) = nb.
Proof using.
  intros. gen start. induction nb; simpl; intros.
  { auto. } { rew_list. rewrite¬IHnb. }
Qed.

End Var_seq.
```],
  // 프로그램 변수를 위한 표기법
  "프로그램 변수를 위한 표기법 1": [
깊게 임베딩된(deeply-embedded) 프로그램을 작성할 때는 식별자(프로그램 변수)를 따옴표 없이 쓸 수 있으면 좋습니다. 앞으로는 "Custom Entry" 메커니즘을 써서 이를 일반적인 방식으로 할 수 있게 될지도 모릅니다. 그때까지는 식별자마다 정의 하나 또는 표기법 하나가 필요합니다
],
  // 정의로 표현한 프로그램 변수
  "정의로 표현한 프로그램 변수 1": [
이 정의들을 쓰면 문자열 표기 `"x"`를 큰따옴표나 작은따옴표 없이 쓸 수 있습니다. 하지만 지역 변수와 충돌하지 않도록 이 정의들의 스코프를 모듈로 감싸야 합니다. 예를 들어 `Module` `Export` `Foo.` `Import` `DefinitionsForVariables.` `(...)` `End` `Foo.`처럼 씁니다.
],
  "a": linked(12)[```coq
Module DefinitionsForVariables.

Definition a := ("a":var).
Definition b := ("b":var).
Definition c := ("c":var).
Definition d := ("d":var).
Definition e := ("e":var).
Definition f := ("f":var).
Definition g := ("g":var).
Definition h := ("h":var).
Definition i := ("i":var).
Definition j := ("j":var).
Definition k := ("k":var).
Definition l := ("l":var).
Definition m := ("m":var).
Definition n := ("n":var).
Definition o := ("o":var).
Definition p := ("p":var).
Definition q := ("q":var).
Definition r := ("r":var).
Definition s := ("s":var).
Definition t := ("t":var).
Definition u := ("u":var).
Definition v := ("v":var).
Definition w := ("w":var).
Definition x := ("x":var).
Definition y := ("y":var).
Definition z := ("z":var).

Definition a₁ := ("a₁":var).
Definition b₁ := ("b₁":var).
Definition c₁ := ("c₁":var).
Definition d₁ := ("d₁":var).
Definition e₁ := ("e₁":var).
Definition f₁ := ("f₁":var).
Definition g₁ := ("g₁":var).
Definition h₁ := ("h₁":var).
Definition i₁ := ("i₁":var).
Definition j₁ := ("j₁":var).
Definition k₁ := ("k₁":var).
Definition l₁ := ("l₁":var).
Definition m₁ := ("m₁":var).
Definition n₁ := ("n₁":var).
Definition o₁ := ("o₁":var).
Definition p₁ := ("p₁":var).
Definition q₁ := ("q₁":var).
Definition r₁ := ("r₁":var).
Definition s₁ := ("s₁":var).
Definition t₁ := ("t₁":var).
Definition u₁ := ("u₁":var).
Definition v₁ := ("v₁":var).
Definition w₁ := ("w₁":var).
Definition x₁ := ("x₁":var).
Definition y₁ := ("y₁":var).
Definition z₁ := ("z₁":var).

Definition a₂ := ("a₂":var).
Definition b₂ := ("b₂":var).
Definition c₂ := ("c₂":var).
Definition d₂ := ("d₂":var).
Definition e₂ := ("e₂":var).
Definition f₂ := ("f₂":var).
Definition g₂ := ("g₂":var).
Definition h₂ := ("h₂":var).
Definition i₂ := ("i₂":var).
Definition j₂ := ("j₂":var).
Definition k₂ := ("k₂":var).
Definition l₂ := ("l₂":var).
Definition m₂ := ("m₂":var).
Definition n₂ := ("n₂":var).
Definition o₂ := ("o₂":var).
Definition p₂ := ("p₂":var).
Definition q₂ := ("q₂":var).
Definition r₂ := ("r₂":var).
Definition s₂ := ("s₂":var).
Definition t₂ := ("t₂":var).
Definition u₂ := ("u₂":var).
Definition v₂ := ("v₂":var).
Definition w₂ := ("w₂":var).
Definition x₂ := ("x₂":var).
Definition y₂ := ("y₂":var).
Definition z₂ := ("z₂":var).

Definition a₃ := ("a₃":var).
Definition b₃ := ("b₃":var).
Definition c₃ := ("c₃":var).
Definition d₃ := ("d₃":var).
Definition e₃ := ("e₃":var).
Definition f₃ := ("f₃":var).
Definition g₃ := ("g₃":var).
Definition h₃ := ("h₃":var).
Definition i₃ := ("i₃":var).
Definition j₃ := ("j₃":var).
Definition k₃ := ("k₃":var).
Definition l₃ := ("l₃":var).
Definition m₃ := ("m₃":var).
Definition n₃ := ("n₃":var).
Definition o₃ := ("o₃":var).
Definition p₃ := ("p₃":var).
Definition q₃ := ("q₃":var).
Definition r₃ := ("r₃":var).
Definition s₃ := ("s₃":var).
Definition t₃ := ("t₃":var).
Definition u₃ := ("u₃":var).
Definition v₃ := ("v₃":var).
Definition w₃ := ("w₃":var).
Definition x₃ := ("x₃":var).
Definition y₃ := ("y₃":var).
Definition z₃ := ("z₃":var).
```],
  "libsepvar_unfold": linked(13)[```coq
Ltac libsepvar_unfold :=
  unfold
  a, b, c, d, e, f, g, h, i, j, k, l, m, n, o, p, q, r, s, t, u, v, w, x, y, z,
  a₁, b₁, c₁, d₁, e₁, f₁, g₁, h₁, i₁, j₁, k₁, l₁, m₁, n₁, o₁, p₁, q₁, r₁, s₁, t₁, u₁, v₁, w₁, x₁, y₁, z₁,
  a₂, b₂, c₂, d₂, e₂, f₂, g₂, h₂, i₂, j₂, k₂, l₂, m₂, n₂, o₂, p₂, q₂, r₂, s₂, t₂, u₂, v₂, w₂, x₂, y₂, z₂,
  a₃, b₃, c₃, d₃, e₃, f₃, g₃, h₃, i₃, j₃, k₃, l₃, m₃, n₃, o₃, p₃, q₃, r₃, s₃, t₃, u₃, v₃, w₃, x₃, y₃, z₃.

End DefinitionsForVariables.
```],
  // 따옴표 기호를 쓰는 표기법으로 표현한 프로그램 변수
  "따옴표 기호를 쓰는 표기법으로 표현한 프로그램 변수 1": [
`x`라는 이름의 변수를 가리킬 때 문자열 표기 `"x"`를 쓰지 않으려면, 다음 모듈을 임포트해서 쓸 수 있는 표기법 `'x`를 사용하면 됩니다.
],
  "따옴표 기호를 쓰는 표기법으로 표현한 프로그램 변수 2": linked(14)[```coq
Declare Custom Entry trm.

Module NotationForVariables.

Declare Scope trm_scope.

Notation "''a'" := ("a":var) (in custom trm at level 0) : trm_scope.
Notation "''b'" := ("b":var) (in custom trm at level 0) : trm_scope.
Notation "''c'" := ("c":var) (in custom trm at level 0) : trm_scope.
Notation "''d'" := ("d":var) (in custom trm at level 0) : trm_scope.
Notation "''e'" := ("e":var) (in custom trm at level 0) : trm_scope.
Notation "''f'" := ("f":var) (in custom trm at level 0) : trm_scope.
Notation "''g'" := ("g":var) (in custom trm at level 0) : trm_scope.
Notation "''h'" := ("h":var) (in custom trm at level 0) : trm_scope.
Notation "''i'" := ("i":var) (in custom trm at level 0) : trm_scope.
Notation "''j'" := ("j":var) (in custom trm at level 0) : trm_scope.
Notation "''k'" := ("k":var) (in custom trm at level 0) : trm_scope.
Notation "''l'" := ("l":var) (in custom trm at level 0) : trm_scope.
Notation "''m'" := ("m":var) (in custom trm at level 0) : trm_scope.
Notation "''n'" := ("n":var) (in custom trm at level 0) : trm_scope.
Notation "''o'" := ("o":var) (in custom trm at level 0) : trm_scope.
Notation "''p'" := ("p":var) (in custom trm at level 0) : trm_scope.
Notation "''q'" := ("q":var) (in custom trm at level 0) : trm_scope.
Notation "''r'" := ("r":var) (in custom trm at level 0) : trm_scope.
Notation "''s'" := ("s":var) (in custom trm at level 0) : trm_scope.
Notation "''t'" := ("t":var) (in custom trm at level 0) : trm_scope.
Notation "''u'" := ("u":var) (in custom trm at level 0) : trm_scope.
Notation "''v'" := ("v":var) (in custom trm at level 0) : trm_scope.
Notation "''w'" := ("w":var) (in custom trm at level 0) : trm_scope.
Notation "''x'" := ("x":var) (in custom trm at level 0) : trm_scope.
Notation "''y'" := ("y":var) (in custom trm at level 0) : trm_scope.
Notation "''z'" := ("z":var) (in custom trm at level 0) : trm_scope.

Notation "''a₁'" := ("a₁":var) (in custom trm at level 0) : trm_scope.
Notation "''b₁'" := ("b₁":var) (in custom trm at level 0) : trm_scope.
Notation "''c₁'" := ("c₁":var) (in custom trm at level 0) : trm_scope.
Notation "''d₁'" := ("d₁":var) (in custom trm at level 0) : trm_scope.
Notation "''e₁'" := ("e₁":var) (in custom trm at level 0) : trm_scope.
Notation "''f₁'" := ("f₁":var) (in custom trm at level 0) : trm_scope.
Notation "''g₁'" := ("g₁":var) (in custom trm at level 0) : trm_scope.
Notation "''h₁'" := ("h₁":var) (in custom trm at level 0) : trm_scope.
Notation "''i₁'" := ("i₁":var) (in custom trm at level 0) : trm_scope.
Notation "''j₁'" := ("j₁":var) (in custom trm at level 0) : trm_scope.
Notation "''k₁'" := ("k₁":var) (in custom trm at level 0) : trm_scope.
Notation "''l₁'" := ("l₁":var) (in custom trm at level 0) : trm_scope.
Notation "''m₁'" := ("m₁":var) (in custom trm at level 0) : trm_scope.
Notation "''n₁'" := ("n₁":var) (in custom trm at level 0) : trm_scope.
Notation "''o₁'" := ("o₁":var) (in custom trm at level 0) : trm_scope.
Notation "''p₁'" := ("p₁":var) (in custom trm at level 0) : trm_scope.
Notation "''q₁'" := ("q₁":var) (in custom trm at level 0) : trm_scope.
Notation "''r₁'" := ("r₁":var) (in custom trm at level 0) : trm_scope.
Notation "''s₁'" := ("s₁":var) (in custom trm at level 0) : trm_scope.
Notation "''t₁'" := ("t₁":var) (in custom trm at level 0) : trm_scope.
Notation "''u₁'" := ("u₁":var) (in custom trm at level 0) : trm_scope.
Notation "''v₁'" := ("v₁":var) (in custom trm at level 0) : trm_scope.
Notation "''w₁'" := ("w₁":var) (in custom trm at level 0) : trm_scope.
Notation "''x₁'" := ("x₁":var) (in custom trm at level 0) : trm_scope.
Notation "''y₁'" := ("y₁":var) (in custom trm at level 0) : trm_scope.
Notation "''z₁'" := ("z₁":var) (in custom trm at level 0) : trm_scope.

Notation "''a₂'" := ("a₂":var) (in custom trm at level 0) : trm_scope.
Notation "''b₂'" := ("b₂":var) (in custom trm at level 0) : trm_scope.
Notation "''c₂'" := ("c₂":var) (in custom trm at level 0) : trm_scope.
Notation "''d₂'" := ("d₂":var) (in custom trm at level 0) : trm_scope.
Notation "''e₂'" := ("e₂":var) (in custom trm at level 0) : trm_scope.
Notation "''f₂'" := ("f₂":var) (in custom trm at level 0) : trm_scope.
Notation "''g₂'" := ("g₂":var) (in custom trm at level 0) : trm_scope.
Notation "''h₂'" := ("h₂":var) (in custom trm at level 0) : trm_scope.
Notation "''i₂'" := ("i₂":var) (in custom trm at level 0) : trm_scope.
Notation "''j₂'" := ("j₂":var) (in custom trm at level 0) : trm_scope.
Notation "''k₂'" := ("k₂":var) (in custom trm at level 0) : trm_scope.
Notation "''l₂'" := ("l₂":var) (in custom trm at level 0) : trm_scope.
Notation "''m₂'" := ("m₂":var) (in custom trm at level 0) : trm_scope.
Notation "''n₂'" := ("n₂":var) (in custom trm at level 0) : trm_scope.
Notation "''o₂'" := ("o₂":var) (in custom trm at level 0) : trm_scope.
Notation "''p₂'" := ("p₂":var) (in custom trm at level 0) : trm_scope.
Notation "''q₂'" := ("q₂":var) (in custom trm at level 0) : trm_scope.
Notation "''r₂'" := ("r₂":var) (in custom trm at level 0) : trm_scope.
Notation "''s₂'" := ("s₂":var) (in custom trm at level 0) : trm_scope.
Notation "''t₂'" := ("t₂":var) (in custom trm at level 0) : trm_scope.
Notation "''u₂'" := ("u₂":var) (in custom trm at level 0) : trm_scope.
Notation "''v₂'" := ("v₂":var) (in custom trm at level 0) : trm_scope.
Notation "''w₂'" := ("w₂":var) (in custom trm at level 0) : trm_scope.
Notation "''x₂'" := ("x₂":var) (in custom trm at level 0) : trm_scope.
Notation "''y₂'" := ("y₂":var) (in custom trm at level 0) : trm_scope.
Notation "''z₂'" := ("z₂":var) (in custom trm at level 0) : trm_scope.

Notation "''a₃'" := ("a₃":var) (in custom trm at level 0) : trm_scope.
Notation "''b₃'" := ("b₃":var) (in custom trm at level 0) : trm_scope.
Notation "''c₃'" := ("c₃":var) (in custom trm at level 0) : trm_scope.
Notation "''d₃'" := ("d₃":var) (in custom trm at level 0) : trm_scope.
Notation "''e₃'" := ("e₃":var) (in custom trm at level 0) : trm_scope.
Notation "''f₃'" := ("f₃":var) (in custom trm at level 0) : trm_scope.
Notation "''g₃'" := ("g₃":var) (in custom trm at level 0) : trm_scope.
Notation "''h₃'" := ("h₃":var) (in custom trm at level 0) : trm_scope.
Notation "''i₃'" := ("i₃":var) (in custom trm at level 0) : trm_scope.
Notation "''j₃'" := ("j₃":var) (in custom trm at level 0) : trm_scope.
Notation "''k₃'" := ("k₃":var) (in custom trm at level 0) : trm_scope.
Notation "''l₃'" := ("l₃":var) (in custom trm at level 0) : trm_scope.
Notation "''m₃'" := ("m₃":var) (in custom trm at level 0) : trm_scope.
Notation "''n₃'" := ("n₃":var) (in custom trm at level 0) : trm_scope.
Notation "''o₃'" := ("o₃":var) (in custom trm at level 0) : trm_scope.
Notation "''p₃'" := ("p₃":var) (in custom trm at level 0) : trm_scope.
Notation "''q₃'" := ("q₃":var) (in custom trm at level 0) : trm_scope.
Notation "''r₃'" := ("r₃":var) (in custom trm at level 0) : trm_scope.
Notation "''s₃'" := ("s₃":var) (in custom trm at level 0) : trm_scope.
Notation "''t₃'" := ("t₃":var) (in custom trm at level 0) : trm_scope.
Notation "''u₃'" := ("u₃":var) (in custom trm at level 0) : trm_scope.
Notation "''v₃'" := ("v₃":var) (in custom trm at level 0) : trm_scope.
Notation "''w₃'" := ("w₃":var) (in custom trm at level 0) : trm_scope.
Notation "''x₃'" := ("x₃":var) (in custom trm at level 0) : trm_scope.
Notation "''y₃'" := ("y₃":var) (in custom trm at level 0) : trm_scope.
Notation "''z₃'" := ("z₃":var) (in custom trm at level 0) : trm_scope.

End NotationForVariables.
```],
  // 선택 사항
  // 보너스: var_neq 택틱
  "보너스: var_neq 택틱 1": [
`var_neq` 택틱은 `x`와 `y`가 구체적인 두 프로그램 변수일 때 `x` `≠` `y` 꼴의 호출을 증명하는 것을 돕습니다. 이 택틱은 `auto`의 힌트로 등록되어 있습니다
],
  "var_neq": linked(15)[```coq
Ltac var_neq :=
  match goal with ⊢ ?x ≠ ?y :> var ⇒
    solve [ let E := fresh in
            destruct (String.string_dec x y) as [E|E];
              [ false | apply E ] ] end.

#[global]
Hint Extern 1 (?x ≠ ?y) ⇒ var_neq.

(* 2026-08-24 10:09 *)
```],
)

#libsepvar(..side(ids, parts))

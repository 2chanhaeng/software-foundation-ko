import VersoManual
import SFVerso
import SLF.LibSepVar.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "LibSepVar: 부록 - 프로그램 변수" =>
%%%
tag := "LibSepVar"
file := "LibSepVar"
number := false
%%%

```coq (links := 1)
Set Implicit Arguments.
From SLF Require LibListExec.
From SLF Require Export LibString LibList LibCore.
From SLF Require Import LibSepFmap LibSepTLCbuffer.
Open Scope string_scope.
Generalizable Variables A.
```

# 프로그램 변수의 표현
%%%
tag := "LibSepVar-lab583"
file := "Representation-of-Program-Variables"
number := false
%%%

이 파일에는 프로그램 변수와 프로그램 변수 리스트를 다루기 위한 정의, 보조정리, 택틱, 표기법이 들어 있습니다.

## 변수의 표현
%%%
tag := "LibSepVar-lab584"
number := false
%%%

변수는 문자열로 표현합니다

```coq (links := 2)
Definition var : Type := string.
```

불리언 함수 `var_eq` `s₁` `s₂`는 두 변수를 비교합니다.

```coq (links := 3)
Definition var_eq (s₁:var) (s₂:var) : bool :=
  if String.string_dec s₁ s₂ then true else false.
```

불리언 함수 `var_eq` `s₁` `s₂`는 등식 `v₁` `=` `v₂`가 성립할 때 그리고 그때에만 `true`를 반환합니다.

```coq (links := 4)
Lemma var_eq_spec : ∀ s₁ s₂,
  var_eq s₁ s₂ = isTrue (s₁ = s₂).
Proof using.
  intros. unfold var_eq. case_if; rew_bool_eq¬.
Qed.

Global Opaque var.
```

## `case_var` 택틱
%%%
tag := "LibSepVar-lab585"
number := false
%%%

`case_var` 택틱은 목표에 나타나는 `if` `var_eq` `x` `y` `then` `..` `else` `..` 꼴의 식에 대해 경우 분석을 수행합니다.

```coq (links := 5)
Tactic Notation "case_var" :=
  repeat rewrite var_eq_spec in *; repeat case_if.

Tactic Notation "case_var" "~" :=
  case_var; auto_tilde.

Tactic Notation "case_var" "*" :=
  case_var; auto_star.
```

# 변수 리스트의 표현
%%%
tag := "LibSepVar-lab586"
file := "Representation-of-List-of-Variables"
number := false
%%%

## 서로 다른 변수의 정의
%%%
tag := "LibSepVar-lab587"
number := false
%%%

`vars`는 변수 리스트의 타입입니다

```coq (links := 6)
Definition vars : Type := list var.
```

`var_fresh` `y` `xs`는 `y`가 리스트 `xs`에 속하지 않는다는 것을 단언합니다

```coq (links := 7)
Definition var_fresh (y:var) (xs:vars) : Prop := 
  ¬ mem y xs.
```

다음 보조정리는 `x`가 리스트 `xs`에 있는 변수이고 `y`가 이 리스트 `xs`에 대해 새로운(fresh) 변수라면, `y`는 `x`와 같지 않다는 것을 말합니다.

```coq (links := 8)
Lemma var_fresh_mem_inv : ∀ y x xs,
  var_fresh x xs →
  mem y xs →
  x ≠ y.
Proof using. introv H M N. unfolds var_fresh. subst*. Qed.
```

## 서로 다른 변수 `n`개 생성하기
%%%
tag := "LibSepVar-lab588"
number := false
%%%

`nat_to_var` `n`은 `nat` 값을 서로 다른 `name` 값으로 변환합니다.

```coq (links := 9)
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
```

`var_seq` `i` `n`은 `x₁=i`이고 `xn=i+n-1`인 변수 리스트 `x₁;x₂;..;xn`을 생성합니다. 주어진 오프셋에서 시작할 수 있는 기능이 때때로 유용합니다.

```coq (links := 10)
Fixpoint var_seq (start:nat) (nb:nat) : vars :=
  match nb with
  | O ⇒ nil
  | S nb' ⇒ (nat_to_var start) :: var_seq (S start) nb'
  end.
```

다음으로 `var_seq`의 성질들을 진술합니다. 이 성질들은 이 함수가 기대한 개수의 변수를 만들어 내고, 그 변수들이 서로 모두 다르다는 것을 말합니다

```coq (links := 11)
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
```

# 프로그램 변수를 위한 표기법
%%%
tag := "LibSepVar-lab589"
file := "Notation-for-Program-Variables"
number := false
%%%

깊게 임베딩된(deeply-embedded) 프로그램을 작성할 때는 식별자(프로그램 변수)를 따옴표 없이 쓸 수 있으면 좋습니다. 앞으로는 "Custom Entry" 메커니즘을 써서 이를 일반적인 방식으로 할 수 있게 될지도 모릅니다. 그때까지는 식별자마다 정의 하나 또는 표기법 하나가 필요합니다

## 정의로 표현한 프로그램 변수
%%%
tag := "LibSepVar-lab590"
number := false
%%%

이 정의들을 쓰면 문자열 표기 `"x"`를 큰따옴표나 작은따옴표 없이 쓸 수 있습니다. 하지만 지역 변수와 충돌하지 않도록 이 정의들의 스코프를 모듈로 감싸야 합니다. 예를 들어 `Module` `Export` `Foo.` `Import` `DefinitionsForVariables.` `(...)` `End` `Foo.`처럼 씁니다.

```coq (links := 12)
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
```

이 정의들을 펼치는 택틱입니다. 이 정의들이 `simpl`을 방해하지 않게 하는 데 유용합니다.

```coq (links := 13)
Ltac libsepvar_unfold :=
  unfold
  a, b, c, d, e, f, g, h, i, j, k, l, m, n, o, p, q, r, s, t, u, v, w, x, y, z,
  a₁, b₁, c₁, d₁, e₁, f₁, g₁, h₁, i₁, j₁, k₁, l₁, m₁, n₁, o₁, p₁, q₁, r₁, s₁, t₁, u₁, v₁, w₁, x₁, y₁, z₁,
  a₂, b₂, c₂, d₂, e₂, f₂, g₂, h₂, i₂, j₂, k₂, l₂, m₂, n₂, o₂, p₂, q₂, r₂, s₂, t₂, u₂, v₂, w₂, x₂, y₂, z₂,
  a₃, b₃, c₃, d₃, e₃, f₃, g₃, h₃, i₃, j₃, k₃, l₃, m₃, n₃, o₃, p₃, q₃, r₃, s₃, t₃, u₃, v₃, w₃, x₃, y₃, z₃.

End DefinitionsForVariables.
```

## 따옴표 기호를 쓰는 표기법으로 표현한 프로그램 변수
%%%
tag := "LibSepVar-lab591"
number := false
%%%

`x`라는 이름의 변수를 가리킬 때 문자열 표기 `"x"`를 쓰지 않으려면, 다음 모듈을 임포트해서 쓸 수 있는 표기법 `'x`를 사용하면 됩니다.

```coq (links := 14)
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
```

# 선택 사항
%%%
tag := "LibSepVar-lab592"
file := "Optional-Material"
number := false
%%%

## 보너스: `var_neq` 택틱
%%%
tag := "LibSepVar-lab593"
number := false
%%%

이 택틱은 SLF 권에서 쓰이지 않습니다.

`var_neq` 택틱은 `x`와 `y`가 구체적인 두 프로그램 변수일 때 `x` `≠` `y` 꼴의 호출을 증명하는 것을 돕습니다. 이 택틱은 `auto`의 힌트로 등록되어 있습니다

```coq (links := 15)
Ltac var_neq :=
  match goal with ⊢ ?x ≠ ?y :> var ⇒
    solve [ let E := fresh in
            destruct (String.string_dec x y) as [E|E];
              [ false | apply E ] ] end.

#[global]
Hint Extern 1 (?x ≠ ?y) ⇒ var_neq.

(* 2026-08-24 10:09 *)
```

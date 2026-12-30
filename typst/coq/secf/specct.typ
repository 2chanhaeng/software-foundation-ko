// SpecCT: 암호학적 상수 시간과 추측 상수 시간: 이 판의 몫. 본문은 /common/secf/specct.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/secf/specct.typ": specct
#show: chapter
#let linked = link-table(read("specct.links.tsv"))

#let ids = (
  "SpecCT": <secf-SpecCT>,
  "암호학적 상수 시간": <secf-SpecCT-lab92>,
  "상수 시간 조건식 추가와 식 리팩터링": <secf-SpecCT-lab93>,
  "배열 추가": <secf-SpecCT-lab94>,
  "관측을 기록하도록 의미론 계측하기": <secf-SpecCT-lab95>,
  "상수 시간 보안의 정의": <secf-SpecCT-lab96>,
  "CF 보안은 만족하지만 CCT 보안은 만족하지 않는 프로그램의 예": <secf-SpecCT-lab97>,
  "암호학적 상수 시간 프로그래밍을 위한 타입 시스템": <secf-SpecCT-lab99>,
  "CCT 타입 검사기": <secf-SpecCT-lab100>,
  "비간섭성 보조정리": <secf-SpecCT-lab101>,
  "정리: 타이핑에 의한 암호학적 상수 시간 보안": <secf-SpecCT-lab102>,
  "연습문제: CCT 위반 고치기": <secf-SpecCT-lab103>,
  "연습문제: 나눗셈(상수 시간이 아닌 연산) 추가하기": <secf-SpecCT-lab107>,
  "추측 상수 시간": <secf-SpecCT-lab111>,
  "CCT 프로그램도 추측 실행에서는 안전하지 않을 수 있다": <secf-SpecCT-lab112>,
  "추측 의미론": <secf-SpecCT-lab113>,
  "추측 의미론의 구조적 성질": <secf-SpecCT-lab114>,
  "추측 상수 시간 보안의 정의": <secf-SpecCT-lab117>,
  "선택적 SLH 변환": <secf-SpecCT-lab118>,
  "sel_slh의 보안을 증명하는 핵심 아이디어: 이상적 의미론 사용하기": <secf-SpecCT-lab120>,
  "이상적 의미론의 정의": <secf-SpecCT-lab121>,
  "이상적 의미론은 추측 상수 시간을 강제한다": <secf-SpecCT-lab122>,
  "이상적 의미론에서 추측 의미론으로 가는 컴파일러로서 sel_slh의 정확성": <secf-SpecCT-lab123>,
  "선택적 SLH의 추측 상수 시간 보안": <secf-SpecCT-lab124>,
  "이 선택적 SLH 형식화는 이미 연구 수준입니다": <secf-SpecCT-lab125>,
  "추측 의미론을 위한 모나드 인터프리터 (선택 사항; 설명 없음)": <secf-SpecCT-lab126>,
  "개별 명령어를 위한 보조 함수": <secf-SpecCT-lab127>,
  "실제 추측 인터프리터": <secf-SpecCT-lab128>,
  "인터프리터의 건전성": <secf-SpecCT-lab129>,
  "다시 예제가 추측 상수 시간이 아님을 보이기": <secf-SpecCT-lab130>,
  "secf-Bib-Kocher-et_al_2019": <secf-Bib-Kocher-et_al_2019>,
  "secf-Bib-Barthe-et_al_2019": <secf-Bib-Barthe-et_al_2019>,
  "StaticIFC": <secf-StaticIFC>,
  "Noninterference": <secf-Noninterference>,
  "secf-Bib-Jasmin": <secf-Bib-Jasmin>,
  "secf-Bib-Shivakumar-et_al_2022": <secf-Bib-Shivakumar-et_al_2022>,
  "secf-Bib-Shivakumar-et_al_2023b": <secf-Bib-Shivakumar-et_al_2023b>,
  "secf-Bib-Shivakumar-et_al_2023a": <secf-Bib-Shivakumar-et_al_2023a>,
  "secf-Bib-Carruth-2018": <secf-Bib-Carruth-2018>,
  "secf-Bib-Zhang-et_al_2023": <secf-Bib-Zhang-et_al_2023>,
  "secf-Bib-Baumann-et_al_2025": <secf-Bib-Baumann-et_al_2025>,
  "secf-Bib-Baumann-et_al_2026": <secf-Bib-Baumann-et_al_2026>,
)

#let parts = (
  // SpecCT
  "invert": linked(1)[```coq
Set Warnings "-notation-overridden,-parsing,-deprecated-hint-without-locality".
From Stdlib Require Import Strings.String.
From SECF Require Import Maps.
From Stdlib Require Import Bool.Bool.
From Stdlib Require Import Arith.Arith.
From Stdlib Require Import Arith.EqNat.
From Stdlib Require Import Arith.PeanoNat. Import Nat.
From Stdlib Require Import Lia.
From Stdlib Require Import List. Import ListNotations.
Set Default Goal Selector "!".
Ltac invert H := inversion H; subst; clear H.
```],
  // 암호학적 상수 시간
  "암호학적 상수 시간 1": ```coq
if Wsecret then ... slow computation ... else skip
```,
  "암호학적 상수 시간 2": ```coq
Vsecret <- AP[Wsecret]
```,
  "암호학적 상수 시간 3": ```coq
Usecret := div Vsecret Wsecret
```,
  "암호학적 상수 시간 4": ```coq
Vsecret <- AP[Wsecret]
```,
  // 상수 시간 조건식 추가와 식 리팩터링
  "상수 시간 조건식 추가와 식 리팩터링 1": [
산술식과 불리언 식의 정의를 상호 귀납적으로 만드는 일을 피하기 위해, 불리언 식을 아예 없애고 산술식으로 인코딩합니다. nat으로 bool을 인코딩하는 방식은 C와 비슷하여, 0은 거짓을, 0이 아닌 값은 참을 뜻합니다.
],
  "binop": linked(2)[```coq
Inductive binop : Type :=
  | BinPlus | BinMinus | BinMult | BinEq | BinLe | BinAnd | BinImpl.
```],
  "상수 시간 조건식 추가와 식 리팩터링 2": [
`binop`의 의미론은 nat 위에서 직접 정의합니다. 참을 다른 방식으로 표현하는 것(0이 아닌 임의의 수)도 허용하도록 주의를 기울입니다.
],
  "not_zero": linked(3)[```coq
Definition not_zero (n : nat) : bool := negb (n =? 0).
Definition bool_to_nat (b : bool) : nat := if b then 1 else 0.

Definition eval_binop (o:binop) (n₁ n₂ : nat) : nat :=
  match o with
  | BinPlus ⇒ n₁ + n₂
  | BinMinus ⇒ n₁ - n₂
  | BinMult ⇒ n₁ × n₂
  | BinEq ⇒ bool_to_nat (n₁ =? n₂)
  | BinLe ⇒ bool_to_nat (n₁ <=? n₂)
  | BinAnd ⇒ bool_to_nat (not_zero n₁ && not_zero n₂)
  | BinImpl ⇒ bool_to_nat (negb (not_zero n₁) || not_zero n₂)
  end.

Inductive exp : Type :=
  | ANum (n : nat)
  | AId (x : string)
  | ABin (o : binop) (e₁ e₂ : exp) (* <--- 리팩터링됨 *)
  | ACTIf (b : exp) (e₁ e₂ : exp). (* <--- 새로 추가 *)
```],
  "APlus": linked(4)[```coq
Definition APlus := ABin BinPlus.
Definition AMinus := ABin BinMinus.
Definition AMult := ABin BinMult.
Definition BTrue := ANum 1.
Definition BFalse := ANum 0.
Definition BAnd := ABin BinAnd.
Definition BImpl := ABin BinImpl.
Definition BNot b := BImpl b BFalse.
Definition BOr e₁ e₂ := BImpl (BNot e₁) e₂.
Definition BEq := ABin BinEq.
Definition BNeq e₁ e₂ := BNot (BEq e₁ e₂).
Definition BLe := ABin BinLe.
Definition BGt e₁ e₂ := BNot (BLe e₁ e₂).
Definition BLt e₁ e₂ := BGt e₂ e₁.

Hint Unfold eval_binop : core.
Hint Unfold APlus AMinus AMult : core.
Hint Unfold BTrue BFalse : core.
Hint Unfold BAnd BImpl BNot BOr BEq BNeq BLe BGt BLt : core.
```],
  "상수 시간 조건식 추가와 식 리팩터링 3": [
식에 사용하는 표기법은 새로 추가된 `be` `?` `e₁` `:` `e₂` 표기법을 빼면 Imp와 같습니다.
],
  "U": linked(5)[```coq
Definition U : string := "U".
Definition V : string := "V".
Definition W : string := "W".
Definition X : string := "X".
Definition Y : string := "Y".
Definition Z : string := "Z".
Definition AP : string := "AP".
Definition AS : string := "AS".

Coercion AId : string >-> exp.
Coercion ANum : nat >-> exp.

Declare Custom Entry com.
Declare Scope com_scope.

Notation "<{ e }>" := e (at level 0, e custom com at level 99) : com_scope.
Notation "( x )" := x (in custom com, x at level 99) : com_scope.
Notation "x" := x (in custom com at level 0, x constr at level 0) : com_scope.
Notation "f x .. y" := (.. (f x) .. y)
                  (in custom com at level 0, only parsing,
                  f constr at level 0, x constr at level 9,
                  y constr at level 9) : com_scope.
Notation "x + y"   := (APlus x y) (in custom com at level 50, left associativity).
Notation "x - y"   := (AMinus x y) (in custom com at level 50, left associativity).
Notation "x * y"   := (AMult x y) (in custom com at level 40, left associativity).
Notation "'true'"  := true (at level 1).
Notation "'true'"  := BTrue (in custom com at level 0).
Notation "'false'" := false (at level 1).
Notation "'false'" := BFalse (in custom com at level 0).
Notation "x <= y"  := (BLe x y) (in custom com at level 70, no associativity).
Notation "x > y"   := (BGt x y) (in custom com at level 70, no associativity).
Notation "x < y"   := (BLt x y) (in custom com at level 70, no associativity).
Notation "x = y"   := (BEq x y) (in custom com at level 70, no associativity).
Notation "x <> y"  := (BNeq x y) (in custom com at level 70, no associativity).
Notation "x && y"  := (BAnd x y) (in custom com at level 80, left associativity).
Notation "'~' b"   := (BNot b) (in custom com at level 75, right associativity).

Open Scope com_scope.

Notation "be '?' e₁ ':' e₂"  := (ACTIf be e₁ e₂) (* <-- 새로 추가 *)
                 (in custom com at level 85, no associativity).
```],
  // 배열 추가
  "com": linked(6)[```coq
Inductive com : Type :=
  | Skip
  | Asgn (x : string) (e : exp)
  | Seq (c₁ c₂ : com)
  | If (be : exp) (c₁ c₂ : com)
  | While (be : exp) (c : com)
  | ALoad (x : string) (a : string) (i : exp) (* <--- 새로 추가 *)
  | AStore (a : string) (i : exp) (e : exp)  (* <--- 새로 추가 *).

Notation "<{{ e }}>" := e (at level 0, e custom com at level 99) : com_scope.
Notation "( x )" := x (in custom com, x at level 99) : com_scope.
Notation "x" := x (in custom com at level 0, x constr at level 0) : com_scope.
Notation "f x .. y" := (.. (f x) .. y)
                  (in custom com at level 0, only parsing,
                  f constr at level 0, x constr at level 9,
                  y constr at level 9) : com_scope.

Open Scope com_scope.

Notation "'skip'"  :=
  Skip (in custom com at level 0) : com_scope.
Notation "x := y"  :=
  (Asgn x y)
    (in custom com at level 0, x constr at level 0,
      y custom com at level 85, no associativity) : com_scope.
Notation "x ; y" :=
  (Seq x y)
    (in custom com at level 90, right associativity) : com_scope.
Notation "'if' x 'then' y 'else' z 'end'" :=
  (If x y z)
    (in custom com at level 89, x custom com at level 99,
     y at level 99, z at level 99) : com_scope.
Notation "'while' x 'do' y 'end'" :=
  (While x y)
    (in custom com at level 89, x custom com at level 99, y at level 99) : com_scope.

Notation "x '<-' a '[' i ']'" := (ALoad x a i) (* <--- 새로 추가 *)
     (in custom com at level 0, x constr at level 0,
      a constr at level 0, i custom com at level 85,
      no associativity) : com_scope.
Notation "a '[' i ']'  '<-' e"  := (AStore a i e) (* <--- 새로 추가 *)
     (in custom com at level 0, a constr at level 0,
      i custom com at level 85, e custom com at level 85,
         no associativity) : com_scope.

Definition state := total_map nat.
Definition mem := total_map (list nat). (* <--- 새로 추가 *)

Fixpoint eval (s : state) (e: exp) : nat :=
  match e with
  | ANum n ⇒ n
  | AId x ⇒ s x
  | ABin b e₁ e₂ ⇒ eval_binop b (eval s e₁) (eval s e₂)
  | <{b ? e₁ : e₂}> ⇒ if not_zero (eval s b) then eval s e₁
                           (* ^- 새로 추가 -> *)    else eval s e₂
  end.
```],
  "not_zero_eval_S": linked(7)[```coq
Lemma not_zero_eval_S : ∀ b n s,
  eval s b = S n →
  not_zero (eval s b) = true.
Proof. intros b n s H. rewrite H. reflexivity. Qed.

Lemma not_zero_eval_O : ∀ b s,
  eval s b = O →
  not_zero (eval s b) = false.
Proof. intros b s H. rewrite H. reflexivity. Qed.
```],
  "배열 추가 1": [
배열 로드에는 Rocq 라이브러리의 `nth` 함수를 사용합니다. 이 함수의 마지막 인자는 범위를 벗어난 접근에 대한 기본값입니다(우리의 의미론은 그런 접근을 막기 위해 검사를 수행하며, 기본값으로 `0`을 넘깁니다).
],
  "배열 추가 2": linked(8)[```coq
Check nth : ∀ {A : Type}, nat → list A → A → A.
```],
  "upd": linked(9)[```coq
Fixpoint upd (i:nat) (ns:list nat) (n:nat) : list nat :=
  match i, ns with
  | 0, _ :: ns' ⇒ n :: ns'
  | S i', n' :: ns' ⇒ n' :: upd i' ns' n
  | _, [] ⇒ ns
  end.
```],
  "배열 추가 3": linked(10)[```coq
Notation "ns '.[' i ']'" := (nth i ns 0)
  (at level 2, left associativity, format "ns .[ i ]").
Notation "ns '.[' i '<-' n ']'" := (upd i ns n)
  (at level 2, left associativity, format "ns .[ i  <-  n ]").
```],
  // 관측을 기록하도록 의미론 계측하기
  "observation": linked(11)[```coq
Inductive observation : Type :=
  | OBranch (b : bool)
  | OALoad (a : string) (i : nat)
  | OAStore (a : string) (i : nat).

Definition obs := list observation.
```],
  "관측을 기록하도록 의미론 계측하기 1": ```coq
<(s, m)> =[ c ]=> <(s', m', os)>
```,
  "관측을 기록하도록 의미론 계측하기 2": ```
---------------------------------  (CTE_Skip)
<(s, m)> =[ skip ]=> <(s, m, [])>
```,
  "관측을 기록하도록 의미론 계측하기 3": ```
                eval s e = n
--------------------------------------------  (CTE_Asgn)
<(s, m)> =[ x := e ]=> <(x !-> n; s, m, [])>
```,
  "관측을 기록하도록 의미론 계측하기 4": ```
       <(s, m)> =[ c₁ ]=> <(s', m', os₁)>
     <(s', m')> =[ c₂ ]=> <(s'', m'', os₂)>
------------------------------------------------  (CTE_Seq)
<(s, m)> =[ c₁ ; c₂ ]=> <(s'', m'', os₁ ++ os₂)>
```,
  "관측을 기록하도록 의미론 계측하기 5": ```
let c := if not_zero (eval s be) then c₁ else c₂ in
          <(s,m)> =[ c ]=> <(s',m',os₁)>
---------------------------------------------------  (CTE_If)
     <(s, m)> =[ if be then c₁ else c₂ end]=>
<(s', m', [OBranch (not_zero (eval s be))] ++ os₁)>
```,
  "관측을 기록하도록 의미론 계측하기 6": ```
<(s,m)> =[ if be then (c; while be do c end)
       else skip end ]=> <(s',m',os)>
---------------------------------------------  (CTE_While)
<(s,m)> =[ while be do c end ]=> <(s',m',os)>
```,
  "관측을 기록하도록 의미론 계측하기 7": ```
eval s ie = i       i < length (m a)
-------------------------------------  (CTE_ALoad)
     <(s, m)> =[ x <- a[ie] ]=>
<(x!->(m a).[i]; s, m, [OALoad a i])>
```,
  "관측을 기록하도록 의미론 계측하기 8": ```
eval s e = n     eval s ie = i    i < length (m a)
--------------------------------------------------  (CTE_AStore)
            <(s, m)> =[ a[ie] <- e ]=>
   <(s, a!->(m a).[i <- n]; m, [OAStore a i])>
```,
  "관측을 기록하도록 의미론 계측하기 9": [
- 전제에서 Rocq의 `let`과 `if-then-else`를 사용하여 `if` 규칙을 (Imp처럼 두 개가 아니라) 하나만 둡니다.
],
  "관측을 기록하도록 의미론 계측하기 10": ```coq
if be then (c; while be do c end) else skip end
```,
  "cteval": linked(12)[```coq
Reserved Notation
         "'<(' s , m ')>' '=[' c ']=>' '<(' s' , m' , os ')>'"
         (at level 40, c custom com at level 99,
          s constr, m constr, s' constr, m' constr at next level).

Inductive cteval : com → state → mem → state → mem → obs → Prop :=
  | CTE_Skip : ∀ s m,
      <(s , m)> =[ skip ]=> <(s, m, [])>
  | CTE_Asgn  : ∀ s m e n x,
      eval s e = n →
      <(s, m)> =[ x := e ]=> <(x !-> n; s, m, [])>
  | CTE_Seq : ∀ c₁ c₂ s m s' m' s'' m'' os₁ os₂,
      <(s, m)> =[ c₁ ]=> <(s', m', os₁)>  →
      <(s', m')> =[ c₂ ]=> <(s'', m'', os₂)> →
      <(s, m)>  =[ c₁ ; c₂ ]=> <(s'', m'', os₁++os₂)>
  | CTE_If : ∀ s m s' m' be c₁ c₂ os₁, (* <- 요령: if 규칙을 하나만 둠 *)
      let c := if not_zero (eval s be) then c₁ else c₂ in
      <(s, m)> =[ c ]=> <(s', m', os₁)> →
      <(s, m)> =[ if be then c₁ else c₂ end]=>
      <(s', m', [OBranch (not_zero (eval s be))] ++ os₁)>
  | CTE_While : ∀ b s m s' m' os c,
      <(s,m)> =[ if b then (c; while b do c end) else skip end ]=>
        <(s', m', os)> → (* <^- 요령: 루프를 펼쳐서 while 규칙을 하나만 둠 *)
      <(s,m)> =[ while b do c end ]=> <(s', m', os)>
  | CTE_ALoad : ∀ s m x a ie i,
      eval s ie = i →
      i < length (m a) →
      <(s, m)> =[ x <- a[ie] ]=> <(x !-> (m a).[i]; s, m, [OALoad a i])>
  | CTE_AStore : ∀ s m a ie i e n,
      eval s e = n →
      eval s ie = i →
      i < length (m a) →
      <(s, m)> =[ a[ie] <- e ]=> <(s, a !-> (m a).[i <- n]; m, [OAStore a i])>

  where "<( s , m )> =[ c ]=> <( s' , m' , os )>" := (cteval c s m s' m' os).

Hint Constructors cteval : core.
```],
  // 상수 시간 보안의 정의
  "label": linked(13)[```coq
Inductive label : Type :=
  | public
  | secret.

Definition label_map := total_map label.

Definition label_eqb (l₁ l₂ : label) : bool :=
  match l₁, l₂ with
  | public, public | secret, secret ⇒ true
  | _, _ ⇒ false
  end.

Declare Scope label_scope.
Infix "=?" := label_eqb : label_scope.
Delimit Scope label_scope with label.
Open Scope label_scope.

Lemma label_eqb_refl : ∀ {l : label}, (l =? l) = true.
Proof. intros [|]; reflexivity. Qed.

Lemma label_eqb_eq : ∀ {l₁ l₂ : label},
  (l₁ =? l₂) = true ↔ l₁ = l₂.
Proof.
  intros [|] [|]; split; intros H; try reflexivity; discriminate H.
Qed.

Lemma label_eqb_spec : ∀ l₁ l₂ : label,
  reflect (l₁ = l₂) (l₁ =? l₂).
Proof.
  intros [|] [|]; constructor; (reflexivity || discriminate).
Qed.

Lemma label_eqb_neq : ∀ {l₁ l₂ : label},
  (l₁ =? l₂) = false ↔ l₁ ≠ l₂.
Proof.
  intros l₁ l₂. destruct (label_eqb_spec l₁ l₂) as [Heq | Hneq].
  - split.
    + intros H. discriminate H.
    + intros H. exfalso. apply H. apply Heq.
  - split.
    + intros _. apply Hneq.
    + intros _. reflexivity.
Qed.
Definition pub_equiv (L : total_map label) {X:Type} (s₁ s₂ : total_map X) :=
  ∀ x:string, L x = public → s₁ x = s₂ x.

Lemma pub_equiv_refl :
  ∀ {X:Type} (L : total_map label) (s : total_map X),
  pub_equiv L s s.
Proof. intros X L s x Hx. reflexivity. Qed.

Lemma pub_equiv_sym :
  ∀ {X:Type} (L : total_map label) (s₁ s₂ : total_map X),
  pub_equiv L s₁ s₂ →
  pub_equiv L s₂ s₁.
Proof.
  unfold pub_equiv. intros X L s₁ s₂ H x Px.
  rewrite H; auto.
Qed.

Lemma pub_equiv_trans :
  ∀ {X:Type} (L : total_map label) (s₁ s₂ s₃ : total_map X),
  pub_equiv L s₁ s₂ →
  pub_equiv L s₂ s₃ →
  pub_equiv L s₁ s₃.
Proof.
  unfold pub_equiv. intros X L s₁ s₂ s₃ H₁₂ H₂₃ x Px.
  rewrite H₁₂; try rewrite H₂₃; auto.
Qed.

Lemma pub_equiv_update_secret :
  ∀ {X: Type} (L : total_map label) (s₁ s₂ : total_map X)
         (x: string) (e₁ e₂: X),
  pub_equiv L s₁ s₂ →
  L x = secret →
  pub_equiv L (x !-> e₁; s₁) (x !-> e₂; s₂).
Proof.
  unfold pub_equiv. intros X L s₁ s₂ x e H Pe Px y Py.
  destruct (String.eqb_spec x y) as [Hxy | Hxy]; subst.
  - rewrite Px in Py. discriminate.
  - repeat rewrite t_update_neq; auto.
Qed.

Lemma pub_equiv_update_public :
  ∀ {X: Type} (L : total_map label) (s₁ s₂ : total_map X)
         (x: string) {e₁ e₂: X},
  pub_equiv L s₁ s₂ →
  e₁ = e₂ →
  pub_equiv L (x !-> e₁; s₁) (x !-> e₂; s₂).
Proof.
  unfold pub_equiv. intros X L s₁ s₂ x e₁ e₂ H Eq y Py.
  destruct (String.eqb_spec x y) as [Hxy | Hxy]; subst.
  - repeat rewrite t_update_eq; auto.
  - repeat rewrite t_update_neq; auto.
Qed.
```],
  "cct_secure": linked(14)[```coq
Definition cct_secure L LA c :=
  ∀ s₁ s₂ m₁ m₂ s₁' s₂' m₁' m₂' os₁ os₂,
    pub_equiv L s₁ s₂ →
    pub_equiv LA m₁ m₂ →
    <(s₁, m₁)> =[ c ]=> <(s₁', m₁', os₁)> →
    <(s₂, m₂)> =[ c ]=> <(s₂', m₂', os₂)> →
    os₁ = os₂.
```],
  // CF 보안은 만족하지만 CCT 보안은 만족하지 않는 프로그램의 예
  "cct_insecure_load": linked(15)[```coq
Definition cct_insecure_load :=
   <{{ V <- AP[W] }}> .
```],
  "LXYZpub": linked(16)[```coq
Definition LXYZpub : label_map :=
  (X!-> public; Y!-> public; Z!-> public; __ !-> secret).

Definition LAPpub : label_map :=
  (AP!-> public; __ !-> secret).
```],
  "LXYZpub_public": linked(17)[```coq
Lemma LXYZpub_public : ∀ x,
  LXYZpub x = public → x = X ∨ x = Y ∨ x = Z.
Proof.
  unfold LXYZpub. intros x Hxyz.
  destruct (String.eqb_spec x X); auto.
  rewrite t_update_neq in Hxyz; auto.
  destruct (String.eqb_spec x Y); auto.
  rewrite t_update_neq in Hxyz; auto.
  destruct (String.eqb_spec x Z); auto.
  rewrite t_update_neq in Hxyz; auto.
  rewrite t_apply_empty in Hxyz. discriminate.
Qed.

Lemma LAPpub_public : ∀ a, LAPpub a = public → a = AP.
Proof.
  unfold LAPpub. intros a Ha.
  destruct (String.eqb_spec a AP); auto.
  rewrite t_update_neq in Ha; auto. discriminate Ha.
Qed.

Lemma LXYZpubXYZ : ∀ x,
  x = X ∨ x = Y ∨ x = Z → LXYZpub x = public.
Proof.
  intros x Hx.
  destruct Hx as [HX | HYZ]; subst.
  - reflexivity.
  - destruct HYZ as [HY | HZ]; subst; reflexivity.
Qed.
```],
  "cct_insecure_load_is_not_cct_secure": linked(18)[```coq
Example cct_insecure_load_is_not_cct_secure :
  ¬ (cct_secure LXYZpub LAPpub cct_insecure_load).
Proof.
  unfold cct_secure, cct_insecure_load; intros CTSEC.
  remember (W !-> 1; __ !-> 0) as s₁.
  remember (W !-> 2; __ !-> 0) as s₂.
  remember (AP !-> [1;2;3]; __ !-> []) as m.
  specialize (CTSEC s₁ s₂ m m).

  assert (Contra: [OALoad AP 1] = [OALoad AP 2]).
  { eapply CTSEC; subst.
    (* 공개 변수가 동치임 *)
    - apply pub_equiv_update_secret; auto.
      apply pub_equiv_refl.
    (* 공개 배열이 동치임 *)
    - apply pub_equiv_refl.
    - eapply CTE_ALoad; simpl; auto.
    - eapply CTE_ALoad; simpl; auto. }

  discriminate.
Qed.
```],
  "연습문제 cct_insecure_store_is_not_cct_secure": body => [
==== 연습문제: 별 2개, 표준 (cct\_insecure\_store\_is\_not\_cct\_secure) <secf-SpecCT-lab98>

#body
],
  "cct_insecure_store": linked(19)[```coq
Definition cct_insecure_store :=
   <{{ AS[W] <- 42 }}> .

Example cct_insecure_store_is_not_cct_secure :
  ¬ (cct_secure LXYZpub LAPpub cct_insecure_store).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 암호학적 상수 시간 프로그래밍을 위한 타입 시스템
  "암호학적 상수 시간 프로그래밍을 위한 타입 시스템 1": ```
L ⊢ be ∈ l   L ⊢ e₁ ∈ l₁    L ⊢ e₂ ∈ l₂
---------------------------------------  (T_CTIf)
  L ⊢ be?e₁:e₂ ∈ join l (join l₁ l₂)
```,
  "암호학적 상수 시간 프로그래밍을 위한 타입 시스템 2": ```
--------------  (T_Num)
L ⊢ n ∈ public
```,
  "암호학적 상수 시간 프로그래밍을 위한 타입 시스템 3": ```
-------------  (T_Id)
L ⊢ X ∈ (L X)
```,
  "암호학적 상수 시간 프로그래밍을 위한 타입 시스템 4": ```
 L ⊢ e₁ ∈ l₁      L ⊢ e₂ ∈ l₂
-------------------------------  (T_Bin)
L ⊢ (e₁ `op` e₂) ∈ (join l₁ l₂)
```,
  "join": linked(20)[```coq
Definition join (l₁ l₂ : label) : label :=
  match l₁ with
  | public ⇒ l₂
  | secret ⇒ secret
  end.

Lemma join_public : ∀ {l₁ l₂},
  join l₁ l₂ = public → l₁ = public ∧ l₂ = public.
Proof. intros [|] [|] H; try discriminate H; auto. Qed.

Lemma join_public_l : ∀ {l},
  join public l = l.
Proof. reflexivity. Qed.

Definition can_flow (l₁ l₂ : label) : bool :=
  match l₁, l₂ with
  | secret, public ⇒ false
  | _, _ ⇒ true
  end.

Lemma can_flow_secret_l : ∀ {l},
  can_flow secret l = true → l = secret.
Proof.
  intros l H. destruct l.
  - discriminate H.
  - reflexivity.
Qed.

Lemma can_flow_true_iff : ∀ {l₁ l₂},
  can_flow l₁ l₂ = true ↔ l₁ = public ∨ l₂ = secret.
Proof.
  intros l₁ l₂. split.
  - intros H. destruct l₁.
    + left. reflexivity.
    + right. destruct l₂.
      × discriminate H.
      × reflexivity.
  - intros [H | H]; subst.
    + reflexivity.
    + destruct l₁; reflexivity.
Qed.
```],
  "exp_has_label": linked(21)[```coq
Reserved Notation "L '⊢' a ∈ l" (at level 40).

Inductive exp_has_label (L:label_map) : exp → label → Prop :=
  | T_Num : ∀ n,
       L ⊢ (ANum n) \in public
  | T_Id : ∀ X,
       L ⊢ (AId X) \in (L X)
  | T_Bin : ∀ op e₁ l₁ e₂ l₂,
       L ⊢ e₁ \in l₁ →
       L ⊢ e₂ \in l₂ →
       L ⊢ (ABin op e₁ e₂) \in (join l₁ l₂)
  | T_CTIf : ∀ be l e₁ l₁ e₂ l₂,
       L ⊢ be \in l →
       L ⊢ e₁ \in l₁ →
       L ⊢ e₂ \in l₂ →
       L ⊢ <{ be ? e₁ : e₂ }> \in (join l (join l₁ l₂))

where "L '⊢' e '∈' l" := (exp_has_label L e l).

Hint Constructors exp_has_label : core.
```],
  "noninterferent_exp": linked(22)[```coq
Theorem noninterferent_exp : ∀ {L s₁ s₂ e},
  pub_equiv L s₁ s₂ →
  L ⊢ e \in public →
  eval s₁ e = eval s₂ e.
Proof.
  intros L s₁ s₂ e Heq Ht. remember public as l.
  generalize dependent Heql.
  induction Ht; simpl; intros.
  - reflexivity.
  - eapply Heq; auto.
  - eapply join_public in Heql.
    destruct Heql as [HP₁ HP₂]. subst.
    rewrite IHHt1, IHHt2; reflexivity.
  - eapply join_public in Heql.
    destruct Heql as [HP HP']. subst.
    eapply join_public in HP'.
    destruct HP' as [HP₁ HP₂]. subst.
    rewrite IHHt1, IHHt2, IHHt3; reflexivity.
Qed.
```],
  "암호학적 상수 시간 프로그래밍을 위한 타입 시스템 5": ```
-----------------  (CCT_Skip)
L ;; LA ⊢ct- skip
```,
  "암호학적 상수 시간 프로그래밍을 위한 타입 시스템 6": ```
L ⊢ e ∈ l    can_flow l (L X) = true
------------------------------------  (CCT_Asgn)
        L ;; LA ⊢ct- X := e
```,
  "암호학적 상수 시간 프로그래밍을 위한 타입 시스템 7": ```
L ;; LA ⊢ct- c₁    L ;; LA ⊢ct- c₂
----------------------------------  (CCT_Seq)
        L ;; LA ⊢ct- c₁;c₂
```,
  "암호학적 상수 시간 프로그래밍을 위한 타입 시스템 8": ```
L ⊢ be ∈ public    L ;; LA ⊢ct- c₁    L ;; LA ⊢ct- c₂
-----------------------------------------------------  (CCT_If)
       L ;; LA ⊢ct- if be then c₁ else c₂ end
```,
  "암호학적 상수 시간 프로그래밍을 위한 타입 시스템 9": ```
L ⊢ be ∈ public    L ;; LA ⊢ct- c
---------------------------------  (CCT_While)
 L ;; LA ⊢ct- while be do c end
```,
  "암호학적 상수 시간 프로그래밍을 위한 타입 시스템 10": ```
L ⊢ i ∈ public   can_flow (LA a) (L x) = true
---------------------------------------------  (CCT_ALoad)
           L ;; LA ⊢ct- x <- a[i]
```,
  "암호학적 상수 시간 프로그래밍을 위한 타입 시스템 11": ```
L ⊢ i ∈ public   L ⊢ e ∈ l   can_flow l (LA a) = true
-----------------------------------------------------  (CCT_AStore)
               L ;; LA ⊢ct- a[i] <- e
```,
  "cct_well_typed": linked(23)[```coq
Reserved Notation "L ';;' LA '⊢ct-' c" (at level 40).

Inductive cct_well_typed (L LA:label_map) : com → Prop :=
  | CCT_Skip :
      L ;; LA ⊢ct- <{{ skip }}>
  | CCT_Asgn : ∀ X e l,
      L ⊢ e \in l →
      can_flow l (L X) = true →
      L ;; LA ⊢ct- <{{ X := e }}>
  | CCT_Seq : ∀ c₁ c₂,
      L ;; LA ⊢ct- c₁ →
      L ;; LA ⊢ct- c₂ →
      L ;; LA ⊢ct- <{{ c₁ ; c₂ }}>
  | CCT_If : ∀ b c₁ c₂,
      L ⊢ b \in public →
      L ;; LA ⊢ct- c₁ →
      L ;; LA ⊢ct- c₂ →
      L ;; LA ⊢ct- <{{ if b then c₁ else c₂ end }}>
  | CCT_While : ∀ b c₁,
      L ⊢ b \in public →
      L ;; LA ⊢ct- c₁ →
      L ;; LA ⊢ct- <{{ while b do c₁ end }}>
  | CCT_ALoad : ∀ x a i,
      L ⊢ i \in public →
      can_flow (LA a) (L x) = true →
      L ;; LA ⊢ct- <{{ x <- a[i] }}>
  | CCT_AStore : ∀ a i e l,
      L ⊢ i \in public →
      L ⊢ e \in l →
      can_flow l (LA a) = true →
      L ;; LA ⊢ct- <{{ a[i] <- e }}>

where "L ;; LA '⊢ct-' c" := (cct_well_typed L LA c).

Hint Constructors cct_well_typed : core.
```],
  // CCT 타입 검사기
  "label_of_exp": linked(24)[```coq
Fixpoint label_of_exp (L:label_map) (e:exp) : label :=
  match e with
  | ANum n ⇒ public
  | AId X ⇒ L X
  | ABin _ e₁ e₂ ⇒  join (label_of_exp L e₁) (label_of_exp L e₂)
  | <{ be ? e₁ : e₂ }> ⇒ join (label_of_exp L be)
                               (join (label_of_exp L e₁)
                                     (label_of_exp L e₂))
  end.

Lemma label_of_exp_sound : ∀ L e,
  L ⊢ e \in label_of_exp L e.
Proof.
  intros L e. induction e; constructor; eauto. Qed.

Lemma label_of_exp_unique : ∀ L e l,
  L ⊢ e \in l →
  l = label_of_exp L e.
Proof.
  intros L e l H.
  induction H; simpl in *; subst; auto.
Qed.
```],
  "cct_typechecker": linked(25)[```coq
Fixpoint cct_typechecker (L LA:label_map) (c:com) : bool :=
  match c with
  | <{{ skip }}> ⇒ true
  | <{{ X := e }}> ⇒ can_flow (label_of_exp L e) (L X)
  | <{{ c₁ ; c₂ }}> ⇒ cct_typechecker L LA c₁ && cct_typechecker L LA c₂
  | <{{ if b then c₁ else c₂ end }}> ⇒
      (label_of_exp L b =? public) &&
      cct_typechecker L LA c₁ && cct_typechecker L LA c₂
  | <{{ while b do c₁ end }}> ⇒
      (label_of_exp L b =? public) && cct_typechecker L LA c₁
  | <{{ X <- a[i] }}> ⇒ (label_of_exp L i =? public) &&
                           can_flow (LA a) (L X)
  | <{{ a[i] <- e }}> ⇒ (label_of_exp L i =? public) &&
                         can_flow (label_of_exp L e) (LA a)
  end.

Theorem cct_typechecker_sound : ∀ L LA c,
  cct_typechecker L LA c = true →
  L ;; LA ⊢ct- c.
Proof.
  intros L LA c. induction c; simpl in *; econstructor;
    try rewrite andb_true_iff in *; try tauto;
    eauto using label_of_exp_sound.
  - destruct H as [H₁ H₂].
    rewrite andb_true_iff in H₁; try tauto.
    destruct H₁ as [H₁₁ H₁₂]. apply label_eqb_eq in H₁₁.
    rewrite <- H₁₁. apply label_of_exp_sound.
  - destruct H as [H₁ H₂]. rewrite andb_true_iff in H₁; tauto.
  - destruct H as [H₁ H₂]. apply label_eqb_eq in H₁.
    rewrite <- H₁. apply label_of_exp_sound.
  - destruct H as [H₁ H₂]. apply label_eqb_eq in H₁.
    rewrite <- H₁. eapply label_of_exp_sound.
  - destruct H as [H₁ H₂]. apply label_eqb_eq in H₁.
    rewrite <- H₁. eapply label_of_exp_sound.
  - destruct H as [H₁ H₂]. auto.
Qed.

Theorem cct_typechecker_complete : ∀ L LA c,
  cct_typechecker L LA c = false →
  ¬ (L ;; LA ⊢ct- c).
Proof.
  intros L LA c H Hc. induction Hc; simpl in *;
    try rewrite andb_false_iff in *;
    try tauto; try congruence.
  - apply label_of_exp_unique in H₀.
    subst. congruence.
  - destruct H; eauto. rewrite andb_false_iff in H.
    destruct H; eauto. rewrite label_eqb_neq in H.
    apply label_of_exp_unique in H₀. congruence.
  - destruct H; eauto. rewrite label_eqb_neq in H.
    apply label_of_exp_unique in H₀. congruence.
  - destruct H; eauto; try congruence.
    rewrite label_eqb_neq in H.
    apply label_of_exp_unique in H₀. congruence.
  - destruct H; eauto.
    + rewrite label_eqb_neq in H.
      apply label_of_exp_unique in H₀. congruence.
    + apply label_of_exp_unique in H₁.
      subst. congruence.
Qed.
```],
  "cct_insecure_load_ill_typed": linked(26)[```coq
Print LXYZpub. (*
= (X!-> public; Y!-> public; Z!-> public; __ !-> secret)
*)
Print cct_insecure_load. (*
= <{{ V <- AP[W] }}>
*)
Print cct_insecure_store. (*
= <{{ AS[W] <- 42 }}>
*)

Theorem cct_insecure_load_ill_typed :
  ~(LXYZpub ;; LAPpub ⊢ct- cct_insecure_load).
Proof. apply cct_typechecker_complete. reflexivity. Qed.

Theorem cct_insecure_store_ill_typed :
  ~(LXYZpub ;; LAPpub ⊢ct- cct_insecure_store).
Proof. apply cct_typechecker_complete. reflexivity. Qed.
```],
  // 비간섭성 보조정리
  "cct_well_typed_noninterferent": linked(27)[```coq
Lemma cct_well_typed_noninterferent :
  ∀ L LA c s₁ s₂ m₁ m₂ s₁' s₂' m₁' m₂' os₁ os₂,
  L ;; LA ⊢ct- c →
  pub_equiv L s₁ s₂ →
  pub_equiv LA m₁ m₂ →
  <(s₁, m₁)> =[ c ]=> <(s₁', m₁', os₁)> →
  <(s₂, m₂)> =[ c ]=> <(s₂', m₂', os₂)> →
  pub_equiv L s₁' s₂' ∧ pub_equiv LA m₁' m₂'.
Proof.
  intros L LA c s₁ s₂ m₁ m₂ s₁' s₂' m₁' m₂' os₁ os₂
    Hwt Heq Haeq Heval1 Heval2.
  generalize dependent s₂'. generalize dependent s₂.
  generalize dependent m₂'. generalize dependent m₂.
  generalize dependent os₂.
  induction Heval1;
    intros os₂' m₂ Haeq m₂' s₂ Heq s₂' Heval2;
    inversion Heval2; inversion Hwt; subst.
  (* 대부분의 경우는 cf_well_typed와 비슷함 *)
  - split; auto.
  - split; auto. destruct l.
    + rewrite (noninterferent_exp Heq H₁₀).
      eapply pub_equiv_update_public; auto.
    + apply can_flow_secret_l in H₁₁.
      eapply pub_equiv_update_secret; auto.
  - edestruct IHHeval1_2; eauto.
    + eapply IHHeval1_1; eauto.
    + eapply IHHeval1_1; eauto.
  - eapply IHHeval1; eauto.
    + subst c. destruct (eval s be); simpl; auto.
    + subst c c₄.
      rewrite (noninterferent_exp Heq H₁₁); eauto.
  - eapply IHHeval1; eauto.
  - (* 새 경우: ALoad *)
    split; eauto.
    erewrite noninterferent_exp; eauto.
    destruct (LA a) eqn:LAa.
    + eapply pub_equiv_update_public; auto.
      eapply Haeq in LAa. rewrite LAa. reflexivity.
    + apply can_flow_secret_l in H₁₅.
      eapply pub_equiv_update_secret; auto.
  - (* 새 경우: AStore *)
    split; eauto.
    destruct (LA a) eqn:LAa; simpl in ×.
    + eapply Haeq in LAa. rewrite LAa.
      destruct l; [|discriminate].
      eapply pub_equiv_update_public; auto.
      repeat erewrite (noninterferent_exp Heq); auto.
    + eapply pub_equiv_update_secret; auto.
Qed.
```],
  // 정리: 타이핑에 의한 암호학적 상수 시간 보안
  "cct_well_typed_secure": linked(28)[```coq
Print cct_secure. (*
= fun L LA c ⇒
    ∀ s1 s2 m1 m2 s1' s2' m1' m2' os1 os2,
      pub_equiv L s1 s2 →
      pub_equiv LA m1 m2 →
      <(s1, m1)> =[ c ]=> <(s1', m1', os1)> →
      <(s2, m2)> =[ c ]=> <(s2', m2', os2)> →
      os1 = os2.
*)

Theorem cct_well_typed_secure : ∀ L LA c,
  L ;; LA ⊢ct- c →
  cct_secure L LA c.
Proof.
  unfold cct_secure.
  intros L LA c Hwt s₁ s₂ m₁ m₂ s₁' s₂' m₁' m₂' os₁ os₂
    Heq Haeq Heval1 Heval2.
  generalize dependent s₂'. generalize dependent s₂.
  generalize dependent m₂'. generalize dependent m₂.
  generalize dependent os₂.
  induction Heval1; intros os₂' a₂ Haeq a₂' s₂ Heq s₂' Heval2;
    inversion Heval2; inversion Hwt; subst.
  - reflexivity.
  - reflexivity.
  - erewrite IHHeval1_2; [erewrite IHHeval1_1 | | | |];
      try reflexivity; try eassumption.
    + eapply cct_well_typed_noninterferent with (c:=c₁); eauto.
    + eapply cct_well_typed_noninterferent with (c:=c₁); eauto.
  - rewrite (noninterferent_exp Heq H₁₁).
    f_equal; auto. eapply IHHeval1; eauto.
    + subst c. destruct (eval s be); simpl; auto.
    + subst c c₄.
      rewrite (noninterferent_exp Heq H₁₁); eauto.
  - eapply IHHeval1; eauto.
  - (* 새 경우: ALoad *)
    f_equal. f_equal. eapply noninterferent_exp; eassumption.
  - (* 새 경우: AStore *)
    f_equal. f_equal. eapply noninterferent_exp; eassumption.
Qed.
```],
  "정리: 타이핑에 의한 암호학적 상수 시간 보안 1": [
대부분의 증명 경우는 #link(<secf-StaticIFC>)[StaticIFC]에 있는 `cf_well_typed`의 보안 증명과 비슷합니다. 특히 두 증명 모두 순차 경우를 증명할 때 `noninterference`를 사용합니다.
],
  // 연습문제: CCT 위반 고치기
  "cct_insecure_branch": linked(29)[```coq
Definition cct_insecure_branch : com :=
  <{{ if W = 0 then V := 42 else skip end }}>.
```],
  "cct_insecure_branch_ill_typed": linked(30)[```coq
Theorem cct_insecure_branch_ill_typed :
  ~(LXYZpub ;; LAPpub ⊢ct- cct_insecure_branch).
Proof. apply cct_typechecker_complete. reflexivity. Qed.
```],
  "연습문제 fixing_cct_insecure_branch": body => [
==== 연습문제: 별 3개, 표준 (fixing\_cct\_insecure\_branch) <secf-SpecCT-lab104>

#body
],
  "cct_fixed_branch": linked(31)[```coq
Definition cct_fixed_branch : com
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
```],
  "cct_fixed_branch_well_typed": linked(32)[```coq
Lemma cct_fixed_branch_well_typed :
  cct_typechecker LXYZpub LAPpub cct_fixed_branch = true.
Proof.
  (* 여기를 채우세요 *) Admitted.
```],
  "cct_fixed_branch_secure": linked(33)[```coq
Corollary cct_fixed_branch_secure :
  cct_secure LXYZpub LAPpub cct_fixed_branch.
Proof.
  apply cct_well_typed_secure. apply cct_typechecker_sound.
  apply cct_fixed_branch_well_typed.
Qed.
```],
  "cct_fixed_branch_equiv": linked(34)[```coq
Lemma cct_fixed_branch_equiv : ∀ s m s' m' os,
  <(s, m)> =[ cct_insecure_branch ]=> <(s', m', os)> →
  ∃ os', <(s, m)> =[ cct_fixed_branch ]=> <(s', m', os')>.
Proof.
  (* 여기를 채우세요 *) Admitted.
```],
  "cct_fixed_branch_spec": linked(35)[```coq
Lemma cct_fixed_branch_spec :
  cct_typechecker LXYZpub LAPpub cct_fixed_branch = true ∧
  (∀ s m s' m' os,
    <(s, m)> =[ cct_insecure_branch ]=> <(s', m', os)> →
    ∃ os', <(s, m)> =[ cct_fixed_branch ]=> <(s', m', os')>).
Proof.
  split.
  - apply cct_fixed_branch_well_typed.
  - apply cct_fixed_branch_equiv.
Qed.
☐
```],
  "연습문제 fixing_cct_insecure_load": body => [
==== 연습문제: 별 4개, 고급 (fixing\_cct\_insecure\_load) <secf-SpecCT-lab105>

#body
],
  "연습문제: CCT 위반 고치기 1": ```coq
Print cct_insecure_load. (*
= <{{ V <- AP[W] }}>
*)
```,
  "cct_fixed_load": linked(36)[```coq
Definition cct_fixed_load : com
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
```],
  "cct_fixed_load_well_typed": linked(37)[```coq
Lemma cct_fixed_load_well_typed :
  cct_typechecker LXYZpub LAPpub cct_fixed_load = true.
Proof.
  (* 여기를 채우세요 *) Admitted.
```],
  "연습문제: CCT 위반 고치기 2": [
- 먼저 `cct_insecure_load`의 평가를 역전(inversion)하세요. 그러면 무엇보다도 비밀 인덱스 `s` `W`가 배열의 범위 안에 있다는 것을 알 수 있습니다.
- 구체적인 변수에 대한 상태 조회와 갱신을 계산하려면 `unfold` `t_update`에 이어 `simpl`를 사용하면 됩니다.
- 마지막으로 비밀 인덱스 `s` `W`의 가능한 값에 대해 경우 분석을 하세요. 이 값은 범위 안에 있으므로 `0` 아니면 `1`뿐입니다.
],
  "cct_fixed_load_correct": linked(38)[```coq
Lemma cct_fixed_load_correct : ∀ s m a₀ a₁ s' os,
  m AP = [a₀; a₁] →
  <(s, m)> =[ cct_insecure_load ]=> <(s', m, os)> →
  ∃ s'' os',
    <(s, m)> =[ cct_fixed_load ]=> <(s'', m, os')> ∧
    s'' V = s' V.
Proof.
  (* 여기를 채우세요 *) Admitted.
```],
  "cct_fixed_load_spec": linked(39)[```coq
Lemma cct_fixed_load_spec :
  cct_typechecker LXYZpub LAPpub cct_fixed_load = true ∧
  (∀ s m a₀ a₁ s' os,
    m AP = [a₀; a₁] →
    <(s, m)> =[ cct_insecure_load ]=> <(s', m, os)> →
    ∃ s'' os',
      <(s, m)> =[ cct_fixed_load ]=> <(s'', m, os')> ∧
      s'' V = s' V).
Proof.
  split.
  - apply cct_fixed_load_well_typed.
  - apply cct_fixed_load_correct.
Qed.
☐
```],
  "연습문제 fixing_cct_insecure_store": body => [
==== 연습문제: 별 4개, 고급, 선택 (fixing\_cct\_insecure\_store) <secf-SpecCT-lab106>

#body
],
  "연습문제: CCT 위반 고치기 3": ```coq
Print cct_insecure_store. (*
= <{{ AS[W] <- 42 }}>
*)
```,
  "cct_fixed_store": linked(40)[```coq
Definition cct_fixed_store : com
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
```],
  "cct_fixed_store_well_typed": linked(41)[```coq
Lemma cct_fixed_store_well_typed :
  cct_typechecker LXYZpub LAPpub cct_fixed_store = true.
Proof.
  (* 여기를 채우세요 *) Admitted.
```],
  "cct_fixed_store_correct": linked(42)[```coq
Lemma cct_fixed_store_correct : ∀ s m a₀ a₁ s' m' os,
  m AS = [a₀; a₁] →
  <(s, m)> =[ cct_insecure_store ]=> <(s', m', os)> →
  ∃ s'' m'' os',
    <(s, m)> =[ cct_fixed_store ]=> <(s'', m'', os')> ∧
    m'' AS = m' AS.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 연습문제: 나눗셈(상수 시간이 아닌 연산) 추가하기
  "연습문제: 나눗셈(상수 시간이 아닌 연산) 추가하기 1": linked(43)[```coq
Module Div.

Inductive com : Type :=
| Skip
| Asgn (x : string) (e : exp)
| Seq (c₁ c₂ : com)
| If (be : exp) (c₁ c₂ : com)
| While (be : exp) (c : com)
| ALoad (x : string) (a : string) (i : exp)
| AStore (a : string) (i : exp) (e : exp)
| Div (x: string) (e₁ e₂: exp). (* <--- 새로 추가 *)

Open Scope com_scope.
```],
  "연습문제: 나눗셈(상수 시간이 아닌 연산) 추가하기 2": linked(44)[```coq
Notation "'skip'"  :=
  Skip (in custom com at level 0) : com_scope.
Notation "x := y"  :=
  (Asgn x y)
    (in custom com at level 0, x constr at level 0,
      y custom com at level 85, no associativity) : com_scope.
Notation "x ; y" :=
  (Seq x y)
    (in custom com at level 90, right associativity) : com_scope.
Notation "'if' x 'then' y 'else' z 'end'" :=
  (If x y z)
    (in custom com at level 89, x custom com at level 99,
     y at level 99, z at level 99) : com_scope.
Notation "'while' x 'do' y 'end'" :=
  (While x y)
    (in custom com at level 89, x custom com at level 99, y at level 99) : com_scope.
Notation "x '<-' a '[' i ']'" := (ALoad x a i)
     (in custom com at level 0, x constr at level 0,
      a constr at level 0, i custom com at level 85,
      no associativity) : com_scope.
Notation "a '[' i ']'  '<-' e"  := (AStore a i e)
     (in custom com at level 0, a constr at level 0,
      i custom com at level 85, e custom com at level 85,
         no associativity) : com_scope.
```],
  "obs": linked(45)[```coq
Notation "x := y 'div' z" := (* <--- 새로 추가 *)
  (Div x y z)
    (in custom com at level 0, x constr at level 0,
        y custom com at level 85, z custom com at level 85,
        no associativity) : com_scope.

Inductive observation : Type :=
| OBranch (b : bool)
| OALoad (a : string) (i : nat)
| OAStore (a : string) (i : nat)
| ODiv (n₁ n₂: nat). (* <--- 새로 추가 *)

Definition obs := list observation.
```],
  "연습문제: 나눗셈(상수 시간이 아닌 연산) 추가하기 3": ```
             eval s e₁ = n₁     eval s e₂ = n₂
------------------------------------------------------------  (CTE_Div)
<(s,m)> =[x := e₁ div e₂]=> <(x!->(n₁/n2);s,m,[ODiv n₁ n₂])>
```,
  "연습문제: 나눗셈(상수 시간이 아닌 연산) 추가하기 4": linked(46)[```coq
Reserved Notation
         "'<(' s , m ')>' '=[' c ']=>' '<(' s' , m' , os ')>'"
         (at level 40, c custom com at level 99,
          s constr, m constr, s' constr, m' constr at next level).

Inductive cteval : com → state → mem → state → mem → obs → Prop :=
  | CTE_Skip : ∀ s m,
      <(s , m)> =[ skip ]=> <(s, m, [])>
  | CTE_Asgn  : ∀ s m e n x,
      eval s e = n →
      <(s, m)> =[ x := e ]=> <(x !-> n; s, m, [])>
  | CTE_Seq : ∀ c₁ c₂ s m s' m' s'' m'' os₁ os₂,
      <(s, m)> =[ c₁ ]=> <(s', m', os₁)>  →
      <(s', m')> =[ c₂ ]=> <(s'', m'', os₂)> →
      <(s, m)>  =[ c₁ ; c₂ ]=> <(s'', m'', os₁++os₂)>
  | CTE_If : ∀ s m s' m' be c₁ c₂ os₁,
      let c := if not_zero (eval s be) then c₁ else c₂ in
      <(s, m)> =[ c ]=> <(s', m', os₁)> →
      <(s, m)> =[ if be then c₁ else c₂ end]=>
      <(s', m', [OBranch (not_zero (eval s be))] ++ os₁)>
  | CTE_While : ∀ b s m s' m' os c,
      <(s,m)> =[ if b then (c; while b do c end) else skip end ]=>
        <(s', m', os)> →
      <(s,m)> =[ while b do c end ]=> <(s', m', os)>
  | CTE_ALoad : ∀ s m x a ie i,
      eval s ie = i →
      i < length (m a) →
      <(s, m)> =[ x <- a[ie] ]=> <(x !-> (m a).[i]; s, m, [OALoad a i])>
  | CTE_AStore : ∀ s m a ie i e n,
      eval s e = n →
      eval s ie = i →
      i < length (m a) →
      <(s, m)> =[ a[ie] <- e ]=> <(s, a !-> (m a).[i <- n]; m, [OAStore a i])>
  | CTE_Div : ∀ s m e₁ n₁ e₂ n₂ x, (* <--- 새로 추가 *)
      eval s e₁ = n₁ →
      eval s e₂ = n₂ →
      <(s, m)> =[ x := e₁ div e₂  ]=> <(x !-> (n₁ / n₂)%nat; s, m, [ODiv n₁ n₂] )>

  where "<( s , m )> =[ c ]=> <( s' , m' , os )>" := (cteval c s m s' m' os).

Hint Constructors cteval : core.
```],
  "연습문제 cct_well_typed_div": body => [
==== 연습문제: 별 1개, 표준 (cct\_well\_typed\_div) <secf-SpecCT-lab108>

#body
],
  "manual_grade_for_cct_well_typed_div": linked(47)[```coq
Reserved Notation "L ';;' LA '⊢ct-' c" (at level 40).

Inductive cct_well_typed (L LA:label_map) : com → Prop :=
  | CCT_Skip :
      L ;; LA ⊢ct- <{{ skip }}>
  | CCT_Asgn : ∀ X e l,
      L ⊢ e \in l →
      can_flow l (L X) = true →
      L ;; LA ⊢ct- <{{ X := e }}>
  | CCT_Seq : ∀ c₁ c₂,
      L ;; LA ⊢ct- c₁ →
      L ;; LA ⊢ct- c₂ →
      L ;; LA ⊢ct- <{{ c₁ ; c₂ }}>
  | CCT_If : ∀ b c₁ c₂,
      L ⊢ b \in public →
      L ;; LA ⊢ct- c₁ →
      L ;; LA ⊢ct- c₂ →
      L ;; LA ⊢ct- <{{ if b then c₁ else c₂ end }}>
  | CCT_While : ∀ b c₁,
      L ⊢ b \in public →
      L ;; LA ⊢ct- c₁ →
      L ;; LA ⊢ct- <{{ while b do c₁ end }}>
  | CCT_ALoad : ∀ x a i,
      L ⊢ i \in public →
      can_flow (LA a) (L x) = true →
      L ;; LA ⊢ct- <{{ x <- a[i] }}>
  | CCT_AStore : ∀ a i e l,
      L ⊢ i \in public →
      L ⊢ e \in l →
      can_flow l (LA a) = true →
      L ;; LA ⊢ct- <{{ a[i] <- e }}>
(* 여기를 채우세요 *)
   (* <--- 여기에 새 타이핑 규칙을 추가하세요 *)
  where "L ;; LA '⊢ct-' c" := (cct_well_typed L LA c).
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_cct_well_typed_div : option (nat×string) := None.
☐
```],
  "연습문제: 나눗셈(상수 시간이 아닌 연산) 추가하기 5": linked(48)[```coq
Hint Constructors cct_well_typed : core.
```],
  "연습문제 cct_well_typed_div_noninterferent": body => [
==== 연습문제: 별 2개, 표준 (cct\_well\_typed\_div\_noninterferent) <secf-SpecCT-lab109>

#body
],
  "cct_well_typed_div_noninterferent": linked(49)[```coq
Theorem cct_well_typed_div_noninterferent :
  ∀ L LA c s₁ s₂ m₁ m₂ s₁' s₂' m₁' m₂' os₁ os₂,
  L ;; LA ⊢ct- c →
  pub_equiv L s₁ s₂ →
  pub_equiv LA m₁ m₂ →
  <(s₁, m₁)> =[ c ]=> <(s₁', m₁', os₁)> →
  <(s₂, m₂)> =[ c ]=> <(s₂', m₂', os₂)> →
  pub_equiv L s₁' s₂' ∧ pub_equiv LA m₁' m₂'.
Proof.
  intros L LA c s₁ s₂ m₁ m₂ s₁' s₂' m₁' m₂' os₁ os₂
    Hwt Heq Haeq Heval1 Heval2.
  generalize dependent s₂'. generalize dependent s₂.
  generalize dependent m₂'. generalize dependent m₂.
  generalize dependent os₂.
  induction Heval1;
    intros os₂' m₂ Haeq m₂' s₂ Heq s₂' Heval2;
    inversion Heval2; inversion Hwt; subst.
  - split; auto.
  - split; auto. destruct l.
    + rewrite (noninterferent_exp Heq H₁₀).
      eapply pub_equiv_update_public; auto.
    + apply can_flow_secret_l in H₁₁.
      eapply pub_equiv_update_secret; auto.
  - edestruct IHHeval1_2; eauto.
    + eapply IHHeval1_1; eauto.
    + eapply IHHeval1_1; eauto.
  - eapply IHHeval1; eauto.
    + subst c. destruct (eval s be); simpl; auto.
    + subst c c₄.
      rewrite (noninterferent_exp Heq H₁₁); eauto.
  - eapply IHHeval1; eauto.
  - split; eauto.
    erewrite noninterferent_exp; eauto.
    destruct (LA a) eqn:LAa.
    + eapply pub_equiv_update_public; auto.
      eapply Haeq in LAa. rewrite LAa. reflexivity.
    + apply can_flow_secret_l in H₁₅.
      eapply pub_equiv_update_secret; auto.
  - split; eauto.
    destruct (LA a) eqn:LAa; simpl in ×.
    + eapply Haeq in LAa. rewrite LAa.
      destruct l; [|discriminate].
      eapply pub_equiv_update_public; auto.
      repeat erewrite (noninterferent_exp Heq); auto.
    + eapply pub_equiv_update_secret; auto.
(* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제: 나눗셈(상수 시간이 아닌 연산) 추가하기 6": linked(50)[```coq
Definition cct_secure L LA c :=
  ∀ s₁ s₂ m₁ m₂ s₁' s₂' m₁' m₂' os₁ os₂,
    pub_equiv L s₁ s₂ →
    pub_equiv LA m₁ m₂ →
    <(s₁, m₁)> =[ c ]=> <(s₁', m₁', os₁)> →
    <(s₂, m₂)> =[ c ]=> <(s₂', m₂', os₂)> →
    os₁ = os₂.
```],
  "연습문제 cct_well_typed_div_secure": body => [
==== 연습문제: 별 2개, 표준 (cct\_well\_typed\_div\_secure) <secf-SpecCT-lab110>

#body
],
  "cct_well_typed_div_secure": linked(51)[```coq
Theorem cct_well_typed_div_secure : ∀ L LA c,
  L ;; LA ⊢ct- c →
  cct_secure L LA c.
Proof.
  unfold cct_secure.
  intros L LA c Hwt s₁ s₂ m₁ m₂ s₁' s₂' m₁' m₂' os₁ os₂
    Heq Haeq Heval1 Heval2.
  generalize dependent s₂'. generalize dependent s₂.
  generalize dependent m₂'. generalize dependent m₂.
  generalize dependent os₂.
  induction Heval1; intros os₂' a₂ Haeq a₂' s₂ Heq s₂' Heval2;
    inversion Heval2; inversion Hwt; subst.
  - reflexivity.
  - reflexivity.
  - erewrite IHHeval1_2; [erewrite IHHeval1_1 | | | |];
      try reflexivity; try eassumption.
    + eapply cct_well_typed_div_noninterferent with (c:=c₁); eauto.
    + eapply cct_well_typed_div_noninterferent with (c:=c₁); eauto.
  - rewrite (noninterferent_exp Heq H₁₁).
    f_equal; auto. eapply IHHeval1; eauto.
    + subst c. destruct (eval s be); simpl; auto.
    + subst c c₄.
      rewrite (noninterferent_exp Heq H₁₁); eauto.
  - eapply IHHeval1; eauto.
  - f_equal. f_equal. eapply noninterferent_exp; eassumption.
  - f_equal. f_equal. eapply noninterferent_exp; eassumption.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제: 나눗셈(상수 시간이 아닌 연산) 추가하기 7": linked(52)[```coq
End Div.
```],
  // 추측 상수 시간
  // CCT 프로그램도 추측 실행에서는 안전하지 않을 수 있다
  "spec_insecure_prog": linked(53)[```coq
Definition spec_insecure_prog :=
  <{{ if Y < 3 then (* <- 이 검사는 Y >= 3일 때 추측 실패할 수 있음! *)
        X <- AP[Y]; (* <- 추측에 의한 범위 밖 접근이
                          공개 변수 X에 _비밀_을 로드함 *)
        if X ≤ 5   (* <- 추측 실행 중에 X를 누출함 *)
        then X := 5
        else skip end
      else skip end }}> .
```],
  "spec_insecure_prog_is_ct_well_typed": linked(54)[```coq
Example spec_insecure_prog_is_ct_well_typed :
  LXYZpub ;; LAPpub ⊢ct- spec_insecure_prog.
Proof. apply cct_typechecker_sound. reflexivity. Qed.
```],
  "spec_insecure_prog_2": linked(55)[```coq
Definition spec_insecure_prog_2 :=
  <{{ X := 0;
      Y := 0;
      while Y < 3 do
        Z <- AP[Y];
        X := X + Z;
        Y := Y + 1
      end;
      if X ≤ 5 then X := 5 else skip end }}> .

Example spec_insecure_prog_2_is_ct_well_typed :
  LXYZpub ;; LAPpub ⊢ct- spec_insecure_prog_2.
Proof. apply cct_typechecker_sound. reflexivity. Qed.
```],
  // 추측 의미론
  "direction": linked(56)[```coq
Inductive direction :=
| DStep  (* 공격자가 올바른 분기를 선택함 *)
| DForce (* 공격자가 잘못된 분기를 택하도록 강제함 *)
| DLoad (a : string) (i : nat)   (* 추측에 의한 범위 밖(OOB) 배열 접근용 *)
| DStore (a : string) (i : nat). (* 공격자가 배열과 인덱스를 선택함 *)

Definition dirs := list direction.
```],
  "추측 의미론 1": ```
-----------------------------------  (Spec_Skip)
<(s,m,b,[])> =[skip]=> <(s,m,b,[])>
```,
  "추측 의미론 2": ```
              eval s e = n
-----------------------------------------  (Spec_Asgn)
<(s,m,b,[])> =[x:=e]=> <(x!->n;s,m,b,[])>
```,
  "추측 의미론 3": ```
        <(s,m,b,ds₁)> =[c₁]=> <(s',m',b',os₁)>
     <(s',m',b',ds₂)> =[c₂]=> <(s'',m'',b'',os₂)>
------------------------------------------------------  (Spec_Seq)
<(s,m,b,ds₁++ds₂)> =[c₁;c₂]=> <(s'',m'',b'',os₁++os₂)>
```,
  "추측 의미론 4": ```
  <(s,m,b,ds)> =[ if be then (c; while be do c end)
          else skip end ]=> <(s',m',b',os)>
-----------------------------------------------------  (Spec_While)
<(s,m,b,ds)> =[ while be do c end ]=> <(s',m',b',os)>
```,
  "추측 의미론 5": ```
 let c := if not_zero (eval s be) then c₁ else c₂ in
       <(s,m,b,ds)> =[ c ]=> <(s',m',b',os₁)>
-----------------------------------------------------  (Spec_If)
<(s,m,b, DStep::ds)> =[ if be then c₁ else c₂ end ]=>
 <(s',m',b', [OBranch (not_zero (eval s be))]++os₁)>
```,
  "추측 의미론 6": ```
 let c := if not_zero (eval s be) then c₂ else c₁ in
     <(s,m,true,ds)> =[ c ]=> <(s',m',true,os₁)>
------------------------------------------------------  (Spec_If_F)
<(s,m,b, DForce::ds)> =[ if be then c₁ else c₂ end ]=>
<(s',m',true, [OBranch (not_zero (eval s be))]++os₁)>
```,
  "추측 의미론 7": ```
    eval s ie = i      i < length(m a)
------------------------------------------  (Spec_ALoad)
  <(s, m, b, [DStep])> =[ x <- a[ie] ]=>
<(x !-> (m a).[i]; s, m, b, [OALoad a i])>
```,
  "추측 의미론 8": ```
eval s ie = i   i >= length(m a)   i' < length(m a')
----------------------------------------------------  (Spec_ALoad_U)
  <(s, m, true, [DLoad a' i'])> =[ x <- a[ie] ]=>
  <(x !-> (m a').[i']; s, m, true, [OALoad a i])>
```,
  "추측 의미론 9": ```
eval s e = n    eval s ie = i    i < length(m a)
------------------------------------------------  (Spec_AStore)
     <(s, m, b, [DStep])> =[ a[ie] <- e ]=>
<(s, a !-> (m a).[i <- n]; m, b, [OAStore a i])>
```,
  "추측 의미론 10": ```
            eval s e = n     eval s ie = i
         i >= length(m a)   i' < length(m a')
------------------------------------------------------  (Spec_AStore_U)
   <(s, m, true, [DStore a' i'])> =[ a[ie] <- e ]=>
<(s, a' !-> (m a').[i' <- n]; m, true, [OAStore a i])>
```,
  "spec_insecure_store_then_load": linked(57)[```coq
Definition spec_insecure_store_then_load :=
  <{{ if Y < 2 then (* <- 이 검사는 Y >= 2일 때 추측 실패할 수 있음! *)
        AS[Y] <- W; (* <- 추측에 의한 범위 밖 저장이 비밀 W를
                          공개 배열 AP의 인덱스 0에 쓸 수 있음 *)
        X <- AP[0]; (* <- 그러면 이 범위 안의 공개 로드가
                          그 비밀을 X로 로드함 *)
        if X ≤ 5 then X := 5 else skip end (* <- 추측 실행 중에 X를 누출함 *)
      else skip end }}>.
```],
  "spec_eval": linked(58)[```coq
Reserved Notation
  "'<(' s , m , b , ds ')>' '=[' c ']=>' '<(' s' , m' , bb , os ')>'"
  (at level 40, c custom com at level 99,
   s constr, m constr, s' constr, m' constr at next level).

Inductive spec_eval : com → state → mem → bool → dirs →
                             state → mem → bool → obs → Prop :=
  | Spec_Skip : ∀ s m b,
      <(s, m, b, [])> =[ skip ]=> <(s, m, b, [])>
  | Spec_Asgn  : ∀ s m b e n x,
      eval s e = n →
      <(s, m, b, [])> =[ x := e ]=> <(x !-> n; s, m, b, [])>
  | Spec_Seq : ∀ c₁ c₂ s m b s' m' b' s'' m'' b'' os₁ os₂ ds₁ ds₂,
      <(s, m, b, ds₁)> =[ c₁ ]=> <(s', m', b', os₁)>  →
      <(s', m', b', ds₂)> =[ c₂ ]=> <(s'', m'', b'', os₂)> →
      <(s, m, b, ds₁++ds₂)>  =[ c₁ ; c₂ ]=> <(s'', m'', b'', os₁++os₂)>
  | Spec_If : ∀ s m b s' m' b' be c₁ c₂ os₁ ds,
      let c := (if (not_zero (eval s be)) then c₁ else c₂) in
      <(s, m, b, ds)> =[ c ]=> <(s', m', b', os₁)> →
      <(s, m, b, DStep :: ds)> =[ if be then c₁ else c₂ end ]=>
      <(s', m', b', [OBranch (not_zero (eval s be))] ++ os₁)>
  | Spec_If_F : ∀ s m b s' m' be c₁ c₂ os₁ ds,
      let c := (if (not_zero (eval s be)) then c₂ else c₁) in
      (* ^- 분기가 뒤바뀜 *)
      <(s, m, true, ds)> =[ c ]=> <(s', m', true, os₁)> →
      <(s, m, b, DForce :: ds)> =[ if be then c₁ else c₂ end ]=>
      <(s', m', true, [OBranch (not_zero (eval s be))] ++ os₁)>
  | Spec_While : ∀ be s m b ds s' m' b' os c,
      <(s, m, b, ds)> =[ if be then (c; while be do c end) else skip end ]=>
      <(s', m', b', os)> →
      <(s, m, b, ds)> =[ while be do c end ]=> <(s', m', b', os)>
  | Spec_ALoad : ∀ s m b x a ie i,
      eval s ie = i →
      i < length (m a) →
      <(s, m, b, [DStep])> =[ x <- a[ie] ]=>
      <(x !-> (m a).[i]; s, m, b, [OALoad a i])>
  | Spec_ALoad_U : ∀ s m x a ie i a' i',
      eval s ie = i →
      i ≥ length (m a) →
      i' < length (m a') →
      <(s, m, true, [DLoad a' i'])> =[ x <- a[ie] ]=>
      <(x !-> (m a').[i']; s, m, true, [OALoad a i])>
  | Spec_AStore : ∀ s m b a ie i e n,
      eval s e = n →
      eval s ie = i →
      i < length (m a) →
      <(s, m, b, [DStep])> =[ a[ie] <- e ]=>
      <(s, a !-> (m a).[i <- n]; m, b, [OAStore a i])>
  | Spec_AStore_U : ∀ s m a ie i e n a' i',
      eval s e = n →
      eval s ie = i →
      i ≥ length (m a) →
      i' < length (m a') →
      <(s, m, true, [DStore a' i'])> =[ a[ie] <- e ]=>
      <(s, a' !-> (m a').[i' <- n]; m, true, [OAStore a i])>

  where "<( s , m , b , ds )> =[ c ]=> <( s' , m' , bb , os )>" :=
    (spec_eval c s m b ds s' m' bb os).

Hint Constructors spec_eval : core.
```],
  // 추측 의미론의 구조적 성질
  "연습문제 speculation_bit_monotonic": body => [
==== 연습문제: 별 1개, 표준 (speculation\_bit\_monotonic) <secf-SpecCT-lab115>

#body
],
  "speculation_bit_monotonic": linked(59)[```coq
Lemma speculation_bit_monotonic :
  ∀ c s a b ds s' a' b' os,
  <(s, a, b, ds)> =[ c ]=> <(s', a', b', os)> →
  b = true →
  b' = true.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "speculation_needs_force": linked(60)[```coq
Lemma speculation_needs_force :
  ∀ c s a b ds s' a' b' os,
  <(s, a, b, ds)> =[ c ]=> <(s', a', b', os)> →
  b = false →
  b' = true →
  In DForce ds.
Proof.
  intros c s a b ds s' a' b' os Heval Hb Hb'.
  induction Heval; subst; simpl; eauto; try discriminate.
  apply in_or_app. destruct b'; eauto.
Qed.
```],
  "seq_spec_eval": linked(61)[```coq
Definition seq_spec_eval (c :com) (s :state) (m :mem)
    (s' :state) (m' :mem) (os :obs) : Prop :=
  ∃ ds, (∀ d, In d ds → d = DStep) ∧
    <(s, m, false, ds)> =[ c ]=> <(s', m', false, os)>.
```],
  "cteval_equiv_seq_spec_eval": linked(62)[```coq
Lemma cteval_equiv_seq_spec_eval : ∀ c s m s' m' os,
  seq_spec_eval c s m s' m' os ↔ <(s, m)> =[ c ]=> <(s', m', os)>.
Proof.
  intros c s m s' m' os. unfold seq_spec_eval. split; intros H.
  - (* -> *)
    destruct H as [ds [Hstep Heval]].
    induction Heval; try (now econstructor; eauto).
    + (* Spec_Seq *)
      eapply CTE_Seq.
      × eapply IHHeval1. intros d HdIn.
        assert (L: In d ds₁ ∨ In d ds₂) by (left; assumption).
        eapply in_or_app in L. eapply Hstep in L. assumption.
      × eapply IHHeval2. intros d HdIn.
        assert (L: In d ds₁ ∨ In d ds₂) by (right; assumption).
        eapply in_or_app in L. eapply Hstep in L. assumption.
    + (* Spec_If *)
      eapply CTE_If. destruct (eval s be) eqn:Eqbe.
      × eapply IHHeval. intros d HdIn.
        apply (in_cons DStep d) in HdIn.
        apply Hstep in HdIn. assumption.
      × eapply IHHeval. intros d HdIn.
        apply (in_cons DStep d) in HdIn.
        apply Hstep in HdIn. assumption.
    + (* Spec_IF_F; 모순 *)
      exfalso.
      assert (L: ~(DForce = DStep)) by discriminate.
      apply L. apply (Hstep DForce). apply in_eq.
    + (* Spec_ALoad_U; 모순 *)
      exfalso.
      assert (L: ~(DLoad a' i' = DStep)) by discriminate.
      apply L. apply (Hstep (DLoad a' i')). apply in_eq.
    + (* Spec_AStore_U; 모순 *)
      exfalso.
      assert (L: ~(DStore a' i' = DStep)) by discriminate.
      apply L. apply (Hstep (DStore a' i')). apply in_eq.
  - (* <- *)
    induction H.
    + (* CTE_Skip *)
      ∃ []; split; [| eapply Spec_Skip].
      simpl. intros d Contra; destruct Contra.
    + (* CTE_Asgn *)
      ∃ []; split; [| eapply Spec_Asgn; assumption].
      simpl. intros d Contra; destruct Contra.
    + (* CTE_Seq *)
      destruct IHcteval1 as [ds₁ [Hds1 Heval1]].
      destruct IHcteval2 as [ds₂ [Hds2 Heval2]].
      ∃ (ds₁ ++ ds₂). split; [| eapply Spec_Seq; eassumption].
      intros d HdIn. apply in_app_or in HdIn.
      destruct HdIn as [Hin1 | Hin2].
      × apply Hds1 in Hin1. assumption.
      × apply Hds2 in Hin2. assumption.
    + (* CTE_If *)
      destruct IHcteval as [ds [Hds Heval]].
      ∃ (DStep :: ds). split.
      × intros d HdIn. apply in_inv in HdIn.
        destruct HdIn as [Heq | HIn];
          [symmetry; assumption | apply Hds; assumption].
      × subst c. eapply Spec_If. eauto.
    + (* CTE_While *)
      destruct IHcteval as [ds [Hds Heval]].
      ∃ ds. split; [assumption |].
      eapply Spec_While; assumption.
    + (* CTE_ALoad *)
      ∃ [DStep]. split.
      × simpl. intros d HdIn.
        destruct HdIn as [Heq | Contra]; [| destruct Contra].
        symmetry. assumption.
      × eapply Spec_ALoad; assumption.
    + (* CTE_AStore *)
      ∃ [DStep]. split.
      × simpl. intros d HdIn.
        destruct HdIn as [Heq | Contra]; [| destruct Contra].
        symmetry. assumption.
      × eapply Spec_AStore; assumption.
Qed.
```],
  "연습문제 ct_well_typed_seq_spec_eval_ct_secure": body => [
==== 연습문제: 별 1개, 표준 (ct\_well\_typed\_seq\_spec\_eval\_ct\_secure) <secf-SpecCT-lab116>

#body
],
  "ct_well_typed_seq_spec_eval_ct_secure": linked(63)[```coq
Corollary ct_well_typed_seq_spec_eval_ct_secure :
  ∀ L LA c s₁ s₂ m₁ m₂ s₁' s₂' m₁' m₂' os₁ os₂,
  L ;; LA ⊢ct- c →
  pub_equiv L s₁ s₂ →
  pub_equiv LA m₁ m₂ →
  seq_spec_eval c s₁ m₁ s₁' m₁' os₁ →
  seq_spec_eval c s₂ m₂ s₂' m₂' os₂ →
  os₁ = os₂.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 추측 상수 시간 보안의 정의
  "spec_ct_secure": linked(64)[```coq
Definition spec_ct_secure L LA c :=
  ∀ s₁ s₂ m₁ m₂ s₁' s₂' m₁' m₂' b₁' b₂' os₁ os₂ ds,
    pub_equiv L s₁ s₂ →
    pub_equiv LA m₁ m₂ →
    <(s₁, m₁, false, ds)> =[ c ]=> <(s₁', m₁', b₁', os₁)> →
    <(s₂, m₂, false, ds)> =[ c ]=> <(s₂', m₂', b₂', os₂)> →
    os₁ = os₂.
```],
  "추측 상수 시간 보안의 정의 1": ```coq
Print spec_insecure_prog. (*
= <{{ if Y < 3 then
        X <- AP[Y];
        if X ≤ 5 then X := 5 else skip end
      else skip end }}>
*)
```,
  "spec_insecure_prog_is_spec_insecure": linked(65)[```coq
Example spec_insecure_prog_is_spec_insecure :
  ~(spec_ct_secure LXYZpub LAPpub spec_insecure_prog).
Proof.
  unfold spec_insecure_prog. intros Hcs.
  remember (Y!-> 3; __ !-> 0) as s.
  remember (AP!-> [0;1;2]; AS!-> [4;1]; __ !-> []) as m₁.
  remember (AP!-> [0;1;2]; AS!-> [7;1]; __ !-> []) as m₂.
  remember (DForce :: [DLoad AS 0] ++ [DStep]) as ds.
  assert (Heval1:
            <(s, m₁, false, ds )> =[ spec_insecure_prog ]=>
            <( X!-> 5; X!-> 4; s, m₁, true,
               [OBranch false] ++ [OALoad AP 3] ++ [OBranch true] ++ [])>).
  { unfold spec_insecure_prog; subst.
    eapply Spec_If_F. eapply Spec_Seq.
    - eapply Spec_ALoad_U; simpl; eauto.
    - eapply Spec_If; simpl; auto. }
  assert (Heval2:
            <(s, m₂, false, ds )> =[ spec_insecure_prog ]=>
            <( X!-> 7; s, m₂, true,
               [OBranch false] ++ [OALoad AP 3] ++ [OBranch false] ++ [])>).
  { unfold spec_insecure_prog; subst.
    eapply Spec_If_F. eapply Spec_Seq.
    - eapply Spec_ALoad_U; simpl; eauto.
    - eapply Spec_If; simpl; auto. }
  subst. eapply Hcs in Heval1.
  + eapply Heval1 in Heval2. discriminate.
  + eapply pub_equiv_refl.
  + apply pub_equiv_update_public; auto.
    apply pub_equiv_update_secret; auto.
    apply pub_equiv_refl.
Qed.
```],
  "추측 상수 시간 보안의 정의 2": ```coq
Print spec_insecure_store_then_load. (*
= <{{ if Y < 2 then
        AS[Y] <- W;
        X <- AP[0];
        if X ≤ 5 then X := 5 else skip end
      else skip end }}>
*)
```,
  "spec_insecure_store_then_load_is_spec_insecure": linked(66)[```coq
Example spec_insecure_store_then_load_is_spec_insecure :
  ~(spec_ct_secure LXYZpub LAPpub spec_insecure_store_then_load).
Proof.
  unfold spec_insecure_store_then_load. intros Hcs.
  remember (W!-> 4; Y!-> 2; __ !-> 0) as s₁.
  remember (W!-> 7; Y!-> 2; __ !-> 0) as s₂.
  remember (AP!-> [0;1;2]; AS!-> [4;1]; __ !-> []) as m.
  remember (DForce :: [DStore AP 0] ++ [DStep] ++ [DStep]) as ds.
  assert (Heval1:
            <(s₁, m, false, ds )> =[ spec_insecure_store_then_load ]=>
            <( X!-> 5; X!-> 4; s₁, AP!-> [4;1;2]; m, true,
               [OBranch false] ++ [OAStore AS 2] ++ [OALoad AP 0]
                 ++ [OBranch true] ++ [])>).
  { unfold spec_insecure_store_then_load; subst.
    eapply Spec_If_F. eapply Spec_Seq.
    - eapply Spec_AStore_U; simpl; eauto.
    - eapply Spec_Seq.
      + eapply Spec_ALoad; simpl; eauto.
      + eapply Spec_If; simpl; auto. }
  assert (Heval2:
            <(s₂, m, false, ds )> =[ spec_insecure_store_then_load ]=>
            <( X!-> 7; s₂, AP!-> [7;1;2]; m, true,
               [OBranch false] ++ [OAStore AS 2] ++ [OALoad AP 0]
                 ++ [OBranch false] ++ [])>).
  { unfold spec_insecure_store_then_load; subst.
    eapply Spec_If_F. eapply Spec_Seq.
    - eapply Spec_AStore_U; simpl; eauto.
    - eapply Spec_Seq.
      + eapply Spec_ALoad; simpl; eauto.
      + eapply Spec_If; simpl; auto. }
  subst. eapply Hcs in Heval1.
  + eapply Heval1 in Heval2. discriminate.
  + apply pub_equiv_update_secret; auto. apply pub_equiv_refl.
  + apply pub_equiv_refl.
Qed.
```],
  // 선택적 SLH 변환
  "msf": linked(67)[```coq
Definition msf : string := "msf". (* 추측 실패 플래그 변수 *)
```],
  "sel_slh": linked(68)[```coq
Fixpoint sel_slh (L:label_map) (c:com) :=
  match c with
  | <{{if be then c₁ else c₂ end}}> ⇒
      <{{if be then msf := (be ? msf : 1); (* <- 플래그 추적 *)
                    sel_slh L c₁
               else msf := (be ? 1 : msf); (* <- 플래그 추적 *)
                    sel_slh L c₂ end}}>
  | <{{while be do c end}}> ⇒
      <{{while be do
           msf := (be ? msf : 1); (* <- 플래그 추적 *)
           sel_slh L c end;
         msf := (be ? 1 : msf)}}> (* <- 플래그 추적 *)
  | <{{x <- a[i]}}> ⇒
      if L x =? public
      then <{{x <- a[i]; (* ↓ 공개 로드 값 마스킹 *)
              x := (msf ≠ 0) ? 0 : x}}>
      else <{{x <- a[i]}}>
  | <{{c₁; c₂}}> ⇒ <{{sel_slh L c₁; sel_slh L c₂}}>
  | _ ⇒ c
  end.
```],
  "sel_slh_spec_insecure_prog": linked(69)[```coq
Print spec_insecure_prog. (*
= <{{ if Y < 3 then
        X <- AP[Y];
        if X ≤ 5 then X := 5 else skip end
      else skip end }}>
*)

Definition sel_slh_spec_insecure_prog :=
<{{ if Y < 3 then
      msf := ((Y < 3) ? msf : 1);
      (X <- AP[Y]; X := (msf ≠ 0) ? 0 : X);
      if X ≤ 5 then
        msf := ((X ≤ 5) ? msf : 1);
        X := 5
      else msf := ((X ≤ 5) ? 1 : msf); skip end
    else msf := ((Y < 3) ? 1 : msf); skip end }}>.

Lemma sel_slh_spec_insecure_prog_check:
  sel_slh LXYZpub spec_insecure_prog = sel_slh_spec_insecure_prog.
Proof. reflexivity. Qed.
```],
  "연습문제 sel_slh_store_then_load": body => [
==== 연습문제: 별 2개, 표준 (sel\_slh\_store\_then\_load) <secf-SpecCT-lab119>

#body
],
  "sel_slh_spec_insecure_store_then_load": linked(70)[```coq
Definition sel_slh_spec_insecure_store_then_load : com
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
```],
  "선택적 SLH 변환 1": [
변환을 사용하여 여러분의 정의를 확인하세요. 위의 정의가 올바르다면 reflexivity로 증명할 수 있습니다.
],
  "sel_slh_spec_insecure_store_then_load_check": linked(71)[```coq
Lemma sel_slh_spec_insecure_store_then_load_check :
  sel_slh LXYZpub spec_insecure_store_then_load
  = sel_slh_spec_insecure_store_then_load.
Proof.
  (* 여기를 채우세요 *) Admitted.
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_sel_slh_store_then_load : option (nat×string) := None.
☐
```],
  // sel_slh의 보안을 증명하는 핵심 아이디어: 이상적 의미론 사용하기
  "sel_slh의 보안을 증명하는 핵심 아이디어: 이상적 의미론 사용하기 1": ```
forall L LA c, L;;LA ⊢ct- c -> spec_ct_secure L LA (sel_slh L c),
```,
  "sel_slh의 보안을 증명하는 핵심 아이디어: 이상적 의미론 사용하기 2": ```
forall s1 s2 m1 m2 s1' s2' m1' m2' b1' b2' os1 os2 ds,
  pub_equiv L s1 s2 ->
  pub_equiv LA m1 m2 ->
  <(s1,m1,false,ds)> =[ sel_slh L c ]=> <(s1',m1',b1',os1)> ->
  <(s2,m2,false,ds)> =[ sel_slh L c ]=> <(s2',m2',b2',os2)> ->
  os1 = os2
```,
  "sel_slh의 보안을 증명하는 핵심 아이디어: 이상적 의미론 사용하기 3": ```
  <(s,m,b,ds)> =[ sel_slh L c ]=> <(s',m',b',os)> ->
    L ⊢i <(s,m,b,ds)> =[ c ]=> <(msf!->s msf;s',m',b',os)>
```,
  // 이상적 의미론의 정의
  "이상적 의미론의 정의 1": ```
           eval s ie = i      i < length(m a)
---------------------------------------------------------  (Ideal_ALoad)
let v := if b && (L x =? public) then 0 else (m a).[i] in
       L ⊢i <(s, m, b, [DStep])> =[ x <- a[ie] ]=>
           <(x !-> v; s, m, b, [OALoad a i])>
```,
  "이상적 의미론의 정의 2": ```
eval s ie = i   i >= length(m a)   i' < length(m a')
----------------------------------------------------  (Ideal_ALoad_U)
let v := if L x =? public then 0 else (m a').[i'] in
L ⊢i <(s, m, true, [DLoad a' i'])> =[ x <- a[ie] ]=>
       <(x !-> v; s, m, true, [OALoad a i])>
```,
  "ideal_eval": linked(72)[```coq
Reserved Notation
  "L '⊢i' '<(' s , m , b , ds ')>' '=[' c ']=>' '<(' s' , m' , bb , os ')>'"
  (at level 40, c custom com at level 99,
   s constr, m constr, s' constr, m' constr at next level).

Inductive ideal_eval (L:label_map) :
    com → state → mem → bool → dirs →
           state → mem → bool → obs → Prop :=
  | Ideal_Skip : ∀ s m b,
      L ⊢i <(s, m, b, [])> =[ skip ]=> <(s, m, b, [])>
  | Ideal_Asgn  : ∀ s m b e n x,
      eval s e = n →
      L ⊢i <(s, m, b, [])> =[ x := e ]=> <(x !-> n; s, m, b, [])>
  | Ideal_Seq : ∀ c₁ c₂ s m b s' m' b' s'' m'' b'' os₁ os₂ ds₁ ds₂,
      L ⊢i <(s, m, b, ds₁)> =[ c₁ ]=> <(s', m', b', os₁)>  →
      L ⊢i <(s', m', b', ds₂)> =[ c₂ ]=> <(s'', m'', b'', os₂)> →
      L ⊢i <(s, m, b, ds₁++ds₂)>  =[ c₁ ; c₂ ]=> <(s'', m'', b'', os₁++os₂)>
  | Ideal_If : ∀ s m b s' m' b' be c₁ c₂ os₁ ds,
      let c := (if (not_zero (eval s be)) then c₁ else c₂) in
      L ⊢i <(s, m, b, ds)> =[ c ]=> <(s', m', b', os₁)> →
      L ⊢i <(s, m, b, DStep :: ds)> =[ if be then c₁ else c₂ end ]=>
        <(s', m', b', [OBranch (not_zero (eval s be))] ++ os₁ )>
  | Ideal_If_F : ∀ s m b s' m' be c₁ c₂ os₁ ds,
      let c := (if (not_zero (eval s be)) then c₂ else c₁) in
      (* ^- 분기가 뒤바뀜 *)
      L ⊢i <(s, m, true, ds)> =[ c ]=> <(s', m', true, os₁)> →
      L ⊢i <(s, m, b, DForce :: ds)> =[ if be then c₁ else c₂ end ]=>
        <(s', m', true, [OBranch (not_zero (eval s be))] ++ os₁)>
  | Ideal_While : ∀ be s m b ds s' m' b' os c,
      L ⊢i <(s, m, b, ds)> =[ if be then (c; while be do c end) else skip end ]=>
        <(s', m', b', os)> →
      L ⊢i <(s, m, b, ds)> =[ while be do c end ]=> <(s', m', b', os)>
  | Ideal_ALoad : ∀ s m b x a ie i,
      eval s ie = i →
      i < length (m a) →
      let v := if b && (L x =? public) then 0 else (m a).[i] in
      L ⊢i <(s, m, b, [DStep])> =[ x <- a[ie] ]=>
        <(x !-> v; s, m, b, [OALoad a i])>
  | Ideal_ALoad_U : ∀ s m x a ie i a' i',
      eval s ie = i →
      i ≥ length (m a) →
      i' < length (m a') →
      let v := if L x =? public then 0 else (m a').[i'] in
      L ⊢i <(s, m, true, [DLoad a' i'])> =[ x <- a[ie] ]=>
        <(x !-> v; s, m, true, [OALoad a i])>
  | Ideal_AStore : ∀ s m b a ie i e n,
      eval s e = n →
      eval s ie = i →
      i < length (m a) →
      L ⊢i <(s, m, b, [DStep])> =[ a[ie] <- e ]=>
        <(s, a !-> (m a).[i <- n]; m, b, [OAStore a i])>
  | Ideal_AStore_U : ∀ s m a ie i e n a' i',
      eval s e = n →
      eval s ie = i →
      i ≥ length (m a) →
      i' < length (m a') →
      L ⊢i <(s, m, true, [DStore a' i'])> =[ a[ie] <- e ]=>
        <(s, a' !-> (m a').[i' <- n]; m, true, [OAStore a i])>

  where "L ⊢i <( s , m , b , ds )> =[ c ]=> <( s' , m' , bb , os )>" :=
    (ideal_eval L c s m b ds s' m' bb os).

Hint Constructors ideal_eval : core.
```],
  // 이상적 의미론은 추측 상수 시간을 강제한다
  "이상적 의미론은 추측 상수 시간을 강제한다 1": ```coq
L ;; LA ⊢ct- c →
pub_equiv L s₁ s₂ →
pub_equiv LA m₁ m₂ →
L ⊢i <(s₁, m₁, false, ds)> =[ c ]=> <(s₁', m₁', b₁', os₁)> →
L ⊢i <(s₂, m₂, false, ds)> =[ c ]=> <(s₂', m₂', b₂', os₂)> →
os₁ = os₂.
```,
  "이상적 의미론은 추측 상수 시간을 강제한다 2": ```coq
L ;; LA ⊢ct- c →
pub_equiv L s₁ s₂ →
(b = false → pub_equiv LA m₁ m₂) →         <-- Generalization 1
(prefix ds₁ ds₂ ∨ prefix ds₂ ds₁) →        <-- Generalization 2
L ⊢i <(s₁, m₁, b, ds₁)> =[ c ]=> <(s₁', m₁', b₁', os₁)> →
L ⊢i <(s₂, m₂, b, ds₂)> =[ c ]=> <(s₂', m₂', b₂', os₂)> →
pub_equiv L s₁' s₂' ∧ b₁' = b₂' ∧
  (b₁' = false → pub_equiv LA m₁' m₂') ∧   <-- Generalization 1
  ds₁ = ds₂                                  <-- Generalization 2
```,
  "prefix": linked(73)[```coq
Definition prefix {X:Type} (xs ys : list X) : Prop :=
  ∃ zs, xs ++ zs = ys.

Lemma prefix_refl : ∀ {X:Type} {ds : list X},
  prefix ds ds.
Proof. intros X ds. ∃ []. apply app_nil_r. Qed.

Lemma prefix_nil : ∀ {X:Type} (ds : list X),
  prefix [] ds.
Proof. intros X ds. unfold prefix. eexists. simpl. reflexivity. Qed.

Lemma prefix_heads_and_tails : ∀ {X:Type} (h₁ h₂ : X) (t₁ t₂ : list X),
  prefix (h₁::t₁) (h₂::t₂) → h₁ = h₂ ∧ prefix t₁ t₂.
Proof.
  intros X h₁ h₂ t₁ t₂. unfold prefix. intros Hpre.
  destruct Hpre as [zs Hpre]; simpl in Hpre.
  inversion Hpre; subst. eauto.
Qed.

Lemma prefix_heads : ∀ {X:Type} (h₁ h₂ : X) (t₁ t₂ : list X),
  prefix (h₁::t₁) (h₂::t₂) → h₁ = h₂.
Proof.
  intros X h₁ h₂ t₁ t₂ H. apply prefix_heads_and_tails in H; tauto.
Qed.

Lemma prefix_or_heads : ∀ {X:Type} (x y : X) (xs ys : list X),
  prefix (x :: xs) (y :: ys) ∨ prefix (y :: ys) (x :: xs) →
  x = y.
Proof.
  intros X x y xs ys H.
  destruct H as [H | H]; apply prefix_heads in H; congruence.
Qed.

Lemma prefix_cons : ∀ {X:Type} (d :X) (ds₁ ds₂: list X),
 prefix ds₁ ds₂ ↔
 prefix (d::ds₁) (d::ds₂).
Proof.
  intros X d ds₁ ds₂. split; [unfold prefix| ]; intros H.
  - destruct H; subst.
    eexists; simpl; eauto.
  - apply prefix_heads_and_tails in H. destruct H as [_ H]. assumption.
Qed.

Lemma prefix_app : ∀ {X:Type} {ds₁ ds₂ ds₀ ds₃ : list X},
  prefix (ds₁ ++ ds₂) (ds₀ ++ ds₃) →
  prefix ds₁ ds₀ ∨ prefix ds₀ ds₁.
Proof.
  intros X ds₁. induction ds₁ as [| d₁ ds₁' IH]; intros ds₂ ds₀ ds₃ H.
  - left. apply prefix_nil.
  - destruct ds₀ as [| d₀ ds₀'] eqn:D₀.
    + right. apply prefix_nil.
    + simpl in H; apply prefix_heads_and_tails in H.
      destruct H as [Heq Hpre]; subst.
      apply IH in Hpre; destruct Hpre; [left | right];
      apply prefix_cons; assumption.
Qed.

Lemma prefix_append_front : ∀ {X:Type} {ds₁ ds₂ ds₃ : list X},
  prefix (ds₁ ++ ds₂) (ds₁ ++ ds₃) →
  prefix ds₂ ds₃.
Proof.
  intros X ds₁. induction ds₁ as [| d₁ ds₁' IH]; intros ds₂ ds₃ H.
  - auto.
  - simpl in H; apply prefix_cons in H. apply IH in H. assumption.
Qed.

Lemma app_eq_prefix : ∀ {X:Type} {ds₁ ds₂ ds₁' ds₂' : list X},
  ds₁ ++ ds₂ = ds₁' ++ ds₂' →
  prefix ds₁ ds₁' ∨ prefix ds₁' ds₁.
Proof.
  intros X ds₁. induction ds₁ as [| h₁ t₁ IH]; intros ds₂ ds₁' ds₂' H.
  - left. apply prefix_nil.
  - destruct ds₁' as [| h₁' t₁'] eqn:D₁'.
    + right. apply prefix_nil.
    + simpl in H; inversion H; subst.
      apply IH in H₂. destruct H₂ as [HL | HR];
      [left | right]; apply prefix_cons; auto.
Qed.
```],
  "이상적 의미론은 추측 상수 시간을 강제한다 3": [
아래 증명에서 사용할 `split`의 변형도 정의합니다.
],
  "split4": ```coq
Ltac split4 := split; [|split; [| split]].
```,
  "ct_well_typed_ideal_noninterferent_general": linked(74)[```coq
Lemma ct_well_typed_ideal_noninterferent_general : ∀ L LA c,
  ∀ s₁ s₂ m₁ m₂ b s₁' s₂' m₁' m₂' b₁' b₂' os₁ os₂ ds₁ ds₂,
    L ;; LA ⊢ct- c →
    pub_equiv L s₁ s₂ →
    (b = false → pub_equiv LA m₁ m₂) →
    (prefix ds₁ ds₂ ∨ prefix ds₂ ds₁) →
    L ⊢i <(s₁, m₁, b, ds₁)> =[ c ]=> <(s₁', m₁', b₁', os₁)> →
    L ⊢i <(s₂, m₂, b, ds₂)> =[ c ]=> <(s₂', m₂', b₂', os₂)> →
    pub_equiv L s₁' s₂' ∧ b₁' = b₂' ∧
      (b₁' = false → pub_equiv LA m₁' m₂') ∧
      ds₁ = ds₂.
Proof.
  intros L LA c s₁ s₂ m₁ m₂ b s₁' s₂' m₁' m₂' b₁' b₂' os₁ os₂ ds₁ ds₂
    Hwt Heq Haeq Hds Heval1 Heval2.
  generalize dependent s₂'. generalize dependent s₂.
  generalize dependent m₂'. generalize dependent m₂.
  generalize dependent os₂. generalize dependent b₂'.
  generalize dependent ds₂.
  induction Heval1; intros ds2X Hds b₂' os₂' a₂ Haeq a₂' s₂ Heq s₂' Heval2;
    inversion Heval2; inversion Hwt; subst.
  - (* Skip *) auto.
  - (* Asgn *) split4; auto.
    destruct (L x) eqn:EqLx.
    + eapply pub_equiv_update_public; eauto.
      eapply noninterferent_exp; eauto.
      destruct l; [auto | simpl in H₁₄; discriminate].
    + eapply pub_equiv_update_secret; eauto.
  - (* Seq *)
    destruct Hds as [Hpre | Hpre]; apply prefix_app in Hpre as Hds1.
    + (* prefix (ds1 ++ ds2) (ds0 ++ ds3) *)
      eapply IHHeval1_1 in Hds1; eauto.
      destruct Hds1 as [ Hstates [Hbits [Hmates Hdirections]]]. subst.
      eapply prefix_append_front in Hpre as Hds2.
      eapply IHHeval1_2 in H₁₄; eauto. firstorder. subst. reflexivity.
    + (* prefix (ds0 ++ ds3) (ds1 ++ ds2) *)
      eapply IHHeval1_1 with (ds₂:=ds₀) in H₁₃; eauto; [| tauto].
      destruct H₁₃ as [ Hstates [Hbits [Hmates Hdirections]]]. subst.
      eapply prefix_append_front in Hpre as Hds2.
      eapply IHHeval1_2 in H₁₄; eauto. firstorder; subst; reflexivity.
  - (* If *)
    remember (if not_zero (eval s be) then c₁ else c₂) as c₅.
    assert(G : L ;; LA ⊢ct- c₅).
    { subst c₅. destruct (eval s be); assumption. }
    assert(Gds : prefix ds ds₀ ∨ prefix ds₀ ds).
    { destruct Hds as [Hds | Hds]; apply prefix_cons in Hds; tauto. }
    subst c₄ c₅. erewrite noninterferent_exp in H₁₀.
    + specialize (IHHeval1 G _ Gds _ _ _ Haeq _ _ Heq _ H₁₀).
      firstorder; congruence.
    + apply pub_equiv_sym. eassumption.
    + eassumption.
  - (* IF; 모순 *)
    apply prefix_or_heads in Hds; inversion Hds.
  - (* IF; 모순 *)
     apply prefix_or_heads in Hds; inversion Hds.
  - (* If_F; If와 비슷함 *)
    remember (if not_zero (eval s be) then c₂ else c₁) as c₅.
    assert(G : L ;; LA ⊢ct- c₅).
    { subst c₅. destruct (eval s be); assumption. }
    assert(Gds : prefix ds ds₀ ∨ prefix ds₀ ds).
    { destruct Hds as [Hds | Hds]; apply prefix_cons in Hds; tauto. }
    subst c₄ c₅. erewrite noninterferent_exp in H₁₀.
    + assert(GG: true = false → pub_equiv LA m a₂). (* <- 유일한 차이점 *)
      { intro Hc. discriminate. }
      specialize (IHHeval1 G _ Gds _ _ _ GG _ _ Heq _ H₁₀).
      firstorder; congruence.
    + apply pub_equiv_sym. eassumption.
    + eassumption.
  - (* While *) eapply IHHeval1; try eassumption. repeat constructor; eassumption.
  - (* ALoad *) split4; eauto.
    destruct (L x) eqn:EqLx; simpl.
    + eapply pub_equiv_update_public; eauto.
      destruct b₂' eqn:Eqb2'; simpl; [reflexivity |].
      apply can_flow_true_iff in H₁₈.
      destruct H₁₈ as [Hapub | Contra]; [| congruence].
      subst v v₁ v₂. eapply Haeq in Hapub; [| reflexivity]. rewrite Hapub.
      eapply noninterferent_exp in Heq; eauto. rewrite Heq.
      reflexivity.
    + eapply pub_equiv_update_secret; eauto.
  - (* ALoad_U *)
    split4; eauto.
    + destruct (L x) eqn:EqLx.
      × simpl. eapply pub_equiv_update_public; eauto.
      × eapply pub_equiv_update_secret; eauto.
    + apply prefix_or_heads in Hds. inversion Hds.
  - (* ALoad *)
    split4; eauto.
    + destruct (L x) eqn:EqLx.
      × eapply pub_equiv_update_public; eauto.
      × eapply pub_equiv_update_secret; eauto.
    + apply prefix_or_heads in Hds. inversion Hds.
  - (* ALoad_U *)
    split4; eauto.
    + destruct (L x) eqn:EqLx.
      × eapply pub_equiv_update_public; eauto.
      × eapply pub_equiv_update_secret; eauto.
    + apply prefix_or_heads in Hds. inversion Hds. reflexivity.
  - (* AStore *)
    split4; eauto. intro Hb₂'.
    destruct (LA a) eqn:EqLAa.
    + eapply pub_equiv_update_public; eauto.
      destruct l eqn:Eql.
      × eapply noninterferent_exp in H₁₉, H₂₀; eauto. rewrite H₁₉, H₂₀.
        apply Haeq in Hb₂'. apply Hb₂' in EqLAa. rewrite EqLAa. reflexivity.
      × simpl in H₂₁. discriminate.
    + eapply pub_equiv_update_secret; eauto.
  - (* AStore_U; 모순 *) apply prefix_or_heads in Hds. inversion Hds.
  - (* AStore; 모순 *) apply prefix_or_heads in Hds. inversion Hds.
  - (* AStore_U; 모순 *)
    split4; eauto.
    + intro contra. discriminate contra.
    + apply prefix_or_heads in Hds. inversion Hds. reflexivity.
Qed.
```],
  "ct_well_typed_ideal_noninterferent": linked(75)[```coq
Corollary ct_well_typed_ideal_noninterferent :
  ∀ L LA c s₁ s₂ m₁ m₂ b s₁' s₂' m₁' m₂' b₁' b₂' os₁ os₂ ds,
    L ;; LA ⊢ct- c →
    pub_equiv L s₁ s₂ →
    (b = false → pub_equiv LA m₁ m₂) →
    L ⊢i <(s₁, m₁, b, ds)> =[ c ]=> <(s₁', m₁', b₁', os₁)> →
    L ⊢i <(s₂, m₂, b, ds)> =[ c ]=> <(s₂', m₂', b₂', os₂)> →
    pub_equiv L s₁' s₂' ∧ b₁' = b₂' ∧ (b₁' = false → pub_equiv LA m₁' m₂').
Proof.
  intros L LA c s₁ s₂ m₁ m₂ b s₁' s₂' m₁' m₂' b₁' b₂' os₁ os₂ ds
    Hwt Heq Haeq Heval1 Heval2.
  eapply ct_well_typed_ideal_noninterferent_general in Heval2; eauto; try tauto.
  left. apply prefix_refl.
Qed.
```],
  "ct_well_typed_ideal_same_dirs": linked(76)[```coq
Corollary ct_well_typed_ideal_same_dirs :
  ∀ L LA s₁ s₂ m₁ m₂ b ds₁ ds₂ c s₁' s₂' m₁' m₂'
    b₁ b₂ os₁ os₂ ds₁' ds₂',
  ds₂ ++ ds₂' = ds₁ ++ ds₁' →
  L ;; LA ⊢ct- c →
  pub_equiv L s₁ s₂ →
  (b = false → pub_equiv LA m₁ m₂) →
  L ⊢i <(s₁, m₁, b, ds₁)> =[ c ]=> <(s₁', m₁', b₁, os₁)>  →
  L ⊢i <(s₂, m₂, b, ds₂)> =[ c ]=> <(s₂', m₂', b₂, os₂)> →
  ds₁ = ds₂ ∧ ds₁' = ds₂'.
Proof.
  intros L LA s₁ s₂ m₁ m₂ b ds₁ ds₂ c s₁' s₂' m₁' m₂' b₁ b₂ os₁ os₂ ds₁' ds₂'
    Hds Hwt Heq Haeq Heval1 Heval2.
  pose proof Hds as H.
  symmetry in H.
  apply app_eq_prefix in H.
  eapply ct_well_typed_ideal_noninterferent_general in H;
    [ | | | | apply Heval1 | apply Heval2]; try eassumption.
  - destruct H as [ _ [ _ [ _ H]]]. subst. split; [reflexivity|].
    apply app_inv_head in Hds. congruence.
Qed.
```],
  "ideal_spec_ct_secure": linked(77)[```coq
Theorem ideal_spec_ct_secure :
  ∀ L LA c s₁ s₂ m₁ m₂ b s₁' s₂' m₁' m₂' b₁' b₂' os₁ os₂ ds,
    L ;; LA ⊢ct- c →
    pub_equiv L s₁ s₂ →
    (b = false → pub_equiv LA m₁ m₂) →
    L ⊢i <(s₁, m₁, b, ds)> =[ c ]=> <(s₁', m₁', b₁', os₁)> →
    L ⊢i <(s₂, m₂, b, ds)> =[ c ]=> <(s₂', m₂', b₂', os₂)> →
    os₁ = os₂.
Proof.
  intros L LA c s₁ s₂ m₁ m₂ b s₁' s₂' m₁' m₂' b₁' b₂' os₁ os₂ ds
    Hwt Heq Haeq Heval1 Heval2.
  generalize dependent s₂'. generalize dependent s₂.
  generalize dependent m₂'. generalize dependent m₂.
  generalize dependent os₂. generalize dependent b₂'.
  induction Heval1; intros b₂' os₂' m₂ Haeq m₂' s₂ Heq s₂' Heval2;
    inversion Heval2; inversion Hwt; subst.
  - (* Skip *) reflexivity.
  - (* Skip *) reflexivity.
  - (* Seq *)
    eapply ct_well_typed_ideal_same_dirs in H₁;
      [| | | | apply Heval1_1 | apply H₅ ]; eauto.
    destruct H₁ as [H₁ H₁']. subst.
    assert(NI₁ : pub_equiv L s' s'0 ∧ b' = b'0 ∧
                 (b' = false → pub_equiv LA m' m'0)).
    { eapply ct_well_typed_ideal_noninterferent;
        [ | | | eassumption | eassumption]; eauto. }
    destruct NI₁ as [NI1eq [NIb NIaeq]]. subst.
    erewrite IHHeval1_2; [erewrite IHHeval1_1 | | | |];
      try reflexivity; try eassumption.
  - (* If *)
    f_equal.
    + f_equal. eapply noninterferent_exp in Heq; [| eassumption].
      rewrite Heq. reflexivity.
    + eapply IHHeval1; try eassumption; try (destruct (eval s be); eassumption).
      subst c c₄. erewrite (noninterferent_exp Heq H₁₄); eassumption.
  - (* If_F *)
    f_equal.
    + f_equal. eapply noninterferent_exp in Heq; [| eassumption].
      rewrite Heq. reflexivity.
    + eapply IHHeval1; try eassumption; try (destruct (eval s be); eassumption).
      × intro contra. discriminate contra.
      × subst c c₄. erewrite noninterferent_exp; eassumption.
  - (* While *) eapply IHHeval1; eauto.
  - (* ALoad *) f_equal. f_equal. eapply noninterferent_exp; eassumption.
  - (* ALoad_U *) f_equal. f_equal. eapply noninterferent_exp; eassumption.
  - (* AStore *) f_equal. f_equal. eapply noninterferent_exp; eassumption.
  - (* AStore *) f_equal. f_equal. eapply noninterferent_exp; eassumption.
Qed.
```],
  "이상적 의미론은 추측 상수 시간을 강제한다 4": [
=== 이상적 의미론에서 추측 의미론으로 가는 컴파일러로서 sel\_slh의 정확성 <secf-SpecCT-lab123>
],
  "이상적 의미론은 추측 상수 시간을 강제한다 5": ```
    <(s,m,b,ds)> =[[ sel_slh L c ]]=> <(s',m',b',os)> ->
    L ⊢i <(s,m,b,ds)> =[[ c ]]=> <(msf!->s msf;s',m',b',os)>
```,
  "e_unused": linked(78)[```coq
Fixpoint e_unused (x:string) (e:exp) : Prop :=
  match e with
  | ANum n      ⇒ True
  | AId y       ⇒ y ≠ x
  | ABin _ e₁ e₂ ⇒ e_unused x e₁ ∧ e_unused x e₂
  | <{b ? e₁ : e₂}> ⇒ e_unused x b ∧ e_unused x e₁ ∧ e_unused x e₂
  end.

Fixpoint unused (x:string) (c:com) : Prop :=
  match c with
  | <{{skip}}> ⇒ True
  | <{{y := e}}> ⇒ y ≠ x ∧ e_unused x e
  | <{{c₁; c₂}}> ⇒ unused x c₁ ∧ unused x c₂
  | <{{if be then c₁ else c₂ end}}> ⇒
      e_unused x be ∧ unused x c₁ ∧ unused x c₂
  | <{{while be do c end}}> ⇒ e_unused x be ∧ unused x c
  | <{{y <- a[i]}}> ⇒ y ≠ x ∧ e_unused x i
  | <{{a[i] <- e}}> ⇒ e_unused x i ∧ e_unused x e
  end.
```],
  "com_size": linked(79)[```coq
Fixpoint com_size (c:com) : nat :=
  match c with
  | <{{ c₁; c₂ }}> ⇒ 1 + (com_size c₁) + (com_size c₂)
  | <{{ if be then ct else cf end }}> ⇒ 1 + max (com_size ct) (com_size cf)
  | <{{ while be do cw end }}> ⇒ 1 + (com_size cw)
  | <{{ skip }}> ⇒ 1
  | _  ⇒ 1
  end.

Definition size (c:com) (ds:dirs) : nat := com_size c + length ds.
```],
  "size_ind": linked(80)[```coq
Check measure_induction : ∀ (X : Type) (f : X → nat) (A : X → Type),
  (∀ x : X, (∀ y : X, f y < f x → A y) → A x) →
  ∀ x : X, A x.

Lemma size_ind : ∀ P : com → dirs → Prop,
  (∀ c ds,
    (∀ c' ds', size c' ds' < size c ds → P c' ds') →
    P c ds) →
  (∀ c ds, P c ds).
Proof.
  intros.
  remember (fun c_ds ⇒ P (fst c_ds) (snd c_ds)) as P'.
  replace (P c ds) with (P' (c, ds)) by now rewrite HeqP'.
  eapply measure_induction with (f:=fun c_ds ⇒ size (fst c_ds) (snd c_ds)).
  intros. rewrite HeqP'.
  apply H. intros.
  remember (c', ds') as c_ds'.
  replace (P c' ds') with (P' c_ds') by now rewrite Heqc_ds', HeqP'.
  apply H₀. now rewrite Heqc_ds'.
Qed.
```],
  "size_decreasing": linked(81)[```coq
Lemma size_decreasing: ∀ c₁ ds₁ c₂ ds₂,
  (com_size c₁ < com_size c₂ ∧ length ds₁ ≤ length ds₂ ) ∨
  (com_size c₁ ≤ com_size c₂ ∧ length ds₁ < length ds₂) →
  size c₁ ds₁ < size c₂ ds₂.
Proof.
  intros c₁ ds₁ c₂ ds₂ [[Hcom Hdir] | [Hcom Hdir]];
  unfold size; lia.
Qed.
```],
  "size_auto": linked(82)[```coq
Ltac size_auto :=
  try ( apply size_decreasing; left; split; simpl;
        [| repeat rewrite length_app]; lia );
  try ( apply size_decreasing; right; split; simpl;
        [| repeat rewrite length_app]; lia);
  try ( apply size_decreasing; left; split; simpl;
        [auto | repeat rewrite length_app; lia] ).
```],
  "sel_slh_flag_prop": linked(83)[```coq
Definition sel_slh_flag_prop (c :com) (ds :dirs) :Prop :=
  ∀ L s m (b:bool) s' m' (b':bool) os,
  unused msf c →
  s msf = (if b then 1 else 0) →
  <(s, m, b, ds)> =[ sel_slh L c ]=> <(s', m', b', os)> →
  s' msf = (if b' then 1 else 0).
```],
  "sel_slh_flag": linked(84)[```coq
Lemma sel_slh_flag : ∀ c ds,
  sel_slh_flag_prop c ds.
Proof.
  eapply size_ind. unfold sel_slh_flag_prop.
  intros c ds IH L s m b s' m' b' os Hunused Hstb Heval.
  destruct c; simpl in *; try (now inversion Heval; subst; eauto).
  - (* Asgn *)
    inversion Heval; subst. rewrite t_update_neq; tauto.
  - (* Seq *)
    invert Heval.
    apply IH in H₁; try tauto.
    + apply IH in H₁₀; try tauto. size_auto.
    + size_auto.
  - (* IF *)
    invert Heval.
    + (* Spec_If *)
      destruct (eval s be) eqn:Eqnbe.
      × invert H₁₀.
        invert H₁.
        apply IH in H₁₁; try tauto.
        { size_auto. }
        { rewrite t_update_eq. simpl. rewrite Eqnbe. assumption. }
      × (* true 경우와 비슷함 *)
        invert H₁₀.
        invert H₁.
        apply IH in H₁₁.
        { auto. }
        { size_auto. }
        { tauto. }
        { rewrite t_update_eq. simpl. rewrite Eqnbe. assumption. }
    + (* Spec_If_F; Spec_If 경우와 비슷함 *)
      destruct (eval s be) eqn:Eqnbe.
      × invert H₁₀.
        invert H₁.
        apply IH in H₁₁; try tauto.
        { size_auto. }
        { rewrite t_update_eq. simpl. rewrite Eqnbe. simpl. reflexivity. }
      × invert H₁₀.
        invert H₁.
        apply IH in H₁₁; try tauto.
        { size_auto. }
        { rewrite t_update_eq. simpl. rewrite Eqnbe. simpl. reflexivity. }
  - (* While *)
      invert Heval.
      invert H₁.
      invert H₁₁.
      + (* 추측 없음 *)
        destruct (eval s be) eqn:Eqnbe.
        × invert H₁₂.
          inversion H₁₀; subst; simpl.
          rewrite t_update_eq, Eqnbe; simpl. assumption.
        × invert H₁₂.
          assert(Hwhile: <(s'1, m'1, b'1, (ds₀ ++ ds₂)%list)>
              =[ sel_slh L <{{while be do c end}}> ]=>
              <(s', m', b', (os₃++os₂)%list)> ).
          { simpl. eapply Spec_Seq; eassumption. }
          apply IH in Hwhile; eauto.
          { size_auto. }
          { clear Hwhile; clear H₁₁.
            invert H₁.
            invert H₂. simpl in H₁₂.
            apply IH in H₁₂; try tauto.
            - size_auto.
            - rewrite t_update_eq, Eqnbe; simpl. assumption. }
      + (* 추측; 추측 없는 경우와 비슷함 *)
        destruct (eval s be) eqn:Eqnbe.
        × invert H₁₂.
          assert(Hwhile: <(s'1, m'1, b'0, (ds₀ ++ ds₂)%list)>
              =[sel_slh L <{{while be do c end}}>]=>
              <(s', m', b', (os₃++os₂)%list )>).
          { simpl. eapply Spec_Seq; eassumption. }
          apply IH in Hwhile; eauto.
          { size_auto. }
          { clear Hwhile; clear H₁₁.
            invert H₁.
            invert H₂. simpl in H₁₂.
            apply IH in H₁₂; try tauto.
            - size_auto.
            - rewrite t_update_eq, Eqnbe; simpl. reflexivity. }
        × invert H₁₂.
          inversion H₁₀; subst; simpl.
          rewrite t_update_eq, Eqnbe; simpl. reflexivity.
  - (* ALoad *)
    destruct (L x) eqn:Eqnbe.
    + invert Heval.
      invert H₁₀.
      rewrite t_update_neq; [| tauto].
      inversion H₁; subst;
      try (rewrite t_update_neq; [assumption| tauto]).
    + inversion Heval; subst;
      try (rewrite t_update_neq; [assumption| tauto]).
Qed.
```],
  "eval_unused_update": linked(85)[```coq
Lemma eval_unused_update : ∀ X s n,
  (∀ ae, e_unused X ae →
    eval (X !-> n; s) ae = eval s ae).
Proof.
  intros X s n. induction ae; intros; simpl in *; try reflexivity.
  - rewrite t_update_neq; eauto.
  - destruct H.
    rewrite IHae1; [| tauto]. rewrite IHae2; [| tauto].
    reflexivity.
  - destruct H. destruct H₀.
    rewrite IHae1, IHae2, IHae3; auto.
Qed.

Lemma ideal_unused_overwrite: ∀ L s m b ds c s' m' b' os X n,
  unused X c →
  L ⊢i <(s, m, b, ds)> =[ c ]=> <(s', m', b', os)> →
  L ⊢i <(X !-> n; s, m, b, ds)> =[ c ]=> <(X !-> n; s', m', b', os)>.
Proof.
  intros L s m b ds c s' m' b' os X n Hu H.
  induction H; simpl in Hu.
  - (* Skip *) econstructor.
  - (* Asgn *)
    rewrite t_update_permute; [| tauto].
    econstructor. rewrite eval_unused_update; tauto.
  - (* Seq *)
    econstructor.
    + apply IHideal_eval1; tauto.
    + apply IHideal_eval2; tauto.
  - (* If *)
    rewrite <- eval_unused_update with (X:=X) (n:=n); [| tauto].
    econstructor.
    rewrite eval_unused_update; [ | tauto].
    destruct (eval s be) eqn:D; apply IHideal_eval; tauto.
  - (* If_F *)
    rewrite <- eval_unused_update with (X:=X) (n:=n); [| tauto].
    econstructor.
    rewrite eval_unused_update; [ | tauto].
    destruct (eval s be) eqn:D; apply IHideal_eval; tauto.
  - (* While *)
    econstructor. apply IHideal_eval. simpl; tauto.
  - (* ALoad *)
    rewrite t_update_permute; [| tauto]. econstructor; [ | assumption].
    rewrite eval_unused_update; tauto.
  - (* ALoad_U *)
    rewrite t_update_permute; [| tauto]. econstructor; try assumption.
    rewrite eval_unused_update; tauto.
  - (* AStore *)
    econstructor; try assumption.
    + rewrite eval_unused_update; tauto.
    + rewrite eval_unused_update; tauto.
  - (* AStore_U *)
    econstructor; try assumption.
    + rewrite eval_unused_update; tauto.
    + rewrite eval_unused_update; tauto.
Qed.

Lemma ideal_unused_update : ∀ L s m b ds c s' m' b' os X n,
  unused X c →
  L ⊢i <(X !-> n; s, m, b, ds)> =[ c ]=> <(X !-> n; s', m', b', os)> →
  L ⊢i <(s, m, b, ds)> =[ c ]=> <(X !-> s X; s', m', b', os)>.
Proof.
  intros L s m b ds c s' m' b' os X n Hu Heval.
  eapply ideal_unused_overwrite with (X:=X) (n:=(s X)) in Heval; [| assumption].
  repeat rewrite t_update_shadow in Heval.
  rewrite t_update_same in Heval. assumption.
Qed.

Lemma ideal_unused_update_rev : ∀ L s m b ds c s' m' b' os X n,
  unused X c →
  L ⊢i <(s, m, b, ds)> =[ c ]=> <(X!-> s X; s', m', b', os)> →
  L ⊢i <(X !-> n; s, m, b, ds)> =[ c ]=> <(X !-> n; s', m', b', os)>.
Proof.
  intros L s m b ds c s' m' b' os X n Hu H.
  eapply ideal_unused_overwrite in H; [| eassumption].
  rewrite t_update_shadow in H. eassumption.
Qed.
```],
  "sel_slh_compiler_correctness_prop": linked(86)[```coq
Definition sel_slh_compiler_correctness_prop (c:com) (ds:dirs) : Prop :=
  ∀ L s m (b: bool) s' m' b' os,
  unused msf c →
  s msf = (if b then 1 else 0) →
  <(s, m, b, ds)> =[ sel_slh L c ]=> <(s', m', b', os)> →
  L ⊢i <(s, m, b, ds)> =[ c ]=> <(msf !-> s msf; s', m', b', os)>.

Lemma sel_slh_compiler_correctness : ∀ c ds,
  sel_slh_compiler_correctness_prop c ds.
Proof.
  apply size_ind. unfold sel_slh_compiler_correctness_prop.
  intros c ds IH L s m b s' m' b' os Hunused Hstb Heval.
  destruct c; simpl in *; invert Heval;
  try (destruct (L x); discriminate).
  - (* Skip *)
    rewrite t_update_same. apply Ideal_Skip.
  - (* Asgn *)
    rewrite t_update_permute; [| tauto].
    rewrite t_update_same.
    constructor. reflexivity.
  - (* Seq *)
    eapply Ideal_Seq.
    + apply IH in H₁; try tauto.
      × eassumption.
      × size_auto.
    + apply sel_slh_flag in H₁ as Hstb'0; try tauto.
      apply IH in H₁₀; try tauto.
      × eapply ideal_unused_update_rev; try tauto.
      × size_auto.
  (* IF *)
  - (* 추측 없음 *)
    destruct (eval s be) eqn:Eqnbe; invert H₁₀; invert H₁; simpl in ×.
    + apply IH in H₁₁; try tauto.
      × rewrite <- Eqnbe. apply Ideal_If. rewrite Eqnbe in ×.
        rewrite t_update_same in H₁₁. apply H₁₁.
      × size_auto.
      × rewrite t_update_eq. rewrite Eqnbe. assumption.
    + (* false 경우와 비슷함 *)
      apply IH in H₁₁; try tauto.
      × rewrite <- Eqnbe. apply Ideal_If. rewrite Eqnbe in ×.
        rewrite t_update_same in H₁₁. apply H₁₁.
      × size_auto.
      × rewrite t_update_eq. rewrite Eqnbe. assumption.
  - (* 추측 *)
    destruct (eval s be) eqn:Eqnbe; inversion H₁₀; inversion H₁;
    subst; simpl in *; clear H₁₀; clear H₁; rewrite Eqnbe in H₁₁.
    + rewrite <- Eqnbe. apply Ideal_If_F. rewrite Eqnbe. apply IH in H₁₁; try tauto.
      × rewrite t_update_eq in H₁₁.
        apply ideal_unused_update in H₁₁; try tauto.
      × size_auto.
    + (* false 경우와 비슷함 *)
      rewrite <- Eqnbe. apply Ideal_If_F. rewrite Eqnbe. apply IH in H₁₁; try tauto.
      × rewrite t_update_eq in H₁₁.
        apply ideal_unused_update in H₁₁; try tauto.
      × size_auto.
  - (* While *)
    eapply Ideal_While.
    invert H₁.
    invert H₁₁; simpl in ×.
    + (* 추측 없음 *)
      assert(Lnil: os₂ = [] ∧ ds₂ = []).
      { inversion H₁₀; subst; eauto. }
      destruct Lnil; subst; simpl.
      apply Ideal_If.
      destruct (eval s be) eqn:Eqnbe.
      × invert H₁₂.
        invert H₁₀; simpl in ×.
        rewrite Eqnbe. repeat rewrite t_update_same.
        apply Ideal_Skip.
      × invert H₁₂.
        invert H₁.
        invert H₂; simpl in ×.
        assert(Hwhile: <(s'1, m'1, b'1, ds₂)>
          =[ sel_slh L <{{while be do c end}}> ]=> <(s', m', b', os₂)> ).
        { simpl. replace ds₂ with (ds₂ ++ [])%list
            by (rewrite app_nil_r; reflexivity).
          replace os₂ with (os₂ ++ [])%list by (rewrite app_nil_r; reflexivity).
          eapply Spec_Seq; eassumption. }
        repeat rewrite app_nil_r. eapply Ideal_Seq.
        { rewrite Eqnbe in H₁₃. rewrite t_update_same in H₁₃.
          apply IH in H₁₃; try tauto.
          - eassumption.
          - size_auto. }
        { apply IH in Hwhile; auto.
          - eapply ideal_unused_update_rev; eauto.
          - size_auto.
          - apply sel_slh_flag in H₁₃; try tauto.
            rewrite t_update_eq. rewrite Eqnbe. assumption. }
    + (* 추측; 추측 없는 경우와 비슷함 *)
      assert(Lnil: os₂ = [] ∧ ds₂ = [] ∧ b' = true).
      { inversion H₁₀; subst; eauto. }
      destruct Lnil as [? [? ?]]; subst; simpl.
      apply Ideal_If_F.
      destruct (eval s be) eqn:Eqnbe.
      × invert H₁₂.
        invert H₁.
        invert H₂; simpl in ×.
        assert(Hwhile: <(s'1, m'1, b', ds₂)>
          =[ sel_slh L <{{while be do c end}}> ]=> <(s', m', true, os₂)> ).
        { simpl. replace ds₂ with (ds₂ ++ [])%list
            by (rewrite app_nil_r; reflexivity).
          replace os₂ with (os₂ ++ [])%list by (rewrite app_nil_r; reflexivity).
          eapply Spec_Seq; eassumption. }
        repeat rewrite app_nil_r. eapply Ideal_Seq.
        { rewrite Eqnbe in H₁₃.
          apply IH in H₁₃; try tauto.
          - rewrite t_update_eq in H₁₃.
            apply ideal_unused_update in H₁₃; [| tauto].
            eassumption.
          - size_auto. }
        { apply IH in Hwhile; auto.
          - rewrite Eqnbe in H₁₃.
            apply IH in H₁₃; try tauto.
            + apply ideal_unused_update_rev; eauto.
            + size_auto.
          - size_auto.
          - apply sel_slh_flag in H₁₃; try tauto.
            rewrite Eqnbe. rewrite t_update_eq. reflexivity. }
      × invert H₁₂.
        invert H₁₀; simpl in ×.
        rewrite Eqnbe. rewrite t_update_shadow. rewrite t_update_same.
        apply Ideal_Skip.
  (* ALoad *)
  - (* Spec_ALoad; 공개 *)
    destruct (L x) eqn:Heq; try discriminate H.
    injection H; intros; subst; clear H.
    inversion H₁; clear H₁; subst. rewrite <- app_nil_r in ×.
    inversion H₀; clear H₀; subst; simpl in ×.
    × (* Ideal_ALoad *)
      rewrite t_update_neq; [| tauto]. rewrite Hstb.
      rewrite t_update_shadow. rewrite t_update_permute; [| tauto].
      rewrite t_update_eq. simpl.
      rewrite <- Hstb at 1. rewrite t_update_same.
      replace (not_zero (bool_to_nat (negb (not_zero
        (bool_to_nat ((if b' then 1 else 0) =? 0)%nat)) || not_zero 0)))
        with (b' && (L x =? public))
          by (rewrite Heq; destruct b'; simpl; reflexivity).
        eapply Ideal_ALoad; eauto.
    × (* Ideal_ALoad_U *)
      rewrite t_update_neq; [| tauto]. rewrite Hstb.
      rewrite t_update_shadow. rewrite t_update_permute; [| tauto].
      simpl. rewrite <- Hstb at 1. rewrite t_update_same.
      replace (x !-> 0; s)
        with (x !-> if L x =? public then 0 else (m' a').[i']; s)
        by (rewrite Heq; reflexivity).
      eapply Ideal_ALoad_U; eauto.
  - (* Spec_ALoad; 비밀*)
    destruct (L x) eqn:Heq; try discriminate H. inversion H; clear H; subst.
    rewrite t_update_permute; [| tauto]. rewrite t_update_same.
    replace (x !-> (m' a).[eval s i]; s)
      with (x !-> if b' && (L x =? public) then 0 else (m' a).[eval s i]; s)
        by (rewrite Heq; destruct b'; reflexivity).
    eapply Ideal_ALoad; eauto.
  - (* Spec_ALoad_U *)
    destruct (L x) eqn:Heq; try discriminate H. inversion H; clear H; subst.
    rewrite t_update_permute; [| tauto]. rewrite t_update_same.
    replace (x !-> (m' a').[i']; s)
      with (x !-> if L x =? public then 0 else (m' a').[i']; s)
        by (rewrite Heq; reflexivity).
    eapply Ideal_ALoad_U; eauto.
  (* AStore *)
  - (* Spec_AStore *)
    rewrite t_update_same. apply Ideal_AStore; tauto.
  - (* Spec_AStore_U *)
    rewrite t_update_same. apply Ideal_AStore_U; tauto.
Qed.
```],
  // 선택적 SLH의 추측 상수 시간 보안
  "sel_slh_spec_ct_secure": linked(87)[```coq
Theorem sel_slh_spec_ct_secure :
  ∀ L LA c s₁ s₂ m₁ m₂ s₁' s₂' m₁' m₂' b₁' b₂' os₁ os₂ ds,
  L ;; LA ⊢ct- c →
  unused msf c →
  s₁ msf = 0 →
  s₂ msf = 0 →
  pub_equiv L s₁ s₂ →
  pub_equiv LA m₁ m₂ →
  <(s₁, m₁, false, ds)> =[ sel_slh L c ]=> <(s₁', m₁', b₁', os₁)> →
  <(s₂, m₂, false, ds)> =[ sel_slh L c ]=> <(s₂', m₂', b₂', os₂)> →
  os₁ = os₂.
Proof.
  intros L LA c s₁ s₂ m₁ m₂ s₁' s₂' m₁' m₂' b₁' b₂' os₁ os₂ ds
    Hwt Hunused Hs1b Hs2b Hequiv Haequiv Heval1 Heval2.
  eapply sel_slh_compiler_correctness in Heval1; try assumption.
  eapply sel_slh_compiler_correctness in Heval2; try assumption.
  eapply ideal_spec_ct_secure; eauto.
Qed.
```],
  // 이 선택적 SLH 형식화는 이미 연구 수준입니다
  // 추측 의미론을 위한 모나드 인터프리터 (선택 사항; 설명 없음)
  "추측 의미론을 위한 모나드 인터프리터 (선택 사항; 설명 없음) 1": linked(88)[```coq
Module SpecCTInterpreter.
```],
  "prog_st": linked(89)[```coq
Definition prog_st : Type :=  state × mem × bool × dirs × obs.

Inductive output_st (A : Type): Type :=
| OST_Error : output_st A
| OST_OutOfFuel : output_st A
| OST_Finished : A → prog_st → output_st A.

Definition evaluator (A : Type): Type := prog_st → (output_st A).
Definition interpreter : Type := evaluator unit.

Definition ret {A : Type} (value : A) : evaluator A :=
  fun (pst: prog_st) ⇒ OST_Finished A value pst.

Definition bind {A : Type} {B : Type}
    (e : evaluator A) (f : A → evaluator B): evaluator B :=
  fun (pst: prog_st) ⇒
    match e pst with
    | OST_Finished _ value (s', m', b', ds', os₁)  ⇒
        match (f value) (s', m', b', ds', os₁) with
        | OST_Finished _ value (s'', m'', b'', ds'', os₂) ⇒
            OST_Finished B value (s'', m'', b'', ds'', os₂)
        | ret ⇒ ret
        end
    | OST_Error _ ⇒ OST_Error B
    | OST_OutOfFuel _ ⇒ OST_OutOfFuel B
    end.

Notation "e >>= f" := (bind e f) (at level 58, left associativity).
Notation "e >> f" := (bind e (fun _ ⇒ f)) (at level 58, left associativity).
```],
  // 개별 명령어를 위한 보조 함수
  "finish": linked(90)[```coq
Definition finish : interpreter := ret tt.

Definition get_var (name : string): evaluator nat :=
  fun (pst : prog_st) ⇒
    let
      '(s, _, _, _, _) := pst
    in
      ret (s name) pst.

Definition set_var (name : string) (value : nat) : interpreter :=
  fun (pst: prog_st) ⇒
    let
      '(s, m, b, ds, os) := pst
    in
      let
        new_st := (name !-> value; s)
      in
        finish (new_st, m, b, ds, os).

Definition get_arr (name : string): evaluator (list nat) :=
  fun (pst: prog_st) ⇒
    let
      '(_, m, _, _, _) := pst
    in
      ret (m name) pst.

Definition set_arr (name : string) (value : list nat) : interpreter :=
  fun (pst : prog_st) ⇒
    let '(s, m, b, ds, os) := pst in
    let new_m := (name !-> value ; m) in
    finish (s, new_m, b, ds, os).

Definition start_speculating : interpreter :=
  fun (pst : prog_st) ⇒
    let '(s, m, _, ds, os) := pst in
    finish (s, m, true, ds, os).

Definition is_speculating : evaluator bool :=
  fun (pst : prog_st) ⇒
    let '(_, _, b, _, _) := pst in
    ret b pst.

Definition eval_exp (a : exp) : evaluator nat :=
  fun (pst: prog_st) ⇒
    let '(s, _, _, _, _) := pst in
    let v := eval s a in
    ret v pst.

Definition raise_error : interpreter :=
  fun _ ⇒ OST_Error unit.

Definition observe (o : observation) : interpreter :=
  fun (pst : prog_st) ⇒
    let '(s, m, b, ds, os) := pst in
    OST_Finished unit tt (s, m, b, ds, (os ++ [o])%list).

Definition fetch_direction : evaluator (option direction) :=
  fun (pst : prog_st) ⇒
    let '(s, m, b, ds, os) := pst in
    match ds with
    | d::ds' ⇒
        ret (Some d) (s, m, b, ds', os)
    | [] ⇒ ret None (s, m, b, [], os)
    end.
```],
  // 실제 추측 인터프리터
  "spec_eval_engine_aux": linked(91)[```coq
Fixpoint spec_eval_engine_aux (fuel : nat) (c : com) : interpreter :=
  match fuel with
  | O ⇒ fun _ ⇒ OST_OutOfFuel unit
  | S fuel ⇒
    match c with
    | <{ skip }> ⇒ finish
    | <{ x := e }> ⇒ eval_exp e >>= fun v ⇒ set_var x v
    | <{ c₁ ; c₂ }> ⇒
        spec_eval_engine_aux fuel c₁ >>
        spec_eval_engine_aux fuel c₂
    | <{ if be then ct else cf end }> ⇒
        eval_exp be >>= fun bool_value ⇒
          observe (OBranch (not_zero bool_value)) >> fetch_direction >>=
        fun dop ⇒
          match dop with
          | Some DStep ⇒
              if not_zero bool_value then spec_eval_engine_aux fuel ct
              else spec_eval_engine_aux fuel cf
          | Some DForce ⇒
              start_speculating >>
              if not_zero bool_value then spec_eval_engine_aux fuel cf
              else spec_eval_engine_aux fuel ct
          | _ ⇒ raise_error
          end
    | <{ while be do c end }> ⇒
        spec_eval_engine_aux fuel <{if be then (c; while be do c end) else skip end}>
    | <{ x <- a[ie] }> ⇒
        eval_exp ie >>= fun i ⇒ observe (OALoad a i) >> get_arr a >>=
        fun arr_a ⇒ is_speculating >>= fun b ⇒ fetch_direction >>=
        fun dop ⇒
          match dop with
          | Some DStep ⇒
              if (i <? List.length arr_a)%nat then set_var x (arr_a.[i])
              else raise_error
          | Some (DLoad a' i') ⇒
              get_arr a' >>= fun arr_a' ⇒
                if negb (i <? List.length arr_a)%nat
                   && (i' <? List.length arr_a')%nat && b then
                  set_var x (arr_a'.[i'])
                else raise_error
          | _ ⇒ raise_error
          end
    | <{ a[ie] <- e }> ⇒
        eval_exp ie >>= fun i ⇒ observe (OAStore a i) >> get_arr a >>=
        fun arr_a ⇒ eval_exp e >>= fun n ⇒ is_speculating >>=
        fun b ⇒ fetch_direction >>=
        fun dop ⇒
          match dop with
          | Some DStep ⇒
              if (i <? List.length arr_a)%nat then set_arr a (arr_a.[i <- n])
              else raise_error
          | Some (DStore a' i') ⇒
              get_arr a' >>= fun arr_a' ⇒
                if negb (i <? List.length arr_a)%nat
                   && (i' <? List.length arr_a')%nat && b then
                  set_arr a' (arr_a'.[i' <- n])
                else raise_error
          | _ ⇒ raise_error
          end
    end
end.

Definition compute_fuel (c :com) (ds :dirs) : nat :=
  2 +
    match ds with
    | [] ⇒ com_size c
    | _ ⇒ length ds × com_size c
    end.

Definition spec_eval_engine (c : com) (s : state) (m : mem) (b : bool) (ds : dirs)
      : option (state × mem × bool × obs) :=
    match spec_eval_engine_aux (compute_fuel c ds) c (s, m, b, ds, []) with
    | OST_Finished _ _ (s', m', b', ds', os) ⇒
        if ((length ds') =? 0)%nat then Some (s', m', b', os)
        else None
    | _ ⇒ None
    end.
```],
  // 인터프리터의 건전성
  "ltb_reflect": linked(92)[```coq
Lemma ltb_reflect : ∀ n m :nat,
  reflect (n < m) (n <? m)%nat.
Proof.
  intros n m. apply iff_reflect. rewrite ltb_lt. reflexivity.
Qed.

Lemma eqb_reflect: ∀ n m :nat,
  reflect (n = m ) (n =? m)%nat.
Proof.
  intros n m. apply iff_reflect. rewrite eqb_eq. reflexivity.
Qed.

Lemma spec_eval_engine_aux_sound : ∀ n c s m b ds os s' m' b' ds' os' u,
  spec_eval_engine_aux n c (s, m, b, ds, os)
    = OST_Finished unit u (s', m', b', ds', os') →
  (∃ dsn osn,
  (dsn++ds')%list = ds ∧ (os++osn)%list = os' ∧
      <(s, m, b, dsn)> =[ c ]=> <(s', m', b', osn)> ).
Proof.
  induction n as [| n' IH]; intros c s m b ds os s' m' b' ds' os' u Haux;
  simpl in Haux; [discriminate |].
  destruct c as [| X e | c₁ c₂ | be ct cf | be cw | X a ie | a ie e ] eqn:Eqnc;
  unfold ">>=" in Haux; simpl in Haux.
  - (* Skip *)
    inversion Haux; subst.
    ∃ []; ∃ []; split;[| split].
    + reflexivity.
    + rewrite app_nil_r. reflexivity.
    + apply Spec_Skip.
  - (* Asgn *)
    simpl in Haux. inversion Haux; subst.
    ∃ []; ∃ []; split;[| split].
    + reflexivity.
    + rewrite app_nil_r. reflexivity.
    + apply Spec_Asgn. reflexivity.
  - destruct (spec_eval_engine_aux _ c₁ _) eqn:Hc₁;
    try discriminate; simpl in Haux.
    destruct p as [[[[stm mm] bm] dsm] osm]; simpl in Haux.
    destruct (spec_eval_engine_aux _ c₂ _) eqn:Hc₂;
    try discriminate; simpl in Haux.
    destruct p as [[[[s'' m''] bt] dst] ost]; simpl in Haux.
    apply IH in Hc₁. destruct Hc₁ as [ds₁ [ os₁ [Hds1 [Hos1 Heval1]]]].
    apply IH in Hc₂. destruct Hc₂ as [ds₂ [ os₂ [Hds2 [Hos2 Heval2]]]].
    inversion Haux; subst. ∃ (ds₁++ds₂)%list; ∃ (os₁++os₂)%list;
    split; [| split].
    + rewrite <- app_assoc. reflexivity.
    + rewrite <- app_assoc. reflexivity.
    + eapply Spec_Seq; eauto.
  - (* IF *)
    destruct ds as [| d ds_tl] eqn:Eqnds; simpl in Haux; try discriminate.
    destruct d eqn:Eqnd; try discriminate; simpl in Haux.
    + (* DStep *)
      destruct (eval s be) eqn:Eqnbe.
      × unfold obs, dirs, not_zero in Haux. simpl in Haux.
        destruct (spec_eval_engine_aux n' cf
                    (s, m, b, ds_tl, (os ++ [OBranch false])%list))
          eqn:Hcf;
        try discriminate; simpl in Haux.
        destruct p as [[[[s'' m''] bt] dst] ost]; simpl in Haux.
        inversion Haux; subst. apply IH in Hcf.
        destruct Hcf as [dst [ ost [Hds [Hos Heval]]]].
        ∃ (DStep :: dst); ∃ ([OBranch false]++ost)%list; split;[| split].
        { simpl. rewrite Hds. reflexivity. }
        { rewrite app_assoc. rewrite Hos. reflexivity. }
        { erewrite <- not_zero_eval_O; [| eassumption].
          apply Spec_If. rewrite Eqnbe. apply Heval. }
      × unfold obs, dirs, not_zero in Haux. simpl in Haux.
        destruct (spec_eval_engine_aux n' ct
                    (s, m, b, ds_tl, (os ++ [OBranch true])%list))
          eqn:Hct;
        try discriminate; simpl in Haux.
        destruct p as [[[[s'' m''] bt] dst] ost]; simpl in Haux.
        inversion Haux; subst. apply IH in Hct.
        destruct Hct as [dst [ ost [Hds [Hos Heval]]]].
        ∃ (DStep :: dst); ∃ ([OBranch true]++ost)%list; split;[| split].
        { simpl. rewrite Hds. reflexivity. }
        { rewrite app_assoc. rewrite Hos. reflexivity. }
        { erewrite <- not_zero_eval_S; [| eassumption].
          apply Spec_If. rewrite Eqnbe. apply Heval. }
    + (* DForce *)
      destruct (eval s be) eqn:Eqnbe.
      × unfold obs, dirs, not_zero in Haux. simpl in Haux.
        destruct (spec_eval_engine_aux n' ct
                    (s, m, true, ds_tl, (os ++ [OBranch false])%list))
          eqn:Hcf;
        try discriminate; simpl in Haux.
        destruct p as [[[[s'' m''] bt] dst] ost]; simpl in Haux.
        inversion Haux; subst. apply IH in Hcf.
        destruct Hcf as [dst [ ost [Hds [Hos Heval]]]].
        assert (b' = true)
          by (eapply speculation_bit_monotonic; [apply Heval|reflexivity]).
        subst b'.
        ∃ (DForce :: dst); ∃ ([OBranch false]++ost)%list; split;[| split].
        { simpl. rewrite Hds. reflexivity. }
        { rewrite app_assoc. rewrite Hos. reflexivity. }
        { erewrite <- not_zero_eval_O; [| eassumption].
          apply Spec_If_F. rewrite Eqnbe. apply Heval. }
      × unfold obs, dirs, not_zero in Haux. simpl in Haux.
        destruct (spec_eval_engine_aux n' cf
                    (s, m, true, ds_tl, (os ++ [OBranch true])%list))
          eqn:Hct; try discriminate; simpl in Haux.
        destruct p as [[[[s'' m''] bt] dst] ost]; simpl in Haux.
        inversion Haux; subst. apply IH in Hct.
        destruct Hct as [dst [ ost [Hds [Hos Heval]]]].
        assert (b' = true)
          by (eapply speculation_bit_monotonic; [apply Heval|reflexivity]).
        subst b'.
        ∃ (DForce :: dst); ∃ ([OBranch true]++ost)%list; split;[| split].
        { simpl. rewrite Hds. reflexivity. }
        { rewrite app_assoc. rewrite Hos. reflexivity. }
        { replace ([OBranch true]++ost)%list
            with ([OBranch (not_zero (eval s be))]++ost)%list
            by (erewrite not_zero_eval_S; [reflexivity|eassumption]).
          apply Spec_If_F. rewrite Eqnbe. apply Heval. }
  - (* While *)
    apply IH in Haux. destruct Haux as [dst [ ost [Hds [Hos Heval]]]].
    ∃ dst; ∃ ost; split; [| split]; eauto.
  - (* ALoad *)
    destruct ds as [| d ds_tl] eqn:Eqnds; simpl in Haux; try discriminate.
    destruct d eqn:Eqnd; try discriminate; simpl in Haux.
    + (* DStep *)
      destruct (eval s ie <? Datatypes.length (m a))%nat eqn:Eqnindex;
        try discriminate.
      destruct (observe (OALoad a (eval s ie)) (s, m, b, ds_tl, os))
        eqn:Eqbobs; try discriminate;
      simpl in Haux. inversion Haux; subst.
      eexists [DStep]; eexists [OALoad a (eval s ie)];
        split;[| split]; try reflexivity.
      eapply Spec_ALoad; eauto.
      destruct (ltb_reflect (eval s ie) (length (m' a))) as [Hlt | Hgeq].
      × apply Hlt.
      × discriminate.
    + (* DForce *)
      destruct (negb (eval s ie <? Datatypes.length (m a))%nat) eqn:Eqnindex1;
      destruct ((i <? Datatypes.length (m a₀))%nat) eqn:Eqnindex2;
      destruct b eqn:Eqnb; try discriminate; simpl in Haux. inversion Haux; subst.
      eexists [DLoad a₀ i ]; eexists [OALoad a (eval s ie)];
        split;[| split]; try reflexivity.
      eapply Spec_ALoad_U; eauto.
      × destruct (ltb_reflect (eval s ie) (length (m' a))) as [Hlt | Hgeq].
        { discriminate. }
        { apply not_lt in Hgeq. apply Hgeq. }
      × destruct (ltb_reflect i (length (m' a₀))) as [Hlt | Hgeq].
        { apply Hlt. }
        { discriminate. }
  - (* AStore *)
  destruct ds as [| d ds_tl] eqn:Eqnds; simpl in Haux; try discriminate.
  destruct d eqn:Eqnd; try discriminate; simpl in Haux.
  + (* DStep *)
    destruct ((eval s ie <? Datatypes.length (m a))%nat) eqn:Eqnindex;
      try discriminate.
    destruct (observe (OAStore a (eval s ie)) (s, m, b, ds_tl, os))
      eqn:Eqbobs; try discriminate;
    simpl in Haux. inversion Haux; subst.
    eexists [DStep]; eexists [OAStore a (eval s' ie)];
      split;[| split]; try reflexivity.
    eapply Spec_AStore; eauto.
    destruct (ltb_reflect (eval s' ie) (length (m a))) as [Hlt | Hgeq].
    × apply Hlt.
    × discriminate.
  + (* DForce *)
    destruct  (negb (eval s ie <? Datatypes.length (m a))%nat) eqn:Eqnindex1;
    destruct (i <? Datatypes.length (m a₀))%nat eqn:Eqnindex2;
    destruct b eqn:Eqnb; try discriminate; simpl in Haux. inversion Haux; subst.
    eexists [DStore a₀ i]; eexists [OAStore a (eval s' ie)];
      split;[| split]; try reflexivity.
    eapply Spec_AStore_U; eauto.
    × destruct (ltb_reflect (eval s' ie) (length (m a))) as [Hlt | Hgeq].
      { discriminate. }
      {  apply not_lt in Hgeq. apply Hgeq. }
    × destruct (ltb_reflect i (length (m a₀))) as [Hlt | Hgeq].
      { apply Hlt. }
      { discriminate. }
Qed.

Theorem spec_eval_engine_sound: ∀ c s m b ds s' m' b' os',
  spec_eval_engine c s m b ds = Some (s', m', b', os') →
  <(s, m, b, ds)> =[ c ]=> <(s', m', b', os')> .
Proof.
  intros c s m b ds s' m' b' os' Hengine.
  unfold spec_eval_engine in Hengine.
  destruct (spec_eval_engine_aux _ c _) eqn:Eqnaux;
  try discriminate. destruct p as [[[[s'' m''] bt] dst] ost].
  destruct ((Datatypes.length dst =? 0)%nat) eqn:Eqnds; try discriminate.
  apply spec_eval_engine_aux_sound in Eqnaux.
  destruct Eqnaux as [dsn [osn [Hdsn [Hosn Heval]]]].
  inversion Hengine; subst. rewrite app_nil_l.
  destruct (eqb_reflect (length dst) 0) as [Heq | Hneq].
  + apply length_zero_iff_nil in Heq. rewrite Heq. rewrite app_nil_r. apply Heval.
  + discriminate.
Qed.
```],
  // 다시 예제가 추측 상수 시간이 아님을 보이기
  "spec_insecure_prog_2_is_spec_insecure": linked(93)[```coq
Print spec_insecure_prog_2. (*
= <{{ X := 0;
      Y := 0;
      while Y < 3 do
        Z <- AP[Y];
        X := X + Z;
        Y := Y + 1
      end;
      if X ≤ 5 then X := 5 else skip end }}>
*)

Example spec_insecure_prog_2_is_spec_insecure :
  ~(spec_ct_secure LXYZpub LAPpub spec_insecure_prog_2).
Proof.
  unfold spec_insecure_prog_2.
  remember (__ !-> 0) as s.
  remember (AP!-> [0;1;2]; AS !-> [0;0;0;0]; __ !-> []) as m₁.
  remember (AP!-> [0;1;2]; AS !-> [4;5;6;7]; __ !-> []) as m₂.
  remember ([DStep; DStep; DStep; DStep; DStep; DStep; DForce;
             DLoad AS 3; DStep; DStep]) as ds.
  (* 두 트레이스는 마지막 분기 관측에서만 다름: *)
  remember ([OBranch true; OALoad AP 0; OBranch true; OALoad AP 1;
             OBranch true; OALoad AP 2; OBranch false; OALoad AP 3;
             OBranch false; OBranch true]) as os₁.
  remember ([OBranch true; OALoad AP 0; OBranch true; OALoad AP 1;
             OBranch true; OALoad AP 2; OBranch false; OALoad AP 3;
             OBranch false; OBranch false]) as os₂.
  intros Hsecure.
  (* 이번에는 인터프리터를 사용하여 두 실행을 계산함 *)
  assert (Heval1 : ∃ s₁' m₁' bt₁,
    <(s, m₁, false, ds)> =[ spec_insecure_prog_2 ]=> <(s₁', m₁', bt₁, os₁)>).
  { eexists; eexists; eexists. apply spec_eval_engine_sound.
    unfold spec_insecure_prog_2, spec_eval_engine; subst; simpl; reflexivity. }
  assert (Heval2 : ∃ s₂' m₂' bt₂,
    <(s, m₂, false, ds)> =[ spec_insecure_prog_2 ]=> <(s₂', m₂', bt₂, os₂)>).
  { eexists; eexists; eexists. apply spec_eval_engine_sound.
    unfold spec_insecure_prog_2, spec_eval_engine; subst; simpl; reflexivity. }
  destruct Heval1 as [s₁' [m₁' [bt₁ Heval1]]].
  destruct Heval2 as [s₂' [m₂' [bt₂ Heval2]]].
  eapply Hsecure in Heval1.
  - eapply Heval1 in Heval2. subst. discriminate Heval2.
  - apply pub_equiv_refl.
  - subst. apply pub_equiv_update_public; auto.
    apply pub_equiv_update_secret; auto.
    apply pub_equiv_refl.
Qed.
```],
  "다시 예제가 추측 상수 시간이 아님을 보이기 1": linked(94)[```coq
Compute (match spec_eval_engine spec_insecure_prog_2
    (__ !-> 0) (AP!-> [0;1;2]; AS !-> [4;5;6;7]; __ !-> []) false
    [DStep; DStep; DStep; DStep; DStep; DStep; DForce;
     DLoad AS 3; DStep; DStep]
  with Some (_, _, _, os) ⇒ os | None ⇒ [] end).
```],
  "다시 예제가 추측 상수 시간이 아님을 보이기 2": [
결과는 다음과 같습니다.
],
  "다시 예제가 추측 상수 시간이 아님을 보이기 3": ```
    [OBranch true; OALoad AP 0; OBranch true; OALoad AP 1;
    OBranch true; OALoad AP 2; OBranch false; OALoad AP 3;
    OBranch false; OBranch false]
```,
  "다시 예제가 추측 상수 시간이 아님을 보이기 4": linked(95)[```coq
End SpecCTInterpreter.

(* 2026-08-24 10:13 *)
```],
)

#specct(..side(ids, parts))

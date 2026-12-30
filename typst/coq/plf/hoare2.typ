// Hoare2: 호어 논리, 2부: 이 판의 몫. 본문은 /common/plf/hoare2.typ에 있고, 이 파일은 이 판의 레이블(ids),
// 이 판만의 블록(parts)을 줍니다 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/plf/hoare2.typ": hoare2
#show: chapter
#let linked = link-table(read("hoare2.links.tsv"))

#let ids = (
  "Hoare2": <plf-Hoare2>,
  "장식된 프로그램": <plf-Hoare2-lab96>,
  "예제: 교환": <plf-Hoare2-lab97>,
  "예제: 단순한 조건문": <plf-Hoare2-lab98>,
  "예제: 0으로 줄이기": <plf-Hoare2-lab100>,
  "예제: 나눗셈": <plf-Hoare2-lab101>,
  "장식된 프로그램에서 형식적 증명으로": <plf-Hoare2-lab102>,
  "형식적인 장식된 프로그램": <plf-Hoare2-lab103>,
  "구문": <plf-Hoare2-lab104>,
  "더 많은 자동화": <plf-Hoare2-lab106>,
  "루프 불변식 찾기": <plf-Hoare2-lab109>,
  "예제: 느린 뺄셈": <plf-Hoare2-lab110>,
  "연습문제: 느린 대입": <plf-Hoare2-lab111>,
  "예제: 홀짝성": <plf-Hoare2-lab113>,
  "예제: 제곱근 구하기": <plf-Hoare2-lab115>,
  "예제: 제곱": <plf-Hoare2-lab117>,
  "연습문제: 팩토리얼": <plf-Hoare2-lab118>,
  "연습문제: 최솟값": <plf-Hoare2-lab120>,
  "연습문제: 두 개의 루프": <plf-Hoare2-lab122>,
  "연습문제: 거듭제곱 급수": <plf-Hoare2-lab124>,
  "Hoare": <plf-Hoare>,
)

#let parts = (
  // Hoare2
  "intuition_solver": linked(1)[```coq
Set Warnings "-notation-overridden".
Ltac intuition_solver ::= auto.
From Stdlib Require Import Strings.String.
From PLF Require Import Maps.
From Stdlib Require Import Bool.
From Stdlib Require Import Arith.
From Stdlib Require Import EqNat.
From Stdlib Require Import PeanoNat. Import Nat.
From Stdlib Require Import Lia.
From PLF Require Export Imp.
From PLF Require Import Hoare.

Definition FILL_IN_HERE := <{True}>.
```],
  // 장식된 프로그램
  "장식된 프로그램 1": [
호어 논리의 아름다움은 그것이 _구문 주도적(syntax directed)이라는 데 있습니다. 즉, 증명의 구조가 프로그램의 구조를 정확히 따라갑니다._

_그래서 프로그램의 각 명령에 적절한 단언을 붙여 프로그램을 "장식"하면, 저수준의 계산 세부 사항은 생략한 채 호어 논리 증명의 핵심 아이디어를 기록할 수 있습니다._

#emph[이렇게 만든 _장식된 프로그램_은 자기 자신이 올바르다는 논증을 그 안에 담고 있습니다.]

_예를 들어 다음 프로그램을 생각해 봅시다._

#linked(2)[```coq
X := m;
Z := p;
while X ≠ 0 do
  Z := Z - 1;
  X := X - 1
end
```]

_이 프로그램에 대한 명세 하나를 호어 삼중쌍 형태로 적어 보면 다음과 같습니다._

#linked(3)[```coq
{{ True }}
X := m;
Z := p;
while X ≠ 0 do
  Z := Z - 1;
  X := X - 1
end
{{ Z = p - m }}
```]

#emph[(_매개변수_ `m`과 `p`에 유의하세요. 이들은 고정되어 있지만 임의인 수를 나타냅니다. 형식적으로는 그저 `nat` 타입의 Rocq 변수입니다.)]

_다음은 이 명세의 증명을 담고 있는, 이 프로그램의 장식된 버전입니다._

#linked(4)[```coq
{{ True }} ->>
{{ m = m }}
  X := m
                     {{ X = m }} ->>
                     {{ X = m ∧ p = p }};
  Z := p;
                     {{ X = m ∧ Z = p }} ->>
                     {{ Z - X = p - m }}
  while X ≠ 0 do
                     {{ Z - X = p - m ∧ X ≠ 0 }} ->>
                     {{ (Z - 1) - (X - 1) = p - m }}
    Z := Z - 1
                     {{ Z - (X - 1) = p - m }};
    X := X - 1
                     {{ Z - X = p - m }}
  end
{{ Z - X = p - m ∧ ¬ (X ≠ 0) }} ->>
{{ Z = p - m }}
```]

_구체적으로 말하면, 장식된 프로그램은 프로그램 텍스트 사이사이에 단언(때로는 ->>로 구분된 여러 개의 단언)을 끼워 넣은 것입니다._

_장식된 프로그램은 호어 논리 증명을 간결하게 표현한 것으로 볼 수 있습니다. 각 명령을 둘러싼 단언들은 프로그램의 그 부분에 대해 호어 논리 규칙 중 하나를 써서 증명해야 할 호어 삼중쌍을 지정하고, 프로그램 자체의 구조는 이 개별 단계들을 어떻게 조립해 프로그램 전체에 대한 증명을 만드는지 보여 줍니다._

#emph[우리의 목표는 이런 장식된 프로그램을 "거의 자동으로" 검증하는 것입니다. 하지만 무언가를 검증하려면 먼저 주어진 명세에 대한 증명을 _찾을_ 수 있어야 하고, 그러려면 알맞은 단언을 찾아내야 합니다. 이 일은 루프 불변식을 찾는 것만 빼면 거의 기계적으로 할 수 있습니다. 이 절의 나머지 부분에서는 루프가 없거나 루프 불변식이 단순한 짧은 프로그램 몇 개를 가지고 장식을 만드는 방법을 자세히 설명합니다. 더 흥미로운 루프 불변식을 찾는 문제는 이 장의 뒷부분에서 다시 다룹니다.]
],
  // 예제: 교환
  "예제: 교환 1": linked(5)[```coq
X := X + Y;
Y := X - Y;
X := X - Y
```],
  "예제: 교환 2": linked(6)[```coq
(1)    {{ X = m ∧ Y = n }} ->>
(2)    {{ (X + Y) - ((X + Y) - Y) = n ∧ (X + Y) - Y = m }}
         X := X + Y
(3)                     {{ X - (X - Y) = n ∧ X - Y = m }};
         Y := X - Y
(4)                     {{ X - Y = n ∧ Y = m }};
         X := X - Y
(5)    {{ X = n ∧ Y = m }}
```],
  // 예제: 단순한 조건문
  "예제: 단순한 조건문 1": linked(7)[```coq
(1)   {{ True }}
        if X ≤ Y then
(2)                    {{ True ∧ X ≤ Y }} ->>
(3)                    {{ (Y - X) + X = Y ∨ (Y - X) + Y = X }}
          Z := Y - X
(4)                    {{ Z + X = Y ∨ Z + Y = X }}
        else
(5)                    {{ True ∧ ~(X ≤ Y) }} ->>
(6)                    {{ (X - Y) + X = Y ∨ (X - Y) + Y = X }}
          Z := X - Y
(7)                    {{ Z + X = Y ∨ Z + Y = X }}
        end
(8)   {{ Z + X = Y ∨ Z + Y = X }}
```],
  "예제: 단순한 조건문 2": [
- 마지막으로 (2)가 (3)을 함의하고 (5)가 (6)을 함의함을 검증합니다. 두 함의 모두 조건식에서 얻은 `X`와 `Y`의 대소 관계에 결정적으로 의존합니다. 예를 들어 `X` `≤` `Y`임을 알면, `Y`에서 `X`를 뺀 뒤 다시 `X`를 더했을 때 (3)의 첫 번째 논리합 항이 요구하는 대로 `Y`가 나온다는 것이 보장됩니다. 마찬가지로 `¬` `(X` `≤` `Y)`임을 알면, `X`에서 `Y`를 뺀 뒤 다시 `Y`를 더했을 때 (6)의 두 번째 논리합 항이 요구하는 대로 `X`가 나온다는 것이 보장됩니다. 임의의 자연수 `n`과 `m`에 대해 `n` `-` `m` `+` `m` `=` `n`이 성립하지는 _않는다는_ 점에 유의하세요(예를 들어 `3` `-` `5` `+` `5` `=` `5`입니다).
],
  "예제: 단순한 조건문 3": [
==== 연습문제: 별 2개, 표준, 선택 (if\_minus\_plus\_reloaded) <plf-Hoare2-lab99>
],
  "연습문제 if_minus_plus_reloaded": body => body,
  "예제: 단순한 조건문 4": ```coq
(*
  {{ True }}
    if X <= Y then
              {{                         }} ->>
              {{                         }}
      Z := Y - X
              {{                         }}
    else
              {{                         }} ->>
              {{                         }}
      Y := X + Z
              {{                         }}
    end
  {{ Y = X + Z }}
*)
```,
  "예제: 단순한 조건문 5": [
☐
],
  // 예제: 0으로 줄이기
  "예제: 0으로 줄이기 1": linked(8)[```coq
(1)    {{ True }}
         while X ≠ 0 do
(2)                  {{ True ∧ X ≠ 0 }} ->>
(3)                  {{ True }}
           X := X - 1
(4)                  {{ True }}
         end
(5)    {{ True ∧ ~(X ≠ 0) }} ->>
(6)    {{ X = 0 }}
```],
  // 예제: 나눗셈
  "예제: 나눗셈 1": linked(9)[```coq
X := m;
Y := 0;
while n ≤ X do
  X := X - n;
  Y := Y + 1
end;
```],
  "예제: 나눗셈 2": linked(10)[```coq
 (1)  {{ True }} ->>
 (2)  {{ n × 0 + m = m }}
        X := m;
 (3)                     {{ n × 0 + X = m }}
        Y := 0;
 (4)                     {{ n × Y + X = m }}
        while n ≤ X do
 (5)                     {{ n × Y + X = m ∧ n ≤ X }} ->>
 (6)                     {{ n × (Y + 1) + (X - n) = m }}
          X := X - n;
 (7)                     {{ n × (Y + 1) + X = m }}
          Y := Y + 1
 (8)                     {{ n × Y + X = m }}
        end
 (9)  {{ n × Y + X = m ∧ ¬ (n ≤ X) }} ->>
(10)  {{ n × Y + X = m ∧ X < n }}
```],
  "예제: 나눗셈 3": [
- (1) ->> (2): 대수적으로 자명합니다.
- (5) ->> (6): `n` `≤` `X`이므로 (6)의 뺄셈이 0으로 잘리지 않는다는 것이 보장됩니다. 따라서 (6)을 `n` `×` `Y` `+` `n` `+` `X` `-` `n`으로 고쳐 쓰고 `n`들을 소거할 수 있으며, 그 결과는 (5)의 왼쪽 논리곱 항이 됩니다.
- (9) ->> (10): `¬` `(n` `≤` `X)`이면 `X` `<` `n`입니다. 고등학교 대수로 바로 알 수 있습니다.

이로써 타당한 장식된 프로그램을 얻었습니다.
],
  // 장식된 프로그램에서 형식적 증명으로
  "reduce_to_zero": [
#linked(11)[```coq
Definition reduce_to_zero : com :=
  <{ while X ≠ 0 do
       X := X - 1
     end }>.

Theorem reduce_to_zero_correct' :
  {{True}}
    reduce_to_zero
  {{X = 0}}.
Proof.
  unfold reduce_to_zero.
  (* 먼저 hoare_while을 적용할 수 있도록
     사후 조건을 변환해야 합니다. *)
  eapply hoare_consequence_post.
  - apply hoare_while.
    + (* 루프 본문이 루프 불변식을 보존함 *)
      (* hoare_asgn을 적용할 수 있도록 사전 조건을 다듬음 *)
      eapply hoare_consequence_pre.
      × apply hoare_asgn.
      × (* 자명한 함의 (2) ->> (3) 증명 *)
        unfold assertion_sub, "->>". simpl. intros.
        exact I.
  - (* 루프 불변식과 부정된 루프 조건이 사후 조건을 함의함 *)
    intros st [Inv GuardFalse].
    simpl in ×.
    destruct (eqb_spec (st X) 0); lia.
Qed.
```]

#link(<plf-Hoare>)[Hoare]에서 우리는 단언이 관련된 증명을 자동화하기 위해 `assertion_auto`라는 이름의 택틱들을 도입했습니다.

다음 선언은 이 장의 나머지 부분에서 단언을 증명할 때 도움이 될 좀 더 정교한 택틱을 도입합니다. 세부 사항을 이해할 필요는 없지만 간단히 말하면, 이 택틱은 `split`을 반복해서 사용해 모든 논리곱을 별개의 하위 목표로 바꾸고, 불리언과 등식·부등식에 관한 여러 정리를 사용해 보고, 그런 다음 `eauto`와 `lia`로 가능한 한 많은 하위 목표를 끝냅니다. `verify_assertion`이 할 일을 마친 뒤 남는 것은 증명의 "흥미로운 부분"뿐이어야 합니다(운이 좋다면 아무것도 남지 않을 수도 있습니다!).

#linked(12)[```coq
Ltac verify_assertion :=
  repeat split;
  simpl;
  unfold assert_implies;
  unfold bassertion in *; unfold beval in *; unfold aeval in *;
  unfold assertion_sub; intros;
  repeat (simpl in *;
          rewrite t_update_eq ||
          (try rewrite t_update_neq;
          [| (intro X; inversion X; fail)]));
  simpl in *;
  repeat match goal with [H : _ ∧ _ ⊢ _] ⇒
                         destruct H end;
  repeat match goal with
  | ⊢ context [ ?X =? ?Y] ⇒ destruct (eqb_spec X Y)
  | ⊢ context [ ?X <? ?Y] ⇒ destruct (ltb_spec0 X Y)
  | ⊢ context [ ?X <=? ?Y] ⇒ destruct (leb_spec0 X Y)
  | H: context [ ?X =? ?Y] ⊢ _ ⇒ destruct (eqb_spec X Y)
  | H: context [ ?X <? ?Y] ⊢ _ ⇒ destruct (ltb_spec0 X Y)
  | H: context [ ?X <=? ?Y] ⊢ _ ⇒ destruct (leb_spec0 X Y)
    end;
  subst;
  try eauto;
  try lia.
```]
],
  "reduce_to_zero_correct'''": linked(13)[```coq
Theorem reduce_to_zero_correct''' :
  {{True}}
    reduce_to_zero
  {{X = 0}}.
Proof.
  unfold reduce_to_zero.
  eapply hoare_consequence_post.
  - apply hoare_while.
    + eapply hoare_consequence_pre.
      × apply hoare_asgn.
      × verify_assertion.
  - verify_assertion.
Qed.
```],
  // 구문
  "dcom": linked(14)[```coq
Module DComFirstTry.

Inductive dcom : Type :=
| DCSkip (P : Assertion)
  (* {{ P }} skip {{ P }} *)
| DCSeq (P : Assertion) (d₁ : dcom) (Q : Assertion)
        (d₂ : dcom) (R : Assertion)
  (* {{ P }} d₁ {{Q}}; d₂ {{ R }} *)
| DCAsgn (X : string) (a : aexp) (Q : Assertion)
  (* 등등 *)
| DCIf (P : Assertion) (b : bexp) (P₁ : Assertion) (d₁ : dcom)
       (P₂ : Assertion) (d₂ : dcom) (Q : Assertion)
| DCWhile (P : Assertion) (b : bexp)
          (P₁ : Assertion) (d : dcom) (P₂ : Assertion)
          (Q : Assertion)
| DCPre (P : Assertion) (d : dcom)
| DCPost (d : dcom) (Q : Assertion).

End DComFirstTry.
```],
  "구문 1": linked(15)[```coq
{{P}} ({{P}} skip {{P}}) ; ({{P}} skip {{P}}) {{P}}
```],
  "구문 2": [
- 예를 들어 `skip` 명령은 사후 조건으로만 장식합니다.

  #linked(16)[```coq
  skip {{ Q }}
  ```]

  사전 조건은 다른 누군가가 제공해 줄 것이라고 가정하는 것입니다.

  다른 구문 형태에도 같은 가정을 적용합니다. 즉, 각 장식된 명령은 자신의 사후 조건을 스스로 지니고 있지만, 사전 조건은 자신이 사용되는 문맥에서 받아 온다고 가정합니다.

- 순차 `d₁` `;` `d₂`에는 추가 장식이 필요 없습니다.

  왜 그럴까요?

  `d₂` 안에 사후 조건이 있을 것이고, 그것이 `d₁;d₂`의 사후 조건 역할도 하기 때문입니다.

  마찬가지로 `d₁` 안에도 사후 조건이 있을 것이고, 그것은 `d₂`의 _사전 조건_ 역할도 합니다.

- 대입 `X` `:=` `a`는 사후 조건으로만 장식합니다.

  #linked(17)[```coq
  X := a {{ Q }}
  ```]

- 조건문 `if` `b` `then` `d₁` `else` `d₂`는 문 전체에 대한 사후 조건과 함께 각 분기에 대한 사전 조건으로 장식합니다.

  #linked(18)[```coq
  if b then {{ P₁ }} d₁ else {{ P₂ }} d₂ end {{ Q }}
  ```]

- 루프 `while` `b` `do` `d` `end`는 최종 사후 조건과 함께 본문에 대한 사전 조건으로 장식합니다.

  #linked(19)[```coq
  while b do {{ P }} d end {{ Q }}
  ```]

  `d` 안에 포함된 사후 조건이 루프 불변식 역할을 합니다.

- 함의 `->>`는 사전 조건에 대한 장식으로 추가할 수도 있고\...

  #linked(20)[```coq
  ->> {{ P }} d
  ```]

  \...사후 조건에 대한 장식으로 추가할 수도 있습니다.

  #linked(21)[```coq
  d ->> {{ Q }}
  ```]

  앞의 것은 문맥이 다른 사전 조건을 제공해 주기를 기다리고, 뒤의 것은 `d`에 이미 포함된 사후 조건에 의존합니다.
],
  "DCom": linked(22)[```coq
Inductive dcom : Type :=
| DCSkip (Q : Assertion)
  (* skip {{ Q }} *)
| DCSeq (d₁ d₂ : dcom)
  (* d₁ ; d₂ *)
| DCAsgn (X : string) (a : aexp) (Q : Assertion)
  (* X := a {{ Q }} *)
| DCIf (b : bexp) (P₁ : Assertion) (d₁ : dcom)
       (P₂ : Assertion) (d₂ : dcom) (Q : Assertion)
  (* if b then {{ P1 }} d1 else {{ P2 }} d2 end {{ Q }} *)
| DCWhile (b : bexp) (P : Assertion) (d : dcom)
          (Q : Assertion)
  (* while b do {{ P }} d end {{ Q }} *)
| DCPre (P : Assertion) (d : dcom)
  (* ->> {{ P }} d *)
| DCPost (d : dcom) (Q : Assertion)
  (* d ->> {{ Q }} *).
```],
  "decorated": [
#linked(23)[```coq
Inductive decorated : Type :=
  | Decorated : Assertion → dcom → decorated.
```]

`X`를 `0`까지 감소시키는 `decorated` 프로그램의 예입니다.

#linked(24)[```coq
Example dec_while : decorated :=
  <{
  {{ True }}
    while X ≠ 0
    do
                 {{ True ∧ (X ≠ 0) }}
      X := X - 1
                 {{ True }}
    end
  {{ True ∧  X = 0}} ->>
  {{ X = 0 }} }>.
```]
],
  "erase": linked(25)[```coq
Fixpoint erase (d : dcom) : com :=
  match d with
  | DCSkip _           ⇒ CSkip
  | DCSeq d₁ d₂        ⇒ CSeq (erase d₁) (erase d₂)
  | DCAsgn X a _       ⇒ CAsgn X a
  | DCIf b _ d₁ _ d₂ _ ⇒ CIf b (erase d₁) (erase d₂)
  | DCWhile b _ d _    ⇒ CWhile b (erase d)
  | DCPre _ d          ⇒ erase d
  | DCPost d _         ⇒ erase d
  end.

Definition erase_d (dec : decorated) : com :=
  match dec with
  | Decorated P d ⇒ erase d
  end.

Example erase_while_ex :
    erase_d dec_while
  = <{while X ≠ 0 do X := X - 1 end}>.
Proof.
  unfold dec_while.
  reflexivity.
Qed.
```],
  "precondition_from": [
#linked(26)[```coq
Definition precondition_from (dec : decorated) : Assertion :=
  match dec with
  | Decorated P d ⇒ P
  end.

Fixpoint post (d : dcom) : Assertion :=
  match d with
  | DCSkip P                ⇒ P
  | DCSeq _ d₂              ⇒ post d₂
  | DCAsgn _ _ Q            ⇒ Q
  | DCIf  _ _ _ _ _ Q       ⇒ Q
  | DCWhile _ _ _ Q         ⇒ Q
  | DCPre _ d               ⇒ post d
  | DCPost _ Q              ⇒ Q
  end.

Definition postcondition_from (dec : decorated) : Assertion :=
  match dec with
  | Decorated P d ⇒ post d
  end.

Example precondition_from_while : precondition_from dec_while = True.
Proof. reflexivity. Qed.

Example postcondition_from_while : postcondition_from dec_while = {{ X = 0 }}.
Proof. reflexivity. Qed.
```]

그러면 장식된 프로그램이 올바르다는 것이 무슨 뜻인지 다음과 같이 표현할 수 있습니다.

#linked(27)[```coq
Definition outer_triple_valid (dec : decorated) :=
  {{$(precondition_from dec)}} erase_d dec {{$(postcondition_from dec)}}.
```]

예를 들어 보면 다음과 같습니다.

#linked(28)[```coq
Example dec_while_triple_correct :
     outer_triple_valid dec_while
   =
     {{ True }}
       while X ≠ 0 do X := X - 1 end
     {{ X = 0 }}.
Proof. reflexivity. Qed.
```]
],
  "구문 3": [
=== 검증 조건 추출 <plf-Hoare2-lab105>

함수 `verification_conditions`는 장식된 명령 `d`와 사전 조건 `P`를 받아 하나의 _명제_를 돌려줍니다. 이 명제가 증명될 수 있다면 다음 삼중쌍이 타당함이 따라 나옵니다.

#linked(29)[```coq
{{P}} erase d {{post d}}
```]
],
  "구문 4": [
- 각 명령 형태에 대한 국소 일관성 검사, 그리고
],
  "구문 5": [
_국소 일관성(local consistency)_은 다음과 같이 정의됩니다\...

- 장식된 명령

  #linked(30)[```coq
  skip {{Q}}
  ```]

  는 `P` `->>` `Q`이면 사전 조건 `P`에 대해 국소적으로 일관됩니다.

- `d₁`과 `d₂`의 순차 합성은, `d₁`이 `P`에 대해 국소적으로 일관되고 `d₂`가 `d₁`의 사후 조건에 대해 국소적으로 일관되면 `P`에 대해 국소적으로 일관됩니다.

- 대입

  #linked(31)[```coq
  X := a {{Q}}
  ```]

  는 다음이 성립하면 사전 조건 `P`에 대해 국소적으로 일관됩니다.

  #linked(32)[```coq
  P ->> Q [X ⊢> a]
  ```]

- 조건문

  #linked(33)[```coq
  if b then {{P₁}} d₁ else {{P₂}} d₂ end {{Q}}
  ```]

  는 다음 조건들이 성립하면 사전 조건 `P`에 대해 국소적으로 일관됩니다.

  (1) `P` `∧` `b` `->>` `P₁`

  (2) `P` `∧` `¬b` `->>` `P₂`

  (3) `d₁`이 `P₁`에 대해 국소적으로 일관됩니다

  (4) `d₂`가 `P₂`에 대해 국소적으로 일관됩니다

  (5) `post` `d₁` `->>` `Q`

  (6) `post` `d₂` `->>` `Q`

- 루프

  #linked(34)[```coq
  while b do {{Q}} d end {{R}}
  ```]

  는 다음 조건들이 성립하면 사전 조건 `P`에 대해 국소적으로 일관됩니다.

  (1) `P` `->>` `post` `d`

  (2) `post` `d` `∧` `b` `->>` `Q`

  (3) `post` `d` `∧` `¬b` `->>` `R`

  (4) `d`가 `Q`에 대해 국소적으로 일관됩니다

- 맨 앞에 단언이 추가로 붙은 명령

  #linked(35)[```coq
  ->> {{Q}} d
  ```]

  는 다음 조건들이 성립하면 사전 조건 `P`에 대해 국소적으로 일관됩니다.

  (1) `P` `->>` `Q`

  (2) `d`가 `Q`에 대해 국소적으로 일관됩니다

- 맨 끝에 단언이 추가로 붙은 명령

  #linked(36)[```coq
  d ->> {{Q}}
  ```]

  는 다음 조건들이 성립하면 사전 조건 `P`에 대해 국소적으로 일관됩니다.

  (1) `d`가 `P`에 대해 국소적으로 일관됩니다

  (2) `post` `d` `->>` `Q`
],
  "verification_conditions": linked(37)[```coq
Fixpoint verification_conditions (P : Assertion) (d : dcom) : Prop :=
  match d with
  | DCSkip Q ⇒
         (P ->> Q)
  | DCSeq d₁ d₂ ⇒
         verification_conditions P d₁
      ∧ verification_conditions (post d₁) d₂
  | DCAsgn X a Q ⇒
          P ->> {{ Q [X ⊢> a] }}
  | DCIf b P₁ d₁ P₂ d₂ Q ⇒
         {{ P ∧ b }} ->> P₁
      ∧ {{ P ∧ ¬ b }}  ->> P₂
      ∧ (post d₁ ->> Q) ∧ (post d₂ ->> Q)
      ∧ verification_conditions P₁ d₁
      ∧ verification_conditions P₂ d₂
  | DCWhile b Q d R ⇒
      (* (post d)는 루프 불변식이자 최초의
         사전 조건입니다 *)
         (P ->> post d)
      ∧ {{ $(post d) ∧ b }} ->> Q
      ∧ {{ $(post d) ∧ ¬ b }} ->> R
      ∧ verification_conditions Q d
  | DCPre P' d ⇒
         (P ->> P')
      ∧ verification_conditions P' d
  | DCPost d Q ⇒
         verification_conditions P d
      ∧ (post d ->> Q)
  end.
```],
  "verification_correct": linked(38)[```coq
Theorem verification_correct : ∀ d P,
  verification_conditions P d → {{P}} erase d {{ $(post d) }}.
Proof.
  induction d; intros; simpl in ×.
  - (* Skip *)
    eapply hoare_consequence_pre.
      + apply hoare_skip.
      + assumption.
  - (* Seq *)
    destruct H as [H₁ H₂].
    eapply hoare_seq.
      + apply IHd2. apply H₂.
      + apply IHd1. apply H₁.
  - (* Asgn *)
    eapply hoare_consequence_pre.
      + apply hoare_asgn.
      + assumption.
  - (* If *)
    destruct H as [HPre1 [HPre2 [Hd₁ [Hd₂ [HThen HElse] ] ] ] ].
    apply IHd1 in HThen. clear IHd1.
    apply IHd2 in HElse. clear IHd2.
    apply hoare_if.
      + eapply hoare_consequence; eauto.
      + eapply hoare_consequence; eauto.
  - (* While *)
    destruct H as [Hpre [Hbody1 [Hpost1  Hd] ] ].
    eapply hoare_consequence; eauto.
    apply hoare_while.
    eapply hoare_consequence_pre; eauto.
  - (* Pre *)
    destruct H as [HP Hd].
    eapply hoare_consequence_pre; eauto.
  - (* Post *)
    destruct H as [Hd HQ].
    eapply hoare_consequence_post; eauto.
Qed.
```],
  "verification_conditions_from": linked(39)[```coq
Definition verification_conditions_from
              (dec : decorated) : Prop :=
  match dec with
  | Decorated P d ⇒ verification_conditions P d
  end.
```],
  "verification_conditions_correct": linked(40)[```coq
Corollary verification_conditions_correct : ∀ dec,
  verification_conditions_from dec →
  outer_triple_valid dec.
Proof.
  intros [P d]. apply verification_correct.
Qed.
```],
  // 더 많은 자동화
  "더 많은 자동화 1": linked(41)[```coq
Eval simpl in verification_conditions_from dec_while.
(* ==>
   ((fun _ : state => True) ->>
           (fun _ : state => True)) /\
   ((fun st : state => True /\ negb (st X =? 0) = true) ->>
           (fun st : state => True /\ st X <> 0)) /\
   ((fun st : state => True /\ negb (st X =? 0) <> true) ->>
           (fun st : state => True /\ st X = 0)) /\
   (fun st : state => True /\ st X <> 0) ->>
           (fun _ : state => True) X ⊢> X - 1) /\
   (fun st : state => True /\ st X = 0) ->>
           (fun st : state => st X = 0)
: Prop
*)
```],
  "vc_dec_while": [
#linked(42)[```coq
Example vc_dec_while : verification_conditions_from dec_while.
Proof. verify_assertion. Qed.
```]

검증의 전체 과정을 자동화하려면, `verification_correct`를 사용해 검증 조건을 추출하고, `verify_assertion`으로 할 수 있는 만큼 검증한 다음, 남은 부분을 손으로 마무리하면 됩니다.

#linked(43)[```coq
Ltac verify :=
  intros;
  apply verification_correct;
  verify_assertion.
```]

다음은 dec\_while이 올바르다는 최종적인 형식적 증명입니다.

#linked(44)[```coq
Theorem dec_while_correct :
  outer_triple_valid dec_while.
Proof. verify. Qed.
```]
],
  "swap_dec": linked(45)[```coq
Definition swap_dec (m n:nat) : decorated :=
  <{
    {{ X = m ∧ Y = n}} ->>
         {{ (X + Y) - ((X + Y) - Y) = n ∧ (X + Y) - Y = m }}
    X := X + Y
         {{ X - (X - Y) = n ∧ X - Y = m }};
    Y := X - Y
         {{ X - Y = n ∧ Y = m }};
    X := X - Y
    {{ X = n ∧ Y = m}}
  }>.

Theorem swap_correct : ∀ m n,
  outer_triple_valid (swap_dec m n).
Proof. verify. Qed.
```],
  "positive_difference_dec": [
#linked(46)[```coq
Definition positive_difference_dec :=
  <{
    {{True}}
    if X ≤ Y then
          {{True ∧ X ≤ Y}} ->>
          {{(Y - X) + X = Y ∨ (Y - X) + Y = X}}
      Z := Y - X
          {{Z + X = Y ∨ Z + Y = X}}
    else
          {{True ∧ ¬(X ≤ Y)}} ->>
          {{(X - Y) + X = Y ∨ (X - Y) + Y = X}}
      Z := X - Y
          {{Z + X = Y ∨ Z + Y = X}}
    end
    {{Z + X = Y ∨ Z + Y = X}}
  }>.

Theorem positive_difference_correct :
  outer_triple_valid positive_difference_dec.
Proof. verify. Qed.
```]

==== 연습문제: 별 2개, 표준, 특히 유용 (if\_minus\_plus\_correct) <plf-Hoare2-lab107>
],
  "연습문제 if_minus_plus_correct": body => body,
  "ifMinusPlusDec": none,
  "if_minus_plus_dec": [
#linked(47)[```coq
Definition if_minus_plus_dec :=
  <{
  {{True}}
  if (X ≤ Y) then
              {{ FILL_IN_HERE }} ->>
              {{ FILL_IN_HERE }}
    Z := Y - X
              {{ FILL_IN_HERE }}
  else
              {{ FILL_IN_HERE }} ->>
              {{ FILL_IN_HERE }}
    Y := X + Z
              {{ FILL_IN_HERE }}
  end
  {{ Y = X + Z}} }>.

Theorem if_minus_plus_correct :
  outer_triple_valid if_minus_plus_dec.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 2개, 표준, 선택 (div\_mod\_outer\_triple\_valid) <plf-Hoare2-lab108>

위의 나눗셈 프로그램에 적절한 단언을 채워 넣으세요.

#linked(48)[```coq
Definition div_mod_dec (a b : nat) : decorated :=
  <{
  {{ True }} ->>
  {{ FILL_IN_HERE }}
    X := a
             {{ FILL_IN_HERE }};
    Y := 0
             {{ FILL_IN_HERE }};
    while b ≤ X do
             {{ FILL_IN_HERE }} ->>
             {{ FILL_IN_HERE }}
      X := X - b
             {{ FILL_IN_HERE }};
      Y := Y + 1
             {{ FILL_IN_HERE }}
    end
  {{ FILL_IN_HERE }} ->>
  {{ FILL_IN_HERE }} }>.

Theorem div_mod_outer_triple_valid : ∀ a b,
  outer_triple_valid (div_mod_dec a b).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]
],
  // 예제: 느린 뺄셈
  "예제: 느린 뺄셈 1": linked(49)[```coq
{{ X = m ∧ Y = n }}
  while X ≠ 0 do
    Y := Y - 1;
    X := X - 1
  end
{{ Y = n - m }}
```],
  "예제: 느린 뺄셈 2": linked(50)[```coq
(1)    {{ X = m ∧ Y = n }}  ->>                   (a)
(2)    {{ Inv }}
         while X ≠ 0 do
(3)              {{ Inv ∧ X ≠ 0 }}  ->>          (c)
(4)              {{ Inv [X ⊢> X-1] [Y ⊢> Y-1] }}
           Y := Y - 1;
(5)              {{ Inv [X ⊢> X-1] }}
           X := X - 1
(6)              {{ Inv }}
         end
(7)    {{ Inv ∧ ¬ (X ≠ 0) }}  ->>                (b)
(8)    {{ Y = n - m }}
```],
  "예제: 느린 뺄셈 3": linked(51)[```coq
(1)    {{ X = m ∧ Y = n }} ->>                    (a - OK)
(2)    {{ True }}
         while X ≠ 0 do
(3)                   {{ True ∧ X ≠ 0 }} ->>     (c - OK)
(4)                   {{ True }}
           Y := Y - 1;
(5)                   {{ True }}
           X := X - 1
(6)                   {{ True }}
         end
(7)    {{ True ∧ ~(X ≠ 0) }} ->>                 (b - WRONG!)
(8)    {{ Y = n - m }}
```],
  "예제: 느린 뺄셈 4": linked(52)[```coq
(1)    {{ X = m ∧ Y = n }} ->>                        (a - WRONG!)
(2)    {{ Y = n - m }}
         while X ≠ 0 do
(3)                     {{ Y = n - m ∧ X ≠ 0 }} ->>  (c - WRONG!)
(4)                     {{ Y - 1 = n - m }}
           Y := Y - 1;
(5)                     {{ Y = n - m }}
           X := X - 1
(6)                     {{ Y = n - m }}
         end
(7)    {{ Y = n - m ∧ ~(X ≠ 0) }} ->>                (b - OK)
(8)    {{ Y = n - m }}
```],
  "예제: 느린 뺄셈 5": linked(53)[```coq
(1)    {{ X = m ∧ Y = n }} ->>                            (a - OK)
(2)    {{ Y - X = n - m }}
         while X ≠ 0 do
(3)                    {{ Y - X = n - m ∧ X ≠ 0 }} ->>   (c - OK)
(4)                    {{ (Y - 1) - (X - 1) = n - m }}
           Y := Y - 1;
(5)                    {{ Y - (X - 1) = n - m }}
           X := X - 1
(6)                    {{ Y - X = n - m }}
         end
(7)    {{ Y - X = n - m ∧ ~(X ≠ 0) }} ->>                (b - OK)
(8)    {{ Y = n - m }}
```],
  "subtract_slowly_dec": linked(54)[```coq
Example subtract_slowly_dec (m : nat) (n : nat) : decorated :=
  <{
  {{ X = m ∧  Y = n }} ->>
  {{ Y - X = n - m }}
    while X ≠ 0 do
                  {{ Y - X = n - m ∧ X  ≠  0 }} ->>
                  {{ (Y - 1) - (X - 1) = n - m }}
       Y := Y - 1
                  {{ Y - (X - 1) = n - m }} ;
       X := X - 1
                  {{ Y - X = n - m }}
    end
  {{ Y - X = n - m ∧ X = 0 }} ->>
  {{ Y = n - m }} }>.

Theorem subtract_slowly_outer_triple_valid : ∀ m n,
  outer_triple_valid (subtract_slowly_dec m n).
Proof.
  verify. (* 이 부분은 시간이 좀 걸립니다! *)
Qed.
```],
  // 연습문제: 느린 대입
  "slow_assignment_dec": [
==== 연습문제: 별 2개, 표준 (slow\_assignment) <plf-Hoare2-lab112>

현재 `X`에 저장된 수를 변수 `Y`에 대입하는 우회적인 방법이 있습니다. `Y`를 `0`에서 시작하고, `X`가 `0`이 될 때까지 감소시키면서 매 단계마다 `Y`를 증가시키는 것입니다. 다음은 이 아이디어를 구현한 프로그램입니다. 장식을 채워 넣고, 장식된 프로그램이 올바름을 증명하세요. (증명은 아주 간단할 것입니다.)

#linked(55)[```coq
Example slow_assignment_dec (m : nat) : decorated :=
  <{
    {{ X = m }}
      Y := 0
                    {{ FILL_IN_HERE }} ->>
                    {{ FILL_IN_HERE }} ;
      while X ≠ 0 do
                    {{ FILL_IN_HERE }} ->>
                    {{ FILL_IN_HERE }}
         X := X - 1
                    {{ FILL_IN_HERE }} ;
         Y := Y + 1
                    {{ FILL_IN_HERE }}
      end
    {{ FILL_IN_HERE }} ->>
    {{ Y = m }}
  }>.

Theorem slow_assignment : ∀ m,
  outer_triple_valid (slow_assignment_dec m).
Proof. (* 여기를 채우세요 *) Admitted.
☐
```]
],
  // 예제: 홀짝성
  "예제: 홀짝성 1": linked(56)[```coq
{{ X = m }}
  while 2 ≤ X do
    X := X - 2
  end
{{ X = parity m }}
```],
  "parity": linked(57)[```coq
Fixpoint parity x :=
  match x with
  | 0 ⇒ 0
  | 1 ⇒ 1
  | S (S x') ⇒ parity x'
  end.
```],
  "예제: 홀짝성 2": linked(58)[```coq
{{ X = m }} ->>                                         (a - OK)
{{ parity X = parity m }}
  while 2 ≤ X do
               {{ parity X = parity m ∧ 2 ≤ X }} ->>  (c - OK)
               {{ parity (X-2) = parity m }}
    X := X - 2
               {{ parity X = parity m }}
  end
{{ parity X = parity m ∧ ~(2 ≤ X) }} ->>              (b - OK)
{{ X = parity m }}
```],
  "parity_dec": [
==== 연습문제: 별 3개, 표준, 선택 (parity) <plf-Hoare2-lab114>

위의 비형식적인 장식된 프로그램을 형식적인 것으로 옮기고, 그것이 올바름을 증명하세요.

힌트: 사실 좋은 증명으로 이어지는 루프 불변식은 여러 가지가 있습니다. 그중 특히 간단한 증명으로 이어지는 것은 `parity` `X` `=` `parity` `m`입니다. 좀 더 형식적으로는, `#` 구문을 사용해 `parity` 함수의 적용을 단언의 구문으로 끌어올려 `{{` `#parity` `X` `=` `#parity` `m` `}}`로 쓸 수 있습니다.

#linked(59)[```coq
Definition parity_dec (m:nat) : decorated :=
  <{
  {{ X = m }} ->>
  {{ FILL_IN_HERE }}
    while 2 ≤ X do
                  {{ FILL_IN_HERE }} ->>
                  {{ FILL_IN_HERE }}
      X := X - 2
                  {{ FILL_IN_HERE }}
    end
  {{ FILL_IN_HERE }} ->>
  {{ X = #parity m }} }>.
```]

제안한 루프 불변식을 사용한다면 다음 보조정리들이(그리고 `leb_complete`와 `leb_correct`도) 도움이 될 것입니다.

#linked(60)[```coq
Lemma parity_ge_2 : ∀ x,
  2 ≤ x →
  parity (x - 2) = parity x.
Proof.
  destruct x; intros; simpl.
  - reflexivity.
  - destruct x; simpl.
    + lia.
    + rewrite sub_0_r. reflexivity.
Qed.

Lemma parity_lt_2 : ∀ x,
  ¬ 2 ≤ x →
  parity x = x.
Proof.
  induction x; intros; simpl.
  - reflexivity.
  - destruct x.
    + reflexivity.
    + lia.
Qed.

Theorem parity_outer_triple_valid : ∀ m,
  outer_triple_valid (parity_dec m).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]
],
  // 예제: 제곱근 구하기
  "예제: 제곱근 구하기 1": linked(61)[```coq
{{ X=m }}
  Z := 0;
  while (Z+1)*(Z+1) ≤ X do
    Z := Z+1
  end
{{ Z×Z≤m ∧ m<(Z+1)*(Z+1) }}
```],
  "예제: 제곱근 구하기 2": linked(62)[```coq
(1)  {{ X=m }} ->>                  (a - second conjunct of (2) WRONG!)
(2)  {{ 0*0 ≤ m ∧ m<(0+1)*(0+1) }}
        Z := 0
(3)            {{ Z×Z ≤ m ∧ m<(Z+1)*(Z+1) }};
        while (Z+1)*(Z+1) ≤ X do
(4)            {{ Z×Z≤m ∧ m<(Z+1)*(Z+1)
                         ∧ (Z+1)*(Z+1)<=X }} ->>          (c - WRONG!)
(5)            {{ (Z+1)*(Z+1)<=m ∧ m<((Z+1)+1)*((Z+1)+1) }}
          Z := Z+1
(6)            {{ Z×Z≤m ∧ m<(Z+1)*(Z+1) }}
        end
(7)  {{ Z×Z≤m ∧ m<(Z+1)*(Z+1) ∧ ~((Z+1)*(Z+1)<=X) }} ->>    (b - OK)
(8)  {{ Z×Z≤m ∧ m<(Z+1)*(Z+1) }}
```],
  "예제: 제곱근 구하기 3": linked(63)[```coq
{{ X=m }} ->>                                           (a - OK)
{{ X=m ∧ 0*0 ≤ m }}
  Z := 0
             {{ X=m ∧ Z×Z ≤ m }};
  while (Z+1)*(Z+1) ≤ X do
             {{ X=m ∧ Z×Z≤m ∧ (Z+1)*(Z+1)<=X }} ->>  (c - OK)
             {{ X=m ∧ (Z+1)*(Z+1)<=m }}
    Z := Z + 1
             {{ X=m ∧ Z×Z≤m }}
  end
{{ X=m ∧ Z×Z≤m ∧ ~((Z+1)*(Z+1)<=X) }} ->>            (b - OK)
{{ Z×Z≤m ∧ m<(Z+1)*(Z+1) }}
```],
  "sqrt_dec": [
==== 연습문제: 별 3개, 표준, 선택 (sqrt) <plf-Hoare2-lab116>

위의 비형식적인 장식된 프로그램을 형식적인 것으로 옮기고, 그것이 올바름을 증명하세요.

힌트: 여기서 루프 불변식은 Z\*Z가 언제나 X 이하임을 보장해야 합니다.

#linked(64)[```coq
Definition sqrt_dec (m:nat) : decorated :=
  <{
    {{ X = m }} ->>
    {{ FILL_IN_HERE }}
      Z := 0
                   {{ FILL_IN_HERE }};
      while ((Z+1)×(Z+1) ≤ X) do
                   {{ FILL_IN_HERE }} ->>
                   {{ FILL_IN_HERE }}
        Z := Z + 1
                   {{ FILL_IN_HERE }}
      end
    {{ FILL_IN_HERE }} ->>
    {{ Z×Z≤m ∧ m<(Z+1)×(Z+1) }}
  }>.

Theorem sqrt_correct : ∀ m,
  outer_triple_valid (sqrt_dec m).
Proof. (* 여기를 채우세요 *) Admitted.
```]
],
  // 예제: 제곱
  "예제: 제곱 1": linked(65)[```coq
{{ X = m }}
  Y := 0;
  Z := 0;
  while Y ≠ X  do
    Z := Z + X;
    Y := Y + 1
  end
{{ Z = m×m }}
```],
  "예제: 제곱 2": linked(66)[```coq
{{ X = m }} ->>                                       (a - WRONG)
{{ 0 = m×m ∧ X = m }}
  Y := 0
               {{ 0 = m×m ∧ X = m }};
  Z := 0
               {{ Z = m×m ∧ X = m }};
  while Y ≠ X do
               {{ Z = m×m ∧ X = m ∧ Y ≠ X }} ->>   (c - WRONG)
               {{ Z+X = m×m ∧ X = m }}
    Z := Z + X
               {{ Z = m×m ∧ X = m }};
    Y := Y + 1
               {{ Z = m×m ∧ X = m }}
  end
{{ Z = m×m ∧ X = m ∧ ~(Y ≠ X) }} ->>               (b - OK)
{{ Z = m×m }}
```],
  "예제: 제곱 3": linked(67)[```coq
{{ X = m }} ->>                                        (a - OK)
{{ 0 = 0*m ∧ X = m }}
  Y := 0
                {{ 0 = Y×m ∧ X = m }};
  Z := 0
                {{ Z = Y×m ∧ X = m }};
  while Y ≠ X do
                {{ Z = Y×m ∧ X = m ∧ Y ≠ X }} ->>   (c - OK)
                {{ Z+X = (Y+1)*m ∧ X = m }}
    Z := Z + X
                {{ Z = (Y+1)*m ∧ X = m }};
    Y := Y + 1
                {{ Z = Y×m ∧ X = m }}
  end
{{ Z = Y×m ∧ X = m ∧ ~(Y ≠ X) }} ->>                (b - OK)
{{ Z = m×m }}
```],
  "예제: 제곱 4": [
☐
],
  // 연습문제: 팩토리얼
  "fact": [
==== 연습문제: 별 4개, 고급 (factorial\_correct) <plf-Hoare2-lab119>

`n!`은 `n`의 팩토리얼(즉, `n!` `=` `1*2*...*n`)을 나타낸다는 것을 떠올려 봅시다. 형식적으로, 팩토리얼 함수는 Rocq 표준 라이브러리에 다음과 동치인 방식으로 재귀적으로 정의되어 있습니다.

#linked(68)[```coq
Fixpoint fact (n : nat) : nat :=
  match n with
  | O ⇒ 1
  | S n' ⇒ n × (fact n')
  end.
```]

#linked(69)[```coq
Compute fact 5. (* ==> 120 *)
```]
],
  "연습문제 factorial_correct": body => body,
  "fact 2": none,
  "연습문제: 팩토리얼 1": [
여러분이 정의한 `factorial`과 `slow_assignment_dec`을 참고하여, 팩토리얼 함수를 구현하는 형식적인 장식된 프로그램 `factorial_dec`을 작성하세요. 힌트: 단언 안에서 Imp 변수에 함수를 적용할 때 `#`을 쓰는 방법을 떠올려 보세요.
],
  "factorialDec": none,
  "factorial_dec": [
힌트: 이 두 하위 목표를 증명하기가 지루해진다면, 수학 연산을 Rocq에서 더 다루기 쉽게 하려면 단언을 어떻게 다시 쓸 수 있을지 생각해 보세요. 예를 들어 `1` `+` `...` 꼴이 `...` `+` `1` 꼴보다 다루기 쉽다는 점을 떠올려 보세요.

#linked(70)[```coq
Example factorial_dec (m:nat) : decorated
(* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

(* 여기를 채우세요 *)

Theorem factorial_correct: ∀ m,
  outer_triple_valid (factorial_dec m).
Proof. (* 여기를 채우세요 *) Admitted.
☐
```]
],
  // 연습문제: 최솟값
  "연습문제: 최솟값 1": [
==== 연습문제: 별 3개, 고급 (minimum\_correct) <plf-Hoare2-lab121>
],
  "연습문제 minimum_correct": body => body,
  "minimumDec": none,
  "minimum_dec": [
또한 단언 안에서 Rocq 함수를 적용할 때는 올바르게 파싱되도록 `ap` 또는 `ap₂`가 필요하다는 것을 기억하세요. 예를 들어 단언 안에서 `min` `a` `b`는 `ap₂` `min` `a` `b`로 써야 합니다.

`andb_true_eq`가 유용할 수 있습니다(등식의 방향을 맞추기 위해 대칭성을 먼저 사용해야 할 수도 있습니다).

#linked(71)[```coq
Definition minimum_dec (a b : nat) : decorated :=
  <{
    {{ True }} ->>
    {{ FILL_IN_HERE }}
      X := a
             {{ FILL_IN_HERE }};
      Y := b
             {{ FILL_IN_HERE }};
      Z := 0
             {{ FILL_IN_HERE }};
      while X ≠ 0 && Y ≠ 0 do
             {{ FILL_IN_HERE }} ->>
             {{ FILL_IN_HERE }}
        X := X - 1
             {{ FILL_IN_HERE }};
        Y := Y - 1
             {{ FILL_IN_HERE }};
        Z := Z + 1
             {{ FILL_IN_HERE }}
      end
    {{ FILL_IN_HERE }} ->>
    {{ Z = #min a b }}
  }>.

Theorem minimum_correct : ∀ a b,
  outer_triple_valid (minimum_dec a b).
Proof. (* 여기를 채우세요 *) Admitted.
☐
```]
],
  // 연습문제: 두 개의 루프
  "연습문제: 두 개의 루프 1": [
==== 연습문제: 별 3개, 표준 (two\_loops) <plf-Hoare2-lab123>
],
  "연습문제 two_loops": body => body,
  "연습문제: 두 개의 루프 2": linked(72)[```coq
X := 0;
Y := 0;
Z := c;
while X ≠ a do
  X := X + 1;
  Z := Z + 1
end;
while Y ≠ b do
  Y := Y + 1;
  Z := Z + 1
end
```],
  "twoLoopsDec": none,
  "two_loops_dec": linked(73)[```coq
Definition two_loops_dec (a b c : nat) : decorated :=
  <{
    {{ True }} ->>
    {{ FILL_IN_HERE }}
      X := 0
                   {{ FILL_IN_HERE }};
      Y := 0
                   {{ FILL_IN_HERE }};
      Z := c
                   {{ FILL_IN_HERE }};
      while X ≠ a do
                   {{ FILL_IN_HERE }} ->>
                   {{ FILL_IN_HERE }}
        X := X + 1
                   {{ FILL_IN_HERE }};
        Z := Z + 1
                   {{ FILL_IN_HERE }}
      end
                   {{ FILL_IN_HERE }} ->>
                   {{ FILL_IN_HERE }};
      while Y ≠ b do
                   {{ FILL_IN_HERE }} ->>
                   {{ FILL_IN_HERE }}
        Y := Y + 1
                   {{ FILL_IN_HERE }};
        Z := Z + 1
                   {{ FILL_IN_HERE }}
      end
    {{ FILL_IN_HERE }} ->>
    {{ Z = a + b + c }}
  }>.

Theorem two_loops : ∀ a b c,
  outer_triple_valid (two_loops_dec a b c).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 연습문제: 거듭제곱 급수
  "연습문제: 거듭제곱 급수 1": [
==== 연습문제: 별 4개, 표준, 선택 (dpow2) <plf-Hoare2-lab125>
],
  "연습문제 dpow2": body => body,
  "연습문제: 거듭제곱 급수 2": linked(74)[```coq
X := 0;
Y := 1;
Z := 1;
while X ≠ m do
  Z := 2 × Z;
  Y := Y + Z;
  X := X + 1
end
```],
  "pow2": [
#linked(75)[```coq
Fixpoint pow2 n :=
  match n with
  | 0 ⇒ 1
  | S n' ⇒ 2 × (pow2 n')
  end.

Definition dpow2_dec (n : nat) :=
  <{
    {{ True }} ->>
    {{ FILL_IN_HERE }}
      X := 0
               {{ FILL_IN_HERE }};
      Y := 1
               {{ FILL_IN_HERE }};
      Z := 1
               {{ FILL_IN_HERE }};
      while X ≠ n do
               {{ FILL_IN_HERE }} ->>
               {{ FILL_IN_HERE }}
        Z := 2 × Z
               {{ FILL_IN_HERE }};
        Y := Y + Z
               {{ FILL_IN_HERE }};
        X := X + 1
               {{ FILL_IN_HERE }}
      end
    {{ FILL_IN_HERE }} ->>
    {{ Y = #pow2 (n+1) - 1 }}
  }>.
```]

유용할 만한 보조정리 몇 개입니다\...

#linked(76)[```coq
Lemma pow2_plus_1 : ∀ n,
  pow2 (n+1) = pow2 n + pow2 n.
Proof.
  induction n; simpl.
  - reflexivity.
  - lia.
Qed.

Lemma pow2_le_1 : ∀ n, pow2 n ≥ 1.
Proof.
  induction n; simpl; [constructor | lia].
Qed.
```]

주요 정확성 정리입니다.
],
  "dpow2_down_correct": [
#linked(77)[```coq
Theorem dpow2_down_correct : ∀ n,
  outer_triple_valid (dpow2_dec n).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 2개, 고급, 선택 (fib\_eqn) <plf-Hoare2-lab126>

피보나치 함수는 보통 다음과 같이 씁니다.

#linked(78)[```coq
Fixpoint fib n :=
  match n with
  | 0 ⇒ 1
  | 1 ⇒ 1
  | _ ⇒ fib (pred n) + fib (pred (pred n))
  end.
```]

이 정의는 Rocq의 종료 검사기를 통과하지 못하지만, 조금 더 투박한 다음 정의는 통과합니다.

#linked(79)[```coq
Fixpoint fib n :=
  match n with
  | 0 ⇒ 1
  | S n' ⇒ match n' with
            | 0 ⇒ 1
            | S n'' ⇒ fib n' + fib n''
            end
  end.
```]
],
  "연습문제 fib_eqn": body => body,
  "fib": none,
  "fib_eqn": none,
  "fib_eqn 2": [
#linked(80)[```coq
Lemma fib_eqn : ∀ n,
  n > 0 →
  fib n + fib (pred n) = fib (1 + n).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 4개, 고급, 선택 (fib) <plf-Hoare2-lab127>
],
  "연습문제 fib": body => body,
  "연습문제: 거듭제곱 급수 3": linked(81)[```coq
X := 1;
Y := 1;
Z := 1;
while X ≠ 1 + n do
  T := Z;
  Z := Z + Y;
  Y := T;
  X := 1 + X
end
```],
  "T": none,
  "dfib": [
#linked(82)[```coq
{{ True }} dfib {{ Y = fib n }}
```]

단언에서 `ap` 표기를 여러 번 사용해야 할 것입니다. 모든 것이 잘 된다면 증명은 아주 짧을 것입니다.

#linked(83)[```coq
Definition T : string := "T".

Definition dfib (n : nat) : decorated :=
  <{
    {{ True }} ->>
    {{ FILL_IN_HERE }}
    X := 1
                {{ FILL_IN_HERE }} ;
    Y := 1
                {{ FILL_IN_HERE }} ;
    Z := 1
                {{ FILL_IN_HERE }} ;
    while X ≠ 1 + n do
                  {{ FILL_IN_HERE }} ->>
                  {{ FILL_IN_HERE }}
      T := Z
                  {{ FILL_IN_HERE }};
      Z := Z + Y
                  {{ FILL_IN_HERE }};
      Y := T
                  {{ FILL_IN_HERE }};
      X := 1 + X
                  {{ FILL_IN_HERE }}
    end
    {{ FILL_IN_HERE }} ->>
    {{ Y = #fib n }}
   }>.

Theorem dfib_correct : ∀ n,
  outer_triple_valid (dfib n).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 5개, 고급, 선택 (improve\_dcom) <plf-Hoare2-lab128>

위에서 정의한 형식적인 장식된 프로그램은 앞에서 정의한 비형식적인 것과 최대한 비슷해 보이도록 만든 것입니다. 이 요구 사항을 버린다면, 최종 사후 조건과 루프 불변식만 명시적으로 제공하도록 하고 나머지 주석은 거의 모두 없앨 수 있습니다. 이렇게 해 보세요. 즉, 주석을 가능한 한 적게 쓰는 새로운 버전의 dcom을 정의하고, `verification_correct` 정리에 이르는 나머지 형식적 전개를 그에 맞게 고치세요.

```coq
(* 여기를 채우세요 *)
☐
```

== 최약 사전 조건 (선택 사항) <plf-Hoare2-lab129>
],
  "연습문제: 거듭제곱 급수 4": [
#linked(84)[```coq
{{ False }}  X := Y + 1  {{ X ≤ 5 }}
```]

는 그다지 흥미롭지 _않습니다_. 완벽하게 타당하기는 하지만 쓸모 있는 정보를 아무것도 알려 주지 않습니다. 이 사전 조건을 만족하는 상태가 하나도 없으므로, 명령 `X` `:=` `Y` `+` `1`을 사용해 사후 조건 `X` `≤` `5`를 달성할 수 있는 상황을 전혀 기술하지 않기 때문입니다.

이와 달리

#linked(85)[```coq
{{ Y ≤ 4 ∧ Z = 0 }}  X := Y + 1 {{ X ≤ 5 }}
```]

는 쓸모 있는 사전 조건을 가지고 있습니다. 어떻게든 `Y` `≤` `4` `∧` `Z` `=` `0`임을 아는 상황을 만들 수 있다면, 이 명령을 실행했을 때 사후 조건을 만족하는 상태가 만들어진다는 것을 알려 주기 때문입니다. 하지만 이 사전 조건은 최대한 쓸모 있는 것은 아닙니다. 사전 조건의 `Z` `=` `0` 부분은 사실 사후 조건 `X` `≤` `5`와 아무 관련이 없기 때문입니다.
],
  "연습문제: 거듭제곱 급수 5": linked(86)[```coq
{{ Y ≤ 4 }}  X := Y + 1  {{ X ≤ 5 }}
```],
  "is_wp": [
#linked(87)[```coq
Definition is_wp P c Q :=
  {{P}} c {{Q}} ∧
  ∀ P', {{P'}} c {{Q}} → (P' ->> P).
```]

=== 연습문제: 별 1개, 표준, 선택 (wp) <plf-Hoare2-lab130>

다음 명령들의, 주어진 사후 조건에 대한 최약 사전 조건은 무엇일까요?

#linked(88)[```coq
1) {{ ? }}  skip  {{ X = 5 }}

2) {{ ? }}  X := Y + Z {{ X = 5 }}

3) {{ ? }}  X := Y  {{ X = Y }}

4) {{ ? }}
   if X = 0 then Y := Z + 1 else Y := W + 2 end
   {{ Y = 5 }}

5) {{ ? }}
   X := 5
   {{ X = 0 }}

6) {{ ? }}
   while true do X := 0 end
   {{ X = 0 }}
```]

```coq
(* 여기를 채우세요 *)
☐
```

=== 연습문제: 별 3개, 고급, 선택 (is\_wp) <plf-Hoare2-lab131>
],
  "연습문제 is_wp": body => body,
  "is_wp_example": none,
  "hoare_asgn_weakest": [
참고: Rocq가 이 세 입력을 호어 삼중쌍으로 파싱하지 않도록, `is_wp`에 넘기는 입력에는 괄호를 씌워야 합니다.

#linked(89)[```coq
Theorem is_wp_example :
  is_wp ({{ Y ≤ 4 }}) (<{X := Y + 1}>) ({{ X ≤ 5 }}).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

=== 연습문제: 별 2개, 고급, 선택 (hoare\_asgn\_weakest) <plf-Hoare2-lab132>

`hoare_asgn` 규칙의 사전 조건이 실제로 최약 사전 조건임을 보이세요.

#linked(90)[```coq
Theorem hoare_asgn_weakest : ∀ Q X a,
  is_wp ({{ Q [X ⊢> a] }}) <{ X := a }> Q.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```]

=== 연습문제: 별 2개, 고급, 선택 (hoare\_havoc\_weakest) <plf-Hoare2-lab133>
],
  "연습문제 hoare_havoc_weakest": body => body,
  "validHoareTriple_def'": none,
  "hoare_havoc_weakest": [
#linked(91)[```coq
Module Himp2.
Import Himp.

Lemma hoare_havoc_weakest : ∀ (P Q : Assertion) (X : string),
  {{ P }} havoc X {{ Q }} →
  P ->> havoc_pre X Q.
Proof.
(* 여기를 채우세요 *) Admitted.
End Himp2.
☐
```]

```coq
(* 2026-08-24 09:57 *)
```
],
)

#hoare2(..side(ids, parts))

import VersoManual
import SFVerso
import PLF.Hoare2.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Hoare2: 호어 논리, 2부" =>
%%%
tag := "Hoare2"
file := "Hoare2"
number := false
%%%

```coq (links := 1)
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
```

# 장식된 프로그램
%%%
tag := "Hoare2-lab96"
file := "Decorated-Programs"
number := false
%%%

호어 논리의 아름다움은 그것이 _구문 주도적(syntax directed)이라는 데 있습니다. 즉, 증명의 구조가 프로그램의 구조를 정확히 따라갑니다._

_그래서 프로그램의 각 명령에 적절한 단언을 붙여 프로그램을 "장식"하면, 저수준의 계산 세부 사항은 생략한 채 호어 논리 증명의 핵심 아이디어를 기록할 수 있습니다._

__이렇게 만든 _장식된 프로그램_은 자기 자신이 올바르다는 논증을 그 안에 담고 있습니다.__

_예를 들어 다음 프로그램을 생각해 봅시다._

```coq (links := 2)
X := m;
Z := p;
while X ≠ 0 do
  Z := Z - 1;
  X := X - 1
end
```

_이 프로그램에 대한 명세 하나를 호어 삼중쌍 형태로 적어 보면 다음과 같습니다._

```coq (links := 3)
{{ True }}
X := m;
Z := p;
while X ≠ 0 do
  Z := Z - 1;
  X := X - 1
end
{{ Z = p - m }}
```

__(_매개변수_ `m`과 `p`에 유의하세요. 이들은 고정되어 있지만 임의인 수를 나타냅니다. 형식적으로는 그저 `nat` 타입의 Rocq 변수입니다.)__

_다음은 이 명세의 증명을 담고 있는, 이 프로그램의 장식된 버전입니다._

```coq (links := 4)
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
```

_구체적으로 말하면, 장식된 프로그램은 프로그램 텍스트 사이사이에 단언(때로는 ->>로 구분된 여러 개의 단언)을 끼워 넣은 것입니다._

_장식된 프로그램은 호어 논리 증명을 간결하게 표현한 것으로 볼 수 있습니다. 각 명령을 둘러싼 단언들은 프로그램의 그 부분에 대해 호어 논리 규칙 중 하나를 써서 증명해야 할 호어 삼중쌍을 지정하고, 프로그램 자체의 구조는 이 개별 단계들을 어떻게 조립해 프로그램 전체에 대한 증명을 만드는지 보여 줍니다._

__우리의 목표는 이런 장식된 프로그램을 "거의 자동으로" 검증하는 것입니다. 하지만 무언가를 검증하려면 먼저 주어진 명세에 대한 증명을 _찾을_ 수 있어야 하고, 그러려면 알맞은 단언을 찾아내야 합니다. 이 일은 루프 불변식을 찾는 것만 빼면 거의 기계적으로 할 수 있습니다. 이 절의 나머지 부분에서는 루프가 없거나 루프 불변식이 단순한 짧은 프로그램 몇 개를 가지고 장식을 만드는 방법을 자세히 설명합니다. 더 흥미로운 루프 불변식을 찾는 문제는 이 장의 뒷부분에서 다시 다룹니다.__

## 예제: 교환
%%%
tag := "Hoare2-lab97"
number := false
%%%

임시 변수에 대입하는 대신 덧셈과 뺄셈을 이용해 두 변수의 값을 맞바꾸는 다음 프로그램을 생각해 봅시다.

```coq (links := 5)
X := X + Y;
Y := X - Y;
X := X - Y
```

이 프로그램이 올바르다는 것, 즉 정말로 `X`와 `Y`를 맞바꾼다는 것을 다음과 같이 장식의 형태로 증명할 수 있습니다.

```coq (links := 6)
(1)    {{ X = m ∧ Y = n }} ->>
(2)    {{ (X + Y) - ((X + Y) - Y) = n ∧ (X + Y) - Y = m }}
         X := X + Y
(3)                     {{ X - (X - Y) = n ∧ X - Y = m }};
         Y := X - Y
(4)                     {{ X - Y = n ∧ Y = m }};
         X := X - Y
(5)    {{ X = n ∧ Y = m }}
```

장식은 다음과 같이 만들 수 있습니다.

* 장식되지 않은 프로그램(번호가 없는 줄들)에서 시작합니다.

* 명세, 즉 바깥쪽 사전 조건 (1)과 사후 조건 (5)를 추가합니다. 사전 조건에서는 매개변수 `m`과 `n`을 사용해 변수 `X`와 `Y`의 초깃값을 기억해 두고, 사후 조건 (5)에서 이를 참조할 수 있게 합니다.

* (5)에서 출발해 (2)에 이를 때까지 기계적으로 거꾸로 진행합니다. 각 단계에서는 대입의 사후 조건에서 대입되는 변수를 대입의 우변으로 치환하여 그 대입의 사전 조건을 얻습니다. 예를 들어 (5)에서 `X`를 `X` `-` `Y`로 치환하여 (4)를 얻고, (4)에서 `Y`를 `X` `-` `Y`로 치환하여 (3)을 얻습니다.

* 마지막으로, 고등학교 수준의 대수를 조금 써서 (1)이 논리적으로 (2)를 함의함을, 즉 (1)에서 (2)로 넘어가는 단계가 귀결 규칙을 타당하게 사용한 것임을 검증합니다.

## 예제: 단순한 조건문
%%%
tag := "Hoare2-lab98"
number := false
%%%

다음은 조건문을 사용하는 간단한 장식된 프로그램입니다.

```coq (links := 7)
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
```

이 장식은 다음과 같이 만들 수 있습니다.

* 바깥쪽 사전 조건 (1)과 사후 조건 (8)에서 시작합니다.

* `hoare_if` 규칙이 정한 형식에 따라 사후 조건 (8)을 (4)와 (7)에 복사합니다. 사전 조건 (1)과 조건문의 조건식을 논리곱으로 묶어 (2)를 얻습니다. (1)과 조건문의 조건식의 부정을 논리곱으로 묶어 (5)를 얻습니다.

* 대입 규칙을 사용해 (3)을 얻기 위해 (4)에서 `Z`를 `Y` `-` `X`로 치환합니다. (6)을 얻으려면 (7)에서 `Z`를 `X` `-` `Y`로 치환합니다.

* 마지막으로 (2)가 (3)을 함의하고 (5)가 (6)을 함의함을 검증합니다. 두 함의 모두 조건식에서 얻은 `X`와 `Y`의 대소 관계에 결정적으로 의존합니다. 예를 들어 `X` `≤` `Y`임을 알면, `Y`에서 `X`를 뺀 뒤 다시 `X`를 더했을 때 (3)의 첫 번째 논리합 항이 요구하는 대로 `Y`가 나온다는 것이 보장됩니다. 마찬가지로 `¬` `(X` `≤` `Y)`임을 알면, `X`에서 `Y`를 뺀 뒤 다시 `Y`를 더했을 때 (6)의 두 번째 논리합 항이 요구하는 대로 `X`가 나온다는 것이 보장됩니다. 임의의 자연수 `n`과 `m`에 대해 `n` `-` `m` `+` `m` `=` `n`이 성립하지는 _않는다는_ 점에 유의하세요(예를 들어 `3` `-` `5` `+` `5` `=` `5`입니다).

### 연습문제: 별 2개, 표준, 선택 (if\_minus\_plus\_reloaded)
%%%
tag := "Hoare2-lab99"
number := false
%%%

참고: 이 연습문제는 선택으로 표시되어 있지만, 아래에 나오는 (선택이 아닌) `if_minus_plus_correct` 연습문제를 위한 아주 좋은 준비 운동입니다!

다음 프로그램에 타당한 장식을 채워 넣으세요.

```coq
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
```

`->>`를 사용한 각 부분이 왜 타당한지 간단히 설명하세요.

☐

## 예제: 0으로 줄이기
%%%
tag := "Hoare2-lab100"
number := false
%%%

다음은 너무 단순해서 `True`만으로도 루프 불변식이 되는 `while` 루프입니다.

```coq (links := 8)
(1)    {{ True }}
         while X ≠ 0 do
(2)                  {{ True ∧ X ≠ 0 }} ->>
(3)                  {{ True }}
           X := X - 1
(4)                  {{ True }}
         end
(5)    {{ True ∧ ~(X ≠ 0) }} ->>
(6)    {{ X = 0 }}
```

장식은 다음과 같이 만들 수 있습니다.

* 바깥쪽 사전 조건 (1)과 사후 조건 (6)에서 시작합니다.

* `hoare_while` 규칙이 정한 형식에 따라 (1)을 (4)에 복사합니다. (1)과 루프 조건을 논리곱으로 묶어 (2)를 얻습니다. 또 (1)과 루프 조건의 부정을 논리곱으로 묶어 (5)를 얻습니다.

* 최종 사후 조건 (6)이 (5)와 구문적으로 일치하지 않으므로 둘 사이에 함의를 추가합니다.

* 단언 (4)에 대입 규칙을 적용해 자명한 치환을 하면 단언 (3)을 얻습니다.

* (2)와 (3) 사이에 함의를 추가합니다.

마지막으로 두 함의가 실제로 성립하는지 확인합니다. 둘 다 자명합니다.

## 예제: 나눗셈
%%%
tag := "Hoare2-lab101"
number := false
%%%

루프에 대한 단순한 추론의 예를 하나 더 해 봅시다.

다음 Imp 프로그램은 매개변수 `m`과 `n`의 정수 몫과 나머지를 계산합니다.

```coq (links := 9)
X := m;
Y := 0;
while n ≤ X do
  X := X - n;
  Y := Y + 1
end;
```

`m`과 `n`을 구체적인 수로 바꾸고 프로그램을 실행하면, 변수 `X`에는 `m`을 `n`으로 나눈 나머지가, `Y`에는 몫이 담긴 채로 종료합니다.

이 프로그램에 명세를 주려면, `m`을 `n`으로 나누면 `n` `×` `Y` `+` `X` `=` `m` `∧` `X` `<` `n`을 만족하는 나머지 `X`와 몫 `Y`가 나온다는 사실을 떠올려야 합니다.

다행히도 이 프로그램에서는 루프 불변식을 아주 깊이 고민할 필요가 없습니다. 루프 불변식은 그저 첫 번째 논리곱 항인 `n` `×` `Y` `+` `X` `=` `m`이고, 이를 사용해 프로그램을 장식할 수 있습니다.

```coq (links := 10)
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
```

단언 (4), (5), (8), (9)는 루프 불변식과 루프 조건으로부터 기계적으로 유도됩니다. 단언 (8), (7), (6)은 (8)에서 (6)으로 거꾸로 가면서 대입 규칙을 사용해 유도됩니다. 단언 (4), (3), (2) 역시 대입 규칙을 거꾸로 적용한 결과입니다.

프로그램을 장식했으니 이제 귀결 규칙을 올바르게 사용했는지, 즉 (1)이 (2)를 함의하고, (5)가 (6)을 함의하며, (9)가 (10)을 함의하는지만 확인하면 됩니다. 실제로 그렇습니다.

* (1) ->> (2): 대수적으로 자명합니다.

* (5) ->> (6): `n` `≤` `X`이므로 (6)의 뺄셈이 0으로 잘리지 않는다는 것이 보장됩니다. 따라서 (6)을 `n` `×` `Y` `+` `n` `+` `X` `-` `n`으로 고쳐 쓰고 `n`들을 소거할 수 있으며, 그 결과는 (5)의 왼쪽 논리곱 항이 됩니다.

* (9) ->> (10): `¬` `(n` `≤` `X)`이면 `X` `<` `n`입니다. 고등학교 대수로 바로 알 수 있습니다.

이로써 타당한 장식된 프로그램을 얻었습니다.

## 장식된 프로그램에서 형식적 증명으로
%%%
tag := "Hoare2-lab102"
number := false
%%%

장식된 프로그램 형태의 비형식적 증명이 있으면, 호어 논리 규칙에 대응하는 Rocq 정리들을 사용해 거기서 형식적 증명을 읽어 내는 것은 "원리적으로는 쉽습니다". 하지만 이런 증명은 다소 길고 번거로울 수 있습니다.

이 증명의 어디에서도 `valid_hoare_triple`의 정의를 펼치지 _않는다는_ 점에 유의하세요. 지금 우리가 하고 있는 게임의 요점은 호어 규칙들을 프로그램에 대해 추론하기 위한 자기 완결적인 논리로 사용하는 것입니다.

예를 들어...

```coq (links := 11)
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
```

{ref "Hoare"}[Hoare]에서 우리는 단언이 관련된 증명을 자동화하기 위해 `assertion_auto`라는 이름의 택틱들을 도입했습니다.

다음 선언은 이 장의 나머지 부분에서 단언을 증명할 때 도움이 될 좀 더 정교한 택틱을 도입합니다. 세부 사항을 이해할 필요는 없지만 간단히 말하면, 이 택틱은 `split`을 반복해서 사용해 모든 논리곱을 별개의 하위 목표로 바꾸고, 불리언과 등식·부등식에 관한 여러 정리를 사용해 보고, 그런 다음 `eauto`와 `lia`로 가능한 한 많은 하위 목표를 끝냅니다. `verify_assertion`이 할 일을 마친 뒤 남는 것은 증명의 "흥미로운 부분"뿐이어야 합니다(운이 좋다면 아무것도 남지 않을 수도 있습니다!).

```coq (links := 12)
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
```

이 택틱을 쓰면 `reduce_to_zero`를 꽤 쉽게 검증할 수 있습니다.

```coq (links := 13)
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
```

이 예제는 장식된 프로그램에서 형식적 증명의 주요 요소를 읽어 내는 것이 개념적으로 간단하다는 것을 보여 줍니다. 실제로 이 과정은 너무나 간단해서 자동화할 수도 있는데, 이는 다음에 살펴보겠습니다.

# 형식적인 장식된 프로그램
%%%
tag := "Hoare2-lab103"
file := "Formal-Decorated-Programs"
number := false
%%%

장식된 프로그램에 대한 우리의 비형식적 관례는 호어 삼중쌍을 "보여 주는" 한 가지 방법이라고 할 수 있습니다. 여기서는 명령 사이사이에 단언을 충분히 넣어 두어서, 삼중쌍의 타당성을 확인하는 일이 어떤 단언이 다른 단언을 함의함을 보이는 간단한 논리적·대수적 계산으로 줄어듭니다.

이 절에서는 이런 표현 방식을 완전히 형식적으로 만들 수 있으며, 더 나아가 장식된 프로그램의 타당성 검사를 상당 부분 자동화할 수 있음을 보입니다.

## 구문
%%%
tag := "Hoare2-lab104"
number := false
%%%

가장 먼저 할 일은 Imp 명령의 구문을 변형하여, "장식"이라고 부를 단언을 명령 안에 포함하는 구문을 형식화하는 것입니다. 이 새로운 명령을 _장식된 명령_, 또는 `dcom`이라고 부릅니다.

`dcom`의 정의에서 단언을 정확히 어디에 둘지 고르는 일은 조금 미묘합니다. 가장 단순한 방법은 모든 `dcom`에 사전 조건과 사후 조건을 붙이는 것인데, 대략 이런 식입니다...

```coq (links := 14)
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
```

하지만 이렇게 하면 같은 단언이 잔뜩 반복되는, _매우_ 장황한 장식된 프로그램이 나옵니다. `skip;skip` 같은 단순한 프로그램조차 이렇게 장식될 것입니다.

```coq (links := 15)
{{P}} ({{P}} skip {{P}}) ; ({{P}} skip {{P}}) {{P}}
```

각 `skip` 주위에 사전 조건과 사후 조건이 붙고, 세미콜론에도 똑같은 사전 조건과 사후 조건이 붙습니다!

다시 말해, 모든 명령에 사전 조건과 사후 조건을 둘 다 붙이고 싶지는 않습니다. 그러면 두 명령의 순차에 중복된 장식이 생기기 때문입니다. 첫 번째 명령의 사후 조건은 두 번째 명령의 사전 조건과 같을 가능성이 높으니까요.

그 대신, 장식된 명령의 형식적 구문에서는 가능한 한 사전 조건을 생략하고 사후 조건만 포함합니다.

* 예를 들어 `skip` 명령은 사후 조건으로만 장식합니다.

  ```coq (links := 16)
  skip {{ Q }}
  ```

  사전 조건은 다른 누군가가 제공해 줄 것이라고 가정하는 것입니다.

  다른 구문 형태에도 같은 가정을 적용합니다. 즉, 각 장식된 명령은 자신의 사후 조건을 스스로 지니고 있지만, 사전 조건은 자신이 사용되는 문맥에서 받아 온다고 가정합니다.

- 순차 `d₁` `;` `d₂`에는 추가 장식이 필요 없습니다.

  왜 그럴까요?

  `d₂` 안에 사후 조건이 있을 것이고, 그것이 `d₁;d₂`의 사후 조건 역할도 하기 때문입니다.

  마찬가지로 `d₁` 안에도 사후 조건이 있을 것이고, 그것은 `d₂`의 _사전 조건_ 역할도 합니다.

* 대입 `X` `:=` `a`는 사후 조건으로만 장식합니다.

  ```coq (links := 17)
  X := a {{ Q }}
  ```

- 조건문 `if` `b` `then` `d₁` `else` `d₂`는 문 전체에 대한 사후 조건과 함께 각 분기에 대한 사전 조건으로 장식합니다.

  ```coq (links := 18)
  if b then {{ P₁ }} d₁ else {{ P₂ }} d₂ end {{ Q }}
  ```

* 루프 `while` `b` `do` `d` `end`는 최종 사후 조건과 함께 본문에 대한 사전 조건으로 장식합니다.

  ```coq (links := 19)
  while b do {{ P }} d end {{ Q }}
  ```

  `d` 안에 포함된 사후 조건이 루프 불변식 역할을 합니다.

- 함의 `->>`는 사전 조건에 대한 장식으로 추가할 수도 있고...

  ```coq (links := 20)
  ->> {{ P }} d
  ```

  ...사후 조건에 대한 장식으로 추가할 수도 있습니다.

  ```coq (links := 21)
  d ->> {{ Q }}
  ```

  앞의 것은 문맥이 다른 사전 조건을 제공해 주기를 기다리고, 뒤의 것은 `d`에 이미 포함된 사후 조건에 의존합니다.

이 모두를 합치면 장식된 명령의 형식적 구문이 나옵니다.

```coq (links := 22)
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
```

장식된 프로그램의 맨 위에 오는 최초의 사전 조건을 제공하기 위해 새로운 타입 `decorated`를 도입합니다.

```coq (links := 23)
Inductive decorated : Type :=
  | Decorated : Assertion → dcom → decorated.
```

`X`를 `0`까지 감소시키는 `decorated` 프로그램의 예입니다.

```coq (links := 24)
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
```

모든 주석을 지우면 `dcom`에서 `com`으로 쉽게 넘어갈 수 있습니다.

```coq (links := 25)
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
```

장식된 프로그램에서 사전 조건과 사후 조건을 추출하는 것도 간단합니다.

```coq (links := 26)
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
```

그러면 장식된 프로그램이 올바르다는 것이 무슨 뜻인지 다음과 같이 표현할 수 있습니다.

```coq (links := 27)
Definition outer_triple_valid (dec : decorated) :=
  {{$(precondition_from dec)}} erase_d dec {{$(postcondition_from dec)}}.
```

예를 들어 보면 다음과 같습니다.

```coq (links := 28)
Example dec_while_triple_correct :
     outer_triple_valid dec_while
   =
     {{ True }}
       while X ≠ 0 do X := X - 1 end
     {{ X = 0 }}.
Proof. reflexivity. Qed.
```

장식된 프로그램의 바깥쪽 호어 삼중쌍은 그저 하나의 `Prop`입니다. 따라서 이것이 _타당함_을 보이려면 이 명제의 증명을 만들어 내야 합니다.

이는 프로그램 곳곳에 뿌려진 장식들로부터 "증명 의무(proof obligation)"를 추출하는 방식으로 하겠습니다.

이런 의무를 흔히 _검증 조건_이라고 부릅니다. 장식들이 국소적으로 일관되며 따라서 바깥쪽 삼중쌍이 타당하다는 증명을 이룬다는 것을 확인하기 위해 검증해야 하는 사실들이기 때문입니다.

## 검증 조건 추출
%%%
tag := "Hoare2-lab105"
number := false
%%%

함수 `verification_conditions`는 장식된 명령 `d`와 사전 조건 `P`를 받아 하나의 _명제_를 돌려줍니다. 이 명제가 증명될 수 있다면 다음 삼중쌍이 타당함이 따라 나옵니다.

```coq (links := 29)
{{P}} erase d {{post d}}
```

이 함수는 `d`를 훑어 가면서 다음을 포함하는 커다란 논리곱을 생성합니다.

* 각 명령 형태에 대한 국소 일관성 검사, 그리고

* 장식된 명령 안에서 발견된 단언과 바깥쪽 사전 조건이 부과하는 단언 사이의 간극을 메우기 위한 `->>`의 사용. 이런 사용은 귀결 규칙의 적용에 해당합니다.

_국소 일관성(local consistency)_은 다음과 같이 정의됩니다...

* 장식된 명령

  ```coq (links := 30)
  skip {{Q}}
  ```

  는 `P` `->>` `Q`이면 사전 조건 `P`에 대해 국소적으로 일관됩니다.

- `d₁`과 `d₂`의 순차 합성은, `d₁`이 `P`에 대해 국소적으로 일관되고 `d₂`가 `d₁`의 사후 조건에 대해 국소적으로 일관되면 `P`에 대해 국소적으로 일관됩니다.

* 대입

  ```coq (links := 31)
  X := a {{Q}}
  ```

  는 다음이 성립하면 사전 조건 `P`에 대해 국소적으로 일관됩니다.

  ```coq (links := 32)
  P ->> Q [X ⊢> a]
  ```

- 조건문

  ```coq (links := 33)
  if b then {{P₁}} d₁ else {{P₂}} d₂ end {{Q}}
  ```

  는 다음 조건들이 성립하면 사전 조건 `P`에 대해 국소적으로 일관됩니다.

  (1) `P` `∧` `b` `->>` `P₁`

  (2) `P` `∧` `¬b` `->>` `P₂`

  (3) `d₁`이 `P₁`에 대해 국소적으로 일관됩니다

  (4) `d₂`가 `P₂`에 대해 국소적으로 일관됩니다

  (5) `post` `d₁` `->>` `Q`

  (6) `post` `d₂` `->>` `Q`

* 루프

  ```coq (links := 34)
  while b do {{Q}} d end {{R}}
  ```

  는 다음 조건들이 성립하면 사전 조건 `P`에 대해 국소적으로 일관됩니다.

  (1) `P` `->>` `post` `d`

  (2) `post` `d` `∧` `b` `->>` `Q`

  (3) `post` `d` `∧` `¬b` `->>` `R`

  (4) `d`가 `Q`에 대해 국소적으로 일관됩니다

- 맨 앞에 단언이 추가로 붙은 명령

  ```coq (links := 35)
  ->> {{Q}} d
  ```

  는 다음 조건들이 성립하면 사전 조건 `P`에 대해 국소적으로 일관됩니다.

  (1) `P` `->>` `Q`

  (2) `d`가 `Q`에 대해 국소적으로 일관됩니다

* 맨 끝에 단언이 추가로 붙은 명령

  ```coq (links := 36)
  d ->> {{Q}}
  ```

  는 다음 조건들이 성립하면 사전 조건 `P`에 대해 국소적으로 일관됩니다.

  (1) `d`가 `P`에 대해 국소적으로 일관됩니다

  (2) `post` `d` `->>` `Q`

이 모든 것을 염두에 두면, 장식된 명령을 받아서 그 모든 장식이 국소적으로 일관된다는 명제를 읽어 내는 _검증 조건 생성기_를 작성할 수 있습니다.

형식적으로 보면, 장식된 명령은 "자신의 사전 조건을 기다리는" 중이므로 주 VC 생성기는 `dcom` 하나와 주어진 사전 조건을 인자로 받습니다.

```coq (links := 37)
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
```

다음의 핵심 정리는 `verification_conditions`가 자기 일을 올바르게 해낸다는 것을 말해 줍니다. 놀랄 것도 없이, 호어 논리 규칙 각각이 증명의 어느 시점에선가 결정적인 역할을 합니다.

```coq (links := 38)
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
```

이제 모든 조각이 갖춰졌으니, 프로그램 전체를 검증한다는 것이 무슨 뜻인지 정의할 수 있습니다.

```coq (links := 39)
Definition verification_conditions_from
              (dec : decorated) : Prop :=
  match dec with
  | Decorated P d ⇒ verification_conditions P d
  end.
```

그리고 이로써 이 절의 주요 정리에 이르게 됩니다.

```coq (links := 40)
Corollary verification_conditions_correct : ∀ dec,
  verification_conditions_from dec →
  outer_triple_valid dec.
Proof.
  intros [P d]. apply verification_correct.
Qed.
```

## 더 많은 자동화
%%%
tag := "Hoare2-lab106"
number := false
%%%

`verification_conditions`가 생성하는 명제는 꽤 크고, 본질적으로 자명한 논리곱 항을 많이 담고 있습니다.

```coq (links := 41)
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
```

다행히 우리의 `verify_assertion` 택틱은 대개 그중 대부분(때로는 전부)을 처리해 줍니다.

```coq (links := 42)
Example vc_dec_while : verification_conditions_from dec_while.
Proof. verify_assertion. Qed.
```

검증의 전체 과정을 자동화하려면, `verification_correct`를 사용해 검증 조건을 추출하고, `verify_assertion`으로 할 수 있는 만큼 검증한 다음, 남은 부분을 손으로 마무리하면 됩니다.

```coq (links := 43)
Ltac verify :=
  intros;
  apply verification_correct;
  verify_assertion.
```

다음은 dec\_while이 올바르다는 최종적인 형식적 증명입니다.

```coq (links := 44)
Theorem dec_while_correct :
  outer_triple_valid dec_while.
Proof. verify. Qed.
```

마찬가지로, 다음은 앞에서 본 "덧셈과 뺄셈으로 맞바꾸기" 예제의 형식적인 장식된 프로그램입니다.

```coq (links := 45)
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
```

그리고 다음은 앞에서 본 "양의 차이" 프로그램의 형식적인 장식된 버전입니다.

```coq (links := 46)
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
```

### 연습문제: 별 2개, 표준, 특히 유용 (if\_minus\_plus\_correct)
%%%
tag := "Hoare2-lab107"
number := false
%%%

다음은 앞에서 본 `if_minus_plus` 프로그램의 형식적인 장식된 버전의 골격입니다. 모든 `FILL_IN_HERE`를 적절한 단언으로 바꾸고 증명을 채우세요(위의 예제들만큼 간단할 것입니다).

```coq (links := 47)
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
```

### 연습문제: 별 2개, 표준, 선택 (div\_mod\_outer\_triple\_valid)
%%%
tag := "Hoare2-lab108"
number := false
%%%

위의 나눗셈 프로그램에 적절한 단언을 채워 넣으세요.

```coq (links := 48)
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
```

# 루프 불변식 찾기
%%%
tag := "Hoare2-lab109"
file := "Finding-Loop-Invariants"
number := false
%%%

가장 바깥쪽의 사전 조건과 사후 조건을 정하고 나면, 호어 논리로 프로그램을 검증하는 과정에서 창의력이 필요한 부분은 알맞은 루프 불변식을 찾는 일뿐입니다. 이것이 어려운 이유는 귀납법을 쓰는 수학 증명이 어려운 이유와 같습니다.

* _루프 불변식_을 강화하면 루프 본문의 사후 조건을 확립하려 할 때 더 강한 가정을 사용할 수 있지만, 동시에 루프 본문의 사후 조건을 증명하기가 더 어려워집니다.

* 마찬가지로 _귀납 가설_을 강화하면 증명의 귀납 단계를 마무리하려 할 때 더 강한 가정을 사용할 수 있지만, 동시에 귀납적으로 증명하려는 진술 자체를 증명하기가 더 어려워집니다.

이 절에서는 일련의 예제와 연습문제를 통해 루프 불변식을 찾는 과제에 어떻게 접근하면 되는지 설명합니다.

## 예제: 느린 뺄셈
%%%
tag := "Hoare2-lab110"
number := false
%%%

다음 프로그램은 `X`와 `Y`를 반복해서 하나씩 줄여 나가는 방식으로 `Y`의 값에서 `X`의 값을 뺍니다. 이 프로그램이 다음에 보인 사전 조건과 사후 조건에 대해 올바른지 검증하려고 합니다.

```coq (links := 49)
{{ X = m ∧ Y = n }}
  while X ≠ 0 do
    Y := Y - 1;
    X := X - 1
  end
{{ Y = n - m }}
```

이 프로그램을 검증하려면 루프의 불변식 `Inv`를 찾아야 합니다. 첫 단계로, `Inv`를 미지수로 남겨 둔 채 평소처럼 프로그램의 끝에서 처음 쪽으로 거슬러 가면서 국소 일관성 규칙을 적용해 증명의 _골격_을 만들 수 있습니다. 아직은 아무 생각도 하지 않고 말이죠.

그러면 다음과 같은 골격이 나옵니다.

```coq (links := 50)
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
```

이 골격을 살펴보면, 타당한 `Inv`라면 어느 것이든 다음 세 조건을 지켜야 함을 알 수 있습니다.

* (a) 루프의 사전 조건이 함의할 수 있을 만큼 충분히 _약해야_ 합니다. 즉, (1)이 (2)를 함의해야 합니다.

* (b) 프로그램의 사후 조건을 함의할 수 있을 만큼 충분히 _강해야_ 합니다. 즉, (7)이 (8)을 함의해야 합니다.

* (c) 루프 조건도 참으로 평가된다고 가정할 때, 루프를 한 번 반복해도 _보존되어야_ 합니다. 즉, (3)이 (4)를 함의해야 합니다.

사실 이 조건들은 지금 살펴보는 특정 프로그램이나 명세와는 무관합니다. 모든 루프 불변식이 이 조건들을 만족해야 합니다.

이 세 조건을 동시에 만족하는 루프 불변식을 찾는 한 가지 방법은 반복적인 과정을 거치는 것입니다. "후보" 불변식(예를 들어 추측이나 경험적으로 고른 것)에서 출발해 위의 세 조건을 확인합니다. 확인에 실패하는 조건이 있으면, 실패에서 얻은 정보를 이용해 (바라건대 더 나은) 다른 후보 불변식을 만들어 보고, 이를 반복합니다.

예를 들어 앞의 0으로 줄이기 예제에서는, 아주 단순한 루프의 경우 `True`를 루프 불변식으로 고르는 것으로 충분했습니다. 어쩌면 여기서도 통할지 모릅니다. 확인해 보기 위해, 위의 골격에서 `Inv`를 `True`로 인스턴스화해서 어떻게 되는지 봅시다...

```coq (links := 51)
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
```

조건 (a)와 (c)는 자명하게 만족되지만 (b)는 틀렸습니다. `True` `∧` `X` `=` `0` (7)이 `Y` `=` `n` `-` `m` (8)을 함의하지 않습니다. 사실 두 단언은 서로 전혀 관련이 없으므로, 이 함의에 대한 반례를 아주 쉽게 찾을 수 있습니다(예를 들어 `Y` `=` `X` `=` `m` `=` `0`이고 `n` `=` `1`인 경우).

(b)가 성립하게 하려면, 루프 불변식이 사후 조건 (8)을 함의하도록 루프 불변식을 강화해야 합니다. 이를 위한 간단한 방법 하나는 사후 조건 자체를 루프 불변식으로 _삼는_ 것입니다. 그러니 골격으로 돌아가서 `Inv`를 `Y` `=` `n` `-` `m`으로 인스턴스화하고, 조건 (a)부터 (c)까지 다시 확인해 봅시다.

```coq (links := 52)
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
```

이번에는 조건 (b)가 자명하게 성립하지만, (a)와 (c)가 깨집니다. 조건 (a)는 (1) `X` `=` `m` `∧` `Y` `=` `n`이 (2) `Y` `=` `n` `-` `m`을 함의할 것을 요구합니다. `Y`를 `n`으로 치환하면 임의의 `m`과 `n`에 대해 `n` `=` `n` `-` `m`임을 보여야 하는데, 이는 사실이 아닙니다(예를 들어 `m` `=` `n` `=` `1`일 때). 조건 (c)는 `n` `-` `m` `-` `1` `=` `n` `-` `m`을 요구하는데, 이는 예를 들어 `n` `=` `1`이고 `m` `=` `0`일 때 성립하지 않습니다. 따라서 `Y` `=` `n` `-` `m`은 루프가 끝날 때는 성립하지만 처음부터 성립하지는 않으며, 매 반복마다 성립하지도 않습니다. 즉, 올바른 루프 불변식이 아닙니다.

이런 실패는 그리 놀랍지 않습니다. 변수 `Y`는 루프를 도는 동안 바뀌는 반면 `m`과 `n`은 상수이므로, 우리가 고른 단언이 루프 불변식이 될 가능성은 애초에 별로 없었던 것입니다!

더 잘하려면 (7)을 어떤 진술로 일반화해야 합니다. 그 진술은 `X`가 `0`일 때(루프가 종료할 때가 바로 이 경우입니다) (8)과 동치이고, `X`가 0이 아닐 때는 그 간극을 적절한 방식으로 "메워" 주어야 합니다. 루프가 어떻게 동작하는지 살펴보면, `X`가 `0`에 이를 때까지 `X`와 `Y`가 함께 감소한다는 것을 알 수 있습니다. 따라서 처음에 `X` `=` `2`이고 `Y` `=` `5`라면, 루프를 한 번 반복한 뒤에는 `X` `=` `1`이고 `Y` `=` `4`가 되고, 두 번 반복한 뒤에는 `X` `=` `0`이고 `Y` `=` `3`이 되며, 그러고 나서 루프가 멈춥니다. `Y`와 `X`의 차이가 반복을 거쳐도 일정하게 유지된다는 점에 주목하세요. 처음에 `Y` `=` `n`이고 `X` `=` `m`이므로, 그 차이는 언제나 `n` `-` `m`입니다. 그러니 위의 골격에서 `Inv`를 `Y` `-` `X` `=` `n` `-` `m`으로 인스턴스화해 봅시다.

```coq (links := 53)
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
```

성공입니다! 이제 조건 (a), (b), (c)가 모두 성립합니다. ((c)를 검증하려면 `X` `≠` `0`이라는 가정 아래에서 `Y` `-` `X` `=` `(Y` `-` `1)` `-` `(X` `-` `1)`임을 확인해야 하는데, 이는 모든 자연수 `X`와 `Y`에 대해 성립합니다.)

다음은 장식된 프로그램의 최종 버전입니다.

```coq (links := 54)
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
```

## 연습문제: 느린 대입
%%%
tag := "Hoare2-lab111"
number := false
%%%

### 연습문제: 별 2개, 표준 (slow\_assignment)
%%%
tag := "Hoare2-lab112"
number := false
%%%

현재 `X`에 저장된 수를 변수 `Y`에 대입하는 우회적인 방법이 있습니다. `Y`를 `0`에서 시작하고, `X`가 `0`이 될 때까지 감소시키면서 매 단계마다 `Y`를 증가시키는 것입니다. 다음은 이 아이디어를 구현한 프로그램입니다. 장식을 채워 넣고, 장식된 프로그램이 올바름을 증명하세요. (증명은 아주 간단할 것입니다.)

```coq (links := 55)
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
```

## 예제: 홀짝성
%%%
tag := "Hoare2-lab113"
number := false
%%%

다음은 처음에 `X`에 저장된 값의 홀짝성(parity)을 계산하는 재치 있는 방법으로, Daniel Cristofani가 고안한 것입니다.

```coq (links := 56)
{{ X = m }}
  while 2 ≤ X do
    X := X - 2
  end
{{ X = parity m }}
```

명세에 쓰인 `parity` 함수는 Rocq에서 다음과 같이 정의됩니다.

```coq (links := 57)
Fixpoint parity x :=
  match x with
  | 0 ⇒ 0
  | 1 ⇒ 1
  | S (S x') ⇒ parity x'
  end.
```

임의의 `m`에 대해 `m` `=` `parity` `m`이 성립하지는 않으므로 사후 조건은 루프의 시작 시점에 성립하지 않습니다. 따라서 이를 루프 불변식으로 쓰기를 기대할 수는 없습니다. 제대로 동작하는 루프 불변식을 찾기 위해 이 루프가 무슨 일을 하는지 잠시 생각해 봅시다. 매 반복마다 루프는 `X`를 `2`만큼 감소시키는데, 이렇게 해도 `X`의 홀짝성은 보존됩니다. 따라서 `X`의 홀짝성은 변하지 않습니다. 즉, 불변입니다. `X`의 초깃값은 `m`이므로, `X`의 홀짝성은 언제나 `m`의 홀짝성과 같습니다. `parity` `X` `=` `parity` `m`을 불변식으로 사용하면 다음과 같은 장식된 프로그램을 얻습니다.

```coq (links := 58)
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
```

이 루프 불변식을 쓰면 조건 (a), (b), (c)가 모두 만족됩니다. (b)를 검증할 때는 `X` `<` `2`이면 `parity` `X` `=` `X`라는 점을 이용합니다(`parity`의 정의를 보면 쉽게 알 수 있습니다). (c)를 검증할 때는 `2` `≤` `X`이면 `parity` `X` `=` `parity` `(X-2)`라는 점을 이용합니다.

### 연습문제: 별 3개, 표준, 선택 (parity)
%%%
tag := "Hoare2-lab114"
number := false
%%%

위의 비형식적인 장식된 프로그램을 형식적인 것으로 옮기고, 그것이 올바름을 증명하세요.

힌트: 사실 좋은 증명으로 이어지는 루프 불변식은 여러 가지가 있습니다. 그중 특히 간단한 증명으로 이어지는 것은 `parity` `X` `=` `parity` `m`입니다. 좀 더 형식적으로는, `#` 구문을 사용해 `parity` 함수의 적용을 단언의 구문으로 끌어올려 `{{` `#parity` `X` `=` `#parity` `m` `}}`로 쓸 수 있습니다.

```coq (links := 59)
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
```

제안한 루프 불변식을 사용한다면 다음 보조정리들이(그리고 `leb_complete`와 `leb_correct`도) 도움이 될 것입니다.

```coq (links := 60)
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
```

## 예제: 제곱근 구하기
%%%
tag := "Hoare2-lab115"
number := false
%%%

다음 프로그램은 단순한 반복으로 `X`의 정수 제곱근을 계산합니다.

```coq (links := 61)
{{ X=m }}
  Z := 0;
  while (Z+1)*(Z+1) ≤ X do
    Z := Z+1
  end
{{ Z×Z≤m ∧ m<(Z+1)*(Z+1) }}
```

앞에서 했던 것처럼 사후 조건을 루프 불변식 후보로 사용해 볼 수 있습니다. 그러면 다음과 같은 장식된 프로그램을 얻습니다.

```coq (links := 62)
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
```

이것은 그다지 잘 되지 않았습니다. 조건 (a)와 (c)가 모두 실패했습니다. 조건 (c)를 살펴보면, (4)의 두 번째 논리곱 항은 (5)의 첫 번째 논리곱 항과 거의 같은데, (4)에는 `X`가 나오고 (5)에는 `m`이 나온다는 점만 다릅니다. 그런데 이 프로그램에서 `X`에는 아무것도 대입되지 않으므로 언제나 `X=m`이어야 합니다. 우리는 이 정보를 (1)에서 루프 불변식으로 전달하지 않았지만, 그렇게 할 수 있습니다!

또한 (8)의 두 번째 논리곱 항은 필요하지 않습니다. 이번에도 `X=m`이라는 가정 아래에서, 루프 조건의 부정, 즉 (7)의 세 번째 논리곱 항으로부터 얻을 수 있기 때문입니다. 덕분에 조금 단순화할 수 있습니다.

그래서 이번에는 `X=m` `∧` `Z×Z` `≤` `m`을 루프 불변식으로 시도해 봅니다.

```coq (links := 63)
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
```

이제 조건 (a), (b), (c)가 모두 꽤 자명하게 만족되므로 이 불변식은 제대로 동작합니다.

어떤 변수가 루프 안에서 읽기 전용으로 쓰일 때(즉, 프로그램이나 명세가 그 변수를 참조하지만 루프가 그 값을 바꾸지 않을 때)에는, 그 변수가 변하지 않는다는 _사실_을 루프 불변식에 기록해 두어야 하는 경우가 아주 많습니다.

### 연습문제: 별 3개, 표준, 선택 (sqrt)
%%%
tag := "Hoare2-lab116"
number := false
%%%

위의 비형식적인 장식된 프로그램을 형식적인 것으로 옮기고, 그것이 올바름을 증명하세요.

힌트: 여기서 루프 불변식은 Z\*Z가 언제나 X 이하임을 보장해야 합니다.

```coq (links := 64)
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
```

## 예제: 제곱
%%%
tag := "Hoare2-lab117"
number := false
%%%

다음은 덧셈을 반복해서 `X`를 제곱하는 프로그램입니다.

```coq (links := 65)
{{ X = m }}
  Y := 0;
  Z := 0;
  while Y ≠ X  do
    Z := Z + X;
    Y := Y + 1
  end
{{ Z = m×m }}
```

먼저 주목할 점은 루프가 `X`를 읽기만 하고 그 값을 바꾸지 않는다는 것입니다. 앞의 예제에서 보았듯이, 이런 경우에는 루프 불변식에 `X` `=` `m`을 추가하는 것이 좋은 생각일 수 있습니다. 또 루프 불변식에 흔히 유용하다고 알고 있는 것이 사후 조건이므로 이것도 추가해 봅시다. 그러면 루프 불변식 후보로 `Z` `=` `m` `×` `m` `∧` `X` `=` `m`을 얻습니다.

```coq (links := 66)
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
```

조건 (a)와 (c)는 `Z` `=` `m×m` 부분 때문에 실패합니다. `Z`는 `0`에서 시작해 점점 `m×m`까지 올라가므로, 처음부터 `Z`가 `m×m`이기를 기대할 수는 없습니다. 루프에서 `Z`가 어떻게 변해 가는지 보면, 첫 번째 반복 후에는 `Z` `=` `m`, 두 번째 반복 후에는 `Z` `=` `2*m`, 그리고 마지막에는 `Z` `=` `m×m`입니다. 변수 `Y`가 루프를 몇 번 돌았는지 추적하므로, 이로부터 새로운 루프 불변식 후보 `Z` `=` `Y×m` `∧` `X` `=` `m`을 이끌어 낼 수 있습니다.

```coq (links := 67)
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
```

이 새 루프 불변식을 쓰면 증명이 통과합니다. 세 조건 모두 쉽게 확인할 수 있습니다.

사후 조건 `Z` `=` `m×m`과 루프 불변식의 논리곱 항 `Z` `=` `Y×m`을 비교해 볼 만합니다. 사후 조건에서 루프 불변식으로 넘어갈 때는 매개변수를 변수로, 또는 `m` `-` `Y`처럼 변수와 매개변수를 함께 포함하는 식으로 바꿔야 하는 경우가 많습니다.

☐

## 연습문제: 팩토리얼
%%%
tag := "Hoare2-lab118"
number := false
%%%

### 연습문제: 별 4개, 고급 (factorial\_correct)
%%%
tag := "Hoare2-lab119"
number := false
%%%

`n!`은 `n`의 팩토리얼(즉, `n!` `=` `1*2*...*n`)을 나타낸다는 것을 떠올려 봅시다. 형식적으로, 팩토리얼 함수는 Rocq 표준 라이브러리에 다음과 동치인 방식으로 재귀적으로 정의되어 있습니다.

```coq (links := 68)
Fixpoint fact (n : nat) : nat :=
  match n with
  | O ⇒ 1
  | S n' ⇒ n × (fact n')
  end.
```

```coq (links := 69)
Compute fact 5. (* ==> 120 *)
```

먼저, 처음에 변수 `X`에 저장된 수의 팩토리얼을 계산해 변수 `Y`에 넣는 Imp 프로그램 `factorial`을 작성하세요.

여러분이 정의한 `factorial`과 `slow_assignment_dec`을 참고하여, 팩토리얼 함수를 구현하는 형식적인 장식된 프로그램 `factorial_dec`을 작성하세요. 힌트: 단언 안에서 Imp 변수에 함수를 적용할 때 `#`을 쓰는 방법을 떠올려 보세요.

빈칸을 채우고 정확성 증명을 마무리하세요. 우리가 다루는 것은 자연수이므로 나눗셈과 뺄셈 모두 실수에서와 다르게 동작할 수 있다는 점을 명심하세요. 루프 불변식에서는 두 연산을 모두 배제하는 것이 좋습니다!

그런 다음 `factorial_dec`이 올바르다는 내용의 정리 `factorial_correct`를 진술하고 증명하세요. 모든 것이 잘 된다면 `verify`를 실행한 뒤 하위 목표가 두 개만 남을 것입니다. 각각은 여러분의 프로그램에 대해 무언가를 증명하는 것이 아니라 `fact`의 어떤 수학적 성질을 확립하는 것을 요구합니다.

힌트: 이 두 하위 목표를 증명하기가 지루해진다면, 수학 연산을 Rocq에서 더 다루기 쉽게 하려면 단언을 어떻게 다시 쓸 수 있을지 생각해 보세요. 예를 들어 `1` `+` `...` 꼴이 `...` `+` `1` 꼴보다 다루기 쉽다는 점을 떠올려 보세요.

```coq (links := 70)
Example factorial_dec (m:nat) : decorated
(* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

(* 여기를 채우세요 *)

Theorem factorial_correct: ∀ m,
  outer_triple_valid (factorial_dec m).
Proof. (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 최솟값
%%%
tag := "Hoare2-lab120"
number := false
%%%

### 연습문제: 별 3개, 고급 (minimum\_correct)
%%%
tag := "Hoare2-lab121"
number := false
%%%

다음 프로그램에 장식을 채워 넣고 그것이 올바름을 증명하세요. `factorial`에서와 마찬가지로, 자연수가 관련된 수학적 추론, 특히 뺄셈에 주의하세요.

또한 단언 안에서 Rocq 함수를 적용할 때는 올바르게 파싱되도록 `ap` 또는 `ap₂`가 필요하다는 것을 기억하세요. 예를 들어 단언 안에서 `min` `a` `b`는 `ap₂` `min` `a` `b`로 써야 합니다.

`andb_true_eq`가 유용할 수 있습니다(등식의 방향을 맞추기 위해 대칭성을 먼저 사용해야 할 수도 있습니다).

```coq (links := 71)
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
```

## 연습문제: 두 개의 루프
%%%
tag := "Hoare2-lab122"
number := false
%%%

### 연습문제: 별 3개, 표준 (two\_loops)
%%%
tag := "Hoare2-lab123"
number := false
%%%

다음은 세 수를 더하는 꽤 비효율적인 방법입니다.

```coq (links := 72)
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
```

다음 장식된 프로그램을 완성하여 이 프로그램이 해야 할 일을 제대로 한다는 것을 보이세요.

```coq (links := 73)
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
```

## 연습문제: 거듭제곱 급수
%%%
tag := "Hoare2-lab124"
number := false
%%%

### 연습문제: 별 4개, 표준, 선택 (dpow2)
%%%
tag := "Hoare2-lab125"
number := false
%%%

다음은 급수 `1` `+` `2` `+` `2^2` `+` `...` `+` `2^m` `=` `2^(m+1)` `-` `1`을 계산하는 프로그램입니다.

```coq (links := 74)
X := 0;
Y := 1;
Z := 1;
while X ≠ m do
  Z := 2 × Z;
  Y := Y + Z;
  X := X + 1
end
```

이를 장식된 프로그램으로 바꾸고 그것이 올바름을 증명하세요.

```coq (links := 75)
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
```

유용할 만한 보조정리 몇 개입니다...

```coq (links := 76)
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
```

주요 정확성 정리입니다.

```coq (links := 77)
Theorem dpow2_down_correct : ∀ n,
  outer_triple_valid (dpow2_dec n).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 고급, 선택 (fib\_eqn)
%%%
tag := "Hoare2-lab126"
number := false
%%%

피보나치 함수는 보통 다음과 같이 씁니다.

```coq (links := 78)
Fixpoint fib n :=
  match n with
  | 0 ⇒ 1
  | 1 ⇒ 1
  | _ ⇒ fib (pred n) + fib (pred (pred n))
  end.
```

이 정의는 Rocq의 종료 검사기를 통과하지 못하지만, 조금 더 투박한 다음 정의는 통과합니다.

```coq (links := 79)
Fixpoint fib n :=
  match n with
  | 0 ⇒ 1
  | S n' ⇒ match n' with
            | 0 ⇒ 1
            | S n'' ⇒ fib n' + fib n''
            end
  end.
```

`fib`가 다음 등식을 만족함을 증명하세요. 다음 연습문제에서 이것을 보조정리로 사용하게 됩니다.

```coq (links := 80)
Lemma fib_eqn : ∀ n,
  n > 0 →
  fib n + fib (pred n) = fib (1 + n).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 4개, 고급, 선택 (fib)
%%%
tag := "Hoare2-lab127"
number := false
%%%

다음 Imp 프로그램은 종료할 때 변수 `Y`에 `fib` `n`의 값을 남깁니다.

```coq (links := 81)
X := 1;
Y := 1;
Z := 1;
while X ≠ 1 + n do
  T := Z;
  Z := Z + Y;
  Y := T;
  X := 1 + X
end
```

다음 `dfib`의 정의를 채우고, 이것이 다음 명세를 만족함을 증명하세요.

```coq (links := 82)
{{ True }} dfib {{ Y = fib n }}
```

단언에서 `ap` 표기를 여러 번 사용해야 할 것입니다. 모든 것이 잘 된다면 증명은 아주 짧을 것입니다.

```coq (links := 83)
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
```

### 연습문제: 별 5개, 고급, 선택 (improve\_dcom)
%%%
tag := "Hoare2-lab128"
number := false
%%%

위에서 정의한 형식적인 장식된 프로그램은 앞에서 정의한 비형식적인 것과 최대한 비슷해 보이도록 만든 것입니다. 이 요구 사항을 버린다면, 최종 사후 조건과 루프 불변식만 명시적으로 제공하도록 하고 나머지 주석은 거의 모두 없앨 수 있습니다. 이렇게 해 보세요. 즉, 주석을 가능한 한 적게 쓰는 새로운 버전의 dcom을 정의하고, `verification_correct` 정리에 이르는 나머지 형식적 전개를 그에 맞게 고치세요.

```coq
(* 여기를 채우세요 *)
☐
```

# 최약 사전 조건 (선택 사항)
%%%
tag := "Hoare2-lab129"
file := "Weakest-Preconditions-Optional"
number := false
%%%

어떤 사전 조건은 다른 것보다 더 흥미롭습니다. 예를 들어 호어 삼중쌍

```coq (links := 84)
{{ False }}  X := Y + 1  {{ X ≤ 5 }}
```

는 그다지 흥미롭지 _않습니다_. 완벽하게 타당하기는 하지만 쓸모 있는 정보를 아무것도 알려 주지 않습니다. 이 사전 조건을 만족하는 상태가 하나도 없으므로, 명령 `X` `:=` `Y` `+` `1`을 사용해 사후 조건 `X` `≤` `5`를 달성할 수 있는 상황을 전혀 기술하지 않기 때문입니다.

이와 달리

```coq (links := 85)
{{ Y ≤ 4 ∧ Z = 0 }}  X := Y + 1 {{ X ≤ 5 }}
```

는 쓸모 있는 사전 조건을 가지고 있습니다. 어떻게든 `Y` `≤` `4` `∧` `Z` `=` `0`임을 아는 상황을 만들 수 있다면, 이 명령을 실행했을 때 사후 조건을 만족하는 상태가 만들어진다는 것을 알려 주기 때문입니다. 하지만 이 사전 조건은 최대한 쓸모 있는 것은 아닙니다. 사전 조건의 `Z` `=` `0` 부분은 사실 사후 조건 `X` `≤` `5`와 아무 관련이 없기 때문입니다.

이 명령에 대해 _가장_ 쓸모 있는 사전 조건은 다음과 같습니다.

```coq (links := 86)
{{ Y ≤ 4 }}  X := Y + 1  {{ X ≤ 5 }}
```

단언 `Y` `≤` `4`를 사후 조건 `X` `≤` `5`에 대한 `X` `:=` `Y` `+` `1`의 _최약 사전 조건(weakest precondition)_이라고 부릅니다.

단언 `Y` `≤` `4`는 사후 조건 `X` `≤` `5`에 대한 명령 `X` `:=` `Y` `+` `1`의 _최약 사전 조건_입니다. 여기서 _가장 약하다_는 것은 "가장 만족시키기 쉽다"는 뜻으로 생각하면 됩니다. 최약 사전 조건은 가능한 한 많은 상태가 만족할 수 있는 사전 조건입니다.

다음이 성립하면 `P`는 사후 조건 `Q`에 대한 명령 `c`의 최약 사전 조건입니다.

* `P`가 사전 조건이다. 즉, `{{P}}` `c` `{{Q}}`이다. 그리고

* `P`가 다른 모든 사전 조건보다 약하거나 같다. 즉, `{{P'}}` `c` `{{Q}}`이면 `P'` `->>` `P`이다.

최약 사전 조건이 유일할 필요는 없다는 점에 유의하세요. 예를 들어 위에서 `Y` `≤` `4`는 최약 사전 조건이었지만, 이와 논리적으로 동치인 단언 `Y` `<` `5`, `Y` `≤` `2` `×` `2` 등도 최약 사전 조건입니다. 사후 조건 `Q`에 대한 명령 `c`의 최약 사전 조건 `P`와 `P'`가 있다면, 둘은 언제나 논리적으로 동치임을, 즉 `P` `<<->>` `P'`임을 쉽게 보일 수 있습니다.

```coq (links := 87)
Definition is_wp P c Q :=
  {{P}} c {{Q}} ∧
  ∀ P', {{P'}} c {{Q}} → (P' ->> P).
```

## 연습문제: 별 1개, 표준, 선택 (wp)
%%%
tag := "Hoare2-lab130"
number := false
%%%

다음 명령들의, 주어진 사후 조건에 대한 최약 사전 조건은 무엇일까요?

```coq (links := 88)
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
```

```coq
(* 여기를 채우세요 *)
☐
```

## 연습문제: 별 3개, 고급, 선택 (is\_wp)
%%%
tag := "Hoare2-lab131"
number := false
%%%

`valid_hoare_triple`의 정의를 사용해, `Y` `≤` `4`가 실제로 사후 조건 `X` `≤` `5`에 대한 `X` `:=` `Y` `+` `1`의 최약 사전 조건임을 형식적으로 증명하세요.

참고: Rocq가 이 세 입력을 호어 삼중쌍으로 파싱하지 않도록, `is_wp`에 넘기는 입력에는 괄호를 씌워야 합니다.

```coq (links := 89)
Theorem is_wp_example :
  is_wp ({{ Y ≤ 4 }}) (<{X := Y + 1}>) ({{ X ≤ 5 }}).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 고급, 선택 (hoare\_asgn\_weakest)
%%%
tag := "Hoare2-lab132"
number := false
%%%

`hoare_asgn` 규칙의 사전 조건이 실제로 최약 사전 조건임을 보이세요.

```coq (links := 90)
Theorem hoare_asgn_weakest : ∀ Q X a,
  is_wp ({{ Q [X ⊢> a] }}) <{ X := a }> Q.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 고급, 선택 (hoare\_havoc\_weakest)
%%%
tag := "Hoare2-lab133"
number := false
%%%

{ref "Hoare"}[Hoare] 장의 `himp_hoare` 연습문제에서 여러분이 작성한 `havoc_pre` 함수가 최약 사전 조건을 돌려준다는 것을 보이세요.

```coq (links := 91)
Module Himp2.
Import Himp.

Lemma hoare_havoc_weakest : ∀ (P Q : Assertion) (X : string),
  {{ P }} havoc X {{ Q }} →
  P ->> havoc_pre X Q.
Proof.
(* 여기를 채우세요 *) Admitted.
End Himp2.
☐
```

```coq
(* 2026-08-24 09:57 *)
```

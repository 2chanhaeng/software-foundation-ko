import VersoManual
import SFVerso
import PLF.HoareAsLogic.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "HoareAsLogic: 논리로서의 호어 논리" =>
%%%
tag := "HoareAsLogic"
file := "HoareAsLogic"
number := false
%%%

{ref "Hoare"}[Hoare] 장에서 호어 논리를 제시한 방식은 "모델 이론적"이라고 할 수 있습니다. 각 생성자에 대한 증명 규칙은 프로그램의 평가 동작에 관한 _정리_로 제시되었고, 프로그램 정확성의 증명(호어 삼중쌍의 타당성)은 이 정리들을 Rocq 안에서 직접 조합해 구성했습니다.

호어 논리를 제시하는 또 다른 방법은 완전히 별개의 증명 체계 — 명령, 호어 삼중쌍 등에 관해 이야기하는 공리와 추론 규칙의 집합 — 를 정의한 다음, 호어 삼중쌍의 증명이란 _그_ 논리에서의 타당한 유도라고 말하는 것입니다. 이는 이 새 논리에서의 _타당한 유도_를 귀납적으로 정의해서 할 수 있습니다.

이 장은 선택 사항입니다. 읽기 전에 _Logical Foundations_(_Software Foundations_ 1권)의 [ProofObjects](../lf/ProofObjects/) 장을 먼저 읽어 두는 것이 좋습니다.

```coq (links := 1)
Set Warnings "-deprecated-hint-without-locality,-deprecated-hint-without-locality,-parsing".
From PLF Require Import Maps.
From PLF Require Import Hoare.

Hint Constructors ceval : core.
```

# 호어 논리와 모델 이론
%%%
tag := "HoareAsLogic-lab134"
file := "Hoare-Logic-and-Model-Theory"
number := false
%%%

{ref "Hoare"}[Hoare] 장에서 우리는 사전 조건, 명령, 사후 조건으로 이루어진 호어 삼중쌍을 소개했습니다. 예를 들어(그리고 당분간은 앞에서 도입한 표기법을 일부러 피해서),

```coq (links := 2)
Pre:  X = 0
Com:  X := X + 1
Post: X = 1
```

은 호어 삼중쌍이고,

```coq (links := 3)
Pre:  X = 0
Com:  skip
Post: X = 1
```

도 호어 삼중쌍입니다. 하지만 이 두 삼중쌍 사이에는 중요한 차이가 있습니다. 앞의 것은 Imp 프로그램이 실행되는 방식에 관한 참인 사실을 표현하지만, 뒤의 것은 그렇지 않습니다.

이 차이를 포착하기 위해, 우리는 삼중쌍이 언제 그런 참인 사실을 표현하는지 기술하는 정의 `valid_hoare_triple`를 도입했습니다. 그 정의를 다시 적어 보되, 이번에는 `valid`이라는 이름으로 부르겠습니다.

```coq (links := 4)
Definition valid (P : Assertion) (c : com) (Q : Assertion) : Prop :=
  ∀ st st',
     st =[ c ]=> st'  →
     P st  →
     Q st'.
```

이 _타당성_ 개념은 Imp 프로그램이 실행되는 방식에 대한 바탕 모델에 기반합니다. 그 모델 자체는 상태에 기반합니다. 따라서

```coq (links := 5)
Pre:  X = 0
Com:  X := X + 1
Post: X = 1
```

은 _타당합니다_. `X`가 `0`인 어떤 상태에서 시작해 `X` `:=` `X` `+` `1`을 실행하든 `X`가 `1`인 상태에 도달함이 보장되기 때문입니다. 그러나

```coq (links := 6)
Pre:  X = 0
Com:  skip
Post: X = 1
```

은 _타당하지 않습니다_. `X`가 `0`인 어떤 상태에서 시작하든 상태가 바뀌지 않음이 보장되므로, `X`는 `1`이 될 수 없기 때문입니다.

지금까지 우리는 `{{P}}` `c` `{{Q}}`로 적는 호어 삼중쌍의 구문과, `valid`로 표현되는 그 삼중쌍의 타당성을 일종의 말장난처럼 섞어 써 왔습니다. 본질적으로, 그 구문의 의미론적 뜻은 `valid`이 반환하는 명제라고 말해 온 셈입니다. 구문적인 대상에 이런 방식으로 의미론적 뜻을 부여하는 것은 _모델 이론_이라고 불리는 수리 논리학 분야의 일부입니다.

모델 이론을 통해 호어 논리에 접근한 탓에, 우리는 증명 규칙도 같은 상태 기반 모델로 진술했고 프로그램 정확성도 그 모델 안에서 증명했습니다. 하지만 다른 접근 방식이 있으며, 호어 논리에서는 이쪽이 더 흔하다고 볼 수도 있습니다. 이제 그 방식으로 넘어가 봅시다.

# 호어 논리와 증명 이론
%%%
tag := "HoareAsLogic-lab135"
file := "Hoare-Logic-and-Proof-Theory"
number := false
%%%

추론의 기반으로 상태와 평가를 쓰는 대신, {ref "Hoare"}[Hoare] 장의 증명 규칙을 기반으로 삼아 봅시다. 이 증명 규칙들은 그 자체로 하나의 논리를 이루는 공리와 추론 규칙의 집합을 줍니다. 여기에 다시 적어 보겠습니다.

```coq (links := 7)
       ----------------  (hoare_skip)
       {{P}} skip {{P}}

       ----------------------------- (hoare_asgn)
       {{Q [X ⊢> a]}} X := a {{Q}}

         {{P}} c₁ {{Q}}
         {{Q}} c₂ {{R}}
        ------------------  (hoare_seq)
        {{P}} c₁; c₂ {{R}}

        {{P ∧   b}} c₁ {{Q}}
        {{P ∧ ¬ b}} c₂ {{Q}}
------------------------------------  (hoare_if)
{{P}} if b then c₁ else c₂ end {{Q}}

      {{P ∧ b}} c {{P}}
----------------------------- (hoare_while)
{{P} while b do c end {{P ∧ ¬b}}

          {{P'}} c {{Q'}}
             P ->> P'
             Q' ->> Q
   -----------------------------   (hoare_consequence)
          {{P}} c {{Q}}
```

이 규칙들에 나오는 호어 삼중쌍은 규칙이 부여하는 것 외에는 아무 의미도 없는 것으로 읽으세요. 상태와 평가는 잊어버립시다. 삼중쌍은 그저 구문일 뿐이고, 규칙은 그 구문을 올바르게 다루는 방법을 알려 줄 뿐입니다.

이 새로운 관점에서 보면 삼중쌍 `{{X` `=` `0}}` `X` `:=` `X` `+` `1` `{{X` `=` `1}}`은 _유도 가능합니다_. 규칙을 이용해 다음과 같은 증명 트리를 유도할 수 있기 때문입니다.

```coq (links := 8)
                 ---------------------------  (hoare_asgn)
X=0 ->> X+1=1    {{X+1=1}} X := X+1 {{X=1}}
-------------------------------------------------------  (hoare_consequence)
                  {{X=0}} X := X+1 {{X=1}}
```

각 단계에서 우리는 규칙 중 하나를 사용했거나, 호어 삼중쌍이 관여하지 않는 단언에 대한 추론에 기댔습니다. (위에서 `hoare_consequence`의 자명한 부분, 즉 X=1 ->> X=1을 생략했는데, 이는 순전히 가로 공간의 제약 때문입니다. 한 줄에 그렇게 많은 글자를 넣으면서도 페이지를 읽기 좋게 유지하기는 어렵습니다. 원한다면 대신 `hoare_consequence_pre`를 사용한 것으로 생각해도 됩니다.)

반면에 `{{X` `=` `0}}` `skip` `{{X` `=` `1}}`은 유도 가능하지 _않습니다_. 이 삼중쌍을 뿌리로 하는 증명 트리를 규칙을 적용해 구성할 방법이 없기 때문입니다.

이 접근 방식은 삼중쌍에 모델을 통해서가 아니라, 삼중쌍을 증명 트리를 구성하는 데 어떻게 쓸 수 있는지를 통해 의미를 부여합니다. 이는 구문적인 대상에 의미론적 뜻을 부여하는 또 다른 방법이며, _증명 이론_이라고 불리는 수리 논리학 분야의 일부입니다.

이 장의 나머지 부분에서 우리의 목표는 증명 이론을 이용해 호어 논리를 형식화한 다음, 모델 이론적 형식화와 증명 이론적 형식화가 서로 일치함을 증명하는 것입니다.

# 유도 가능성
%%%
tag := "HoareAsLogic-lab136"
file := "Derivability"
number := false
%%%

호어 삼중쌍의 유도 가능성을 형식화하기 위해, 호어 규칙을 사용한 올바른 증명 트리를 기술하는 귀납 타입 `derivable`을 도입합니다.

```coq (links := 9)
Inductive derivable : Assertion → com → Assertion → Type :=
  | H_Skip : ∀ P,
      derivable P <{skip}> P
  | H_Asgn : ∀ Q V a,
      derivable ({{Q [V ⊢> a]}}) <{V := a}> Q
  | H_Seq : ∀ P c Q d R,
      derivable Q d R → derivable P c Q → derivable P <{c;d}> R
  | H_If : ∀ P Q b c₁ c₂,
    derivable (fun st ⇒ P st ∧ bassertion b st) c₁ Q →
    derivable (fun st ⇒ P st ∧ ~(bassertion b st)) c₂ Q →
    derivable P <{if b then c₁ else c₂ end}> Q
  | H_While : ∀ P b c,
    derivable (fun st ⇒ P st ∧ bassertion b st) c P →
    derivable P <{while b do c end}> (fun st ⇒ P st ∧ ¬ (bassertion b st))
  | H_Consequence : ∀ (P Q P' Q' : Assertion) c,
    derivable P' c Q' →
    (∀ st, P st → P' st) →
    (∀ st, Q' st → Q st) →
    derivable P c Q.
```

`hoare_consequence_pre`나 `hoare_consequence_post`에 해당하는 공리는 넣을 필요가 없습니다. 이들은 `H_Consequence`로부터 쉽게 증명할 수 있기 때문입니다.

```coq (links := 10)
Lemma H_Consequence_pre : ∀ (P Q P': Assertion) c,
    derivable P' c Q →
    (∀ st, P st → P' st) →
    derivable P c Q.
Proof. eauto using H_Consequence. Qed.

Lemma H_Consequence_post  : ∀ (P Q Q' : Assertion) c,
    derivable P c Q' →
    (∀ st, Q' st → Q st) →
    derivable P c Q.
Proof. eauto using H_Consequence. Qed.
```

예로, 다음 삼중쌍에 대한 증명 트리를 구성해 봅시다.

```coq (links := 11)
  {{(X=3) [X ⊢> X + 2] [X ⊢> X + 1]}}
X := X + 1;
X := X + 2
  {{X=3}}
```

```coq (links := 12)
Example sample_proof :
  derivable
    ({{ $(fun st:state ⇒ st X = 3)  [X ⊢> X + 2] [X ⊢> X + 1] }})
    <{ X := X + 1; X := X + 2}>
    (fun st:state ⇒ st X = 3).
Proof.
  eapply H_Seq.
  - apply H_Asgn.
  - apply H_Asgn.
Qed.
```

증명 스크립트의 구조가 증명 트리의 구조를 그대로 반영하고 있음을 볼 수 있습니다. 뿌리에서는 순차 규칙을 사용하고, 리프에서는 대입 규칙을 사용합니다.

## 연습문제: 별 3개, 표준 (provable\_true\_post)
%%%
tag := "HoareAsLogic-lab137"
number := false
%%%

사후 조건이 `True`인 호어 삼중쌍은 모두 유도 가능함을 보이세요. `c`에 대한 귀납법으로 진행하세요.

```coq (links := 13)
Theorem provable_true_post : ∀ c P,
    derivable P c True.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 표준 (provable\_false\_pre)
%%%
tag := "HoareAsLogic-lab138"
number := false
%%%

사전 조건이 `False`인 호어 삼중쌍은 모두 유도 가능함을 보이세요. 이번에도 `c`에 대한 귀납법으로 진행하세요.

```coq (links := 14)
Theorem provable_false_pre : ∀ c Q,
    derivable False c Q.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

# 건전성과 완전성
%%%
tag := "HoareAsLogic-lab139"
file := "Soundness-and-Completeness"
number := false
%%%

이제 호어 논리를 정식화하는 두 가지 접근 방식이 생겼습니다.

* 모델 이론적 접근 방식은 `valid`을 사용해, 상태에 기반한 모델에서 호어 삼중쌍이 언제 성립하는지를 특징짓습니다.

* 증명 이론적 접근 방식은 `derivable`을 사용해, 호어 삼중쌍이 언제 증명 트리의 끝으로서 유도 가능한지를 특징짓습니다.

이 두 접근 방식은 서로 일치할까요? 즉, 타당한 호어 삼중쌍은 정확히 유도 가능한 호어 삼중쌍과 같을까요? 이는 수리 논리학에서 표준적으로 탐구하는 질문입니다. 이 질문에 답하려면 두 부분을 살펴봐야 합니다.

* 유도 가능한 것이 모두 타당하면 그 논리는 _건전합니다_.

* 타당한 것이 모두 유도 가능하면 그 논리는 _완전합니다_.

호어 논리가 건전하고 완전함을 증명할 수 있습니다.

## 연습문제: 별 3개, 표준 (hoare\_sound)
%%%
tag := "HoareAsLogic-lab140"
number := false
%%%

호어 삼중쌍이 유도 가능하면 타당함을 증명하세요. 이를 위한 작업은 거의 다 {ref "Hoare"}[Hoare] 장에서 `hoare_skip`, `hoare_asgn` 등의 정리로 이미 해 두었으니, 그 증명들을 활용하세요. 삼중쌍의 유도에 대한 귀납법으로 진행하세요.

```coq (links := 15)
Theorem hoare_sound : ∀ P c Q,
  derivable P c Q → valid P c Q.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

완전성의 증명은 더 까다롭습니다. 이 증명을 해내려면 _최약 사전 조건_({ref "Hoare2"}[Hoare2] 장에서도 다룹니다)이라는 기술적 장치를 이용해 중간 단언 몇 개를 고안해야 합니다. 명령 `c`와 원하는 사후 조건 단언 `Q`가 주어졌을 때, 최약 사전 조건 `wp` `c` `Q`는 `{{P}}` `c` `{{Q}}`가 성립하고, 더 나아가 다른 어떤 단언 `P'`에 대해서도 `{{P'}}` `c` `{{Q}}`가 성립하면 `P'` `->>` `P`가 되는 단언 `P`입니다.

이 개념을 달리 표현하면, `wp` `c` `Q`는 다음 단언이라고 할 수 있습니다.

```coq (links := 16)
Definition wp (c:com) (Q:Assertion) : Assertion :=
  fun s ⇒ ∀ s', s =[ c ]=> s' → Q s'.

Hint Unfold wp : core.
```

다음 두 정리는 `wp`에 대한 이 두 가지 사고방식이 같다는 것을 보여 줍니다.

```coq (links := 17)
Theorem wp_is_precondition : ∀ c Q,
  {{$(wp c Q)}} c {{Q}}.
Proof. auto. Qed.

Theorem wp_is_weakest : ∀ c Q P',
    {{P'}} c {{Q}} →
    P' ->> (wp c Q).
Proof. eauto. Qed.
```

최약 사전 조건이 유용한 까닭은, 그렇지 않으면 머리를 잘 써야 찾을 수 있는 단언을 찾아낼 수 있게 해 주기 때문입니다. 다음 두 보조정리에서 그 모습을 볼 수 있습니다.

## 연습문제: 별 1개, 표준 (wp\_seq)
%%%
tag := "HoareAsLogic-lab141"
number := false
%%%

순차 `c₁;` `c₂`가 있는데 `c₁`과 `c₂` 사이에서 성립해야 할 중간 단언이 없다면 어떻게 할까요? 문제없습니다. `wp` `c₂` `Q`가 그런 단언으로 충분함을 증명하세요.

```coq (links := 18)
Lemma wp_seq : ∀ P Q c₁ c₂,
    derivable P c₁ (wp c₂ Q) → derivable (wp c₂ Q) c₂ Q → derivable P <{c₁; c₂}> Q.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준 (wp\_invariant)
%%%
tag := "HoareAsLogic-lab142"
number := false
%%%

while 루프가 있는데 그 루프의 불변식이 없다면 어떻게 할까요? 문제없습니다. 임의의 `Q`에 대해 단언 `wp` `(while` `b` `do` `c` `end)` `Q`가 `while` `b` `do` `c` `end`의 루프 불변식임을 증명하세요.

```coq (links := 19)
Lemma wp_invariant : ∀ b c Q,
    valid ({{$(wp <{while b do c end}> Q) ∧ b}}) c (wp <{while b do c end}> Q).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 4개, 표준 (hoare\_complete)
%%%
tag := "HoareAsLogic-lab143"
number := false
%%%

이제 호어 논리의 완전성을 증명할 준비가 되었습니다. 아래 정리의 증명을 완성하세요.

힌트: `while` 경우에는 `wp_invariant`이 제시하는 불변식을 사용하세요.

감사의 글: 이 증명에 대한 우리의 접근 방식은 다음에서 영감을 받았습니다.

[https://www.ps.uni-saarland.de/courses/sem-ws11/script/Hoare.html](https://www.ps.uni-saarland.de/courses/sem-ws11/script/Hoare.html)

```coq (links := 20)
Theorem hoare_complete: ∀ P c Q,
  valid P c Q → derivable P c Q.
Proof.
  unfold valid. intros P c. generalize dependent P.
  induction c; intros P Q HT.
  (* 여기를 채우세요 *) Admitted.
☐
```

# 후기: 결정 가능성
%%%
tag := "HoareAsLogic-lab144"
file := "Postscript-Decidability"
number := false
%%%

호어 논리가 _결정 가능하기를_, 즉 주어진 호어 삼중쌍이 타당한지 또는 유도 가능한지를 판별할 수 있는 (종료하는) 알고리즘(_결정 절차_)이 있기를 기대할 수도 있습니다. 안타깝게도 그런 결정 절차는 존재할 수 없습니다.

삼중쌍 `{{True}}` `c` `{{False}}`를 생각해 봅시다. 이 삼중쌍은 `c`가 종료하지 않을 때 그리고 그때에만 타당합니다. 따라서 임의의 삼중쌍의 타당성을 판별할 수 있는 알고리즘이 있다면 정지 문제(Halting Problem)를 풀 수 있을 것입니다.

마찬가지로, 삼중쌍 `{{True}}` `skip` `{{P}}`는 `∀` `s,` `P` `s`가 타당할 때 그리고 그때에만 타당합니다. 여기서 `P`는 Rocq 논리의 임의의 단언입니다. 하지만 이 논리는 결정 가능하기에는 너무나 강력합니다.

```coq
(* 2026-08-24 09:57 *)
```

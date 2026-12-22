import VersoManual
import SFVerso
import LF.CurryHoward.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "CurryHoward: 커리-하워드 대응의 형식적 전개" =>
%%%
tag := "CurryHoward"
file := "CurryHoward"
number := false
%%%

{ref "ProofObjects"}[ProofObjects] 장에서 우리는 Rocq 택틱이 _증명 객체_를 구성한다는 것을 배웠습니다. 증명 객체란 Rocq의 프로그래밍 언어인 Gallina로 증거를 다루는 프로그램입니다. 택틱의 각 단계는 프로그램의 한 조각을 만드는 일에 해당하고, 완성된 증명은 증명하려는 진술을 타입으로 가지는, 완전히 구성된 항입니다. 이런 의미에서 정리를 증명하는 일은 단순히 논리적 추론의 문제가 아니라 프로그램을 작성하는 행위이기도 합니다.

이 관점은 더 깊은 연결을 암시합니다. 어떤 명제의 증명은 그 가정에 대한 증거를 결론에 대한 증거로 바꾸는 프로그램으로 이해할 수 있습니다. 마찬가지로 함수는 입력을 출력으로 바꿉니다. 이렇게 보면 프로그램은 증명으로, 프로그램의 타입은 명제로 볼 수 있습니다. 프로그램과 증명 사이, 그리고 타입과 명제 사이의 이 관계가 바로 커리-하워드 대응의 핵심입니다.

이 장에서는 이 대응을 엄밀하게 만듭니다. Rocq에 내장된 논리와 타입 시스템에 기대는 대신, Rocq 안에서 논리를 위한 우리만의 _증명 체계_와 프로그램을 위한 우리만의 _타입 시스템_을 정의합니다. 그런 다음 프로그램의 타입이 올바르면 언제나 그 타입을 대응하는 증명 체계에서 증명 가능한 명제로 옮길 수 있음을 증명합니다. 다시 말해 타이핑 유도를 논리적 증명으로 체계적으로 바꿀 수 있다는 것입니다. 거꾸로, 어떤 명제가 증명 가능하면 그 명제에 대응하는 타입을 가진, 타입이 올바른 프로그램이 존재한다는 것도 보일 것입니다. 따라서 프로그램과 증명은 양방향으로 대응합니다. Rocq에서와 마찬가지로 프로그램 자체가 증명 객체 역할을 하지만, 이제는 그 연결이 명시적이고 형식적으로 드러납니다.

이 대응이 왜 그렇게 흥미로울까요? 이 대응은 논리와 프로그래밍이 단지 비슷한 것이 아니라, 근본적으로 같은 종류의 구조를 서로 다른 두 관점에서 바라본 것임을 보여 줍니다. 논리 연결사는 프로그래밍 구성 요소에 대응하고, 증명은 실행 가능한 프로그램에 대응합니다. 그 결과 올바른 프로그램을 작성하는 일은 정리를 증명하는 일의 한 형태가 되고, 정리를 증명하는 일은 프로그램을 구성하는 방법이 됩니다. 이 통합은 Rocq 같은 시스템이 왜 지금처럼 동작하는지 설명하는 데 도움이 되며, 프로그래밍 언어와 형식 검증 분야의 현대적인 아이디어들의 토대가 됩니다.

역사적 배경: Haskell B. Curry는 1930년대에 조합 논리(combinatory logic)를 연구하다가 이 대응을 발견했습니다. 이후 William A. Howard가 1969년에 이를 또 다른 논리 체계인 시퀀트 계산법(sequent calculus)에 맞게 다듬었고, 계산이 증명 단순화에 대응한다는 것을 보여 유비를 확장했습니다. 이 연결을 바탕으로 Per Martin-Löf는 1970년대에 구성적 타입 이론(constructive type theory)을 발전시켰습니다(Rocq 자체도 이 이론에 기반합니다). 이 장의 서술은 {anchorRef "Bib-S_f8_rensen-and_Urzyczyn_2006"}[\[Sørensen and Urzyczyn 2006\]]을 따릅니다.

```coq (links := 1)
From Stdlib Require Import List String.
Import ListNotations.
```

먼저 함의에 초점을 맞춘 설정에서 대응을 전개합니다. 나중에 논리곱과 논리합을 추가할 것입니다.

```coq (links := 2)
Module Implicational.
```

# 논리
%%%
tag := "CurryHoward-lab372"
file := "Logic"
number := false
%%%

지금까지 우리는 Rocq_를 가지고_ 논리를 다루었습니다. 즉 논리곱이나 논리합 같은 논리 연결사에 대한 Rocq의 정의와, 증명을 어떻게 구성할 수 있는지에 대한 Rocq의 규칙을 사용했습니다. 하지만 대응을 엄밀하게 만들려면 논리를 Rocq _안에 내장해서_ 다뤄야 합니다. 즉 논리 명제의 구문을 귀납 타입으로 정의하고, 증명 규칙을 귀납적으로 정의된 명제로 정의해야 합니다.

여기서 형식화하는 논리는 _명제 구성적 논리_(propositional constructive logic)라고 불립니다. 양화사를 포함하지 않으므로 명제 논리이고, {ref "Logic"}[Logic] 장에서 살펴본 것과 같은 이유로 구성적입니다. 즉 배중률(또는 그와 동치인 공리)을 포함하지 않습니다.

## 명제
%%%
tag := "CurryHoward-lab373"
number := false
%%%

명제를 모델링하는 것부터 시작합니다.

* _원자_(atom)는 원자 명제로, Rocq에서 익숙하게 보던 `P` `:` `Prop`의 `P`와 매우 비슷합니다. 원자 명제에는 Rocq의 `string`으로 이름을 붙입니다.

* 함의는 늘 보던 `P` `→` `Q`입니다.

* 모순인 명제는 `false`라는 이름을 붙입니다.

```coq (links := 3)
Inductive proposition :=
  | atom (id : string)
  | implies (p q : proposition)
  | false.
```

이를 출발점으로 삼아, 부정과 참을 다른 명제를 써서 정의할 수 있습니다.

```coq (links := 4)
Definition not (p : proposition) : proposition :=
  implies p false.

Definition true : proposition :=
  implies false false.
```

다음은 명제의 몇 가지 예입니다.

```coq (links := 5)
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
```

## 증명
%%%
tag := "CurryHoward-lab374"
number := false
%%%

증명이란 무엇일까요? 무엇이 증명을 올바르거나 틀리게 만들까요? 형식 논리학에서 _증명 체계_는 올바른 증명을 어떻게 구성하는지 기술하는 공리와 추론 규칙의 모음입니다. 여기서는 _자연 연역_(natural deduction)이라는 증명 체계를 소개합니다. 자연 연역은 어떤 명제가 가정들의 집합으로부터 증명 가능한 때를 특징짓는 _증명 가능성_(provability) 관계에 기반합니다.

증명 가능성 관계는 `A` `⊢` `p`로 씁니다. 여기서 `p`는 명제이고, `A`는 명제들의 집합(가정)이며, _턴스타일_(turnstile) 기호 `⊢`는 "증명한다"라고 읽습니다. 이 관계는 다음 추론 규칙들로 정의되는데, 규칙에서 `A,` `p`는 `A`와 `{p}`의 합집합을 뜻합니다.

```
--------  (axiom)
A, p ⊢ p
```

```
 A, p ⊢ q
----------  (implies intro)
A ⊢ p -> q
```

```
A ⊢ p -> q   A ⊢ p
------------------  (implies elim)
      A ⊢ q
```

```
A ⊢ false
---------  (false elim)
  A ⊢ p
```

각 규칙은 다음과 같이 해석할 수 있습니다.

* 공리(axiom): `p`를 포함하는 가정 집합으로부터 `p`가 증명 가능합니다. 즉 `p`는 "가정에 의해" 성립합니다.

* 함의 도입(implies introduction): 가정 `A,` `p`로부터 `q`를 증명할 수 있다면, 가정 `A`로부터 `p` `→` `q`를 증명할 수 있습니다. 즉 `p` `→` `q`의 증명은 가정 `p`를 `q`의 증명으로 바꾸는 방법입니다. 규칙 이름은 함의 연결사 `→`가 결론에서 _도입_된다는 것을 나타냅니다. 전제에는 없던 연결사입니다.

* 함의 제거(implies elimination): `A`로부터 `p` `→` `q`와 `p`를 모두 증명할 수 있다면, `A`로부터 `q`를 증명할 수 있습니다. 즉 `p`라는 가정을 `q`의 증명으로 바꾸는 방법이 있고 `p`의 증명도 있으므로, 이 둘을 함께 써서 `q`의 증명을 구성할 수 있습니다. 규칙 이름은 `→`가 결론에서 _제거_된다는 것을 나타냅니다. 전제에는 있던 연결사입니다. 이 규칙은 흔히 "전건 긍정(modus ponens)"이라고 부릅니다.

* 거짓 제거(false elimination): `A`로부터 `false`를 증명할 수 있다면 가정 집합이 일관되지 않은 것이므로, `A`로부터 무엇이든 증명할 수 있습니다. 임의의 명제 `p`도 마찬가지입니다. 이것이 "ex falso quodlibet"(거짓으로부터는 무엇이든 나온다) 원리입니다. 거짓 도입 규칙은 없다는 점에 유의하세요. 일관된 가정 집합으로부터는 결코 `false`를 증명할 수 없어야 하기 때문입니다.

자연 연역의 추론 규칙은 Rocq로 간단하게 형식화할 수 있습니다. 가정 집합은 리스트로 표현하는 것이 편리한데, 리스트 타입은 이미 많이 다뤄 보았기 때문입니다.

```coq (links := 6)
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
```

다음은 이 증명 체계를 사용하는 몇 가지 예입니다.

```coq (links := 7)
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
```

`axiom` 규칙을 쓰고 나서 `In`에 대해 추론하는 일은 금세 지루해집니다. 다음과 같은 작은 사용자 정의 택틱으로 이를 자동화할 수 있습니다. 이 택틱에 쓰인 기법은 {ref "Auto"}[Auto] 장(또는 {ref "AltAuto"}[AltAuto] 장)에서 설명합니다.

```coq (links := 8)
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
```

### 연습문제: 별 2개, 표준 (ex\_PQR\_provable)
%%%
tag := "CurryHoward-lab375"
number := false
%%%

처음에 제시한 세 번째 예제 명제가 증명 가능함을 보이세요. 먼저 몸풀기로, 그와 동치인 명제를 Rocq에서 증명하세요.

```coq (links := 9)
Theorem ex_PQR_provable_rocq : ∀ (P Q R : Prop),
  (P → Q → R) → (P → Q) → P → R.
Proof.
  (* 여기를 채우세요 *) Admitted.
```

다음으로, 자연 연역을 사용해 증명하세요.

팁: 먼저 종이에 추론 규칙으로 유도를 대략 그려 보세요. 까다로운 부분은 `implies_elim`을 쓸 때마다 어떤 명제로 인스턴스화해야 하는지 알아내는 것입니다.

```coq (links := 10)
Theorem ex_PQR_provable_nd : provable [] ex_PQR.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 3개, 표준 (more\_provable\_propositions)
%%%
tag := "CurryHoward-lab376"
number := false
%%%

다음 명제들을 각각 증명하세요.

```coq (links := 11)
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
```

# 프로그램
%%%
tag := "CurryHoward-lab377"
file := "Programs"
number := false
%%%

방금 논리를 Rocq에 내장한 것처럼, 이제는 프로그래밍 언어를 Rocq에 내장해야 합니다. 즉 프로그램의 구문을 귀납 타입으로 모델링하고, 타입 검사를 귀납적으로 정의된 명제로 모델링합니다.

여기서 형식화하는 언어는 _단순 타입 순수 람다 계산법_(simply-typed pure lambda calculus)입니다. 이 언어는 작지만 표현력 있는 함수형 프로그래밍의 핵심으로, 프로그램은 변수, 함수, 함수 적용으로 이루어집니다. 이 정도로 세부 사항을 덜어 내면 프로그램과 증명 사이의 대응을 깔끔하게 진술하고 엄밀하게 증명할 수 있습니다. 게다가 이 계산법은 타입이 있는 함수형 언어들의 바탕에 깔린 본질적인 구조를 이미 담고 있으므로, 여기서 얻는 결과는 이 최소한의 설정을 훨씬 넘어서까지 일반화됩니다.

## 구문
%%%
tag := "CurryHoward-lab378"
number := false
%%%

프로그램의 타입을 모델링하는 것부터 시작합니다.

* _타입 변수_는 알려지지 않은 타입을 나타내며, Rocq에서 다형적 리스트를 정의할 때 쓴 `X` `:` `Type`의 `X`와 매우 비슷합니다. 이번에도 식별자로는 Rocq의 `string`을 사용합니다.

* _화살표_는 Rocq의 `t₁` `→` `t₂`처럼 함수 타입을 나타냅니다.

```coq (links := 12)
Inductive type :=
  | tvar (id : string)
  | arrow (t₁ t₂ : type).
```

다음으로, 프로그램의 _식_(_항_이라고도 합니다)을 모델링합니다.

* 늘 그렇듯 _변수_가 있습니다.

* 함수, 다른 말로 _추상화_는 Rocq의 `fun` `(x` `:` `t)` `⇒` `e`와 같습니다. 추상화는 변수 하나를 바인딩하고, 그 변수의 타입을 명시적으로 밝히며, 식 하나를 본문으로 가집니다.

* _적용_은 Rocq의 `e₁` `e₂`처럼 함수를 인자에 적용합니다.

```coq (links := 13)
Inductive expr :=
  | var (id : string)
  | abs (id : string) (t : type) (e : expr)
  | app (e₁ e₂ : expr).
```

다음은 프로그램의 몇 가지 예입니다.

```coq (links := 14)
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
```

## 타입 검사
%%%
tag := "CurryHoward-lab379"
number := false
%%%

_타입 시스템_은 프로그램의 타입이 올바른지 판정하기 위한 공리와 추론 규칙의 모음입니다. 우리의 작은 프로그래밍 언어는 `abs` 구문의 일부로 각 변수의 타입을 명시적으로 밝히므로, 이 언어의 타입 시스템을 만드는 일은 꽤 쉽습니다. 특히 타입을 전혀 추론할 필요가 없습니다.

우리 타입 시스템의 바탕은 `E` `⊢` `e` `:` `t`로 쓰는 _타이핑_ 관계입니다. 여기서 `e`는 식이고, `t`는 타입이며, `E`는 변수들의 타입을 기록하는 _타이핑 환경_(typing environment)입니다. 콜론은 늘 그렇듯 "타입을 가진다"라고 읽습니다.

타이핑 환경은 식별자를 타입에 바인딩하는 _부분 맵_으로 생각할 수 있습니다. `E,` `x:t`는 `E`의 모든 바인딩과 더불어 `x`에서 `t`로 가는 바인딩을 담은 맵을 나타냅니다. 이 표기법에서는 `x`가 `E`에 아직 바인딩되어 있지 않다고 가정합니다(일반성을 잃지 않습니다. 변수 이름은 필요에 따라 바꿀 수 있기 때문입니다).

타이핑 관계는 다음 추론 규칙들로 정의됩니다.

```
----------------  (t-var)
E, x : t ⊢ x : t
```

```
       E, x : t₁ ⊢ e : t₂
--------------------------------  (t-abs)
E ⊢ fun (x : t₁) => e : t₁ -> t₂
```

```
E ⊢ e₁ : t₁ -> t₂    E ⊢ e₂ : t₁
--------------------------------  (t-app)
         E ⊢ e₁ e₂ : t₂
```

각 규칙은 다음과 같이 해석할 수 있습니다.

* T-Var: 타이핑 환경이 `x`를 `t`에 바인딩하면, 그 환경에서 `x`는 타입 `t`를 가집니다.

* T-Abs: `x`를 `t₁`에 바인딩하는 타이핑 환경에서 `e`가 타입 `t₂`를 가지면, `x`를 추상화해 만든 함수 `fun` `(x` `:` `t₁)` `⇒` `e`는 타입 `t₁` `→` `t₂`를 가집니다.

* T-App: `e₁`이 타입 `t₁` `→` `t₂`를 가진 함수이고 `e₂`가 타입 `t₁`을 가지면, `e₁`을 입력 `e₂`에 적용한 결과는 타입 `t₂`의 출력입니다.

부분 맵을 간단히 표현하기 위해 _연관 리스트_를 사용합니다. 연관 리스트란 쌍의 리스트로, 쌍의 첫 번째 성분은 _키_이고 두 번째 성분은 그 키에 바인딩된 값입니다. 단순하게 하기 위해 중복된 키를 막는 검사는 생략합니다.

```coq (links := 15)
Definition tenv := list (string × type).
```

타입 시스템의 추론 규칙은 Rocq로 간단하게 형식화할 수 있습니다.

```coq (links := 16)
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
```

위에서 든 예제 프로그램은 모두 타입이 올바릅니다. 우리의 `by_assumption` 택틱은 연관 리스트에서도 똑같이 잘 동작합니다.

```coq (links := 17)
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
```

### 연습문제: 별 2개, 표준 (e\_S\_typable)
%%%
tag := "CurryHoward-lab380"
number := false
%%%

위의 세 번째 예제 프로그램에 타입을 지정할 수 있음을 보이세요. 팁: 먼저 종이에 증명을 그려 보세요.

```coq (links := 18)
Theorem e_S_typable :
  hastype [] e_S
    (arrow (arrow (tvar "T") (arrow (tvar "U") (tvar "V")))
           (arrow (arrow (tvar "T") (tvar "U"))
                  (arrow (tvar "T") (tvar "V")))).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 3개, 표준 (more\_typable\_programs)
%%%
tag := "CurryHoward-lab381"
number := false
%%%

```coq (links := 19)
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
```

# 대응
%%%
tag := "CurryHoward-lab382"
file := "The-Correspondence"
number := false
%%%

증명 가능성과 타입 지정 가능성(typability)을 형식화했으니, 이제 커리-하워드 대응을 엄밀하게 만들 수 있습니다. 이 대응을 비형식적인 유비로 다루는 대신, 증명 체계의 추론 규칙과 타입 시스템의 추론 규칙을 비교해 보겠습니다.

핵심 아이디어는 각 논리 규칙마다 대응하는 타이핑 규칙이 있고, 타이핑 유도는 계산적 내용이 덧붙은 증명 유도로 볼 수 있다는 것입니다. 이를 확인하기 위해 규칙들을 나란히 놓고 살펴보면서, 이들이 어떻게 같은 바탕 구조를 표현하는지 관찰합니다.

## 화살표 제거
%%%
tag := "CurryHoward-lab383"
number := false
%%%

먼저, 화살표를 제거하는 규칙들을 생각해 봅시다. 여기서 화살표는 함수 타입의 화살표일 수도 있고 함의의 화살표일 수도 있습니다.

```
E ⊢ e₁ : t₁ -> t₂    E ⊢ e₂ : t₁
--------------------------------  (t-app)
         E ⊢ e₁ e₂ : t₂
```

```
A ⊢ p -> q         A ⊢ p
------------------------  (implies elim)
         A ⊢ q
```

`t-app`에서 각 턴스타일 `⊢` 바로 뒤부터 콜론까지(턴스타일은 빼고 콜론은 포함해서)를 모두 지우면 어떻게 되는지 살펴봅시다.

```
E ⊢ t₁ -> t₂       E ⊢ t₁
-------------------------  (t-app-erased)
         E ⊢ t₂
```

```
A ⊢ p -> q         A ⊢ p
------------------------  (implies elim)
         A ⊢ q
```

그 결과로 나온 규칙은 (더 이상 올바른 형태의 타이핑 규칙은 아니지만) `implies` `elim`과 _정확히_ 똑같아 보입니다. 이것은 우연이 아닙니다!

함의를 일종의 변환으로 생각할 수 있다는 것을 떠올려 봅시다. 함의는 `p`의 증명을 받아 `q`의 증명으로 바꿉니다. 마찬가지로 화살표 타입도 변환입니다. 타입 `t₁`의 입력을 받아 타입 `t₂`의 출력으로 바꿉니다.

따라서 타이핑 규칙 `t-app`은 증명 가능성 규칙 `implies` `elimination`과 같은 아이디어를 표현하되, 그 변환을 수행하는 코드 `e₁`을 덧붙인 것입니다.

## 화살표 도입
%%%
tag := "CurryHoward-lab384"
number := false
%%%

두 번째로, 화살표를 도입하는 규칙들을 생각해 봅시다.

```
       E, x : t₁ ⊢ e : t₂
--------------------------------  (t-abs)
E ⊢ fun (x : t₁) => e : t₁ -> t₂
```

```
 A, p ⊢ q
----------  (implies intro)
A ⊢ p -> q
```

앞에서처럼 `t-abs`에서 프로그램을 지우면 `implies` `introduction`과 정확히 똑같아 보이는 규칙을 얻습니다.

```
 E, t₁ ⊢ t₂
------------  (t-abs-erased)
E ⊢ t₁ -> t₂
```

```
 A, p ⊢ q
----------  (implies intro)
A ⊢ p -> q
```

이번에도 우연이 아닙니다. 두 규칙 모두 변환기를 만드는 방법이라는 아이디어를 표현합니다. 그 변환기가 함의이든 함수이든 말입니다. 타이핑 규칙 `t-abs`은 변환을 구현하는 코드 `fun` `(x` `:` `t₁)` `⇒` `e`를 제공한다는 점에서 좀 더 명시적일 뿐입니다.

## 가정
%%%
tag := "CurryHoward-lab385"
number := false
%%%

세 번째이자 마지막으로, 가정과 관련된 규칙들과 타이핑 규칙에서 코드를 지운 결과를 생각해 봅시다.

```
----------------  (t-var)
E, x : t ⊢ x : t
```

```
--------  (t-var-erased)
E, t ⊢ t
```

```
--------  (axiom)
A, p ⊢ p
```

이번에도 `t-var-erased`는 논리 쪽 짝인 `axiom`과 정확히 똑같아 보입니다. 두 규칙은 "가정에 의한" 추론이라는 같은 기본 원리를 표현합니다.

## 대응의 증명
%%%
tag := "CurryHoward-lab386"
number := false
%%%

위에서 타입 지정 가능성 규칙에서 프로그램을 지우면 본질적으로 증명 가능성 규칙이 남는다는 것을 보았습니다. 따라서 프로그램의 타입에 대한 유도는 무엇이든, 그에 대응하는 명제의 증명 가능성에 대한 유도도 함께 확립합니다.

예를 들어, 다음은 어떤 프로그램의 타입 `X` `→` `(Y` `→` `X)`에 대한 유도입니다.

```
        ------------------------------------------------- (t-var)
                         x:X, y:Y ⊢ x : X
        ------------------------------------------------- (t-abs)
                  x:X ⊢ fun (y:Y) => x : Y -> X
        ------------------------------------------------- (t-abs)
        ⊢ fun (x:X) => (fun (y:Y) => x)) : X -> (Y -> X)
```

그리고 이 유도에서 코드를 지우면 `X` `→` `(Y` `→` `X)`의 증명 가능성에 대한 유도가 남습니다.

```
        ---------------- (axiom)
            X, Y ⊢ X
        ---------------- (implies introduction)
          X ⊢ Y -> X
        ---------------- (implies introduction)
        ⊢ X -> (Y -> X)
```

따라서 우리 논리 증명 체계의 규칙들은 우리 타입 시스템의 규칙들과 다음과 같이 대응합니다.

* `axiom`은 `t_var`에 대응합니다.

* `implies_intro`는 `t_abs`에 대응합니다.

* `implies_elim`은 `t_app`에 대응합니다.

그러므로 논리 연결사와 프로그래밍 언어의 기능 사이에도 다음과 같은 대응이 있습니다.

* _명제 변수_는 _프로그램 변수_에 대응합니다.

* _함의_는 _함수와 적용_에 대응합니다.

하지만 타입과 명제를 나타내는 우리의 자료 구조 사이에는 작은 불일치가 있습니다. 다음 함수를 사용해 타입을 명제로 변환할 수 있습니다.

```coq (links := 20)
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
```

이 함수의 도움을 받아 타입 환경을 가정 리스트로 변환할 수 있습니다.

```coq (links := 21)
Definition assumptions_of_tenv (E : tenv) : list proposition :=
  map proposition_of_type (map snd E).

Example aot_XY :
  assumptions_of_tenv
    [("x"%string, tvar "X"); ("y"%string, tvar "Y")]
  =
    [atom "X"; atom "Y"].
Proof. reflexivity. Qed.
```

### 연습문제: 별 2개, 표준 (in\_snd)
%%%
tag := "CurryHoward-lab387"
number := false
%%%

다음 보조정리는 아래의 주 정리에서 유용할 것입니다. 힌트: `l`에 대한 귀납법으로 진행하세요.

```coq (links := 22)
Lemma in_snd : ∀ (X Y Z : Type) (x : X) (y : Y) (f : Y → Z) (l : list (X×Y)),
  In (x, y) l → In (f y) (map f (map snd l)).
Proof. (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 3개, 표준 (curry\_howard)
%%%
tag := "CurryHoward-lab388"
number := false
%%%

드디어 커리-하워드 대응의 두 가지 주요 정리 가운데 첫 번째를 진술할 수 있습니다. `E`와 `t`에 적절한 변환 함수를 적용하고 나면, `E` `⊢` `e` `:` `t`이면 `E` `⊢` `t`입니다. 즉 프로그램의 타입 지정 가능성에 대한 유도는 명제의 증명 가능성에 대한 유도도 만들어 냅니다. (두 주요 정리 가운데 두 번째는 이 장의 끝에서 다시 다룹니다.)

힌트: `hastype`의 증거에 대한 귀납법으로 진행하세요.

```coq (links := 23)
Theorem curry_howard : ∀ E e t,
  hastype E e t →
  provable (assumptions_of_tenv E) (proposition_of_type t).
Proof. (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 24)
End Implicational.
```

# 더 큰 체계로 대응 확장하기
%%%
tag := "CurryHoward-lab389"
file := "Extending-the-Correspondence-to-Larger-Systems"
number := false
%%%

```coq (links := 25)
Module Propositional.
```

## 논리: 논리곱과 논리합 추가하기
%%%
tag := "CurryHoward-lab390"
number := false
%%%

이제 논리곱과 논리합을 갖춘 완전한 명제 논리로 전개를 확장합니다.

```coq (links := 26)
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
```

새로운 증명 체계 규칙은 다음과 같습니다.

```
A ⊢ p   A ⊢ q
-------------  (and intro)
 A ⊢ p /\ q
```

```
A ⊢ p /\ q
----------  (and elim L)
  A ⊢ p
```

```
A ⊢ p /\ q
----------  (and elim R)
  A ⊢ q
```

```
  A ⊢ p
----------  (or intro L)
A ⊢ p \/ q
```

```
  A ⊢ q
----------  (or intro R)
A ⊢ p \/ q
```

```
A, p ⊢ r    A, q ⊢ r    A ⊢ p \/ q
----------------------------------  (or elim)
              A ⊢ r
```

새 규칙들은 다음과 같이 해석할 수 있습니다.

* 논리곱 도입(and introduction): `A`로부터 `p`와 `q`를 모두 증명할 수 있다면, `A`로부터 `p` `∧` `q`를 증명할 수 있습니다. 즉 논리곱의 증명은 각 성분의 증명으로 이루어집니다.

* 논리곱 제거(왼쪽): `A`로부터 `p` `∧` `q`를 증명할 수 있다면, `A`로부터 `p`를 증명할 수 있습니다. 즉 논리곱의 증명으로부터 그 첫 번째 성분을 꺼낼 수 있습니다.

* 논리곱 제거(오른쪽): `A`로부터 `p` `∧` `q`를 증명할 수 있다면, `A`로부터 `q`를 증명할 수 있습니다.

* 논리합 도입(왼쪽): `A`로부터 `p`를 증명할 수 있다면, `A`로부터 `p` `∨` `q`를 증명할 수 있습니다. 즉 논리합을 증명하려면 성분 중 하나를 증명하고, 어느 성분을 증명했는지(왼쪽 규칙과 오른쪽 규칙 중 하나를 골라) 밝히면 충분합니다.

* 논리합 도입(오른쪽): `A`로부터 `q`를 증명할 수 있다면, `A`로부터 `p` `∨` `q`를 증명할 수 있습니다.

* 논리합 제거: `A,` `p`로부터 `r`을 증명할 수 있고, `A,` `q`로부터 `r`을 증명할 수 있으며, `A`로부터 `p` `∨` `q`의 증명도 있다면, `A`로부터 `r`을 증명할 수 있습니다. 즉 논리합의 증명을 사용하려면 `p`를 가정하는 경우와 `q`를 가정하는 경우를 모두 고려해, 각 경우에 같은 결론 `r`이 따라 나옴을 보여야 합니다.

이 규칙들을 다음과 같이 형식화합니다.

```coq (links := 27)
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
```

### 연습문제: 별 2개, 표준 (false\_iff\_inconsistency)
%%%
tag := "CurryHoward-lab391"
number := false
%%%

`false`가 모순과 동치임을 증명하세요.

```coq (links := 28)
Theorem false_iff_inconsistency : ∀ (p : proposition),
  provable [] (iff false (and p (not p))).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준 (and\_comm)
%%%
tag := "CurryHoward-lab392"
number := false
%%%

`and`가 교환 법칙을 만족함을 증명하세요.

```coq (links := 29)
Theorem and_comm : ∀ (p q : proposition),
  provable [] (iff (and p q) (and q p)).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준 (or\_comm)
%%%
tag := "CurryHoward-lab393"
number := false
%%%

`or`가 교환 법칙을 만족함을 증명하세요.

```coq (links := 30)
Theorem or_comm : ∀ (p q : proposition),
  provable [] (iff (or p q) (or q p)).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 3개, 표준 (and\_distr\_or)
%%%
tag := "CurryHoward-lab394"
number := false
%%%

`and`가 `or`에 대해 분배됨을 증명하세요.

```coq (links := 31)
Theorem and_distr_or : ∀ (p q r : proposition),
  provable [] (iff (and p (or q r)) (or (and p q) (and p r))).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 3개, 표준, 선택 (or\_distr\_and)
%%%
tag := "CurryHoward-lab395"
number := false
%%%

`or`가 `and`에 대해 분배됨을 증명하세요.

```coq (links := 32)
Theorem or_distr_and : ∀ (p q r : proposition),
  provable [] (iff (or p (and q r)) (and (or p q) (or p r))).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 프로그램: 곱, 합, 빈 타입 추가하기
%%%
tag := "CurryHoward-lab396"
number := false
%%%

다음으로, 우리의 프로그래밍 언어가 쌍과 배리언트를 갖도록 확장합니다.

_쌍_은 앞에서 Rocq에서 써 온 두 원소짜리 쌍, 예를 들어 `(1,` `true)`와 똑같습니다. 쌍의 각 성분은 서로 다른 타입일 수 있습니다. 쌍의 타입은 `product`(곱)입니다. 비형식적으로는 곱 타입을 `t₁` `×` `t₂`로 씁니다. 쌍의 첫 번째 성분과 두 번째 성분을 돌려주는 _사영_ 함수 `fst`와 `snd`를 도입합니다.

_배리언트_는 다음 Rocq 타입과 비슷합니다.

```coq
Inductive sum (T₁ T₂ : Type) :=
| inl : T₁ → sum T₁ T₂
| inr : T₂ → sum T₁ T₂.
```

즉 `inl`과 `inr`이라는 두 생성자가 있습니다. 이들은 이른바 _주입_(injection) 함수로, 값 하나를 받아 `sum` 타입 안으로 주입합니다. `l`과 `r`은 "왼쪽(left)"과 "오른쪽(right)"을 뜻합니다. 즉 그 타입이 합의 왼쪽에 있는 `T₁`인지, 오른쪽에 있는 `T₂`인지를 나타냅니다. 따라서 합 타입의 값은 타입 `T₁` 또는 `T₂`의 값에, 그 값이 어느 타입에서 왔는지 알려 주는 태그(생성자)가 붙은 것입니다. 비형식적으로는 합 타입을 `T₁` `+` `T₂`로 씁니다.

`sum`을 사용할 수 있도록 `case` 식을 추가합니다. 이 식은 검사하는 값에 `inl` 태그가 붙었는지 `inr` 태그가 붙었는지에 따라 결과를 어떻게 계산할지 알려 줍니다. 비형식적으로는 다음과 같이 표기합니다.

```
        case e of (x1 : t1) => e1 | (x2 : t2) => e2 end
```

이것은 다음 Rocq 식과 매우 비슷합니다.

```coq
match e with (x₁ : t₁) ⇒ e₁ | (x₂ : t₂) ⇒ e₂ end
```

사실 이 식의 이름으로 기꺼이 "match"를 쓰고 싶지만, 그 낱말은 Rocq가 예약해 두었습니다. 우리의 `case` 식에는 타입 표기가 반드시 필요한데, 그래야 타입 추론이나 재구성에 대해 전혀 걱정하지 않아도 되기 때문입니다.

이 기회에, 한참 뒤에 커리-하워드의 두 번째 주요 정리를 완성할 때 필요한 새로운 타입과 식도 도입하겠습니다. 값이 하나도 없는 _빈_(empty) 타입을 도입합니다. 이 타입은 `false` 명제에 대응합니다.

그리고 `magic` 프로그램을 도입합니다. `magic` `t` `e`는 `e` `:` `empty`이기만 하면 "마법처럼" 타입 `t`의 식이 됩니다. 물론 `empty` 타입의 값은 없으므로 이런 일은 불가능합니다. `magic` 프로그램은 타입 캐스트와 다소 닮았습니다. 다만 어떤 언어의 타입 캐스트는 아무런 근거 없이 임의로 캐스트하는 것을 허용하는 반면, `magic`은 불가능한 전제(빈 타입의 값)라는 근거가 있다는 점이 다릅니다.

```coq (links := 33)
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
```

새로운 타입 시스템 규칙은 다음과 같습니다.

```
  E ⊢ e : empty
-----------------  (t-magic)
E ⊢ magic t e : t
```

```
E ⊢ e₁ : t₁    E ⊢ e₂ : t₂
--------------------------  (t-pair)
 E ⊢ pair e₁ e₂ : t₁ * t₂
```

```
E ⊢ e : t₁ * t₂
---------------  (t-fst)
E ⊢ fst e : t₁
```

```
E ⊢ e : t₁ * t₂
---------------  (t-snd)
E ⊢ snd e : t₂
```

```
    E ⊢ e : t₁
-------------------  (t-inl)
E ⊢ inl e : t₁ + t₂
```

```
    E ⊢ e : t₂
-------------------  (t-inr)
E ⊢ inr e : t₁ + t₂
```

```
E ⊢ e : t₁ + t₂   E, x₁:t₁ ⊢ e₁ : t   E, x₂:t₂ ⊢ e₂ : t
-------------------------------------------------------  (t-case)
E ⊢ case e of (x₁ : t₁) => e₁ | (x₂ : t₂) => e₂ end : t
```

새 규칙들은 다음과 같이 해석할 수 있습니다.

* T-Magic: `e`가 타입 `empty`를 가지면, 어떤 `t`에 대해서든 `magic` `t` `e`는 타입 `t`를 가집니다. 즉 불가능한 값(타입 `empty`의 값)으로부터 어떤 타입의 값이든 만들어 낼 수 있습니다.

* T-Pair: `e₁`이 타입 `t₁`을 가지고 `e₂`가 타입 `t₂`를 가지면, 쌍 `pair` `e₁` `e₂`는 타입 `t₁` `×` `t₂`를 가집니다. 즉 쌍은 각 타입의 값을 하나씩, 두 값을 한데 묶습니다.

* T-Fst: `e`가 타입 `t₁` `×` `t₂`를 가지면, `fst` `e`는 타입 `t₁`을 가집니다. 즉 쌍으로부터 그 첫 번째 성분을 꺼낼 수 있습니다.

* T-Snd: `e`가 타입 `t₁` `×` `t₂`를 가지면, `snd` `e`는 타입 `t₂`를 가집니다. 즉 쌍으로부터 그 두 번째 성분을 꺼낼 수 있습니다.

* T-Inl: `e`가 타입 `t₁`을 가지면, 어떤 타입 `t₂`에 대해서든 `inl` `e`는 타입 `t₁` `+` `t₂`를 가집니다. 즉 값을 합 타입의 왼쪽에 주입할 수 있습니다.

* T-Inr: `e`가 타입 `t₂`를 가지면, 어떤 타입 `t₁`에 대해서든 `inr` `e`는 타입 `t₁` `+` `t₂`를 가집니다. 즉 값을 합 타입의 오른쪽에 주입할 수 있습니다.

* T-Case: `e`가 타입 `t₁` `+` `t₂`를 가지고, `x₁` `:` `t₁`을 가정하면 `e₁`이 타입 `t`를 가짐을 보일 수 있으며, `x₂` `:` `t₂`를 가정하면 `e₂`가 타입 `t`를 가짐을 보일 수 있다면, 이 case 식은 타입 `t`를 가집니다. 즉 합 타입의 값을 사용하려면 각 주입에 해당하는 두 가능성을 모두 고려하고, 두 갈래가 같은 타입의 결과를 내도록 해야 합니다.

이 규칙들을 다음과 같이 형식화합니다.

```coq (links := 34)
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
```

### 연습문제: 별 2개, 표준 (swap\_product)
%%%
tag := "CurryHoward-lab397"
number := false
%%%

곱의 두 성분을 맞바꾸는 프로그램이 존재함을 보이세요.

```coq (links := 35)
Theorem swap_product :
  ∀ (t₁ t₂ : type), ∃ (e : expr),
    hastype [] e (arrow (product t₁ t₂) (product t₂ t₁)).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준 (swap\_sum)
%%%
tag := "CurryHoward-lab398"
number := false
%%%

합의 두 쪽을 맞바꾸는 프로그램이 존재함을 보이세요.

```coq (links := 36)
Theorem swap_sum :
  ∀ (t₁ t₂ : type), ∃ (e : expr),
    hastype [] e (arrow (sum t₁ t₂) (sum t₂ t₁)).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 3개, 표준 (product\_of\_sum\_\_sum\_of\_product)
%%%
tag := "CurryHoward-lab399"
number := false
%%%

곱을 합에 대해 분배하는 프로그램이 존재함을 보이세요.

```coq (links := 37)
Theorem product_of_sum__sum_of_product :
  ∀ (t₁ t₂ t₃ : type), ∃ (e : expr),
    hastype [] e (arrow (product t₁ (sum t₂ t₃))
                        (sum (product t₁ t₂) (product t₁ t₃))).
Proof. (* 여기를 채우세요 *) Admitted.
☐
```

## 확장된 대응의 증명
%%%
tag := "CurryHoward-lab400"
number := false
%%%

새로 추가한 규칙들도 다음과 같이 대응합니다.

* `false_elim`은 `t_magic`에 대응합니다.

* `and_intro`는 `t_pair`에 대응합니다.

* `and_elim_L`은 `t_fst`에 대응합니다.

* `and_elim_R`은 `t_snd`에 대응합니다.

* `or_intro_L`은 `t_inl`에 대응합니다.

* `or_intro_R`은 `t_inr`에 대응합니다.

* `or_elim`은 `t_case`에 대응합니다.

그러므로 논리 연결사와 프로그래밍 언어의 기능 사이에 다음과 같이 확장된 대응이 있습니다.

* (_명제 변수_는 _프로그램 변수_에 대응합니다.)

* (_함의_는 _함수와 적용_에 대응합니다.)

* _거짓_은 _빈 타입_에 대응합니다.

* _논리곱_은 _쌍_에 대응합니다.

* _논리합_은 _배리언트_에 대응합니다.

이제 확장된 논리와 프로그래밍 언어에 대해 커리-하워드의 두 주요 정리 가운데 첫 번째를 다시 증명할 수 있습니다. 먼저 변환 함수를 확장해 곱은 논리곱으로, 합은 논리합으로 바꾸도록 합니다.

```coq (links := 38)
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
```

### 연습문제: 별 3개, 표준 (curry\_howard\_extended)
%%%
tag := "CurryHoward-lab401"
number := false
%%%

프로그램의 타입 지정 가능성에 대한 유도는 여전히 명제의 증명 가능성에 대한 유도를 만들어 냅니다.

힌트: 증명의 처음 세 경우는 이전 버전에서 거의 고치지 않고도 통과할 것입니다. 새로운 경우들도 이전 경우들과 비슷한 난이도일 것입니다.

```coq (links := 39)
Theorem curry_howard_extended : ∀ E e t,
  hastype E e t →
  provable (assumptions_of_tenv E) (proposition_of_type t).
Proof. (* 여기를 채우세요 *) Admitted.
☐
```

# 대응의 두 번째 주요 정리 (고급)
%%%
tag := "CurryHoward-lab402"
file := "The-Second-Main-Theorem-of-the-Correspondence-Advanced"
number := false
%%%

지금까지 우리는 `E`와 `t`에 적절한 변환 함수를 적용하고 나면, `E` `⊢` `e` `:` `t`이면 `E` `⊢` `t`임을 보였습니다. 즉 프로그램의 타입 지정 가능성에 대한 유도는 명제의 증명 가능성에 대한 유도도 만들어 냅니다.

반대 방향은 어떨까요? 증명 가능성에 대한 유도로부터 타입 지정 가능성에 대한 유도를 얻을 수 있을까요? 답은 "그렇다"입니다. 다만 더 많은 작업이 필요합니다. 원래 방향에서는 유도에서 정보(프로그램)를 지우기만 하면 변환할 수 있었기 때문입니다. 이 새로운 방향에서는 빠진 프로그램을 _합성_해 내야 합니다.

먼저, 명제를 문자열 표현으로 변환하는 함수를 정의합니다.

```coq (links := 40)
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
```

다음으로, 명제를 그와 동치인 타입으로 변환하는 함수를 정의합니다.

```coq (links := 41)
Fixpoint type_of_proposition (p : proposition) : type :=
  match p with
  | atom id ⇒ tvar id
  | implies p q ⇒ arrow (type_of_proposition p) (type_of_proposition q)
  | and p q ⇒ product (type_of_proposition p) (type_of_proposition q)
  | or p q ⇒ sum (type_of_proposition p) (type_of_proposition q)
  | false ⇒ empty
  end.
```

세 번째로, 가정들을 타입 환경으로 변환하는 함수를 정의합니다. 각 가정에는 이름이 붙는데, 그 이름은 가정을 문자열로 변환한 것입니다.

```coq (links := 42)
Definition tenv_of_assumptions (A : list proposition) : tenv :=
  map (fun p ⇒ (string_of_proposition p, type_of_proposition p)) A.
```

이제 커리-하워드의 두 주요 정리 가운데 두 번째를 다룰 준비가 되었습니다.

## 연습문제: 별 4개, 고급 (curry\_howard\_converse)
%%%
tag := "CurryHoward-lab403"
number := false
%%%

어떤 명제가 증명 가능하면, 그 명제에 대응하는 타입을 가진, 타입이 올바른 프로그램이 존재함을 증명하세요.

힌트: `p`가 증명 가능하다는 증거에 대한 귀납법으로 진행하세요. (여러 개의) 귀납 경우에서는 귀납 가설을 사용해 몇몇 부분식이 존재함을 이끌어 낸 다음, 그것들을 조립해 필요한 타입을 가진 식을 만드세요.

```coq (links := 43)
Theorem curry_howard_converse : ∀ A p,
  provable A p →
  ∃ e, hastype (tenv_of_assumptions A) e (type_of_proposition p).
Proof. (* 여기를 채우세요 *) Admitted.
☐
```

```coq (links := 44)
End Propositional.
```

# 더 나아간 확장
%%%
tag := "CurryHoward-lab404"
file := "Further-Extensions"
number := false
%%%

커리-하워드 대응은 이 장에서 살펴본 체계를 훨씬 넘어서까지 확장됩니다. 여기서 본 것은 논리와 프로그래밍 사이의 훨씬 더 풍부한 연결의 시작에 불과합니다.

다른 많은 논리적 구성 요소들도 프로그래밍 언어의 기능에 대응합니다. 예를 들면 다음과 같습니다.

* _고전 논리의 공리_는 _제어 흐름 연산자_(예를 들어 예외나 비지역 점프와 관련된 메커니즘)에 대응합니다.

* _1차 전칭 양화_는 타입이 값에 의존할 수 있는 _의존 타입_에 대응합니다.

* _1차 존재 양화_는 구현 세부 사항을 감추는 _추상 타입_에 대응합니다.

* _2차 명제 양화_는 프로그램을 타입에 대해 일반적으로 작성할 수 있게 해 주는 _다형성_에 대응합니다.

이러한 대응은 단지 신기한 이야깃거리가 아닙니다. 현대적인 타입 시스템, 증명 보조기, 그리고 신뢰할 수 있는 소프트웨어를 만드는 기법들의 토대를 이룹니다. 여기서 본 것과 같은 아이디어가 프로그래밍 언어 설계에서, 핵심 시스템의 검증에서, 그리고 논리와 계산의 경계에서 진행 중인 연구에서 다시 등장합니다.

더 깊이 살펴보려면 {anchorRef "Bib-S_f8_rensen-and_Urzyczyn_2006"}[\[Sørensen and Urzyczyn 2006\]]을 참고하세요.

```coq
(* 2026-08-24 09:55 *)
```

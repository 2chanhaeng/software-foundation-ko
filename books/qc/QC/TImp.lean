import VersoManual
import SFVerso
import QC.TImp.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "TImp: Case Study: 타입이 있는 명령형 언어" =>
%%%
tag := "TImp"
file := "TImp"
number := false
%%%

앞 장에서 QuickChick의 기초를 다루었으니, 이제 좀 더 현실적인 사례 연구로 뛰어들 준비가 되었습니다. 바로 _Logical Foundations_에서 소개한 간단한 명령형 언어 Imp에 타입을 붙인 변형입니다.

그곳에서 소개한 Imp는 불리언 식과 산술식을 구문 수준에서 분리합니다. 불리언 식은 `bexp` 타입이, 산술식은 `aexp` 타입이 따로 맡습니다. 게다가 변수는 `aexp`에만 쓸 수 있으므로 숫자 값만 가집니다. 반면 _Typed Imp_(TImp)에서는 식의 구문을 하나로 합치고, 변수가 숫자와 불리언 모두를 값으로 가질 수 있게 합니다. 이렇게 통합된 구문 위에서 _타입이 올바른_ Imp 식과 프로그램이라는 개념을 도입합니다(프로그램 전체에 걸쳐 각 변수가 한 가지 타입의 값만 가지는 경우를 말합니다). 그런 다음 TImp에 (부분) 평가 함수 형태의 연산 의미론을 부여합니다. 부분 함수인 이유는 통합된 구문에서는 `0` `+` `True` 같은 말이 안 되는 식도 쓸 수 있기 때문입니다.

함수형 프로그래밍에서 흔히 되뇌는 주문으로 "타입이 올바른 프로그램은 잘못될 수 없다"는 말이 있는데, TImp도 예외가 아닙니다. TImp의 _건전성_ 속성은 타입이 올바른 식과 프로그램을 평가하면 항상 성공한다고 말합니다.

테스팅의 관점에서 건전성이 흥미로운 까닭은 그것이 _조건부_ 속성이기 때문입니다. 앞 장에서 보았듯이 이런 속성을 효과적으로 테스트하려면 맞춤형 생성기가 필요합니다. 이 장에서는 {ref "QC"}[QC]에서 설명한 생성기 작성 기법을 확장해, 타입이 올바른 식과 프로그램을 위한 좀 더 현실적인 생성기를 만드는 방법을 보여 줍니다. 덧붙여, 맞춤형 생성기와 쌍대를 이루는 문제인, 불변식을 보존하는 맞춤형 축소기의 필요성도 논의합니다.

감사의 글: 이 장의 초기 버전에 중요한 기여를 해 준 Nicolas Koh에게 감사드립니다.

# 식별자, 타입, 문맥
%%%
tag := "TImp-lab77"
file := "Identifiers-Types-and-Contexts"
number := false
%%%

## 식별자
%%%
tag := "TImp-lab78"
number := false
%%%

TImp의 식별자 타입으로는 평범한 자연수를 감싼 것을 쓰겠습니다.

```coq (links := 1)
Inductive id :=
|  Id : nat → id.
```

식별자에 특화된 연산이 하나 필요합니다. 바로 `fresh`로, 식별자들의 유한 집합이 주어지면 그 집합의 다른 모든 식별자와 구별되는 식별자를 하나 만들어 냅니다.

`id`의 리스트가 주어졌을 때 새로운 `id`를 계산하려면, 최대 원소보다 1 큰 수를 만들어 내기만 하면 됩니다.

```coq (links := 2)
Fixpoint max_elt (al:list id) : nat :=
  match al with
  | nil ⇒ 0
  | (Id n')::al' ⇒ max n' (max_elt al')
  end.

Definition fresh (al:list id) : id :=
  Id (S (max_elt al)).
```

동등성을 검사하는 방법도 필요한데, 이는 표준 `dec_eq` 택틱으로 유도할 수 있습니다.

```coq (links := 3)
#[export] Instance eq_id_dec (x₁ x₂ : id) : Dec (x₁ = x₂).
Proof. dec_eq. Defined.
```

자연수를 식별자로 쓰면 좋은 점 하나는 `nat`의 `Show` 인스턴스를 활용해 식별자를 출력할 수 있다는 것입니다.

```coq (links := 4)
#[export] Instance show_id : Show id :=
  { show x := let '(Id n) := x in show n }.
```

TImp의 식별자를 생성할 때 그냥 임의의 자연수를 생성하지는 않겠습니다. 대개는 식별자들의 집합을 생성하거나, 그런 집합에서 식별자 하나를 골라야 할 것이기 때문입니다. 집합을 리스트로 표현한다면, 전자는 빈 리스트에서 시작해 새로운 `nat`을 `n`개 생성하는 재귀 함수로 할 수 있습니다. 후자를 위해서는 QuickChick의 `elems_` 조합기가 있습니다.

```coq (links := 5)
Fixpoint get_fresh_ids n l :=
  match n with
  | 0 ⇒ l
  | S n' ⇒ get_fresh_ids n' ((fresh l) :: l)
  end.
```

### 연습문제: 별 2개, 표준 (genId)
%%%
tag := "TImp-lab79"
number := false
%%%

`elems_` 조합기와 `get_fresh_ids`를 사용해 `id`에 대한 `Gen` 인스턴스를 작성하세요.

```coq
(* 여기를 채우세요 *)
☐
```

id를 어떻게 축소할지(`shrink` `id`)의 문제가 남아 있습니다. 이 질문에는 이 장 뒷부분에서 `id`를 사용할 때 답하겠습니다. 지금은 `Shrink` 인스턴스를 아무 일도 하지 않는 것으로 둡시다.

```coq (links := 6)
#[export] Instance shrinkId : Shrink id :=
  { shrink x := [] }.
```

## 타입
%%%
tag := "TImp-lab80"
number := false
%%%

TImp의 타입을 나타내는 타입은 다음과 같습니다.

```coq (links := 7)
Inductive ty := TBool | TNat.
```

즉 TImp에는 불리언과 자연수, 두 종류의 값이 있습니다.

테스팅에 `ty`를 쓰려면 `Arbitrary`, `Show`, `Dec` 인스턴스가 필요합니다.

QC.v에서는 이런 생성기를 손으로 작성하는 방법을 보았습니다. 하지만 (`ty`, `nat`, `list`, `tree` 등과 같은) 단순한 귀납 타입에 대해서는 이 과정을 대부분 자동화할 수 있다는 것도 보았습니다. QuickChick은 이런 인스턴스를 유도하는 최상위 vernacular 명령을 제공합니다.

```coq (links := 8)
QCDerive (Arbitrary, Show) for ty.
(* ==>
    GenSizedty is defined
    Shrinkty is defined
    Showty is defined
*)

Check GenSizedty.
(* ==> GenSizedty : GenSized ty *)
Check Shrinkty.
(* ==> Shrinkty  : Shrink ty   *)
Check Showty.
(* ==> Showty : Show ty     *)
```

결정 가능한 동등성 인스턴스는 아직 QuickChick이 완전히 자동으로 유도해 주지 않습니다. 하지만 써야 하는 상용구 코드는 대체로 간단합니다. 앞 장들에서 보았듯이 `Dec`은 ssreflect의 `decidable`을 감싼 타입클래스이고, `dec_eq` 택틱을 써서 이 과정을 자동화할 수 있습니다.

```coq (links := 9)
#[export] Instance eq_dec_ty (x y : ty) : Dec (x = y).
Proof. dec_eq. Defined.
```

## 리스트 기반 맵
%%%
tag := "TImp-lab81"
number := false
%%%

타이핑 환경을 (그리고 나중에는 상태를) 인코딩하려면 식별자에서 값으로 가는 맵이 필요합니다. 그런데 _Software Foundations_ 판 Imp의 함수 기반 표현은 테스팅에 잘 맞지 않습니다. 맵의 정의역에 접근하고, 그 위로 폴드하고, 동등성을 검사할 수 있어야 하는데, 이런 것들은 모두 Rocq 함수에 대해서는 정의하기 번거롭습니다. 그래서 `id`를 키로 쓰는 간단한 리스트 기반 맵 표현을 도입합니다.

필요한 연산은 다음과 같습니다.

* `empty` : 빈 맵을 만듭니다.

* `get` : 원소의 바인딩이 있으면 조회합니다.

* `set` : 원소의 바인딩을 갱신합니다.

* `dom` : 맵에 있는 키의 리스트를 얻습니다.

맵은 단순한 연관 리스트로 구현합니다. 리스트에 같은 키를 가진 튜플이 여럿 있으면, 맵에서 그 키의 바인딩은 리스트에서 가장 먼저 나오는 것입니다. 즉 나중 바인딩은 가려질 수 있습니다.

```coq (links := 10)
Definition Map A := list (id × A).
```

`empty` 맵은 빈 리스트입니다.

```coq (links := 11)
Definition map_empty {A} : Map A := [].
```

식별자 `x`의 바인딩을 `get`하려면, 리스트를 따라가며 키가 `x`와 같은 첫 번째 `cons` 셀이 있으면 찾기만 하면 됩니다.

```coq (links := 12)
Fixpoint map_get {A} (m : Map A) x : option A :=
  match m with
  | [] ⇒ None
  | (k, v) :: m' ⇒ if x = k ? then Some v else map_get m' x
  end.
```

식별자의 바인딩을 `set`하려면 그것을 리스트 앞에 `cons`하기만 하면 됩니다.

```coq (links := 13)
Definition map_set {A} (m:Map A) (x:id) (v:A) : Map A := (x, v) :: m.
```

마지막으로, 맵의 정의역은 그냥 키들의 집합입니다.

```coq (links := 14)
Fixpoint map_dom {A} (m:Map A) : list id :=
  match m with
  | [] ⇒ []
  | (k', v) :: m' ⇒ k' :: map_dom m'
  end.
```

다음으로 간단한 귀납적 관계 `bound_to` `m` `x` `a`를 도입합니다. 이 관계는 `m`에서 어떤 식별자 `x`의 바인딩이 `a`와 같을 때 정확히 성립합니다.

```coq (links := 15)
Inductive bound_to {A} : Map A → id → A → Prop :=
  | Bind : ∀ x m a, map_get m x = Some a → bound_to m x a.
```

## `bound_to` 결정하기 (선택 사항)
%%%
tag := "TImp-lab82"
number := false
%%%

이제 주어진 `m`, `x`, `a`의 배치에 대해 `bound_to` `m` `x` `a`가 성립하는지 결정할 수 있습니다. 처음 읽을 때는 이어지는 몇 문단(`Context` 소절이 시작되기 전까지)을 건너뛰어도 좋습니다. 이 문단들은 이런 인스턴스의 증명을 부분적으로 자동화하는 방법을 다룹니다.

```coq (links := 16)
#[export] Instance dec_bound_to {A : Type} Gamma x (T : A)
         `{D : ∀ (x y : A), Dec (x = y)}
          : Dec (bound_to Gamma x T).
Proof.
  constructor. unfold ssrbool.decidable.
  destruct (map_get Gamma x) eqn:Get.
```

`decidable`을 펼치고 `map_get` `Gamma` `x`를 destruct 하고 나면 하위 목표가 두 개 남습니다. 첫 번째에서는 `map_get` `Gamma` `x` `=` `Some` `a`임을 알고 있고, 사실상 `map_get` `Gamma` `x` `=` `Some` `T`인지 아닌지를 결정하고 싶습니다. 즉 `a` `=` `T`인지를 결정해야 합니다. 다행히 가설 `D`를 써서 이를 결정할 수 있습니다.

```coq
  - destruct (D a T) as [[Eq | NEq]]; subst.
```

이 시점에서 첫 번째 목표는 constructor를 써서 곧바로 긍정적으로 결정할 수 있습니다.

```coq
    + left. constructor. auto.
```

두 번째 하위 목표에서는 `bound_to`가 성립하지 않음을 보일 수 있습니다.

```coq
    + right; intro Contra; inversion Contra; subst; clear Contra.
      congruence.
```

이 두 택틱 패턴은 자명하지 않은 `Dec` 인스턴스에서 아주 흔하게 나옵니다. LTac을 써서 조금 자동화해 둘 만합니다.

```coq
Abort.
```

많은 경우 생성자 적용만으로 어떤 성질을 곧바로 긍정적으로 결정할 수 있습니다. 이를 담은 것이 `solve_left`입니다.

```coq
Ltac solve_left  := try solve [left; econstructor; eauto].
```

또 많은 경우, 성질을 가정하고 inversion을 한 뒤 `congruence`를 쓰면 그 성질이 성립_하지 않음_을 곧바로 결정할 수 있습니다.

```coq
Ltac solve_right :=
  let Contra := fresh "Contra" in
  try solve [right; intro Contra; inversion Contra; subst;
             clear Contra; eauto; congruence].
```

두 가지를 하나의 택틱으로 묶습니다. `try` `solve` 덕분에 이 택틱은 목표를 풀지 못하면 아무 일도 하지 않습니다.

```coq
Ltac solve_sum := solve_left; solve_right.
```

이제 `Dec` 인스턴스를 꽤 간결하게 증명할 수 있습니다.

```coq (links := 17)
#[export] Instance dec_bound_to {A : Type} Gamma x (T : A)
         `{D : ∀ (x y : A), Dec (x = y)}
  : Dec (bound_to Gamma x T).
Proof.
  constructor. unfold ssrbool.decidable.
  destruct (map_get Gamma x) eqn:Get; solve_sum.
  destruct (D a T) as [[Eq | NEq]]; subst; solve_sum.
Defined.
```

## 문맥
%%%
tag := "TImp-lab83"
number := false
%%%

TImp의 타이핑 문맥은 식별자에서 타입으로 가는 맵일 뿐입니다.

```coq (links := 18)
Definition context := Map ty.
```

문맥 `Gamma`와 타입 `T`가 주어지면, `Gamma`에서의 바인딩이 `T`인 무작위 `identifier`를 생성해 볼 수 있습니다.

`List.filter`를 써서 `Gamma`에서 타입이 `T`와 같은 원소를 모두 뽑아낸 다음, 남은 각 `(a,T')`에 대해 이름 `a`를 반환합니다. 이 리스트에서 생성기 하나를 무작위로 고르는 데는 `oneOf_` 조합기를 씁니다.

걸러 낸 리스트가 비어 있을 수 있으므로 `option`을 반환하며, `oneOf_`의 기본 원소로는 `ret` `None`을 씁니다.

```coq (links := 19)
Definition gen_typed_id_from_context (Gamma : context) (T : ty)
            : G (option id) :=
  oneOf_ (ret None)
         (List.map (fun '(x,T') ⇒ ret (Some x))
                   (List.filter (fun '(x,T') ⇒ T = T'?) Gamma)).
```

타이핑 문맥도 생성해야 합니다.

문맥의 크기 역할을 할 자연수 `n`이 주어지면, 먼저 그 정의역인 새로운 식별자 `n`개를 만듭니다. 그런 다음 앞에서 유도한 `ty`의 `Gen` 인스턴스를 사용해 `vectorOf`로 임의의 타입 `n`개를 만듭니다. 마지막으로 정의역과 치역을 지퍼처럼 엮어(`List.combine`) (리스트 기반) 맵을 만듭니다.

```coq (links := 20)
Definition gen_context (n : nat) : G context :=
  let domain := get_fresh_ids n [] in
  range <- vectorOf n arbitrary ;;
  ret (List.combine domain range).
```

# 식
%%%
tag := "TImp-lab84"
file := "Expressions"
number := false
%%%

이제 TImp 식의 구문을 소개할 준비가 되었습니다. 원래 Imp에는 산술식과 불리언 식이라는 두 가지 서로 다른 종류의 식이 있었고, 변수는 자연수 값만 가질 수 있었습니다. TImp에서는 변수가 불리언 값도 가질 수 있도록 확장하고, 식을 하나의 타입 `exp` 안에 합칩니다.

```coq (links := 21)
Inductive exp : Type :=
  | EVar : id → exp
  | ENum : nat → exp
  | EPlus : exp → exp → exp
  | EMinus : exp → exp → exp
  | EMult : exp → exp → exp
  | ETrue : exp
  | EFalse : exp
  | EEq : exp → exp → exp
  | ELe : exp → exp → exp
  | ENot : exp → exp
  | EAnd : exp → exp → exp.
```

식을 출력하기 위해 `Show` 인스턴스를 유도합니다.

```coq
QCDerive Show for exp.
```

## 타입이 있는 식
%%%
tag := "TImp-lab85"
number := false
%%%

다음 귀납적 관계는 특정 타입을 가진, 타입이 올바른 식을 특징짓습니다. 내용은 단순하며, 변수 경우에서는 `bound_to`를 써서 타이핑 문맥에 접근합니다.

```coq (links := 22)
Reserved Notation "Gamma '|⊢' e '\IN' T" (at level 40).

Inductive has_type : context → exp → ty → Prop :=
| Ty_Var : ∀ x T Gamma,
    bound_to Gamma x T → Gamma |⊢ EVar x \IN T
| Ty_Num : ∀ Gamma n,
    Gamma |⊢ ENum n \IN TNat
| Ty_Plus : ∀ Gamma e₁ e₂,
    Gamma |⊢ e₁ \IN TNat → Gamma |⊢ e₂ \IN TNat →
    Gamma |⊢ EPlus e₁ e₂ \IN TNat
| Ty_Minus : ∀ Gamma e₁ e₂,
    Gamma |⊢ e₁ \IN TNat → Gamma |⊢ e₂ \IN TNat →
    Gamma |⊢ EMinus e₁ e₂ \IN TNat
| Ty_Mult : ∀ Gamma e₁ e₂,
    Gamma |⊢ e₁ \IN TNat → Gamma |⊢ e₂ \IN TNat →
    Gamma |⊢ EMult e₁ e₂ \IN TNat
| Ty_True : ∀ Gamma, Gamma |⊢ ETrue \IN TBool
| Ty_False : ∀ Gamma, Gamma |⊢ EFalse \IN TBool
| Ty_Eq : ∀ Gamma e₁ e₂,
    Gamma |⊢ e₁ \IN TNat → Gamma |⊢ e₂ \IN TNat →
    Gamma |⊢ EEq e₁ e₂ \IN TBool
| Ty_Le : ∀ Gamma e₁ e₂,
    Gamma |⊢ e₁ \IN TNat → Gamma |⊢ e₂ \IN TNat →
    Gamma |⊢ ELe e₁ e₂ \IN TBool
| Ty_Not : ∀ Gamma e,
    Gamma |⊢ e \IN TBool →  Gamma |⊢ ENot e \IN TBool
| Ty_And : ∀ Gamma e₁ e₂,
    Gamma |⊢ e₁ \IN TBool → Gamma |⊢ e₂ \IN TBool →
    Gamma |⊢ EAnd e₁ e₂ \IN TBool

where "Gamma '|⊢' e '\IN' T" := (has_type Gamma e T).
```

타이핑 관계는 거의 전부 표준적이지만, `Ty_Eq` 규칙에 대해서는 선택할 것이 하나 있습니다. 위의 `Ty_Eq` 생성자는 (Imp에서와 마찬가지로) 동등성 검사의 두 인자가 모두 산술식이기를 요구하는데, 이렇게 하면 이 장의 나머지 논의가 조금 단순해집니다. 불리언 사이의 동등성 검사도 허용할 수 있었는데, 그것은 이 장 끝의 연습문제로 남겨 둡니다.

이번에도 TImp의 타이핑 관계에 대한 결정 가능 인스턴스가 필요합니다. 구체적인 증명 내용에 관심이 없다면 다음 연습문제로 건너뛰어도 됩니다. 아니면 이 장 뒷부분에서 이런 인스턴스를 자동으로 유도하는 방법에 대해 읽어 보세요!

이 증명에는 자동화가 조금 더 필요합니다. 다음과 같은 꼴의 가설이 많이 생길 것입니다.

```coq
IH : ∀ (T : ty) (Gamma : context),
       ssrbool.decidable (Gamma |⊢ e₁ \IN T)
```

무식하게 밀어붙이는 방식으로, 이런 `IH`를 `TNat`과 `TBool` 모두로 인스턴스화하고 destruct 한 다음 `solve_sum`을 호출합니다.

`pose` `proof` 택틱은 문맥에 새 가설을 도입하고, `clear` `IH`는 그 가설을 없애서 같은 인스턴스화를 반복해서 시도하지 않도록 합니다.

```coq (links := 23)
Ltac solve_inductives Gamma :=
  repeat (match goal with
      [ IH : ∀ _ _, _ ⊢ _ ] ⇒
      let H₁ := fresh "H₁" in
      pose proof (IH TNat Gamma) as H₁;
      let H₂ := fresh "H₂" in
      pose proof (IH TBool Gamma) as H₂;
      clear IH;
      destruct H₁; destruct H₂; solve_sum
    end).
```

TImp의 타이핑은 결정 가능합니다. 식 `e`, 문맥 `Gamma`, 타입 `T`가 주어지면 `has_type` `Gamma` `e` `T`가 성립하는지 결정할 수 있습니다.

```coq (links := 24)
#[export] Instance dec_has_type (e : exp) (Gamma : context) (T : ty)
  : Dec (Gamma |⊢ e \IN T).
Proof with solve_sum.
  constructor.
  generalize dependent Gamma.
  generalize dependent T.
  induction e; intros T Gamma; unfold ssrbool.decidable;
    try solve [destruct T; solve_sum];
    try solve [destruct T; solve_inductives Gamma].
  (* bound_to 경우: *)
  destruct (dec_bound_to Gamma i T); destruct dec; solve_sum.
Defined.
```

### 연습문제: 별 3개, 표준 (arbitraryExp)
%%%
tag := "TImp-lab86"
number := false
%%%

식에 대한 `Arbitrary`를 유도하세요. 이것이 _타입이 올바른_ 식을 얼마나 잘 생성하는지 보기 위해, 어떤 식이 타입이 올바르다는 사전 조건을 가지면서 (자명하게) 항상 참인 조건부 속성 `cond_prop`을 작성하세요. 그 속성을 다음과 같이 검사해 보세요.

```coq
QuickChickWith (updMaxSize stdArgs 3) cond_prop.
```

이 관용구는 모든 생성기의 최대 크기 매개변수를 기본값(10 정도의 더 큰 값) 대신 `3`으로 설정합니다. 예제를 생성할 때 QuickChick은 크기 0에서 시작해 최대 크기에 도달할 때까지 크기를 점차 늘린 다음, 처음부터 다시 시작합니다. 크기 상한을 바꾸면 어떤 일이 일어나나요?

```coq
(* 여기를 채우세요 *)
☐
```

## 타입이 있는 식 생성하기
%%%
tag := "TImp-lab87"
number := false
%%%

식을 생성한 뒤 `has_type`으로 걸러 내는 대신, 좀 더 영리하게 주어진 문맥에 대해 _타입이 올바른_ 식을 직접 생성할 수 있습니다.

조건부 생성기는 흔히 `option`을 반환해서, 내부에서 잘못된 선택을 했을 때 실패할 수 있도록 합니다. 예를 들어 `TNat` 타입의 식을 생성하려는데 변수를 생성하는 쪽을 택했다면, (문맥이 비어 있거나 불리언만 바인딩하고 있는 경우) 생성을 끝마치지 못할 수도 있습니다.

`G` `(option` `...)` 꼴의 타입을 가진 생성기 두 개를 연결하려면, 첫 번째 생성기를 실행하고 그 결과에 대해 매칭한 뒤, 결과가 `Some`이면 두 번째 생성기를 적용해야 합니다.

```coq (links := 25)
Definition bindGenOpt {A B : Type}
             (gma : G (option A)) (k : A → G (option B))
           : G (option B) :=
  ma <- gma ;;
  match ma with
  | Some a ⇒ k a
  | None ⇒ ret None
  end.
```

이 패턴은 꽤 흔해서, QuickChick은 이중 화살표를 쓰는 명시적인 모나드 표기법을 도입합니다. 이 표기법은 명시적으로 임포트해야 합니다.

```coq
Import BindOptNotation.
```

이제 첫 번째 흥미로운 생성기, 바로 타입이 있는 식을 위한 생성기에 이르렀습니다. `Gamma`와 `T`는 생성 과정의 입력이라고 가정합니다. 또한 `size` 매개변수를 써서 생성되는 식의 깊이를 제어합니다(즉 크기 지정 생성기를 정의하겠습니다).

훨씬 작은 관계인 `has_type_1`(`has_type`의 첫 번째 생성자만으로 이루어진 관계)부터 시작해서, 작은 부분들로부터 타입이 있는 식을 위한 복잡한 생성기를 쌓아 올리는 방법을 보여 드리겠습니다.

```coq (links := 26)
Module TypePlayground1.

Inductive has_type : context → exp → ty → Prop :=
  | Ty_Var : ∀ x T Gamma,
      bound_to Gamma x T → has_type Gamma (EVar x) T.

End TypePlayground1.
```

`has_type` `Gamma` `e` `T`가 성립하는 `e`를 생성하려면, 생성자 중 하나를 고른 다음(여기서는 선택지가 하나뿐입니다) 다른 것들을 더 생성해서 그 생성자의 전제를 만족시키려 해야 합니다. (`Gamma`와 `T`가 주어졌을 때) `Ty_Var`를 만족시키려면 `bound_to` `Gamma` `x` `T`인 `x`를 생성해야 합니다. 그런데 그런 생성기는 이미 있습니다! 그것을 `EVar`로 감싸기만 하면 됩니다.

```coq (links := 27)
Definition gen_typed_evar (Gamma : context) (T : ty) : G (option exp) :=
  x <-- gen_typed_id_from_context Gamma T;;
  ret (Some (EVar x)).
```

(이것은 `GOpt` 모나드의 `ret`임에 유의하세요.)

이제 확장된 타이핑 관계를 생각해 봅시다. 앞의 관계에 `has_type`의 생성자 가운데 부가 조건으로 `has_type`을 재귀적으로 요구하지 않는 것을 모두 더한 것입니다. 이것들이 최종 생성기의 _기저 경우_가 됩니다.

```coq (links := 28)
Module TypePlayground2.

Inductive has_type : context → exp → ty → Prop :=
| Ty_Var : ∀ x T Gamma,
    bound_to Gamma x T → has_type Gamma (EVar x) T
| Ty_Num : ∀ Gamma n,
    has_type Gamma  (ENum n) TNat
| Ty_True : ∀ Gamma, has_type Gamma ETrue TBool
| Ty_False : ∀ Gamma, has_type Gamma EFalse TBool.

End TypePlayground2.
```

`Ty_Var`를 만족하는 값은 `gen_typed_evar`로 이미 생성할 수 있습니다. 나머지 규칙에 대해서는 입력 `T`에 대해 패턴 매칭해야 합니다. `Ty_Num`은 `T` `=` `TNat`일 때만 쓸 수 있고, `Ty_True`와 `Ty_False`는 `T` `=` `TBool`일 때만 쓸 수 있기 때문입니다.

```coq (links := 29)
Definition base' Gamma T : list (G (option exp)) :=
      gen_typed_evar Gamma T ::
      match T with
      | TNat  ⇒ [ n <- arbitrary;; ret (Some (ENum n))]
      | TBool ⇒ [ ret (Some ETrue) ; ret (Some EFalse) ]
      end.
```

이제 (옵션) 생성기들의 리스트에서 생성기 하나로 넘어가야 합니다. (균등하게 고르는) `oneOf` 조합기나 (가중치를 붙이는) `freq` 조합기를 써서 그렇게 할 수도 있습니다.

대신 `backtrack`이라는 새 조합기를 도입합니다.

```coq
backtrack : list (nat × GOpt ?A) → GOpt ?A
```

`freq`와 마찬가지로 `backtrack`은 입력 가중치에 따라 생성기 하나를 고릅니다. `freq`와 달리, 고른 생성기가 실패하면(즉 `None`을 내놓으면) `backtrack`은 그 생성기를 버리고 다른 것을 골라, 하나가 성공하거나 모든 가능성이 바닥날 때까지 계속합니다. 그러면 기저 경우 생성기는 다음과 같이 쓸 수 있습니다.

```coq (links := 30)
Definition base Gamma T :=
      (2, gen_typed_evar Gamma T) ::
      match T with
      | TNat  ⇒ [ (2, n <- arbitrary;; ret (Some (ENum n)))]
      | TBool ⇒ [ (1, ret (Some ETrue))
                 ; (1, ret (Some EFalse)) ]
      end.

Definition gen_has_type_2 Gamma T := backtrack (base Gamma T).
```

재귀적인 규칙을 다루는 방법을 보기 위해, 변수와 덧셈만 있는 세 번째 부분 관계 `has_type_3`을 생각해 봅시다.

```coq (links := 31)
Module TypePlayground3.

Inductive has_type : context → exp → ty → Prop :=
 | Ty_Var : ∀ x T Gamma,
     bound_to Gamma x T → has_type Gamma (EVar x) T
 | Ty_Plus : ∀ Gamma e₁ e₂,
    has_type Gamma e₁ TNat → has_type Gamma e₂ TNat →
    has_type Gamma (EPlus e₁ e₂) TNat.

End TypePlayground3.
```

`EPlus` 노드가 들어 있는 타이핑 유도는 이진 트리이므로, 종료를 보장하려면 `size` 매개변수를 추가해야 합니다. 기저 경우(`Ty_Var3`)는 앞에서처럼 `gen_typed_evar`로 처리합니다. 기저 경우가 아닐 때는 `Ty_Var3`을 생성해 보는 것과 `Ty_Plus3`을 생성해 보는 것 중에서 고를 수 있습니다. 후자의 경우 입력 타입 `T`는 `TNat`이어야 하며, 그렇지 않으면 적용할 수 없습니다. 이번에도 이 때문에 `T`에 대한 매칭이 생깁니다.

```coq (links := 32)
Fixpoint gen_has_type_3 size Gamma T : G (option exp) :=
  match size with
  | O ⇒ gen_typed_evar Gamma T
  | S size' ⇒
    backtrack
      ([ (1, gen_typed_evar Gamma T) ]
      ++ match T with
         | TNat ⇒
           [ (size, e₁ <-- gen_has_type_3 size' Gamma TNat;;
                    e₂ <-- gen_has_type_3 size' Gamma TNat;;
                    ret (Some (EPlus e₁ e₂))) ]
         | _ ⇒ []
         end)
  end.
```

이 모두를 합치면 타입이 올바른 식을 위한 완전한 생성기를 얻습니다.

```coq (links := 33)
Fixpoint gen_exp_typed_sized
            (size : nat) (Gamma : context) (T : ty)
       : G (option exp) :=
  let base := base Gamma T in
  let recs size' :=
    match T with
    | TNat ⇒
      [ (size, e₁ <-- gen_exp_typed_sized size' Gamma TNat ;;
            e₂ <-- gen_exp_typed_sized size' Gamma TNat ;;
            ret (Some (EPlus e₁ e₂)) )
      ; (size, e₁ <-- gen_exp_typed_sized size' Gamma TNat ;;
            e₂ <-- gen_exp_typed_sized size' Gamma TNat ;;
            ret (Some (EMinus e₁ e₂)) )
      ; (size, e₁ <-- gen_exp_typed_sized size' Gamma TNat ;;
            e₂ <-- gen_exp_typed_sized size' Gamma TNat ;;
            ret (Some (EMult e₁ e₂)))]
    | TBool ⇒
    [ (size, e₁ <-- gen_exp_typed_sized size' Gamma TNat ;;
             e₂ <-- gen_exp_typed_sized size' Gamma TNat ;;
             ret (Some (EEq e₁ e₂)) )
       ; (size, e₁ <-- gen_exp_typed_sized size' Gamma TNat ;;
             e₂ <-- gen_exp_typed_sized size' Gamma TNat ;;
             ret (Some (ELe e₁ e₂)) )
       ; (size, e₁ <-- gen_exp_typed_sized size' Gamma TBool ;;
             ret (Some (ENot e₁)))
       ; (size, e₁ <-- gen_exp_typed_sized size' Gamma TBool ;;
             e₂ <-- gen_exp_typed_sized size' Gamma TBool ;;
             ret (Some (EAnd e₁ e₂))) ]
    end in
  match size with
  | O ⇒
    backtrack base
  | S size' ⇒
    backtrack (base ++ recs size')
  end.
```

이렇게 복잡한 생성기를 작성할 때는 기대한 것을 생성하고 있는지 확인하는 테스트를 몇 개 두는 것이 좋습니다. 예를 들어 여기서는 `gen_exp_typed_sized`가 항상 타입이 올바른 식을 반환하리라고 기대할 것입니다.

이런 속성은 `forAll`을 써서 인코딩할 수 있습니다.

```coq (links := 34)
Definition gen_typed_has_type :=
  let num_vars := 4 in
  let top_level_size := 3 in
  forAll (gen_context num_vars) (fun Gamma ⇒
  forAll arbitrary (fun T ⇒
  forAll (gen_exp_typed_sized top_level_size Gamma T) (fun me ⇒
  match me with
  | Some e ⇒ (has_type Gamma e T)?
  | None ⇒ false
  end))).

(* QuickChick gen_typed_has_type. *)
```

# 값과 상태
%%%
tag := "TImp-lab88"
file := "Values-and-States"
number := false
%%%

## 값
%%%
tag := "TImp-lab89"
number := false
%%%

_Logical Foundations_의 원래 Imp 언어에서는 변수가 자연수 값만 가졌으므로, 상태는 식별자에서 `nat`으로 가는 맵일 뿐이었습니다. 이제 이를 확장해 불리언도 포함하고 싶으므로, 둘을 모두 포함하는 `value` 타입이 필요합니다.

```coq (links := 35)
Inductive value := VNat : nat → value | VBool : bool → value.

QCDerive Show for value.
```

값에 대한 타이핑 관계와 그 Dec 인스턴스, 그리고 주어진 타입의 값을 만드는 생성기도 빠르게 정의할 수 있습니다.

```coq (links := 36)
Inductive has_type_value : value → ty → Prop :=
  | TyVNat  : ∀ n, has_type_value (VNat  n) TNat
  | TyVBool : ∀ b, has_type_value (VBool b) TBool.

#[export] Instance dec_has_type_value v T : Dec (has_type_value v T).
Proof. constructor; unfold ssrbool.decidable.
destruct v; destruct T; solve_sum.
Defined.

Definition gen_typed_value (T : ty) : G value :=
  match T with
  | TNat  ⇒ n <- arbitrary;; ret (VNat n)
  | TBool ⇒ b <- arbitrary;; ret (VBool b)
  end.
```

## 상태
%%%
tag := "TImp-lab90"
number := false
%%%

TImp의 _상태_는 식별자에서 값으로 가는 맵일 뿐입니다.

```coq (links := 37)
Definition state := Map value.
```

어떤 상태가 문맥에 대해 타입이 올바른 경우(즉 그 상태의 모든 변수가 알맞은 타입의 값으로 매핑되는 경우)를 명세하는 귀납적 관계를 도입합니다.

이를 원소 하나하나를 따라가는 방식의 귀납적 관계로 인코딩합니다. 빈 상태는 빈 문맥에 대해서만 타입이 올바르고, 비어 있지 않은 상태는 머리에 있는 식별자를 알맞은 타입의 값으로 매핑해야 합니다(그리고 꼬리도 마찬가지로 타입이 올바라야 합니다).

```coq (links := 38)
Inductive well_typed_state : context → state → Prop :=
| TS_Empty : well_typed_state map_empty map_empty
| TS_Elem  : ∀ x v T st Gamma,
    has_type_value v T → well_typed_state Gamma st →
    well_typed_state ((x,T)::Gamma) ((x,v)::st).

#[export] Instance dec_well_typed_state Gamma st : Dec (well_typed_state Gamma st).
Proof.
constructor; unfold ssrbool.decidable.
generalize dependent Gamma.
induction st; intros; destruct Gamma; solve_sum.
destruct a as [a v]; destruct p as [a' T].
destruct (@dec (a = a') _ ); solve_sum.
subst; specialize (IHst Gamma); destruct IHst; solve_sum.
destruct (dec_has_type_value v T); destruct dec; solve_sum.
Defined.
```

문맥 `Gamma`가 주어졌을 때 타입이 올바른 상태를 위한 생성기를 작성하려면 QuickChick 조합기 `sequenceGen` `:` `list` `(G` `A)` `→` `G` `(list` `A)`를 씁니다. 이 조합기는 생성기의 리스트를 받아 리스트를 위한 생성기를 만들어 냅니다.

문맥을 따라 순회하며(`map`) 각 쌍 `(x,T)`에 대해 알맞은 타입의 임의의 값을 만들어 내기만 하면 됩니다. 그러면 `sequenceGen` 조합기가 그 생성기들을 모두 차례로 연결해, 타입이 올바른 상태를 위한 생성기를 만들어 냅니다.

```coq (links := 39)
Definition gen_well_typed_state (Gamma : context) : G state :=
  sequenceGen (List.map (fun '(x, T) ⇒
                           v <- gen_typed_value T;;
                           ret (x, v)) Gamma).
```

# 평가
%%%
tag := "TImp-lab91"
file := "Evaluation"
number := false
%%%

평가 함수는 상태와 식을 받아 옵션 값을 반환합니다. 식이 불리언에 덧셈을 하려는 것과 같은 동적 타입 오류를 만나면 그 값은 `None`이 될 수 있습니다.

```coq (links := 40)
Fixpoint eval (st : state) (e : exp) : option value :=
  match e with
  | EVar x ⇒ map_get st x
  | ENum n ⇒ Some (VNat n)
  | EPlus e₁ e₂ ⇒
    match eval st e₁, eval st e₂ with
    | Some (VNat n₁), Some (VNat n₂) ⇒ Some (VNat (n₁ + n₂))
    | _, _ ⇒ None
    end
  | EMinus e₁ e₂ ⇒
    match eval st e₁, eval st e₂ with
    | Some (VNat n₁), Some (VNat n₂) ⇒ Some (VNat (n₁ - n₂))
    | _, _ ⇒ None
    end
  | EMult e₁ e₂ ⇒
    match eval st e₁, eval st e₂ with
    | Some (VNat n₁), Some (VNat n₂) ⇒ Some (VNat (n₁ × n₂))
    | _, _ ⇒ None
    end
  | ETrue       ⇒ Some (VBool true  )
  | EFalse      ⇒ Some (VBool false )
  | EEq e₁ e₂ ⇒
    match eval st e₁, eval st e₂ with
    | Some (VNat n₁), Some (VNat n₂) ⇒ Some (VBool (n₁ =? n₂))
    | _, _ ⇒ None
    end
  | ELe e₁ e₂ ⇒
    match eval st e₁, eval st e₂ with
    | Some (VNat n₁), Some (VNat n₂) ⇒ Some (VBool (n₁ <? n₂))
    | _, _ ⇒ None
    end
  | ENot e ⇒
    match eval st e with
    | Some (VBool b) ⇒ Some (VBool (negb b))
    | _ ⇒ None
    end
  | EAnd e₁ e₂  ⇒
    match eval st e₁, eval st e₂ with
(* 여기에 어처구니없는 버그를 하나 넣어 봅시다! *)
    | Some (VBool b), Some (VNat n₂) ⇒ Some (VBool (negb b))
(*  | Some (VBool b1), Some (VBool b2) => Some (VBool (andb b1 b2)) *)
    | _, _ ⇒ None
    end
  end.
```

QuickChick을 써서 이런 _변이_를 집어넣고 자동으로 검사받는 방법은 뒤의 장({ref "QuickChickTool"}[QuickChickTool])에서 보겠습니다.

_타입 건전성_은, 주어진 타입 `T`를 가진 식 `e`와 타입이 올바른 상태 `st`가 있으면 `st`에서 `e`를 평가하는 일이 결코 실패하지 않는다는 성질입니다.

```coq (links := 41)
Definition isNone {A : Type} (m : option A) :=
  match m with
  | None ⇒ true
  | Some _ ⇒ false
  end.

Conjecture expression_soundness : ∀ Gamma st e T,
    well_typed_state Gamma st →  Gamma |⊢ e \IN T →
    isNone (eval st e) = false.
```

이 속성을 테스트하기 위해 알맞은 검사기를 만듭니다.

```coq (links := 42)
Definition expression_soundness_exec :=
  let num_vars := 4 in
  let top_level_size := 3 in
  forAll (gen_context num_vars)  (fun Gamma ⇒
  forAll (gen_well_typed_state Gamma) (fun st ⇒
  forAll arbitrary (fun T ⇒
  forAll (gen_exp_typed_sized 3 Gamma T) (fun me ⇒
  match me with
  | Some e ⇒ negb (isNone (eval st e))
  | _ ⇒ true
  end)))).

(* QuickChick expression_soundness_exec. *)
```

```
     ===>
       QuickChecking expression_soundness_exec
       [(1,TNat), (2,TNat), (3,TBool), (4,TNat)]
       [(1,VNat 0), (2,VNat 0), (3,VBool true), (4,VNat 0)]
       TBool
       Some EAnd (EAnd (EEq (EVar 4) (EVar 1)) (EEq (ENum 0) (EVar 4))) EFalse
       *** Failed after 8 tests and 0 shrinks. (0 discards)
```

버그가 어디 있는 걸까요?? 축소가 좀 필요해 보입니다!

## 식의 축소
%%%
tag := "TImp-lab92"
number := false
%%%

식에 대한 기본 축소기를 아무 생각 없이 쓰면 어떻게 되는지 봅시다.

```coq (links := 43)
QCDerive Shrink for exp.

Definition expression_soundness_exec_firstshrink :=
  let num_vars := 4 in
  let top_level_size := 3 in
  forAll (gen_context num_vars)  (fun Gamma ⇒
  forAll (gen_well_typed_state Gamma) (fun st ⇒
  forAll arbitrary (fun T ⇒
  forAllShrink (gen_exp_typed_sized 3 Gamma T) shrink (fun me ⇒
  match me with
  | Some e ⇒ negb (isNone (eval st e))
  | _ ⇒ true
  end)))).

(* QuickChick expression_soundness_exec_firstshrink. *)
```

```
     ===>
       QuickChecking expression_soundness_exec_firsttry
       [(1,TBool), (2,TNat), (3,TBool), (4,TBool)]
       [(1,VBool false), (2,VNat 0), (3,VBool true), (4,VBool false)]
       TBool
       Some EAnd (ENum 0) ETrue
       *** Failed after 28 tests and 7 shrinks. (0 discards)
```

식이 타입이 잘못된 무언가로 축소되어 버렸습니다! 이 식 때문에 검사기가 실패하므로, QuickChick은 이것을 성공적인 축소로 봅니다. 실제로는 우리 생성기가 만들어 낼 수 없는 식이고 사전 조건도 만족하지 않는데도 말이지요! 한 가지 해결책은 Checker 안에서 사전 조건을 검사해 축소 결과를 걸러 내는 것입니다. 하지만 그렇게 하면 비효율적입니다.

식을 축소하기만 해서는 안 되고, 타입이 보존되도록 축소해야 합니다! 이렇게 하려면 직관적으로 생성기 때 했던 절차의 반대를 따라야 합니다. 타이핑 유도를 살펴보면서, 전체의 타입이 보존되도록 각 부분의 타입을 유지한 채 어떤 부분을 무엇으로 축소할 수 있는지 알아보는 것입니다.

`gen_exp_typed`의 경우처럼 완전한 축소기를 단계별로 쌓아 올리겠습니다. 상수 축소부터 시작해 봅시다.

* 어떤 `x`에 대해 `e` `=` `ENum` `x`라면, 할 수 있는 일은 `x`를 축소해 보는 것뿐입니다.

* `e` `=` `ETrue` 또는 `e` `=` `EFalse`인 경우에는 다른 쪽으로 축소할 수 있습니다. 하지만 기억하세요. 두 방향을 다 하면 축소가 무한 루프에 빠지므로 그러면 안 됩니다! 여기서는 `EFalse`를 `ETrue`로 축소하기로 합니다.

```coq (links := 44)
Definition shrink_base (e : exp) : list exp :=
  match e with
  | ENum n ⇒ map ENum (shrink n)
  | ETrue ⇒ []
  | EFalse ⇒ [ETrue]
  | _ ⇒ []
  end.
```

다음 경우인 `EVar`는 보존해야 할 타입 `T`를 고려해야 합니다. `EVar`를 축소하려면 안에 든 식별자를 축소해 볼 수도 있겠지만, 식별자를 그 자연수 표현을 축소하는 식으로 축소하는 것은 별 의미가 없습니다. 그보다는 `EVar`를 알맞은 타입의 상수로 축소해 보는 편이 낫습니다.

```coq (links := 45)
Definition shrink_evar (T : ty) (e : exp) : list exp :=
  match e with
  | EVar x ⇒
    match T with
    | TNat ⇒ [ENum 0]
    | TBool ⇒ [ETrue ; EFalse]
    end
  | _ ⇒ []
  end.
```

마지막으로 재귀적인 경우를 축소할 수 있어야 합니다. `EPlus` `e₁` `e₂`를 생각해 봅시다.

* `e₁`이나 `e₂`를 그 `TNat` 타입을 보존하면서 (재귀적으로) 축소해 볼 수 있습니다.

* `e₁`이나 `e₂`는 타입이 `EPlus` `e₁` `e₂`와 같으므로, 곧바로 그것들로 축소해 볼 수도 있습니다.

반면 `EEq` `e₁` `e₂`를 생각해 봅시다.

* 이번에도 `e₁`이나 `e₂`를 재귀적으로 축소할 수 있습니다.

* 하지만 `e₁`이나 `e₂`는 타입이 다르므로 그것들_로_ 축소할 수는 없습니다.

* 더 빨리 축소하기 위해, 이런 식을 곧바로 불리언 상수로 축소해 볼 수도 있습니다.

```coq (links := 46)
Fixpoint shrink_rec (T : ty) (e : exp) : list exp :=
  match e with
  | EPlus e₁ e₂ ⇒
    e₁ :: e₂
       :: (List.map (fun e₁' ⇒ EPlus e₁' e₂) (shrink_rec T e₁))
       ++ (List.map (fun e₂' ⇒ EPlus e₁ e₂') (shrink_rec T e₂))
  | EEq e₁ e₂ ⇒
    ETrue :: EFalse
       :: (List.map (fun e₁' ⇒ EEq e₁' e₂) (shrink_rec TNat e₁))
       ++ (List.map (fun e₂' ⇒ EEq e₁ e₂') (shrink_rec TNat e₂))
  | _ ⇒ []
  end.
```

이 모두를 합치면 다음과 같은 똑똑한 축소기를 얻습니다.

```coq (links := 47)
Fixpoint shrink_exp_typed (T : ty) (e : exp) : list exp :=
  match e with
  | EVar _ ⇒
    match T with
    | TNat ⇒ [ENum 0]
    | TBool ⇒ [ETrue ; EFalse]
    end
  | ENum _ ⇒ []
  | ETrue ⇒ []
  | EFalse ⇒ [ETrue]
  | EPlus e₁ e₂ ⇒
    e₁ :: e₂
       :: (List.map (fun e₁' ⇒ EPlus e₁' e₂) (shrink_exp_typed T e₁))
       ++ (List.map (fun e₂' ⇒ EPlus e₁ e₂') (shrink_exp_typed T e₂))
  | EMinus e₁ e₂ ⇒
    e₁ :: e₂ :: (EPlus e₁ e₂)
       :: (List.map (fun e₁' ⇒ EMinus e₁' e₂) (shrink_exp_typed T e₁))
       ++ (List.map (fun e₂' ⇒ EMinus e₁ e₂') (shrink_exp_typed T e₂))
  | EMult e₁ e₂ ⇒
    e₁ :: e₂ :: (EPlus e₁ e₂)
       :: (List.map (fun e₁' ⇒ EMult e₁' e₂) (shrink_exp_typed T e₁))
       ++ (List.map (fun e₂' ⇒ EMult e₁ e₂') (shrink_exp_typed T e₂))
  | EEq e₁ e₂ ⇒
    ETrue :: EFalse
       :: (List.map (fun e₁' ⇒ EEq e₁' e₂) (shrink_exp_typed TNat e₁))
       ++ (List.map (fun e₂' ⇒ EEq e₁ e₂') (shrink_exp_typed TNat e₂))
  | ELe e₁ e₂ ⇒
    ETrue :: EFalse :: (EEq e₁ e₂)
       :: (List.map (fun e₁' ⇒ ELe e₁' e₂) (shrink_exp_typed TNat e₁))
       ++ (List.map (fun e₂' ⇒ ELe e₁ e₂') (shrink_exp_typed TNat e₂))
  | ENot e ⇒
    ETrue :: EFalse :: e :: (List.map ENot (shrink_exp_typed T e))
  | EAnd e₁ e₂ ⇒
    ETrue :: EFalse :: e₁ :: e₂
       :: (List.map (fun e₁' ⇒ EAnd e₁' e₂) (shrink_exp_typed TBool e₁))
       ++ (List.map (fun e₂' ⇒ EAnd e₁ e₂') (shrink_exp_typed TBool e₂))
  end.
```

생성기에서 보았듯이 축소기에 대해서도 기본적인 정상 여부 검사를 할 수 있습니다. 여기서는 주어진 타입의 식에 축소기를 적용했을 때, 그 결과가 모두 같은 타입이어야 합니다.

```coq (links := 48)
Definition shrink_typed_has_type :=
  let num_vars := 4 in
  let top_level_size := 3 in
  forAll (gen_context num_vars) (fun Gamma ⇒
  forAll arbitrary (fun T ⇒
  forAll (gen_exp_typed_sized top_level_size Gamma T) (fun me ⇒
  match me with
  | Some e ⇒
    List.forallb (fun e' ⇒ (has_type Gamma e' T)?) (shrink_exp_typed T e)
  | _ ⇒ false
  end))).

(* QuickChick shrink_typed_has_type. *)
```

## 다시 건전성으로
%%%
tag := "TImp-lab93"
number := false
%%%

축소기를 옵션 식으로 끌어올리기 위해 QuickChick은 다음 함수를 제공합니다.

```coq (links := 49)
Definition lift_shrink {A}
              (shr : A → list A) (m : option A)
           : list (option A) :=
  match m with
  | Some x ⇒ List.map Some (shr x)
  | _ ⇒ []
  end.
```

축소라는 무기를 갖추면 평가기의 `EAnd` 분기에 있는 버그를 정확히 짚어 낼 수 있습니다.

```coq (links := 50)
Definition expression_soundness_exec' :=
  let num_vars := 4 in
  let top_level_size := 3 in
  forAll (gen_context num_vars)  (fun Gamma ⇒
  forAll (gen_well_typed_state Gamma) (fun st ⇒
  forAll arbitrary (fun T ⇒
  forAllShrink (gen_exp_typed_sized 3 Gamma T)
               (lift_shrink (shrink_exp_typed T))
               (fun me ⇒
  match me with
  | Some e ⇒ negb (isNone (eval st e))
  | _ ⇒ true
  end)))).

(* QuickChick expression_soundness_exec'. *)
```

```
     ===>
        QuickChecking expression_soundness_exec'
        [(1,TNat), (2,TNat), (3,TNat), (4,TBool)]
        [(1,VNat 0), (2,VNat 0), (3,VNat 0), (4,VBool false)]
        TBool
        Some EAnd ETrue ETrue
        *** Failed after 8 tests and 1 shrinks. (0 discards)
```

# 타입이 올바른 프로그램
%%%
tag := "TImp-lab94"
file := "Well-Typed-Programs"
number := false
%%%

이제 TImp의 명령을 소개할 준비가 되었습니다. Imp의 명령과 똑같습니다.

```coq (links := 51)
Inductive com : Type :=
  | CSkip  : com
  | CAsgn   : id  → exp → com
  | CSeq   : com → com → com
  | CIf    : exp → com → com → com
  | CWhile : exp → com → com.

Notation "'SKIP'" :=
  CSkip.
Notation "x '::=' a" :=
  (CAsgn x a) (at level 60).
Notation "c₁ ;;; c₂" :=
  (CSeq c₁ c₂) (at level 80, right associativity).
Notation "'WHILE' b 'DO' c 'END'" :=
  (CWhile b c) (at level 80, right associativity).
Notation "'TEST' c₁ 'THEN' c₂ 'ELSE' c₃ 'FI'" :=
  (CIf c₁ c₂ c₃) (at level 80, right associativity).

QCDerive Show for com.
```

(물론 유도된 `Show` 인스턴스는 이 표기법을 쓰지 않습니다!)

이제 주어진 문맥에 대해 명령의 타입이 올바르다는 것이 무슨 뜻인지 정의할 수 있습니다. 흥미로운 경우는 `TAsgn`, 그리고 `TIf`/`TWhile`입니다. 앞의 것은 대입 대상 변수의 타입이 식의 타입과 같음을 보장합니다. 뒤의 것들은 조건이 실제로 불리언 식이기를 요구합니다.

```coq (links := 52)
Inductive well_typed_com : context → com → Prop :=
  | TSkip : ∀ Gamma, well_typed_com Gamma CSkip
  | TAsgn  : ∀ Gamma x e T,
      bound_to Gamma x T →
      Gamma |⊢ e \IN T →
      well_typed_com Gamma (CAsgn x e)
  | TSeq  : ∀ Gamma c₁ c₂,
      well_typed_com Gamma c₁ → well_typed_com Gamma c₂ →
      well_typed_com Gamma (CSeq c₁ c₂)
  | TIf : ∀ Gamma b c₁ c₂,
      Gamma |⊢ b \IN TBool →
      well_typed_com Gamma c₁ → well_typed_com Gamma c₂ →
      well_typed_com Gamma (CIf b c₁ c₂)
  | TWhile : ∀ Gamma b c,
      Gamma |⊢ b \IN TBool → well_typed_com Gamma c →
      well_typed_com Gamma (CWhile b c).
```

## 타입이 올바름에 대한 결정 가능 인스턴스
%%%
tag := "TImp-lab95"
number := false
%%%

보조정리 몇 개와 맞춤형 택틱 하나가 결정 가능성 증명에 도움이 됩니다...

```coq (links := 53)
Lemma bind_deterministic Gamma x (T₁ T₂ : ty) :
  bound_to Gamma x T₁ → bound_to Gamma x T₂ →
  T₁ = T₂.
Proof.
  destruct T₁; destruct T₂; intros H₁ H₂; eauto;
    inversion H₁; inversion H₂; congruence.
Qed.

Lemma has_type_deterministic Gamma e (T₁ T₂ : ty) :
  has_type e Gamma T₁ → has_type e Gamma T₂ →
  T₁ = T₂.
Proof.
  destruct T₁; destruct T₂; intros H₁ H₂; eauto;
    inversion H₁; inversion H₂; subst; eauto; try congruence;
  inversion H₇; subst;
    eapply bind_deterministic; eauto.
Qed.

Ltac solve_det :=
  match goal with
  | [ H₁ : bound_to _ _ ?T₁ ,
      H₂ : bound_to _ _ ?T₂ ⊢ _ ] ⇒
    assert (T₁ = T₂) by (eapply bind_deterministic; eauto)
  | [ H₁ : has_type _ _ ?T₁ ,
      H₂ : has_type _ _ ?T₂ ⊢ _ ] ⇒
    assert (T₁ = T₂) by (eapply bind_deterministic; eauto)
  end.
```

이제 타이핑 관계에 대한 무식하게 밀어붙이는 결정 절차(간단한 타입 검사기나 다름없는 것)를 보입니다.

```coq (links := 54)
#[export] Instance dec_well_typed_com (Gamma : context) (c : com)
  : Dec (well_typed_com Gamma c).
Proof with eauto.
  constructor. unfold ssrbool.decidable.
  induction c; solve_sum.
  - destruct (dec_bound_to Gamma i TNat); destruct dec;
    destruct (dec_has_type e Gamma TNat); destruct dec;
    destruct (dec_bound_to Gamma i TBool); destruct dec;
    destruct (dec_has_type e Gamma TBool); destruct dec; solve_sum;
    try solve_det; try congruence;
    right; intro Contra; inversion Contra; subst; clear Contra;
    try solve_det; try congruence;
    destruct T; eauto.
  - destruct IHc1; destruct IHc2; subst; eauto; solve_sum.
  - destruct IHc1; destruct IHc2; subst; eauto; solve_sum.
    destruct (dec_has_type e Gamma TBool); destruct dec; solve_sum.
  - destruct IHc;
    destruct (dec_has_type e Gamma TBool); destruct dec; solve_sum.
Qed.
```

### 연습문제: 별 4개, 표준 (arbitrary\_well\_typed\_com)
%%%
tag := "TImp-lab96"
number := false
%%%

어떤 문맥 `Gamma`가 주어졌을 때 타입이 올바른 프로그램을 위한 생성기와 축소기를 작성하세요. 적절한 정상 여부 검사를 몇 가지 작성하고 기대한 결과가 나오는지 확인하세요.

```coq
(* 여기를 채우세요 *)
☐
```

TImp 테스팅 여정을 마무리하기 위해, 상태가 주어졌을 때 명령을 평가하는 (버그가 있는??) 함수를 소개합니다. 종료를 보장하려고 "연료" 매개변수를 넣었습니다. 연료가 0이 되면 `OutOfGas`를 반환하는데, 이는 계속 평가했다면 평가가 성공했을지, 실패했을지, 발산했을지 확실히 알 수 없다는 뜻입니다.

```coq (links := 55)
Inductive result :=
| Success : state → result
| Fail : result
| OutOfGas : result.

Fixpoint ceval (fuel : nat) (st : state) (c : com) : result :=
  match fuel with
  | O ⇒ OutOfGas
  | S fuel' ⇒
    match c with
    | SKIP ⇒
        Success st
    | x ::= e ⇒
        match eval st e with
        | Some v ⇒ Success (map_set st x v)
        | _ ⇒ Fail
        end
    | c₁ ;;; c₂ ⇒
        match ceval fuel' st c₁ with
        | Success st' ⇒  ceval fuel' st' c₂
        | _ ⇒ Fail
        end
    | TEST b THEN c₁ ELSE c₂ FI ⇒
      match eval st b with
      | Some (VBool b) ⇒
        ceval fuel' st (if b then c₁ else c₂)
      | _ ⇒ Fail
      end
    | WHILE b DO c END ⇒
      match eval st b with
      | Some (VBool b') ⇒
        if b'
          then ceval fuel' st (c ;;; WHILE b DO c END)
          else Success st
      | _ ⇒ Fail
      end
    end
  end.

Definition isFail r :=
  match r with
  | Fail ⇒ true
  | _ ⇒ false
  end.
```

_타입 건전성_: 타입이 올바른 명령은 결코 실패하지 않습니다.

```coq (links := 56)
Conjecture well_typed_state_never_stuck :
  ∀ Gamma st, well_typed_state Gamma st →
  ∀ c, well_typed_com Gamma c →
  ∀ fuel, isFail (ceval fuel st c) = false.
```

### 연습문제: 별 4개, 표준 (well\_typed\_state\_never\_stuck)
%%%
tag := "TImp-lab97"
number := false
%%%

위 속성에 대한 검사기를 작성하고, 버그를 찾아서 고치세요.

```coq
(* 여기를 채우세요 *)
```

### 연습문제: 별 4개, 표준 (ty\_eq\_polymorphic)
%%%
tag := "TImp-lab98"
number := false
%%%

`has_type` 관계에서는 산술식 사이의 동등성 검사만 허용했습니다. 불리언 사이의 동등성 검사를 허용하는 타이핑 규칙을 하나 추가하세요.

```coq
| Ty_Eq : ∀ Gamma e₁ e₂,
    Gamma |⊢ e₁ \IN TBool → Gamma |⊢ e₂ \IN TBool →
    Gamma |⊢ EEq e₁ e₂ \IN TBool
```

평가 관계도 불리언 값을 비교하도록 갱신하는 것을 잊지 마세요. 그에 맞게 생성기와 축소기도 갱신해서, 위의 버그 있는 속성들에 대한 반례를 찾으세요.

힌트: 축소기를 갱신할 때는 같은지 비교하는 두 식의 타입을 알아내야 합니다. `has_type`의 `Dec` 인스턴스가 유용할 것입니다.

# 자동화 (다시 보기)
%%%
tag := "TImp-lab99"
file := "Automation-Revisited"
number := false
%%%

QuickChick은 아주 활발하게 개발되고 있습니다. 우리가 그리는 모습은, 완전한 사용자 정의 가능성은 그대로 유지하면서 테스팅의 지루한 부분 대부분을 QuickChick이 자동화하는 것입니다.

이 사례 연구를 마무리하며, 지금 QuickChick이 할 수 있는 몇 가지를 간단히 시연해 보겠습니다.

`has_type_value` 속성과 그에 해당하는 생성기를 떠올려 봅시다.

```coq
Inductive has_type_value : value → ty → Prop :=
  | TyVNat  : ∀ n, has_type_value (VNat  n) TNat
  | TyVBool : ∀ b, has_type_value (VBool b) TBool.

Definition gen_typed_value (T : ty) : G value :=
  match T with
  | TNat  ⇒ n <- arbitrary;; ret (VNat n)
  | TBool ⇒ b <- arbitrary;; ret (VBool b)
  end.
```

QuickChick에는 이런 생성기, 즉 귀납적으로 정의된 속성을 만족하는 자료 구조를 위한 생성기를 _자동으로_ 만들어 내는 유도 메커니즘이 들어 있습니다!

```coq
QCDerive ArbitrarySizedSuchThat for (fun v ⇒ has_type_value v T).
```

===> GenSizedSuchThathas\_type\_value is defined.

(이름을 조금 바꾸고 형식을 다시 맞춘 뒤) 무엇이 생성되는지 자세히 살펴봅시다.

```coq
Print GenSizedSuchThathas_type_value.
```

```
     ===>
       GenSizedSuchThathas_type_value = fun T : ty =>
       {| arbitrarySizeST :=
          let fix aux_arb (size0 : nat) (T : ty) {struct size0}
                : G (option value) :=
            match size0 with
            | 0 => backtrack [(1, match T with
                                  | TBool => ret None
                                  | TNat => n <- arbitrary;;
                                            ret (Some (VNat n))
                                  end)
                             ;(1, match T with
                                  | TBool => b <- arbitrary;;
                                             ret (Some (VBool b)))
                                  | TNat => ret None
                                  end)]
            | S _ => backtrack [(1, match T with
                                    | TBool => ret None
                                    | TNat => n <- arbitrary;;
                                              ret (Some (VNat n))
                                    end)
                               ;(1, match T with
                                    | TBool => b <- arbitrary;;
                                               ret (Some (VBool b)))
                                    | TNat => ret None
                                    end)]
            end in
            fun size0 : nat => aux_arb size0 T |}

       : forall T : ty,
           GenSizedSuchThat value
               (fun v => has_type_value v T)
```

`gen_typed_value` 생성기보다 꽤 장황한 버전이지만, 최종 결과는 사실 정확히 같은 분포입니다!

게다가 QuickChick은 DecOpt 인스턴스와 그 정확성 증명까지 자동으로 유도할 수 있습니다!

```coq
QCDerive DecOpt for (has_type_value v T).

Print DecOpthas_type_value.

(* 이것이 어떻게 가능한지 더 알고 싶다면 PLDI
'22 논문 Computing Correctly with Inductive Relations를 보세요 *)
```

## 생성을 위한 타입클래스 (더 알아보기)
%%%
tag := "TImp-lab100"
number := false
%%%

QuickChick은 술어를 만족하는 데이터의 생성을 자동화하기 위한 타입클래스를 제공합니다.

```coq (links := 57)
Module GenSTPlayground.
```

크기를 받는 변형,...

```coq (links := 58)
Class GenSizedSuchThat (A : Type) (P : A → Prop) :=
  { arbitrarySizeST : nat → G (option A) }.
```

...크기를 받지 않는 변형,...

```coq (links := 59)
Class GenSuchThat (A : Type) (P : A → Prop) :=
  { arbitraryST : G (option A) }.
```

...편리한 표기법,...

```coq
(*
Notation "'genST' x" := (@arbitraryST _ x _) (at level 70).
 *)
```

...그리고 둘 사이의 강제 변환입니다.

```coq (links := 60)
#[export] Instance GenSuchThatOfBounded (A : Type) (P : A → Prop)
         (H : GenSizedSuchThat A P)
  : GenSuchThat A P :=
  { arbitraryST := sized arbitrarySizeST }.

End GenSTPlayground.
```

## "SuchThat" 타입클래스 사용하기
%%%
tag := "TImp-lab101"
number := false
%%%

이제 QuickChick은 타입클래스 해소 메커니즘을 활용(하다 못해 남용)해서 약간의 흑마법을 부릴 수 있습니다.

```coq (links := 61)
Conjecture conditional_prop_example :
  ∀ (x y : nat), x = y → x = y.

(* QuickChick conditional_prop_example. *)
```

```
  ==>
    QuickChecking conditional_prop_example
    +++ Passed 10000 tests (0 discards)
```

"0 discards"에 주목하세요. 이는 QuickChick이 `x` `=` `y`를 만족하는 `x`와 `y`를 만들어 내는 생성기를 쓰고 있다는 뜻입니다!

# 감사의 글
%%%
tag := "TImp-lab102"
file := "Acknowledgements"
number := false
%%%

이 자료의 첫 버전은 Nicolas Koh와 함께 개발했습니다.

```coq
(* 2026-08-24 10:31 *)
```

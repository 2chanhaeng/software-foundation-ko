// TImp: Case Study: 타입이 있는 명령형 언어: 이 판의 몫. 본문은 /common/qc/timp.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/qc/timp.typ": timp
#show: chapter
#let linked = link-table(read("timp.links.tsv"))

#let ids = (
  "TImp": <qc-TImp>,
  "식별자, 타입, 문맥": <qc-TImp-lab77>,
  "식별자": <qc-TImp-lab78>,
  "타입": <qc-TImp-lab80>,
  "리스트 기반 맵": <qc-TImp-lab81>,
  "bound_to 결정하기 (선택 사항)": <qc-TImp-lab82>,
  "문맥": <qc-TImp-lab83>,
  "식": <qc-TImp-lab84>,
  "타입이 있는 식": <qc-TImp-lab85>,
  "타입이 있는 식 생성하기": <qc-TImp-lab87>,
  "값과 상태": <qc-TImp-lab88>,
  "값": <qc-TImp-lab89>,
  "상태": <qc-TImp-lab90>,
  "평가": <qc-TImp-lab91>,
  "식의 축소": <qc-TImp-lab92>,
  "다시 건전성으로": <qc-TImp-lab93>,
  "타입이 올바른 프로그램": <qc-TImp-lab94>,
  "타입이 올바름에 대한 결정 가능 인스턴스": <qc-TImp-lab95>,
  "자동화 (다시 보기)": <qc-TImp-lab99>,
  "생성을 위한 타입클래스 (더 알아보기)": <qc-TImp-lab100>,
  "\"SuchThat\" 타입클래스 사용하기": <qc-TImp-lab101>,
  "감사의 글": <qc-TImp-lab102>,
  "QC": <qc-QC>,
)

#let parts = (
  // TImp
  "TImp 1": [
앞 장에서 QuickChick의 기초를 다루었으니, 이제 좀 더 현실적인 사례 연구로 뛰어들 준비가 되었습니다. 바로 _Logical Foundations_에서 소개한 간단한 명령형 언어 Imp에 타입을 붙인 변형입니다.
],
  // 식별자, 타입, 문맥
  // 식별자
  "id": linked(1)[```coq
Inductive id :=
|  Id : nat → id.
```],
  "max_elt": linked(2)[```coq
Fixpoint max_elt (al:list id) : nat :=
  match al with
  | nil ⇒ 0
  | (Id n')::al' ⇒ max n' (max_elt al')
  end.

Definition fresh (al:list id) : id :=
  Id (S (max_elt al)).
```],
  "식별자 1": [
동등성을 검사하는 방법도 필요한데, 이는 표준 `dec_eq` 택틱으로 유도할 수 있습니다.
],
  "eq_id_dec": linked(3)[```coq
#[export] Instance eq_id_dec (x₁ x₂ : id) : Dec (x₁ = x₂).
Proof. dec_eq. Defined.
```],
  "show_id": linked(4)[```coq
#[export] Instance show_id : Show id :=
  { show x := let '(Id n) := x in show n }.
```],
  "식별자 2": [
TImp의 식별자를 생성할 때 그냥 임의의 자연수를 생성하지는 않겠습니다. 대개는 식별자들의 집합을 생성하거나, 그런 집합에서 식별자 하나를 골라야 할 것이기 때문입니다. 집합을 리스트로 표현한다면, 전자는 빈 리스트에서 시작해 새로운 `nat`을 `n`개 생성하는 재귀 함수로 할 수 있습니다. 후자를 위해서는 QuickChick의 `elems_` 조합기가 있습니다.
],
  "get_fresh_ids": linked(5)[```coq
Fixpoint get_fresh_ids n l :=
  match n with
  | 0 ⇒ l
  | S n' ⇒ get_fresh_ids n' ((fresh l) :: l)
  end.
```],
  "연습문제 genId": body => [
==== 연습문제: 별 2개, 표준 (genId) <qc-TImp-lab79>

#body
],
  "식별자 3": ```coq
(* 여기를 채우세요 *)
☐
```,
  "식별자 4": [
id를 어떻게 축소할지(`shrink` `id`)의 문제가 남아 있습니다. 이 질문에는 이 장 뒷부분에서 `id`를 사용할 때 답하겠습니다. 지금은 `Shrink` 인스턴스를 아무 일도 하지 않는 것으로 둡시다.
],
  "shrinkId": linked(6)[```coq
#[export] Instance shrinkId : Shrink id :=
  { shrink x := [] }.
```],
  // 타입
  "ty": linked(7)[```coq
Inductive ty := TBool | TNat.
```],
  "타입 1": [
QC.v에서는 이런 생성기를 손으로 작성하는 방법을 보았습니다. 하지만 (`ty`, `nat`, `list`, `tree` 등과 같은) 단순한 귀납 타입에 대해서는 이 과정을 대부분 자동화할 수 있다는 것도 보았습니다. QuickChick은 이런 인스턴스를 유도하는 최상위 vernacular 명령을 제공합니다.
],
  "타입 2": linked(8)[```coq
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
```],
  "타입 3": [
결정 가능한 동등성 인스턴스는 아직 QuickChick이 완전히 자동으로 유도해 주지 않습니다. 하지만 써야 하는 상용구 코드는 대체로 간단합니다. 앞 장들에서 보았듯이 `Dec`은 ssreflect의 `decidable`을 감싼 타입클래스이고, `dec_eq` 택틱을 써서 이 과정을 자동화할 수 있습니다.
],
  "eq_dec_ty": linked(9)[```coq
#[export] Instance eq_dec_ty (x y : ty) : Dec (x = y).
Proof. dec_eq. Defined.
```],
  // 리스트 기반 맵
  "리스트 기반 맵 1": [
타이핑 환경을 (그리고 나중에는 상태를) 인코딩하려면 식별자에서 값으로 가는 맵이 필요합니다. 그런데 _Software Foundations_ 판 Imp의 함수 기반 표현은 테스팅에 잘 맞지 않습니다. 맵의 정의역에 접근하고, 그 위로 폴드하고, 동등성을 검사할 수 있어야 하는데, 이런 것들은 모두 Rocq 함수에 대해서는 정의하기 번거롭습니다. 그래서 `id`를 키로 쓰는 간단한 리스트 기반 맵 표현을 도입합니다.
],
  "Map": linked(10)[```coq
Definition Map A := list (id × A).
```],
  "map_empty": linked(11)[```coq
Definition map_empty {A} : Map A := [].
```],
  "map_get": linked(12)[```coq
Fixpoint map_get {A} (m : Map A) x : option A :=
  match m with
  | [] ⇒ None
  | (k, v) :: m' ⇒ if x = k ? then Some v else map_get m' x
  end.
```],
  "map_set": linked(13)[```coq
Definition map_set {A} (m:Map A) (x:id) (v:A) : Map A := (x, v) :: m.
```],
  "map_dom": linked(14)[```coq
Fixpoint map_dom {A} (m:Map A) : list id :=
  match m with
  | [] ⇒ []
  | (k', v) :: m' ⇒ k' :: map_dom m'
  end.
```],
  "bound_to": linked(15)[```coq
Inductive bound_to {A} : Map A → id → A → Prop :=
  | Bind : ∀ x m a, map_get m x = Some a → bound_to m x a.
```],
  // bound_to 결정하기 (선택 사항)
  "bound_to 결정하기 (선택 사항) 1": [
이제 주어진 `m`, `x`, `a`의 배치에 대해 `bound_to` `m` `x` `a`가 성립하는지 결정할 수 있습니다. 처음 읽을 때는 이어지는 몇 문단(`Context` 소절이 시작되기 전까지)을 건너뛰어도 좋습니다. 이 문단들은 이런 인스턴스의 증명을 부분적으로 자동화하는 방법을 다룹니다.
],
  "dec_bound_to": linked(16)[```coq
#[export] Instance dec_bound_to {A : Type} Gamma x (T : A)
         `{D : ∀ (x y : A), Dec (x = y)}
          : Dec (bound_to Gamma x T).
Proof.
  constructor. unfold ssrbool.decidable.
  destruct (map_get Gamma x) eqn:Get.
```],
  "bound_to 결정하기 (선택 사항) 2": [
`decidable`을 펼치고 `map_get` `Gamma` `x`를 destruct 하고 나면 하위 목표가 두 개 남습니다. 첫 번째에서는 `map_get` `Gamma` `x` `=` `Some` `a`임을 알고 있고, 사실상 `map_get` `Gamma` `x` `=` `Some` `T`인지 아닌지를 결정하고 싶습니다. 즉 `a` `=` `T`인지를 결정해야 합니다. 다행히 가설 `D`를 써서 이를 결정할 수 있습니다.
],
  "bound_to 결정하기 (선택 사항) 3": ```coq
  - destruct (D a T) as [[Eq | NEq]]; subst.
```,
  "bound_to 결정하기 (선택 사항) 4": [
이 시점에서 첫 번째 목표는 constructor를 써서 곧바로 긍정적으로 결정할 수 있습니다.
],
  "bound_to 결정하기 (선택 사항) 5": ```coq
    + left. constructor. auto.
```,
  "bound_to 결정하기 (선택 사항) 6": ```coq
    + right; intro Contra; inversion Contra; subst; clear Contra.
      congruence.
```,
  "bound_to 결정하기 (선택 사항) 7": [
이 두 택틱 패턴은 자명하지 않은 `Dec` 인스턴스에서 아주 흔하게 나옵니다. LTac을 써서 조금 자동화해 둘 만합니다.
],
  "bound_to 결정하기 (선택 사항) 8": ```coq
Abort.
```,
  "bound_to 결정하기 (선택 사항) 9": [
많은 경우 생성자 적용만으로 어떤 성질을 곧바로 긍정적으로 결정할 수 있습니다. 이를 담은 것이 `solve_left`입니다.
],
  "solve_left": ```coq
Ltac solve_left  := try solve [left; econstructor; eauto].
```,
  "bound_to 결정하기 (선택 사항) 10": [
또 많은 경우, 성질을 가정하고 inversion을 한 뒤 `congruence`를 쓰면 그 성질이 성립_하지 않음_을 곧바로 결정할 수 있습니다.
],
  "solve_right": ```coq
Ltac solve_right :=
  let Contra := fresh "Contra" in
  try solve [right; intro Contra; inversion Contra; subst;
             clear Contra; eauto; congruence].
```,
  "bound_to 결정하기 (선택 사항) 11": [
두 가지를 하나의 택틱으로 묶습니다. `try` `solve` 덕분에 이 택틱은 목표를 풀지 못하면 아무 일도 하지 않습니다.
],
  "solve_sum": ```coq
Ltac solve_sum := solve_left; solve_right.
```,
  "bound_to 결정하기 (선택 사항) 12": [
이제 `Dec` 인스턴스를 꽤 간결하게 증명할 수 있습니다.
],
  "bound_to 결정하기 (선택 사항) 13": linked(17)[```coq
#[export] Instance dec_bound_to {A : Type} Gamma x (T : A)
         `{D : ∀ (x y : A), Dec (x = y)}
  : Dec (bound_to Gamma x T).
Proof.
  constructor. unfold ssrbool.decidable.
  destruct (map_get Gamma x) eqn:Get; solve_sum.
  destruct (D a T) as [[Eq | NEq]]; subst; solve_sum.
Defined.
```],
  // 문맥
  "context": linked(18)[```coq
Definition context := Map ty.
```],
  "문맥 1": [
걸러 낸 리스트가 비어 있을 수 있으므로 `option`을 반환하며, `oneOf_`의 기본 원소로는 `ret` `None`을 씁니다.
],
  "gen_typed_id_from_context": linked(19)[```coq
Definition gen_typed_id_from_context (Gamma : context) (T : ty)
            : G (option id) :=
  oneOf_ (ret None)
         (List.map (fun '(x,T') ⇒ ret (Some x))
                   (List.filter (fun '(x,T') ⇒ T = T'?) Gamma)).
```],
  "gen_context": linked(20)[```coq
Definition gen_context (n : nat) : G context :=
  let domain := get_fresh_ids n [] in
  range <- vectorOf n arbitrary ;;
  ret (List.combine domain range).
```],
  // 식
  "exp": linked(21)[```coq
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
```],
  "식 1": [
식을 출력하기 위해 `Show` 인스턴스를 유도합니다.
],
  "식 2": ```coq
QCDerive Show for exp.
```,
  // 타입이 있는 식
  "has_type": linked(22)[```coq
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
```],
  "타입이 있는 식 1": [
이번에도 TImp의 타이핑 관계에 대한 결정 가능 인스턴스가 필요합니다. 구체적인 증명 내용에 관심이 없다면 다음 연습문제로 건너뛰어도 됩니다. 아니면 이 장 뒷부분에서 이런 인스턴스를 자동으로 유도하는 방법에 대해 읽어 보세요!
],
  "타입이 있는 식 2": [
이 증명에는 자동화가 조금 더 필요합니다. 다음과 같은 꼴의 가설이 많이 생길 것입니다.
],
  "타입이 있는 식 3": ```coq
IH : ∀ (T : ty) (Gamma : context),
       ssrbool.decidable (Gamma |⊢ e₁ \IN T)
```,
  "타입이 있는 식 4": [
무식하게 밀어붙이는 방식으로, 이런 `IH`를 `TNat`과 `TBool` 모두로 인스턴스화하고 destruct 한 다음 `solve_sum`을 호출합니다.
],
  "타입이 있는 식 5": [
`pose` `proof` 택틱은 문맥에 새 가설을 도입하고, `clear` `IH`는 그 가설을 없애서 같은 인스턴스화를 반복해서 시도하지 않도록 합니다.
],
  "solve_inductives": linked(23)[```coq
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
```],
  "타입이 있는 식 6": [
TImp의 타이핑은 결정 가능합니다. 식 `e`, 문맥 `Gamma`, 타입 `T`가 주어지면 `has_type` `Gamma` `e` `T`가 성립하는지 결정할 수 있습니다.
],
  "dec_has_type": linked(24)[```coq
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
```],
  "연습문제 arbitraryExp": body => [
==== 연습문제: 별 3개, 표준 (arbitraryExp) <qc-TImp-lab86>

#body
],
  "타입이 있는 식 7": [
식에 대한 `Arbitrary`를 유도하세요. 이것이 _타입이 올바른_ 식을 얼마나 잘 생성하는지 보기 위해, 어떤 식이 타입이 올바르다는 사전 조건을 가지면서 (자명하게) 항상 참인 조건부 속성 `cond_prop`을 작성하세요. 그 속성을 다음과 같이 검사해 보세요.
],
  "타입이 있는 식 8": ```coq
QuickChickWith (updMaxSize stdArgs 3) cond_prop.
```,
  "타입이 있는 식 9": [
이 관용구는 모든 생성기의 최대 크기 매개변수를 기본값(10 정도의 더 큰 값) 대신 `3`으로 설정합니다. 예제를 생성할 때 QuickChick은 크기 0에서 시작해 최대 크기에 도달할 때까지 크기를 점차 늘린 다음, 처음부터 다시 시작합니다. 크기 상한을 바꾸면 어떤 일이 일어나나요?
],
  "타입이 있는 식 10": ```coq
(* 여기를 채우세요 *)
☐
```,
  // 타입이 있는 식 생성하기
  "타입이 있는 식 생성하기 1": [
조건부 생성기는 흔히 `option`을 반환해서, 내부에서 잘못된 선택을 했을 때 실패할 수 있도록 합니다. 예를 들어 `TNat` 타입의 식을 생성하려는데 변수를 생성하는 쪽을 택했다면, (문맥이 비어 있거나 불리언만 바인딩하고 있는 경우) 생성을 끝마치지 못할 수도 있습니다.
],
  "타입이 있는 식 생성하기 2": [
`G` `(option` `...)` 꼴의 타입을 가진 생성기 두 개를 연결하려면, 첫 번째 생성기를 실행하고 그 결과에 대해 매칭한 뒤, 결과가 `Some`이면 두 번째 생성기를 적용해야 합니다.
],
  "bindGenOpt": linked(25)[```coq
Definition bindGenOpt {A B : Type}
             (gma : G (option A)) (k : A → G (option B))
           : G (option B) :=
  ma <- gma ;;
  match ma with
  | Some a ⇒ k a
  | None ⇒ ret None
  end.
```],
  "타입이 있는 식 생성하기 3": [
이 패턴은 꽤 흔해서, QuickChick은 이중 화살표를 쓰는 명시적인 모나드 표기법을 도입합니다. 이 표기법은 명시적으로 임포트해야 합니다.
],
  "타입이 있는 식 생성하기 4": ```coq
Import BindOptNotation.
```,
  "타입이 있는 식 생성하기 5": linked(26)[```coq
Module TypePlayground1.

Inductive has_type : context → exp → ty → Prop :=
  | Ty_Var : ∀ x T Gamma,
      bound_to Gamma x T → has_type Gamma (EVar x) T.

End TypePlayground1.
```],
  "gen_typed_evar": linked(27)[```coq
Definition gen_typed_evar (Gamma : context) (T : ty) : G (option exp) :=
  x <-- gen_typed_id_from_context Gamma T;;
  ret (Some (EVar x)).
```],
  "타입이 있는 식 생성하기 6": [
(이것은 `GOpt` 모나드의 `ret`임에 유의하세요.)
],
  "타입이 있는 식 생성하기 7": linked(28)[```coq
Module TypePlayground2.

Inductive has_type : context → exp → ty → Prop :=
| Ty_Var : ∀ x T Gamma,
    bound_to Gamma x T → has_type Gamma (EVar x) T
| Ty_Num : ∀ Gamma n,
    has_type Gamma  (ENum n) TNat
| Ty_True : ∀ Gamma, has_type Gamma ETrue TBool
| Ty_False : ∀ Gamma, has_type Gamma EFalse TBool.

End TypePlayground2.
```],
  "base'": linked(29)[```coq
Definition base' Gamma T : list (G (option exp)) :=
      gen_typed_evar Gamma T ::
      match T with
      | TNat  ⇒ [ n <- arbitrary;; ret (Some (ENum n))]
      | TBool ⇒ [ ret (Some ETrue) ; ret (Some EFalse) ]
      end.
```],
  "타입이 있는 식 생성하기 8": [
이제 (옵션) 생성기들의 리스트에서 생성기 하나로 넘어가야 합니다. (균등하게 고르는) `oneOf` 조합기나 (가중치를 붙이는) `freq` 조합기를 써서 그렇게 할 수도 있습니다.
],
  "타입이 있는 식 생성하기 9": [
대신 `backtrack`이라는 새 조합기를 도입합니다.
],
  "타입이 있는 식 생성하기 10": ```coq
backtrack : list (nat × GOpt ?A) → GOpt ?A
```,
  "타입이 있는 식 생성하기 11": [
`freq`와 마찬가지로 `backtrack`은 입력 가중치에 따라 생성기 하나를 고릅니다. `freq`와 달리, 고른 생성기가 실패하면(즉 `None`을 내놓으면) `backtrack`은 그 생성기를 버리고 다른 것을 골라, 하나가 성공하거나 모든 가능성이 바닥날 때까지 계속합니다. 그러면 기저 경우 생성기는 다음과 같이 쓸 수 있습니다.
],
  "base": linked(30)[```coq
Definition base Gamma T :=
      (2, gen_typed_evar Gamma T) ::
      match T with
      | TNat  ⇒ [ (2, n <- arbitrary;; ret (Some (ENum n)))]
      | TBool ⇒ [ (1, ret (Some ETrue))
                 ; (1, ret (Some EFalse)) ]
      end.

Definition gen_has_type_2 Gamma T := backtrack (base Gamma T).
```],
  "타입이 있는 식 생성하기 12": linked(31)[```coq
Module TypePlayground3.

Inductive has_type : context → exp → ty → Prop :=
 | Ty_Var : ∀ x T Gamma,
     bound_to Gamma x T → has_type Gamma (EVar x) T
 | Ty_Plus : ∀ Gamma e₁ e₂,
    has_type Gamma e₁ TNat → has_type Gamma e₂ TNat →
    has_type Gamma (EPlus e₁ e₂) TNat.

End TypePlayground3.
```],
  "gen_has_type_3": linked(32)[```coq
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
```],
  "gen_exp_typed_sized": linked(33)[```coq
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
```],
  "타입이 있는 식 생성하기 13": [
이런 속성은 `forAll`을 써서 인코딩할 수 있습니다.
],
  "gen_typed_has_type": linked(34)[```coq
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
```],
  // 값과 상태
  // 값
  "값 1": [
_Logical Foundations_의 원래 Imp 언어에서는 변수가 자연수 값만 가졌으므로, 상태는 식별자에서 `nat`으로 가는 맵일 뿐이었습니다. 이제 이를 확장해 불리언도 포함하고 싶으므로, 둘을 모두 포함하는 `value` 타입이 필요합니다.
],
  "value": linked(35)[```coq
Inductive value := VNat : nat → value | VBool : bool → value.

QCDerive Show for value.
```],
  "값 2": [
값에 대한 타이핑 관계와 그 Dec 인스턴스, 그리고 주어진 타입의 값을 만드는 생성기도 빠르게 정의할 수 있습니다.
],
  "has_type_value": linked(36)[```coq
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
```],
  // 상태
  "state": linked(37)[```coq
Definition state := Map value.
```],
  "well_typed_state": linked(38)[```coq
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
```],
  "상태 1": [
문맥 `Gamma`가 주어졌을 때 타입이 올바른 상태를 위한 생성기를 작성하려면 QuickChick 조합기 `sequenceGen` `:` `list` `(G` `A)` `→` `G` `(list` `A)`를 씁니다. 이 조합기는 생성기의 리스트를 받아 리스트를 위한 생성기를 만들어 냅니다.
],
  "상태 2": [
문맥을 따라 순회하며(`map`) 각 쌍 `(x,T)`에 대해 알맞은 타입의 임의의 값을 만들어 내기만 하면 됩니다. 그러면 `sequenceGen` 조합기가 그 생성기들을 모두 차례로 연결해, 타입이 올바른 상태를 위한 생성기를 만들어 냅니다.
],
  "gen_well_typed_state": linked(39)[```coq
Definition gen_well_typed_state (Gamma : context) : G state :=
  sequenceGen (List.map (fun '(x, T) ⇒
                           v <- gen_typed_value T;;
                           ret (x, v)) Gamma).
```],
  // 평가
  "eval": linked(40)[```coq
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
```],
  "평가 1": [
QuickChick을 써서 이런 _변이_를 집어넣고 자동으로 검사받는 방법은 뒤의 장(#link(<qc-QuickChickTool>)[QuickChickTool])에서 보겠습니다.
],
  "isNone": linked(41)[```coq
Definition isNone {A : Type} (m : option A) :=
  match m with
  | None ⇒ true
  | Some _ ⇒ false
  end.

Conjecture expression_soundness : ∀ Gamma st e T,
    well_typed_state Gamma st →  Gamma |⊢ e \IN T →
    isNone (eval st e) = false.
```],
  "평가 2": [
이 속성을 테스트하기 위해 알맞은 검사기를 만듭니다.
],
  "expression_soundness_exec": linked(42)[```coq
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
```],
  "평가 3": ```
     ===>
       QuickChecking expression_soundness_exec
       [(1,TNat), (2,TNat), (3,TBool), (4,TNat)]
       [(1,VNat 0), (2,VNat 0), (3,VBool true), (4,VNat 0)]
       TBool
       Some EAnd (EAnd (EEq (EVar 4) (EVar 1)) (EEq (ENum 0) (EVar 4))) EFalse
       *** Failed after 8 tests and 0 shrinks. (0 discards)
```,
  // 식의 축소
  "expression_soundness_exec_firstshrink": linked(43)[```coq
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
```],
  "식의 축소 1": ```
     ===>
       QuickChecking expression_soundness_exec_firsttry
       [(1,TBool), (2,TNat), (3,TBool), (4,TBool)]
       [(1,VBool false), (2,VNat 0), (3,VBool true), (4,VBool false)]
       TBool
       Some EAnd (ENum 0) ETrue
       *** Failed after 28 tests and 7 shrinks. (0 discards)
```,
  "식의 축소 2": [
식이 타입이 잘못된 무언가로 축소되어 버렸습니다! 이 식 때문에 검사기가 실패하므로, QuickChick은 이것을 성공적인 축소로 봅니다. 실제로는 우리 생성기가 만들어 낼 수 없는 식이고 사전 조건도 만족하지 않는데도 말이지요! 한 가지 해결책은 Checker 안에서 사전 조건을 검사해 축소 결과를 걸러 내는 것입니다. 하지만 그렇게 하면 비효율적입니다.
],
  "shrink_base": linked(44)[```coq
Definition shrink_base (e : exp) : list exp :=
  match e with
  | ENum n ⇒ map ENum (shrink n)
  | ETrue ⇒ []
  | EFalse ⇒ [ETrue]
  | _ ⇒ []
  end.
```],
  "shrink_evar": linked(45)[```coq
Definition shrink_evar (T : ty) (e : exp) : list exp :=
  match e with
  | EVar x ⇒
    match T with
    | TNat ⇒ [ENum 0]
    | TBool ⇒ [ETrue ; EFalse]
    end
  | _ ⇒ []
  end.
```],
  "shrink_rec": linked(46)[```coq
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
```],
  "shrink_exp_typed": linked(47)[```coq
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
```],
  "shrink_typed_has_type": linked(48)[```coq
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
```],
  // 다시 건전성으로
  "다시 건전성으로 1": [
축소기를 옵션 식으로 끌어올리기 위해 QuickChick은 다음 함수를 제공합니다.
],
  "lift_shrink": linked(49)[```coq
Definition lift_shrink {A}
              (shr : A → list A) (m : option A)
           : list (option A) :=
  match m with
  | Some x ⇒ List.map Some (shr x)
  | _ ⇒ []
  end.
```],
  "expression_soundness_exec'": linked(50)[```coq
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
```],
  "다시 건전성으로 2": ```
     ===>
        QuickChecking expression_soundness_exec'
        [(1,TNat), (2,TNat), (3,TNat), (4,TBool)]
        [(1,VNat 0), (2,VNat 0), (3,VNat 0), (4,VBool false)]
        TBool
        Some EAnd ETrue ETrue
        *** Failed after 8 tests and 1 shrinks. (0 discards)
```,
  // 타입이 올바른 프로그램
  "com": linked(51)[```coq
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
```],
  "타입이 올바른 프로그램 1": [
(물론 유도된 `Show` 인스턴스는 이 표기법을 쓰지 않습니다!)
],
  "well_typed_com": linked(52)[```coq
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
```],
  // 타입이 올바름에 대한 결정 가능 인스턴스
  "타입이 올바름에 대한 결정 가능 인스턴스 1": [
보조정리 몇 개와 맞춤형 택틱 하나가 결정 가능성 증명에 도움이 됩니다\...
],
  "bind_deterministic": linked(53)[```coq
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
```],
  "dec_well_typed_com": linked(54)[```coq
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
```],
  "연습문제 arbitrary_well_typed_com": body => [
==== 연습문제: 별 4개, 표준 (arbitrary\_well\_typed\_com) <qc-TImp-lab96>

#body
],
  "타입이 올바름에 대한 결정 가능 인스턴스 2": ```coq
(* 여기를 채우세요 *)
☐
```,
  "result": linked(55)[```coq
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
```],
  "well_typed_state_never_stuck": linked(56)[```coq
Conjecture well_typed_state_never_stuck :
  ∀ Gamma st, well_typed_state Gamma st →
  ∀ c, well_typed_com Gamma c →
  ∀ fuel, isFail (ceval fuel st c) = false.
```],
  "연습문제 well_typed_state_never_stuck": body => [
==== 연습문제: 별 4개, 표준 (well\_typed\_state\_never\_stuck) <qc-TImp-lab97>

#body
],
  "타입이 올바름에 대한 결정 가능 인스턴스 3": ```coq
(* 여기를 채우세요 *)
```,
  "연습문제 ty_eq_polymorphic": body => [
==== 연습문제: 별 4개, 표준 (ty\_eq\_polymorphic) <qc-TImp-lab98>

#body
],
  "타입이 올바름에 대한 결정 가능 인스턴스 4": ```coq
| Ty_Eq : ∀ Gamma e₁ e₂,
    Gamma |⊢ e₁ \IN TBool → Gamma |⊢ e₂ \IN TBool →
    Gamma |⊢ EEq e₁ e₂ \IN TBool
```,
  // 자동화 (다시 보기)
  "자동화 (다시 보기) 1": [
QuickChick은 아주 활발하게 개발되고 있습니다. 우리가 그리는 모습은, 완전한 사용자 정의 가능성은 그대로 유지하면서 테스팅의 지루한 부분 대부분을 QuickChick이 자동화하는 것입니다.
],
  "자동화 (다시 보기) 2": [
이 사례 연구를 마무리하며, 지금 QuickChick이 할 수 있는 몇 가지를 간단히 시연해 보겠습니다.
],
  "gen_typed_value": ```coq
Inductive has_type_value : value → ty → Prop :=
  | TyVNat  : ∀ n, has_type_value (VNat  n) TNat
  | TyVBool : ∀ b, has_type_value (VBool b) TBool.

Definition gen_typed_value (T : ty) : G value :=
  match T with
  | TNat  ⇒ n <- arbitrary;; ret (VNat n)
  | TBool ⇒ b <- arbitrary;; ret (VBool b)
  end.
```,
  "자동화 (다시 보기) 3": [
QuickChick에는 이런 생성기, 즉 귀납적으로 정의된 속성을 만족하는 자료 구조를 위한 생성기를 _자동으로_ 만들어 내는 유도 메커니즘이 들어 있습니다!
],
  "자동화 (다시 보기) 4": ```coq
QCDerive ArbitrarySizedSuchThat for (fun v ⇒ has_type_value v T).
```,
  "자동화 (다시 보기) 5": [
\===> GenSizedSuchThathas\_type\_value is defined.
],
  "자동화 (다시 보기) 6": [
(이름을 조금 바꾸고 형식을 다시 맞춘 뒤) 무엇이 생성되는지 자세히 살펴봅시다.
],
  "자동화 (다시 보기) 7": ```coq
Print GenSizedSuchThathas_type_value.
```,
  "자동화 (다시 보기) 8": ```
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
```,
  "자동화 (다시 보기) 9": [
`gen_typed_value` 생성기보다 꽤 장황한 버전이지만, 최종 결과는 사실 정확히 같은 분포입니다!
],
  "자동화 (다시 보기) 10": [
게다가 QuickChick은 DecOpt 인스턴스와 그 정확성 증명까지 자동으로 유도할 수 있습니다!
],
  "자동화 (다시 보기) 11": ```coq
QCDerive DecOpt for (has_type_value v T).

Print DecOpthas_type_value.

(* 이것이 어떻게 가능한지 더 알고 싶다면 PLDI
'22 논문 Computing Correctly with Inductive Relations를 보세요 *)
```,
  // 생성을 위한 타입클래스 (더 알아보기)
  "생성을 위한 타입클래스 (더 알아보기) 1": [
QuickChick은 술어를 만족하는 데이터의 생성을 자동화하기 위한 타입클래스를 제공합니다.
],
  "생성을 위한 타입클래스 (더 알아보기) 2": linked(57)[```coq
Module GenSTPlayground.
```],
  "GenSizedSuchThat": linked(58)[```coq
Class GenSizedSuchThat (A : Type) (P : A → Prop) :=
  { arbitrarySizeST : nat → G (option A) }.
```],
  "GenSuchThat": linked(59)[```coq
Class GenSuchThat (A : Type) (P : A → Prop) :=
  { arbitraryST : G (option A) }.
```],
  "생성을 위한 타입클래스 (더 알아보기) 3": ```coq
(*
Notation "'genST' x" := (@arbitraryST _ x _) (at level 70).
 *)
```,
  "GenSuchThatOfBounded": linked(60)[```coq
#[export] Instance GenSuchThatOfBounded (A : Type) (P : A → Prop)
         (H : GenSizedSuchThat A P)
  : GenSuchThat A P :=
  { arbitraryST := sized arbitrarySizeST }.

End GenSTPlayground.
```],
  // "SuchThat" 타입클래스 사용하기
  "\"SuchThat\" 타입클래스 사용하기 1": [
이제 QuickChick은 타입클래스 해소 메커니즘을 활용(하다 못해 남용)해서 약간의 흑마법을 부릴 수 있습니다.
],
  "conditional_prop_example": linked(61)[```coq
Conjecture conditional_prop_example :
  ∀ (x y : nat), x = y → x = y.

(* QuickChick conditional_prop_example. *)
```],
  "\"SuchThat\" 타입클래스 사용하기 2": ```
  ==>
    QuickChecking conditional_prop_example
    +++ Passed 10000 tests (0 discards)
```,
  "\"SuchThat\" 타입클래스 사용하기 3": [
"0 discards"에 주목하세요. 이는 QuickChick이 `x` `=` `y`를 만족하는 `x`와 `y`를 만들어 내는 생성기를 쓰고 있다는 뜻입니다!
],
  // 감사의 글
  "감사의 글 1": ```coq
(* 2026-08-24 10:31 *)
```,
)

#timp(..side(ids, parts))

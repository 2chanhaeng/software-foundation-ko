// TImp: Case Study: 타입이 있는 명령형 언어: 이 판의 몫. 본문은 /common/qc/timp.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/qc/timp.typ": timp
#show: chapter

#let ids = (
  "TImp": <qc-TImp>,
  "식별자, 타입, 문맥": <qc-TImp--1>,
  "식별자": <qc-TImp--1-1>,
  "타입": <qc-TImp--1-2>,
  "리스트 기반 맵": <qc-TImp--1-3>,
  "bound_to 결정하기 (선택 사항)": <qc-TImp--1-4>,
  "문맥": <qc-TImp--1-5>,
  "식": <qc-TImp--2>,
  "타입이 있는 식": <qc-TImp--2-1>,
  "타입이 있는 식 생성하기": <qc-TImp--2-2>,
  "값과 상태": <qc-TImp--3>,
  "값": <qc-TImp--3-1>,
  "상태": <qc-TImp--3-2>,
  "평가": <qc-TImp--4>,
  "식의 축소": <qc-TImp--4-1>,
  "다시 건전성으로": <qc-TImp--4-2>,
  "타입이 올바른 프로그램": <qc-TImp--5>,
  "타입이 올바름에 대한 결정 가능 인스턴스": <qc-TImp--5-1>,
  "자동화 (다시 보기)": <qc-TImp--6>,
  "생성을 위한 타입클래스 (더 알아보기)": <qc-TImp--6-1>,
  "\"SuchThat\" 타입클래스 사용하기": <qc-TImp--6-2>,
  "감사의 글": <qc-TImp--7>,
  "QC": <qc-QC>,
)

#let tokens = (
  "Gamma": (body: [`Γ`], batchim: false),
  "has_type": (body: [`HasType`], batchim: true),
  "bound_to": (body: [`BoundTo`], batchim: false),
  "id": (body: [`Ident`], batchim: false),
  "identifier": (body: [`Ident`], batchim: false),
  "Dec": (body: [`Decidable`], batchim: true, rieul: true),
  "Show": (body: [`Repr`], batchim: false),
  "Gen": (body: [`Arbitrary`], batchim: false),
  "nat": (body: [`Nat`], batchim: true),
  "ty": (body: [`Ty`], batchim: false),
  "exp": (body: [`Exp`], batchim: false),
  "TNat": (body: [`Ty.nat`], batchim: true),
  "TBool": (body: [`Ty.bool`], batchim: true, rieul: true),
  "EVar": (body: [`Exp.var`], batchim: false),
  "ENum": (body: [`Exp.num`], batchim: true),
  "EPlus": (body: [`Exp.plus`], batchim: false),
  "ETrue": (body: [`Exp.tru`], batchim: false),
  "EFalse": (body: [`Exp.fls`], batchim: false),
  "EEq": (body: [`Exp.eq`], batchim: false),
  "EAnd": (body: [`Exp.and`], batchim: false),
  "Ty_Var": (body: [`HasType.var`], batchim: false),
  "Ty_Num": (body: [`HasType.num`], batchim: true),
  "Ty_True": (body: [`HasType.tru`], batchim: false),
  "Ty_False": (body: [`HasType.fls`], batchim: false),
  "Ty_Eq": (body: [`HasType.eq`], batchim: false),
  "Ty_Var3": (body: [`TypePlayground3.HasType.var`], batchim: false),
  "Ty_Plus3": (body: [`TypePlayground3.HasType.plus`], batchim: false),
  "has_type_1": (body: [`TypePlayground1.HasType`], batchim: true),
  "has_type_3": (body: [`TypePlayground3.HasType`], batchim: true),
  "has_type_value": (body: [`HasTypeValue`], batchim: false),
  "TAsgn": (body: [`WellTypedCom.asgn`], batchim: true),
  "TIf": (body: [`WellTypedCom.cond`], batchim: false),
  "TWhile": (body: [`WellTypedCom.whileDo`], batchim: false),
  "OutOfGas": (body: [`Result.outOfGas`], batchim: false),
  "None": (body: [`none`], batchim: true),
  "True": (body: [`true`], batchim: false),
  "aexp": (body: [`Aexp`], batchim: false),
  "bexp": (body: [`Bexp`], batchim: false),
  "elems_": (body: [`elems`], batchim: false),
  "get_fresh_ids": (body: [`getFreshIds`], batchim: false),
  "empty": (body: [`mapEmpty`], batchim: false),
  "get": (body: [`mapGet`], batchim: true),
  "set": (body: [`mapSet`], batchim: true),
  "dom": (body: [`mapDom`], batchim: true),
  "oneOf_": (body: [`Gen.oneOfWithDefault`], batchim: false),
  "List.combine": (body: [`List.zip`], batchim: true),
  "gen_typed_evar": (body: [`genTypedEvar`], batchim: false),
  "gen_exp_typed": (body: [`genExpTypedSized`], batchim: false),
  "gen_exp_typed_sized": (body: [`genExpTypedSized`], batchim: false),
)

#let parts = (
  // TImp
  "TImp 1": [
앞 장에서 Plausible로 속성 기반 테스팅의 기초를 다루었으니, 이제 좀 더 현실적인 사례 연구로 뛰어들 준비가 되었습니다. 바로 _Logical Foundations_의 #xlink(<lf-Imp>)[Imp] 장에서 소개한 간단한 명령형 언어 Imp에 타입을 붙인 변형입니다.
],
  // 식별자, 타입, 문맥
  // 식별자
  "id": [
```lean
namespace QC.TImp

open Plausible
open QC.QC (vectorOf elems)
```

```lean
inductive Ident where
  | id : Nat → Ident
```
],
  "max_elt": ```lean
def maxElt (al : List Ident) : Nat :=
  match al with
  | [] => 0
  | .id n' :: al' => max n' (maxElt al')

def fresh (al : List Ident) : Ident :=
  .id (maxElt al + 1)
```,
  "식별자 1": [
동등성을 검사하는 방법도 필요한데, `deriving` 명령으로 `DecidableEq` 인스턴스를 유도하면 됩니다.
],
  "eq_id_dec": ```lean
deriving instance DecidableEq for Ident
```,
  "show_id": ```lean
instance : Repr Ident where
  reprPrec x p :=
    match x with
    | .id n => reprPrec n p
```,
  "식별자 2": [
TImp의 식별자를 생성할 때 그냥 임의의 자연수를 생성하지는 않겠습니다. 대개는 식별자들의 집합을 생성하거나, 그런 집합에서 식별자 하나를 골라야 할 것이기 때문입니다. 집합을 리스트로 표현한다면, 전자는 빈 리스트에서 시작해 새로운 식별자를 `n`개 생성하는 재귀 함수로 할 수 있습니다. 후자를 위해서는 #link(<qc-QC>)[QC] 장에서 `Gen.elements`를 감싸 정의한 `elems` 조합기가 있습니다.
],
  "get_fresh_ids": ```lean
def getFreshIds (n : Nat) (l : List Ident) : List Ident :=
  match n with
  | 0 => l
  | n' + 1 => getFreshIds n' (fresh l :: l)
```,
  "연습문제 genId": body => exercise(stars: 2, name: "genId", body),
  "식별자 3": ```lean
--  여기를 채우세요
```,
  "식별자 4": [
`Ident`를 어떻게 축소할지(`Shrinkable.shrink`)의 문제가 남아 있습니다. 이 질문에는 이 장 뒷부분에서 `Ident`를 사용할 때 답하겠습니다. 지금은 `Shrinkable` 인스턴스를 아무 일도 하지 않는 것으로 둡시다.
],
  "shrinkId": ```lean
instance : Shrinkable Ident where
  shrink _ := []
```,
  // 타입
  "ty": ```lean
inductive Ty where
  | bool | nat
```,
  "타입 1": [
#link(<qc-QC>)[QC] 장에서는 이런 생성기를 손으로 작성하는 방법을 보았습니다. 하지만 (`Ty`, `Nat`, `List`, `Tree` 등과 같은) 단순한 귀납 타입에 대해서는 이 과정을 대부분 자동화할 수 있다는 것도 보았습니다. Plausible은 `deriving` 명령으로 `Arbitrary`와 `Shrinkable` 인스턴스를 유도해 줍니다. `Arbitrary`를 유도하면 크기를 받는 `ArbitraryFueled` 인스턴스가 생기고, `Arbitrary` 인스턴스는 거기서 저절로 얻어집니다. `Repr` 인스턴스도 Lean이 유도해 주지만, 유도된 인스턴스는 생성자를 `QC.TImp.Ty.bool`처럼 전체 이름으로 출력하므로 이 장에서는 짧게 출력하는 인스턴스를 손으로 씁니다.
],
  "타입 2": [
```lean
deriving instance Arbitrary, Shrinkable for Ty

instance : Repr Ty where
  reprPrec T _ :=
    match T with
    | .bool => ".bool"
    | .nat => ".nat"

#synth ArbitraryFueled Ty
#synth Shrinkable Ty
#synth Repr Ty
```

#output(severity: "information", ```
instArbitraryFueledTy
```)

#output(severity: "information", ```
instShrinkableTy
```)

#output(severity: "information", ```
instReprTy
```)
],
  "타입 3": [
결정 가능한 동등성 인스턴스도 Lean이 `deriving DecidableEq`로 유도해 줍니다.
],
  "eq_dec_ty": ```lean
deriving instance DecidableEq for Ty
```,
  // 리스트 기반 맵
  "리스트 기반 맵 1": [
타이핑 환경을 (그리고 나중에는 상태를) 인코딩하려면 식별자에서 값으로 가는 맵이 필요합니다. 그런데 #xlink(<lf-Imp>)[Imp] 장에서 쓴 함수 기반 표현(`TotalMap`)은 테스팅에 잘 맞지 않습니다. 맵의 정의역에 접근하고, 그 위로 폴드하고, 동등성을 검사할 수 있어야 하는데, 이런 것들은 모두 Lean 함수에 대해서는 정의하기 번거롭습니다. 그래서 `Ident`를 키로 쓰는 간단한 리스트 기반 맵 표현을 도입합니다.
],
  "Map": ```lean
abbrev Map (α : Type) := List (Ident × α)
```,
  "map_empty": ```lean
def mapEmpty {α : Type} : Map α := []
```,
  "map_get": ```lean
def mapGet {α : Type} (m : Map α) (x : Ident) : Option α :=
  match m with
  | [] => none
  | (k, v) :: m' => if x = k then some v else mapGet m' x
```,
  "map_set": ```lean
def mapSet {α : Type} (m : Map α) (x : Ident) (v : α) : Map α := (x, v) :: m
```,
  "map_dom": ```lean
def mapDom {α : Type} (m : Map α) : List Ident :=
  match m with
  | [] => []
  | (k', _) :: m' => k' :: mapDom m'
```,
  "bound_to": ```lean
inductive BoundTo {α : Type} : Map α → Ident → α → Prop where
  | bind {x m a} : mapGet m x = some a → BoundTo m x a
```,
  // bound_to 결정하기 (선택 사항)
  "bound_to 결정하기 (선택 사항) 1": [
이제 주어진 `m`, `x`, `a`에 대해 `BoundTo m x a`가 성립하는지 결정할 수 있습니다. 처음 읽을 때는 이어지는 몇 문단(`Context` 소절이 시작되기 전까지)을 건너뛰어도 좋습니다. 이 문단들은 이런 `Decidable` 인스턴스를 정의하는 두 가지 방법, 즉 택틱으로 한 단계씩 만드는 방법과 이미 결정 가능한 명제에 기대는 방법을 다룹니다.
],
  "dec_bound_to": ```lean
example {α : Type} [DecidableEq α] (Γ : Map α) (x : Ident) (T : α) :
    Decidable (BoundTo Γ x T) := by
  cases hget : mapGet Γ x with
  | some a =>
```,
  "bound_to 결정하기 (선택 사항) 2": [
`mapGet Γ x`에 대해 경우를 나누면(`cases`) 하위 목표가 두 개 생깁니다. 첫 번째(`some a`)에서는 `mapGet Γ x = some a`임을 알고 있고, 사실상 `mapGet Γ x = some T`인지 아닌지를 결정하고 싶습니다. 즉 `a = T`인지를 결정해야 합니다. 다행히 `α`에는 결정 가능한 동등성 `[DecidableEq α]`가 있으므로 `decEq a T`로 이를 결정할 수 있습니다.
],
  "bound_to 결정하기 (선택 사항) 3": ```lean
    cases decEq a T with
    | isTrue hEq =>
```,
  "bound_to 결정하기 (선택 사항) 4": [
`a = T`인 경우에는 생성자 `BoundTo.bind`를 써서 곧바로 긍정적으로(`isTrue`) 결정할 수 있습니다.
],
  "bound_to 결정하기 (선택 사항) 5": ```lean
      exact isTrue (.bind (by rw [hget, hEq]))
```,
  "bound_to 결정하기 (선택 사항) 6": ```lean
    | isFalse hNeq =>
      exact isFalse fun ⟨h⟩ => hNeq (by simp_all)
```,
  "bound_to 결정하기 (선택 사항) 7": [
`mapGet Γ x`가 `none`인 나머지 하위 목표에서도 `BoundTo`는 성립할 수 없습니다.
],
  "bound_to 결정하기 (선택 사항) 8": ```lean
  | none =>
    exact isFalse fun ⟨h⟩ => by simp_all
```,
  "bound_to 결정하기 (선택 사항) 9": [
이런 증명 패턴은 자명하지 않은 `Decidable` 인스턴스에서 아주 흔하게 나옵니다. 원문은 여기서 이 패턴들을 LTac 택틱(`solve_left`, `solve_right`, `solve_sum`)으로 자동화하지만, 이 판에서는 다른 길을 택합니다. 결정하려는 명제가 이미 결정 가능한 명제와 동치임을 보이고, `decidable_of_iff`로 그 결정 절차를 빌려 오는 것입니다.
],
  "solve_left": none,
  "bound_to 결정하기 (선택 사항) 10": none,
  "solve_right": none,
  "bound_to 결정하기 (선택 사항) 11": none,
  "solve_sum": none,
  "bound_to 결정하기 (선택 사항) 12": [
이제 `Decidable` 인스턴스를 꽤 간결하게 정의할 수 있습니다. `BoundTo Γ x T`는 `mapGet Γ x = some T`와 동치이고, 뒤의 것은 `Option`의 결정 가능한 동등성으로 결정됩니다.
],
  "bound_to 결정하기 (선택 사항) 13": ```lean
instance decBoundTo {α : Type} [DecidableEq α] (Γ : Map α) (x : Ident) (T : α) :
    Decidable (BoundTo Γ x T) :=
  decidable_of_iff (mapGet Γ x = some T) ⟨.bind, fun ⟨h⟩ => h⟩
```,
  // 문맥
  "context": ```lean
abbrev Context := Map Ty
```,
  "문맥 1": [
걸러 낸 리스트가 비어 있을 수 있으므로 이 생성기는 실패할 수 있어야 합니다. 원문의 QuickChick 생성기는 이럴 때 `option`을 반환하지만, Plausible의 `Gen`은 그 자체로 오류를 던질 수 있는 모나드입니다. 그래서 언제나 실패하는 생성기 `genFail`을 정의하고, 그것을 `Gen.oneOfWithDefault`의 기본 생성기로 씁니다.
],
  "gen_typed_id_from_context": ```lean
def genFail {α : Type} : Gen α :=
  throw Gen.genericFailure

def genTypedIdFromContext (Γ : Context) (T : Ty) : Gen Ident :=
  Gen.oneOfWithDefault genFail
    ((Γ.filter fun (_, T') => T = T').map fun (a, _) => pure a)
```,
  "gen_context": ```lean
def genContext (n : Nat) : Gen Context := do
  let domain := getFreshIds n []
  let range ← vectorOf n Arbitrary.arbitrary
  return domain.zip range
```,
  // 식
  "exp": ```lean
inductive Exp where
  | var : Ident → Exp
  | num : Nat → Exp
  | plus : Exp → Exp → Exp
  | minus : Exp → Exp → Exp
  | mult : Exp → Exp → Exp
  | tru : Exp
  | fls : Exp
  | eq : Exp → Exp → Exp
  | le : Exp → Exp → Exp
  | not : Exp → Exp
  | and : Exp → Exp → Exp
```,
  "식 1": [
식을 출력하기 위해 `Repr` 인스턴스를 정의합니다. `Ty`에서처럼, 유도된 `Repr`는 생성자를 전체 이름(`QC.TImp.Exp.and`)으로 출력하므로 짧은 꼴(`.and`)로 출력하는 인스턴스를 손으로 씁니다. 인자가 복합식이면 괄호로 감쌉니다.
],
  "식 2": [
```lean
def Exp.repr (e : Exp) (p : Nat) : Std.Format :=
  let app (f : String) (args : List Std.Format) : Std.Format :=
    Repr.addAppParen (Std.Format.joinSep (.text f :: args) " ") p
  match e with
  | .var x => app ".var" [reprArg x]
  | .num n => app ".num" [reprArg n]
  | .plus e₁ e₂ => app ".plus" [e₁.repr max_prec, e₂.repr max_prec]
  | .minus e₁ e₂ => app ".minus" [e₁.repr max_prec, e₂.repr max_prec]
  | .mult e₁ e₂ => app ".mult" [e₁.repr max_prec, e₂.repr max_prec]
  | .tru => ".tru"
  | .fls => ".fls"
  | .eq e₁ e₂ => app ".eq" [e₁.repr max_prec, e₂.repr max_prec]
  | .le e₁ e₂ => app ".le" [e₁.repr max_prec, e₂.repr max_prec]
  | .not e => app ".not" [e.repr max_prec]
  | .and e₁ e₂ => app ".and" [e₁.repr max_prec, e₂.repr max_prec]

instance : Repr Exp := ⟨Exp.repr⟩

#eval Exp.and (.eq (.var (.id 4)) (.num 0)) .fls
```

#output(severity: "information", ```
.and (.eq (.var 4) (.num 0)) .fls
```)
],
  // 타입이 있는 식
  "has_type": ```lean
inductive HasType : Context → Exp → Ty → Prop where
  | var {Γ x T} : BoundTo Γ x T → HasType Γ (.var x) T
  | num {Γ n} : HasType Γ (.num n) .nat
  | plus {Γ e₁ e₂} : HasType Γ e₁ .nat → HasType Γ e₂ .nat → HasType Γ (.plus e₁ e₂) .nat
  | minus {Γ e₁ e₂} : HasType Γ e₁ .nat → HasType Γ e₂ .nat → HasType Γ (.minus e₁ e₂) .nat
  | mult {Γ e₁ e₂} : HasType Γ e₁ .nat → HasType Γ e₂ .nat → HasType Γ (.mult e₁ e₂) .nat
  | tru {Γ} : HasType Γ .tru .bool
  | fls {Γ} : HasType Γ .fls .bool
  | eq {Γ e₁ e₂} : HasType Γ e₁ .nat → HasType Γ e₂ .nat → HasType Γ (.eq e₁ e₂) .bool
  | le {Γ e₁ e₂} : HasType Γ e₁ .nat → HasType Γ e₂ .nat → HasType Γ (.le e₁ e₂) .bool
  | not {Γ e} : HasType Γ e .bool → HasType Γ (.not e) .bool
  | and {Γ e₁ e₂} : HasType Γ e₁ .bool → HasType Γ e₂ .bool → HasType Γ (.and e₁ e₂) .bool

scoped notation:40 Γ:41 " ⊢ " e:41 " ⦂ " T:41 => HasType Γ e T
```,
  "타입이 있는 식 1": [
이번에도 TImp의 타이핑 관계에 대한 결정 가능 인스턴스가 필요합니다. 구체적인 증명 내용에 관심이 없다면 다음 연습문제로 건너뛰어도 됩니다. 이 장 뒷부분에서는 QuickChick이 이런 인스턴스를 자동으로 유도하는 방법도 살펴봅니다(Plausible에는 그런 기능이 없습니다).
],
  "타입이 있는 식 2": [
원문은 이 증명을 택틱 자동화로 짜 맞춥니다. 이 판에서는 그 대신 타입 검사기를 함수로 쓰고, 그것이 타이핑 관계와 일치함을 증명하겠습니다. `typeOf Γ e`는 `e`의 타입을 계산하고, 타입이 맞지 않으면 `none`을 돌려줍니다.
],
  "타입이 있는 식 3": ```lean
def typeOf (Γ : Context) (e : Exp) : Option Ty :=
  match e with
  | .var x => mapGet Γ x
  | .num _ => some .nat
  | .plus e₁ e₂ | .minus e₁ e₂ | .mult e₁ e₂ =>
    if typeOf Γ e₁ = some .nat ∧ typeOf Γ e₂ = some .nat then some .nat else none
  | .tru | .fls => some .bool
  | .eq e₁ e₂ | .le e₁ e₂ =>
    if typeOf Γ e₁ = some .nat ∧ typeOf Γ e₂ = some .nat then some .bool else none
  | .not e => if typeOf Γ e = some .bool then some .bool else none
  | .and e₁ e₂ =>
    if typeOf Γ e₁ = some .bool ∧ typeOf Γ e₂ = some .bool then some .bool else none
```,
  "타입이 있는 식 4": [
`typeOf`가 타이핑 관계와 일치한다는 것은 `e`에 대한 귀납법으로 증명합니다. 변수 경우는 `BoundTo`의 정의 그대로이고, 나머지 경우는 양쪽 방향 모두 경우 나누기와 `simp_all`이 처리합니다.
],
  "타입이 있는 식 5": none,
  "solve_inductives": ```lean
theorem hasType_iff {Γ : Context} {e : Exp} {T : Ty} :
    Γ ⊢ e ⦂ T ↔ typeOf Γ e = some T := by
  induction e generalizing T with
  | var x => exact ⟨fun | .var ⟨h⟩ => h, fun h => .var ⟨h⟩⟩
  | _ =>
    constructor
    · intro h; cases h <;> simp_all [typeOf]
    · intro h
      cases T <;> simp [typeOf] at h <;> (try split at h) <;> simp_all <;> constructor <;> simp_all
```,
  "타입이 있는 식 6": [
TImp의 타이핑은 결정 가능합니다. 식 `e`, 문맥 `Γ`, 타입 `T`가 주어지면 `HasType Γ e T`가 성립하는지 결정할 수 있습니다. `hasType_iff` 덕분에 `typeOf Γ e = some T`인지 결정하기만 하면 됩니다.
],
  "dec_has_type": ```lean
instance decHasType (e : Exp) (Γ : Context) (T : Ty) : Decidable (Γ ⊢ e ⦂ T) :=
  decidable_of_iff _ hasType_iff.symm
```,
  "연습문제 arbitraryExp": body => exercise(stars: 3, name: "arbitraryExp", body),
  "타입이 있는 식 7": [
식에 대한 `Arbitrary`를 유도하세요. 이것이 _타입이 올바른_ 식을 얼마나 잘 생성하는지 보기 위해, 어떤 식이 타입이 올바르다는 사전 조건을 가지면서 (자명하게) 항상 참인 조건부 속성을 작성하세요. 그 속성을 `∀ …` 자리에 넣어 다음과 같이 검사해 보세요. 명제에 `def`나 `abbrev`로 이름을 붙이면 Plausible이 `Testable` 인스턴스를 찾지 못하므로, 속성은 이름 대신 그대로 적어야 합니다.
],
  "타입이 있는 식 8": code-role("display")[```lean
#eval Testable.check (∀ …) { maxSize := 3 }
```],
  "타입이 있는 식 9": [
이렇게 하면 모든 생성기의 최대 크기 매개변수가 기본값(Plausible에서는 `100`) 대신 `3`이 됩니다. 예제를 생성할 때 Plausible은 크기 0에서 시작해 검사할 때마다 크기를 조금씩 늘려, 마지막 검사에서 최대 크기 가까이에 이릅니다. 크기 상한을 바꾸면 어떤 일이 일어나나요? 검사가 성공하면 Plausible은 사전 조건을 만족하지 못해 버린 경우가 몇 개였는지 알려 주지 않습니다. 설정에 `traceDiscarded := true`를 더하면 버린 값들이 (표준 오류로) 출력되고, #link(<qc-QC>)[QC] 장의 `collect`로 생성된 식 가운데 타입이 올바른 것이 얼마나 되는지 세어 볼 수도 있습니다.
],
  "타입이 있는 식 10": ```lean
--  여기를 채우세요
```,
  // 타입이 있는 식 생성하기
  "타입이 있는 식 생성하기 1": [
조건부 생성기는 내부에서 잘못된 선택을 했을 때 실패할 수 있어야 합니다. 예를 들어 `Ty.nat` 타입의 식을 생성하려는데 변수를 생성하는 쪽을 택했다면, (문맥이 비어 있거나 불리언만 바인딩하고 있는 경우) 생성을 끝마치지 못할 수도 있습니다. 원문의 QuickChick에서는 이런 생성기가 `option`을 반환하지만, Plausible에서는 앞의 `genFail`처럼 생성기가 오류를 던지면 됩니다.
],
  "타입이 있는 식 생성하기 2": [
옵션을 반환하는 생성기 두 개를 연결하려면 첫 번째 생성기의 결과에 대해 매칭해야 하지만(원문의 `bindGenOpt`), Plausible에서는 `Gen`의 `bind`가 이 일을 이미 합니다. `do`로 생성기 두 개를 연결하면, 첫 번째 생성기가 실패할 때 두 번째 생성기는 실행되지 않고 전체가 실패합니다.
],
  "bindGenOpt": [
#code-role("error")[```lean
#eval Gen.run (do
  let n ← (genFail : Gen Nat)
  return n + 1) 10
```]

#output(severity: "error", ```
Generation failure:Generation failure.
```)
],
  "타입이 있는 식 생성하기 3": none,
  "타입이 있는 식 생성하기 4": none,
  "타입이 있는 식 생성하기 5": ```lean
namespace TypePlayground1

inductive HasType : Context → Exp → Ty → Prop where
  | var {Γ x T} : BoundTo Γ x T → HasType Γ (.var x) T

end TypePlayground1
```,
  "gen_typed_evar": ```lean
def genTypedEvar (Γ : Context) (T : Ty) : Gen Exp := do
  let x ← genTypedIdFromContext Γ T
  return .var x
```,
  "타입이 있는 식 생성하기 6": none,
  "타입이 있는 식 생성하기 7": ```lean
namespace TypePlayground2

inductive HasType : Context → Exp → Ty → Prop where
  | var {Γ x T} : BoundTo Γ x T → HasType Γ (.var x) T
  | num {Γ n} : HasType Γ (.num n) .nat
  | tru {Γ} : HasType Γ .tru .bool
  | fls {Γ} : HasType Γ .fls .bool

end TypePlayground2
```,
  "base'": ```lean
def base' (Γ : Context) (T : Ty) : List (Gen Exp) :=
  genTypedEvar Γ T ::
  match T with
  | .nat => [do let n ← Arbitrary.arbitrary; return .num n]
  | .bool => [pure .tru, pure .fls]
```,
  "타입이 있는 식 생성하기 8": [
이제 생성기들의 리스트에서 생성기 하나로 넘어가야 합니다. (균등하게 고르는) `Gen.oneOf` 조합기나 (가중치를 붙이는) `Gen.frequency` 조합기를 써서 그렇게 할 수도 있습니다.
],
  "타입이 있는 식 생성하기 9": [
대신 Plausible의 `Gen.backtrack` 조합기를 씁니다.
],
  "타입이 있는 식 생성하기 10": [
```lean
#check @Gen.backtrack
```

#output(severity: "information", ```
@Gen.backtrack : {α : Type u_1} → List (Nat × Gen α) → Gen α
```)
],
  "타입이 있는 식 생성하기 11": [
`Gen.frequency`와 마찬가지로 `Gen.backtrack`은 입력 가중치에 따라 생성기 하나를 고릅니다. `Gen.frequency`와 달리, 고른 생성기가 실패하면(즉 오류를 던지면) `Gen.backtrack`은 그 생성기를 버리고 남은 것 가운데서 다른 것을 골라, 하나가 성공하거나 모든 가능성이 바닥날 때까지 계속합니다. 모든 가능성이 바닥나면 `Gen.backtrack` 자신이 실패합니다. 그러면 기저 경우 생성기는 다음과 같이 쓸 수 있습니다.
],
  "base": ```lean
def base (Γ : Context) (T : Ty) : List (Nat × Gen Exp) :=
  (2, genTypedEvar Γ T) ::
  match T with
  | .nat => [(2, do let n ← Arbitrary.arbitrary; return .num n)]
  | .bool => [(1, pure .tru), (1, pure .fls)]

def genHasType2 (Γ : Context) (T : Ty) : Gen Exp :=
  Gen.backtrack (base Γ T)
```,
  "타입이 있는 식 생성하기 12": ```lean
namespace TypePlayground3

inductive HasType : Context → Exp → Ty → Prop where
  | var {Γ x T} : BoundTo Γ x T → HasType Γ (.var x) T
  | plus {Γ e₁ e₂} : HasType Γ e₁ .nat → HasType Γ e₂ .nat → HasType Γ (.plus e₁ e₂) .nat

end TypePlayground3
```,
  "gen_has_type_3": ```lean
def genHasType3 (size : Nat) (Γ : Context) (T : Ty) : Gen Exp :=
  match size with
  | 0 => genTypedEvar Γ T
  | size' + 1 =>
    Gen.backtrack
      ([(1, genTypedEvar Γ T)]
      ++ match T with
         | .nat =>
           [(size, do
              let e₁ ← genHasType3 size' Γ .nat
              let e₂ ← genHasType3 size' Γ .nat
              return .plus e₁ e₂)]
         | _ => [])
```,
  "gen_exp_typed_sized": ```lean
def genExpTypedSized (size : Nat) (Γ : Context) (T : Ty) : Gen Exp :=
  match size with
  | 0 =>
    Gen.backtrack (base Γ T)
  | size' + 1 =>
    let g := genExpTypedSized size' Γ
    let recs : List (Nat × Gen Exp) :=
      match T with
      | .nat =>
        [ (size, do let e₁ ← g .nat; let e₂ ← g .nat; return .plus e₁ e₂)
        , (size, do let e₁ ← g .nat; let e₂ ← g .nat; return .minus e₁ e₂)
        , (size, do let e₁ ← g .nat; let e₂ ← g .nat; return .mult e₁ e₂) ]
      | .bool =>
        [ (size, do let e₁ ← g .nat; let e₂ ← g .nat; return .eq e₁ e₂)
        , (size, do let e₁ ← g .nat; let e₂ ← g .nat; return .le e₁ e₂)
        , (size, do let e₁ ← g .bool; return .not e₁)
        , (size, do let e₁ ← g .bool; let e₂ ← g .bool; return .and e₁ e₂) ]
    Gen.backtrack (base Γ T ++ recs)
```,
  "타입이 있는 식 생성하기 13": [
이런 속성을 검사하려면 문맥을 생성하고, 타입을 생성하고, 그 둘에 맞는 식을 생성해야 합니다. 원문은 QuickChick의 `forAll`을 중첩해 앞에서 생성한 값을 다음 생성기에 넘깁니다. Plausible의 `∀`는 변수마다 그 타입의 `Arbitrary` 인스턴스로 값을 따로따로 생성하므로 이렇게 이어 붙일 수 없습니다. 그래서 문맥, 타입, 식을 구조체 `TypedExp` 하나로 묶고, 그 생성기를 `Arbitrary` 인스턴스로 등록합니다. 아직 축소는 하지 않으므로 `Shrinkable` 인스턴스는 빈 것으로 둡니다.
],
  "gen_typed_has_type": [
```lean
structure TypedExp where
  Γ : Context
  T : Ty
  e : Exp
deriving Repr

def genTypedExp : Gen TypedExp := do
  let numVars := 4
  let topLevelSize := 3
  let Γ ← genContext numVars
  let T ← Arbitrary.arbitrary
  let e ← genExpTypedSized topLevelSize Γ T
  return ⟨Γ, T, e⟩

instance : Arbitrary TypedExp := ⟨genTypedExp⟩
instance : Shrinkable TypedExp := {}

#test ∀ c : TypedExp, c.Γ ⊢ c.e ⦂ c.T
```

#output(severity: "information", ```
Unable to find a counter-example
```)
],
  // 값과 상태
  // 값
  "값 1": [
#xlink(<lf-Imp>)[Imp] 장의 원래 Imp 언어에서는 변수가 자연수 값만 가졌으므로, 상태는 식별자에서 `Nat`으로 가는 맵일 뿐이었습니다. 이제 이를 확장해 불리언도 포함하고 싶으므로, 둘을 모두 포함하는 `Value` 타입이 필요합니다.
],
  "value": ```lean
inductive Value where
  | nat : Nat → Value
  | bool : Bool → Value

instance : Repr Value where
  reprPrec v p :=
    match v with
    | .nat n => Repr.addAppParen (".nat " ++ repr n) p
    | .bool b => Repr.addAppParen (".bool " ++ repr b) p
```,
  "값 2": [
값에 대한 타이핑 관계와 그 `Decidable` 인스턴스, 그리고 주어진 타입의 값을 만드는 생성기도 빠르게 정의할 수 있습니다.
],
  "has_type_value": ```lean
inductive HasTypeValue : Value → Ty → Prop where
  | nat (n : Nat) : HasTypeValue (.nat n) .nat
  | bool (b : Bool) : HasTypeValue (.bool b) .bool

instance decHasTypeValue : (v : Value) → (T : Ty) → Decidable (HasTypeValue v T)
  | .nat n, .nat => isTrue (.nat n)
  | .bool b, .bool => isTrue (.bool b)
  | .nat _, .bool => isFalse nofun
  | .bool _, .nat => isFalse nofun

def genTypedValue (T : Ty) : Gen Value :=
  match T with
  | .nat => do let n ← Arbitrary.arbitrary; return .nat n
  | .bool => do let b ← Arbitrary.arbitrary; return .bool b
```,
  // 상태
  "state": ```lean
abbrev State := Map Value
```,
  "well_typed_state": ```lean
inductive WellTypedState : Context → State → Prop where
  | empty : WellTypedState mapEmpty mapEmpty
  | elem {x v T st Γ} : HasTypeValue v T → WellTypedState Γ st →
      WellTypedState ((x, T) :: Γ) ((x, v) :: st)

instance decWellTypedState : (Γ : Context) → (st : State) → Decidable (WellTypedState Γ st)
  | [], [] => isTrue .empty
  | [], _ :: _ => isFalse nofun
  | _ :: _, [] => isFalse nofun
  | (x, T) :: Γ, (y, v) :: st =>
    if hxy : x = y then
      match decHasTypeValue v T, decWellTypedState Γ st with
      | isTrue h₁, isTrue h₂ => isTrue (hxy ▸ .elem h₁ h₂)
      | isFalse h₁, _ => isFalse fun | .elem h _ => h₁ h
      | _, isFalse h₂ => isFalse fun | .elem _ h => h₂ h
    else
      isFalse fun | .elem _ _ => hxy rfl
```,
  "상태 1": [
문맥 `Γ`가 주어졌을 때 타입이 올바른 상태를 위한 생성기를 작성하려면 `List.mapM`을 씁니다. `Gen`도 모나드이므로, `List.mapM f l`은 리스트 `l`의 각 원소에 생성기를 돌려주는 함수 `f`를 적용하고, 그 생성기들을 차례로 실행해 결과의 리스트를 만들어 냅니다. (원문에서는 QuickChick 조합기 `sequenceGen`이 이 일을 합니다.)
],
  "상태 2": [
문맥을 따라가며 각 쌍 `(x, T)`에 대해 알맞은 타입의 임의의 값을 만들어 내기만 하면 됩니다.
],
  "gen_well_typed_state": ```lean
def genWellTypedState (Γ : Context) : Gen State :=
  Γ.mapM fun (x, T) => do
    let v ← genTypedValue T
    return (x, v)
```,
  // 평가
  "eval": ```lean
def eval (st : State) (e : Exp) : Option Value :=
  match e with
  | .var x => mapGet st x
  | .num n => some (.nat n)
  | .plus e₁ e₂ =>
    match eval st e₁, eval st e₂ with
    | some (.nat n₁), some (.nat n₂) => some (.nat (n₁ + n₂))
    | _, _ => none
  | .minus e₁ e₂ =>
    match eval st e₁, eval st e₂ with
    | some (.nat n₁), some (.nat n₂) => some (.nat (n₁ - n₂))
    | _, _ => none
  | .mult e₁ e₂ =>
    match eval st e₁, eval st e₂ with
    | some (.nat n₁), some (.nat n₂) => some (.nat (n₁ * n₂))
    | _, _ => none
  | .tru => some (.bool true)
  | .fls => some (.bool false)
  | .eq e₁ e₂ =>
    match eval st e₁, eval st e₂ with
    | some (.nat n₁), some (.nat n₂) => some (.bool (n₁ == n₂))
    | _, _ => none
  | .le e₁ e₂ =>
    match eval st e₁, eval st e₂ with
    | some (.nat n₁), some (.nat n₂) => some (.bool (decide (n₁ < n₂)))
    | _, _ => none
  | .not e =>
    match eval st e with
    | some (.bool b) => some (.bool !b)
    | _ => none
  | .and e₁ e₂ =>
    match eval st e₁, eval st e₂ with
    -- 여기에 어처구니없는 버그를 하나 넣어 봅시다!
    | some (.bool b), some (.nat _) => some (.bool !b)
    -- | some (.bool b₁), some (.bool b₂) => some (.bool (b₁ && b₂))
    | _, _ => none
```,
  "평가 1": [
다음 장 #link(<qc-QuickChickTool>)[QuickChickTool]에서는 명령줄 도구 `qctool`로 이런 _변이_(mutation)를 코드에 심어 두고 자동으로 검사받는 방법을 다룹니다. 그 전에 변이 테스팅의 생각을 손으로 따라 해 봅시다. 정의 하나를 일부러 망가뜨린 _변이체_(mutant)를 만들고, 테스트를 다시 돌려서 테스트가 그것을 잡아내는지 보는 것입니다. 잡아내지 못한다면 테스트나 생성기가 충분히 강하지 않다는 신호입니다. 위 `eval`의 `.and` 분기가 바로 그런 변이체입니다. 올바른 줄은 주석으로 막아 두고 엉뚱한 줄을 넣었지요. 아래에서 건전성 테스트가 이 변이체를 잡아내는 것을 보게 됩니다. 확인이 끝나면 두 줄을 맞바꿔 원래 정의로 되돌리고 테스트를 다시 돌려 보세요.
],
  "isNone": ```lean
def isNone {α : Type} (m : Option α) : Bool :=
  match m with
  | none => true
  | some _ => false

def ExpressionSoundness : Prop :=
  ∀ Γ st e T, WellTypedState Γ st → Γ ⊢ e ⦂ T → isNone (eval st e) = false
```,
  "평가 2": [
이 속성을 테스트하기 위해, 앞의 `TypedExp`처럼 문맥, 상태, 타입, 식을 구조체 `SoundnessCase` 하나로 묶고 그 생성기를 `Arbitrary` 인스턴스로 등록합니다. 검사할 속성은 불리언 함수 `expressionSoundnessExec`입니다. 처음에는 `Shrinkable` 인스턴스를 빈 것으로 두어 축소하지 않고 검사합니다. 출력이 실행마다 달라지지 않도록 앞 장에서처럼 무작위 시드를 고정하는데, 이 절의 세 실행에서는 축소가 어떻게 되는지 잘 드러나는 반례가 나오도록 시드를 42 대신 17로 정했습니다.
],
  "expression_soundness_exec": [
```lean
structure SoundnessCase where
  Γ : Context
  st : State
  T : Ty
  e : Exp
deriving Repr

def genSoundnessCase : Gen SoundnessCase := do
  let numVars := 4
  let topLevelSize := 3
  let Γ ← genContext numVars
  let st ← genWellTypedState Γ
  let T ← Arbitrary.arbitrary
  let e ← genExpTypedSized topLevelSize Γ T
  return ⟨Γ, st, T, e⟩

instance : Arbitrary SoundnessCase := ⟨genSoundnessCase⟩

def expressionSoundnessExec (c : SoundnessCase) : Bool :=
  !isNone (eval c.st c.e)
```

#code-role("error")[```lean
section
local instance : Shrinkable SoundnessCase := {}

#eval Testable.check (∀ c : SoundnessCase, expressionSoundnessExec c)
  { randomSeed := some 17 }
end
```]

#output(severity: "error", ```
===================
Found a counter-example!
c := { Γ := [(4, .bool), (3, .nat), (2, .bool), (1, .bool)],
  st := [(4, .bool false), (3, .nat 9), (2, .bool false), (1, .bool false)],
  T := .bool,
  e := .and (.and (.le (.num 8) (.num 3)) (.var 2)) (.eq (.var 3) (.num 2)) }
issue: false does not hold
(0 shrinks)
-------------------
```)
],
  "평가 3": none,
  // 식의 축소
  "expression_soundness_exec_firstshrink": [
```lean
deriving instance Shrinkable for Exp
```

#code-role("error")[```lean
section
local instance : Shrinkable SoundnessCase where
  shrink c := (Shrinkable.shrink c.e).map fun e' => { c with e := e' }

#eval Testable.check (∀ c : SoundnessCase, expressionSoundnessExec c)
  { randomSeed := some 17 }
end
```]

#output(severity: "error", ```
===================
Found a counter-example!
c := { Γ := [(4, .bool), (3, .nat), (2, .bool), (1, .bool)],
  st := [(4, .bool false), (3, .nat 9), (2, .bool false), (1, .bool false)],
  T := .bool,
  e := .and (.num 0) (.var 2) }
issue: false does not hold
(6 shrinks)
-------------------
```)
],
  "식의 축소 1": none,
  "식의 축소 2": [
식이 타입이 잘못된 무언가로 축소되어 버렸습니다! Plausible이 유도한 축소기는 식을 부분식으로 바꾸거나 인자를 축소해 보는데, 타입은 전혀 신경 쓰지 않습니다. 그래서 `.and`의 첫 인자가 불리언이 아닌 `.num 0`이 되었습니다. 이 식 때문에 속성이 거짓이 되므로, Plausible은 이것을 성공적인 축소로 봅니다. 실제로는 우리 생성기가 만들어 낼 수 없는 식이고 사전 조건도 만족하지 않는데도 말이지요! 한 가지 해결책은 축소 결과를 사전 조건으로 걸러 내는 것입니다. 하지만 그렇게 하면 비효율적입니다.
],
  "shrink_base": ```lean
def shrinkBase (e : Exp) : List Exp :=
  match e with
  | .num n => (Shrinkable.shrink n).map .num
  | .tru => []
  | .fls => [.tru]
  | _ => []
```,
  "shrink_evar": ```lean
def shrinkEvar (T : Ty) (e : Exp) : List Exp :=
  match e with
  | .var _ =>
    match T with
    | .nat => [.num 0]
    | .bool => [.tru, .fls]
  | _ => []
```,
  "shrink_rec": ```lean
def shrinkRec (T : Ty) (e : Exp) : List Exp :=
  match e with
  | .plus e₁ e₂ =>
    e₁ :: e₂ :: (shrinkRec T e₁).map (fun e₁' => .plus e₁' e₂)
      ++ (shrinkRec T e₂).map (fun e₂' => .plus e₁ e₂')
  | .eq e₁ e₂ =>
    .tru :: .fls :: (shrinkRec .nat e₁).map (fun e₁' => .eq e₁' e₂)
      ++ (shrinkRec .nat e₂).map (fun e₂' => .eq e₁ e₂')
  | _ => []
```,
  "shrink_exp_typed": ```lean
def shrinkExpTyped (T : Ty) (e : Exp) : List Exp :=
  match e with
  | .var _ =>
    match T with
    | .nat => [.num 0]
    | .bool => [.tru, .fls]
  | .num _ => []
  | .tru => []
  | .fls => [.tru]
  | .plus e₁ e₂ =>
    e₁ :: e₂ :: (shrinkExpTyped T e₁).map (fun e₁' => .plus e₁' e₂)
      ++ (shrinkExpTyped T e₂).map (fun e₂' => .plus e₁ e₂')
  | .minus e₁ e₂ =>
    e₁ :: e₂ :: .plus e₁ e₂ :: (shrinkExpTyped T e₁).map (fun e₁' => .minus e₁' e₂)
      ++ (shrinkExpTyped T e₂).map (fun e₂' => .minus e₁ e₂')
  | .mult e₁ e₂ =>
    e₁ :: e₂ :: .plus e₁ e₂ :: (shrinkExpTyped T e₁).map (fun e₁' => .mult e₁' e₂)
      ++ (shrinkExpTyped T e₂).map (fun e₂' => .mult e₁ e₂')
  | .eq e₁ e₂ =>
    .tru :: .fls :: (shrinkExpTyped .nat e₁).map (fun e₁' => .eq e₁' e₂)
      ++ (shrinkExpTyped .nat e₂).map (fun e₂' => .eq e₁ e₂')
  | .le e₁ e₂ =>
    .tru :: .fls :: .eq e₁ e₂ :: (shrinkExpTyped .nat e₁).map (fun e₁' => .le e₁' e₂)
      ++ (shrinkExpTyped .nat e₂).map (fun e₂' => .le e₁ e₂')
  | .not e =>
    .tru :: .fls :: e :: (shrinkExpTyped T e).map .not
  | .and e₁ e₂ =>
    .tru :: .fls :: e₁ :: e₂ :: (shrinkExpTyped .bool e₁).map (fun e₁' => .and e₁' e₂)
      ++ (shrinkExpTyped .bool e₂).map (fun e₂' => .and e₁ e₂')
```,
  "shrink_typed_has_type": [
```lean
#test ∀ c : TypedExp, (shrinkExpTyped c.T c.e).all fun e' => c.Γ ⊢ e' ⦂ c.T
```

#output(severity: "information", ```
Unable to find a counter-example
```)
],
  // 다시 건전성으로
  "다시 건전성으로 1": [
원문에서는 이 축소기를 옵션 식으로 끌어올리는 `lift_shrink`를 씁니다. 이 판에서 축소할 것은 검사 사례를 묶은 `SoundnessCase`이므로, 식 부분만 축소하고 나머지는 그대로 두는 함수를 정의합니다.
],
  "lift_shrink": ```lean
def liftShrink (shr : Ty → Exp → List Exp) (c : SoundnessCase) : List SoundnessCase :=
  (shr c.T c.e).map fun e' => { c with e := e' }
```,
  "expression_soundness_exec'": [
#code-role("error")[```lean
section
local instance : Shrinkable SoundnessCase where
  shrink := liftShrink shrinkExpTyped

#eval Testable.check (∀ c : SoundnessCase, expressionSoundnessExec c)
  { randomSeed := some 17 }
end
```]

#output(severity: "error", ```
===================
Found a counter-example!
c := { Γ := [(4, .bool), (3, .nat), (2, .bool), (1, .bool)],
  st := [(4, .bool false), (3, .nat 9), (2, .bool false), (1, .bool false)],
  T := .bool,
  e := .and .tru .tru }
issue: false does not hold
(3 shrinks)
-------------------
```)
],
  "다시 건전성으로 2": none,
  // 타입이 올바른 프로그램
  "com": ```lean
inductive Com where
  | skip : Com
  | asgn : Ident → Exp → Com
  | seq : Com → Com → Com
  | cond : Exp → Com → Com → Com
  | whileDo : Exp → Com → Com

def Com.repr (c : Com) (p : Nat) : Std.Format :=
  let app (f : String) (args : List Std.Format) : Std.Format :=
    Repr.addAppParen (Std.Format.joinSep (.text f :: args) " ") p
  match c with
  | .skip => ".skip"
  | .asgn x e => app ".asgn" [reprArg x, reprArg e]
  | .seq c₁ c₂ => app ".seq" [c₁.repr max_prec, c₂.repr max_prec]
  | .cond b c₁ c₂ => app ".cond" [reprArg b, c₁.repr max_prec, c₂.repr max_prec]
  | .whileDo b c => app ".whileDo" [reprArg b, c.repr max_prec]

instance : Repr Com := ⟨Com.repr⟩
```,
  "타입이 올바른 프로그램 1": none,
  "well_typed_com": ```lean
inductive WellTypedCom : Context → Com → Prop where
  | skip {Γ} : WellTypedCom Γ .skip
  | asgn {Γ x e T} : BoundTo Γ x T → Γ ⊢ e ⦂ T → WellTypedCom Γ (.asgn x e)
  | seq {Γ c₁ c₂} : WellTypedCom Γ c₁ → WellTypedCom Γ c₂ → WellTypedCom Γ (.seq c₁ c₂)
  | cond {Γ b c₁ c₂} : Γ ⊢ b ⦂ .bool → WellTypedCom Γ c₁ → WellTypedCom Γ c₂ →
      WellTypedCom Γ (.cond b c₁ c₂)
  | whileDo {Γ b c} : Γ ⊢ b ⦂ .bool → WellTypedCom Γ c → WellTypedCom Γ (.whileDo b c)
```,
  // 타입이 올바름에 대한 결정 가능 인스턴스
  "타입이 올바름에 대한 결정 가능 인스턴스 1": [
변수의 타입과 식의 타입이 유일하다는 보조정리가 결정 가능성 증명에 도움이 됩니다\...
],
  "bind_deterministic": ```lean
theorem bind_deterministic {Γ : Context} {x : Ident} {T₁ T₂ : Ty} :
    BoundTo Γ x T₁ → BoundTo Γ x T₂ → T₁ = T₂ := by
  intro ⟨h₁⟩ ⟨h₂⟩
  rw [h₁] at h₂
  injection h₂

theorem has_type_deterministic {Γ : Context} {e : Exp} {T₁ T₂ : Ty} :
    Γ ⊢ e ⦂ T₁ → Γ ⊢ e ⦂ T₂ → T₁ = T₂ := by
  rw [hasType_iff, hasType_iff]
  intro h₁ h₂
  rw [h₁] at h₂
  injection h₂
```,
  "dec_well_typed_com": ```lean
instance decWellTypedCom (Γ : Context) : (c : Com) → Decidable (WellTypedCom Γ c)
  | .skip => isTrue .skip
  | .asgn x e =>
    match hx : mapGet Γ x with
    | some T =>
      if he : Γ ⊢ e ⦂ T then isTrue (.asgn ⟨hx⟩ he)
      else isFalse fun | .asgn hx' he' => he (bind_deterministic hx' ⟨hx⟩ ▸ he')
    | none => isFalse fun | .asgn ⟨hx'⟩ _ => by simp_all
  | .seq c₁ c₂ =>
    match decWellTypedCom Γ c₁, decWellTypedCom Γ c₂ with
    | isTrue h₁, isTrue h₂ => isTrue (.seq h₁ h₂)
    | isFalse h₁, _ => isFalse fun | .seq h _ => h₁ h
    | _, isFalse h₂ => isFalse fun | .seq _ h => h₂ h
  | .cond b c₁ c₂ =>
    match decHasType b Γ .bool, decWellTypedCom Γ c₁, decWellTypedCom Γ c₂ with
    | isTrue hb, isTrue h₁, isTrue h₂ => isTrue (.cond hb h₁ h₂)
    | isFalse hb, _, _ => isFalse fun | .cond h _ _ => hb h
    | _, isFalse h₁, _ => isFalse fun | .cond _ h _ => h₁ h
    | _, _, isFalse h₂ => isFalse fun | .cond _ _ h => h₂ h
  | .whileDo b c =>
    match decHasType b Γ .bool, decWellTypedCom Γ c with
    | isTrue hb, isTrue h => isTrue (.whileDo hb h)
    | isFalse hb, _ => isFalse fun | .whileDo h _ => hb h
    | _, isFalse h => isFalse fun | .whileDo _ h' => h h'
```,
  "연습문제 arbitrary_well_typed_com": body => exercise(stars: 4, name: "arbitrary_well_typed_com", body),
  "타입이 올바름에 대한 결정 가능 인스턴스 2": ```lean
--  여기를 채우세요
```,
  "result": ```lean
inductive Result where
  | success : State → Result
  | fail : Result
  | outOfGas : Result

def ceval (fuel : Nat) (st : State) (c : Com) : Result :=
  match fuel with
  | 0 => .outOfGas
  | fuel' + 1 =>
    match c with
    | .skip =>
      .success st
    | .asgn x e =>
      match eval st e with
      | some v => .success (mapSet st x v)
      | _ => .fail
    | .seq c₁ c₂ =>
      match ceval fuel' st c₁ with
      | .success st' => ceval fuel' st' c₂
      | _ => .fail
    | .cond b c₁ c₂ =>
      match eval st b with
      | some (.bool b) => ceval fuel' st (if b then c₁ else c₂)
      | _ => .fail
    | .whileDo b c =>
      match eval st b with
      | some (.bool b') =>
        if b' then ceval fuel' st (.seq c (.whileDo b c))
        else .success st
      | _ => .fail

def isFail (r : Result) : Bool :=
  match r with
  | .fail => true
  | _ => false
```,
  "well_typed_state_never_stuck": ```lean
def WellTypedStateNeverStuck : Prop :=
  ∀ Γ st, WellTypedState Γ st →
  ∀ c, WellTypedCom Γ c →
  ∀ fuel, isFail (ceval fuel st c) = false
```,
  "연습문제 well_typed_state_never_stuck": body => exercise(stars: 4, name: "well_typed_state_never_stuck", body),
  "타입이 올바름에 대한 결정 가능 인스턴스 3": ```lean
--  여기를 채우세요
```,
  "연습문제 ty_eq_polymorphic": body => exercise(stars: 4, name: "ty_eq_polymorphic", body),
  "타입이 올바름에 대한 결정 가능 인스턴스 4": code-role("display")[```lean
  | eq {Γ e₁ e₂} : HasType Γ e₁ .bool → HasType Γ e₂ .bool → HasType Γ (.eq e₁ e₂) .bool
```],
  // 자동화 (다시 보기)
  "자동화 (다시 보기) 1": [
원문에서 쓰는 QuickChick은 자동화를 귀납적 관계에까지 밀고 나갑니다. 완전한 사용자 정의 가능성은 그대로 유지하면서 테스팅의 지루한 부분 대부분을 자동화하는 것이 그 목표입니다.
],
  "자동화 (다시 보기) 2": [
Plausible은 그만큼 나아가지 않았습니다. `deriving`으로 유도할 수 있는 것은 귀납 _타입_의 `Arbitrary`와 `Shrinkable` 인스턴스뿐이고, `HasTypeValue` 같은 귀납적 _관계_에 대해서는 아무것도 유도하지 않습니다. 이 사례 연구를 마무리하며, QuickChick이 무엇을 자동화하는지 살펴보고 Lean에서는 같은 일을 어떻게 손으로 하는지 견주어 보겠습니다.
],
  "gen_typed_value": code-role("display")[```lean
inductive HasTypeValue : Value → Ty → Prop where
  | nat (n : Nat) : HasTypeValue (.nat n) .nat
  | bool (b : Bool) : HasTypeValue (.bool b) .bool

def genTypedValue (T : Ty) : Gen Value :=
  match T with
  | .nat => do let n ← Arbitrary.arbitrary; return .nat n
  | .bool => do let b ← Arbitrary.arbitrary; return .bool b
```],
  "자동화 (다시 보기) 3": [
QuickChick에는 이런 생성기, 즉 귀납적으로 정의된 속성을 만족하는 자료 구조를 위한 생성기를 _자동으로_ 만들어 내는 유도 메커니즘이 들어 있습니다! 원문에서는 `QCDerive ArbitrarySizedSuchThat` 명령 하나로 `has_type_value v T`를 만족하는 `v`의 생성기를 얻습니다. 그렇게 유도된 생성기는 `genTypedValue`보다 꽤 장황하지만, 최종 결과는 정확히 같은 분포입니다. Plausible에는 이런 메커니즘이 없으므로, Lean에서는 `genTypedValue`처럼 손으로 씁니다.
],
  "자동화 (다시 보기) 4": none,
  "자동화 (다시 보기) 5": none,
  "자동화 (다시 보기) 6": none,
  "자동화 (다시 보기) 7": none,
  "자동화 (다시 보기) 8": none,
  "자동화 (다시 보기) 9": none,
  "자동화 (다시 보기) 10": [
QuickChick은 `DecOpt` 인스턴스(결정 절차)와 그 정확성 증명까지 자동으로 유도할 수 있습니다. Lean에서는 `decHasTypeValue`처럼 `Decidable` 인스턴스를 손으로 씁니다. 동등성처럼 단순한 경우라면 `deriving DecidableEq`가 대신해 줍니다.
],
  "자동화 (다시 보기) 11": none,
  // 생성을 위한 타입클래스 (더 알아보기)
  "생성을 위한 타입클래스 (더 알아보기) 1": [
QuickChick은 술어를 만족하는 데이터의 생성을 자동화하기 위한 타입클래스를 제공합니다. Plausible에는 이런 클래스가 없지만, 생김새를 보기 위해 Lean으로 옮겨 봅시다. QuickChick의 클래스는 옵션을 돌려주는 생성기를 담지만, 여기서는 앞에서처럼 실패할 수 있는 `Gen`을 담습니다.
],
  "생성을 위한 타입클래스 (더 알아보기) 2": ```lean
namespace GenSTPlayground
```,
  "GenSizedSuchThat": ```lean
class GenSizedSuchThat (α : Type) (P : α → Prop) where
  arbitrarySizeST : Nat → Gen α
```,
  "GenSuchThat": ```lean
class GenSuchThat (α : Type) (P : α → Prop) where
  arbitraryST : Gen α
```,
  "생성을 위한 타입클래스 (더 알아보기) 3": ```lean
-- notation "genST " P => GenSuchThat.arbitraryST P
```,
  "GenSuchThatOfBounded": ```lean
instance genSuchThatOfBounded {α : Type} {P : α → Prop} [GenSizedSuchThat α P] :
    GenSuchThat α P where
  arbitraryST := Gen.sized (GenSizedSuchThat.arbitrarySizeST P)

end GenSTPlayground
```,
  // "SuchThat" 타입클래스 사용하기
  "\"SuchThat\" 타입클래스 사용하기 1": [
QuickChick은 이제 타입클래스 해소 메커니즘을 활용(하다 못해 남용)해서 약간의 흑마법을 부릴 수 있습니다. 다음 조건부 속성을 검사할 때, QuickChick은 이 타입클래스들로 `x = y`를 만족하는 값의 생성기를 찾아내 씁니다. Plausible로 같은 속성을 검사해 봅시다.
],
  "conditional_prop_example": [
```lean
def ConditionalPropExample : Prop :=
  ∀ (x y : Nat), x = y → x = y

#test ∀ (x y : Nat), x = y → x = y
```

#output(severity: "information", ```
Unable to find a counter-example
```)
],
  "\"SuchThat\" 타입클래스 사용하기 2": none,
  "\"SuchThat\" 타입클래스 사용하기 3": [
검사는 통과합니다. 하지만 Plausible은 `x = y`를 만족하는 값을 직접 만들지 않습니다. `x`와 `y`를 따로 생성한 뒤 사전 조건 `x = y`가 성립하지 않는 경우를 버리고(경우마다 최대 10번까지 다시 뽑습니다), 이렇게 버린 경우가 몇 개인지는 알려 주지 않습니다. `Testable.check`의 설정에 `traceDiscarded := true`를 주면 버린 경우를 볼 수 있습니다. 버리는 경우를 없애려면 사전 조건을 만족하는 값을 만드는 생성기를 직접 쓰고, 앞의 `TypedExp`처럼 그 생성기를 `Arbitrary` 인스턴스로 등록하면 됩니다.
],
  // 감사의 글
  "감사의 글 1": ```lean
end QC.TImp
```,
)

#timp(..side(ids, parts, tokens: tokens))

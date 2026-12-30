// References: 가변 참조의 타이핑: 이 판의 몫. 본문은 /common/plf/references.typ에 있고, 이 파일은 이 판의 레이블(ids),
// 이 판만의 블록(parts)을 줍니다 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/plf/references.typ": references
#show: chapter
#let linked = link-table(read("references.links.tsv"))

#let ids = (
  "References": <plf-References>,
  "정의": <plf-References-lab416>,
  "타입": <plf-References-lab418>,
  "항": <plf-References-lab419>,
  "타이핑 (미리 보기)": <plf-References-lab420>,
  "값과 치환": <plf-References-lab421>,
  "실용적인 측면": <plf-References-lab422>,
  "부수 효과와 순차 실행": <plf-References-lab423>,
  "참조와 별칭": <plf-References-lab424>,
  "공유 상태": <plf-References-lab425>,
  "객체": <plf-References-lab426>,
  "복합 타입에 대한 참조": <plf-References-lab428>,
  "널 참조": <plf-References-lab430>,
  "가비지 컬렉션": <plf-References-lab431>,
  "연산 의미론": <plf-References-lab433>,
  "위치": <plf-References-lab434>,
  "저장소": <plf-References-lab435>,
  "축약": <plf-References-lab436>,
  "타이핑": <plf-References-lab437>,
  "저장소 타이핑": <plf-References-lab438>,
  "타이핑 관계": <plf-References-lab440>,
  "성질": <plf-References-lab441>,
  "타입이 올바른 저장소": <plf-References-lab442>,
  "참조와 비종료": <plf-References-lab452>,
  "추가 연습문제": <plf-References-lab454>,
  "MoreStlc": <plf-MoreStlc>,
)

#let parts = (
  // References
  "References 1": [
지금까지 우리는 다양한 _순수_ 언어 기능을 살펴보았습니다. 함수 추상화, 숫자와 불리언 같은 기본 타입, 레코드와 배리언트 같은 구조화된 타입 등이 그것입니다. 이런 기능은 대부분의 프로그래밍 언어에서 뼈대를 이룹니다. Haskell 같은 순수 함수형 언어와 ML 같은 "대체로 함수형인" 언어는 물론이고, C 같은 명령형 언어와 Java, C`#`, Scala 같은 객체 지향 언어도 마찬가지입니다.
],
  "References 2": linked(1)[```coq
Set Warnings "-notation-overridden,-parsing,-deprecated-hint-without-locality".
Set Warnings "-deprecated-syntactic-definition".
From Stdlib Require Import Strings.String.
From Stdlib Require Import Init.Nat.
From Stdlib Require Import Arith.
From Stdlib Require Import PeanoNat.
From Stdlib Require Import Lia.
From PLF Require Import Maps.
From PLF Require Import Smallstep.
From Stdlib Require Import List. Import Datatypes.
Check length.

Import Nat.
```],
  // 정의
  "정의 1": [
거의 모든 프로그래밍 언어는 앞서 할당된 저장 공간의 내용을 바꾸는 대입 연산을 어떤 형태로든 제공합니다. (Rocq의 내부 언어인 Gallina는 보기 드문 예외입니다!)
],
  "정의 2": [
== 구문 <plf-References-lab417>
],
  "정의 3": linked(2)[```coq
Module STLCRef.
```],
  "정의 4": [
- 이 셀의 현재 값을 읽으려면 역참조 연산자(`!`)를 씁니다.

  예를 들어 `!(ref` `5)`는 `5`로 축약됩니다.
],
  // 타입
  "ty": [
#linked(3)[```coq
T ::= Nat
    | Unit
    | T → T
    | Ref T
```]

#linked(4)[```coq
Inductive ty : Type :=
  | Ty_Nat   : ty
  | Ty_Unit  : ty
  | Ty_Arrow : ty → ty → ty
  | Ty_Ref   : ty → ty.
```]
],
  // 항
  "tm": [
```
      t ::= ...              항
          | ref t              할당
          | !t                 역참조
          | t := t             대입
          | l                  위치
```

#linked(5)[```coq
Inductive tm  : Type :=
  (* 숫자를 갖춘 STLC: *)
  | tm_var    : string → tm
  | tm_app    : tm → tm → tm
  | tm_abs    : string → ty → tm → tm
  | tm_const  : nat → tm
  | tm_succ    : tm → tm
  | tm_pred    : tm → tm
  | tm_mult    : tm → tm → tm
  | tm_if₀  : tm → tm → tm → tm
  (* 새로운 항: *)
  | tm_unit   : tm
  | tm_ref    : tm → tm
  | tm_deref  : tm → tm
  | tm_assign : tm → tm → tm
  | tm_loc    : nat → tm.

Declare Custom Entry stlc_ty.
Declare Custom Entry stlc_tm.
Declare Scope stlc_scope.
Notation "x" := x (in custom stlc_ty at level 0, x global) : stlc_scope.

Notation "<{{ x }}>" := x (x custom stlc_ty).

Notation "( t )" := t (in custom stlc_ty at level 0, t custom stlc_ty) : stlc_scope.
Notation "S -> T" :=
  (Ty_Arrow S T) (in custom stlc_ty at level 99, right associativity) : stlc_scope.

Notation "$( t )" := t (in custom stlc_ty at level 0, t constr) : stlc_scope.

Notation "$( x )" := x (in custom stlc_tm at level 0, x constr, only parsing) : stlc_scope.
Notation "x" := x (in custom stlc_tm at level 0, x constr at level 0) : stlc_scope.
Notation "<{ e }>" := e (e custom stlc_tm at level 200) : stlc_scope.
Notation "( x )" := x (in custom stlc_tm at level 0, x custom stlc_tm) : stlc_scope.

Notation "x y" :=
  (tm_app x y) (in custom stlc_tm at level 10, left associativity)
  : stlc_scope.
Notation "\ x : t , y" :=
  (tm_abs x t y) (in custom stlc_tm at level 200, x global,
                     t custom stlc_ty,
                     y custom stlc_tm at level 200,
                     left associativity).
Coercion tm_var : string >-> tm.
Arguments tm_var _%_string.

Notation "'Nat'" := Ty_Nat (in custom stlc_ty at level 0).
Notation "'succ' x" := (tm_succ x) (in custom stlc_tm at level 10,
                                     x custom stlc_tm at level 0) : stlc_scope.
Notation "'pred' x" := (tm_pred x) (in custom stlc_tm at level 10,
                                     x custom stlc_tm at level 0) : stlc_scope.
Notation "x * y" := (tm_mult x y) (in custom stlc_tm at level 95,
                                      right associativity) : stlc_scope.
Notation "'if₀' x 'then' y 'else' z" :=
  (tm_if₀ x y z) (in custom stlc_tm at level 0,
                    x custom stlc_tm at level 0,
                    y custom stlc_tm at level 0,
                    z custom stlc_tm at level 0) : stlc_scope.

Coercion tm_const : nat >-> tm.

Notation "'Unit'" :=
  (Ty_Unit) (in custom stlc_ty at level 0) : stlc_scope.
Notation "'unit'" := tm_unit (in custom stlc_tm at level 0) : stlc_scope.

Notation "'Ref' t" :=
  (Ty_Ref t) (in custom stlc_ty at level 4).
Notation "'loc' x" := (tm_loc x) (in custom stlc_tm at level 2) : stlc_scope.
Notation "'ref' x" := (tm_ref x) (in custom stlc_tm at level 2) : stlc_scope.
Notation "'!' x " := (tm_deref x) (in custom stlc_tm at level 2) : stlc_scope.
Notation " e₁ ':=' e₂ " := (tm_assign e₁ e₂) (in custom stlc_tm at level 21) : stlc_scope.

Open Scope stlc_scope.
```]
],
  // 타이핑 (미리 보기)
  "타이핑 (미리 보기) 1": [
```
    Gamma |-- t₁ ∈ T₁
-------------------------  (T_Ref)
Gamma |-- ref t₁ ∈ Ref T₁
```

```
Gamma |-- t₁ ∈ Ref T₁
---------------------  (T_Deref)
 Gamma |-- !t₁ ∈ T₁
```

```
  Gamma |-- t₁ ∈ Ref T₂
    Gamma |-- t₂ ∈ T₂
-------------------------  (T_Assign)
Gamma |-- t₁ := t₂ : Unit
```
],
  // 값과 치환
  "value": linked(6)[```coq
Inductive value : tm → Prop :=
  | v_abs : ∀ x T₂ t₁,
      value <{\x:T₂, t₁}>
  | v_nat : ∀ n : nat ,
      value <{ n }>
  | v_unit :
      value <{ unit }>
  | v_loc : ∀ l,
      value <{ loc l }>.

Hint Constructors value : core.
```],
  "subst": linked(7)[```coq
Reserved Notation "'[' x ':=' s ']' t"
     (in custom stlc_tm at level 5, x global, s custom stlc_tm,
      t custom stlc_tm at next level, right associativity).

Fixpoint subst (x : string) (s : tm) (t : tm) : tm :=
  match t with
  (* 순수 STLC *)
  | tm_var y ⇒
      if String.eqb x y then s else t
  | <{\y:T, t₁}> ⇒
      if String.eqb x y then t else <{\y:T, [x:=s] t₁}>
  | <{t₁ t₂}> ⇒
      <{([x:=s] t₁) ([x:=s] t₂)}>
  (* 숫자 *)
  | tm_const _ ⇒
      t
  | <{succ t₁}> ⇒
      <{succ [x := s] t₁}>
  | <{pred t₁}> ⇒
      <{pred [x := s] t₁}>
  | <{t₁ × t₂}> ⇒
      <{ ([x := s] t₁) × ([x := s] t₂)}>
  | <{if₀ t₁ then t₂ else t₃}> ⇒
      <{if₀ [x := s] t₁ then [x := s] t₂ else [x := s] t₃}>
  (* 유닛 *)
  | <{ unit }> ⇒
    t
  (* 참조 *)
  | <{ ref t₁ }> ⇒
      <{ ref ([x:=s] t₁) }>
  | <{ !t₁ }> ⇒
      <{ !([x:=s] t₁) }>
  | <{ t₁ := t₂ }> ⇒
    <{ ([x:=s] t₁) := ([x:=s] t₂) }>
  | <{ loc _ }> ⇒
      t
  end

where "'[' x ':=' s ']' t" := (subst x s t) (in custom stlc_tm) : stlc_scope.
```],
  // 부수 효과와 순차 실행
  "부수 효과와 순차 실행 1": [
```
       r:=succ(!r); !r
```

라고 쓰면 다음 식의 약식 표기가 됩니다.

```
       (\x:Unit, !r) (r:=succ(!r)).
```
],
  "x": [
```
       r:=succ(!r); r:=succ(!r); r:=succ(!r); r:=succ(!r); !r
```

형식적으로는 순차 실행을 추상화와 적용으로 펼쳐지는 _유도 형식(derived form)_으로 도입하며, 이를 `tseq` 함수로 정의합니다.

#linked(8)[```coq
Definition x : string := "x".
Definition y : string := "y".
Definition z : string := "z".
Hint Unfold x : core.
Hint Unfold y : core.
Hint Unfold z : core.

Definition tseq t₁ t₂ :=
  <{ (\ x : Unit, t₂)  t₁ }>.

Notation "t₁ ; t₂" := (tseq t₁ t₂) (in custom stlc_tm at level 3) : stlc_scope.
```]
],
  // 참조와 별칭
  "참조와 별칭 1": ```
      let r = ref 5 in
      let s = r in
      s := 82;
      (!r)+1
```,
  "참조와 별칭 2": ```
      r := 5; r := !s
```,
  "참조와 별칭 3": ```
      r := !s
```,
  "참조와 별칭 4": ```
      let r = ref 0 in
      let s = r in
      r := 5; r := !s
```,
  // 공유 상태
  "공유 상태 1": ```
      let c = ref 0 in
      let incc = \_:Unit, (c := succ (!c); !c) in
      let decc = \_:Unit, (c := pred (!c); !c) in
      ...
```,
  "공유 상태 2": [
이 선언들이 있는 문맥에서 `incc`를 호출하면 `c`가 바뀌고, 그 변화는 `decc`를 호출하여 관측할 수 있습니다. 예를 들어 `...`를 `(incc` `unit;` `incc` `unit;` `decc` `unit)`으로 바꾸면 프로그램 전체의 결과는 `1`이 됩니다.
],
  // 객체
  "객체 1": ```
      newcounter =
          \_:Unit,
             let c = ref 0 in
             let incc = \_:Unit, (c := succ (!c); !c) in
             let decc = \_:Unit, (c := pred (!c); !c) in
             {i=incc, d=decc}
```,
  "객체 2": [
```
      let c1 = newcounter unit in
      let c2 = newcounter unit in
      // 이제 서로 다른 저장 셀 두 개를 할당했습니다!
      let r1 = c1.i unit in
      let r2 = c2.i unit in
      r2  // 2가 아니라 1이 나옵니다!
```

==== 연습문제: 별 1개, 표준, 선택 (store\_draw) <plf-References-lab427>

처음 두 `let`이 끝나고 세 번째 `let`이 막 시작하려는 실행 시점에서 저장소의 내용을 (종이에) 그려 보세요.

```coq
(* 여기를 채우세요 *)
☐
```
],
  // 복합 타입에 대한 참조
  "복합 타입에 대한 참조 1": ```
      equal =
        fix
          (\eq:Nat->Nat->Bool,
             \m:Nat, \n:Nat,
               if m=0 then iszero n
               else if n=0 then false
               else eq (pred m) (pred n))
```,
  "복합 타입에 대한 참조 2": ```
      newarray = \_:Unit, ref (\n:Nat,0)
```,
  "복합 타입에 대한 참조 3": ```
      lookup = \a:NatArray, \n:Nat, (!a) n
```,
  "복합 타입에 대한 참조 4": ```
      update = \a:NatArray, \m:Nat, \v:Nat,
                   let oldf = !a in
                   a := (\n:Nat, if equal m n then v else oldf n);
```,
  "manual_grade_for_compact_update": [
==== 연습문제: 별 2개, 표준, 특히 유용 (compact\_update) <plf-References-lab429>

`update`를 다음과 같이 더 간결하게 정의한다면

```
      update = \a:NatArray, \m:Nat, \v:Nat,
                  a := (\n:Nat, if equal m n then v else (!a) n)
```

똑같이 동작할까요?

#linked(9)[```coq
(* 여기를 채우세요 *)

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_compact_update : option (nat×string) := None.
☐
```]
],
  // 널 참조
  "널 참조 1": [
우리의 참조와 C 스타일의 가변 변수 사이에는 마지막으로 중요한 차이가 하나 더 있습니다. C 같은 언어에서는 힙을 가리키는 포인터를 담은 변수가 때때로 `NULL` 값을 가질 수 있습니다. 이런 "널 포인터"를 역참조하는 것은 오류이며, 그 결과 깔끔한 예외가 발생하거나(Java와 C`#`) 임의적이고 어쩌면 안전하지 않은 동작이 일어납니다(C와 C++ 같은 친척 언어). 널 포인터는 C 같은 언어에서 상당한 골칫거리입니다. 어떤 포인터든 널일 수 있다는 사실은 곧 프로그램 안의 어떤 역참조 연산이든 실패할 가능성이 있다는 뜻이기 때문입니다.
],
  "널 참조 2": [
먼저 합을 사용하여 _Logical Foundations_의 #xlink(<lf-Lists>)[Lists] 장에서 도입한 `option` 타입과 비슷한 것을 만들 수 있습니다. `Option` `T`를 `Unit` `+` `T`의 약식 표기로 정의합니다.
],
  // 가비지 컬렉션
  "가비지 컬렉션 1": [
이는 언어 설계에서의 취향 문제만은 _아닙니다_. 명시적인 해제 연산이 있으면 타입 안전성을 달성하기가 극도로 어렵습니다.
],
  "manual_grade_for_type_safety_violation": [
==== 연습문제: 별 2개, 표준 (type\_safety\_violation) <plf-References-lab432>

이로 인해 어떻게 타입 안전성이 깨질 수 있는지 보이세요.

#linked(10)[```coq
(* 여기를 채우세요 *)

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_type_safety_violation : option (nat×string) := None.
☐
```]
],
  // 저장소
  "store": linked(11)[```coq
Definition store := list tm.
```],
  "store_lookup": linked(12)[```coq
Definition store_lookup (n:nat) (st:store) :=
  nth n st <{ unit }>.
```],
  "replace": [
#linked(13)[```coq
Fixpoint replace {A:Type} (n:nat) (x:A) (l:list A) : list A :=
  match l with
  | nil    ⇒ nil
  | h :: t ⇒
    match n with
    | O    ⇒ x :: t
    | S n' ⇒ h :: replace n' x t
    end
  end.
```]

예상할 수 있듯이 `replace`에 관한 기술적인 보조정리도 몇 가지 필요합니다. 증명은 간단합니다.

#linked(14)[```coq
Lemma replace_nil : ∀ A n (x:A),
  replace n x nil = nil.
Proof.
  destruct n; auto.
Qed.

Lemma length_replace : ∀ A n x (l:list A),
  length (replace n x l) = length l.
Proof with auto.
  intros A n x l. generalize dependent n.
  induction l; intros n.
    destruct n...
    destruct n...
      simpl. rewrite IHl...
Qed.

Lemma lookup_replace_eq : ∀ l t st,
  l < length st →
  store_lookup l (replace l t st) = t.
Proof with auto.
  intros l t st.
  unfold store_lookup.
  generalize dependent l.
  induction st as [|t' st']; intros l Hlen.
  - (* st =  *)
   inversion Hlen.
  - (* st = t' :: st' *)
    destruct l; simpl...
    apply IHst'. simpl in Hlen. lia.
Qed.

Lemma lookup_replace_neq : ∀ l₁ l₂ t st,
  l₁ ≠ l₂ →
  store_lookup l₁ (replace l₂ t st) = store_lookup l₁ st.
Proof with auto.
  unfold store_lookup.
  induction l₁ as [|l₁']; intros l₂ t st Hneq.
  - (* l₁ = 0 *)
    destruct st.
    + (* st =  *) rewrite replace_nil...
    + (* st = _ :: _ *) destruct l₂... contradict Hneq...
  - (* l₁ = S l₁' *)
    destruct st as [|t₂ st₂].
    + (* st =  *) destruct l₂...
    + (* st = t2 :: st2 *)
      destruct l₂...
      simpl; apply IHl1'...
Qed.
```]
],
  // 축약
  "축약 1": [
이제 새 구성 요소에 대한 규칙을 제시할 수 있습니다.

```
------------------------------  (ST_RefValue)
ref v / st --> loc |st| / st,v
```

```
    t₁ / st --> t₁' / st'
-----------------------------  (ST_Ref)
ref t₁ / st --> ref t₁' / st'
```

```
             l < |st|
----------------------------------  (ST_DerefLoc)
!(loc l) / st --> lookup l st / st
```

```
 t₁ / st --> t₁' / st'
-----------------------  (ST_Deref)
!t₁ / st --> !t₁' / st'
```

```
                l < |st|
-----------------------------------------  (ST_Assign)
loc l := v / st --> unit / replace l v st
```

```
      t₁ / st --> t₁' / st'
---------------------------------  (ST_Assign1)
t₁ := t₂ / st --> t₁' := t₂ / st'
```

```
      t₂ / st --> t₂' / st'
---------------------------------  (ST_Assign2)
v₁ := t₂ / st --> v₁ := t₂' / st'
```
],
  "축약 2": [
```
              value v₂
-------------------------------------  (ST_AppAbs)
(\x:T₂,t₁) v₂ / st --> [x:=v₂]t₁ / st
```

```
   t₁ / st --> t₁' / st'
---------------------------  (ST_App1)
t₁ t₂ / st --> t₁' t₂ / st'
```

```
value v₁     t₂ / st --> t₂' / st'
----------------------------------  (ST_App2)
   v₁ t₂ / st --> v₁ t₂' / st'
```
],
  "축약 3": [
이제 `ref` 식을 축약한 결과는 새로운 위치가 됩니다. 항의 구문과 값의 집합에 위치를 포함한 것은 이 때문입니다. 반드시 짚어 두어야 할 점은, 항의 구문을 이렇게 확장했다고 해서 _프로그래머_가 명시적이고 구체적인 위치가 들어간 항을 직접 쓰기를 의도하는 것은 아니라는 것입니다. 그런 항은 축약 도중의 중간 결과로만 나타납니다. 이상해 보일 수도 있지만, 이는 모든 축약 단계의 결과를 수정된 _항_으로 나타내기로 한 우리의 설계 결정에서 자연스럽게 따라 나옵니다. 만약 바인딩된 식별자의 값을 담는 명시적인 스택이 있는 것처럼 좀 더 "기계 같은" 모델을 택했다면, 허용되는 값의 집합에 위치를 추가한다는 발상이 더 자연스러워 보였을 것입니다.
],
  "축약 4": [
```
 t₁ / st --> t₁' / st'
-----------------------  (ST_Deref)
!t₁ / st --> !t₁' / st'
```

`t₁`의 축약이 끝나면 `!l` 꼴의 식이 남아야 하며, 여기서 `l`은 어떤 위치입니다. (함수나 `unit` 같은 다른 종류의 값을 역참조하려는 항은 잘못된 것이며, 현재 할당된 저장소의 크기 `|st|`보다 큰 위치를 역참조하려는 항도 마찬가지입니다. 이런 경우 축약 규칙은 그냥 막혀 버립니다. 아래에서 확립할 타입 안전성 성질들은 타입이 올바른 항이 절대 이런 식으로 잘못 동작하지 않음을 보장해 줍니다.)

```
             l < |st|
----------------------------------  (ST_DerefLoc)
!(loc l) / st --> lookup l st / st
```
],
  "축약 5": [
```
      t₁ / st --> t₁' / st'
---------------------------------  (ST_Assign1)
t₁ := t₂ / st --> t₁' := t₂ / st'
```

```
      t₂ / st --> t₂' / st'
---------------------------------  (ST_Assign2)
v₁ := t₂ / st --> v₁ := t₂' / st'
```
],
  "축약 6": ```
             l < |st|
-----------------------------------  (ST_Assign)
loc l := v / st --> unit / [l:=v]st
```,
  "축약 7": ```
    t₁ / st --> t₁' / st'
-----------------------------  (ST_Ref)
ref t₁ / st --> ref t₁' / st'
```,
  "축약 8": ```
------------------------------  (ST_RefValue)
ref v / st --> loc |st| / st,v
```,
  "step": [
#linked(15)[```coq
Inductive step : tm × store → tm × store → Prop :=
  | ST_AppAbs : ∀ x T₂ t₁ v₂ st,
         value v₂ →
         <{ (\x : T₂, t₁) v₂ }> / st --> <{ [x := v₂] t₁ }> / st
  | ST_App1 : ∀ t₁ t₁' t₂ st st',
         t₁ / st --> t₁' / st' →
         <{ t₁ t₂ }> / st --> <{ t₁' t₂ }> / st'
  | ST_App2 : ∀ v₁ t₂ t₂' st st',
         value v₁ →
         t₂ / st --> t₂' / st' →
         <{ v₁ t₂ }> / st --> <{ v₁ t₂' }> / st'
  (* 숫자 *)
  | ST_SuccNat : ∀ (n : nat) st,
         <{ succ n }> / st --> tm_const (S n) / st
  | ST_Succ : ∀ t₁ t₁' st st',
         t₁ / st --> t₁' / st' →
         <{ succ t₁ }> / st --> <{ succ t₁' }> / st'
  | ST_PredNat : ∀ (n : nat) st,
         <{ pred n }> / st --> tm_const (n - 1) / st
  | ST_Pred : ∀ t₁ t₁' st st',
         t₁ / st --> t₁' / st' →
         <{ pred t₁ }> / st --> <{ pred t₁' }> / st'
  | ST_MultNats : ∀ (n₁ n₂ : nat) st,
      <{ n₁ × n₂ }> / st -->  tm_const (n₁ × n₂) / st
  | ST_Mult1 : ∀ t₁ t₂ t₁' st st',
         t₁ / st --> t₁' / st' →
         <{ t₁ × t₂ }> / st --> <{ t₁' × t₂ }> / st'
  | ST_Mult2 : ∀ v₁ t₂ t₂' st st',
         value v₁ →
         t₂ / st --> t₂' / st' →
         <{ v₁ × t₂ }> / st --> <{ v₁ × t₂' }> / st'
  | ST_If₀ : ∀ t₁ t₁' t₂ t₃ st st',
         t₁ / st --> t₁' / st' →
         <{ if₀ t₁ then t₂ else t₃ }> / st --> <{ if₀ t₁' then t₂ else t₃ }> / st'
  | ST_If0_Zero : ∀ t₂ t₃ st,
         <{ if₀ 0 then t₂ else t₃ }> / st --> t₂ / st
  | ST_If0_Nonzero : ∀ n t₂ t₃ st,
         <{ if₀ $(S n) then t₂ else t₃ }> / st --> t₃ / st
  (* 참조 *)
  | ST_RefValue : ∀ v st,
         value v →
         <{ ref v }> / st --> <{ loc $(length st) }> / (st ++ v::nil)
  | ST_Ref : ∀ t₁ t₁' st st',
         t₁ / st --> t₁' / st' →
         <{ ref t₁ }> /  st --> <{ ref t₁' }> /  st'
  | ST_DerefLoc : ∀ st l,
         l < length st →
         <{ !(loc l) }> / st --> <{ $(store_lookup l st) }> / st
  | ST_Deref : ∀ t₁ t₁' st st',
         t₁ / st --> t₁' / st' →
         <{ ! t₁ }> / st --> <{ ! t₁' }> / st'
  | ST_Assign : ∀ v l st,
         value v →
         l < length st →
         <{ (loc l) := v }> / st --> <{ unit }> / replace l v st
  | ST_Assign1 : ∀ t₁ t₁' t₂ st st',
         t₁ / st --> t₁' / st' →
         <{ t₁ := t₂ }> / st --> <{ t₁' := t₂ }> / st'
  | ST_Assign2 : ∀ v₁ t₂ t₂' st st',
         value v₁ →
         t₂ / st --> t₂' / st' →
         <{ v₁ := t₂ }> / st --> <{ v₁ := t₂' }> / st'

where "t '/' st '-->' t' '/' st'" := (step (t,st) (t',st')).
```]

여기서 조금 보기 흉한 점 하나에 유의하세요. `ST_RefValue` 규칙에서는 상태를 확장할 때 더 자연스러운 `st` `++` `[v]` 대신 `st` `++` `v::nil`이라고 씁니다. 그 이유는 우리가 치환에 정의한 표기법이 대괄호를 써서 표준 라이브러리의 리스트 표기법과 충돌하기 때문입니다.

#linked(16)[```coq
Hint Constructors step : core.

Definition multistep := (multi step).
Notation "t '/' st '-->*' t' '/' st'" :=
               (multistep (t,st) (t',st'))
               (at level 40, st at level 39, t' at level 39).
```]
],
  // 타이핑
  "context": linked(17)[```coq
Definition context := partial_map ty.
```],
  // 저장소 타이핑
  "저장소 타이핑 1": ```
Gamma |-- lookup l st : T₁
--------------------------
 Gamma |-- loc l : Ref T₁
```,
  "저장소 타이핑 2": ```
Gamma; st |-- lookup l st : T₁
------------------------------
 Gamma; st |-- loc l : Ref T₁
```,
  "cyclic_store": [
하지만 이 규칙으로는 충분하지 않습니다. 우선 타입 검사가 상당히 비효율적입니다. 위치 `l`의 타입을 계산하려면 `l`의 현재 내용 `v`의 타입을 계산해야 하기 때문입니다. `l`이 항 `t`에 여러 번 나타나면, `t`에 대한 타이핑 유도를 구성하는 동안 `v`의 타입을 여러 번 다시 계산하게 됩니다. 더 나쁜 것은, `v` 자체가 위치를 담고 있다면 _그 위치들_의 타입도 나타날 때마다 다시 계산해야 한다는 점입니다. 더 나쁜 것은, 저장소에 _순환_이 있으면 제안한 위치 타이핑 규칙으로는 아무것도 유도하지 못할 수도 있다는 점입니다. 예를 들어 다음 저장소에 대해서는 위치 `0`에 대한 유한한 타이핑 유도가 존재하지 않습니다.

```
   [\x:Nat, (!(loc 1)) x, \x:Nat, (!(loc 0)) x]
```

==== 연습문제: 별 3개, 표준 (cyclic\_store) <plf-References-lab439>

축약하면 바로 이 순환 저장소를 만들어 내는 항을 찾을 수 있나요?

#linked(18)[```coq
Theorem cyclic_store:
  ∃ t,
    t / nil -->*
    <{ unit }> / (<{ \x:Nat, (!(loc 1)) x }> :: <{ \x:Nat, (!(loc 0)) x }> :: nil).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]
],
  "store_ty": [
#linked(19)[```coq
Definition store_ty := list ty.
```]

`store_Tlookup` 함수는 특정 인덱스에 있는 타입을 가져옵니다.

#linked(20)[```coq
Definition store_Tlookup (n:nat) (ST:store_ty) :=
  nth n ST <{{ Unit }}>.
```]
],
  "저장소 타이핑 3": ```
                   l < |ST|
----------------------------------------------
Gamma; ST |-- loc l : Ref (store_Tlookup l ST)
```,
  // 타이핑 관계
  "has_type": [
```
                   l < |ST|
----------------------------------------------  (T_Loc)
Gamma; ST |-- loc l : Ref (store_Tlookup l ST)
```

```
    Gamma; ST |-- t₁ : T₁
-----------------------------  (T_Ref)
Gamma; ST |-- ref t₁ : Ref T₁
```

```
Gamma; ST |-- t₁ : Ref T₁
-------------------------  (T_Deref)
 Gamma; ST |-- !t₁ : T₁
```

```
  Gamma; ST |-- t₁ : Ref T₂
    Gamma; ST |-- t₂ : T₂
-----------------------------  (T_Assign)
Gamma; ST |-- t₁ := t₂ : Unit
```

#linked(21)[```coq
Inductive has_type (ST : store_ty) : context → tm → ty → Prop :=
  | T_Var : ∀ Gamma x T₁,
      Gamma x = Some T₁ →
      <{ Gamma / ST |-- x \in T₁ }>
  | T_Abs : ∀ Gamma x T₁ T₂ t₁,
      <{ x ⊢> T₂; Gamma  / ST |-- t₁ \in T₁ }> →
      <{ Gamma / ST |-- \x:T₂, t₁ \in T₂ → T₁ }>
  | T_App : ∀ T₁ T₂ Gamma t₁ t₂,
      <{ Gamma / ST |-- t₁ \in T₂ → T₁ }> →
      <{ Gamma / ST |-- t₂ \in T₂ }> →
      <{ Gamma / ST |-- t₁ t₂ \in T₁ }>
  | T_Nat : ∀ Gamma (n : nat),
      <{ Gamma / ST |-- n \in Nat }>
  | T_Succ : ∀ Gamma t₁,
      <{ Gamma / ST |-- t₁ \in Nat }> →
      <{ Gamma / ST |-- succ t₁ \in Nat }>
  | T_Pred : ∀ Gamma t₁,
      <{ Gamma / ST |-- t₁ \in Nat }> →
      <{ Gamma / ST |-- pred t₁ \in Nat }>
  | T_Mult : ∀ Gamma t₁ t₂,
      <{ Gamma / ST |-- t₁ \in Nat }> →
      <{ Gamma / ST |-- t₂ \in Nat }> →
      <{ Gamma / ST |-- t₁ × t₂ \in Nat }>
  | T_If₀ : ∀ Gamma t₁ t₂ t₃ T₀,
      <{ Gamma / ST |-- t₁ \in Nat }> →
      <{ Gamma / ST |-- t₂ \in T₀ }> →
      <{ Gamma / ST |-- t₃ \in T₀ }> →
      <{ Gamma / ST |-- if₀ t₁ then t₂ else t₃ \in T₀ }>
  | T_Unit : ∀ Gamma,
      <{ Gamma / ST |-- unit \in Unit }>
  | T_Loc : ∀ Gamma l,
      l < length ST →
      <{ Gamma / ST |-- (loc l) \in Ref $(store_Tlookup l ST) }>
  | T_Ref : ∀ Gamma t₁ T₁,
      <{ Gamma / ST |-- t₁ \in T₁ }> →
      <{ Gamma / ST |-- (ref t₁) \in Ref T₁ }>
  | T_Deref : ∀ Gamma t₁ T₁,
      <{ Gamma / ST |-- t₁ \in Ref T₁ }> →
      <{ Gamma / ST |-- (! t₁) \in T₁ }>
  | T_Assign : ∀ Gamma t₁ t₂ T₂,
      <{ Gamma / ST |-- t₁ \in Ref T₂ }> →
      <{ Gamma / ST |-- t₂ \in T₂ }> →
      <{ Gamma / ST |-- (t₁ := t₂) \in Unit }>

where "<{ Gamma '/' ST '|--' t '∈' T }>" := (has_type ST Gamma t T).

Hint Constructors has_type : core.
```]
],
  // 성질
  "성질 1": [
마지막 과제는 표준적인 타입 안전성 성질들이 참조를 갖춘 STLC에서도 여전히 성립하는지 확인하는 것입니다. 진행 정리("타입이 올바른 항은 막히지 않는다")는 STLC에서와 거의 같게 진술하고 증명할 수 있습니다. 새 구성 요소를 처리하기 위해 증명에 간단한 경우 몇 가지만 추가하면 됩니다. 보존 정리는 조금 더 흥미로우므로 이것부터 살펴봅시다.
],
  // 타입이 올바른 저장소
  "preservation_wrong": [
축약 관계(시작 저장소와 끝 저장소)와 타이핑 관계(저장소 타이핑)를 모두 확장했으므로, 보존의 진술도 이 매개변수들을 포함하도록 바꾸어야 합니다. 하지만 저장소와 저장소 타이핑이 서로 어떻게 관련되는지 아무 말 없이 그냥 추가할 수는 없음이 분명합니다. 즉 다음은 틀렸습니다.

#linked(22)[```coq
Theorem preservation_wrong : ∀ ST T t st t' st',
  <{ empty / ST |-- t \in T }> →
  t / st --> t' / st' →
  <{ empty / ST |-- t' \in T }>.
Abort.
```]

저장소에 있는 값들의 타입에 관한 어떤 가정 집합에 대해 타입 검사를 한 다음, 이 가정을 위반하는 저장소에서 축약하면 그 결과는 재앙이 될 것입니다. 저장소 `st`의 각 위치 `l`에 있는 항이 `ST`의 위치 `l`에 있는 타입을 가지면, 저장소 `st`가 저장소 타이핑 `ST`에 대해 _타입이 올바르다_고 합니다. 위치에 저장되는 것은 닫힌 항뿐이므로(왜일까요?) 빈 문맥에서 타입을 매기는 것으로 충분합니다. 다음 `store_well_typed` 정의가 이를 형식화합니다.

#linked(23)[```coq
Definition store_well_typed (ST:store_ty) (st:store) :=
  length ST = length st ∧
  (∀ l, l < length st →
     <{ empty / ST |-- $(store_lookup l st)
                           \in $(store_Tlookup l ST) }>).
```]

비형식적으로는 `store_well_typed` `ST` `st`를 `ST` `|--` `st`라고 쓰겠습니다.
],
  "타입이 올바른 저장소 1": [
==== 연습문제: 별 3개, 표준 (store\_not\_unique) <plf-References-lab443>
],
  "연습문제 store_not_unique": body => body,
  "store_not_unique": none,
  "preservation_lesswrong": [
#linked(24)[```coq
(* 여기를 채우세요 *)

Theorem store_not_unique:
  ∃ st, ∃ ST₁, ∃ ST₂,
    store_well_typed ST₁ st ∧
    store_well_typed ST₂ st ∧
    ST₁ ≠ ST₂.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

이제 원하는 보존 성질에 좀 더 가까운 것을 진술할 수 있습니다.

#linked(25)[```coq
Theorem preservation_lesswrong : ∀ ST T t st t' st',
  <{ empty / ST |-- t \in T }> →
  t / st --> t' / st' →
  store_well_typed ST st →
  <{ empty / ST |-- t' \in T }>.
Abort.
```]
],
  "extends": [
예를 들어 항 `ref` `5`는 빈 문맥과 빈 저장소 타이핑에서 타입을 매길 수 있지만, 이 항은 `loc` `0`으로 한 단계 진행하고, `loc` `0`은 빈 저장소 타이핑으로는 타입을 매길 수 없습니다.

=== 저장소 타이핑의 확장 <plf-References-lab444>

축약 도중에 저장소의 크기가 커질 수 있으므로, 분명히 저장소 _타이핑_도 축약 도중에 커질 수 있도록 허용해야 합니다. 이것이 다음 정의의 동기입니다. `ST'`의 내용이 그저 `ST`의 끝에 새 타입 몇 개를 덧붙인 것일 때, 저장소 타입 `ST'`에 대해 `ST`를 _확장한다_고 말합니다.

#linked(26)[```coq
Inductive extends : store_ty → store_ty → Prop :=
  | extends_nil  : ∀ ST',
      extends ST' nil
  | extends_cons : ∀ x ST' ST,
      extends ST' ST →
      extends (x::ST') (x::ST).
```]

예를 들어 타입이 `Nat`인 위치 하나만 있는 저장소 타이핑 `[Nat]` 은 빈 저장소 타이핑을 확장합니다.

#linked(27)[```coq
Hint Constructors extends : core.
```]

확장된 문맥에 관한 기술적인 보조정리가 몇 가지 필요합니다.

첫째, 확장된 저장소 타이핑에서 타입을 조회하면 원래 저장소 타이핑에서와 같은 결과가 나옵니다.

#linked(28)[```coq
Lemma extends_lookup : ∀ l ST ST',
  l < length ST →
  extends ST' ST →
  store_Tlookup l ST' = store_Tlookup l ST.
Proof with auto.
  intros l ST.
  generalize dependent l.
  induction ST as [|a ST₂]; intros l ST' Hlen HST'.
  - (* nil *) inversion Hlen.
  - (* cons *) unfold store_Tlookup in ×.
    destruct ST'.
    + (* ST' = nil *) inversion HST'.
    + (* ST' = a' :: ST'2 *)
      inversion HST'; subst.
      destruct l as [|l'].
      × (* l = 0 *) auto.
      × (* l = S l' *) simpl. apply IHST2...
        simpl in Hlen; lia.
Qed.
```]

다음으로, `ST`를 확장하는 저장소 타이핑 `ST'`에 대해, `ST'`의 길이는 `ST`의 길이 이상입니다.

#linked(29)[```coq
Lemma length_extends : ∀ l ST ST',
  l < length ST →
  extends ST' ST →
  l < length ST'.
Proof with eauto.
  intros. generalize dependent l. induction H₀; intros l Hlen.
    - inversion Hlen.
    - simpl in ×.
      destruct l; try lia.
        apply →Nat.succ_lt_mono. apply IHextends. lia.
Qed.
```]
],
  "extends_app": [
#linked(30)[```coq
Lemma extends_app : ∀ ST T,
  extends (ST ++ T) ST.
Proof.
  induction ST; intros T.
  auto.
  simpl. auto.
Qed.

Lemma extends_refl : ∀ ST,
  extends ST ST.
Proof.
  induction ST; auto.
Qed.
```]

=== 드디어, 보존 <plf-References-lab445>

이제 타입 보존 성질의 최종적이고 올바른 진술을 제시할 수 있습니다.

#linked(31)[```coq
Definition preservation_theorem := ∀ ST t t' T st st',
  <{ empty / ST |-- t \in T }> →
  store_well_typed ST st →
  t / st --> t' / st' →
  ∃ ST',
     extends ST' ST ∧
     <{ empty / ST' |-- t' \in T }> ∧
     store_well_typed ST' st'.
```]

보존 정리가 주장하는 것은 `ST`를 확장하는(즉 모든 기존 위치의 값에 대해 `ST`와 일치하는) _어떤_ 저장소 타이핑 `ST'`의 존재와, 새 항 `t'`의 타입이 그 `ST'`에 대해 올바르다는 사실뿐이며, `ST'`의 정체가 정확히 무엇인지는 알려 주지 않는다는 점에 유의하세요. 물론 직관적으로는 `ST'`의 자리에 `ST`가 오거나, 아니면 정확히 `ST` `++` `T₁::nil`이 온다는 것이 분명합니다. 여기서 `T₁`은 확장된 저장소 `st` `++` `v₁::nil`에 있는 값 `v₁`의 타입입니다. 하지만 이를 명시적으로 진술하면 정리의 진술이 복잡해질 뿐 더 유용해지지는 않습니다. 위의 더 약한 버전도 (결론이 가설을 함의하므로) 이미 "크랭크를 돌리듯" 반복 적용하여 모든 축약 단계의 _순차_가 타입의 올바름을 보존한다고 결론 내리기에 알맞은 형태이기 때문입니다. 이것을 진행 성질과 결합하면 "타입이 올바른 프로그램은 결코 잘못되지 않는다"는 익숙한 보장을 얻습니다.
],
  "타입이 올바른 저장소 2": [
=== 치환 보조정리 <plf-References-lab446>
],
  "weakening": [
#linked(32)[```coq
Lemma weakening : ∀ Gamma Gamma' ST t T,
     includedin Gamma Gamma' →
     <{ Gamma / ST |-- t \in T }> →
     <{ Gamma' / ST |-- t \in T }>.
Proof.
  intros Gamma Gamma' ST t T H Ht.
  generalize dependent Gamma'.
  induction Ht; eauto using includedin_update.
Qed.

Lemma weakening_empty : ∀ Gamma ST t T,
     <{ empty / ST |-- t \in T }> →
     <{ Gamma / ST |-- t \in T }>.
Proof.
  intros Gamma ST t T.
  eapply weakening.
  discriminate.
Qed.

Lemma substitution_preserves_typing : ∀ Gamma ST x U t v T,
  <{ x ⊢> U; Gamma / ST |-- t \in T }> →
  <{ empty / ST |-- v \in U }>  →
  <{ Gamma / ST |-- [x:=v]t \in T }>.
Proof.
  intros Gamma ST x U t v T Ht Hv.
  generalize dependent Gamma. generalize dependent T.
  induction t; intros T Gamma H;
  (* 각 경우에서 H의 유도를 얻어 내려 합니다 *)
    inversion H; clear H; subst; simpl; eauto.
  - (* var *)
    rename s into y. destruct (String.eqb_spec x y); subst.
    + (* x=y *)
      rewrite update_eq in H₂.
      injection H₂ as H₂; subst.
      apply weakening_empty. assumption.
    + (* x<>y *)
      apply T_Var. rewrite update_neq in H₂; auto.
  - (* abs *)
    rename s into y.
    destruct (String.eqb_spec x y); subst; apply T_Abs.
    + (* x=y *)
      rewrite update_shadow in H₅. assumption.
    + (* x<>y *)
      apply IHt.
      rewrite update_permute; auto.
Qed.
```]

=== 대입은 저장소 타이핑을 보존한다 <plf-References-lab447>
],
  "assign_pres_store_typing": [
#linked(33)[```coq
Lemma assign_pres_store_typing : ∀ ST st l t,
  l < length st →
  store_well_typed ST st →
  <{ empty / ST |-- t \in $(store_Tlookup l ST) }> →
  store_well_typed ST (replace l t st).
Proof with auto.
  intros ST st l t Hlen HST Ht.
  inversion HST; subst.
  split. rewrite length_replace...
  intros l' Hl'.
  destruct (l' =? l) eqn: Heqll'.
  - (* l' = l *)
    apply eqb_eq in Heqll'; subst.
    rewrite lookup_replace_eq...
  - (* l' <> l *)
    apply eqb_neq in Heqll'.
    rewrite lookup_replace_neq...
    rewrite length_replace in Hl'.
    apply H₀...
Qed.
```]

=== 저장소에 대한 약화 <plf-References-lab448>
],
  "store_weakening": [
#linked(34)[```coq
Lemma store_weakening : ∀ Gamma ST ST' t T,
  extends ST' ST →
  <{ Gamma / ST |-- t \in T }> →
  <{ Gamma / ST' |-- t \in T }>.
Proof with eauto.
  intros. induction H₀; eauto.
  - (* T_Loc *)
    rewrite <- (extends_lookup _ _ ST')...
    apply T_Loc.
    eapply length_extends...
Qed.
```]

`store_weakening` 보조정리를 사용하면, 어떤 저장소가 저장소 타이핑에 대해 타입이 올바를 때, 그 저장소를 새 항 `t`로 확장한 것도 저장소 타이핑을 `t`의 타입으로 확장한 것에 대해 여전히 타입이 올바르다는 것을 증명할 수 있습니다.

#linked(35)[```coq
Lemma store_well_typed_app : ∀ ST st t₁ T₁,
  store_well_typed ST st →
  <{ empty / ST |-- t₁ \in T₁ }> →
  store_well_typed (ST ++ T₁::nil) (st ++ t₁::nil).
Proof with auto.
  intros.
  unfold store_well_typed in ×.
  destruct H as [Hlen Hmatch].
  rewrite app_length, add_comm. simpl.
  rewrite app_length, add_comm. simpl.
  split...
  - (* 타입이 일치함. *)
    intros l Hl.
    unfold store_lookup, store_Tlookup.
    apply le_lt_eq_dec in Hl; destruct Hl as [Hlt | Heq].
    + (* l < length st *)
      apply <-Nat.succ_lt_mono in Hlt.
      rewrite !app_nth1...
      × apply store_weakening with ST. apply extends_app.
        apply Hmatch...
      × rewrite Hlen...
    + (* l = length st *)
      injection Heq as Heq; subst.
      rewrite app_nth2; try lia.
      rewrite <- Hlen.
      rewrite sub_diag. simpl.
      apply store_weakening with ST...
      { apply extends_app. }
      rewrite app_nth2; [|lia].
      rewrite sub_diag. simpl. assumption.
Qed.
```]

=== 보존! <plf-References-lab449>

모든 준비를 제대로 갖추었으니, 보존의 증명은 사실 꽤 간단합니다.

기술적인 보조정리 하나로 시작합니다.

#linked(36)[```coq
Lemma nth_eq_last : ∀ A (l:list A) x d,
  nth (length l) (l ++ x::nil) d = x.
Proof.
  induction l; intros; [ auto | simpl; rewrite IHl; auto ].
Qed.
```]

그리고 드디어 보존 정리입니다.

#linked(37)[```coq
Theorem preservation : ∀ ST t t' T st st',
  <{ empty / ST |-- t \in T }> →
  store_well_typed ST st →
  t / st --> t' / st' →
  ∃ ST',
     extends ST' ST ∧
     <{ empty / ST' |-- t' \in T }> ∧
     store_well_typed ST' st'.
Proof with eauto using store_weakening, extends_refl.
  remember empty as Gamma.
  intros ST t t' T st st' Ht.
  generalize dependent t'.
  induction Ht; intros t' HST Hstep;
    subst; try solve_by_invert; inversion Hstep; subst;
    try (eauto using store_weakening, extends_refl).
  (* T_App *)
  - (* ST_AppAbs *) ∃ ST.
    inversion Ht₁; subst.
    split; try split... eapply substitution_preserves_typing...
  - (* ST_App1 *)
    eapply IHHt1 in H₀...
    destruct H₀ as [ST' [Hext [Hty Hsty]]].
    ∃ ST'...
  - (* ST_App2 *)
    eapply IHHt2 in H₅...
    destruct H₅ as [ST' [Hext [Hty Hsty]]].
    ∃ ST'...
  - (* T_Succ *)
    + (* ST_Succ *)
      eapply IHHt in H₀...
      destruct H₀ as [ST' [Hext [Hty Hsty]]].
      ∃ ST'...
  - (* T_Pred *)
    + (* ST_Pred *)
      eapply IHHt in H₀...
      destruct H₀ as [ST' [Hext [Hty Hsty]]].
      ∃ ST'...
  (* T_Mult *)
  - (* ST_Mult1 *)
    eapply IHHt1 in H₀...
    destruct H₀ as [ST' [Hext [Hty Hsty]]].
    ∃ ST'...
  - (* ST_Mult2 *)
    eapply IHHt2 in H₅...
    destruct H₅ as [ST' [Hext [Hty Hsty]]].
    ∃ ST'...
  - (* T_If₀ *)
    + (* ST_If0_1 *)
      eapply IHHt1 in H₀...
      destruct H₀ as [ST' [Hext [Hty Hsty]]].
      ∃ ST'. split...
  (* T_Ref *)
  - (* ST_RefValue *)
    ∃ (ST ++ T₁::nil).
    inversion HST; subst.
    split.
    { apply extends_app. }
    split.
    { replace <{{ Ref T₁ }}>
        with <{{ Ref $(store_Tlookup (length st) (ST ++ T₁::nil)) }}>.
      { apply T_Loc.
        rewrite <- H. rewrite app_length, add_comm. simpl. lia. }
      unfold store_Tlookup. rewrite <- H. rewrite nth_eq_last.
      reflexivity. }
    apply store_well_typed_app; assumption.
  - (* ST_Ref *)
    eapply IHHt in H₀...
    destruct H₀ as [ST' [Hext [Hty Hsty]]].
    ∃ ST'...
  (* T_Deref *)
  - (* ST_DerefLoc *)
    ∃ ST. split; try split...
    destruct HST as [_ Hsty].
    replace T₁ with (store_Tlookup l ST).
    apply Hsty...
    inversion Ht; subst...
  - (* ST_Deref *)
    eapply IHHt in H₀...
    destruct H₀ as [ST' [Hext [Hty Hsty]]].
    ∃ ST'...
  (* T_Assign *)
  - (* ST_Assign *)
    ∃ ST. split; try split...
    eapply assign_pres_store_typing...
    inversion Ht₁; subst...
  - (* ST_Assign1 *)
    eapply IHHt1 in H₀...
    destruct H₀ as [ST' [Hext [Hty Hsty]]].
    ∃ ST'...
  - (* ST_Assign2 *)
    eapply IHHt2 in H₅...
    destruct H₅ as [ST' [Hext [Hty Hsty]]].
    ∃ ST'...
Qed.
```]

==== 연습문제: 별 3개, 표준, 선택 (preservation\_informal) <plf-References-lab450>
],
  "연습문제 preservation_informal": body => body,
  "manual_grade_for_preservation_informal": [
`(* 여기를 채우세요 *)`

#linked(38)[```coq
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_preservation_informal : option (nat×string) := None.
☐
```]

=== 진행 <plf-References-lab451>

앞서 말했듯이 이 시스템의 진행은 증명하기가 꽤 쉽습니다. 증명은 STLC의 진행 증명과 아주 비슷하며, 새로운 구문 구성 요소를 위한 경우가 몇 가지 추가될 뿐입니다.

#linked(39)[```coq
Theorem progress : ∀ ST t T st,
  <{ empty / ST |-- t \in T }> →
  store_well_typed ST st →
  (value t ∨ ∃ t' st', t / st --> t' / st').
Proof with eauto.
  intros ST t T st Ht HST. remember empty as Gamma.
  induction Ht; subst; try solve_by_invert...
  - (* T_App *)
    right. destruct IHHt1 as [Ht1p | Ht1p]...
    + (* t1이 값인 경우 *)
      inversion Ht1p; subst; try solve_by_invert.
      destruct IHHt2 as [Ht2p | Ht2p]...
      × (* t2가 한 단계 진행하는 경우 *)
        destruct Ht2p as [t₂' [st' Hstep]].
        ∃ <{ (\ x₀ : T₀, t₀) t₂' }>, st'...
    + (* t1이 한 단계 진행하는 경우 *)
      destruct Ht1p as [t₁' [st' Hstep]].
      ∃ <{ t₁' t₂ }>, st'...
  - (* T_Succ *)
    right. destruct IHHt as [Ht1p | Ht1p]...
    + (* t1이 값인 경우 *)
      inversion Ht1p; subst; try solve [ inversion Ht ].
      × (* t1이 상수인 경우 *)
        ∃ <{ $(S n) }>, st...
    + (* t1이 한 단계 진행하는 경우 *)
      destruct Ht1p as [t₁' [st' Hstep]].
      ∃ <{ succ t₁' }>, st'...
  - (* T_Pred *)
    right. destruct IHHt as [Ht1p | Ht1p]...
    + (* t1이 값인 경우 *)
      inversion Ht1p; subst; try solve [inversion Ht ].
      × (* t1이 상수인 경우 *)
        ∃ <{ $(n - 1) }>, st...
    + (* t1이 한 단계 진행하는 경우 *)
      destruct Ht1p as [t₁' [st' Hstep]].
      ∃ <{ pred t₁' }>, st'...
  - (* T_Mult *)
    right. destruct IHHt1 as [Ht1p | Ht1p]...
    + (* t1이 값인 경우 *)
      inversion Ht1p; subst; try solve [inversion Ht₁].
      destruct IHHt2 as [Ht2p | Ht2p]...
      × (* t2가 값인 경우 *)
        inversion Ht2p; subst; try solve [inversion Ht₂].
        ∃ <{ $(n × n₀) }>, st...
      × (* t2가 한 단계 진행하는 경우 *)
        destruct Ht2p as [t₂' [st' Hstep]].
        ∃ <{ n × t₂' }>, st'...
    + (* t1이 한 단계 진행하는 경우 *)
      destruct Ht1p as [t₁' [st' Hstep]].
      ∃ <{ t₁' × t₂ }>, st'...
  - (* T_If₀ *)
    right. destruct IHHt1 as [Ht1p | Ht1p]...
    + (* t1이 값인 경우 *)
      inversion Ht1p; subst; try solve [inversion Ht₁].
      destruct n.
      × (* n = 0 *) ∃ t₂, st...
      × (* n = S n' *) ∃ t₃, st...
    + (* t1이 한 단계 진행하는 경우 *)
      destruct Ht1p as [t₁' [st' Hstep]].
      ∃ <{ if₀ t₁' then t₂ else t₃ }>, st'...
  - (* T_Ref *)
    right. destruct IHHt as [Ht1p | Ht1p]...
    + (* t1이 한 단계 진행하는 경우 *)
      destruct Ht1p as [t₁' [st' Hstep]].
      ∃ <{ref t₁'}>, st'...
  - (* T_Deref *)
    right. destruct IHHt as [Ht1p | Ht1p]...
    + (* t1이 값인 경우 *)
      inversion Ht1p; subst; try solve_by_invert.
      eexists. eexists. apply ST_DerefLoc...
      inversion Ht; subst. inversion HST; subst.
      rewrite <- H...
    + (* t1이 한 단계 진행하는 경우 *)
      destruct Ht1p as [t₁' [st' Hstep]].
      ∃ <{ ! t₁' }>, st'...
  - (* T_Assign *)
    right. destruct IHHt1 as [Ht1p|Ht1p]...
    + (* t1이 값인 경우 *)
      destruct IHHt2 as [Ht2p|Ht2p]...
      × (* t2가 값인 경우 *)
        inversion Ht1p; subst; try solve_by_invert.
        eexists. eexists. apply ST_Assign...
        inversion HST; subst. inversion Ht₁; subst.
        rewrite H in H₄...
      × (* t2가 한 단계 진행하는 경우 *)
        destruct Ht2p as [t₂' [st' Hstep]].
        ∃ <{ t₁ := t₂' }>, st'...
    + (* t1이 한 단계 진행하는 경우 *)
      destruct Ht1p as [t₁' [st' Hstep]].
      ∃ <{ t₁' := t₂ }>, st'...
Qed.
```]
],
  // 참조와 비종료
  "참조와 비종료 1": [
STLC에 관한 중요한 사실 하나는 (#link(<plf-Norm>)[Norm] 장에서 증명하듯이) STLC가 _정규화_ 성질을 가진다는 것입니다. 즉 타입이 올바른 모든 항은 유한한 단계 안에 값으로 축약될 수 있습니다.
],
  "참조와 비종료 2": ```
   (\r:Ref (Unit -> Unit),
        r := (\x:Unit,(!r) unit); (!r) unit)
   (ref (\x:Unit,unit))
```,
  "y": [
#linked(40)[```coq
Module ExampleVariables.

Open Scope string_scope.

Definition x := "x".
Definition y := "y".
Definition r := "r".
Definition s := "s".

End ExampleVariables.

Module RefsAndNontermination.
Import ExampleVariables.

Definition loop_fun :=
  <{ \x : Unit, (!r) unit }>.

Definition loop :=
  <{ (\r : Ref (Unit → Unit),
        (( r := loop_fun );
        ( (! r) unit ) ))
     (ref (\x : Unit, unit)) }> .
```]

이 항은 타입이 올바릅니다.

#linked(41)[```coq
Import ListNotations.

Lemma loop_typeable : ∃ T, <{ empty / [] |-- loop \in T }>.
Proof with eauto.
  eexists. unfold loop. unfold loop_fun.
  eapply T_App...
  eapply T_Abs...
  eapply T_App...
    eapply T_Abs. eapply T_App. eapply T_Deref. eapply T_Var.
    rewrite update_neq; [|intros; discriminate].
    rewrite update_eq. reflexivity. auto.
  eapply T_Assign.
    eapply T_Var. rewrite update_eq. reflexivity.
  eapply T_Abs.
    eapply T_App...
      eapply T_Deref. eapply T_Var. reflexivity.
Qed.
```]
],
  "step_closure": linked(42)[```coq
Inductive step_closure {X:Type} (R: relation X) : X → X → Prop :=
  | sc_one  : ∀ (x y : X),
                R x y → step_closure R x y
  | sc_step : ∀ (x y z : X),
                R x y →
                step_closure R y z →
                step_closure R x z.

Definition multistep1 := (step_closure step).
Notation "t₁ '/' st '-->+' t₂ '/' st'" :=
        (multistep1 (t₁,st) (t₂,st'))
        (at level 40, st at level 39, t₂ at level 39).
```],
  "print_goal": [
#linked(43)[```coq
Ltac print_goal := match goal with ⊢ ?x ⇒ idtac x end.
Ltac reduce :=
    repeat (print_goal; eapply multi_step ;
            [ (eauto 10; fail) | compute];
            try solve [apply multi_refl]).
```]

다음으로 `reduce`를 사용하여, 빈 저장소에서 시작하면 `loop`가 `!(loc` `0)` `unit`으로 진행함을 보입니다.

#linked(44)[```coq
Lemma loop_steps_to_loop_fun :
  loop / nil -->*
  <{ (! (loc 0)) unit }> / cons <{ [r := loc 0] loop_fun }> nil.
Proof.
  unfold loop.
  reduce.
Qed.
```]
],
  "loop_fun_step_self": [
#linked(45)[```coq
Lemma loop_fun_step_self :
  <{ (! (loc 0)) unit }> / cons <{ [r := loc 0] loop_fun }> nil -->+
  <{ (! (loc 0)) unit }> / cons <{ [r := loc 0] loop_fun }> nil.
Proof with eauto.
  unfold loop_fun; simpl.
  eapply sc_step. apply ST_App1...
  eapply sc_one. compute. apply ST_AppAbs...
Qed.
```]

=== 연습문제: 별 4개, 표준 (factorial\_ref) <plf-References-lab453>

위의 아이디어를 사용하여 참조를 갖춘 STLC로 팩토리얼 함수를 구현하세요. (그것이 정말 팩토리얼처럼 동작한다는 것을 형식적으로 증명할 필요는 없습니다. 아래 예제의 주석을 풀어서, 인자 `4`에 적용했을 때 올바른 결과가 나오는지만 확인하세요.)

#linked(46)[```coq
Definition factorial : tm
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.

Lemma factorial_type : <{ empty / nil |-- factorial \in (Nat → Nat) }>.
Proof with eauto.
  (* 여기를 채우세요 *) Admitted.
```]

정의가 올바르다면 아래 예제의 주석을 풀기만 하면 됩니다. 증명은 `reduce` 택틱을 써서 완전히 자동으로 이루어질 것입니다.

```coq
(*
Lemma factorial_4 : exists st,
  <{ factorial 4 }> / nil -->* tm_const 24 / st.
Proof.
  eexists. unfold factorial. reduce.
Qed.
*)
☐
```
],
  // 추가 연습문제
  "추가 연습문제 1": [
=== 연습문제: 별 5개, 표준, 선택 (garbage\_collector) <plf-References-lab455>

도전 문제: 우리의 형식화를 수정하여 가비지 컬렉션에 대한 설명을 포함시키고, 그것에 대해 증명할 만하다고 생각되는 좋은 성질들을 무엇이든 증명하세요. ☐

#linked(47)[```coq
End RefsAndNontermination.
End STLCRef.

(* 2026-08-24 09:57 *)
```]
],
)

#references(..side(ids, parts))

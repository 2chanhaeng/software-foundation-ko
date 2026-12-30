// Sub: 서브타이핑: 이 판의 몫. 본문은 /common/plf/sub.typ에 있고, 이 파일은 이 판의 레이블(ids),
// 이 판만의 블록(parts)을 줍니다 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/plf/sub.typ": sub
#show: chapter
#let linked = link-table(read("sub.links.tsv"))

#let ids = (
  "Sub": <plf-Sub>,
  "개념": <plf-Sub-lab304>,
  "동기가 되는 예": <plf-Sub-lab305>,
  "서브타이핑과 객체 지향 언어": <plf-Sub-lab306>,
  "포섭 규칙": <plf-Sub-lab307>,
  "서브타입 관계": <plf-Sub-lab308>,
  "구조 규칙": <plf-Sub-lab309>,
  "곱": <plf-Sub-lab310>,
  "화살표": <plf-Sub-lab311>,
  "레코드": <plf-Sub-lab312>,
  "요약": <plf-Sub-lab315>,
  "연습문제": <plf-Sub-lab316>,
  "형식적 정의": <plf-Sub-lab330>,
  "핵심 정의": <plf-Sub-lab331>,
  "구문": <plf-Sub-lab332>,
  "치환": <plf-Sub-lab333>,
  "축약": <plf-Sub-lab334>,
  "서브타이핑": <plf-Sub-lab335>,
  "타이핑": <plf-Sub-lab339>,
  "성질": <plf-Sub-lab343>,
  "서브타이핑에 대한 역전 보조정리": <plf-Sub-lab344>,
  "정준형": <plf-Sub-lab350>,
  "진행": <plf-Sub-lab352>,
  "타이핑에 대한 역전 보조정리": <plf-Sub-lab353>,
  "약화": <plf-Sub-lab356>,
  "치환 2": <plf-Sub-lab357>,
  "보존": <plf-Sub-lab358>,
  "곱과 Top을 통한 레코드": <plf-Sub-lab359>,
  "연습문제 13": <plf-Sub-lab360>,
  "형식화된 \"사고 연습문제\"": <plf-Sub-lab364>,
)

#let parts = (
  // Sub
  "Sub 1": linked(1)[```coq
Set Warnings "-notation-overridden,-parsing,-deprecated-hint-without-locality".
From Stdlib Require Import Strings.String.
From PLF Require Import Maps.
From PLF Require Import Types.
From PLF Require Import Smallstep.
Set Default Goal Selector "!".
```],
  // 동기가 되는 예
  "동기가 되는 예 1": ```
      Person  = {name:String, age:Nat}
      Student = {name:String, age:Nat, gpa:Nat}
```,
  "동기가 되는 예 2": ```
      (\r:Person, (r.age)+1) {name="Pat",age=21,gpa=1}
```,
  // 서브타이핑과 객체 지향 언어
  "서브타이핑과 객체 지향 언어 1": [
Java, C`#` 등의 _객체_는 레코드로 생각할 수 있습니다. 이 레코드의 필드 중 일부는 함수("메서드")이고 일부는 데이터 값("필드" 또는 "인스턴스 변수")입니다. 객체 `o`의 메서드 `m`을 인자 `a₁..an`에 대해 호출하는 것은 대략 `o`에서 `m` 필드를 사영해 내어 `a₁..an`에 적용하는 것입니다.
],
  "서브타이핑과 객체 지향 언어 2": [
여기서는 단순하게 하기 위해 이런 문제는 전혀 다루지 않겠습니다. 사실 객체나 클래스에 대해서도 더는 이야기하지 않을 것입니다(관심이 있다면 #link(<plf-Bib-Pierce-2002>)[\[Pierce 2002\]]에 많은 논의가 있습니다). 그 대신 서브클래스/서브인터페이스 관계 뒤에 있는 핵심 개념을 STLC라는 단순화된 환경에서 공부하겠습니다.
],
  // 포섭 규칙
  "포섭 규칙 1": [
이 장의 목표는 (`MoreStlc`의 기본 확장 몇 가지를 갖춘) 단순 타입 람다 계산법에 서브타이핑을 추가하는 것입니다. 여기에는 두 단계가 있습니다.
],
  "포섭 규칙 2": ```
Gamma |-- t₁ ∈ T₁     T₁ <: T₂
------------------------------  (T_Sub)
      Gamma |-- t₁ ∈ T₂
```,
  "포섭 규칙 3": [
예를 들어 `t₁`이 필드가 두 개인 레코드라는 것(예를 들어 `T₁` `=` `{x:A→A,` `y:B→B}`)을 알고 있더라도, 필드 하나만 있는 레코드를 요구하는 함수에 `t₁`을 넘길 수 있도록 필드 하나는 잊어버리기로(`T₂` `=` `{y:B→B}`) 할 수 있습니다.
],
  // 구조 규칙
  "구조 규칙 1": [
먼저 특정 타입 생성자와 무관한 두 가지 "구조 규칙"을 둡니다. 하나는 _추이성_ 규칙으로, 직관적으로 말하면 `S`가 `U`보다 더 낫고(더 풍부하고, 더 안전하고) `U`가 `T`보다 더 나으면 `S`는 `T`보다 더 낫다는 뜻입니다\...

```
S <: U    U <: T
----------------  (S_Trans)
     S <: T
```
],
  "구조 규칙 2": ```
------  (S_Refl)
T <: T
```,
  // 곱
  "곱 1": ```
S₁ <: T₁    S₂ <: T₂
--------------------  (S_Prod)
 S₁ * S₂ <: T₁ * T₂
```,
  // 화살표
  "화살표 1": linked(2)[```coq
f : C → Student
g : (C→Person) → D
```],
  "화살표 2": ```
      S₂ <: T₂
--------------------  (S_Arrow_Co)
S₁ -> S₂ <: S₁ -> T₂
```,
  "화살표 3": ```
T₁ <: S₁    S₂ <: T₂
--------------------  (S_Arrow)
S₁ -> S₂ <: T₁ -> T₂
```,
  "화살표 4": linked(3)[```coq
f : Person → C
g : (Student → C) → D
```],
  "화살표 5": none,
  // 레코드
  "레코드 1": linked(4)[```coq
{name:String, age:Nat, gpa:Nat} <: {name:String, age:Nat}
{name:String, age:Nat} <: {name:String}
{name:String} <: {}
```],
  "레코드 2": linked(5)[```coq
{x:Student} <: {x:Person}
```],
  "레코드 3": linked(6)[```coq
{name:String,age:Nat} <: {age:Nat,name:String}
```],
  "레코드 4": [
이 요구 사항들을 레코드에 대한 서브타이핑 규칙 하나로 다음과 같이 형식화_할 수도_ 있습니다.

```
       forall jk in j₁..jn,
  exists ip in i₁..im, such that
        jk=ip and Sp <: Tk
----------------------------------  (S_Rcd)
{i₁:S₁...im:Sm} <: {j₁:T₁...jn:Tn}
```
],
  "레코드 5": ```
              n > m
----------------------------------  (S_RcdWidth)
{i₁:T₁...in:Tn} <: {i₁:T₁...im:Tm}
```,
  "레코드 6": ```
      S₁ <: T₁ ... Sn <: Tn
----------------------------------  (S_RcdDepth)
{i₁:S₁...in:Sn} <: {i₁:T₁...in:Tn}
```,
  "레코드 7": ```
{i₁:S₁...in:Sn} is a permutation of {j₁:T₁...jn:Tn}
---------------------------------------------------  (S_RcdPerm)
        {i₁:S₁...in:Sn} <: {j₁:T₁...jn:Tn}
```,
  "레코드 8": [
===== 연습문제: 별 2개, 표준, 특히 유용 (arrow\_sub\_wrong) <plf-Sub-lab313>
],
  "연습문제 arrow_sub_wrong": body => body,
  "레코드 9": ```
S₁ <: T₁    S₂ <: T₂
--------------------  (S_Arrow_wrong)
S₁ -> S₂ <: T₁ -> T₂
```,
  "레코드 10": linked(7)[```coq
f : Student → Nat
g : (Person → Nat) → Nat
```],
  "manual_grade_for_arrow_sub_wrong": [
#linked(8)[```coq
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_arrow_sub_wrong : option (nat×string) := None.
☐
```]

==== Top <plf-Sub-lab314>

마지막으로 서브타입 관계에 최대 원소, 즉 다른 모든 타입보다 위에 있고 (타입이 올바른) 모든 값이 속하는 타입을 두면 편리합니다. 이를 위해 `Top`이라는 새 타입 상수 하나를 언어에 추가하고, 서브타입 관계에서 이 타입을 다른 모든 타입 위에 두는 서브타이핑 규칙을 함께 추가합니다.

```
--------  (S_Top)
S <: Top
```
],
  // 요약
  "요약 1": [
- 기본 타입 `Top`을 추가하고,

- 포섭 규칙을

  ```
  Gamma |-- t₁ ∈ T₁     T₁ <: T₂
  ------------------------------  (T_Sub)
        Gamma |-- t₁ ∈ T₂
  ```

  타이핑 관계에 추가하고,

- 서브타입 관계를 다음과 같이 정의합니다.

  ```
  S <: U    U <: T
  ----------------  (S_Trans)
       S <: T
  ```

  ```
  ------  (S_Refl)
  T <: T
  ```

  ```
  --------  (S_Top)
  S <: Top
  ```

  ```
  S₁ <: T₁    S₂ <: T₂
  --------------------  (S_Prod)
   S₁ * S₂ <: T₁ * T₂
  ```

  ```
  T₁ <: S₁    S₂ <: T₂
  --------------------  (S_Arrow)
  S₁ -> S₂ <: T₁ -> T₂
  ```

  ```
                n > m
  ----------------------------------  (S_RcdWidth)
  {i₁:T₁...in:Tn} <: {i₁:T₁...im:Tm}
  ```

  ```
        S₁ <: T₁ ... Sn <: Tn
  ----------------------------------  (S_RcdDepth)
  {i₁:S₁...in:Sn} <: {i₁:T₁...in:Tn}
  ```

  ```
  {i₁:S₁...in:Sn} is a permutation of {j₁:T₁...jn:Tn}
  ---------------------------------------------------  (S_RcdPerm)
          {i₁:S₁...in:Sn} <: {j₁:T₁...jn:Tn}
  ```
],
  // 연습문제
  "연습문제 1": [
==== 연습문제: 별 1개, 표준, 선택 (subtype\_instances\_tf\_1) <plf-Sub-lab317>
],
  "연습문제 subtype_instances_tf_1": body => body,
  "연습문제 2": none,
  "연습문제 3": [
- `T→S` `<:` `T→S`
- `Top→U` `<:` `S→Top`
- `(C→C)` `→` `(A×B)` `<:` `(C→C)` `→` `(Top×B)`
- `T→T→U` `<:` `S→S→V`
- `(T→T)->U` `<:` `(S→S)->V`
- `((T→S)->T)->U` `<:` `((S→T)->S)->V`
- `S×V` `<:` `T×U`

☐

==== 연습문제: 별 2개, 표준 (subtype\_order) <plf-Sub-lab318>
],
  "연습문제 subtype_order": body => body,
  "연습문제 4": [
- `Top`
- `Top` `→` `Student`
- `Student` `→` `Person`
- `Student` `→` `Top`
- `Person` `→` `Student`
],
  "manual_grade_for_subtype_order": [
#linked(9)[```coq
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_subtype_order : option (nat×string) := None.
☐
```]

==== 연습문제: 별 1개, 표준 (subtype\_instances\_tf\_2) <plf-Sub-lab319>

다음 진술 중 어느 것이 참일까요? 각각 뒤에 _참_ 또는 _거짓_을 적으세요.

#linked(10)[```coq
∀ S T,
    S <: T  →
    S→S   <:  T→T

∀ S,
     S <: A→A →
     ∃ T,
        S = T→T  ∧  T <: A

∀ S T₁ T₂,
     (S <: T₁ → T₂) →
     ∃ S₁ S₂,
        S = S₁ → S₂  ∧  T₁ <: S₁  ∧  S₂ <: T₂

∃ S,
     S <: S→S

∃ S,
     S→S <: S

∀ S T₁ T₂,
     S <: T₁×T₂ →
     ∃ S₁ S₂,
        S = S₁×S₂  ∧  S₁ <: T₁  ∧  S₂ <: T₂
```]

#linked(11)[```coq
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_subtype_instances_tf_2 : option (nat×string) := None.
☐
```]

==== 연습문제: 별 1개, 표준 (subtype\_concepts\_tf) <plf-Sub-lab320>
],
  "연습문제 subtype_concepts_tf": body => body,
  "연습문제 5": none,
  "연습문제 6": [
- 다른 모든 타입의 슈퍼타입인 타입이 존재합니다.
- 다른 모든 타입의 서브타입인 타입이 존재합니다.
- 다른 모든 쌍 타입의 슈퍼타입인 쌍 타입이 존재합니다.
- 다른 모든 쌍 타입의 서브타입인 쌍 타입이 존재합니다.
- 다른 모든 화살표 타입의 슈퍼타입인 화살표 타입이 존재합니다.
- 다른 모든 화살표 타입의 서브타입인 화살표 타입이 존재합니다.
],
  "연습문제 7": [
- 서브타입 관계에서 서로 다른 타입들로 이루어진 무한 _상승_ 사슬이 존재합니다. 즉 모든 `Si`가 서로 다르고 각 `S(i+1)`이 `Si`의 슈퍼타입인 무한한 타입 수열 `S₀`, `S₁`, \...이 존재합니다.
],
  "연습문제 8": none,
  "manual_grade_for_subtype_concepts_tf": [
#linked(12)[```coq
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_subtype_concepts_tf : option (nat×string) := None.
☐
```]

==== 연습문제: 별 2개, 표준 (proper\_subtypes) <plf-Sub-lab321>

다음 진술은 참일까요, 거짓일까요? 답을 간단히 설명하세요. (여기서 `Base` `n`은 기본 타입을 나타내며, `n`은 그 기본 타입의 이름을 나타내는 문자열입니다. 아래의 구문 절을 참고하세요.)

#linked(13)[```coq
∀ T,
     ~(T = Bool ∨ ∃ n, T = Base n) →
     ∃ S,
        S <: T  ∧  S ≠ T
```]

#linked(14)[```coq
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_proper_subtypes : option (nat×string) := None.
☐
```]

==== 연습문제: 별 2개, 표준 (small\_large\_1) <plf-Sub-lab322>

- 다음 단언을 참으로 만드는 _가장 작은_ 타입 `T`("가장 작은"은 서브타입 관계에서)는 무엇일까요? (기본 타입 중에 `Unit`이 있고 이 타입의 상수로 `unit`이 있다고 가정합니다.)

  #linked(15)[```coq
  empty |-- (\p:T×Top, p.fst) ((\z:A,z), unit) \in A→A
  ```]

- 같은 단언을 참으로 만드는 _가장 큰_ 타입 `T`는 무엇일까요?

#linked(16)[```coq
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_small_large_1 : option (nat×string) := None.
☐
```]

==== 연습문제: 별 2개, 표준 (small\_large\_2) <plf-Sub-lab323>

- 다음 단언을 참으로 만드는 _가장 작은_ 타입 `T`는 무엇일까요?

  #linked(17)[```coq
  empty |-- (\p:(A→A × B→B), p) ((\z:A,z), (\z:B,z)) \in T
  ```]

- 같은 단언을 참으로 만드는 _가장 큰_ 타입 `T`는 무엇일까요?

#linked(18)[```coq
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_small_large_2 : option (nat×string) := None.
☐
```]

==== 연습문제: 별 2개, 표준, 선택 (small\_large\_3) <plf-Sub-lab324>

- 다음 단언을 참으로 만드는 _가장 작은_ 타입 `T`는 무엇일까요?

  #linked(19)[```coq
  a:A |-- (\p:(A×T), (p.snd) (p.fst)) (a, \z:A,z) \in A
  ```]

- 같은 단언을 참으로 만드는 _가장 큰_ 타입 `T`는 무엇일까요?

☐

==== 연습문제: 별 2개, 표준 (small\_large\_4) <plf-Sub-lab325>

- 다음 단언을 참으로 만드는 _가장 작은_ 타입 `T`는 (존재한다면) 무엇일까요?

  #linked(20)[```coq
  ∃ S,
    empty |-- (\p:(A×T), (p.snd) (p.fst)) \in S
  ```]

- 같은 단언을 참으로 만드는 _가장 큰_ 타입 `T`는 무엇일까요?

#linked(21)[```coq
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_small_large_4 : option (nat×string) := None.
☐
```]

==== 연습문제: 별 2개, 표준 (smallest\_1) <plf-Sub-lab326>
],
  "연습문제 smallest_1": body => body,
  "연습문제 9": none,
  "manual_grade_for_smallest_1": [
#linked(22)[```coq
∃ S t,
  empty |-- (\x:T, x x) t \in S
```]

#linked(23)[```coq
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_smallest_1 : option (nat×string) := None.
☐
```]

==== 연습문제: 별 2개, 표준 (smallest\_2) <plf-Sub-lab327>

다음 단언을 참으로 만드는 _가장 작은_ 타입 `T`는 무엇일까요?

#linked(24)[```coq
empty |-- (\x:Top, x) ((\z:A,z) , (\z:B,z)) \in T
```]

#linked(25)[```coq
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_smallest_2 : option (nat×string) := None.
☐
```]

==== 연습문제: 별 3개, 표준, 선택 (count\_supertypes) <plf-Sub-lab328>
],
  "연습문제 count_supertypes": body => body,
  "연습문제 10": [
☐

==== 연습문제: 별 2개, 표준 (pair\_permutation) <plf-Sub-lab329>
],
  "연습문제 pair_permutation": body => body,
  "연습문제 11": ```
S₁ <: T₁    S₂ <: T₂
--------------------  (S_Prod)
   S₁*S₂ <: T₁*T₂
```,
  "연습문제 12": ```
--------------
T₁*T₂ <: T₂*T₁
```,
  "manual_grade_for_pair_permutation": linked(26)[```coq
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_pair_permutation : option (nat×string) := None.
☐
```],
  // 형식적 정의
  "형식적 정의 1": [
#linked(27)[```coq
Module STLCSub.
```]

위에서 논의한 내용을 형식화하는 데 필요한 정의 대부분, 특히 언어의 구문과 연산 의미론은 앞 장에서 본 것과 똑같습니다. 타이핑 관계를 포섭 규칙으로 확장하고 서브타이핑 관계에 대한 새 `Inductive` 정의를 추가하기만 하면 됩니다. 먼저 똑같은 부분부터 처리합시다.
],
  // 구문
  "ty": linked(28)[```coq
Inductive ty : Type :=
  | Ty_Top   : ty
  | Ty_Bool  : ty
  | Ty_Base  : string → ty
  | Ty_Arrow : ty → ty → ty
  | Ty_Unit  : ty
  | Ty_Prod : ty → ty → ty
.

Inductive tm : Type :=
  | tm_var : string → tm
  | tm_app : tm → tm → tm
  | tm_abs : string → ty → tm → tm
  | tm_true : tm
  | tm_false : tm
  | tm_if : tm → tm → tm → tm
  | tm_unit : tm
  | tm_pair : tm → tm → tm
  | tm_fst : tm → tm
  | tm_snd : tm → tm
.

Declare Custom Entry stlc_ty.
Declare Custom Entry stlc_tm.
Declare Scope stlc_scope.
Open Scope stlc_scope.

Notation "x" := x (in custom stlc_ty at level 0, x global) : stlc_scope.

Notation "<{{ x }}>" := x (x custom stlc_ty).

Notation "( t )" := t (in custom stlc_ty at level 0, t custom stlc_ty) : stlc_scope.
Notation "S -> T" := (Ty_Arrow S T) (in custom stlc_ty at level 99, right associativity) : stlc_scope.

Notation "$( t )" := t (in custom stlc_ty at level 0, t constr) : stlc_scope.

Notation "$( x )" := x (in custom stlc_tm at level 0, x constr, only parsing) : stlc_scope.
Notation "x" := x (in custom stlc_tm at level 0, x constr at level 0) : stlc_scope.
Notation "<{ e }>" := e (e custom stlc_tm at level 200) : stlc_scope.
Notation "( x )" := x (in custom stlc_tm at level 0, x custom stlc_tm) : stlc_scope.

Notation "x y" := (tm_app x y) (in custom stlc_tm at level 10, left associativity) : stlc_scope.
Notation "\ x : t , y" :=
  (tm_abs x t y) (in custom stlc_tm at level 200, x global,
                     t custom stlc_ty,
                     y custom stlc_tm at level 200,
                     left associativity).
Coercion tm_var : string >-> tm.
Arguments tm_var _%_string.

Notation "'Bool'" := Ty_Bool (in custom stlc_ty at level 0) : stlc_scope.
Notation "'if' x 'then' y 'else' z" :=
  (tm_if x y z) (in custom stlc_tm at level 200,
                    x custom stlc_tm,
                    y custom stlc_tm,
                    z custom stlc_tm at level 200,
                    left associativity).
Notation "'true'"  := true (at level 1).
Notation "'true'"  := tm_true (in custom stlc_tm at level 0).
Notation "'false'"  := false (at level 1).
Notation "'false'"  := tm_false (in custom stlc_tm at level 0).

Notation "'Base' x" := (Ty_Base x) (in custom stlc_ty at level 0, x constr at level 0) : stlc_scope.

Notation "'Unit'" :=
  (Ty_Unit) (in custom stlc_ty at level 0) : stlc_scope.
Notation "'unit'" := tm_unit (in custom stlc_tm at level 0) : stlc_scope.

Notation "X * Y" :=
  (Ty_Prod X Y) (in custom stlc_ty at level 2, X custom stlc_ty, Y custom stlc_ty at level 0).

Notation "( x ',' y )" := (tm_pair x y) (in custom stlc_tm at level 0,
                                                x custom stlc_tm,
                                                y custom stlc_tm) : stlc_scope.
Notation "t '.fst'" := (tm_fst t) (in custom stlc_tm at level 1) : stlc_scope.
Notation "t '.snd'" := (tm_snd t) (in custom stlc_tm at level 1) : stlc_scope.

Notation "'Top'" := (Ty_Top) (in custom stlc_ty at level 0) : stlc_scope.
```],
  // 치환
  "subst": linked(29)[```coq
Reserved Notation "'[' x ':=' s ']' t" (in custom stlc_tm at level 5, x global, s custom stlc_tm,
      t custom stlc_tm at next level, right associativity).

Fixpoint subst (x : string) (s : tm) (t : tm) : tm :=
  match t with
  | tm_var y ⇒
      if String.eqb x y then s else t
  | <{\y:T, t₁}> ⇒
      if String.eqb x y then t else <{\y:T, [x:=s] t₁}>
  | <{t₁ t₂}> ⇒
      <{([x:=s] t₁) ([x:=s] t₂)}>
  | <{true}> ⇒
      <{true}>
  | <{false}> ⇒
      <{false}>
  | <{if t₁ then t₂ else t₃}> ⇒
      <{if ([x:=s] t₁) then ([x:=s] t₂) else ([x:=s] t₃)}>
  | <{unit}> ⇒
      <{unit}>
  | <{ (t₁, t₂) }> ⇒
      <{( [x:=s] t₁, [x:=s] t₂ )}>
  | <{t₀.fst}> ⇒
      <{ ([x:=s] t₀).fst}>
  | <{t₀.snd}> ⇒
      <{ ([x:=s] t₀).snd}>
  end
where "'[' x ':=' s ']' t" := (subst x s t) (in custom stlc_tm) : stlc_scope.
```],
  // 축약
  "value": linked(30)[```coq
Inductive value : tm → Prop :=
  | v_abs : ∀ x T₂ t₁,
      value <{\x:T₂, t₁}>
  | v_true :
      value <{true}>
  | v_false :
      value <{false}>
  | v_unit :
      value <{unit}>
.

Hint Constructors value : core.

Reserved Notation "t '-->' t'" (at level 40).

Inductive step : tm → tm → Prop :=
  | ST_AppAbs : ∀ x T₂ t₁ v₂,
         value v₂ →
         <{(\x:T₂, t₁) v₂}> --> <{ [x:=v₂]t₁ }>
  | ST_App1 : ∀ t₁ t₁' t₂,
         t₁ --> t₁' →
         <{t₁ t₂}> --> <{t₁' t₂}>
  | ST_App2 : ∀ v₁ t₂ t₂',
         value v₁ →
         t₂ --> t₂' →
         <{v₁ t₂}> --> <{v₁  t₂'}>
  | ST_IfTrue : ∀ t₁ t₂,
      <{if true then t₁ else t₂}> --> t₁
  | ST_IfFalse : ∀ t₁ t₂,
      <{if false then t₁ else t₂}> --> t₂
  | ST_If : ∀ t₁ t₁' t₂ t₃,
      t₁ --> t₁' →
      <{if t₁ then t₂ else t₃}> --> <{if t₁' then t₂ else t₃}>
where "t '-->' t'" := (step t t').

Hint Constructors step : core.
```],
  // 서브타이핑
  "subtype": linked(31)[```coq
Reserved Notation "T '<:' U" (at level 40).

Inductive subtype : ty → ty → Prop :=
  | S_Refl : ∀ T,
      T <: T
  | S_Trans : ∀ S U T,
      S <: U →
      U <: T →
      S <: T
  | S_Top : ∀ S,
      S <: <{{ Top }}>
  | S_Arrow : ∀ S₁ S₂ T₁ T₂,
      T₁ <: S₁ →
      S₂ <: T₂ →
      <{{ S₁→S₂ }}> <: <{{ T₁→T₂ }}>
where "T '<:' U" := (subtype T U).
```],
  "subtyping_example_0": [
#linked(32)[```coq
Hint Constructors subtype : core.

Module Examples.

Open Scope string_scope.
Notation x := "x".
Notation y := "y".
Notation z := "z".

Notation A := <{{ Base "A" }}>.
Notation B := <{{ Base "B" }}>.
Notation C := <{{ Base "C" }}>.

Notation String := <{{ Base "String" }}>.
Notation Float := <{{ Base "Float" }}>.
Notation Integer := <{{ Base "Integer" }}>.

Example subtyping_example_0 :
  <{{ C→Bool }}> <: <{{ C→Top }}>.
Proof. auto. Qed.
```]

==== 연습문제: 별 2개, 표준, 선택 (subtyping\_judgements) <plf-Sub-lab336>

(언어에 곱 타입을 추가하는 일을 적어도 파일의 이 지점까지 끝내기 전까지는 이 연습문제를 `Admitted`로 남겨 두세요. 연습문제 `products`를 참고하세요.)

#link(<plf-MoreStlc>)[MoreStlc] 장의 선택 사항 절 "레코드 인코딩"에서 레코드를 쌍으로 인코딩하는 방법을 설명했던 것을 떠올려 봅시다. 이 인코딩을 써서 다음 레코드 타입을 나타내는 쌍 타입을 정의하세요.

#linked(33)[```coq
Person := { name : String }
Student := { name : String ; gpa : Float }
Employee := { name : String ; ssn : Integer }
```]

#linked(34)[```coq
Definition Person : ty
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
Definition Student : ty
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
Definition Employee : ty
  (* 이 줄을 ":= _여러분의_정의_ ." 로 바꾸세요 *). Admitted.
```]

이제 서브타입 관계의 정의를 써서 다음을 증명하세요.

#linked(35)[```coq
Example sub_student_person :
  Student <: Person.
Proof.
(* 여기를 채우세요 *) Admitted.

Example sub_employee_person :
  Employee <: Person.
Proof.
(* 여기를 채우세요 *) Admitted.
☐
```]
],
  "subtyping_example_1": [
==== 연습문제: 별 1개, 표준, 선택 (subtyping\_example\_1) <plf-Sub-lab337>

#linked(36)[```coq
Example subtyping_example_1 :
  <{{ Top→Student }}> <:  <{{ (C→C)→Person }}>.
Proof with eauto.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 1개, 표준, 선택 (subtyping\_example\_2) <plf-Sub-lab338>

#linked(37)[```coq
Example subtyping_example_2 :
  <{{ Top→Person }}> <: <{{ Person→Top }}>.
Proof with eauto.
  (* 여기를 채우세요 *) Admitted.
☐
```]

#linked(38)[```coq
End Examples.
```]
],
  // 타이핑
  "context": linked(39)[```coq
Definition context := partial_map ty.


Inductive has_type : context → tm → ty → Prop :=
  (* 순수 STLC, 이전과 같음: *)
  | T_Var : ∀ Gamma x T₁,
      Gamma x = Some T₁ →
      <{ Gamma |-- x \in T₁ }>
  | T_Abs : ∀ Gamma x T₁ T₂ t₁,
      <{ x ⊢> T₂ ; Gamma |-- t₁ \in T₁ }> →
      <{ Gamma |-- \x:T₂, t₁ \in T₂ → T₁ }>
  | T_App : ∀ T₁ T₂ Gamma t₁ t₂,
      <{ Gamma |-- t₁ \in T₂ → T₁ }> →
      <{ Gamma |-- t₂ \in T₂ }> →
      <{ Gamma |-- t₁ t₂ \in T₁ }>
  | T_True : ∀ Gamma,
       <{ Gamma |-- true \in Bool }>
  | T_False : ∀ Gamma,
       <{ Gamma |-- false \in Bool }>
  | T_If : ∀ t₁ t₂ t₃ T₁ Gamma,
       <{ Gamma |-- t₁ \in Bool }> →
       <{ Gamma |-- t₂ \in T₁ }> →
       <{ Gamma |-- t₃ \in T₁ }> →
       <{ Gamma |-- if t₁ then t₂ else t₃ \in T₁ }>
  | T_Unit : ∀ Gamma,
      <{ Gamma |-- unit \in Unit }>
  (* 새로운 포섭 규칙: *)
  | T_Sub : ∀ Gamma t₁ T₁ T₂,
      <{ Gamma |-- t₁ \in T₁ }> →
      T₁ <: T₂ →
      <{ Gamma |-- t₁ \in T₂ }>

where "<{ Gamma '|--' t '∈' T }>" := (has_type Gamma t T) : stlc_scope.

Hint Constructors has_type : core.

Module Examples2.
Import Examples.
```],
  "타이핑 1": [
==== 연습문제: 별 1개, 표준, 선택 (typing\_example\_0) <plf-Sub-lab340>

```coq
(* empty |-- ((\z:A,z), (\z:B,z)) ∈ (A->A * B->B) *)
(* 여기를 채우세요 *)
☐
```

==== 연습문제: 별 2개, 표준, 선택 (typing\_example\_1) <plf-Sub-lab341>

```coq
(* empty |-- (\x:(Top * B->B), x.snd) ((\z:A,z), (\z:B,z))
         ∈ B->B *)
(* 여기를 채우세요 *)
☐
```

==== 연습문제: 별 2개, 표준, 선택 (typing\_example\_2) <plf-Sub-lab342>

```coq
(* empty |-- (\z:(C->C)->(Top * B->B), (z (\x:C,x)).snd)
              (\z:C->C, ((\z:A,z), (\z:B,z)))
         ∈ B->B *)
(* 여기를 채우세요 *)
☐
```

#linked(40)[```coq
End Examples2.
```]
],
  // 성질
  "성질 1": [
이 시스템에 대해 확인하고 싶은 근본적인 성질은 늘 그렇듯 진행과 보존입니다. 참조를 추가한 STLC 확장(#link(<plf-References>)[References] 장)과 달리, 서브타이핑을 고려하기 위해 이 성질들의 _진술_을 바꿀 필요는 없습니다. 하지만 증명은 조금 더 복잡해집니다.
],
  // 서브타이핑에 대한 역전 보조정리
  "sub_inversion_Bool": [
이것들을 _역전 보조정리(inversion lemma)_라고 합니다. 증명에서 내장 택틱 `inversion`과 비슷한 역할을 하기 때문입니다. 어떤 서브타이핑 진술 `S` `<:` `T`의 유도가 존재한다는 가설과 `S`나 `T`(또는 둘 다)의 모양에 대한 제약이 주어지면, 각 역전 보조정리는 이 유도가 어떤 모양이어야 하는지 추론하여 `S`와 `T`의 모양, 그리고 그 부분들 사이에 서브타입 관계가 존재하는지에 대해 더 많은 것을 알려 줍니다.

==== 연습문제: 별 2개, 표준, 선택 (sub\_inversion\_Bool) <plf-Sub-lab345>

#linked(41)[```coq
Lemma sub_inversion_Bool : ∀ U,
     U <: <{{ Bool }}> →
     U = <{{ Bool }}>.
Proof with auto.
  intros U Hs.
  remember <{{ Bool }}> as V.
  (* 여기를 채우세요 *) Admitted.
```]

☐

==== 연습문제: 별 3개, 표준 (sub\_inversion\_arrow) <plf-Sub-lab346>

#linked(42)[```coq
Lemma sub_inversion_arrow : ∀ U V₁ V₂,
     U <: <{{ V₁→V₂ }}> →
     ∃ U₁ U₂,
     U = <{{ U₁→U₂ }}> ∧ V₁ <: U₁ ∧ U₂ <: V₂.
Proof with eauto.
  intros U V₁ V₂ Hs.
  remember <{{ V₁→V₂ }}> as V.
  generalize dependent V₂. generalize dependent V₁.
  (* 여기를 채우세요 *) Admitted.
```]

☐
],
  "sub_inversion_Unit": [
==== 연습문제: 별 2개, 표준, 선택 (sub\_inversion\_Unit) <plf-Sub-lab347>

#linked(43)[```coq
Lemma sub_inversion_Unit : ∀ U,
     U <: <{{ Unit }}> →
     U = <{{ Unit }}>.
Proof with auto.
  intros U Hs.
  remember <{{ Unit }}> as V.
  (* 여기를 채우세요 *) Admitted.
```]

☐

==== 연습문제: 별 2개, 표준, 선택 (sub\_inversion\_Base) <plf-Sub-lab348>

#linked(44)[```coq
Lemma sub_inversion_Base : ∀ U s,
     U <: <{{ Base s }}> →
     U = <{{ Base s }}>.
Proof with auto.
  intros U s Hs.
  remember <{{ Base s }}> as V.
  (* 여기를 채우세요 *) Admitted.
```]

☐

==== 연습문제: 별 2개, 표준, 선택 (sub\_inversion\_Top) <plf-Sub-lab349>

#linked(45)[```coq
Lemma sub_inversion_Top : ∀ U,
     <{{ Top }}> <: U →
     U = <{{ Top }}>.
Proof with auto.
  intros U Hs.
  remember <{{ Top }}> as V.
  (* 여기를 채우세요 *) Admitted.
```]

☐
],
  // 정준형
  "정준형 1": [
진행 정리, 즉 타입이 올바르면서 값이 아닌 항은 언제나 한 단계 진행할 수 있다는 정리의 증명은 크게 바꿀 필요가 없습니다. 작은 부분 하나만 다듬으면 됩니다. 문제의 항이 적용 `t₁` `t₂`이고 `t₁`과 `t₂`가 모두 값인 경우를 따질 때, `ST_AppAbs` 축약 규칙을 적용하려면 `t₁`이 람다 추상화의 _꼴_이라는 것을 알아야 합니다. 보통의 STLC에서는 이것이 자명합니다. `t₁`이 함수 타입 `T₁₁→T₁₂`를 가진다는 것을 알고 있고, 값에 함수 타입을 부여하는 데 쓸 수 있는 규칙은 `T_Abs` 하나뿐이며, 이 규칙의 결론 모양 때문에 `t₁`은 추상화일 수밖에 없습니다.

서브타이핑이 있는 STLC에서는 이 추론이 그대로 통하지 않습니다. 값이 함수 타입을 가진다는 것을 보이는 데 쓸 수 있는 규칙이 하나 더 있기 때문입니다. 바로 포섭입니다. 다행히 이 가능성 때문에 크게 달라지는 것은 없습니다. `Gamma` `|--` `t₁` ∈ `T₁₁→T₁₂`를 보이는 데 마지막으로 쓰인 규칙이 포섭이라면, 주어가 마찬가지로 `t₁`인 어떤 _하위_ 유도가 있으므로 마침내 `T_Abs`를 쓰는 곳에 바닥까지 닿을 때까지 귀납법으로 추론할 수 있습니다.
],
  "canonical_forms_of_arrow_types": [
==== 연습문제: 별 3개, 표준, 선택 (canonical\_forms\_of\_arrow\_types) <plf-Sub-lab351>

#linked(46)[```coq
Lemma canonical_forms_of_arrow_types : ∀ Gamma s T₁ T₂,
  <{ Gamma |-- s \in T₁→T₂ }> →
  value s →
  ∃ x S₁ s₂,
     s = <{\x:S₁,s₂}>.
Proof with eauto.
  (* 여기를 채우세요 *) Admitted.
```]

☐
],
  "canonical_forms_of_Bool": linked(47)[```coq
Lemma canonical_forms_of_Bool : ∀ Gamma s,
  <{ Gamma |-- s \in Bool }> →
  value s →
  s = tm_true ∨ s = tm_false.
Proof with eauto.
  intros Gamma s Hty Hv.
  remember <{{ Bool }}> as T.
  induction Hty; try solve_by_invert...
  - (* T_Sub *)
    subst. apply sub_inversion_Bool in H. subst...
Qed.
```],
  // 진행
  "진행 1": [
이제 진행의 증명은 순수 STLC의 증명과 똑같이 진행됩니다. 다만 몇 군데에서 정준형 보조정리를 사용합니다\... _정리_ (진행): 임의의 항 `t`과 타입 `T`에 대해 `empty` `|--` `t` ∈ `T`이면, `t`는 값이거나 어떤 항 `t'`에 대해 `t` `-->` `t'`입니다.
],
  "progress": linked(48)[```coq
Theorem progress : ∀ t T,
     <{ empty |-- t \in T }> →
     value t ∨ ∃ t', t --> t'.
Proof with eauto.
  intros t T Ht.
  remember empty as Gamma.
  induction Ht; subst Gamma; auto.
  - (* T_Var *)
    discriminate.
  - (* T_App *)
    right.
    destruct IHHt1; subst...
    + (* t1이 값인 경우 *)
      destruct IHHt2; subst...
      × (* t2가 값인 경우 *)
        eapply canonical_forms_of_arrow_types in Ht₁; [|assumption].
        destruct Ht₁ as [x [S₁ [s₂ H₁]]]. subst.
        ∃ (<{ [x:=t₂]s₂ }>)...
      × (* t2가 한 단계 진행하는 경우 *)
        destruct H₀ as [t₂' Hstp]. ∃ <{ t₁ t₂' }>...
    + (* t1이 한 단계 진행하는 경우 *)
      destruct H as [t₁' Hstp]. ∃ <{ t₁' t₂ }>...
  - (* T_If *)
    right.
    destruct IHHt1.
    + (* t1이 값인 경우 *) eauto.
    + apply canonical_forms_of_Bool in Ht₁; [|assumption].
      destruct Ht₁; subst...
    + destruct H. rename x into t₁'. eauto.
Qed.
```],
  // 타이핑에 대한 역전 보조정리
  "타이핑에 대한 역전 보조정리 1": [
- 유도의 마지막 단계에서 `T_Abs`를 썼다면, `T` `=` `S₁` `→` `T₁₂`이고 `x:S₁;` `Gamma` `|--` `t₂` ∈ `T₁₂`인 타입 `T₁₂`가 있습니다. `S₂`로 `T₁₂`를 고르면 필요한 것을 얻습니다. `S₁` `→` `T₁₂` `<:` `S₁` `→` `T₁₂`는 `S_Refl`로부터 나오기 때문입니다.
],
  "타이핑에 대한 역전 보조정리 2": none,
  "typing_inversion_abs": [
#linked(49)[```coq
Lemma typing_inversion_abs : ∀ Gamma x S₁ t₂ T,
     <{ Gamma |-- \x:S₁,t₂ \in T }> →
     ∃ S₂,
       <{{ S₁→S₂ }}> <: T
       ∧ <{ x ⊢> S₁ ; Gamma |-- t₂ \in S₂ }>.
Proof with eauto.
  intros Gamma x S₁ t₂ T H.
  remember <{\x:S₁,t₂}> as t.
  induction H;
    inversion Heqt; subst; intros; try solve_by_invert.
  - (* T_Abs *)
    ∃ T₁...
  - (* T_Sub *)
    destruct IHhas_type as [S₂ [Hsub Hty]]...
  Qed.
```]

==== 연습문제: 별 3개, 표준, 선택 (typing\_inversion\_var) <plf-Sub-lab354>

#linked(50)[```coq
Lemma typing_inversion_var : ∀ Gamma (x:string) T,
  <{ Gamma |-- x \in T }> →
  ∃ S,
    Gamma x = Some S ∧ S <: T.
Proof with eauto.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 3개, 표준, 선택 (typing\_inversion\_app) <plf-Sub-lab355>

#linked(51)[```coq
Lemma typing_inversion_app : ∀ Gamma t₁ t₂ T₂,
  <{ Gamma |-- t₁ t₂ \in T₂ }> →
  ∃ T₁,
    <{ Gamma |-- t₁ \in T₁→T₂ }> ∧
    <{ Gamma |-- t₂ \in T₁ }>.
Proof with eauto.
  (* 여기를 채우세요 *) Admitted.
☐
Lemma typing_inversion_unit : ∀ Gamma T,
  <{ Gamma |-- unit \in T }> →
  <{{ Unit }}> <: T.
Proof with eauto.
  intros Gamma T Htyp. remember <{ unit }> as tu.
  induction Htyp;
    inversion Heqtu; subst; intros...
Qed.
```]
],
  "abs_arrow": linked(52)[```coq
Lemma abs_arrow : ∀ x S₁ s₂ T₁ T₂,
  <{ empty |-- \x:S₁,s₂ \in T₁→T₂ }> →
  T₁ <: S₁
  ∧ <{ x ⊢> S₁ |-- s₂ \in T₂ }>.
Proof with eauto.
  intros x S₁ s₂ T₁ T₂ Hty.
  apply typing_inversion_abs in Hty.
  destruct Hty as [S₂ [Hsub Hty1]].
  apply sub_inversion_arrow in Hsub.
  destruct Hsub as [U₁ [U₂ [Heq [Hsub1 Hsub2]]]].
  injection Heq as Heq; subst... Qed.
```],
  // 약화
  "weakening": [
약화 보조정리는 순수 STLC에서와 같은 방식으로 증명합니다.

#linked(53)[```coq
Lemma weakening : ∀ Gamma Gamma' t T,
     includedin Gamma Gamma' →
     <{ Gamma  |-- t \in T }> →
     <{ Gamma' |-- t \in T }>.
Proof.
  intros Gamma Gamma' t T H Ht.
  generalize dependent Gamma'.
  induction Ht; eauto using includedin_update.
Qed.

Corollary weakening_empty : ∀ Gamma t T,
     <{ empty |-- t \in T }> →
     <{ Gamma |-- t \in T }>.
Proof.
  intros Gamma t T.
  eapply weakening.
  discriminate.
Qed.
```]
],
  // 치환 2
  "substitution_preserves_typing": [
서브타이핑이 관련되어 있으면 대체로 항이 아니라 타이핑 유도에 대한 귀납법으로 증명하는 편이 더 쉽습니다. _치환 보조정리_는 순수 STLC에서처럼 증명하되, 이번에는 타이핑 유도에 대한 귀납법을 씁니다(StlcProp.v의 연습문제 substitution\_preserves\_typing\_from\_typing\_ind를 참고하세요).

#linked(54)[```coq
Lemma substitution_preserves_typing : ∀ Gamma x U t v T,
   <{ x ⊢> U ; Gamma |-- t \in T }> →
   <{ empty |-- v \in U }>  →
   <{ Gamma |-- [x:=v]t \in T }>.
Proof.
  intros Gamma x U t v T Ht Hv.
  remember (x ⊢> U; Gamma) as Gamma'.
  generalize dependent Gamma.
  induction Ht; intros Gamma' G; simpl; eauto.
 (* 여기를 채우세요 *) Admitted.
```]
],
  // 보존
  "보존 1": [
이제 보존의 증명은 앞 장들에서와 거의 같은 방식으로 진행됩니다. 적절한 지점에서 치환 보조정리를 쓰고, 위의 역전 보조정리를 써서 타이핑 가정으로부터 구조적인 정보를 뽑아냅니다.
],
  "보존 2": [
- 유도의 마지막 단계가 `T_Sub`에 의한 것이라면, `S` `<:` `T`이고 `empty` `|--` `t` ∈ `S`인 타입 `S`가 있습니다. 결과는 타이핑 하위 유도에 대한 귀납 가설과 `T_Sub`를 한 번 적용하면 바로 나옵니다. ☐
],
  "preservation": linked(55)[```coq
Theorem preservation : ∀ t t' T,
     <{ empty |-- t \in T }> →
     t --> t'  →
     <{ empty |-- t' \in T }>.
Proof with eauto.
  intros t t' T HT. generalize dependent t'.
  remember empty as Gamma.
  induction HT;
       intros t' HE; subst;
       try solve [inversion HE; subst; eauto].
  - (* T_App *)
    inversion HE; subst...
    (* 대부분의 경우는 귀납법으로 바로 나오며,
       eauto가 처리해 줍니다 *)
    + (* ST_AppAbs *)
      destruct (abs_arrow _ _ _ _ _ HT₁) as [HA₁ HA₂].
      apply substitution_preserves_typing with T₀...
Qed.
```],
  // 곱과 Top을 통한 레코드
  "곱과 Top을 통한 레코드 1": [
첫째, 레코드를 핵심 언어의 일부로 다루고 그에 맞는 구문, 타이핑 규칙, 서브타이핑 규칙을 제대로 적는 것입니다. `RecordSub` 장에서 이 확장이 어떻게 이루어지는지 보여 줍니다.

반면 레코드를 파서에서 설탕을 걷어 내는 파생 형식으로 다룬다면 새 규칙은 필요 없을 것입니다. 곱 타입과 `Unit` 타입의 서브타이핑에 대한 기존 규칙이 이 인코딩을 통해 레코드 서브타이핑에 대한 합리적인 규칙을 만들어 내는지만 확인하면 됩니다. 이를 위해서는 앞서 설명한 인코딩을 조금만 바꾸면 됩니다. 튜플 인코딩의 기저 경우와 레코드 인코딩의 "상관없음" 자리표시자로 `Unit` 대신 `Top`을 쓰는 것입니다. 그러면 다음과 같습니다.

```
    {a:Nat, b:Nat} ----> {Nat,Nat}       즉 (Nat,(Nat,Top))
    {c:Nat, a:Nat} ----> {Nat,Top,Nat}   즉 (Nat,(Top,(Nat,Top)))
```
],
  // 연습문제 13
  "연습문제 13 1": [
==== 연습문제: 별 2개, 표준 (variations) <plf-Sub-lab361>
],
  "연습문제 variations": body => body,
  "연습문제 13 2": none,
  "manual_grade_for_variations": [
- 다음 타이핑 규칙을 추가한다고 해 봅시다.

  ```
        <{ Gamma |-- t ∈ S₁->S₂
  S₁ <: T₁     T₁ <: S₁      S₂ <: T₂
  -----------------------------------  (T_Funny1)
        <{ Gamma |-- t ∈ T₁->T₂
  ```

- 다음 축약 규칙을 추가한다고 해 봅시다.

  ```
  --------------------  (ST_Funny2)
  unit --> (\x:Top. x)
  ```

- 다음 서브타이핑 규칙을 추가한다고 해 봅시다.

  ```
  ----------------  (S_Funny3)
  Unit <: Top->Top
  ```

- 다음 서브타이핑 규칙을 추가한다고 해 봅시다.

  ```
  ----------------  (S_Funny4)
  Top->Top <: Unit
  ```

- 다음 축약 규칙을 추가한다고 해 봅시다.

  ```
  ---------------------  (ST_Funny5)
  (unit t) --> (t unit)
  ```

- 같은 축약 규칙_과 함께_ 새 타이핑 규칙을 추가한다고 해 봅시다.

  ```
  ---------------------  (ST_Funny5)
  (unit t) --> (t unit)
  ```

  ```
  -------------------------  (T_Funny6)
  empty |-- unit ∈ Top->Top
  ```

- 화살표 서브타이핑 규칙을 다음과 같이 _바꾼다고_ 해 봅시다.

  ```
  S₁ <: T₁   S₂ <: T₂
  -------------------  (S_Arrow')
   S₁->S₂ <: T₁->T₂
  ```

#linked(56)[```coq
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_variations : option (nat×string) := None.
☐
```]

== 연습문제: 곱 추가하기 <plf-Sub-lab362>

=== 연습문제: 별 5개, 표준 (products) <plf-Sub-lab363>
],
  "연습문제 products": body => body,
  "연습문제 13 3": none,
  "manual_grade_for_products_value_step": [
- 쌍, 첫 번째 사영과 두 번째 사영, 곱 타입에 대한 생성자는 이미 `ty`와 `tm`의 정의에 추가되어 있습니다. 치환의 정의도 이미 확장되어 있습니다.

- 주변 정의들도 그에 맞게 확장하세요(#link(<plf-MoreStlc>)[MoreSTLC] 장을 참고하세요).

  - 값 관계
  - 연산 의미론
  - 타이핑 관계

- 서브타이핑 관계를 다음 규칙으로 확장하세요.

  ```
  S₁ <: T₁    S₂ <: T₂
  --------------------  (S_Prod)
   S₁ * S₂ <: T₁ * T₂
  ```

- 새 구문 요소들을 다룰 수 있도록 진행, 보존, 그리고 이를 뒷받침하는 모든 보조정리의 증명을 확장하세요. (완전히 새로운 보조정리도 몇 개 추가해야 할 것입니다.)

#linked(57)[```coq
(* 여기를 채우세요 *)

(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_products_value_step : option (nat×string) := None.
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_products_subtype_has_type : option (nat×string) := None.
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_products_progress : option (nat×string) := None.
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_products_preservation : option (nat×string) := None.
☐
```]
],
  // 형식화된 "사고 연습문제"
  "TF": [
#linked(58)[```coq
Module FormalThoughtExercises.
Import Examples.
Notation p := "p".
Notation a := "a".

Definition TF P := P ∨ ¬P.
```]

==== 연습문제: 별 1개, 표준, 선택 (formal\_subtype\_instances\_tf\_1a) <plf-Sub-lab365>

#linked(59)[```coq
Theorem formal_subtype_instances_tf_1a:
  TF (∀ S T U V, S <: T → U <: V →
         <{{ T→S }}> <: <{{ T→S }}>).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 1개, 표준, 선택 (formal\_subtype\_instances\_tf\_1b) <plf-Sub-lab366>

#linked(60)[```coq
Theorem formal_subtype_instances_tf_1b:
  TF (∀ S T U V, S <: T → U <: V →
         <{{ Top→U }}> <: <{{ S→Top }}>).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 1개, 표준, 선택 (formal\_subtype\_instances\_tf\_1c) <plf-Sub-lab367>

#linked(61)[```coq
Theorem formal_subtype_instances_tf_1c:
  TF (∀ S T U V, S <: T → U <: V →
         <{{ (C→C)→(A×B) }}> <: <{{ (C→C)→(Top×B) }}>).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 1개, 표준, 선택 (formal\_subtype\_instances\_tf\_1d) <plf-Sub-lab368>

#linked(62)[```coq
Theorem formal_subtype_instances_tf_1d:
  TF (∀ S T U V, S <: T → U <: V →
         <{{ T→(T→U) }}> <: <{{ S→(S→V) }}>).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 1개, 표준, 선택 (formal\_subtype\_instances\_tf\_1e) <plf-Sub-lab369>

#linked(63)[```coq
Theorem formal_subtype_instances_tf_1e:
  TF (∀ S T U V, S <: T → U <: V →
         <{{ (T→T)→U }}> <: <{{ (S→S)→V }}>).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 1개, 표준, 선택 (formal\_subtype\_instances\_tf\_1f) <plf-Sub-lab370>

#linked(64)[```coq
Theorem formal_subtype_instances_tf_1f:
  TF (∀ S T U V, S <: T → U <: V →
         <{{ ((T→S)→T)→U }}> <: <{{ ((S→T)→S)→V }}>).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 1개, 표준, 선택 (formal\_subtype\_instances\_tf\_1g) <plf-Sub-lab371>

#linked(65)[```coq
Theorem formal_subtype_instances_tf_1g:
  TF (∀ S T U V, S <: T → U <: V →
         <{{ S×V }}> <: <{{ T×U }}>).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 2개, 표준, 선택 (formal\_subtype\_instances\_tf\_2a) <plf-Sub-lab372>

#linked(66)[```coq
Theorem formal_subtype_instances_tf_2a:
  TF (∀ S T,
         S <: T →
         <{{ S→S }}> <: <{{ T→T }}>).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 2개, 표준, 선택 (formal\_subtype\_instances\_tf\_2b) <plf-Sub-lab373>

#linked(67)[```coq
Theorem formal_subtype_instances_tf_2b:
  TF (∀ S,
         S <: <{{ A→A }}> →
         ∃ T,
           S = <{{ T→T }}> ∧ T <: A).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 2개, 표준, 선택 (formal\_subtype\_instances\_tf\_2d) <plf-Sub-lab374>

힌트: 증명할 진술을 일반화한 것을 assert로 세우고, (서브타이핑 유도가 아니라) 타입에 대한 귀납법을 쓰세요.

#linked(68)[```coq
Theorem formal_subtype_instances_tf_2d:
  TF (∃ S,
         S <: <{{ S→S }}>).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 2개, 표준, 선택 (formal\_subtype\_instances\_tf\_2e) <plf-Sub-lab375>

#linked(69)[```coq
Theorem formal_subtype_instances_tf_2e:
  TF (∃ S,
         <{{ S→S }}> <: S).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 2개, 표준, 선택 (formal\_subtype\_concepts\_tfa) <plf-Sub-lab376>

#linked(70)[```coq
Theorem formal_subtype_concepts_tfa:
  TF (∃ T, ∀ S, S <: T).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 2개, 표준, 선택 (formal\_subtype\_concepts\_tfb) <plf-Sub-lab377>

#linked(71)[```coq
Theorem formal_subtype_concepts_tfb:
  TF (∃ T, ∀ S, T <: S).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 2개, 표준, 선택 (formal\_subtype\_concepts\_tfc) <plf-Sub-lab378>

#linked(72)[```coq
Theorem formal_subtype_concepts_tfc:
  TF (∃ T₁ T₂, ∀ S₁ S₂, <{{ S₁×S₂ }}> <: <{{ T₁×T₂ }}>).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 2개, 표준, 선택 (formal\_subtype\_concepts\_tfd) <plf-Sub-lab379>

#linked(73)[```coq
Theorem formal_subtype_concepts_tfd:
  TF (∃ T₁ T₂, ∀ S₁ S₂, <{{ T₁×T₂ }}> <: <{{ S₁×S₂ }}>).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 2개, 표준, 선택 (formal\_subtype\_concepts\_tfe) <plf-Sub-lab380>

#linked(74)[```coq
Theorem formal_subtype_concepts_tfe:
  TF (∃ T₁ T₂, ∀ S₁ S₂, <{{ S₁→S₂ }}> <: <{{ T₁→T₂ }}>).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 2개, 표준, 선택 (formal\_subtype\_concepts\_tff) <plf-Sub-lab381>

#linked(75)[```coq
Theorem formal_subtype_concepts_tff:
  TF (∃ T₁ T₂, ∀ S₁ S₂, <{{ T₁→T₂ }}> <: <{{ S₁→S₂ }}>).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 2개, 표준, 선택 (formal\_subtype\_concepts\_tfg) <plf-Sub-lab382>

#linked(76)[```coq
Theorem formal_subtype_concepts_tfg:
  TF (∃ f : nat → ty,
         (∀ i j, i ≠ j → f i ≠ f j) ∧
         (∀ i, f (S i) <: f i)).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 2개, 표준, 선택 (formal\_subtype\_concepts\_tfh) <plf-Sub-lab383>

#linked(77)[```coq
Theorem formal_subtype_concepts_tfh:
  TF (∃ f : nat → ty,
         (∀ i j, i ≠ j → f i ≠ f j) ∧
         (∀ i, f i <: f (S i))).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

==== 연습문제: 별 3개, 표준, 선택 (formal\_proper\_subtypes) <plf-Sub-lab384>

#linked(78)[```coq
Theorem formal_proper_subtypes:
  TF (∀ T,
         ~(T = <{{ Bool }}> ∨ (∃ n, T = <{{ Base n }}>) ∨ T = <{{ Unit }}>) →
         ∃ S,
           S <: T ∧ S ≠ T).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```]

#linked(79)[```coq
End FormalThoughtExercises.

End STLCSub.

(* 2026-08-24 09:57 *)
```]
],
)

#sub(..side(ids, parts))

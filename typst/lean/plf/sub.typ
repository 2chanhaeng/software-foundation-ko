// Sub: 서브타이핑: 이 판의 몫. 본문은 /common/plf/sub.typ에 있고, 이 파일은 이 판의 레이블(ids),
// 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/plf/sub.typ": sub
#show: chapter

#let ids = (
  "Sub": <plf-Sub>,
  "개념": <plf-Sub--1>,
  "동기가 되는 예": <plf-Sub--1-1>,
  "서브타이핑과 객체 지향 언어": <plf-Sub--1-2>,
  "포섭 규칙": <plf-Sub--1-3>,
  "서브타입 관계": <plf-Sub--1-4>,
  "구조 규칙": <plf-Sub--1-4-1>,
  "곱": <plf-Sub--1-4-2>,
  "화살표": <plf-Sub--1-4-3>,
  "레코드": <plf-Sub--1-4-4>,
  "요약": <plf-Sub--1-4-6>,
  "연습문제": <plf-Sub--1-5>,
  "형식적 정의": <plf-Sub--2>,
  "핵심 정의": <plf-Sub--2-1>,
  "구문": <plf-Sub--2-1-1>,
  "치환": <plf-Sub--2-1-2>,
  "축약": <plf-Sub--2-1-3>,
  "서브타이핑": <plf-Sub--2-2>,
  "타이핑": <plf-Sub--2-3>,
  "성질": <plf-Sub--3>,
  "서브타이핑에 대한 역전 보조정리": <plf-Sub--3-1>,
  "정준형": <plf-Sub--3-2>,
  "진행": <plf-Sub--3-3>,
  "타이핑에 대한 역전 보조정리": <plf-Sub--3-4>,
  "약화": <plf-Sub--3-5>,
  "치환 2": <plf-Sub--3-6>,
  "보존": <plf-Sub--3-7>,
  "곱과 Top을 통한 레코드": <plf-Sub--3-8>,
  "연습문제 13": <plf-Sub--3-9>,
  "형식화된 \"사고 연습문제\"": <plf-Sub--3-10>,
)

#let tokens = (
  "T_App": (body: [`app`], batchim: true),
  "r": (body: [`R`], batchim: false),
  "T": (body: [`τ`], batchim: false),
  "S": (body: [`σ`], batchim: false),
  "S <: T": (body: [`σ <: τ`], batchim: true, rieul: true),
  "f": (body: [`F`], batchim: false),
  "g": (body: [`G`], batchim: false),
  "g f": (body: [`G F`], batchim: false),
  "S₁→S₂": (body: [`σ₁→σ₂`], batchim: false),
  "T₁→T₂": [`τ₁→τ₂`],
  "T₁": (body: [`τ₁`], batchim: true),
  "S₁": [`σ₁`],
  "Person → C": (body: [`Person → C`], batchim: false),
  "Student → C": [`Student → C`],
  "S₂": (body: [`σ₂`], batchim: false),
  "T₂": (body: [`τ₂`], batchim: false),
  "S_Trans": (body: [`trans`], batchim: false),
  "S_RcdWidth": (body: [`rcdWidth`], batchim: false),
  "{age:Nat,name:String} <: {age:Nat}": [`{age:Nat,name:String} <: {age:Nat}`],
  "S_RcdDepth": (body: [`rcdDepth`], batchim: false),
  "{y:Student, x:Nat} <: {y:Person}": [`{y:Student, x:Nat} <: {y:Person}`],
  "{name:String, gpa:Nat, age:Nat} <: Person": (body: [`{name:String, gpa:Nat, age:Nat} <: Person`], batchim: true),
  "Top": [`⊤`],
  "U <: V": [`υ <: δ`],
  "S, T, U, V": (body: [`σ`, `τ`, `υ`, `δ`], batchim: false),
  "Top→Top→Student": [`⊤→⊤→Student`],
  "Top → (Top → Student)": (body: [`⊤ → (⊤ → Student)`], batchim: false),
  "Si": (body: [`σi`], batchim: false),
  "S(i+1)": (body: [`σ(i+1)`], batchim: true),
  "S₀, S₁": [`σ₀`, `σ₁`],
  "{x:A, y:C→C}": [`{x:A, y:C→C}`],
  "{x:A, y:C→C} <: T": (body: [`{x:A, y:C→C} <: τ`], batchim: false),
  "Unit, Top": [`Unit`, `⊤`],
  "value": (body: [`IsValue`], batchim: false),
  "step": [`Step`],
  "S_Refl": [`refl`],
  "S_Top": [`top`],
  "T_Sub": (body: [`sub`], batchim: false),
  "Base n": [`Base n`],
  "tm_true": (body: [`tru`], batchim: false),
  "tm_false": [`fls`],
  "empty |-- t ∈ T": (body: [`∅ ⊢ t ⦂ τ`], batchim: true),
  "t": (body: [`t`], batchim: false),
  "T_Abs, T_Unit, T_True, T_False": [`abs`, `unit`, `tru`, `fls`],
  "T_Var": (body: [`var`], batchim: false),
  "t = t₁ t₂, T = T₂, empty |-- t₁ ∈ T₁ → T₂, empty |-- t₂ ∈ T₁": (body: [`t = t₁ t₂`, `τ = τ₂`, `∅ ⊢ t₁ ⦂ τ₁ → τ₂`, `∅ ⊢ t₂ ⦂ τ₁`], batchim: true),
  "t₁ t₂": (body: [`t₁`, `t₂`], batchim: false),
  "T₁, T₂": (body: [`τ₁`, `τ₂`], batchim: false),
  "t₁ --> t₁'": (body: [`t₁ ⟶ t₁'`], batchim: true),
  "ST_App1": (body: [`app₁'`], batchim: true),
  "t₁ t₂ --> t₁' t₂": [`t₁ t₂ ⟶ t₁' t₂`],
  "t₂ --> t₂'": (body: [`t₂ ⟶ t₂'`], batchim: true),
  "ST_App2": [`app₂`],
  "t₁ t₂ --> t₁ t₂'": [`t₁ t₂ ⟶ t₁ t₂'`],
  "x, S₁, s₂": [`x`, `σ₁`, `s₂`],
  "\\x:S₁,s₂": [`λ x : σ₁ . s₂`],
  "ST_AppAbs": [`appAbs`],
  "(\\x:S₁,s₂) t₂ --> [x:=t₂]s₂": [`(λ x : σ₁ . s₂) t₂ ⟶ [x := t₂] s₂`],
  "T_If": (body: [`if`], batchim: false),
  "empty |-- t₁ ∈ Bool, empty |-- t₂ ∈ T, empty |-- t₃ ∈ T": (body: [`∅ ⊢ t₁ ⦂ Bool`, `∅ ⊢ t₂ ⦂ τ`, `∅ ⊢ t₃ ⦂ τ`], batchim: true),
  "t = if t₁ then t₂ else t₃": [`t = if t₁ then t₂ else t₃`],
  "t₁ = true": (body: [`t₁ = true`], batchim: true),
  "t₁ = false": [`t₁ = false`],
  "ST_IfTrue": (body: [`ifTrue`], batchim: false),
  "ST_IfFalse": (body: [`ifFalse`], batchim: false),
  "ST_If": [`if`],
  "T₁ <: T₂": (body: [`τ₁ <: τ₂`], batchim: true),
  "empty |-- t₁ ∈ T₁": [`∅ ⊢ t₁ ⦂ τ₁`],
  "inversion": [`inversion`],
  "has_type": [`HasType`],
  "Gamma |-- \\x:S₁,t₂ ∈ T": (body: [`Γ ⊢ λ x : σ₁ . t₂ ⦂ τ`], batchim: true),
  "x⊢>S₁; Gamma |-- t₂ ∈ S₂": (body: [`x ↦ σ₁ ;  Γ ⊢ t₂ ⦂ σ₂`], batchim: true),
  "S₁ → S₂ <: T": (body: [`σ₁ → σ₂ <: τ`], batchim: false),
  "Gamma, x, S₁, t₂, T": (body: [`Γ`, `x`, `σ₁`, `t₂`, `τ`], batchim: false),
  "Gamma |-- \\x:S₁,t₂ ∈ S": [`Γ ⊢ λx : σ₁. t₂ ⦂ σ`],
  "S₁ → S₂ <: S": (body: [`σ₁ → σ₂ <: σ`], batchim: true),
  "x:S₁; Gamma |-- t₂ ∈ S₂": [`x↦σ₁; Γ ⊢ t₂ ⦂ σ₂`],
  "t --> t'": (body: [`t ⟶ t'`], batchim: true),
  "empty |-- t' ∈ T": (body: [`∅ ⊢ t' ⦂ τ`], batchim: false),
  "t₁ t₂ (2)": (body: [`t₁ t₂`], batchim: false),
  "t₁ = \\x:S,t₁₂": (body: [`t₁ = λ x:σ . t₁₂`], batchim: true),
  "t' = [x:=t₂]t₁₂": [`t' = [x:=t₂] t₁₂`],
  "T₁ <: S": (body: [`τ₁ <: σ`], batchim: true),
  "x:S₁ |-- s₂ ∈ T₂": [`x ↦ σ ; ∅ ⊢ t₁₂ ⦂ τ₂`],
  "substitution_preserves_typing": [`substitution_preserves_typing`],
  "empty |-- [x:=t₂] t₁₂ ∈ T₂": (body: [`∅ ⊢ [x:=t₂] t₁₂ ⦂ τ₂`], batchim: false),
  "empty |-- t₁' : Bool": [`∅ ⊢ t₁' : Bool`],
  "t' = if t₁' then t₂ else t₃": [`t' = if t₁' then t₂ else t₃`],
  "empty |-- t₁' ∈ Bool": (body: [`∅ ⊢ t₁' ⦂ Bool`], batchim: true),
  "t' = t₂": (body: [`t' = t₂`], batchim: true),
  "t' = t₃": (body: [`t' = t₃`], batchim: true),
)

#let parts = (
  // Sub
  "Sub 1": none,
  // 동기가 되는 예
  "동기가 되는 예 1": [
#display(```
Person  = {name:String, age:Nat}
Student = {name:String, age:Nat, gpa:Nat}
```)
],
  "동기가 되는 예 2": [
#display(```
(λ R:Person. (R.age)+1) {name="Pat", age=21, gpa=1}
```)
],
  // 서브타이핑과 객체 지향 언어
  "서브타이핑과 객체 지향 언어 1": [
Java, C\# 등의 _객체_는 레코드로 생각할 수 있습니다. 이 레코드의 필드 중 일부는 함수("메서드")이고 일부는 데이터 값("필드" 또는 "인스턴스 변수")입니다. 객체 `o`의 메서드 `m`을 인자 `a₁..an`에 대해 호출하는 것은 대략 `o`에서 `m` 필드를 사영해 내어 `a₁..an`에 적용하는 것입니다.
],
  "서브타이핑과 객체 지향 언어 2": [
여기서는 단순하게 하기 위해 이런 문제는 전혀 다루지 않겠습니다. 사실 객체나 클래스에 대해서도 더는 이야기하지 않을 것입니다(관심이 있다면 #citation[Pierce (2002)][Benjamin C. Pierce (2002). #link("https://tinyurl.com/gtnudmu")[“Types and Programming Languages”]\. _MIT Press._ .]에 많은 논의가 있습니다). 그 대신 서브클래스/서브인터페이스 관계 뒤에 있는 핵심 개념을 STLC라는 단순화된 환경에서 공부하겠습니다.
],
  // 포섭 규칙
  "포섭 규칙 1": [
이 장의 목표는 (기본 확장 몇 가지를 갖춘) 단순 타입 람다 계산법에 서브타이핑을 추가하는 것입니다. 여기에는 두 단계가 있습니다.
],
  "포섭 규칙 2": [
#display(centered: true, ```
Γ ⊢ t₁ ⦂ τ₁
 τ₁ <: τ₂
-----------  (sub)
Γ ⊢ t₁ ⦂ τ₂
```)
],
  "포섭 규칙 3": [
이를테면 `t₁`이 필드가 두 개인 레코드라는 것(예를 들어 `τ₁ = {x:α→α, y:β→β}`)을 알고 있더라도, 필드 하나만 있는 레코드를 요구하는 함수에 `t₁`을 넘길 수 있도록 필드 하나는 잊어버리기로(`τ₂ = {y:β→β}`) 할 수 있습니다.
],
  // 구조 규칙
  "구조 규칙 1": [
먼저 특정 타입 생성자와 무관한 두 가지 "구조 규칙"을 둡니다. 하나는 _추이성_ 규칙으로, 직관적으로 말하면 `σ`가 `υ`보다 더 낫고(더 풍부하고, 더 안전하고) `υ` 역시 `τ`보다 더 나으면 `σ`는 `τ`보다 더 낫다는 뜻입니다\...

#display(centered: true, ```
σ <: υ
υ <: τ
------  (trans)
σ <: τ
```)
],
  "구조 규칙 2": [
#display(centered: true, ```
------  (refl)
τ <: τ
```)
],
  // 곱
  "곱 1": [
#display(centered: true, ```
     σ₁ <: τ₁
     σ₂ <: τ₂
------------------  (prod)
σ₁ × σ₂ <: τ₁ × τ₂
```)
],
  // 화살표
  "화살표 1": [
#display(```
F : C → Student
G : (C→Person) → D
```)
],
  "화살표 2": [
#display(centered: true, ```
     σ₂ <: τ₂
------------------  (arrow_co)
σ₁ → σ₂ <: σ₁ → τ₂
```)
],
  "화살표 3": [
#display(centered: true, ```
     τ₁ <: σ₁
     σ₂ <: τ₂
------------------  (arrow)
σ₁ → σ₂ <: τ₁ → τ₂
```)
],
  "화살표 4": [
#display(```
F : Person → C
G : (Student → C) → D
```)
],
  "화살표 5": [
#quiz[
`σ <: τ`이고 `υ <: δ`라고 합시다. 다음 서브타이핑 단언 중 _거짓_인 것은 무엇일까요?

(A) `σ×υ <: τ×δ`

(B) `τ→υ <: σ→υ`

(C) `(σ→υ) → (σ×δ)  <:  (σ→υ) → (τ×υ)`

(D) `(τ×υ) → δ  <:  (σ×υ) → δ`

(E) `σ→υ <: σ→δ`

#solution[
(C). 바깥쪽 화살표에 `arrow` 규칙을 적용하면 남는 것은 `σ×δ <: τ×υ`이고, 이를 `prod` 규칙으로 보이려면 `δ <: υ` 관계가 필요합니다. 이는 주어진 `υ <: δ`와 반대 방향입니다.
]
]

#quiz[
이번에도 `σ <: τ`이고 `υ <: δ`라고 합시다. 다음 중 옳지 않은 것은 무엇일까요?

(A) `(τ→τ)×υ  <: (σ→τ)×δ`

(B) `τ→υ <: σ→δ`

(C) `(σ→υ) → (σ→δ)  <:  (τ→υ) → (τ→δ)`

(D) `(σ→δ) → δ  <:  (τ→υ) → δ`

(E) `σ → (δ→υ) <: σ → (υ→υ)`

#solution[
(C). 바깥쪽 화살표에 `arrow` 규칙을 적용하면 `σ→δ <: τ→δ`가 필요하고, 여기에 다시 `arrow` 규칙을 적용하면 `τ <: σ`가 필요합니다. 이는 주어진 `σ <: τ`와 반대 방향입니다.
]
]
],
  // 레코드
  "레코드 1": [
#display(```
{name:String, age:Nat, gpa:Nat} <: {name:String, age:Nat}
         {name:String, age:Nat} <: {name:String}
                  {name:String} <: {}
```)
],
  "레코드 2": [
#display(```
{x:Student} <: {x:Person}
```)
],
  "레코드 3": [
#display(```
{name:String,age:Nat} <: {age:Nat,name:String}
```)
],
  "레코드 4": [
이 요구 사항들을 레코드에 대한 서브타이핑 규칙 하나로 다음과 같이 형식화할 _수도_ 있습니다.

#display(centered: true, ```
         ∀ jₖ in j₁..jₙ,
    ∃ iₚ in i₁..iₘ, such that
        jₖ=iₚ and σₚ <: τₖ
----------------------------------  (rcd)
{i₁:σ₁...iₘ:σₘ} <: {j₁:τ₁...jₙ:τₙ}
```)
],
  "레코드 5": [
#display(centered: true, ```
              n > m
----------------------------------  (rcdWidth)
{i₁:τ₁...iₙ:τₙ} <: {i₁:τ₁...iₘ:τₘ}
```)
],
  "레코드 6": [
#display(centered: true, ```
     σ₁ <: τ₁  ...  σₙ <: τₙ
----------------------------------  (rcdDepth)
{i₁:σ₁...iₙ:σₙ} <: {i₁:τ₁...iₙ:τₙ}
```)
],
  "레코드 7": [
#display(centered: true, ```
{i₁:σ₁...iₙ:σₙ}의 필드 순서를 바꾸면 {j₁:τ₁...jₙ:τₙ}
---------------------------------------------------  (rcdPerm)
        {i₁:σ₁...iₙ:σₙ} <: {j₁:τ₁...jₙ:τₙ}
```)
],
  "레코드 8": none,
  "연습문제 arrow_sub_wrong": body => exercise(stars: 2, name: "arrow_sub_wrong", manual: true, body),
  "레코드 9": [
#display(centered: true, ```
     σ₁ <: τ₁
     σ₂ <: τ₂
------------------  (arrowWrong)
σ₁ → σ₂ <: τ₁ → τ₂
```)
],
  "레코드 10": [
#display(```
F : Student → Nat
G : (Person → Nat) → Nat
```)
],
  "manual_grade_for_arrow_sub_wrong": [
==== ⊤ <plf-Sub--1-4-5>

마지막으로 서브타입 관계에 최대 원소, 즉 다른 모든 타입보다 위에 있고 (타입이 올바른) 모든 값이 속하는 타입을 두면 편리합니다. 이를 위해 새 타입 상수 `⊤`(읽을 때는 "top", 적을 때는 ⊤) 하나를 언어에 추가하고, 서브타입 관계에서 이 타입을 다른 모든 타입 위에 두는 서브타이핑 규칙을 함께 추가합니다.

#display(centered: true, ```
------  (⊤)
σ <: ⊤
```)
],
  // 요약
  "요약 1": [
- 기본 타입 `⊤` 하나를 추가하고,
- 포섭 규칙을

#display(centered: true, ```
Γ ⊢ t₁ ⦂ τ₁
 τ₁ <: τ₂
-----------  (sub)
Γ ⊢ t₁ ⦂ τ₂
```)

타이핑 관계에 추가하고,

- 서브타입 관계를 다음과 같이 정의합니다.

#display(centered: true, ```
                      σ <: υ
                      υ <: τ
                      ------                         (trans)
                      σ <: τ

                      ------                         (refl)
                      τ <: τ

                      ------                         (⊤)
                      σ <: ⊤

                     σ₁ <: τ₁
                     σ₂ <: τ₂
                ------------------                   (prod)
                σ₁ × σ₂ <: τ₁ × τ₂

                     τ₁ <: σ₁
                     σ₂ <: τ₂
                ------------------                   (arrow)
                σ₁ → σ₂ <: τ₁ → τ₂

                      n > m
        ----------------------------------           (rcdWidth)
        {i₁:τ₁...iₙ:τₙ} <: {i₁:τ₁...iₘ:τₘ}

             σ₁ <: τ₁  ...  σₙ <: τₙ
        ----------------------------------           (rcdDepth)
        {i₁:σ₁...iₙ:σₙ} <: {i₁:τ₁...iₙ:τₙ}

{i₁:σ₁...iₙ:σₙ}의 필드 순서를 바꾸면 {j₁:τ₁...jₙ:τₙ}
---------------------------------------------------  (rcdPerm)
        {i₁:σ₁...iₙ:σₙ} <: {j₁:τ₁...jₙ:τₙ}
```)

#quiz[
`σ <: τ`이고 `υ <: δ`라고 합시다. 다음 서브타이핑 단언 중 거짓인 것은 무엇일까요?

(A) `σ×υ <: ⊤`

(B) `{i₁:σ,i₂:τ}→υ <: {i₁:σ,i₂:τ,i₃:δ}→υ`

(C) `(σ→τ) → (⊤ → ⊤)  <:  (σ→τ) → ⊤`

(D) `(⊤ → ⊤) → δ  <:  ⊤ → δ`

(E) `σ → {i₁:υ,i₂:δ} <: σ → {i₂:δ,i₁:υ}`

#solution[
(D). `arrow` 규칙을 적용하려면 `⊤ <: ⊤→⊤` 관계가 성립해야 하지만, 왼쪽에 `⊤` 타입이 오는 규칙은 `refl`뿐이고 `⊤→⊤ ≠ ⊤`이므로 이를 유도할 방법이 없습니다.
]
]

#quiz[
이것들은 어떨까요?

(A) `{i₁:⊤} <: ⊤`

(B) `⊤ → (⊤ → ⊤)  <:  ⊤ → ⊤`

(C) `{i₁:τ} → {i₁:τ}  <:  {i₁:τ,i₂:σ} → ⊤`

(D) `{i₁:τ,i₂:δ,i₃:δ} <: {i₁:σ,i₂:υ} × {i₃:δ}`

(E) `⊤ → {i₁:υ,i₂:δ} <: {i₁:σ} → {i₂:δ,i₁:δ}`

#solution[
(D). 왼쪽은 레코드 타입이고 오른쪽은 곱 타입입니다. 이 두 타입 형성자를 서로 관련짓는 규칙이 없으므로, 필드 타입들이 어떻게 맞아떨어지든 레코드 타입은 결코 곱 타입의 서브타입이 될 수 없습니다.
]
]
],
  // 연습문제
  "연습문제 1": none,
  "연습문제 subtype_instances_tf_1": body => exercise(stars: 1, name: "subtype_instances_tf_1", optional: true, body),
  "연습문제 2": [
- `τ→σ <: τ→σ`

- `⊤→υ <: σ→⊤`

- `(C→C) → (A*B)  <:  (C→C) → (⊤*B)`

- `τ→τ→υ <: σ→σ→δ`

- `(τ→τ)→υ <: (σ→σ)→δ`

- `((τ→σ)→τ)→υ <: ((σ→τ)→σ)→δ`

- `σ*δ <: τ*υ`
],
  "연습문제 3": none,
  "연습문제 subtype_order": body => exercise(stars: 2, name: "subtype_order", manual: true, body),
  "연습문제 4": [
- `⊤`
- `⊤ → Student`
- `Student → Person`
- `Student → ⊤`
- `Person → Student`
],
  "manual_grade_for_subtype_order": [
#exercise(stars: 1, name: "subtype_instances_tf_2", manual: true)[
다음 진술 중 어느 것이 참일까요? 각각 뒤에 _참_ 또는 _거짓_을 적으세요. ∀

#display(```
∀ σ τ,
    σ <: τ  →
    σ→σ   <:  τ→τ
```)

#display(```
∀ σ,
     σ <: υ→υ →
     ∃ τ,
        σ = τ→τ  ∧  τ <: υ
```)

#display(```
∀ σ τ₁ τ₂,
     (σ <: τ₁ → τ₂) →
     ∃ σ₁ σ₂,
        σ = σ₁ → σ₂  ∧  τ₁ <: σ₁  ∧  σ₂ <: τ₂
```)

#display(```
∃ σ, σ <: σ → σ
```)

#display(```
∃ σ, σ→σ <: σ
```)

#display(```
∀ σ τ₁ τ₂,
     σ <: τ₁×τ₂ →
     ∃ σ₁ σ₂,
        σ = σ₁×σ₂  ∧  σ₁ <: τ₁  ∧  σ₂ <: τ₂
```)
]
],
  "연습문제 subtype_concepts_tf": body => exercise(stars: 1, name: "subtype_concepts_tf", manual: true, body),
  "연습문제 5": [
- 다른 모든 타입의 슈퍼타입인 타입이 존재합니다.

- 다른 모든 타입의 서브타입인 타입이 존재합니다.

- 다른 모든 쌍 타입의 슈퍼타입인 쌍 타입이 존재합니다.

- 다른 모든 쌍 타입의 서브타입인 쌍 타입이 존재합니다.

- 다른 모든 화살표 타입의 슈퍼타입인 화살표 타입이 존재합니다.

- 다른 모든 화살표 타입의 서브타입인 화살표 타입이 존재합니다.
],
  "연습문제 6": none,
  "연습문제 7": none,
  "연습문제 8": [
- 서브타입 관계에서 서로 다른 타입들로 이루어진 무한 _상승_ 사슬이 존재합니다. 즉 모든 `σi`가 서로 다르고 각 `σ(i+1)`이 `σi`의 슈퍼타입인 무한한 타입 수열 `σ₀`, `σ₁`, \...이 존재합니다.
],
  "manual_grade_for_subtype_concepts_tf": [
#exercise(stars: 2, name: "proper_subtypes", manual: true)[
다음 진술은 참일까요, 거짓일까요? 답을 간단히 설명하세요. (여기와 아래에서 `A`는 임의의 기본 타입을 나타냅니다.)

#display(```
∀ τ,
     ¬(τ = Bool ∨ τ = A) →
     ∃ σ,
        σ <: τ  ∧  σ ≠ τ
```)
]

#exercise(stars: 2, name: "small_large_1", manual: true)[
- 다음 단언을 참으로 만드는 _가장 작은_ 타입 `τ`("가장 작은"은 서브타입 관계에서)는 무엇일까요? (기본 타입 중에 `Unit`이 있고 이 타입의 상수로 `unit`이 있다고 가정합니다.)

#display(```
∅ ⊢ (λP:τ×⊤. P.fst) ((λZ:A. Z), unit) ⦂ A→A
```)

- 같은 단언을 참으로 만드는 _가장 큰_ 타입 `τ`는 무엇일까요?
]

#exercise(stars: 2, name: "small_large_2", manual: true)[
- 다음 단언을 참으로 만드는 _가장 작은_ 타입 `τ`는 무엇일까요?

#display(```
∅ ⊢ (λP:(A→A × B→B). P) ((λZ:A. Z), (λZ:B. Z)) ⦂ τ
```)

- 같은 단언을 참으로 만드는 _가장 큰_ 타입 `τ`는 무엇일까요?
]

#exercise(stars: 2, name: "small_large_3", optional: true)[
- 다음 단언을 참으로 만드는 _가장 작은_ 타입 `τ`는 무엇일까요?

#display(```
X:A ⊢ (λP:(A×τ). (P.snd) (P.fst)) (X, λZ:A. Z) ⦂ A
```)

- 같은 단언을 참으로 만드는 _가장 큰_ 타입 `τ`는 무엇일까요?
]

#quiz[
다음 단언을 참으로 만드는 _가장 작은_ 타입 `τ`는 무엇일까요?

#display(```
X:A ⊢ (λP:(A×τ). (P.snd) (P.fst)) (X, λZ:A. Z) ⦂ A
```)

(A) `⊤`

(B) `A`

(C) `⊤→⊤`

(D) `⊤→A`

(E) `A→A`

(F) `A→⊤`

#solution[
(E) `A→A`. `τ`는 화살표 타입 `τ₁→τ₂`여야 합니다. 프로그램에서 제약 조건을 읽어 내면 `A <: τ₁`(`P.snd`를 `P.fst`에 적용하는 데서), `τ₂ <: A`(결과 타입에서), 그리고 `A→A <: τ₁→τ₂`(`(A × A→A) <: (A × τ)`를 역전한 뒤 바깥쪽 적용에서)를 얻는데, 이들을 함께 놓고 보면 `τ₁ = A`이고 `τ₂ = A`일 수밖에 없습니다.
]
]

#quiz[
다음 단언을 참으로 만드는 _가장 큰_ 타입 `τ`는 무엇일까요?

#display(```
X:A ⊢ (λP:(A×τ). (P.snd) (P.fst)) (X, λZ:A. Z) ⦂ A
```)

(A) `⊤`

(B) `A`

(C) `⊤→⊤`

(D) `⊤→A`

(E) `A→A`

(F) `A→⊤`

#solution[
(E) `A→A`. 앞의 퀴즈에서처럼 제약 조건 때문에 정확히 `τ₁ = A`이고 `τ₂ = A`여야 하므로, `A→A`는 조건을 만족하는 가장 작은 타입이자 가장 큰 타입입니다.
]
]

#quiz[
"`Bool` 타입에는 진서브타입(proper subtype)이 없다." (즉 `Bool`보다 작은 타입은 `Bool` 자신뿐입니다.)

(A) 참

(B) 거짓

#solution[
(A) 참. `Bool`은 기본 타입이고, `trans`, `⊤`, `prod`, `arrow`, `rcd` 계열 규칙 중 어느 것으로도 임의의 `σ`에 대해 `σ <: Bool`이라는 결론을 낼 수 없으므로, 적용할 수 있는 규칙은 `refl`뿐입니다.
]
]

#quiz[
"`σ`, `τ₁`, `τ₂`가 `σ <: τ₁ → τ₂`인 타입이라고 하자. 그러면 `σ` 자신도 화살표 타입이다. 즉 어떤 `σ₁`과 `σ₂`에 대해 `σ = σ₁ → σ₂`이고, `τ₁` \<: `σ₁`이며 `σ₂ <: τ₂`이다."

(A) 참

(B) 거짓

#solution[
(A) 참. 이것은 화살표 서브타이핑에 대한 역전 보조정리로, 이 장의 뒷부분에서 `sub_inversion_arrow`로 증명합니다.
]
]

#exercise(stars: 2, name: "small_large_4", manual: true)[
- 다음 단언을 참으로 만드는 _가장 작은_ 타입 `τ`는 (존재한다면) 무엇일까요?

#display(```
∃ σ,
  ∅ ⊢ (λP:(A×τ). (P.snd) (P.fst)) ⦂ σ
```)

- 같은 단언을 참으로 만드는 _가장 큰_ 타입 `τ`는 무엇일까요?
]
],
  "연습문제 smallest_1": body => exercise(stars: 2, name: "smallest_1", manual: true, body),
  "연습문제 9": [
#display(```
∃ σ t,
  ∅ ⊢ (λX:τ. X X) t ⦂ σ
```)
],
  "manual_grade_for_smallest_1": [
#exercise(stars: 2, name: "smallest_2", manual: true)[
다음 단언을 참으로 만드는 _가장 작은_ 타입 `τ`는 무엇일까요?

#display(```
∅ ⊢ (λX:⊤. X) ((λZ:A. Z), (λZ:B. Z)) ⦂ τ
```)
]
],
  "연습문제 count_supertypes": body => exercise(stars: 3, name: "count_supertypes", optional: true, body),
  "연습문제 10": none,
  "연습문제 pair_permutation": body => exercise(stars: 2, name: "pair_permutation", manual: true, body),
  "연습문제 11": [
#display(centered: true, ```
     σ₁ <: τ₁
     σ₂ <: τ₂
------------------  (prod)
σ₁ × σ₂ <: τ₁ × τ₂
```)
],
  "연습문제 12": [
#display(centered: true, ```
------------------
τ₁ × τ₂ <: τ₂ × τ₁
```)
],
  "manual_grade_for_pair_permutation": none,
  // 형식적 정의
  "형식적 정의 1": [
```lean
namespace StlcSub

open scoped MyGetElem
```

위에서 논의한 내용을 형식화하는 데 필요한 정의 대부분, 특히 언어의 구문과 연산 의미론은 앞 장에서 본 것과 똑같습니다. 타이핑 관계를 포섭 규칙으로 확장하고 서브타이핑 관계에 대한 새 `inductive` 정의를 추가하기만 하면 됩니다. 먼저 똑같은 부분부터 해 봅시다.
],
  // 구문
  "ty": [
```lean
inductive Ty : Type where
  | top   : Ty
  | bool  : Ty
  | base  : String → Ty
  | arrow : Ty → Ty → Ty
  | unit  : Ty
  | prod : Ty → Ty → Ty

inductive Tm : Type where
  | var : String → Tm
  | app : Tm → Tm → Tm
  | abs : String → Ty → Tm → Tm
  | tru : Tm
  | fls : Tm
  | ite : Tm → Tm → Tm → Tm
  | unit : Tm
  | pair : Tm → Tm → Tm
  | fst : Tm → Tm
  | snd : Tm → Tm
```

이 언어는 #link(<plf-Stlc>)[Stlc] 장의 공용 `<{ ... }>` 표기법을 사용합니다. 항 자리에 오는 라틴 대문자 식별자는 `Tm` 변수입니다. 타입 자리에서는 `Bool`과 `Unit`이 위에서 따로 정의한 타입을 가리키고, `A`, `Int`, `String`처럼 그 밖의 라틴 대문자 식별자는 `Ty`의 기본 타입을 가리킵니다. 소문자 식별자와 그리스 문자 식별자는 스코프 안에 있는 Lean 변수를 직접 가리키며, 임의의 Lean 식을 쓰려면 `~` 안티쿼테이션(antiquotation)이 필요합니다.

#details(summary: [표기법])[
```lean
scoped syntax:50 stlcTy:51 " × " stlcTy:50 : stlcTy
scoped syntax:max " ⊤ " : stlcTy
scoped syntax:50 "if " stlcTm:51 " then " stlcTm:50
  " else " stlcTm:50 : stlcTm
scoped syntax:max " ( " stlcTm:60 " , " stlcTm:60 " ) " : stlcTm

namespace Elab

open StlcCommon
open Lean Meta Elab Term

def language : Language where
  tyType := ``Ty
  tmType := ``Tm
  arrowCtor := ``Ty.arrow
  varCtor := ``Tm.var
  appCtor := ``Tm.app
  absCtor := ``Tm.abs
  -- 나중에 정의함
  subst := `StlcSub.subst
  hasType := `StlcSub.HasType

def subTyHandler : TyElabHandler :=
  fun recur k T => do
    match T with
    | `(stlcTy| ⊤) => do
        return mkConst ``Ty.top
    | `(stlcTy| Bool) => do
        return mkConst ``Ty.bool
    | `(stlcTy| Unit) => do
        return mkConst ``Ty.unit
    | `(stlcTy| $T₁:stlcTy × $T₂:stlcTy) => do
        let T₁ ← recur T₁
        let T₂ ← recur T₂
        return mkApp2 (mkConst ``Ty.prod) T₁ T₂
    | _ => k T

/--
Make unresolved type identifiers "base types".
This must run after `commonTyHandler`
so a Lean variable `τ : Ty` is implicitly antiquoted first.
-/

def baseTyHandler : TyElabHandler :=
  fun _recur k T => do
    match T with
    | `(stlcTy| $id:ident) => do
        match classifyIdent? id with
        | some (.object, name) =>
          return mkApp (mkConst ``Ty.base) (mkStrLit name)
        | _ => k T
    | _ => k T

def tyHandlers : TyElabHandler :=
  subTyHandler.orElse
    ((commonTyHandler language).orElse baseTyHandler)

partial def elabTy : TyElab :=
  tyHandlers elabTy <| unsupportedTy language

def subTmHandler : TmElabHandler :=
  fun recur k Γ free t => do
    match t with
    | `(stlcTm| true) =>
        return (mkConst ``Tm.tru, free)
    | `(stlcTm| false) =>
        return (mkConst ``Tm.fls, free)
    | `(stlcTm| Bool) =>
        throwError "`Bool` is not a valid term."
    | `(stlcTm| Unit) =>
        throwError "`Unit` is not a valid term."
    | `(stlcTm| if $c:stlcTm then $t:stlcTm else $e:stlcTm) => do
        let (c, free) ← recur Γ free c
        let (t, free) ← recur Γ free t
        let (e, free) ← recur Γ free e
        return (mkApp3 (mkConst ``Tm.ite) c t e, free)
    | `(stlcTm| unit) =>
        return (mkConst ``Tm.unit, free)
    | `(stlcTm| ($t₁:stlcTm, $t₂:stlcTm)) => do
        let (t₁, free) ← recur Γ free t₁
        let (t₂, free) ← recur Γ free t₂
        return (mkApp2 (mkConst ``Tm.pair) t₁ t₂, free)
    | `(stlcTm| fst $t:stlcTm) => do
        let (t, free) ← recur Γ free t
        return (mkApp (mkConst ``Tm.fst) t, free)
    | `(stlcTm| snd $t:stlcTm) => do
        let (t, free) ← recur Γ free t
        return (mkApp (mkConst ``Tm.snd) t, free)
    | _ => k Γ free t

def tmHandlers : TmElabHandler :=
  subTmHandler.orElse (commonTmHandler language elabTy)

partial def elabTm : TmElab := tmHandlers elabTm unsupportedTm

def elabCtx : CtxElab :=
  elabCtxCommon language elabTy

@[scoped term_elab StlcCommon.bracket]
def elabBracket : TermElab :=
  fun stx expectedType? => do
    let `(<{ $q:stlcQuoted }>) := stx
      | throwUnsupportedSyntax
    elabQuoted language elabTy elabTm elabCtx q expectedType?

end Elab

open scoped Elab

namespace Delab

open StlcCommon Elab Delab
open Lean PrettyPrinter Delaborator

@[app_unexpander Ty.top]
private def Ty.unexpandTop : Unexpander
  | _ => `(<{ ⊤ }>)

@[app_unexpander Ty.bool]
private def Ty.unexpandBool : Unexpander
  | stx => do
      let Bool := mkObjectIdentFrom stx "Bool"
      let T ← `(stlcTy| $Bool:ident)
      `(<{ $T:stlcTy }>)

@[app_unexpander Ty.unit]
private def Ty.unexpandUnit : Unexpander
  | stx => do
      let Unit := mkObjectIdentFrom stx "Unit"
      let T ← `(stlcTy| $Unit:ident)
      `(<{ $T:stlcTy }>)

@[app_unexpander Ty.arrow]
private def Ty.unexpandArrow : Unexpander := Delab.unexpandArrow

@[app_unexpander Ty.prod]
private def Ty.unexpandProd : Unexpander
  | `($_ $T₁ $T₂) => do
      let T₁' := getTy T₁
      let T₂' := getTy T₂
      `(<{ $T₁':stlcTy × $T₂':stlcTy }>)
  | _ => throw ()

private def reservedTyNames : String → Bool
  | "Bool" | "Unit" => true
  | _ => false

@[app_unexpander Ty.base]
private def Ty.unexpandBase : Unexpander
  | stx@`($_ $s:str) => do
      let name := s.getString
      let id := mkObjectIdentFrom stx name
      match classifyIdent? id, reservedTyNames name with
      | some (.object, _), false =>
          let T ← `(stlcTy| $id:ident)
          `(<{ $T:stlcTy }>)
      | _, _ => throw ()
  | _ => throw ()

private def reservedTmNames : String → Bool
  | "true" | "false" | "Bool"
  | "Unit" | "unit" | "fst"
  | "snd" => true
  | _ => false

@[app_unexpander Tm.var]
private def Tm.unexpandVar : Unexpander :=
  Delab.unexpandVar reservedTmNames ``Tm.var

@[app_delab Tm.var]
private def Tm.delabVar : Delab := Delab.delabVar ``Tm.var

@[app_unexpander Tm.app]
private def Tm.unexpandApp : Unexpander := Delab.unexpandApp

@[app_unexpander Tm.abs]
private def Tm.unexpandAbs : Unexpander := Delab.unexpandAbs

@[app_unexpander Tm.tru]
private def Tm.unexpandTru : Unexpander
  | stx => do
      let tru := mkObjectIdentFrom stx "true"
      let t ← `(stlcTm| $tru:ident)
      `(<{ $t:stlcTm }>)

@[app_unexpander Tm.fls]
private def Tm.unexpandFls : Unexpander
  | stx => do
      let fls := mkObjectIdentFrom stx "false"
      let t ← `(stlcTm| $fls:ident)
      `(<{ $t:stlcTm }>)

@[app_unexpander Tm.ite]
private def Tm.unexpandIte : Unexpander
  | `($_ $c $t $e) => do
      let c' := getTm c
      let t' := getTm t
      let e' := getTm e
      `(<{if $c':stlcTm then $t':stlcTm else $e':stlcTm }>)
  | _ => throw ()

@[app_unexpander Tm.unit]
private def Tm.unexpandUnit : Unexpander
  | stx => do
      let unit := mkObjectIdentFrom stx "unit"
      let t ← `(stlcTm| $unit:ident)
      `(<{ $t:stlcTm }>)

@[app_unexpander Tm.pair]
private def Tm.unexpandPair : Unexpander
  | `($_ $t₁ $t₂) => do
      let t₁' := getTm t₁
      let t₂' := getTm t₂
      `(<{ ($t₁':stlcTm, $t₂':stlcTm) }>)
  | _ => throw ()

@[app_unexpander Tm.fst]
private def Tm.unexpandFst : Unexpander
  | stx@`($_ $t) => do
      let fst := mkObjectIdentFrom stx "fst"
      let t' := getTm t
      `(<{ $fst:ident $t':stlcTm }>)
  | _ => throw ()

@[app_unexpander Tm.snd]
private def Tm.unexpandSnd : Unexpander
  | stx@`($_ $t) => do
      let snd := mkObjectIdentFrom stx "snd"
      let t' := getTm t
      `(<{ $snd:ident $t':stlcTm }>)
  | _ => throw ()

end Delab
```
]
],
  // 치환
  "subst": [
```lean
def subst (x : String) (s : Tm) (t : Tm) : Tm :=
  match t with
  -- 순수 STLC
  | .var y =>
      if x = y then s else t
  | .abs y τ t₁ =>
      if x = y then t else <{ λ y : τ . [x := s] t₁ }>
  | .app t₁ t₂ =>
      <{ ([x := s] t₁) ([x := s] t₂) }>
  -- 유닛
  | .unit => <{ unit }>
  -- 불리언
  | .tru => <{ true }>
  | .fls => <{ false }>
  | .ite t₁ t₂ t₃ =>
      <{ if [x := s] t₁ then [x := s] t₂ else [x := s] t₃ }>

  -- `products` 연습문제를 풀 때 다음 경우들을 완성하세요
  | .pair t₁ t₂ =>
      sorry
  | .fst t =>
      sorry
  | .snd t =>
      sorry
```

#details(summary: [표기법 구현])[
```lean
open Lean PrettyPrinter in
@[app_unexpander subst]
def unexpandSubst : Unexpander := StlcCommon.Delab.unexpandSubst
```
]
],
  // 축약
  "value": [
```lean
inductive Tm.IsValue : Tm → Prop where
  | abs (x : String) (τ₂ : Ty) (t₁ : Tm) :
      IsValue <{λ x : τ₂ . t₁}>
  | tru :
      IsValue <{true}>
  | fls :
      IsValue <{false}>
  | unit :
      IsValue <{unit}>

-- `products` 연습문제를 풀 때 규칙을 더 채워 넣으세요
--  여기를 채우세요

-- Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로 Rocq의
-- `Hint Constructors`는 그대로 옮기지 않습니다. 다만 이 장에서는 레이블 속성
-- `StlcSubEval`을 이용해 어느 정도 대체합니다.
attribute [StlcSubEval] Tm.IsValue.abs Tm.IsValue.tru Tm.IsValue.fls
    Tm.IsValue.unit
```

```lean
section
set_option hygiene false in
local notation:40 t:41 " ⟶ " t':41 => Step t t'

inductive Step : Tm → Tm → Prop where
  -- 순수 STLC
  | appAbs (x : String) (τ₂ : Ty) (t₁ v₂ : Tm) :
      v₂.IsValue →
       <{(λ x : τ₂ . t₁) v₂}> ⟶ <{ [x := v₂] t₁ }>
  | app₁ (t₁ t₁' t₂ : Tm) :
      t₁ ⟶ t₁' →
      <{t₁ t₂}> ⟶ <{t₁' t₂}>
  | app₂ (v₁ t₂ t₂' : Tm) :
      v₁.IsValue →
      t₂ ⟶ t₂' →
      <{v₁ t₂}> ⟶ <{v₁ t₂'}>
  -- 불리언
  | ifStep (t₁ t₁' t₂ t₃ : Tm) (h : t₁ ⟶ t₁') :
      <{ if t₁ then t₂ else t₃ }> ⟶ <{ if t₁' then t₂ else t₃ }>
  | ifTrue (t₂ t₃ : Tm) :
      <{ if true then t₂ else t₃ }> ⟶ t₂
  | ifFalse (t₂ t₃ : Tm) :
      <{ if false then t₂ else t₃ }> ⟶ t₃

  -- 나중에 `products` 연습문제를 풀 때 규칙을 더 채워 넣으세요
  --  여기를 채우세요
end

scoped notation:40 t:41 " ⟶ " t':41 => Step t t'
scoped notation:40 t:41 " ⟶* " t':41 => Multi Step t t'

-- 쌍에 대한 생성자를 이 목록에 꼭 추가하세요
attribute [StlcSubEval] Step.appAbs Step.app₁ Step.app₂
    Step.ifStep Step.ifTrue Step.ifFalse
--  여기를 채우세요
```
],
  // 서브타이핑
  "subtype": ```lean
section
set_option hygiene false in
local notation:40 τ:41 " <: " τ':41 => Subtype τ τ'

inductive Subtype : Ty → Ty → Prop where
  | refl {τ : Ty} :
      τ <: τ
  | trans {σ υ τ: Ty}
      (h₁ : σ <: υ)
      (h₂ : υ <: τ) :
      σ <: τ
  | top {σ : Ty} :
      σ <: <{ ⊤ }>
  | arrow { σ₁ σ₂ τ₁ τ₂ : Ty}
      (h₁ : τ₁ <: σ₁)
      (h₂ : σ₂ <: τ₂) :
      <{ σ₁ → σ₂ }> <: <{ τ₁ → τ₂ }>

-- `products` 연습문제를 풀 때 규칙을 더 채워 넣으세요
--  여기를 채우세요
end

scoped notation:40 τ:41 " <: " τ':41 => Subtype τ τ'

attribute [StlcSubTyping] Subtype.refl Subtype.trans Subtype.top
    Subtype.arrow
--  여기를 채우세요
```,
  "subtyping_example_0": [
```lean
namespace Examples

example : <{ C → Bool }> <: <{ C → ⊤ }> := by
  solve_by_elim using StlcSubTyping
```

`Subtype` 규칙들은 "구문 지향적(syntax directed)"이지 않기 때문에(예를 들어 `⊤ <: ⊤` 꼴의 목표가 주어지면 `top` 규칙, `refl` 규칙, `trans` 규칙 중 어느 것이든 적용할 수 있습니다), 여기서는 `apply_rules` 대신 `solve_by_elim`을 써야 한다는 점에 유의하세요.

#exercise(stars: 2, name: "subtyping_judgements", optional: true)[
이 연습문제는 언어에 곱 타입을 추가하는 일(연습문제 `products` 참고)을 적어도 파일의 이 지점까지 끝낸 뒤로 미뤄 두세요.

#link(<plf-MoreStlc>)[MoreStlc] 장의 선택 사항 절 "레코드 인코딩하기"에서 레코드를 쌍으로 인코딩하는 방법을 설명했던 것을 떠올려 봅시다. 이 인코딩을 써서 다음 레코드 타입을 나타내는 쌍 타입을 정의하세요.

#display(```
Person := { name : String }
Student := { name : String ; gpa : Float }
Employee := { name : String ; ssn : Integer }
```)

```lean
def person : Ty := sorry
def student : Ty := sorry
def employee : Ty := sorry
```

이제 서브타입 관계의 정의를 써서 다음을 증명하세요.

```lean
example : student <: person := by
  sorry

example : employee <: person := by
  sorry
```
]
],
  "subtyping_example_1": [
#exercise(stars: 1, name: "subtyping_example_1", optional: true)[
```lean
example : <{ ⊤ → student }> <:  <{ (C → C) → person }> := by
  sorry
```
]

#exercise(stars: 1, name: "subtyping_example_2", optional: true)[
```lean
example : <{ ⊤ → person }> <: <{ person → ⊤ }> := by
  sorry
```
]

```lean
end Examples
```
],
  // 타이핑
  "context": [
```lean
abbrev Context := PartialMap String Ty
```

```lean
inductive HasType : Context → Tm → Ty → Prop where
  -- 순수 STLC
  | var (Γ : Context) (x : String) (τ₁ : Ty) (h : Γ[x] = some τ₁) :
      <{ Γ ⊢ ~(Tm.var x) ⦂ τ₁ }>
  | abs (Γ : Context) (x : String) (τ₁ τ₂ : Ty) (t₁ : Tm)
      (h : <{ x ↦ τ₂ ; Γ ⊢ t₁ ⦂ τ₁ }>) :
      <{ Γ ⊢ λ x : τ₂ . t₁ ⦂ τ₂ → τ₁ }>
  | app (Γ : Context) (τ₁ τ₂ : Ty) (t₁ t₂ : Tm)
      (h₁ : <{ Γ ⊢ t₁ ⦂ τ₂ → τ₁ }>) (h₂ : <{ Γ ⊢ t₂ ⦂ τ₂ }>) :
      <{ Γ ⊢ t₁ t₂ ⦂ τ₁ }>
  -- 불리언
  | tru (Γ : Context) :
      <{ Γ ⊢ true ⦂ Bool }>
  | fls (Γ : Context) :
      <{ Γ ⊢ false ⦂ Bool }>
  | ite (Γ : Context) (t₁ t₂ t₃ : Tm) (τ : Ty)
      (h₁ : <{ Γ ⊢ t₁ ⦂ Bool }>) (h₂ : <{ Γ ⊢ t₂ ⦂ τ }>)
      (h₃ : <{ Γ ⊢ t₃ ⦂ τ }>) :
      <{ Γ ⊢ if t₁ then t₂ else t₃ ⦂ τ }>
  -- 유닛
  | unit (Γ : Context) :
      <{ Γ ⊢ unit ⦂ Unit }>
  -- 포섭
  | sub (Γ : Context) (t₁ : Tm) (τ₁ τ₂ : Ty)
      (ht : <{ Γ ⊢ t₁ ⦂ τ₁ }>)
      (hs : τ₁ <: τ₂) :
      <{ Γ ⊢ t₁ ⦂ τ₂ }>

  -- 나중에 `products` 연습문제를 풀 때 규칙을 더 채워 넣으세요
  --  여기를 채우세요

-- 여러분이 추가한 생성자를 여기에 꼭 넣으세요
attribute [StlcSubTyping] HasType.var HasType.abs HasType.app
    HasType.ite HasType.tru HasType.fls HasType.unit
--  여기를 채우세요
```

#details(summary: [표기법 구현])[
```lean
open Lean PrettyPrinter in
@[app_unexpander HasType]
def HasType.unexpand : Unexpander := StlcCommon.Delab.unexpandHasType
```
]

`StlcSubTyping`이 붙은 생성자 목록에서 `HasType.sub`는 일부러 뺐습니다. 위의 `Subtype` 규칙들과 마찬가지로 `HasType.sub`도 구문 지향적이지 않습니다. 항 `t₁`의 모양과 상관없이 적용되고, 중간 타입 `τ₁`을 지어내도록 요구하기 때문입니다. 그래서 이 규칙을 목록에 넣으면 `apply_rules`의 탐색이 끝없이 맴돌게 됩니다. `apply_rules using StlcSubTyping`은 서브타이핑 규칙을 쓰지 않고 유도를 탐색하므로, 유도에서 이 규칙을 쓰고 싶다면 직접 적용해야 합니다.

```lean
namespace Examples
```
],
  "타이핑 1": [
#exercise(stars: 1, name: "typing_example_0", optional: true)[
#display(```
∅ ⊢ ((λZ:A. Z), (λZ:B. Z)) ⦂ (A→A × B→B)
```)
]

#exercise(stars: 2, name: "typing_example_1", optional: true)[
#display(```
∅ ⊢ (λX:(⊤ × B→B). snd X) ((λZ:A. Z), (λZ:B. Z)) ⦂ B→B
```)
]

#exercise(stars: 2, name: "typing_example_2", optional: true)[
#display(```
∅ ⊢ (λZ:(C→C)→(⊤ × B→B). snd (Z (λX:C. X))) (λZ:C→C. ((λZ:A. Z), (λZ:B. Z))) ⦂ B→B
```)
]

```lean
end Examples
```
],
  // 성질
  "성질 1": [
이 시스템에 대해 확인하고 싶은 근본적인 성질은 늘 그렇듯 진행과 보존입니다. 하지만 그 증명은 조금 더 복잡해집니다.
],
  // 서브타이핑에 대한 역전 보조정리
  "sub_inversion_Bool": [
이것들을 _역전 보조정리(inversion lemma)_라고 합니다. 증명에서 `inversion` 택틱과 비슷한 역할을 하기 때문입니다. 어떤 서브타이핑 진술 `σ <: τ`의 유도가 존재한다는 가설과 `σ`나 `τ`(또는 둘 다)의 모양에 대한 제약이 주어지면, 각 역전 보조정리는 이 유도가 어떤 모양이어야 하는지 추론하여 `σ`와 `τ`의 모양, 그리고 그 부분들 사이에 서브타입 관계가 존재하는지에 대해 더 많은 것을 알려 줍니다.

#exercise(stars: 2, name: "sub_inversion_bool", optional: true)[
```lean
theorem sub_inversion_bool (τ : Ty)
    (h : τ <: <{ Bool }>) : τ = Ty.bool := by
  sorry
```
]

#exercise(stars: 3, name: "sub_inversion_arrow")[
```lean
theorem sub_inversion_arrow {σ τ₁ τ₂ : Ty} (h : σ <: <{ τ₁ → τ₂ }>) :
    ∃ σ₁ σ₂, σ = <{ σ₁ → σ₂ }> ∧ τ₁ <: σ₁ ∧ σ₂ <: τ₂ := by
  sorry
```
]
],
  "sub_inversion_Unit": [
#exercise(stars: 2, name: "sub_inversion_unit", optional: true)[
```lean
theorem sub_inversion_unit {τ : Ty}
    (h : τ <: <{ Unit }>) : τ = Ty.unit := by
  sorry
```
]

#exercise(stars: 2, name: "sub_inversion_base", optional: true)[
```lean
theorem sub_inversion_base {τ : Ty} {s : String}
    (h : τ <: Ty.base s) : τ = Ty.base s := by
  sorry
```
]

#exercise(stars: 2, name: "sub_inversion_top", optional: true)[
```lean
theorem sub_inversion_top {τ : Ty}
    (h : Ty.top <: τ) : τ = Ty.top := by
  sorry
```
]

`products` 연습문제를 풀 때, 곱에 대한 역전 보조정리를 여기에 추가하세요.

```lean
--  여기를 채우세요
```
],
  // 정준형
  "정준형 1": [
진행 정리, 즉 타입이 올바르면서 값이 아닌 항은 언제나 한 단계 진행할 수 있다는 정리의 증명은 크게 바꿀 필요가 없습니다. 작은 부분 하나만 다듬으면 됩니다. 문제의 항이 적용 `t₁ t₂`이고 `t₁`과 `t₂`가 모두 값인 경우를 따질 때, `abs` 축약 규칙을 적용하려면 `t₁`이 람다 추상화의 _꼴_이라는 것을 알아야 합니다. 보통의 STLC에서는 이것이 자명합니다. `t₁`이 함수 타입 `τ₁₁→τ₁₂`를 가진다는 것을 알고 있고, 값에 함수 타입을 부여하는 데 쓸 수 있는 규칙은 `abs` 규칙 하나뿐이며, 이 규칙의 결론 모양 때문에 `t₁`은 추상화일 수밖에 없습니다.

서브타이핑이 있는 STLC에서는 이 추론이 그대로 통하지 않습니다. 값이 함수 타입을 가진다는 것을 보이는 데 쓸 수 있는 규칙이 하나 더 있기 때문입니다. 바로 포섭입니다. 다행히 이 가능성 때문에 크게 달라지는 것은 없습니다. `Γ ⊢ t₁ ⦂ τ₁₁→τ₁₂`를 보이는 데 마지막으로 쓰인 규칙이 포섭이라면, 주어가 똑같이 `t₁`인 어떤 _하위_ 유도가 있으므로, 결국 `abs`를 쓰는 지점에 다다를 때까지 귀납법으로 추론해 내려가면 됩니다.
],
  "canonical_forms_of_arrow_types": [
#exercise(stars: 3, name: "canonical_forms_of_arrow_types", optional: true)[
```lean
theorem canonical_forms_of_arrow_types {Γ : Context} {t : Tm}
    {τ₁ τ₂ : Ty} (ht : <{ Γ ⊢ t ⦂ τ₁ → τ₂ }>) (hv : t.IsValue) :
    ∃ x σ₁ t₂, t = <{λ x : σ₁ . t₂}> := by
  sorry
```
]
],
  "canonical_forms_of_Bool": [
```lean
theorem canonical_forms_of_bool {Γ : Context} {t : Tm}
    (ht : <{ Γ ⊢ t ⦂ Bool }>) (hv : t.IsValue) :
    t = <{ true }> ∨ t = <{ false }> := by

  generalize heq : Ty.bool = τ at ht
  induction ht with (subst_vars; first | trivial | try lia)
  | sub Γ t₁ τ₁ τ₂ ht hs ih =>
    apply sub_inversion_bool at hs; subst_vars
    apply ih hv
    rfl
```

`products` 연습문제를 풀 때, 곱에 대한 정준형 보조정리를 여기에 추가하세요.

```lean
--  여기를 채우세요
```
],
  // 진행
  "진행 1": [
이제 진행 정리의 증명은 순수 STLC에서와 똑같은 방식으로 이루어집니다. 다만 몇 군데에서 정준형 보조정리를 사용합니다\...

_정리_ (진행): 임의의 항 `t`와 타입 `τ`에 대해 `∅ ⊢ t ⦂ τ`이면, `t`는 값이거나 어떤 항 `t'`에 대해 `t ⟶ t'`입니다.
],
  "progress": ```lean
theorem progress (t : Tm) (τ : Ty) (h : <{ ∅ ⊢ t ⦂ τ }>) :
    t.IsValue ∨ ∃ t', t ⟶ t' := by
  generalize heq : (∅ : Context) = Γ at h
  induction h with (subst_vars; first
    | contradiction
    -- `t`가 명백히 값인 경우를 처리합니다
    | try (left; constructor; done)
  )
  | app Γ τ₁ τ₂ t₁ t₂ h₁ h₂ ih₁ ih₂ =>
      right; cases ih₁ (by rfl) with
      -- t₁이 값인 경우
      | inl ht₁ =>
        cases ih₂ (by rfl) with
        -- t₂가 값인 경우
        | inl ht₂ =>
          apply canonical_forms_of_arrow_types at h₁
          let ⟨x, σ, v, hv⟩ := h₁ ht₁
          exists <{ [x := t₂] v }>; simp [hv]
          apply_rules using StlcSubEval
        -- t₂가 값이 아닌 경우
        | inr ht₂ =>
          obtain ⟨t₂', ht₂⟩ := ht₂
          exists <{t₁ t₂'}>; apply_rules using StlcSubEval
      -- t₁이 값이 아닌 경우
      | inr ht₁ =>
        obtain ⟨t₁', ht₁⟩ := ht₁
        exists <{t₁' t₂}>; apply_rules using StlcSubEval
  | ite Γ t₁ t₂ t₃ τ h₁ h₂ h₃ ih₁ ih₂ ih₃ =>
    right; cases ih₁ (by rfl) with
    -- t₁이 값인 경우
    | inl ht₁ =>
      apply canonical_forms_of_bool at h₁
      obtain h₁ | h₁ := h₁ ht₁ <;> subst_vars
      · exists t₂; apply_rules using StlcSubEval
      · exists t₃; apply_rules using StlcSubEval
    -- t₁이 값이 아닌 경우
    | inr ht₁ =>
      obtain ⟨t₁', ht₁⟩ := ht₁
      exists <{if t₁' then t₂ else t₃}>; apply_rules using StlcSubEval
  | sub Γ t₁ τ₁ τ₂ ht hs ih => apply ih; rfl
-- 곱에 대한 경우는 나중에 여기에 채우세요
--  여기를 채우세요
```,
  // 타이핑에 대한 역전 보조정리
  "타이핑에 대한 역전 보조정리 1": none,
  "타이핑에 대한 역전 보조정리 2": [
- 유도의 마지막 단계에서 `abs`를 썼다면, `τ = σ₁ → τ₁₂`이고 `x ↦ σ₁; Γ ⊢ t₂ ⦂ τ₁₂`인 타입 `τ₁₂`가 있습니다. `σ₂`로 `τ₁₂`를 고르면 필요한 것을 얻습니다. `σ₁ → τ₁₂ <: σ₁ → τ₁₂`는 `rfl`로부터 나오기 때문입니다.
],
  "typing_inversion_abs": [
```lean
theorem typing_inversion_abs {Γ : Context} {x : String} {σ₁ : Ty}
  {t₂ : Tm} {τ : Ty}
  (h : <{ Γ ⊢ λ x : σ₁ . t₂ ⦂ τ }>) :
    ∃ σ₂, <{ σ₁ → σ₂ }> <: τ ∧ <{ x ↦ σ₁ ; Γ ⊢ t₂ ⦂ σ₂ }> := by

  generalize heq : <{ λ x : σ₁ . t₂ }> = t at h
  induction h with (subst_vars; try contradiction)
  | abs Γ x τ₁ τ₂ t₁ h i =>
      inversion heq; exists τ₁; solve_by_elim using StlcSubTyping
  | sub Γ t₁ τ₁ τ₂ ht hs ih =>
      obtain ⟨σ₂, hs', ht'⟩ := ih (by rfl)
      exists σ₂; solve_by_elim using StlcSubTyping
```

#exercise(stars: 3, name: "typing_inversion_var", optional: true)[
```lean
theorem typing_inversion_var {Γ : Context} {x : String} {τ : Ty}
  (h : <{ Γ ⊢ ~(.var x) ⦂ τ }>) :
  ∃ σ, Γ[x] = some σ ∧ σ <: τ := by

  sorry
```
]

#exercise(stars: 3, name: "typing_inversion_app", optional: true)[
```lean
theorem typing_inversion_app {Γ : Context} {t₁ t₂ : Tm} {τ₂ : Ty}
  (h : <{ Γ ⊢ t₁ t₂ ⦂ τ₂ }>) :
  ∃ τ₁, <{ Γ ⊢ t₁ ⦂ τ₁ → τ₂ }> ∧ <{ Γ ⊢ t₂ ⦂ τ₁ }> := by
  sorry
```
]

```lean
theorem typing_inversion_unit (Γ : Context) (τ : Ty)
  (h : <{ Γ ⊢ unit ⦂ τ }>) :
  <{ Unit }> <: τ := by

  generalize heq : Tm.unit = t at h
  induction h with (subst_vars; try contradiction)
  | unit => inversion heq; solve_by_elim using StlcSubTyping
  | sub Γ t₁ τ₁ τ₂ ht hs ih =>
      specialize ih (by rfl)
      solve_by_elim using StlcSubTyping
```

\-- 곱 연습문제에 이르면 곱에 대한 보조정리를 여기에 추가하세요

```lean
--  여기를 채우세요
```
],
  "abs_arrow": ```lean
theorem abs_arrow {x : String} {t₂ : Tm} {σ₁ τ₁ τ₂ : Ty}
  (h : <{ ∅ ⊢ λ x : σ₁ . t₂ ⦂ τ₁ → τ₂ }> ) :
  τ₁ <: σ₁ ∧ <{ x ↦ σ₁ ; ∅ ⊢ t₂ ⦂ τ₂ }> := by
    obtain ⟨σ₂, hs, ht⟩ := typing_inversion_abs h; clear h
    obtain ⟨_, _, heq, hs₁, hs₂⟩ := sub_inversion_arrow hs; clear hs
    inversion heq; constructor
    · solve_by_elim using StlcSubTyping
    · apply HasType.sub <;> solve_by_elim using StlcSubTyping
```,
  // 약화
  "weakening": [
약화 보조정리는 순수 STLC에서와 같은 방식으로 증명합니다. 다만 `sub` 경우는 예외로, `sub` 규칙을 직접 써 주어야 합니다.

```lean
theorem weakening {Γ Γ' : Context} {t : Tm} {τ: Ty}
    (hi : Γ ⊆ Γ')
    (ht : <{ Γ ⊢ t ⦂ τ }>) :
     <{ Γ' ⊢ t ⦂ τ }> := by
  induction ht generalizing Γ' with
    (try apply_rules [PartialMap.update_subset] using StlcSubTyping)
  | sub Γ t₁ τ₁ τ₂ ht hs ih =>
    apply HasType.sub <;> solve_by_elim using StlcSubTyping

theorem weakening_empty {Γ : Context} {t : Tm} {τ: Ty}
    (ht :<{ ∅ ⊢ t ⦂ τ }>) :
    <{ Γ ⊢ t ⦂ τ }> := by
  apply weakening (Γ := ∅)
  · intros x b contra
    contradiction
  · assumption
```
],
  // 치환 2
  "substitution_preserves_typing": [
서브타이핑이 관련되어 있으면 대체로 항이 아니라 타이핑 유도에 대한 귀납법으로 증명하는 편이 더 쉽습니다. _치환 보조정리_는 순수 STLC에서처럼 증명하되, 이번에는 타이핑 유도에 대한 귀납법을 씁니다(#link(<plf-StlcProp>)[StlcProp] 장의 연습문제 `substitution_preserves_typing_from_typing_ind`를 참고하세요).

```lean
theorem substitution_preserves_typing {Γ : Context} {x : String}
    {τ₁ : Ty} {t v : Tm} {τ : Ty}
    (ht : <{ x ↦ τ₁ ; Γ ⊢ t ⦂ τ }>)
    (hv : <{ ∅ ⊢ v ⦂ τ₁ }>) :
    <{ Γ ⊢ [x := v] t ⦂ τ }> := by

  generalize heq : x →ₚ τ₁ ; Γ = Γ' at ht
  induction ht generalizing x Γ with (
    subst_vars; try rw [subst];
    try (apply_rules using StlcSubTyping; done))
  | var Γ y σ h =>
      by_cases h₁ : x = y
      · subst h₁; simp at h; subst h;
        apply weakening_empty at hv
        simp; assumption
      · rw [PartialMap.update_neq] at h <;> simp_all
        apply_rules using StlcSubTyping
  | abs _ y _ _ _ h ih =>
      by_cases h₁ : x = y
      · simp_all [PartialMap.update_shadow]
        apply_rules using StlcSubTyping
      · simp_all; apply HasType.abs; apply ih
        rw [PartialMap.update_permute]; lia
  | sub Γ t₁ τ₁ τ₂ ht hs ih =>
      apply HasType.sub <;> solve_by_elim using StlcSubTyping
```
],
  // 보존
  "보존 1": [
이제 보존 정리의 증명은 앞 장들에서와 거의 같은 방식으로 이루어집니다. 적절한 지점에서 치환 보조정리를 쓰고, 위의 역전 보조정리를 써서 타이핑 가정으로부터 구조적인 정보를 뽑아냅니다.
],
  "보존 2": [
- 유도의 마지막 단계가 `sub`에 의한 것이라면, `σ <: τ`이고 `∅ ⊢ t ⦂ σ`인 타입 `σ`가 있습니다. 결과는 타이핑 하위 유도에 대한 귀납 가설과 `sub`를 한 번 적용하면 바로 나옵니다.
],
  "preservation": [
∎

```lean
theorem preservation {t t' : Tm} {τ : Ty}
  (ht : <{ ∅ ⊢ t ⦂ τ }>)
  (hs : t ⟶ t') :
  <{ ∅ ⊢ t' ⦂ τ }> := by

  generalize heq : (∅ : Context) = Γ at ht
  induction ht generalizing t' with (subst_vars; first
    -- `t`가 한 단계 진행하지 않는 목표를 처리합니다
    | inversion hs <;> constructor <;> simp_all; done
    | try (inversion hs; apply_rules using StlcSubTyping; done))
  | app Γ τ₁' τ₂' t₁' t₂ h₁ h₂ ih₁ ih₂ =>
    inversion hs with (try (constructor! <;> apply_rules; done))
    | appAbs _ τ₂ t₁ h =>
        obtain ⟨h₁, h₂⟩ := abs_arrow h₁
        apply substitution_preserves_typing (τ₁:=τ₂)
        · assumption
        · apply HasType.sub <;> apply_rules using StlcSubTyping
  | ite Γ t₁ t₂ t₃ τ h₁ h₂ h₃ ih₁ ih₂ ih₃ =>
    inversion hs with
      (try (constructor! <;> solve_by_elim using StlcSubEval))
  | sub Γ t₁ τ₁ τ₂ ht hs ih =>
      apply HasType.sub <;> solve_by_elim using StlcSubTyping
--  여기를 채우세요
```
],
  // 곱과 Top을 통한 레코드
  "곱과 Top을 통한 레코드 1": [
첫째, 레코드를 핵심 언어의 일부로 다루면서 그에 맞는 구문과 타이핑 규칙, 서브타이핑 규칙을 제대로 적어 줄 수 있습니다.

반면 레코드를 파서에서 설탕을 걷어 내는 유도 형식으로 다룬다면 새 규칙은 필요 없을 것입니다. 곱 타입과 `Unit` 타입의 서브타이핑에 대한 기존 규칙이 이 인코딩을 통해 레코드 서브타이핑에 대한 합리적인 규칙을 만들어 내는지만 확인하면 됩니다. 이를 위해서는 앞서 설명한 인코딩을 조금만 바꾸면 됩니다. 튜플 인코딩의 기저 경우와 레코드 인코딩의 "상관없음" 자리표시자로 `Unit` 대신 `⊤`을 쓰는 것입니다. 그러면 다음과 같습니다.

#display(```
{a:Nat, b:Nat} --⟶ {Nat,Nat}       즉 (Nat,(Nat,⊤))
{c:Nat, a:Nat} --⟶ {Nat,⊤,Nat}   즉 (Nat,(⊤,(Nat,⊤)))
```)
],
  // 연습문제 13
  "연습문제 13 1": none,
  "연습문제 variations": body => exercise(stars: 2, name: "variations", manual: true, body),
  "연습문제 13 2": [
- 다음 타이핑 규칙을 추가한다고 해 봅시다.

#display(centered: true, ```
Γ ⊢ t ⦂ σ₁→σ₂
   σ₁ <: τ₁
   τ₁ <: σ₁
   σ₂ <: τ₂
-------------  (funny₁)
Γ ⊢ t ⦂ τ₁→τ₂
```)

- 다음 축약 규칙을 추가한다고 해 봅시다.

#display(centered: true, ```
----------------  (funny₂)
unit ⟶ (λX:⊤. X)
```)

- 다음 서브타이핑 규칙을 추가한다고 해 봅시다.

#display(centered: true, ```
-----------  (funny₃)
Unit <: ⊤→⊤
```)

- 다음 서브타이핑 규칙을 추가한다고 해 봅시다.

#display(centered: true, ```
-----------  (funny₄)
⊤→⊤ <: Unit
```)

- 다음 축약 규칙을 추가한다고 해 봅시다.

#display(centered: true, ```
-------------------  (funny₅)
(unit t) ⟶ (t unit)
```)

- 같은 축약 규칙과 _함께_ 새 타이핑 규칙을 추가한다고 해 봅시다.

#display(centered: true, ```
-------------------  (funny₅)
(unit t) ⟶ (t unit)

  --------------     (funny₆)
  ∅ ⊢ unit ⦂ ⊤→⊤
```)

- 화살표 서브타이핑 규칙을 다음과 같이 _바꾼다고_ 해 봅시다.

#display(centered: true, ```
   σ₁ <: τ₁
   σ₂ <: τ₂
--------------  (arrow')
σ₁→σ₂ <: τ₁→τ₂
```)
],
  "manual_grade_for_variations": [
==== 연습문제: 곱 추가하기 <plf-Sub--3-9-1>
],
  "연습문제 products": body => exercise(stars: 5, name: "products", manual: true, body),
  "연습문제 13 3": [
- 쌍, 첫 번째 사영과 두 번째 사영, 곱 타입에 대한 생성자는 이미 `Ty`와 `Tm`의 정의에 추가되어 있습니다. 치환의 정의도 이미 확장되어 있습니다.
- 주변 정의들도 그에 맞게 확장하세요(#link(<plf-MoreStlc>)[MoreStlc] 장을 참고하세요).
- 값 관계
- 연산 의미론
- 타이핑 관계
- 서브타이핑 관계를 다음 규칙으로 확장하세요.

#display(centered: true, ```
     σ₁ <: τ₁
     σ₂ <: τ₂
------------------  (prod)
σ₁ × σ₂ <: τ₁ × τ₂
```)

- 새 구문 요소들을 다룰 수 있도록 진행, 보존, 그리고 이를 뒷받침하는 모든 보조정리의 증명을 확장하세요. (완전히 새로운 보조정리도 몇 개 추가해야 할 것입니다.)
],
  "manual_grade_for_products_value_step": none,
  // 형식화된 "사고 연습문제"
  "TF": [
```lean
namespace FormalThoughtExercises
open Examples

abbrev tf p := p ∨ ¬p
```

#exercise(stars: 1, name: "formal_subtype_instances_tf_1a", optional: true)[
```lean
theorem formal_subtype_instances_tf_1a:
  tf (∀ σ τ υ δ, σ <: τ → υ <: δ → <{ τ → σ }> <: <{ τ → σ }>) := by
  sorry
```
]

#exercise(stars: 1, name: "formal_subtype_instances_tf_1b", optional: true)[
```lean
theorem formal_subtype_instances_tf_1b:
  tf (∀ σ τ υ δ, σ <: τ → υ <: δ → <{ ⊤ → υ }> <: <{ σ → ⊤ }>) := by
  sorry
```
]

#exercise(stars: 1, name: "formal_subtype_instances_tf_1c", optional: true)[
```lean
theorem formal_subtype_instances_tf_1c:
  tf (∀ σ τ υ δ, σ <: τ → υ <: δ →
         <{ (C → C)→(A × B) }> <: <{ (C → C)→(⊤ × B) }>) := by
  sorry
```
]

#exercise(stars: 1, name: "formal_subtype_instances_tf_1d", optional: true)[
```lean
theorem formal_subtype_instances_tf_1d:
  tf (∀ σ τ υ δ, σ <: τ → υ <: δ →
    <{ τ → (τ → υ) }> <: <{ σ → (σ → δ) }>) := by
  sorry
```
]

#exercise(stars: 1, name: "formal_subtype_instances_tf_1e", optional: true)[
```lean
theorem formal_subtype_instances_tf_1e:
  tf (∀ σ τ υ δ, σ <: τ → υ <: δ →
    <{ (τ → τ) → υ }> <: <{ (σ → σ)→ δ }>) := by
  sorry
```
]

#exercise(stars: 1, name: "formal_subtype_instances_tf_1f", optional: true)[
```lean
theorem formal_subtype_instances_tf_1f:
  tf (∀ σ τ υ δ, σ <: τ → υ <: δ →
    <{ ((τ → σ) → τ)→ υ }> <: <{ ((σ → τ)→ σ) → δ }>) := by
  sorry
```
]

#exercise(stars: 1, name: "formal_subtype_instances_tf_1g", optional: true)[
```lean
theorem formal_subtype_instances_tf_1g:
  tf (∀ σ τ υ δ, σ <: τ → υ <: δ → <{ σ × δ }> <: <{ τ × υ }>) := by

  sorry
```
]

#exercise(stars: 2, name: "formal_subtype_instances_tf_2a", optional: true)[
```lean
theorem formal_subtype_instances_tf_2a:
  tf (∀ σ τ, σ <: τ →  <{ σ → σ }> <: <{ τ → τ }>) := by

  sorry
```
]

#exercise(stars: 2, name: "formal_subtype_instances_tf_2b", optional: true)[
```lean
theorem formal_subtype_instances_tf_2b {A : Ty}:
  tf (∀ σ, σ <: <{ A → A }> → ∃ τ, σ = <{ τ → τ }> ∧ τ <: A) := by

  sorry
```
]

#exercise(stars: 2, name: "formal_subtype_instances_tf_2d", optional: true)[
힌트: 증명할 진술을 일반화한 명제를 먼저 세워 두고, (서브타이핑 유도가 아니라) 타입에 대한 귀납법을 쓰세요.

```lean
theorem formal_subtype_instances_tf_2d:
  tf (∃ σ, σ <: <{ σ → σ }>) := by

  sorry
```
]

#exercise(stars: 2, name: "formal_subtype_instances_tf_2e", optional: true)[
```lean
theorem formal_subtype_instances_tf_2e:
  tf (∃ σ, <{ σ → σ }> <: σ) := by
  sorry
```
]

#exercise(stars: 2, name: "formal_subtype_concepts_tfa", optional: true)[
```lean
theorem formal_subtype_concepts_tfa: tf (∃ τ, ∀ σ, σ <: τ) := by
  sorry
```
]

#exercise(stars: 2, name: "formal_subtype_concepts_tfb", optional: true)[
```lean
theorem formal_subtype_concepts_tfb: tf (∃ τ, ∀ σ, τ <: σ) := by
  sorry
```
]

#exercise(stars: 2, name: "formal_subtype_concepts_tfc", optional: true)[
```lean
theorem formal_subtype_concepts_tfc:
  tf (∃ τ₁ τ₂, ∀ σ₁ σ₂, <{ σ₁ ×  σ₂ }> <: <{ τ₁ × τ₂ }>) := by
  sorry
```
]

#exercise(stars: 2, name: "formal_subtype_concepts_tfd", optional: true)[
```lean
theorem formal_subtype_concepts_tfd:
  tf (∃ τ₁ τ₂, ∀ σ₁ σ₂, <{ τ₁ × τ₂ }> <: <{ σ₁ × σ₂ }>) := by
  sorry
```
]

#exercise(stars: 2, name: "formal_subtype_concepts_tfe", optional: true)[
```lean
theorem formal_subtype_concepts_tfe:
  tf (∃ τ₁ τ₂, ∀ σ₁ σ₂, <{ σ₁ → σ₂ }> <: <{ τ₁→ τ₂ }>) := by

  sorry
```
]

#exercise(stars: 2, name: "formal_subtype_concepts_tff", optional: true)[
```lean
theorem formal_subtype_concepts_tff :
  tf (∃ τ₁ τ₂, ∀ σ₁ σ₂, <{ τ₁ → τ₂ }> <: <{ σ₁ → σ₂ }>) := by

  sorry
```
]

#exercise(stars: 2, name: "formal_subtype_concepts_tfg", optional: true)[
```lean
theorem formal_subtype_concepts_tfg:
  tf (∃ f : Nat → Ty,
         (∀ i j, i ≠ j → f i ≠ f j) ∧
         (∀ i, f (i + 1) <: f i)) := by
  sorry
```
]

#exercise(stars: 2, name: "formal_subtype_concepts_tfh", optional: true)[
```lean
theorem formal_subtype_concepts_tfh:
  tf (∃ f : Nat → Ty, (∀ i j, i ≠ j → f i ≠ f j) ∧
    (∀ i, f i <: f (i + 1))) := by
  sorry
```
]

#exercise(stars: 3, name: "formal_proper_subtypes", optional: true)[
```lean
theorem formal_proper_subtypes:
  tf (∀ τ,
         ¬(τ = Ty.bool ∨ (∃ n, τ = Ty.base n) ∨ τ = Ty.unit) →
         ∃ σ, σ <: τ ∧ σ ≠ τ) := by
  sorry
```
]

```lean
end FormalThoughtExercises
```

```lean
end StlcSub
```
],
)

#sub(..side(ids, parts, tokens: tokens))

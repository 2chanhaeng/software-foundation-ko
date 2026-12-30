// MoreStlc: 단순 타입 람다 계산법 더 알아보기: 이 판의 몫. 본문은 /common/plf/morestlc.typ에 있고, 이 파일은 이 판의 레이블(ids),
// 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다 (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/plf/morestlc.typ": morestlc
#show: chapter

#let ids = (
  "MoreStlc": <plf-MoreStlc>,
  "STLC의 간단한 확장": <plf-MoreStlc--1>,
  "수": <plf-MoreStlc--1-1>,
  "쌍": <plf-MoreStlc--1-2>,
  "유닛": <plf-MoreStlc--1-3>,
  "합": <plf-MoreStlc--1-4>,
  "리스트": <plf-MoreStlc--1-5>,
  "일반 재귀": <plf-MoreStlc--1-6>,
  "Stlc": <plf-Stlc>,
)

#let tokens = (
  "T_Let": [`let`],
  "T_Pair": (body: [`pair`], batchim: false),
  "T₁": (body: [`τ₁`], batchim: true),
  "T₂": (body: [`τ₂`], batchim: false),
  "(t₁,t₂)": (body: [`(t₁, t₂)`], batchim: false),
  "T₁×T₂": (body: [`τ₁ × τ₂`], batchim: false),
  "T_Fst": (body: [`fst`], batchim: false),
  "T_Snd": (body: [`snd`], batchim: false),
  "t₀": (body: [`t`], batchim: false),
  "inl n": (body: [`inl n`], batchim: true),
  "Nat+Bool": (body: [`Nat + Bool`], batchim: true),
  "inr b": (body: [`inr b`], batchim: false),
  "inl t": (body: [`inl t`], batchim: false),
  "inr t": (body: [`inr t`], batchim: false),
  "T₁ + T₂": [`τ₁ + τ₂`],
  "Nat + Unit": (body: [`Nat + Unit`], batchim: true),
  "option nat": (body: [`Option Nat`], batchim: true),
  "T_Inl": (body: [`inl`], batchim: true),
  "inl t₁": (body: [`inl t₁`], batchim: true),
  "inl 5 : Nat + Nat": (body: [`inl 5 : Nat + Nat`], batchim: true),
  "inl 5 : Nat + Bool": (body: [`inl 5 : Nat + Bool`], batchim: true),
  "T": (body: [`τ`], batchim: false),
  "List T": (body: [`List τ`], batchim: false),
  "fact": (body: [`Fact`], batchim: false),
  "T_Var": [`var`],
  "f": (body: [`F`], batchim: false),
  "(Nat→Nat) → (Nat→Nat)": [`(Nat→Nat) → (Nat→Nat)`],
  "f(x) = x": (body: [`f(x) = x`], batchim: false),
  "(Nat→Nat)->(Nat→Nat)": [`(Nat→Nat)→(Nat→Nat)`],
  "F f": (body: [`F f`], batchim: false),
  "fact 3 = fix F 3": (body: [`Fact 3 = fix F 3`], batchim: true),
  "ST_FixAbs": (body: [`fixAbs`], batchim: false),
  "fact 1": (body: [`Fact 1`], batchim: true),
  "T→T": [`τ→τ`],
  "T_Fix": (body: [`fix`], batchim: false),
  "T_Abs": [`abs`],
  "if₀": [`if0`],
)

#let parts = (
  // MoreStlc
  "MoreStlc 1": none,
  // 수
  "수 1": [
#link(<plf-StlcProp>)[StlcProp] 장 끝의 `StlcExtended` 연습문제에서 보았듯이, 자연수를 위한 타입, 상수, 기본 연산을 추가하는 일은 쉽습니다. 기본적으로 #link(<plf-Types>)[Types] 장과 #link(<plf-Stlc>)[Stlc] 장을 합치기만 하면 됩니다. 기계 정수나 부동소수점 수처럼 더 현실적인 수 타입을 추가하는 것도 간단합니다. 물론 수에 대한 기본 연산의 명세는 더 까다로워지지만요.

복잡한 식을 작성할 때는 일부 부분식에 이름을 붙여 반복을 피하고 가독성을 높일 수 있으면 유용합니다. 대부분의 언어는 이를 위한 방법을 하나 이상 제공합니다. 예를 들어 OCaml과 Haskell에서는 `let x = t₁ in t₂`라고 써서 "식 `t₁`을 값으로 축약하고, `t₂`를 축약하는 동안 이름 `x`를 이 값에 바인딩하라"는 뜻을 나타낼 수 있습니다.
],
  "수 2": [
```bnf
t ::= "..."
    | "let" x "=" t "in" t ("let 바인딩") ;
```

축약:

#display(centered: true, ```
              t₁ ⟶ t₁'
------------------------------------  (let₁)
let x = t₁ in t₂ ⟶ let x = t₁' in t₂

           v₁.IsValue
-------------------------------       (letValue)
let x = v₁ in t₂ ⟶ [x := v₁] t₂
```)

타이핑:

#display(centered: true, ```
       Γ ⊢ t₁ ⦂ τ₁
  x ↦ τ₁ ; Γ ⊢ t₂ ⦂ τ₂
-------------------------  (let)
Γ ⊢ let x = t₁ in t₂ ⦂ τ₂
```)
],
  // 쌍
  "쌍 1": [
Lean에서 쌍의 성분을 꺼내는 방법은 _패턴 매칭_과 사영 연산자 `fst`, `snd` 두 가지입니다. 여기서는 뒤의 방식으로 쌍을 다루겠습니다. 예를 들어 수의 쌍을 받아 그 합과 차의 쌍을 반환하는 함수는 다음과 같이 작성합니다.

#display(centered: true, ```
λX : Nat × Nat.
   let Sum = fst X + snd X in
   let Diff = fst X - snd X in
   (Sum, Diff)
```)

따라서 단순 타입 람다 계산법에 쌍을 넣으려면 새로운 항 형태 두 가지를 추가해야 합니다. 하나는 `(t₁,t₂)`로 쓰는 쌍 만들기이고, 다른 하나는 사영으로, `t`의 첫째 사영은 `fst t`, 둘째 사영은 `snd t`로 씁니다. 여기에 더해 `τ₁`과 `τ₂`의 _곱_이라고 부르는 새로운 타입 생성자 `τ₁ × τ₂`도 하나 추가합니다.

아래에서는 항 `t`와 타입 `τ`에 생기는 이러한 변화를 문법으로 제시합니다. 이와 함께 _값_의 정의에 생기는 변화도 제시하는데, 이는 메타변수 `v`에 대한 문법으로 나타냅니다. 이것을 항 `t`와 별개인 진짜 구문 범주로 생각하지 말고, `IsValue`를 문법 형태로 나타낸 것으로 생각하세요. 이렇게 나타내면 규칙이 조금 더 직관적이 됩니다. 이에 대해서는 아래에서 더 이야기합니다.

구문:

```bnf
t ::= "..."
    | "(" t "," t ")" ("쌍")
    | "fst" t ("첫째 사영")
    | "snd" t ("둘째 사영") ;
v ::= "..."
    | "(" v "," v ")" ("쌍 값") ;
τ ::= "..."
    | τ "×" τ ("곱 타입") ;
```
],
  "쌍 2": [
#display(centered: true, ```
     t₁ ⟶ t₁'
------------------  (pair₁)
(t₁,t₂) ⟶ (t₁',t₂)

     v₁.IsValue
     t₂ ⟶ t₂'
------------------  (pair₂)
(v₁,t₂) ⟶ (v₁,t₂')

      t ⟶ t'
  --------------    (fst₁)
  fst t ⟶ fst t'

    v₁.IsValue
    v₂.IsValue
 ----------------   (fstPair)
 fst (v₁,v₂) ⟶ v₁

      t ⟶ t'
  --------------    (snd₁)
  snd t ⟶ snd t'

    v₁.IsValue
    v₂.IsValue
 ----------------   (sndPair)
 snd (v₁,v₂) ⟶ v₂
```)

규칙 `fstPair`와 `sndPair`는 완전히 축약된 쌍이 첫째 또는 둘째 사영을 만나면 그 결과가 해당 성분이 된다고 말합니다. 합동 규칙 `fst₁`과 `snd₁`은 사영 대상인 항이 아직 완전히 축약되지 않았을 때 사영 아래에서 축약이 진행될 수 있게 합니다. `pair₁`과 `pair₂`는 쌍의 각 부분을 축약합니다. 먼저 왼쪽 부분을 축약하고, 왼쪽에 값이 나타나면 그다음에 오른쪽 부분을 축약합니다. 이 규칙들에서 메타변수 `v`와 `t`를 쓰는 방식에서 생기는 순서 때문에 쌍은 왼쪽에서 오른쪽으로 평가하는 전략을 따르게 됩니다. 또한 위의 값 정의에 `(v₁,v₂)`가 값이라고 규정하는 절을 추가했습니다. 쌍 값의 성분 자체가 값이어야 한다는 사실 덕분에, 함수에 인자로 전달된 쌍은 함수 본문이 실행되기 전에 완전히 축약됩니다.

값 `v`에 관하여: 앞에서 말했듯이 `v`는 별도의 BNF 생성 규칙들로 적지만, 추론 규칙에 나오는 `v`는 모두 `t.IsValue`가 성립하는 항 `t`를 나타낸다는 것이 관례입니다. 다른 교재나 학술 논문을 비롯한 많은 서술은 이 관례에만 기대어 규칙에서 `v.IsValue` 전제를 아예 빼 버립니다. 우리는 명확성을 위해 그래도 이 전제를 넣습니다. 우리의 문법 관례를 잘못 이해한 독자는 (규칙 `sndPair`의 결론에 있는) `snd (v₁,v₂) ⟶ v₂` 같은 진술을 보고 혼란스러워할 것입니다. `⟶` 관계는 (구문적) 값 `v`가 아니라 항 `t`에 적용되기 때문입니다. 이 책의 독자는 의미론을 처음 배우고 있으므로, 이런 혼란을 피하기 위해 문법 `v`는 값이라는 느낌을 주는 용도로 쓰되, `v.IsValue`를 직접 명시해서 `v`가 엄연히 항이라는 점을 강조합니다. 이렇게 하면 비형식적 규칙이 아래에 나올 Lean 형식화와도 더 가깝게 대응합니다.

쌍과 사영의 타이핑 규칙은 간단합니다.

#display(centered: true, ```
     Γ ⊢ t₁ ⦂ τ₁
     Γ ⊢ t₂ ⦂ τ₂
----------------------  (pair)
Γ ⊢ (t₁, t₂) ⦂ τ₁ × τ₂

   Γ ⊢ t ⦂ τ₁ × τ₂
   ---------------      (fst)
   Γ ⊢ fst t ⦂ τ₁

   Γ ⊢ t ⦂ τ₁ × τ₂
   ---------------      (snd)
   Γ ⊢ snd t ⦂ τ₂
```)
],
  // 유닛
  "유닛 1": [
또 다른 편리한 기본 타입으로 원소가 하나뿐인 타입 `Unit`이 있습니다.

이 타입에는 원소가 하나, 즉 항 상수 `unit`(소문자 `u`)만 있고, `unit`을 `Unit`의 원소로 만드는 타이핑 규칙이 하나 있습니다. 또한 가능한 값의 집합에 `unit`을 추가합니다. 실제로 `unit`은 타입 `Unit`인 식을 축약했을 때 나올 수 있는 _유일한_ 결과입니다.

구문:

```bnf
t ::= "..."
    | "unit" ("unit") ;
v ::= "..."
    | "unit" ("유닛 값") ;
τ ::= "..."
    | "Unit" ("유닛 타입") ;
```

타이핑:

#display(centered: true, ```
---------------  (unit)
Γ ⊢ unit ⦂ Unit
```)
],
  "유닛 2": [
#quiz[
타입이 `Unit`인 항은 `unit` 하나뿐일까요?

(A) 예

(B) 아니요

#solution[
아닙니다! 예를 들어 `(λX:Unit. X) unit`도 타입이 `Unit`인 항입니다.
]
]
],
  // 합
  "합 1": [
많은 프로그램은 서로 다른 두 가지 형태를 띨 수 있는 값을 다뤄야 합니다. 예를 들어 대학 데이터베이스에서는 학생을 이름이나 학번 _둘 중 하나_로 식별할 수 있습니다. 검색 함수는 일치하는 값이나 오류 코드 _둘 중 하나_를 반환할 수 있습니다.
],
  "합 2": [
#display(centered: true, ```
Nat + Bool
```)
],
  "합 3": [
#display(centered: true, ```
inl ⦂ Nat  → Nat + Bool
inr ⦂ Bool → Nat + Bool
```)
],
  "합 4": [
#display(centered: true, ```
Div ⦂ Nat → Nat → (Nat + Unit)
Div =
  λX:Nat. λY:Nat.
    if iszero Y then
      inr unit
    else
      inl ...
```)
],
  "합 5": [
#display(centered: true, ```
GetNat ⦂ Nat + Bool → Nat
GetNat =
  λX:Nat + Bool.
    case X of
      inl N => N
    | inr B => if B then 1 else 0
```)
],
  "합 6": [
```bnf
t ::= "..."
    | "inl" τ t ("태그 붙이기(왼쪽)")
    | "inr" τ t ("태그 붙이기(오른쪽)")
    | "case" t "of" "inl" x "=>" t "|" "inr" x "=>" t ("경우 분석") ;
v ::= "..."
    | "inl" τ v ("태그 붙은 값(왼쪽)")
    | "inr" τ v ("태그 붙은 값(오른쪽)") ;
τ ::= "..."
    | τ "+" τ ("합 타입") ;
```

축약:

#display(centered: true, ```
                    t₁ ⟶ t₁'
             ----------------------                (inl)
             inl τ₂ t₁ ⟶ inl τ₂ t₁'

                    t₂ ⟶ t₂'
             ----------------------                (inr)
             inr τ₁ t₂ ⟶ inr τ₁ t₂'

                     t ⟶ t'
     ---------------------------------------       (case)
     case t of inl x₁ => t₁ | inr x₂ => t₂ ⟶
     case t' of inl x₁ => t₁ | inr x₂ => t₂

                 v₁.IsValue
-------------------------------------------------  (caseInl)
case (inl τ₂ v₁) of inl x₁ => t₁ | inr x₂ => t₂ ⟶
                  [x₁ := v₁]t₁

                 v₂.IsValue
-------------------------------------------------  (caseInr)
case (inr τ₁ v₂) of inl x₁ => t₁ | inr x₂ => t₂ ⟶
                  [x₂ := v₂]t₂
```)

타이핑:

#display(centered: true, ```
                 Γ ⊢ t₁ ⦂ τ₁
           -----------------------              (inl)
           Γ ⊢ inl τ₂ t₁ ⦂ τ₁ + τ₂

                 Γ ⊢ t₂ ⦂ τ₂
           -----------------------              (inr)
           Γ ⊢ inr τ₁ t₂ ⦂ τ₁ + τ₂

               Γ ⊢ t ⦂ τ₁ + τ₂
             x₁ ↦ τ₁; Γ ⊢ t₁ ⦂ τ₃
             x₂ ↦ τ₂; Γ ⊢ t₂ ⦂ τ₃
----------------------------------------------  (case)
Γ ⊢ case t of inl x₁ => t₁ | inr x₂ => t₂ ⦂ τ₃
```)
],
  "합 7": [
#quiz[
다음 항은 (한 단계 만에) 무엇으로 진행합니까?

#display(```
      let F = λX : Nat + Bool.
         case X of
           inl N => N + 3
         | inr B => 0 in
      F (inl Bool 4)
```)

#display(```
    (A)  (λX : Nat + Bool.
            case X of
              inl N => N + 3
            | inr B => 0
         ) (inl Bool 4)

    (B) 7

    (C)  case inl Bool 4 of
           inl N => N + 3
         | inr B => 0

    (D) F (inl Bool 4)
```)

#solution[
(A). `let`은 바인딩되는 식을 값이 될 때까지 축약한 다음, 그 값을 본문에 치환하는 방식으로 진행합니다. 여기서는 바인딩되는 식이 이미 값(람다)이므로 곧바로 치환합니다. 즉 `v`가 그 람다일 때 `let F = v in t ⟶ [F := v]t`입니다.
]
]

#quiz[
이 항은 어떨까요?

#display(```
  (λX : Nat + Bool.
     case X of
       inl N => N + 3
     | inr B => 0
  ) (inl Bool 4)
```)

#display(```
   (A)  7

   (B)  case inl Bool 4 of
          inl N => N + 3
        | inr B => 0

   (C)  4 + 3
```)

#solution[
(B). 함수 적용은 먼저 함수 부분을 값으로 평가하고, 그다음에 인자를 평가합니다. 둘 다 값이 되면 `(λX : τ. t) v ⟶ [X := v]t`처럼 치환이 일어납니다. 여기서는 함수와 인자(`inl Bool 4`)가 모두 이미 값이므로 바로 이 치환을 수행하고, 그 결과 (B)의 `case` 항이 나옵니다.
]
]

#quiz[
이 항은 어떨까요?

#display(```
       case inl Bool 4 of
           inl N => N + 3
         | inr B => 0

   (A)  4 + 3

   (B)  7

   (C)  0
```)

#solution[
(A). 경우 분석의 대상인 식이 `inl` 태그가 붙은 값이므로 `ST_CaseInl`이 적용되어, 왼쪽 분기의 `N`에 `4`를 치환하고 `4 + 3`이 됩니다.
]
]
],
  // 리스트
  "리스트 1": [
#display(centered: true, ```
λ X:List Nat.
case X of
  nil   => 0
  | A :: Xs' => case Xs' of
               nil    => A
               | B :: Xs'' => A + B
```)

구문:

```bnf
t ::= "..."
    | "nil" τ ("빈 리스트")
    | t "::" t ("cons")
    | "case" t "of" "nil" "=>" t "|" x "::" x "=>" t ("경우 분석") ;
v ::= "..."
    | "nil" τ ("nil 값")
    | v "::" v ("cons 값") ;
τ ::= "..."
    | "List" τ ("τ의 리스트") ;
```

축약:

#display(centered: true, ```
                    t₁ ⟶ t₁'
              --------------------                 (cons₁)
              t₁ :: t₂ ⟶ t₁' :: t₂

                    v₁.IsValue
                    t₂ ⟶ t₂'
              --------------------                 (cons₂)
              v₁ :: t₂ ⟶ v₁ :: t₂'

                    t₁ ⟶ t₁'
    -----------------------------------------      (listCase₁)
    (case t₁ of nil => t₂ | xh :: xt => t₃) ⟶
    (case t₁' of nil => t₂ | xh :: xt => t₃)

------------------------------------------------   (listCaseNil)
(case nil τ₁ of nil => t₂ | xh :: xt => t₃) ⟶ t₂

                  vh.IsValue
                  vt.IsValue
-------------------------------------------------  (listCaseCons)
(case (vh :: vt) of nil => t₂ | xh :: xt => t₃) ⟶
               [xh:=vh][xt:=vt] t₃
```)

타이핑:

#display(centered: true, ```
              --------------------                (nil)
              Γ ⊢ nil τ₁ ⦂ List τ₁

                  Γ ⊢ t₁ ⦂ τ₁
                Γ ⊢ t₂ ⦂ List τ₁
             ----------------------               (cons)
             Γ ⊢ t₁ :: t₂ ⦂ List τ₁

                Γ ⊢ t₁ ⦂ List τ₁
                  Γ ⊢ t₂ ⦂ τ₂
      (xh ↦ τ₁; xt ↦ List τ₁; Γ) ⊢ t₃ ⦂ τ₂
------------------------------------------------  (listCase)
Γ ⊢ (case t₁ of nil => t₂ | xh :: xt => t₃) ⦂ τ₂
```)
],
  // 일반 재귀
  "일반 재귀 1": [
#display(centered: true, ```
let Fact = λX:Nat.
             if X=0 then 1 else X * (Fact (pred X)) in
Fact 3
```)
],
  "일반 재귀 2": [
#display(centered: true, ```
Fact = λX:Nat.
          if X=0 then 1 else X * (Fact (pred X))
```)

다음과 같이 씁니다.

#display(centered: true, ```
Fact =
    fix
      (λF:Nat → Nat.
         λX:Nat.
            if X=0 then 1 else X * (F (pred X)))
```)
],
  "일반 재귀 3": [
```bnf
t ::= "..."
    | "fix" t ("고정점 연산자") ;
```

축약:

#display(centered: true, ```
             t₁ ⟶ t₁'
-------------------------                   (fix₁)
         fix t₁ ⟶ fix t₁'

------------------------------------------  (fixAbs)
fix (λxf:τ₁.t₁) ⟶ [xf:=fix (λxf:τ₁.t₁)] t₁
```)

타이핑:

#display(centered: true, ```
Γ ⊢ t₁ ⦂ τ₁ → τ₁
----------------  (fix)
Γ ⊢ fix t₁ ⦂ τ₁
```)
],
  "일반 재귀 4": [
#display(centered: true, ```
F = (λF. λX. if X=0 then 1 else X * (F (pred X)))
```)
],
  "일반 재귀 5": [
#display(centered: true, ```
    fix F 3

⟶ fixAbs + app₁

    (λX. if X=0 then 1 else X * (fix F (pred X))) 3

⟶ appAbs

    if 3=0 then 1 else 3 * (fix F (pred 3))

⟶ if0Nonzero

    3 * (fix F (pred 3))

⟶ fixAbs + mult₂ + app₁

    3 * ((λX. if X=0 then 1 else X * (fix F (pred X))) (pred 3))

⟶ predNat + mult₂ + app₂

    3 * ((λX. if X=0 then 1 else X * (fix F (pred X))) 2)

⟶ appAbs + mult₂

    3 * (if 2=0 then 1 else 2 * (fix F (pred 2)))

⟶ if0Nonzero + mult₂

    3 * (2 * (fix F (pred 2)))

⟶ fixAbs + 2 * mult₂ + app₁

    3 * (2 * ((λX. if X=0 then 1 else X * (fix F (pred X))) (pred 2)))

⟶ predNat + 2 * mult₂ + app₂

    3 * (2 * ((λX. if X=0 then 1 else X * (fix F (pred X))) 1))

⟶ appAbs + 2 * mult₂

    3 * (2 * (if 1=0 then 1 else 1 * (fix F (pred 1))))

⟶ if0Nonzero + 2 * mult₂

    3 * (2 * (1 * (fix F (pred 1))))

⟶ fixAbs + 3 * mult₂ + app₁

    3 * (2 * (1 * ((λX. if X=0 then 1 else X * (fix F (pred X))) (pred 1))))

⟶ predNat + 3 * mult₂ + app₂

    3 * (2 * (1 * ((λX. if X=0 then 1 else X * (fix F (pred X))) 0)))

⟶ appAbs + 3 * mult₂

    3 * (2 * (1 * (if 0=0 then 1 else 0 * (fix F (pred 0)))))

⟶ if0Zero + 3 * mult₂

    3 * (2 * (1 * 1))

⟶ multNats + 2 * mult₂

    3 * (2 * 1)

⟶ multNats + mult₂

    3 * 2

⟶ multNats

    6
```)
],
  "일반 재귀 6": [
#quiz[
이것은 타입이 올바른 Stlc 항입니까? 이 항은 무엇으로 평가됩니까?

#display(```
        fix (λF: Nat→Nat. λX:Nat. F X) 0

   (A) 아니요

   (B) 예, 발산함

   (C) 예, 42

   (D) 예, 0
```)

#solution[
(B). 이 항은 타입이 올바릅니다. `λF: Nat→Nat. λX:Nat. F X`의 타입은 `(Nat→Nat) → (Nat→Nat)`이므로, 여기에 `fix`를 적용하면 `Nat→Nat` 타입의 함수가 나오고, 이 함수를 `0`에 적용할 수 있습니다. 하지만 이 항을 평가하면 발산합니다. `fix`를 펼치면 같은 인자 `X`로 `F`를 다시 호출하는 일이 끝없이 되풀이될 뿐입니다.
]
]

#quiz[
Stlc + 고정점에서 (직관적으로) 성립하는 것은 다음 중 어느 것입니까?

(A) 결정성

(B) 진행

(C) 보존

(D) 정규화(즉 타입이 올바른 모든 항이 정규형으로 축약된다)

#solution[
(A), (B), (C)는 성립합니다. `fix`를 추가해도 어느 규칙을 적용할지에 선택의 여지가 생기지 않고, 진행이나 보존이 위태로워지지도 않습니다. 하지만 (D)는 성립하지 않습니다. 앞 퀴즈의 항은 타입이 올바른데도 결코 정규형에 도달하지 않으므로, 고정점을 갖춘 Stlc는 정규화하지 않습니다.
]
]

#exercise(stars: 1, name: "halve_fix", optional: true)[
다음 비형식적인 재귀적 정의를 `fix`를 사용하는 정의로 옮기세요.

#display(centered: true, ```
Halve =
  λX:Nat.
     if X=0 then 0
     else if (pred X)=0 then 0
     else 1 + (Halve (pred (pred X)))
```)
]
],
  "연습문제 fact_steps": body => exercise(stars: 1, name: "fact_steps", optional: true, body),
  "일반 재귀 7": none,
  "일반 재귀 8": [
#display(centered: true, ```
fix (λx:τ. x)
```)
],
  "일반 재귀 9": [
#display(centered: true, ```
Equal =
  fix
    (λEq:Nat→Nat→Bool.
       λM:Nat. λN:Nat.
         if M=0 then iszero N
         else if N=0 then false
         else Eq (pred M) (pred N))
```)
],
  "일반 재귀 10": [
#display(centered: true, ```
let EvenOdd =
     fix
       (λEo: ((Nat → Nat) × (Nat → Nat)).
          (λN:Nat. if0 N then 1 else (snd Eo (pred N)),
           λN:Nat. if0 N then 0 else (fst Eo (pred N)))) in
let Even = fst EvenOdd in
let Odd  = snd EvenOdd in
(Even 3, Even 4)
```)

== 레코드 <plf-MoreStlc--2>
],
  "일반 재귀 11": [
```bnf
t ::= "..."
    | "{" i "=" t "," "..." "," i "=" t "}" ("레코드")
    | t "." i ("사영") ;
v ::= "..."
    | "{" i "=" v "," "..." "," i "=" v "}" ("레코드 값") ;
τ ::= "..."
    | "{" i ":" τ "," "..." "," i ":" τ "}" ("레코드 타입") ;
```

곱을 어떻게 일반화했는지는 꽤 뻔히 보일 것입니다. 하지만 여기서 실제로 쓴 내용이 이전 절과 장에서 사용한 비형식적 구문보다도 _더_ 비형식적이라는 점은 눈여겨볼 만합니다. 여러 곳에서 "`...`"를 "이것이 몇 개든"이라는 뜻으로 사용했고, 레코드의 레이블이 중복되면 안 된다는 통상적인 부수 조건은 명시하지 않고 생략했습니다.

축약:

#display(centered: true, ```
            ti ⟶ ti'
---------------------------------  (rcd)
{i₁=v₁, ..., im=vm, in=ti, ...} ⟶
{i₁=v₁, ..., im=vm, in=ti', ...}

             t ⟶ t'
           ----------              (proj₁)
           t.i ⟶ t'.i

     -----------------------       (projRcd)
     {..., i=vi, ...}.i ⟶ vi
```)

이 규칙들도 역시 조금 비형식적입니다. 예를 들어 첫 번째 규칙은 "`ti`가 값이 아닌 필드 중 가장 왼쪽에 있는 필드이고 `ti`가 `ti'`로 한 단계 진행하면, 레코드 전체가 한 단계 진행하여\..."라고 읽어야 합니다. 마지막 규칙에서는 `i`라는 이름의 필드가 하나만 있어야 하고, 다른 모든 필드는 값을 담고 있어야 한다는 뜻입니다.

타이핑 규칙도 간단합니다.

#display(centered: true, ```
     Γ ⊢ t₁ ⦂ τ₁     ...     Γ ⊢ tₙ ⦂ τₙ
---------------------------------------------  (rcd)
Γ ⊢ {i₁=t₁, ..., iₙ=tₙ} ⦂ {i₁:τ₁, ..., iₙ:τₙ}

          Γ ⊢ t ⦂ {..., i:τᵢ, ...}
          ------------------------             (proj)
                Γ ⊢ t.i ⦂ τᵢ
```)
],
  "일반 재귀 12": [
- 구문 형태와 추론 규칙을 위에서 제시한 형태에 최대한 가깝게 그대로 형식화할 수 있습니다. 이 방법은 개념적으로 간단하며, 실제 컴파일러를 만든다면 아마 이렇게 하고 싶을 것입니다(특히 프로그래머가 이해하기 쉬운 형태로 오류 메시지를 출력할 수 있게 해 줍니다). 하지만 규칙의 형식적 버전은 그리 보기 좋지도, 다루기 쉽지도 않을 것입니다. 위의 `...`를 모두 명시적인 양화나 조건 제시법(comprehension)으로 바꿔야 하기 때문입니다. 이런 이유로 이 장 끝의 확장 연습문제에는 레코드가 포함되지 않습니다. (그래도 여기서 레코드를 비형식적으로 논의해 두는 것은 유용합니다. Sub 장에 이르렀을 때 타입 시스템에 서브타이핑을 추가하는 동기를 부여하는 데 도움이 되기 때문입니다.)
- 아니면 레코드를 더 매끄럽게 표현하는 방법을 찾을 수도 있습니다. 예를 들어 레코드 전체를 한꺼번에 만드는 하나의 통짜 생성자 대신, 빈 레코드를 위한 생성자 하나와 기존 레코드에 필드 하나를 추가하는 생성자 하나로 이루어진 이항 표현을 쓰는 것입니다. 레코드가 있는 계산법의 메타이론을 연구하는 것이 주된 관심사라면 이것이 올바른 방법입니다. 깔끔하고 우아한 정의와 증명으로 이어지기 때문입니다.
],
  "일반 재귀 13": none,
  "일반 재귀 14": [
먼저 중첩된 쌍과 `unit` 값을 사용하면 임의 크기의 _튜플_을 인코딩할 수 있다는 점을 봅시다. 쌍 표기법 `(t₁,t₂)`를 오버로딩하지 않도록, 튜플은 레이블 없는 중괄호로 적겠습니다. 그러면 `{}`는 빈 튜플, `{5}`는 원소가 하나인 튜플, `{5,6}`은 2-튜플(사실상 쌍과 같음), `{5,6,7}`은 삼중쌍이 되는 식입니다.

#display(centered: true, ```
{}                 ⟶  unit
{t₁, t₂, ..., tn}  ⟶  (t₁, trest)
                          여기서 {t₂, ..., tn} ⟶ trest
```)
],
  "일반 재귀 15": [
#display(centered: true, ```
{}                 ⟶  Unit
{τ₁, τ₂, ..., τₙ}  ⟶  τ₁ × τrest
                          여기서 {τ₂, ..., τₙ} ⟶ τrest
```)
],
  "일반 재귀 16": [
#display(centered: true, ```
t.0        ⟶  fst t
t.(n+1)    ⟶  (snd t).n
```)
],
  "일반 재귀 17": [
#display(centered: true, ```
레이블  위치
a       0
b       1
c       2
...     ...
bar     1395
...     ...
foo     4460
...     ...
```)
],
  "일반 재귀 18": [
#display(centered: true, ```
{a=5,b=6}       ⟶   {5,6}
{a=5,c=7}       ⟶   {5,unit,7}
{c=7,a=5}       ⟶   {5,unit,7}
{c=5,b=3}       ⟶   {unit,3,5}
{f=8,c=5,a=7}   ⟶   {7,unit,5,unit,unit,8}
{f=8,c=5}       ⟶   {unit,unit,5,unit,unit,8}
```)
],
  "일반 재귀 19": [
#display(centered: true, ```
{a:Nat,b:Nat}       ⟶   {Nat,Nat}
{c:Nat,a:Nat}       ⟶   {Nat,Unit,Nat}
{f:Nat,c:Nat}       ⟶   {Unit,Unit,Nat,Unit,Unit,Nat}
```)
],
  "일반 재귀 20": [
#display(centered: true, ```
t.l ⟶ t.(l의 위치)
```)
],
  "일반 재귀 21": [
곱을 레코드로 일반화할 수 있듯이, 합은 _배리언트_라고 부르는 n항의 레이블 붙은 타입으로 일반화할 수 있습니다. `τ₁+τ₂` 대신 `<l₁:τ₁,l₂:τ₂,...lₙ:τₙ>`와 같이 쓸 수 있는데, 여기서 `l₁`,`l₂`,\...는 인스턴스를 만들 때와 case 분기의 레이블로 모두 쓰이는 필드 레이블입니다.

이런 n항 배리언트만 있으면 리스트나 트리 같은 임의의 귀납적 데이터 타입을 밑바닥부터 만드는 데 필요한 장치가 거의 다 갖춰집니다. 빠진 것은 타입 정의에서 _재귀_를 허용하는 방법뿐입니다. 여기서는 이를 다루지 않지만, 여러 교재에서 자세히 다루고 있습니다. 예를 들어 Types and Programming Languages  #citation[(Pierce, 2002)][Benjamin C. Pierce (2002). #link("https://tinyurl.com/gtnudmu")[“Types and Programming Languages”]\. _MIT Press._ .]를 보세요.

=== 연습문제: 확장 형식화하기 <plf-MoreStlc--2-1>
],
  "일반 재귀 22": [
시작하기 쉽도록 다음 기능의 구현은 미리 제공했습니다.
],
  "일반 재귀 23": [
- 수
- 합
],
  "일반 재귀 24": [
- 쌍
],
  "ty": [
구문:

```lean
namespace StlcExtended

open scoped MyGetElem

inductive Ty : Type where
  | arrow : Ty → Ty → Ty
  | nat  : Ty
  | sum  : Ty → Ty → Ty
  | list : Ty → Ty
  | unit : Ty
  | prod : Ty → Ty → Ty

inductive Tm : Type where
  -- 순수 STLC
  | var : String → Tm
  | app : Tm → Tm → Tm
  | abs : String → Ty → Tm → Tm
  -- 수
  | const: Nat → Tm
  | succ : Tm → Tm
  | pred : Tm → Tm
  | mult : Tm → Tm → Tm
  | ite0  : Tm → Tm → Tm → Tm
  -- 합
  | sumInl : Ty → Tm → Tm
  | sumInr : Ty → Tm → Tm
  | sumCase : Tm → String → Tm → String → Tm → Tm
          -- 즉 `case t of inl x₁ => t₁ | inr x₂ => t₂`
  -- 리스트
  | listNil : Ty → Tm
  | listCons : Tm → Tm → Tm
  | listCase : Tm → Tm → String → String → Tm → Tm
          -- 즉 [case t₁ of | nil => t₂ | x::y => t₃]
  -- 유닛
  | unit : Tm

  -- 여러분은 다음 확장을 다루게 됩니다:

  -- 쌍
  | pair : Tm → Tm → Tm
  | fst : Tm → Tm
  | snd : Tm → Tm
  -- let
  | letIn : String → Tm → Tm → Tm
         -- 즉 [let x = t₁ in t₂]
  -- fix
  | fix  : Tm → Tm
```
],
  "w": [
#display(centered: true, ```
if x = 0 then ... else ...
```)

이렇게 씁니다.

#display(centered: true, ```
if0 x then ... else ...
```)

#link(<plf-Stlc>)[Stlc] 장에서와 마찬가지로 항, 타입, 문맥, 타이핑 판단에는 `<{ … }>` 괄호를 씁니다. 라틴 대문자 식별자는 대상 언어의 이름이고, 소문자 식별자와 그리스 문자 식별자는 스코프 안에 있는 Lean 변수를 직접 가리키며, 임의의 Lean 식을 쓰려면 `~` 안티쿼테이션(antiquotation)이 필요합니다.

#details(summary: [표기법])[
```lean
scoped syntax:50 stlcTy:51 " × " stlcTy:50 : stlcTy
scoped syntax:50 stlcTy:51 " + " stlcTy:50 : stlcTy
scoped syntax:51 " [ " stlcTy:50  " ] " : stlcTy

scoped syntax:max num : stlcTm
scoped syntax:60 stlcTm:60 " * " stlcTm:61 : stlcTm
scoped syntax:50 "if0 " stlcTm:51 " then " stlcTm:50
  " else " stlcTm:50 : stlcTm

scoped syntax:60 " inr " stlcTy:60 ppSpace stlcTm:60 : stlcTm
scoped syntax:60 " inl " stlcTy:60 ppSpace stlcTm:60 : stlcTm
scoped syntax:50 "case " stlcTm:50 " of " "inl" stlcVar
  " => " stlcTm:50 " | " "inr" stlcVar " => " stlcTm:50 : stlcTm

scoped syntax:60 " nil " stlcTy:60 : stlcTm
scoped syntax:60 stlcTm:61 " :: " stlcTm:60 : stlcTm
scoped syntax:50 "case " stlcTm:50 " of " "nil" " => " stlcTm:50 " | "
  stlcVar " :: " stlcVar " => " stlcTm:50 : stlcTm

scoped syntax:max " ( " stlcTm:60 " , " stlcTm:60 " ) " : stlcTm

scoped syntax:50 "let " stlcVar " = " stlcTm:50
  " in " stlcTm:50 : stlcTm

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
  -- 뒤에서 정의함
  subst := `StlcExtended.subst
  hasType := `StlcExtended.HasType

def extendedTyHandler : TyElabHandler :=
  fun recur k T => do
    match T with
    | `(stlcTy| Nat) =>
        return mkConst ``Ty.nat
    | `(stlcTy| Unit) =>
        return mkConst ``Ty.unit
    | `(stlcTy| $T₁:stlcTy + $T₂:stlcTy) => do
        let T₁ ← recur T₁
        let T₂ ← recur T₂
        return mkApp2 (mkConst ``Ty.sum) T₁ T₂
    | `(stlcTy| [$T:stlcTy]) => do
        let T ← recur T
        return mkApp (mkConst ``Ty.list) T
    | `(stlcTy| $T₁:stlcTy × $T₂:stlcTy) => do
        let T₁ ← recur T₁
        let T₂ ← recur T₂
        return mkApp2 (mkConst ``Ty.prod) T₁ T₂
    | _ => k T

def tyHandlers : TyElabHandler :=
  extendedTyHandler.orElse (commonTyHandler language)

partial def elabTy : TyElab :=
  tyHandlers elabTy <| unsupportedTy language

def extendedTmHandler : TmElabHandler :=
  fun recur k Γ free t => do
    match t with
    | `(stlcTm| $n:num) => do
        return (mkApp (mkConst ``Tm.const) (mkNatLit n.getNat), free )

    | `(stlcTm| Nat) => do
        throwError "`Nat` is not a valid term."

    | `(stlcTm| succ $t:stlcTm) => do
        let (t, free) ← recur Γ free t
        return (mkApp (mkConst ``Tm.succ) t, free)

    | `(stlcTm| pred $t:stlcTm) => do
        let (t, free) ← recur Γ free t
        return (mkApp (mkConst ``Tm.pred) t, free)

    | `(stlcTm| $t₁:stlcTm * $t₂:stlcTm) => do
        let (t₁, free) ← recur Γ free t₁
        let (t₂, free) ← recur Γ free t₂
        return (mkApp2 (mkConst ``Tm.mult) t₁ t₂, free)

    | `(stlcTm| if0 $c:stlcTm then $t:stlcTm else $e:stlcTm) => do
        let (c, free) ← recur Γ free c
        let (t, free) ← recur Γ free t
        let (e, free) ← recur Γ free e
        return (mkApp3 (mkConst ``Tm.ite0) c t e, free)

    | `(stlcTm| inl $T:stlcTy $t:stlcTm) => do
        let T ← elabTy T
        let (t, free) ← recur Γ free t
        return (mkApp2 (mkConst ``Tm.sumInl) T t, free)

    | `(stlcTm| inr $T:stlcTy $t:stlcTm) => do
        let T ← elabTy T
        let (t, free) ← recur Γ free t
        return (mkApp2 (mkConst ``Tm.sumInr) T t, free)

    | `(stlcTm|
        case $t:stlcTm of
          inl $x₁:stlcVar => $t₁:stlcTm |
          inr $x₂:stlcVar => $t₂:stlcTm) => do

        let (t, free) ← recur Γ free t

        -- 두 분기는 같은 어휘적 Γ에서 시작함
        -- 분기 1에서 분기 2로 넘겨지는 것은 `free`뿐임
        let (x₁, Γ₁) ← elabStlcBinder language Γ x₁
        let (t₁, free) ← recur Γ₁ free t₁

        let (x₂, Γ₂) ← elabStlcBinder language Γ x₂
        let (t₂, free) ← recur Γ₂ free t₂

        return (mkAppN (mkConst ``Tm.sumCase)
          #[t, x₁, t₁, x₂, t₂], free)

    | `(stlcTm| nil $T:stlcTy) => do
        let T ← elabTy T
        return (mkApp (mkConst ``Tm.listNil) T, free)

    | `(stlcTm| $t₁:stlcTm :: $t₂:stlcTm) => do
        let (t₁, free) ← recur Γ free t₁
        let (t₂, free) ← recur Γ free t₂
        return (mkApp2 (mkConst ``Tm.listCons) t₁ t₂,  free)

    | `(stlcTm|
        case $t₁:stlcTm of
          nil => $t₂:stlcTm |
          $x:stlcVar :: $xs:stlcVar => $t₃:stlcTm) => do

        let (t₁, free) ← recur Γ free t₁

        -- nil 분기에는 바인더가 없음
        let (t₂, free) ← recur Γ free t₂

        -- cons 분기에는 바인더가 둘 있음
        let (x, Γ) ← elabStlcBinder language Γ x
        let (xs, Γ) ← elabStlcBinder language Γ xs

        let (t₃, free) ← recur Γ free t₃

        return (mkAppN (mkConst ``Tm.listCase)
          #[t₁, t₂, x, xs, t₃], free)

    | `(stlcTm| Unit) => do
        throwError "`Unit` is not a valid term."

    | `(stlcTm| unit) => do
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

    | `(stlcTm|
        let $x:stlcVar = $t₁:stlcTm
        in $t₂:stlcTm) => do

        -- t₁에서는 x가 스코프 안에 있지 않음
        let (t₁, free) ← recur Γ free t₁

        -- 하지만 t₂에서는 스코프 안에 있음
        let (x, Γ₂) ← elabStlcBinder language Γ x

        let (t₂, free) ← recur Γ₂ free t₂

        return (mkApp3 (mkConst ``Tm.letIn) x t₁ t₂, free)

    | `(stlcTm| fix $t:stlcTm) => do
        let (t, free) ← recur Γ free t
        return (mkApp (mkConst ``Tm.fix) t, free)

    | _ => k Γ free t

def tmHandlers : TmElabHandler :=
  extendedTmHandler.orElse (commonTmHandler language elabTy)

partial def elabTm : TmElab :=
  tmHandlers elabTm unsupportedTm

def elabCtx : CtxElab := elabCtxCommon language elabTy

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

@[app_unexpander Ty.nat]
private def Ty.unexpandNat : Unexpander
  | stx => do
    let Nat := mkObjectIdentFrom stx "Nat"
    let T ← `(stlcTy| $Nat:ident)
    `(<{ $T:stlcTy }>)

@[app_unexpander Ty.unit]
private def Ty.unexpandUnit : Unexpander
  | stx => do
    let Unit := mkObjectIdentFrom stx "Unit"
    let T ← `(stlcTy| $Unit:ident)
    `(<{ $T:stlcTy }>)

@[app_unexpander Ty.arrow]
private def Ty.unexpandArrow : Unexpander := Delab.unexpandArrow

@[app_unexpander Ty.sum]
private def Ty.unexpandSum : Unexpander
  | `($_ $T₁ $T₂) => do
      let T₁' := getTy T₁
      let T₂' := getTy T₂
      `(<{ $T₁':stlcTy + $T₂':stlcTy }>)
  | _ => throw ()

@[app_unexpander Ty.list]
private def Ty.unexpandList : Unexpander
  | `($_ $T) => do
      let T' := getTy T
      `(<{ [$T':stlcTy] }>)
  | _ => throw ()

@[app_unexpander Ty.prod]
private def Ty.unexpandProd : Unexpander
  | `($_ $T₁ $T₂) => do
      let T₁' := getTy T₁
      let T₂' := getTy T₂
      `(<{ $T₁':stlcTy × $T₂':stlcTy }>)
  | _ => throw ()

private def reservedNames : String → Bool
  | "Nat" | "Unit" | "succ" | "pred"
  | "if0" | "inl" | "inr" | "nil"
  | "unit" | "fst" | "snd" | "let"
  | "fix" | "case" => true
  | _ => false

@[app_unexpander Tm.var]
private def Tm.unexpandVar : Unexpander :=
  Delab.unexpandVar reservedNames ``Tm.var

@[app_delab Tm.var]
private def Tm.delabVar : Delab := Delab.delabVar ``Tm.var

@[app_unexpander Tm.app]
private def Tm.unexpandApp : Unexpander := Delab.unexpandApp

@[app_unexpander Tm.abs]
private def Tm.unexpandAbs : Unexpander := Delab.unexpandAbs

@[app_unexpander Tm.const]
private def Tm.unexpandConst : Unexpander
  | `($_ $n:num) => `(<{ $n:num }>)
  | _ => throw ()

@[app_unexpander Tm.succ]
private def Tm.unexpandSucc : Unexpander
  | stx@`($_ $t) => do
      let succ := mkObjectIdentFrom stx "succ"
      let t' := getTm t
      `(<{ $succ:ident $t':stlcTm }>)
  | _ => throw ()

@[app_unexpander Tm.pred]
private def Tm.unexpandPred : Unexpander
  | stx@`($_ $t) => do
      let pred := mkObjectIdentFrom stx "pred"
      let t' := getTm t
      `(<{ $pred:ident $t':stlcTm }>)
  | _ => throw ()

@[app_unexpander Tm.mult]
private def Tm.unexpandMult : Unexpander
  | `($_ $t₁ $t₂) => do
      let t₁' := getTm t₁
      let t₂' := getTm t₂
      `(<{ $t₁':stlcTm * $t₂':stlcTm }>)
  | _ => throw ()

@[app_unexpander Tm.ite0]
private def Tm.unexpandIte0 : Unexpander
  | `($_ $c $t $e) => do
      let c' := getTm c
      let t' := getTm t
      let e' := getTm e
      `(<{ if0 $c':stlcTm then $t':stlcTm else $e':stlcTm }>)
  | _ => throw ()

@[app_unexpander Tm.sumInl]
private def Tm.unexpandSumInl : Unexpander
  | `($_ $T $t) => do
      let T' := getTy T
      let t' := getTm t
      `(<{ inl $T':stlcTy $t':stlcTm }>)
  | _ => throw ()

@[app_unexpander Tm.sumInr]
private def Tm.unexpandSumInr : Unexpander
  | `($_ $T $t) => do
      let T' := getTy T
      let t' := getTm t
      `(<{ inr $T':stlcTy $t':stlcTm }>)
  | _ => throw ()

@[app_unexpander Tm.sumCase]
private def Tm.unexpandSumCase : Unexpander
  | `($_ $t $x₁ $t₁ $x₂ $t₂) => do
      let t' := getTm t
      let x₁' := getVar x₁
      let t₁' := getTm t₁
      let x₂' := getVar x₂
      let t₂' := getTm t₂

      `(<{
        case $t':stlcTm of
          inl $x₁':stlcVar => $t₁':stlcTm |
          inr $x₂':stlcVar => $t₂':stlcTm
      }>)
  | _ => throw ()

@[app_unexpander Tm.listNil]
private def Tm.unexpandListNil : Unexpander
  | `($_ $T) => do
      let T' := getTy T
      `(<{ nil $T':stlcTy }>)
  | _ => throw ()

@[app_unexpander Tm.listCons]
private def Tm.unexpandListCons : Unexpander
  | `($_ $t₁ $t₂) => do
      let t₁' := getTm t₁
      let t₂' := getTm t₂
      `(<{ $t₁':stlcTm :: $t₂':stlcTm }>)
  | _ => throw ()

@[app_unexpander Tm.listCase]
private def Tm.unexpandListCase : Unexpander
  | `($_ $t₁ $t₂ $x $xs $t₃) => do
      let t₁' := getTm t₁
      let t₂' := getTm t₂
      let x' := getVar x
      let xs' := getVar xs
      let t₃' := getTm t₃
      `(<{
        case $t₁':stlcTm of
          nil => $t₂':stlcTm |
          $x':stlcVar :: $xs':stlcVar => $t₃':stlcTm
      }>)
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
  | _ =>
      throw ()

@[app_unexpander Tm.letIn]
private def Tm.unexpandLetIn : Unexpander
  | `($_ $x $t₁ $t₂) => do
      let x' := getVar x
      let t₁' := getTm t₁
      let t₂' := getTm t₂
      `(<{
        let $x':stlcVar =
          $t₁':stlcTm
        in
          $t₂':stlcTm
      }>)
  | _ => throw ()

@[app_unexpander Tm.fix]
private def Tm.unexpandFix : Unexpander
  | stx@`($_ $t) => do
      let fix := mkObjectIdentFrom stx "fix"
      let t' := getTm t
      `(<{ $fix:ident $t':stlcTm }>)
  | _ => throw ()

end Delab
```
]

이 표기법으로 쓴 항과 타입의 예를 몇 가지 들어 보겠습니다.

```lean
/-- info: <{ unit }> : Tm -/
#guard_msgs in
#check <{ unit }>

/-- info: <{ λ X : Nat . X }> : Tm -/
#guard_msgs in
#check <{ λ X : Nat . X }>

/-- info: <{ fix (λ X : Nat → Nat . X) }> : Tm -/
#guard_msgs in
#check <{ fix (λ X : Nat → Nat . X) }>

/-- info: <{ let X = 1 in ( X , unit ) }> : Tm -/
#guard_msgs in
#check <{ let X = 1 in (X, unit) }>

/-- info: <{ ( X , Y ) }> : Tm -/
#guard_msgs in
#check <{ (X , Y) }>

/-- info: <{ fst  ( X , Y ) }> : Tm -/
#guard_msgs in
#check <{ fst (X , Y) }>

/-- info: <{ inr Nat (λ X : Unit . X) }> : Tm -/
#guard_msgs in
#check <{ inr Nat (λ X : Unit . X) }>

/-- info: <{ nil Nat }> : Tm -/
#guard_msgs in
#check <{ nil Nat }>

/-- info: <{ 3 :: nil Nat }> : Tm -/
#guard_msgs in
#check <{ 3 :: nil Nat }>

/-- info: <{ ( [ Nat ] → Nat × Unit) → Nat + Unit }> : Ty -/
#guard_msgs in
#check <{ ([Nat] -> Nat × Unit) -> Nat + Unit }>
```

#exercise(stars: 3, name: "STLCExtended.subst", manual: true)[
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
  -- 수
  | .const _ =>
      t
  | .succ t₁ =>
      <{ succ ([x := s] t₁) }>
  | .pred t₁ =>
      <{ pred ([x := s] t₁) }>
  | .mult t₁ t₂ =>
      <{ ([x := s] t₁) * ([x := s] t₂) }>
  | .ite0 t₁ t₂ t₃ =>
      <{
        if0 [x := s] t₁
        then [x := s] t₂
        else [x := s] t₃
      }>
  -- 합
  | .sumInl τ₂ t₁ =>
      <{ inl τ₂ ([x := s] t₁) }>
  | .sumInr τ₂ t₁ =>
      <{ inr τ₂ ([x := s] t₁) }>
  | .sumCase t x₁ t₁ x₂ t₂ =>
      let t₁ := if x = x₁ then t₁ else <{ [x := s] t₁ }>
      let t₂ := if x = x₂ then t₂ else <{ [x := s] t₂ }>
      <{
        case ([x := s] t) of
          inl x₁ => t₁ |
          inr x₂ => t₂
      }>
  -- 리스트
  | .listNil _ => t
  | .listCons t₁ t₂ => <{ ([x := s] t₁) :: ([x := s] t₂) }>
  | .listCase t₁ t₂ x₁ x₂ t₃ =>
      let t₃ := if x = x₁ || x = x₂ then t₃ else <{ [x := s] t₃ }>
      <{
        case ([x := s] t₁) of
          nil => [x := s] t₂ |
          x₁ :: x₂ => t₃
      }>
  -- 유닛
  | .unit => <{ unit }>

  -- 다음 경우들을 완성하세요.

  -- 쌍
  | .pair t₁ t₂ =>
      sorry
  | .fst t₁ =>
      sorry
  | .snd t₁ =>
      sorry
  -- let
  | .letIn y t₁ t₂ => sorry
  -- fix
  | .fix t₁ => sorry
```

#details(summary: [표기법 구현])[
```lean
open Lean PrettyPrinter in
@[app_unexpander subst]
def unexpandSubst : Unexpander := StlcCommon.Delab.unexpandSubst
```
]

다음 테스트들이 반사성으로 성립하는지 확인하세요.

```lean
example : <{ [Z := 0] (let W = Z in Z) }> = <{ let W = 0 in 0 }> := by
  sorry

example : <{ [Z := 0] (let W = Z in W) }> = <{ let W = 0 in W }> := by
  sorry

example : <{ [Z := 0] (let Y = succ 0 in Z) }> =
    <{ let Y = succ 0 in 0 }> := by
  sorry
```
]

다음으로 우리 언어의 값을 정의합니다.

```lean
inductive Tm.IsValue : Tm → Prop where
  -- 순수 STLC에서 함수 추상화는 값입니다:
  | abs (x : String) (τ₂ : Ty) (t₁ : Tm) : IsValue <{λ x : τ₂ . t₁}>
  -- 수는 값입니다:
  | nat (n : Nat) : IsValue (.const n)
  -- 태그 붙은 값은 값입니다:
  | sumInl (v : Tm) (τ₁ : Ty) :
      IsValue v →
      IsValue <{inl τ₁ v}>
  | sumInr  (v : Tm) (τ₁ : Ty) :
      IsValue v →
      IsValue <{inr τ₁ v}>
  -- 리스트는 머리와 꼬리가 값일 때 그리고 그때에만 값입니다:
  | listNil (τ₁ : Ty) : IsValue <{nil τ₁}>
  | listCons (v₁ v₂ : Tm) :
      IsValue v₁ →
      IsValue v₂ →
      IsValue <{v₁ :: v₂}>
  -- 유닛은 언제나 값입니다
  | unit : IsValue <{unit}>
  -- 쌍은 두 성분이 모두 값이면 값입니다:
  | pair (v₁ v₂ : Tm) :
      IsValue v₁ →
      IsValue v₂ →
      IsValue <{(v₁, v₂)}>

-- Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로 Rocq의
-- `Hint Constructors`는 그대로 옮기지 않습니다. 다만 이 장에서는 레이블 속성
-- `ExtStlcEval`을 이용해 어느 정도 대체합니다.
attribute [ExtStlcEval] Tm.IsValue.abs Tm.IsValue.nat Tm.IsValue.sumInl
    Tm.IsValue.sumInr Tm.IsValue.listNil Tm.IsValue.listCons
    Tm.IsValue.unit Tm.IsValue.pair
```

#exercise(stars: 3, name: "STLCExtended.step", manual: true)[
```lean
section
set_option hygiene false in
local notation:40 t:41 " ⟶ " t':41 => Step t t'

inductive Step : Tm → Tm → Prop where
  -- 순수 STLC
  | appAbs (x : String) (τ₂ : Ty) (t₁ v₂ : Tm) :
      v₂.IsValue →
      <{(λ x: τ₂ . t₁) v₂}> ⟶ <{ [x := v₂] t₁ }>
  | app₁ (t₁ t₁' t₂ : Tm) :
      t₁ ⟶ t₁' →
      <{t₁ t₂}> ⟶ <{t₁' t₂}>
  | app₂ (v₁ t₂ t₂' : Tm) :
      v₁.IsValue →
      t₂ ⟶ t₂' →
      <{v₁ t₂}> ⟶ <{v₁  t₂'}>
  -- 수
  | succ (t₁ t₁' : Tm) :
      t₁ ⟶ t₁' →
      <{succ t₁}> ⟶ <{succ t₁'}>
  | succNat (n : Nat) :
      <{ succ ~(Tm.const n) }> ⟶ Tm.const (n + 1)
  | pred (t₁ t₁' : Tm) (h : t₁ ⟶ t₁') :
      <{ pred t₁ }> ⟶ <{ pred t₁' }>
  | predConst (n : Nat) :
      <{ pred ~(Tm.const n) }> ⟶ Tm.const (n - 1)
  | multConst (n₁ n₂ : Nat) :
      <{ ~(Tm.const n₁) * ~(Tm.const n₂) }> ⟶ Tm.const (n₁ * n₂)
  | mult₁ (t₁ t₁' t₂ : Tm) (h : t₁ ⟶ t₁') :
      <{ t₁ * t₂ }> ⟶ <{ t₁' * t₂ }>
  | mult₂ (v₁ t₂ t₂' : Tm) (hv : v₁.IsValue) (h : t₂ ⟶ t₂') :
      <{ v₁ * t₂ }> ⟶ <{ v₁ * t₂' }>
  | if0Step (t₁ t₁' t₂ t₃ : Tm) (h : t₁ ⟶ t₁') :
      <{ if0 t₁ then t₂ else t₃ }> ⟶ <{ if0 t₁' then t₂ else t₃ }>
  | if0Zero (t₂ t₃ : Tm) :
      <{ if0 0 then t₂ else t₃ }> ⟶ t₂
  | if0Nonzero (n : Nat) (t₂ t₃ : Tm) :
      <{ if0 ~(Tm.const (n + 1)) then t₂ else t₃ }> ⟶ t₃
  -- 합
  | sumInl (t₁ t₁' : Tm) (τ₂ : Ty) :
      t₁ ⟶ t₁' →
      <{inl τ₂ t₁}> ⟶ <{inl τ₂ t₁'}>
  | sumInr (t₂ t₂' : Tm) (τ₁ : Ty) :
      t₂ ⟶ t₂' →
      <{inr τ₁ t₂}> ⟶ <{inr τ₁ t₂'}>
  | sumCase (t t' : Tm) (x₁ : String) (t₁ : Tm) (x₂ : String)
      (t₂ : Tm) :
      t ⟶ t' →
      <{case t of inl x₁ => t₁ | inr x₂ => t₂}> ⟶
      <{case t' of inl x₁ => t₁ | inr x₂ => t₂}>
  | sumCaseInl (v : Tm) (x₁ : String) (t₁ : Tm) (x₂ : String)
      (t₂ : Tm) (τ₂ : Ty) :
      v.IsValue →
      <{case inl τ₂ v of inl x₁ => t₁ | inr x₂ => t₂}> ⟶
      <{ [x₁ := v] t₁ }>
  | sumCaseInr (v : Tm) (x₁ : String) (t₁ : Tm) (x₂ : String)
      (t₂ : Tm) (τ₁ : Ty) :
      v.IsValue →
      <{case inr τ₁ v of inl x₁ => t₁ | inr x₂ => t₂}> ⟶
      <{ [x₂ := v] t₂ }>
  -- 리스트
  | cons₁ (t₁ t₁' t₂ : Tm) :
      t₁ ⟶ t₁' →
      <{t₁ :: t₂}> ⟶ <{t₁' :: t₂}>
  | cons₂ (v₁ t₂ t₂' : Tm) :
      v₁.IsValue →
      t₂ ⟶ t₂' →
      <{v₁ :: t₂}> ⟶ <{v₁ :: t₂'}>
  | listCase₁ (t₁ t₁' t₂ : Tm) (x₁ x₂ : String) (t₃ : Tm) :
      t₁ ⟶ t₁' →
      <{case t₁ of nil => t₂ | x₁ :: x₂ => t₃}> ⟶
      <{case t₁' of nil => t₂ | x₁ :: x₂ => t₃}>
  | listCaseNil (τ₁ : Ty) (t₂ : Tm) (x₁ x₂ : String) (t₃ : Tm) :
      <{case nil τ₁ of nil => t₂ | x₁ :: x₂ => t₃}> ⟶ t₂
  | listCaseCons (v₁ vl t₂ : Tm) (x₁ x₂ : String) (t₃ : Tm) :
      v₁.IsValue →
      vl.IsValue →
      <{case v₁ :: vl of nil => t₂ | x₁ :: x₂ => t₃}>
         ⟶  <{ [x₂ := vl] ([x₁ := v₁] t₃) }>

  -- 다음 확장을 위한 규칙을 추가하세요.

  -- 쌍
  --  여기를 채우세요
  -- let
  --  여기를 채우세요
  -- fix
  --  여기를 채우세요
end

scoped notation:40 t:41 " ⟶ " t':41 => Step t t'
scoped notation:40 t:41 " ⟶* " t':41 => Multi Step t t'

-- 여러분이 만든 생성자를 이 목록에 꼭 추가하세요!
attribute [ExtStlcEval] Step.appAbs Step.app₁ Step.app₂
    Step.succ Step.succNat Step.pred Step.predConst
    Step.multConst Step.mult₁ Step.mult₂
    Step.if0Step Step.if0Zero Step.if0Nonzero
    Step.sumInl Step.sumInr Step.sumCase Step.sumCaseInl
    Step.sumCaseInr
    Step.cons₁ Step.cons₂ Step.listCase₁ Step.listCaseNil
    Step.listCaseCons
--  여기를 채우세요
```
]

#exercise(stars: 3, name: "STLCExtended.HasType", manual: true)[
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
  -- 수
  | const (Γ : Context) (n : Nat) :
      <{ Γ ⊢ ~(Tm.const n) ⦂ Nat }>
  | succ (Γ : Context) (t₁ : Tm) (h : <{ Γ ⊢ t₁ ⦂ Nat }>) :
      <{ Γ ⊢ succ t₁ ⦂ Nat }>
  | pred (Γ : Context) (t₁ : Tm) (h : <{ Γ ⊢ t₁ ⦂ Nat }>) :
      <{ Γ ⊢ pred t₁ ⦂ Nat }>
  | mult (Γ : Context) (t₁ t₂ : Tm)
      (h₁ : <{ Γ ⊢ t₁ ⦂ Nat }>) (h₂ : <{ Γ ⊢ t₂ ⦂ Nat }>) :
      <{ Γ ⊢ t₁ * t₂ ⦂ Nat }>
  | ite0 (Γ : Context) (t₁ t₂ t₃ : Tm) (τ : Ty)
      (h₁ : <{ Γ ⊢ t₁ ⦂ Nat }>) (h₂ : <{ Γ ⊢ t₂ ⦂ τ }>)
      (h₃ : <{ Γ ⊢ t₃ ⦂ τ }>) :
      <{ Γ ⊢ if0 t₁ then t₂ else t₃ ⦂ τ }>
  -- 합
  | sumInl (Γ : Context) (t₁ : Tm) (τ₁ τ₂ : Ty) :
      <{ Γ ⊢ t₁ ⦂ τ₁ }> →
      <{ Γ ⊢ (inl τ₂ t₁) ⦂ τ₁ + τ₂ }>
  | sumInr (Γ : Context) (t₂ : Tm) (τ₁ τ₂ : Ty) :
      <{ Γ ⊢ t₂ ⦂ τ₂ }> →
      <{ Γ ⊢ (inr τ₁ t₂) ⦂ τ₁ + τ₂ }>
  | sumCase (Γ : Context) (x₁ x₂ : String) (τ₁ τ₂ τ₃ : Ty)
      (t t₁ t₂ : Tm) :
      <{ Γ ⊢ t ⦂ τ₁ + τ₂ }> →
      <{ x₁ ↦ τ₁ ; Γ ⊢ t₁ ⦂ τ₃ }> →
      <{ x₂ ↦ τ₂ ; Γ ⊢ t₂ ⦂ τ₃ }> →
      <{ Γ ⊢ case t of inl x₁ => t₁ | inr x₂ => t₂ ⦂ τ₃ }>
  -- 리스트
  | listNil (Γ : Context) (τ₁ : Ty) :
      <{ Γ ⊢ nil τ₁ ⦂ [τ₁] }>
  | listCons (Γ : Context) (t₁ t₂ : Tm) (τ₁ : Ty) :
      <{ Γ ⊢ t₁ ⦂ τ₁ }> →
      <{ Γ ⊢ t₂ ⦂ [τ₁] }> →
      <{ Γ ⊢ t₁ :: t₂ ⦂ [τ₁] }>
  | listCase (Γ : Context) (t₁ t₂ t₃ : Tm) (x₁ x₂ : String)
      (τ₁ τ₂ : Ty) :
      <{ Γ ⊢ t₁ ⦂ [τ₁] }> →
      <{ Γ ⊢ t₂ ⦂ τ₂ }> →
      <{ x₁ ↦ τ₁ ; x₂ ↦ [τ₁] ; Γ ⊢ t₃ ⦂ τ₂ }> →
      <{ Γ ⊢ case t₁ of nil => t₂ | x₁ :: x₂ => t₃ ⦂ τ₂ }>
  -- 유닛
  | unit (Γ : Context) :
      <{ Γ ⊢ unit ⦂ Unit }>

  -- 다음 확장을 위한 규칙을 추가하세요.

  -- 쌍
  --  여기를 채우세요
  -- let
  --  여기를 채우세요
  -- fix
  --  여기를 채우세요

-- 여러분이 만든 생성자를 여기에 꼭 추가하세요
attribute [ExtStlcTyping] HasType.var HasType.abs HasType.app
    HasType.const HasType.succ HasType.pred HasType.mult
    HasType.ite0 HasType.sumInl HasType.sumInr HasType.sumCase
    HasType.listNil HasType.listCons HasType.listCase HasType.unit
--  여기를 채우세요
```

#details(summary: [표기법 구현])[
```lean
open Lean PrettyPrinter in
@[app_unexpander HasType]
def HasType.unexpand : Unexpander := StlcCommon.Delab.unexpandHasType
```
]
]
],
  "연습문제 STLCExtended.examples": body => exercise(stars: 5, name: "STLCExtended.examples", optional: true, body),
  "일반 재귀 25": [
각 예제마다, 테스트를 통과할 만큼 정의를 충분히 구현했다면 `sorry`를 증명으로 바꾸세요. `Step`과 `HasType`을 올바르게 정의했다면 이 예제들은 모두 `apply_rules using ExtStlcTyping`이나 `normalize using ExtStlcEval`로 풀 수 있을 것입니다. Lean이 새 생성자를 찾을 수 있도록 알맞은 속성을 꼭 붙여 주세요. 이 방법이 통하지 않으면, 생성자를 직접 적용해 가며 증명을 진행해 보고 어디서 잘못되는지 확인하세요.
],
  "tm_test": [
```lean
namespace Examples
```

```lean
namespace Numbers

def tm_test := <{if0 (pred (succ (pred (2 * 0)))) then 5 else 6}>

theorem typechecks : <{ ∅ ⊢ tm_test ⦂ Nat }> := by
  sorry
```

```lean
theorem reduces : tm_test ⟶* (Tm.const 5) := by
  sorry
```

```lean
end Numbers
```

```lean
namespace Prod

def tm_test := <{ snd (fst ((5, 6), 7)) }>

theorem typechecks : <{ ∅ ⊢ tm_test ⦂ Nat }> := by
  sorry
```

```lean
theorem reduces : tm_test ⟶* Tm.const 6 := by
  sorry
```

```lean
end Prod
```

```lean
namespace Let

def tm_test := <{ let X = (pred 6) in (succ X) }>

theorem typechecks : <{ ∅ ⊢ tm_test ⦂ Nat }> := by
  sorry
```

```lean
theorem reduces :
  tm_test ⟶* Tm.const 6 := by
  sorry
```

```lean
end Let
```

```lean
namespace Let1

def tm_test :=
  <{ let Z = pred 6 in
     (succ Z) }>

theorem typechecks :
  <{ ∅ ⊢ tm_test ⦂ Nat }> := by
  sorry
```

```lean
theorem reduces :
  tm_test ⟶* Tm.const 6 := by
  sorry
```

```lean
end Let1
```

```lean
namespace Sums1

def tm_test :=
  <{ case (inl Nat 5) of
       inl X => X
     | inr Y => Y }>

theorem typechecks :
  <{ ∅ ⊢ tm_test ⦂ Nat }> := by
  sorry
```

```lean
theorem reduces :
  tm_test ⟶* Tm.const 5 := by
  sorry
```

```lean
end Sums1

namespace Sums2

def tm_test :=
  <{ let ProcessSum =
     (λ X : Nat + Nat .
       case X of
          inl N => N
        | inr N => (if0 N then 1 else 0)) in
     (ProcessSum (inl Nat 5), ProcessSum (inr Nat 5)) }>

theorem typechecks :
  <{ ∅ ⊢ tm_test ⦂ Nat × Nat }> := by
  sorry
```

```lean
theorem reduces :
  tm_test ⟶* <{ (5, ~(Tm.const 0)) }> := by
  sorry
```

```lean
end Sums2
```

```lean
namespace Lists

def tm_test :=
  <{ let L = (5 :: 6 :: (nil Nat)) in
     case L of
       nil => 0
     | X :: Xs => (X * X) }>

theorem typechecks :
  <{ ∅ ⊢ tm_test ⦂ Nat }> := by
  sorry
```

```lean
theorem reduces :
  tm_test ⟶* Tm.const 25 := by
  sorry
```

```lean
end Lists
```

```lean
namespace Fix1

def fact :=
  <{ fix
      (λ F : Nat → Nat .
        λ A : Nat .
         if0 A then 1 else (A * (F (pred A)))) }>

-- (경고: `fact`의 타입 검사가 통과하더라도 규칙 중 일부가
-- 여전히 틀렸을 수 있습니다!)

theorem typechecks :
  <{ ∅ ⊢ fact ⦂ Nat → Nat }> := by
  sorry
```

```lean
theorem reduces :
  <{ fact 4 }> ⟶* Tm.const 24 := by
  sorry
```

```lean
end Fix1

namespace Fix2

def map :=
  <{ λ G : Nat → Nat .
       fix
         (λ F : [Nat] → [Nat] .
            λ L : [Nat] .
               case L of
                 nil => nil Nat
               | X :: Xs => ((G X) :: (F Xs))) }>

theorem typechecks :
  <{ ∅ ⊢ map ⦂
     (Nat → Nat) → [Nat] → [Nat] }> := by
  sorry
```

```lean
theorem reduces :
  <{ map (λ A : Nat . succ A) (1 :: 2 :: (nil Nat)) }>
  ⟶* <{ 2 :: 3 :: (nil Nat) }> := by
  sorry
```

```lean
end Fix2

namespace Fix3

def equal :=
  <{ fix
        (λ Eq : Nat → Nat → Nat .
           λ M : Nat . λ N : Nat .
             if0 M then (if0 N then 1 else 0)
             else (if0 N
                   then 0
                   else (Eq (pred M) (pred N)))) }>

theorem typechecks :
 <{ ∅ ⊢ equal ⦂ Nat → Nat → Nat }> := by
  sorry
```

```lean
theorem reduces :
  <{ equal 4 4 }> ⟶* Tm.const 1 := by
  sorry
```

```lean
theorem reduces2 :
  <{ equal 4 5 }> ⟶* Tm.const 0 := by
  sorry
```

```lean
end Fix3

namespace Fix4

def eotest :=
  <{ let EvenOdd =
           fix
           (λ Eo : (Nat → Nat) × (Nat → Nat) .
              ((λ N : Nat . if0 N then 1 else (snd Eo (pred N))),
               (λ N : Nat . if0 N then 0 else (fst Eo (pred N))))) in
     let Even = fst EvenOdd in
     let Odd  = snd EvenOdd in
     (Even 3, Even 4) }>

theorem typechecks :
  <{ ∅ ⊢ eotest ⦂ Nat × Nat }> := by
  sorry

theorem reduces :
  eotest ⟶* <{ (0, 1) }> := by
  sorry
```

```lean
end Fix4
end Examples
```
],
  "typechecks": none,
  "일반 재귀 26": none,
  "연습문제 STLCExtended.progress": body => exercise(stars: 3, name: "STLCExtended.progress", body),
  "일반 재귀 27": [
정리: `∅ ⊢ t ⦂ τ`라고 가정합시다. 그러면

1. `t`가 값이거나,
2. 어떤 `t'`에 대해 `t ⟶ t'`입니다.
],
  "canonical_forms_fun": [
```lean
theorem canonical_forms_fun (t : Tm) (τ₁ τ₂ : Ty)
    (ht : <{ ∅ ⊢ t ⦂ τ₁ → τ₂ }>) (hv : t.IsValue) :
    ∃ x u, t = <{ λ x : τ₁ . u }> := by
  inversion ht with (inversion hv)
  | abs x t h => exists x, t

theorem canonical_forms_nat (t : Tm)
    (ht : <{ ∅ ⊢ t ⦂ Nat }>) (hv : t.IsValue) :
    ∃ n, t = Tm.const n := by
  inversion ht with (inversion hv)
  | nat n => exists n

theorem canonical_forms_sum {t : Tm} {τ₁ τ₂ : Ty}
    (ht : <{ ∅ ⊢ t ⦂ τ₁ + τ₂ }>) (hv : t.IsValue) :
    ∃ v, v.IsValue ∧ (t = <{inl τ₂ v}> ∨ t = <{inr τ₁ v}>) := by
  inversion ht with (inversion hv)
  | sumInl v ht hv =>
    exists v; constructor; assumption; left; rfl
  | sumInr v ht hv =>
    exists v; constructor; assumption; right; rfl

theorem canonical_forms_list {t : Tm} {τ : Ty}
    (ht : <{ ∅ ⊢ t ⦂ [τ] }>) (hv : t.IsValue) :
    t = <{ nil τ }> ∨
      ∃ v₁ v₂, (v₁.IsValue ∧ v₂.IsValue ∧ t = <{v₁ :: v₂}>) := by
  inversion ht with (inversion hv)
  | listNil _ => left; rfl
  | listCons v₁ v₂ _ _ _ _ => right; exists v₁, v₂

-- 필요하면 여러분만의 정준형 보조정리를 여기에 추가하세요

--  여기를 채우세요
```

```lean
theorem progress (t : Tm) (τ : Ty) (ht : <{ ∅ ⊢ t ⦂ τ }>) :
    t.IsValue ∨ ∃ t', t ⟶ t' := by

    generalize heq : (∅ : Context) = Γ at ht
    induction ht with (subst_vars; first
      -- `t`가 분명히 값인 경우들을 처리함
      | try (left; constructor; done)
    )
    | var => contradiction
    | app Γ τ₁ τ₂ t₁ t₂ h₁ h₂ ih₁ ih₂ =>
      right; cases ih₁ (by rfl)
      -- t₁이 값인 경우
      case _ ht₁ =>
        cases ih₂ (by rfl)
        -- t₂가 값인 경우
        case _ ht₂ =>
          apply canonical_forms_fun at h₁
          let ⟨x, v, hv⟩ := h₁ ht₁
          exists <{ [x := t₂] v }>; simp [hv]
          apply_rules using ExtStlcEval
        -- t₂가 값이 아닌 경우
        case _ ht₂ =>
          obtain ⟨t₂', ht₂⟩ := ht₂
          exists <{t₁ t₂'}>; apply_rules using ExtStlcEval
      -- t₁이 값이 아닌 경우
      case _ ht₁ =>
        obtain ⟨t₁', ht₁⟩ := ht₁
        exists <{t₁' t₂}>; apply_rules using ExtStlcEval
    | succ Γ t₁ h ih =>
      right; cases ih (by rfl)
      -- t₁이 값인 경우
      case _ ht₁ =>
        apply canonical_forms_nat at h
        obtain ⟨n, h⟩ := h ht₁; rw [h]
        exists (Tm.const (n + 1)); apply_rules using ExtStlcEval
      -- t₁이 값이 아닌 경우
      case _ ht₁ =>
        obtain ⟨t₁', ht₁⟩ := ht₁
        exists <{succ t₁'}>; apply_rules using ExtStlcEval
    | pred Γ t₁ h ih =>
      right; cases ih (by rfl)
       -- t₁이 값인 경우
      case _ ht₁ =>
        apply canonical_forms_nat at h
        obtain ⟨n, h⟩ := h ht₁; rw [h]
        exists (Tm.const (n - 1)); apply_rules using ExtStlcEval
      case _ ht₁ =>
        obtain ⟨t₁', ht₁⟩ := ht₁
        exists <{pred t₁'}>; apply_rules using ExtStlcEval
    | mult Γ t₁ t₂ h₁ h₂ ih₁ ih₂ =>
      right; cases ih₁ (by rfl)
      -- t₁이 값인 경우
      case _ ht₁ =>
        cases ih₂ (by rfl)
        -- t₂가 값인 경우
        case _ ht₂ =>
          apply canonical_forms_nat at h₁
          apply canonical_forms_nat at h₂
          let ⟨n₁, h₁⟩ := h₁ ht₁
          let ⟨n₂, h₂⟩ := h₂ ht₂
          exists (Tm.const (n₁ * n₂)); simp [h₁, h₂]
          apply_rules using ExtStlcEval
        -- t₂가 값이 아닌 경우
        case _ ht₂ =>
          obtain ⟨t₂', ht₂⟩ := ht₂
          exists <{t₁ * t₂'}>; apply_rules using ExtStlcEval
      -- t₁이 값이 아닌 경우
      case _ ht₁ =>
        obtain ⟨t₁', ht₁⟩ := ht₁
        exists <{t₁' * t₂}>; apply_rules using ExtStlcEval
    | ite0 Γ t₁ t₂ t₃ τ h₁ h₂ h₃ ih₁ ih₂ ih₃ =>
      right; cases ih₁ (by rfl)
      -- t₁이 값인 경우
      case _ ht₁ =>
        apply canonical_forms_nat at h₁
        let ⟨n₁, h₁⟩ := h₁ ht₁
        rw [h₁]; cases n₁
        · exists t₂; apply_rules using ExtStlcEval
        · exists t₃; apply_rules using ExtStlcEval
      -- t₁이 값이 아닌 경우
      case _ ht₁ =>
        obtain ⟨t₁', ht₁⟩ := ht₁
        exists <{if0 t₁' then t₂ else t₃}>
        apply_rules using ExtStlcEval
    | sumInl Γ t₁ τ₁ τ₂ h ih =>
      cases ih (by rfl)
      -- t₁이 값인 경우
      case _ ht₁ =>
        left; apply_rules using ExtStlcEval
      -- t₁이 값이 아닌 경우
      case _ ht₁ =>
        obtain ⟨t₁', ht₁⟩ := ht₁
        right; exists <{inl τ₂ t₁'}>; apply_rules using ExtStlcEval
    | sumInr Γ t₂ τ₁ τ₂ h ih =>
      cases ih (by rfl)
      -- t₁이 값인 경우
      case _ ht₁ =>
        left; apply_rules using ExtStlcEval
      -- t₁이 값이 아닌 경우
      case _ ht₁ =>
        obtain ⟨t₂', ht₁⟩ := ht₁
        right; exists <{inr τ₁ t₂'}>; apply_rules using ExtStlcEval
    | sumCase Γ x₁ x₂ τ₁ τ₂ τ₃ t t₁ t₂ h₁ h₂ h₃ ih₁ ih₂ ih₃ =>
      right; cases ih₁ (by rfl)
      -- t₁이 값인 경우
      case _ ht =>
        apply canonical_forms_sum at h₁
        obtain ⟨v, hv, hl | hr⟩ := h₁ ht
        · rw [hl]; exists <{ [x₁ := v] t₁ }>
          apply_rules using ExtStlcEval
        · rw [hr]; exists <{ [x₂ := v] t₂ }>
          apply_rules using ExtStlcEval
      -- t₁이 값이 아닌 경우
      case _ ht =>
        obtain ⟨t', ht⟩ := ht
        exists <{case t' of inl x₁ => t₁ | inr x₂ => t₂}>
        apply_rules using ExtStlcEval
    | listCons Γ t₁ t₂ τ₁ h₁ h₂ ih₁ ih₂ =>
      cases ih₁ (by rfl)
      -- t₁이 값인 경우
      case _ ht₁ =>
        cases ih₂ (by rfl)
        -- t₂가 값인 경우
        case _ ht₂ =>
          left; apply_rules using ExtStlcEval
        -- t₂가 값이 아닌 경우
        case _ ht₂ =>
          obtain ⟨t₂', ht₂⟩ := ht₂
          right; exists <{t₁ :: t₂'}>; apply_rules using ExtStlcEval
      -- t₁이 값이 아닌 경우
      case _ ht₁ =>
        obtain ⟨t₁', ht₁⟩ := ht₁
        right; exists <{t₁' :: t₂}>; apply_rules using ExtStlcEval
    | listCase Γ t₁ t₂ t₃ x₁ x₂ τ₁ τ₂ h₁ h₂ h₃ ih₁ ih₂ ih₃ =>
        right; cases ih₁ (by rfl)
        -- t₁이 값인 경우
        case _ ht =>
          apply canonical_forms_list at h₁
          obtain hnil | ⟨v₁, v₂, hv₁, hv₂, h⟩ := h₁ ht
          · rw [hnil]; exists t₂; apply_rules using ExtStlcEval
          · rw [h]; exists <{ [x₂ := v₂] [x₁ := v₁] t₃ }>; apply_rules using ExtStlcEval
        -- t₁이 값이 아닌 경우
        case _ ht =>
          obtain ⟨t', ht⟩ := ht
          exists <{case t' of nil => t₂ | x₁ :: x₂ => t₃}>; apply_rules using ExtStlcEval
    -- 증명을 완성하세요
    --  여기를 채우세요
```
],
  "progress": [
자동화의 힘 덕분에, 약화의 증명은 원래 STLC의 증명과 똑같습니다.

```lean
theorem weakening {Γ Γ' : Context} {t : Tm} {τ : Ty}
    (hi : Γ ⊆ Γ')
    (ht : <{ Γ ⊢ t ⦂ τ }>) :
    <{ Γ' ⊢ t ⦂ τ }> := by
  induction ht generalizing Γ' with
    (apply_rules [PartialMap.update_subset] using ExtStlcTyping)
```

```lean
theorem weakening_empty {Γ : Context} {t : Tm} {τ : Ty}
    (ht : <{ ∅ ⊢ t ⦂ τ }>) :
    <{ Γ ⊢ t ⦂ τ }> := by
  apply weakening (Γ := ∅)
  · intros x b contra
    contradiction
  · assumption
```

#exercise(stars: 2, name: "STLCExtended.substitution_preserves_typing")[
`substitution_preserves_typing`의 증명을 완성하세요.

```lean
theorem substitution_preserves_typing (Γ : Context) (x : String)
    (τ₁ : Ty) (t v : Tm) (τ : Ty)
    (ht : <{ x ↦ τ₁ ; Γ ⊢ t ⦂ τ }>)
    (hv : <{ ∅ ⊢ v ⦂ τ₁ }>) :
    <{ Γ ⊢ [x := v] t ⦂ τ }> := by
  sorry
```
]

#exercise(stars: 3, name: "STLCExtended.preservation")[
`preservation`의 증명을 완성하세요.

```lean
theorem preservation (t t' : Tm) (τ : Ty)
    (ht : <{ ∅ ⊢ t ⦂ τ }>)
    (he : t ⟶ t') :
    <{ ∅ ⊢ t' ⦂ τ }> := by

    generalize heq : (∅ : Context) = Γ at ht
    induction ht generalizing t' with (subst_vars; first
      -- `t`가 한 단계 진행하지 않는 목표들을 처리함
      | inversion he <;> constructor <;> simp_all; done
      | try (inversion he; apply_rules using ExtStlcTyping; done))
    | app Γ τ₁ τ₂ t₁ t₂ h₁ h₂ ih₁ ih₂ =>
      inversion he with (try (constructor <;> apply_rules; done))
      | appAbs _ h =>
          apply substitution_preserves_typing (τ₁:=τ₂)
          · inversion h₁; assumption
          · simp_all
    | ite0 Γ t₁ t₂ t₃ τ h₁ h₂ h₃ ih₁ ih₂ ih₃ =>
      inversion he <;> first
      | constructor <;> simp_all
      | simp_all
    | sumCase Γ x₁ x₂ τ₁ τ₂ τ₃ t t₁ t₂ h₁ h₂ h₃ ih₁ ih₂ ih₃ =>
      inversion he with
      | sumCase => constructor <;> apply_rules
      | sumCaseInl =>
        apply substitution_preserves_typing (τ₁:=τ₁)
        assumption
        inversion h₁; trivial
      | sumCaseInr =>
        apply substitution_preserves_typing (τ₁:=τ₂)
        assumption
        inversion h₁; trivial
    | listCase Γ t₁ t₂ t₃ x₁ x₂ τ₁ τ₂ h₁ h₂ h₃ ih₁ ih₂ ih₃ =>
      inversion he with
      | listCase₁ => constructor <;> apply_rules
      | listCaseNil => trivial
      | listCaseCons =>
        apply substitution_preserves_typing (τ₁:= <{[ τ₁ ]}>)
        apply substitution_preserves_typing (τ₁:=τ₁)
        assumption
        inversion h₁; trivial
        inversion h₁; trivial
    -- 증명을 완성하세요...
    --  여기를 채우세요
```
]

```lean
end StlcExtended
```
],
)

#morestlc(..side(ids, parts, tokens: tokens))

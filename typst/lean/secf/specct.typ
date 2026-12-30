// SpecCT: 암호학적 상수 시간과 추측 상수 시간: 이 판의 몫. 본문은 /common/secf/specct.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/secf/specct.typ": specct
#show: chapter

#let ids = (
  "SpecCT": <secf-SpecCT>,
  "암호학적 상수 시간": <secf-SpecCT--1>,
  "상수 시간 조건식 추가와 식 리팩터링": <secf-SpecCT--1-1>,
  "배열 추가": <secf-SpecCT--1-2>,
  "관측을 기록하도록 의미론 계측하기": <secf-SpecCT--1-3>,
  "상수 시간 보안의 정의": <secf-SpecCT--1-4>,
  "CF 보안은 만족하지만 CCT 보안은 만족하지 않는 프로그램의 예": <secf-SpecCT--1-5>,
  "암호학적 상수 시간 프로그래밍을 위한 타입 시스템": <secf-SpecCT--1-6>,
  "CCT 타입 검사기": <secf-SpecCT--1-7>,
  "비간섭성 보조정리": <secf-SpecCT--1-8>,
  "정리: 타이핑에 의한 암호학적 상수 시간 보안": <secf-SpecCT--1-9>,
  "연습문제: CCT 위반 고치기": <secf-SpecCT--1-10>,
  "연습문제: 나눗셈(상수 시간이 아닌 연산) 추가하기": <secf-SpecCT--1-11>,
  "추측 상수 시간": <secf-SpecCT--2>,
  "CCT 프로그램도 추측 실행에서는 안전하지 않을 수 있다": <secf-SpecCT--2-1>,
  "추측 의미론": <secf-SpecCT--2-2>,
  "추측 의미론의 구조적 성질": <secf-SpecCT--2-3>,
  "추측 상수 시간 보안의 정의": <secf-SpecCT--2-4>,
  "선택적 SLH 변환": <secf-SpecCT--2-5>,
  "sel_slh의 보안을 증명하는 핵심 아이디어: 이상적 의미론 사용하기": <secf-SpecCT--2-6>,
  "이상적 의미론의 정의": <secf-SpecCT--2-7>,
  "이상적 의미론은 추측 상수 시간을 강제한다": <secf-SpecCT--2-8>,
  "이상적 의미론에서 추측 의미론으로 가는 컴파일러로서 sel_slh의 정확성": <secf-SpecCT--2-9>,
  "선택적 SLH의 추측 상수 시간 보안": <secf-SpecCT--2-10>,
  "이 선택적 SLH 형식화는 이미 연구 수준입니다": <secf-SpecCT--2-11>,
  "추측 의미론을 위한 모나드 인터프리터 (선택 사항; 설명 없음)": <secf-SpecCT--3>,
  "개별 명령어를 위한 보조 함수": <secf-SpecCT--3-1>,
  "실제 추측 인터프리터": <secf-SpecCT--3-2>,
  "인터프리터의 건전성": <secf-SpecCT--3-3>,
  "다시 예제가 추측 상수 시간이 아님을 보이기": <secf-SpecCT--3-4>,
  "secf-Bib-Kocher-et_al_2019": <secf-Bib-Kocher-et_al_2019>,
  "secf-Bib-Barthe-et_al_2019": <secf-Bib-Barthe-et_al_2019>,
  "StaticIFC": <secf-StaticIFC>,
  "Noninterference": <secf-Noninterference>,
  "secf-Bib-Jasmin": <secf-Bib-Jasmin>,
  "secf-Bib-Shivakumar-et_al_2022": <secf-Bib-Shivakumar-et_al_2022>,
  "secf-Bib-Shivakumar-et_al_2023b": <secf-Bib-Shivakumar-et_al_2023b>,
  "secf-Bib-Shivakumar-et_al_2023a": <secf-Bib-Shivakumar-et_al_2023a>,
  "secf-Bib-Carruth-2018": <secf-Bib-Carruth-2018>,
  "secf-Bib-Zhang-et_al_2023": <secf-Bib-Zhang-et_al_2023>,
  "secf-Bib-Baumann-et_al_2025": <secf-Bib-Baumann-et_al_2025>,
  "secf-Bib-Baumann-et_al_2026": <secf-Bib-Baumann-et_al_2026>,
)

#let tokens = (
  "binop": (body: [`Binop`], batchim: true),
  "nat": (body: [`Nat`], batchim: true),
  "while be do c end": (body: [`while (be) {c}`], batchim: false),
  "cct_insecure_load": (body: [`cctInsecureLoad`], batchim: false),
  "cct_insecure_store": (body: [`cctInsecureStore`], batchim: false),
  "cct_fixed_load": (body: [`cctFixedLoad`], batchim: false),
  "l₁ =? l₂": (body: [`l₁ == l₂`], batchim: false),
  "label_eqb_eq": (body: [`Label.eqb_eq`], batchim: false),
  "label_eqb_neq": (body: [`Label.eqb_neq`], batchim: false),
  "pub_equiv": (body: [`PubEquiv`], batchim: false),
  "cct_secure": (body: [`CctSecure`], batchim: false),
  "cct_well_typed": (body: [`CctWellTyped`], batchim: false),
  "cf_well_typed": (body: [`CfWellTyped`], batchim: false),
  "CCT_ALoad": (body: [`CctWellTyped.aLoad`], batchim: false),
  "CCT_AStore": (body: [`CctWellTyped.aStore`], batchim: false),
  "cteval": (body: [`CtEval`], batchim: true, rieul: true),
  "spec_eval": (body: [`SpecEval`], batchim: true, rieul: true),
  "Spec_While": (body: [`SpecEval.whileDo`], batchim: false),
  "spec_ct_secure": (body: [`SpecCtSecure`], batchim: false),
  "spec_insecure_store_then_load": (body: [`specInsecureStoreThenLoad`], batchim: false),
  "spec_insecure_prog_2": (body: [`specInsecureProg2`], batchim: false),
  "sel_slh": (body: [`selSlh`], batchim: false),
  "x := e₁ div e₂": (body: [`x := e₁ / e₂`], batchim: false),
  "OBranch": (body: [`.branch`], batchim: false),
  "OALoad": (body: [`.aLoad`], batchim: false),
  "OAStore": (body: [`.aStore`], batchim: false),
  "ODiv": (body: [`.div`], batchim: false),
  "DStep": (body: [`.step`], batchim: true),
  "DForce": (body: [`.force`], batchim: false),
  "DLoad": (body: [`.load`], batchim: false),
  "DLoad a' i'": (body: [`.load a' i'`], batchim: true),
  "DLoad AS 3": (body: [`.load AS 3`], batchim: true),
  "DStore AP 0": (body: [`.store AP 0`], batchim: true),
  "[DForce; DLoad AS 0; DStep]": (body: [`[.force, .load AS 0, .step]`], batchim: true),
  "[DForce; DStore AP 0; DStep; DStep]": (body: [`[.force, .store AP 0, .step, .step]`], batchim: true),
  "[OBranch false; OALoad AP 3; OBranch true]": (body: [`[.branch false, .aLoad AP 3, .branch true]`], batchim: false),
  "[OBranch false; OALoad AP 3; OBranch false]": (body: [`[.branch false, .aLoad AP 3, .branch false]`], batchim: false),
  "if Y < 3": (body: [`if (Y < 3)`], batchim: true),
  "if X ≤ 5": (body: [`if (X ≤ 5)`], batchim: false),
  "com": (body: [`Com`], batchim: true),
  "com → dirs → Prop": (body: [`Com → Dirs → Prop`], batchim: true),
  "lia": (body: [`omega`], batchim: false),
  "msf !-> s msf; s'": (body: [`msf →ₜ s[msf] ; s'`], batchim: true),
  "s msf = (if b then 1 else 0)": (body: [`s[msf] = (if b then 1 else 0)`], batchim: true),
  "Compute": (body: [`#eval`], batchim: true, rieul: true),
)

#let parts = (
  // SpecCT
  "invert": ```lean
namespace SECF.SpecCT

open scoped MyGetElem
```,
  // 암호학적 상수 시간
  "암호학적 상수 시간 1": code-role("display")[```lean
if (Wsecret) { ... 느린 계산 ... } else { skip }
```],
  "암호학적 상수 시간 2": code-role("display")[```lean
Vsecret <- AP[Wsecret]
```],
  "암호학적 상수 시간 3": code-role("display")[```lean
Usecret := Vsecret / Wsecret
```],
  "암호학적 상수 시간 4": code-role("display")[```lean
Vsecret <- AP[Wsecret]
```],
  // 상수 시간 조건식 추가와 식 리팩터링
  "상수 시간 조건식 추가와 식 리팩터링 1": [
산술식과 불리언 식의 정의를 상호 귀납적으로 만드는 일을 피하기 위해, 불리언 식을 아예 없애고 산술식으로 인코딩합니다. `Nat`으로 `Bool`을 인코딩하는 방식은 C와 비슷하여, 0은 거짓을, 0이 아닌 값은 참을 뜻합니다.
],
  "binop": ```lean
inductive Binop where
  | plus | minus | mult | eq | le | and | impl
```,
  "상수 시간 조건식 추가와 식 리팩터링 2": [
`Binop`의 의미론은 `Nat` 위에서 직접 정의합니다. 참을 다른 방식으로 표현하는 것(0이 아닌 임의의 수)도 허용하도록 주의를 기울입니다.
],
  "not_zero": ```lean
def notZero (n : Nat) : Bool := !(n == 0)
def boolToNat (b : Bool) : Nat := if b then 1 else 0

def evalBinop (o : Binop) (n₁ n₂ : Nat) : Nat :=
  match o with
  | .plus => n₁ + n₂
  | .minus => n₁ - n₂
  | .mult => n₁ * n₂
  | .eq => boolToNat (n₁ == n₂)
  | .le => boolToNat (decide (n₁ ≤ n₂))
  | .and => boolToNat (notZero n₁ && notZero n₂)
  | .impl => boolToNat (!(notZero n₁) || notZero n₂)

inductive Exp where
  | num (n : Nat)
  | id (x : Ident)
  | bin (o : Binop) (e₁ e₂ : Exp) -- <--- 리팩터링됨
  | ctIf (b : Exp) (e₁ e₂ : Exp) -- <--- 새로 추가
```,
  "APlus": ```lean
def Exp.plus : Exp → Exp → Exp := .bin .plus
def Exp.minus : Exp → Exp → Exp := .bin .minus
def Exp.mult : Exp → Exp → Exp := .bin .mult
def Exp.tru : Exp := .num 1
def Exp.fls : Exp := .num 0
def Exp.and : Exp → Exp → Exp := .bin .and
def Exp.impl : Exp → Exp → Exp := .bin .impl
def Exp.not (b : Exp) : Exp := .impl b .fls
def Exp.or (e₁ e₂ : Exp) : Exp := .impl (.not e₁) e₂
def Exp.eq : Exp → Exp → Exp := .bin .eq
def Exp.neq (e₁ e₂ : Exp) : Exp := .not (.eq e₁ e₂)
def Exp.le : Exp → Exp → Exp := .bin .le
def Exp.gt (e₁ e₂ : Exp) : Exp := .not (.le e₁ e₂)
def Exp.lt (e₁ e₂ : Exp) : Exp := .gt e₂ e₁
```,
  "상수 시간 조건식 추가와 식 리팩터링 3": [
식에 사용하는 표기법은 `exp {…}`로 감싸 쓴다는 점과 새로 추가된 `be ? e₁ : e₂` 표기법을 빼면 Imp와 같습니다. 명령은 `com {…}`로 감싸 쓰고, 그 안에서 `~`를 붙이면 Lean 항을 그대로 끼워 넣을 수 있습니다.
],
  "U": [
```lean
abbrev U : Ident := "U"
abbrev V : Ident := "V"
abbrev W : Ident := "W"
abbrev X : Ident := "X"
abbrev Y : Ident := "Y"
abbrev Z : Ident := "Z"
abbrev AP : Ident := "AP"
abbrev AS : Ident := "AS"

instance : Coe Ident Exp := ⟨Exp.id⟩
instance : Coe Nat Exp := ⟨Exp.num⟩

declare_syntax_cat ct_exp

scoped syntax:max num : ct_exp
scoped syntax:max ident : ct_exp
scoped syntax:65 ct_exp:65 " + " ct_exp:66 : ct_exp
scoped syntax:65 ct_exp:65 " - " ct_exp:66 : ct_exp
scoped syntax:70 ct_exp:70 " * " ct_exp:71 : ct_exp
scoped syntax:50 ct_exp:51 " ≤ " ct_exp:51 : ct_exp
scoped syntax:50 ct_exp:51 " > " ct_exp:51 : ct_exp
scoped syntax:50 ct_exp:51 " < " ct_exp:51 : ct_exp
scoped syntax:50 ct_exp:51 " = " ct_exp:51 : ct_exp
scoped syntax:50 ct_exp:51 " ≠ " ct_exp:51 : ct_exp
scoped syntax:35 ct_exp:35 " ∧ " ct_exp:36 : ct_exp
scoped syntax:max "¬ " ct_exp:40 : ct_exp
scoped syntax:20 ct_exp:21 " ? " ct_exp:21 " : " ct_exp:21 : ct_exp -- <--- 새로 추가
scoped syntax:max "(" ct_exp ")" : ct_exp
scoped syntax:max "~" term:max : ct_exp

scoped syntax:80 "exp " "{" ct_exp "}" : term

open Lean Imp.Elab in
scoped macro_rules
  | `(exp { $e }) => do
    let stx ← match e with
      | `(ct_exp| $n:num) => ``(Exp.num $n)
      | `(ct_exp| true) => ``(Exp.tru)
      | `(ct_exp| false) => ``(Exp.fls)
      | `(ct_exp| $x:ident) =>
          match classifyIdent? x with
          | some (.object, name) =>
              let nameLit : Term := ⟨Syntax.mkStrLit name⟩
              ``(Exp.id $nameLit)
          | some (.metavar, _) => ``(($x : Exp))
          | none => Macro.throwErrorAt x "invalid bare identifier"
      | `(ct_exp| $a + $b) => ``(Exp.plus (exp {$a}) (exp {$b}))
      | `(ct_exp| $a - $b) => ``(Exp.minus (exp {$a}) (exp {$b}))
      | `(ct_exp| $a * $b) => ``(Exp.mult (exp {$a}) (exp {$b}))
      | `(ct_exp| $a ≤ $b) => ``(Exp.le (exp {$a}) (exp {$b}))
      | `(ct_exp| $a > $b) => ``(Exp.gt (exp {$a}) (exp {$b}))
      | `(ct_exp| $a < $b) => ``(Exp.lt (exp {$a}) (exp {$b}))
      | `(ct_exp| $a = $b) => ``(Exp.eq (exp {$a}) (exp {$b}))
      | `(ct_exp| $a ≠ $b) => ``(Exp.neq (exp {$a}) (exp {$b}))
      | `(ct_exp| $a ∧ $b) => ``(Exp.and (exp {$a}) (exp {$b}))
      | `(ct_exp| ¬ $a) => ``(Exp.not (exp {$a}))
      | `(ct_exp| $b ? $e₁ : $e₂) =>
        ``(Exp.ctIf (exp {$b}) (exp {$e₁}) (exp {$e₂}))
      | `(ct_exp| ($a)) => ``(exp {$a})
      | `(ct_exp| ~$t) => ``(($t : Exp))
      | _ => Macro.throwUnsupported
    return withSourceInfoOf e stx
```

```lean
namespace Delab
open Lean PrettyPrinter Delaborator SubExpr Parenthesizer Imp.Elab

@[category_parenthesizer ct_exp]
def ct_exp.parenthesizer : CategoryParenthesizer := fun prec => do
  maybeParenthesize `ct_exp true wrapParens prec <|
    parenthesizeCategoryCore `ct_exp prec
where
  wrapParens (stx : Syntax) : Syntax := Unhygienic.run do
    let stxInfo := SourceInfo.fromRef stx
    let stx := stx.setInfo .none
    let pstx ← `(ct_exp| ($(⟨stx⟩)))
    return pstx.raw.setInfo stxInfo

-- 항이 `exp { ... }` 식이면 그 안의 식을 꺼내고, 아니면 `~`로 감쌉니다
def getExp (stx : Term) : TSyntax `ct_exp :=
  withSourceInfoOf (canonical := false) stx <| Unhygienic.run do
    match stx with
    | `(exp { $e:ct_exp }) => return e
    | `($id:ident) =>
        match classifyIdent? id with
        | some (.metavar, _) => `(ct_exp| $id:ident)
        | _ => `(ct_exp| ~$stx)
    | _ => `(ct_exp| ~$stx)

@[app_unexpander Exp.num]
def unexpandNum : Unexpander
  | `($_ $n:num) => `(exp { $n:num })
  | _ => throw ()

@[app_unexpander Exp.id]
def unexpandId : Unexpander
  | `($_ $s:str) => do
      let id := mkObjectIdentFrom s.raw s.getString
      match classifyIdent? id with
      | some (.object, _) => `(exp { $id:ident })
      | _ => throw ()
  | `($_ $x:ident) => `(exp { $x:ident })
  | _ => throw ()

@[app_unexpander Exp.tru]
def unexpandTru : Unexpander
  | _ => `(exp { $(mkIdent `true):ident })

@[app_unexpander Exp.fls]
def unexpandFls : Unexpander
  | _ => `(exp { $(mkIdent `false):ident })

@[app_unexpander Exp.plus]
def unexpandPlus : Unexpander
  | `($_ $a $b) => `(exp { $(getExp a) + $(getExp b) })
  | _ => throw ()

@[app_unexpander Exp.minus]
def unexpandMinus : Unexpander
  | `($_ $a $b) => `(exp { $(getExp a) - $(getExp b) })
  | _ => throw ()

@[app_unexpander Exp.mult]
def unexpandMult : Unexpander
  | `($_ $a $b) => `(exp { $(getExp a) * $(getExp b) })
  | _ => throw ()

@[app_unexpander Exp.le]
def unexpandLe : Unexpander
  | `($_ $a $b) => `(exp { $(getExp a) ≤ $(getExp b) })
  | _ => throw ()

@[app_unexpander Exp.gt]
def unexpandGt : Unexpander
  | `($_ $a $b) => `(exp { $(getExp a) > $(getExp b) })
  | _ => throw ()

@[app_unexpander Exp.lt]
def unexpandLt : Unexpander
  | `($_ $a $b) => `(exp { $(getExp a) < $(getExp b) })
  | _ => throw ()

@[app_unexpander Exp.eq]
def unexpandEq : Unexpander
  | `($_ $a $b) => `(exp { $(getExp a) = $(getExp b) })
  | _ => throw ()

@[app_unexpander Exp.neq]
def unexpandNeq : Unexpander
  | `($_ $a $b) => `(exp { $(getExp a) ≠ $(getExp b) })
  | _ => throw ()

@[app_unexpander Exp.and]
def unexpandAnd : Unexpander
  | `($_ $a $b) => `(exp { $(getExp a) ∧ $(getExp b) })
  | _ => throw ()

@[app_unexpander Exp.not]
def unexpandNot : Unexpander
  | `($_ $a) => `(exp { ¬ $(getExp a) })
  | _ => throw ()

@[app_unexpander Exp.ctIf]
def unexpandCtIf : Unexpander
  | `($_ $b $e₁ $e₂) => `(exp { $(getExp b) ? $(getExp e₁) : $(getExp e₂) })
  | _ => throw ()

end Delab

#check exp { X + 1 }
#check exp { (Y < 3) ? X : 1 }
#check fun (be : Exp) (x : Ident) => exp { be ? x : 1 }
```

#output(severity: "information", ```
exp {X + 1} : Exp
```)

#output(severity: "information", ```
exp {Y < 3 ? X : 1} : Exp
```)

#output(severity: "information", ```
fun be x => exp {be ? x : 1} : Exp → Ident → Exp
```)
],
  // 배열 추가
  "com": [
```lean
inductive Com where
  | skip
  | asgn (x : Ident) (e : Exp)
  | seq (c₁ c₂ : Com)
  | cond (be : Exp) (c₁ c₂ : Com)
  | whileDo (be : Exp) (c : Com)
  | aLoad (x : Ident) (a : Ident) (i : Exp) -- <--- 새로 추가
  | aStore (a : Ident) (i : Exp) (e : Exp) -- <--- 새로 추가

declare_syntax_cat ct_com

scoped syntax:max ident : ct_com
scoped syntax:80 ct_com:11 Lean.Parser.semicolonOrLinebreak ppHardSpace ct_com:min :
  ct_com
scoped syntax:max ident ppHardSpace ":=" ppHardSpace ct_exp : ct_com
scoped syntax:max "if " "(" ct_exp ")" ppHardSpace "{" ct_com "}" ppHardSpace
  "else" ppHardSpace "{" ct_com "}" : ct_com
scoped syntax:max "while " "(" ct_exp ")" ppHardSpace "{" ct_com "}" : ct_com
scoped syntax:max ident " <- " ident "[" ct_exp "]" : ct_com -- <--- 새로 추가
scoped syntax:max ident "[" ct_exp "]" " <- " ct_exp : ct_com -- <--- 새로 추가
scoped syntax:max "(" ct_com ")" : ct_com
scoped syntax:max "~" term:max : ct_com

scoped syntax:80 "com " "{" ct_com "}" : term

open Lean Imp.Elab in
-- 대문자로 시작하는 이름은 변수나 배열의 이름(문자열)으로, 소문자로 시작하는
-- 이름은 Lean 항으로 읽습니다
def identTerm (x : Lean.Ident) : MacroM Term :=
  match classifyIdent? x with
  | some (.object, name) => pure ⟨Syntax.mkStrLit name⟩
  | some (.metavar, _) => pure x
  | none => Macro.throwErrorAt x "invalid bare identifier"

open Lean Imp.Elab in
scoped macro_rules
  | `(com { $c }) => do
    let stx ← match c with
      | `(ct_com| skip) => ``(Com.skip)
      | `(ct_com| $x:ident) => do elabMetavarOnlyIdent "command" (← ``(Com)) x
      | `(ct_com| $c₁ ; $c₂) => ``(Com.seq (com {$c₁}) (com {$c₂}))
      | `(ct_com| $x:ident := $e) => ``(Com.asgn $(← identTerm x) (exp {$e}))
      | `(ct_com| if ($b) {$c₁} else {$c₂}) =>
        ``(Com.cond (exp {$b}) (com {$c₁}) (com {$c₂}))
      | `(ct_com| while ($b) {$c}) => ``(Com.whileDo (exp {$b}) (com {$c}))
      | `(ct_com| $x:ident <- $a:ident[$i]) =>
        ``(Com.aLoad $(← identTerm x) $(← identTerm a) (exp {$i}))
      | `(ct_com| $a:ident[$i] <- $e) =>
        ``(Com.aStore $(← identTerm a) (exp {$i}) (exp {$e}))
      | `(ct_com| ($c)) => ``(com {$c})
      | `(ct_com| ~$t) => ``(($t : Com))
      | _ => Macro.throwUnsupported
    return withSourceInfoOf c stx
```

```lean
namespace Delab
open Lean PrettyPrinter Delaborator SubExpr Parenthesizer Imp.Elab

@[category_parenthesizer ct_com]
def ct_com.parenthesizer : CategoryParenthesizer := fun prec => do
  maybeParenthesize `ct_com true wrapParens prec <|
    parenthesizeCategoryCore `ct_com prec
where
  wrapParens (stx : Syntax) : Syntax := Unhygienic.run do
    let stxInfo := SourceInfo.fromRef stx
    let stx := stx.setInfo .none
    let pstx ← `(ct_com| ($(⟨stx⟩)))
    return pstx.raw.setInfo stxInfo

-- 항이 `com { ... }` 명령이면 그 안의 명령을 꺼내고, 아니면 `~`로 감쌉니다
def getCom (stx : Term) : TSyntax `ct_com :=
  withSourceInfoOf (canonical := false) stx <| Unhygienic.run do
    match stx with
    | `(com { $c:ct_com }) => return c
    | `($id:ident) =>
        match classifyIdent? id with
        | some (.metavar, _) => `(ct_com| $id:ident)
        | _ => `(ct_com| ~$stx)
    | _ => `(ct_com| ~$stx)

-- 변수나 배열의 이름(문자열 리터럴 또는 Lean 변수)을 식별자로 바꿉니다
def getName? (stx : Term) : Option Lean.Ident :=
  match stx with
  | `($s:str) =>
      let id := mkObjectIdentFrom s.raw s.getString
      match classifyIdent? id with
      | some (.object, _) => some id
      | _ => none
  | `($x:ident) =>
      match classifyIdent? x with
      | some (.metavar, _) => some x
      | _ => none
  | _ => none

@[app_unexpander Com.skip]
def unexpandSkip : Unexpander
  | _ => `(com { $(mkIdent `skip):ident })

@[app_unexpander Com.asgn]
def unexpandAsgn : Unexpander
  | `($_ $x $e) => do
      let some x := getName? x | throw ()
      `(com { $x:ident := $(getExp e) })
  | _ => throw ()

@[app_unexpander Com.seq]
def unexpandSeq : Unexpander
  | `($_ $a $b) =>
    match a with
    | `(com { $_ ; $_ }) =>
      -- 순차 구문은 오른쪽 결합이므로 `a`를 괄호로 감싸야 합니다
      `(com { ($(getCom a)) ; $(getCom b) })
    | _ =>
      `(com { $(getCom a) ; $(getCom b) })
  | _ => throw ()

@[app_unexpander Com.cond]
def unexpandCond : Unexpander
  | `($_ $b $c₁ $c₂) =>
    `(com { if ($(getExp b)) { $(getCom c₁) } else { $(getCom c₂) } })
  | _ => throw ()

@[app_unexpander Com.whileDo]
def unexpandWhileDo : Unexpander
  | `($_ $b $c) => `(com { while ($(getExp b)) { $(getCom c) } })
  | _ => throw ()

@[app_unexpander Com.aLoad]
def unexpandALoad : Unexpander
  | `($_ $x $a $i) => do
      let some x := getName? x | throw ()
      let some a := getName? a | throw ()
      `(com { $x:ident <- $a:ident[$(getExp i)] })
  | _ => throw ()

@[app_unexpander Com.aStore]
def unexpandAStore : Unexpander
  | `($_ $a $i $e) => do
      let some a := getName? a | throw ()
      `(com { $a:ident[$(getExp i)] <- $(getExp e) })
  | _ => throw ()

end Delab

#check com { V <- AP[W] }
#check com { AS[W] <- 42 }
#check com {
  if (Y < 3) {
    X <- AP[Y];
    if (X ≤ 5) { X := 5 } else { skip }
  } else { skip } }
```

#output(severity: "information", ```
com {V <- AP[W]} : Com
```)

#output(severity: "information", ```
com {AS[W] <- 42} : Com
```)

#output(severity: "information", ```
com {if (Y < 3) {X <- AP[Y]; if (X ≤ 5) {X := 5} else {skip}} else {skip}} : Com
```)

```lean
abbrev State := TotalMap Ident Nat
abbrev Mem := TotalMap Ident (List Nat) -- <--- 새로 추가

def Exp.eval (s : State) (e : Exp) : Nat :=
  match e with
  | .num n => n
  | .id x => s[x]
  | .bin o e₁ e₂ => evalBinop o (e₁.eval s) (e₂.eval s)
  | .ctIf b e₁ e₂ => if notZero (b.eval s) then e₁.eval s -- <--- 새로 추가
                     else e₂.eval s
```
],
  "not_zero_eval_S": ```lean
theorem not_zero_eval_S {b : Exp} {n : Nat} {s : State}
    (h : b.eval s = n + 1) : notZero (b.eval s) = true := by
  rw [h]
  rfl

theorem not_zero_eval_O {b : Exp} {s : State}
    (h : b.eval s = 0) : notZero (b.eval s) = false := by
  rw [h]
  rfl
```,
  "배열 추가 1": [
배열 로드에는 Lean 코어 라이브러리의 `List.getD` 함수를 사용합니다. 이 함수의 마지막 인자는 범위를 벗어난 접근에 대한 기본값입니다(우리의 의미론은 그런 접근을 막기 위해 검사를 수행하며, 기본값으로 `0`을 넘깁니다).
],
  "배열 추가 2": [
```lean
#check @List.getD
```

#output(severity: "information", ```
@List.getD : {α : Type u_1} → List α → Nat → α → α
```)
],
  "upd": ```lean
def upd (i : Nat) (ns : List Nat) (n : Nat) : List Nat :=
  match i, ns with
  | 0, _ :: ns' => n :: ns'
  | i' + 1, n' :: ns' => n' :: upd i' ns' n
  | _, [] => ns
```,
  "배열 추가 3": ```lean
scoped notation:max ns:max ".[" i "]" => List.getD ns i 0
scoped notation:max ns:max ".[" i " <- " n "]" => upd i ns n
```,
  // 관측을 기록하도록 의미론 계측하기
  "observation": ```lean
inductive Observation where
  | branch (b : Bool)
  | aLoad (a : Ident) (i : Nat)
  | aStore (a : Ident) (i : Nat)
  deriving Repr

abbrev Obs := List Observation
```,
  "관측을 기록하도록 의미론 계측하기 1": code-role("display")[```lean
⟨s, m⟩ =[ c ]=> ⟨s', m', os⟩
```],
  "관측을 기록하도록 의미론 계측하기 2": ```
------------------------------  (CtEval.skip)
⟨s, m⟩ =[ skip ]=> ⟨s, m, []⟩
```,
  "관측을 기록하도록 의미론 계측하기 3": ```
                e.eval s = n
-------------------------------------------  (CtEval.asgn)
⟨s, m⟩ =[ x := e ]=> ⟨(x →ₜ n ; s), m, []⟩
```,
  "관측을 기록하도록 의미론 계측하기 4": ```
      ⟨s, m⟩ =[ c₁ ]=> ⟨s', m', os₁⟩
    ⟨s', m'⟩ =[ c₂ ]=> ⟨s'', m'', os₂⟩
-------------------------------------------  (CtEval.seq)
⟨s, m⟩ =[ c₁; c₂ ]=> ⟨s'', m'', os₁ ++ os₂⟩
```,
  "관측을 기록하도록 의미론 계측하기 5": ```
⟨s, m⟩ =[ ~(if notZero (be.eval s) then c₁ else c₂) ]=> ⟨s', m', os₁⟩
----------------------------------------------------------------------  (CtEval.cond)
               ⟨s, m⟩ =[ if (be) {c₁} else {c₂} ]=>
          ⟨s', m', [.branch (notZero (be.eval s))] ++ os₁⟩
```,
  "관측을 기록하도록 의미론 계측하기 6": ```
⟨s, m⟩ =[ if (be) {c; while (be) {c}} else {skip} ]=> ⟨s', m', os⟩
-----------------------------------------------------------------  (CtEval.whileDo)
           ⟨s, m⟩ =[ while (be) {c} ]=> ⟨s', m', os⟩
```,
  "관측을 기록하도록 의미론 계측하기 7": ```
  ie.eval s = i       i < m[a].length
---------------------------------------  (CtEval.aLoad)
       ⟨s, m⟩ =[ x <- a[ie] ]=>
⟨(x →ₜ m[a].[i] ; s), m, [.aLoad a i]⟩
```,
  "관측을 기록하도록 의미론 계측하기 8": ```
e.eval s = n     ie.eval s = i    i < m[a].length
-------------------------------------------------  (CtEval.aStore)
             ⟨s, m⟩ =[ a[ie] <- e ]=>
   ⟨s, (a →ₜ m[a].[i <- n] ; m), [.aStore a i]⟩
```,
  "관측을 기록하도록 의미론 계측하기 9": [
- 전제의 명령 자리에 `~(if notZero (be.eval s) then c₁ else c₂)`처럼 Lean의 `if-then-else`를 끼워 넣어, `if` 규칙을 (Imp처럼 두 개가 아니라) 하나만 둡니다.
],
  "관측을 기록하도록 의미론 계측하기 10": code-role("display")[```lean
if (be) {c; while (be) {c}} else {skip}
```],
  "cteval": ```lean
scoped syntax:max "⟨" term ", " term "⟩" " =[ " ct_com:min " ]=> "
  "⟨" term ", " term ", " term "⟩" : term

section
set_option hygiene false in
local macro_rules
  | `(⟨$s, $m⟩ =[ $c:ct_com ]=> ⟨$s', $m', $os⟩) =>
    `(CtEval (com { $c }) $s $m $s' $m' $os)

inductive CtEval : Com → State → Mem → State → Mem → Obs → Prop where
  | skip {s : State} {m : Mem} :
      ⟨s, m⟩ =[ skip ]=> ⟨s, m, []⟩
  | asgn {s : State} {m : Mem} {e : Exp} {n : Nat} {x : Ident}
      (h : e.eval s = n) :
      ⟨s, m⟩ =[ x := e ]=> ⟨(x →ₜ n ; s), m, []⟩
  | seq {c₁ c₂ : Com} {s s' s'' : State} {m m' m'' : Mem} {os₁ os₂ : Obs}
      (h₁ : ⟨s, m⟩ =[ c₁ ]=> ⟨s', m', os₁⟩)
      (h₂ : ⟨s', m'⟩ =[ c₂ ]=> ⟨s'', m'', os₂⟩) :
      ⟨s, m⟩ =[ c₁; c₂ ]=> ⟨s'', m'', os₁ ++ os₂⟩
  | cond {s s' : State} {m m' : Mem} {be : Exp} {c₁ c₂ : Com} {os₁ : Obs}
      -- 요령: if 규칙을 하나만 둠
      (h : ⟨s, m⟩ =[ ~(if notZero (be.eval s) then c₁ else c₂) ]=> ⟨s', m', os₁⟩) :
      ⟨s, m⟩ =[ if (be) {c₁} else {c₂} ]=>
        ⟨s', m', [.branch (notZero (be.eval s))] ++ os₁⟩
  | whileDo {be : Exp} {s s' : State} {m m' : Mem} {os : Obs} {c : Com}
      -- 요령: 루프를 펼쳐서 while 규칙을 하나만 둠
      (h : ⟨s, m⟩ =[ if (be) {c; while (be) {c}} else {skip} ]=> ⟨s', m', os⟩) :
      ⟨s, m⟩ =[ while (be) {c} ]=> ⟨s', m', os⟩
  | aLoad {s : State} {m : Mem} {x a : Ident} {ie : Exp} {i : Nat}
      (hi : ie.eval s = i) (hlt : i < m[a].length) :
      ⟨s, m⟩ =[ x <- a[ie] ]=> ⟨(x →ₜ m[a].[i] ; s), m, [.aLoad a i]⟩
  | aStore {s : State} {m : Mem} {a : Ident} {ie : Exp} {i : Nat} {e : Exp}
      {n : Nat}
      (hn : e.eval s = n) (hi : ie.eval s = i) (hlt : i < m[a].length) :
      ⟨s, m⟩ =[ a[ie] <- e ]=> ⟨s, (a →ₜ m[a].[i <- n] ; m), [.aStore a i]⟩
end

scoped macro_rules
  | `(⟨$s, $m⟩ =[ $c:ct_com ]=> ⟨$s', $m', $os⟩) =>
    ``(CtEval (com { $c }) $s $m $s' $m' $os)

namespace Delab
open Lean PrettyPrinter

@[app_unexpander CtEval]
def unexpandCtEval : Unexpander
  | `($_ $c $s $m $s' $m' $os) =>
    `(⟨$s, $m⟩ =[ $(getCom c) ]=> ⟨$s', $m', $os⟩)
  | _ => throw ()

end Delab
```,
  // 상수 시간 보안의 정의
  "label": ```lean
-- `public`은 Lean의 키워드이므로 생성자 이름을 «public»으로 감싸야 합니다.
-- 이 장에서는 이 생성자를 `.public`(또는 `Label.public`)이라고 씁니다.
inductive Label where
  | «public»
  | secret

abbrev LabelMap := TotalMap Ident Label

def Label.eqb (l₁ l₂ : Label) : Bool :=
  match l₁, l₂ with
  | .public, .public | .secret, .secret => true
  | _, _ => false

instance : BEq Label where
  beq := Label.eqb

theorem Label.eqb_refl {l : Label} : (l == l) = true := by
  cases l <;> rfl

theorem Label.eqb_eq {l₁ l₂ : Label} :
    (l₁ == l₂) = true ↔ l₁ = l₂ := by
  cases l₁ <;> cases l₂ <;> constructor <;> intro h <;> first | rfl | cases h

theorem Label.eqb_spec (l₁ l₂ : Label) :
    (l₁ == l₂).Reflects (l₁ = l₂) := by
  apply Bool.Reflects.of_imp <;> rw [Label.eqb_eq] <;> exact id

theorem Label.eqb_neq {l₁ l₂ : Label} :
    (l₁ == l₂) = false ↔ l₁ ≠ l₂ := by
  rw [← Bool.not_eq_true, Label.eqb_eq]

instance : LawfulBEq Label where
  rfl := Label.eqb_refl
  eq_of_beq := Label.eqb_eq.mp

def PubEquiv (L : LabelMap) {α : Type} (s₁ s₂ : TotalMap Ident α) : Prop :=
  ∀ x : Ident, L[x] = .public → s₁[x] = s₂[x]

theorem pub_equiv_refl {α : Type} (L : LabelMap) (s : TotalMap Ident α) :
    PubEquiv L s s := by
  intro x _
  rfl

theorem pub_equiv_sym {α : Type} {L : LabelMap} {s₁ s₂ : TotalMap Ident α}
    (h : PubEquiv L s₁ s₂) : PubEquiv L s₂ s₁ := by
  intro x px
  rw [h x px]

theorem pub_equiv_trans {α : Type} {L : LabelMap}
    {s₁ s₂ s₃ : TotalMap Ident α}
    (h₁₂ : PubEquiv L s₁ s₂) (h₂₃ : PubEquiv L s₂ s₃) :
    PubEquiv L s₁ s₃ := by
  intro x px
  rw [h₁₂ x px, h₂₃ x px]

theorem pub_equiv_update_secret {α : Type} {L : LabelMap}
    {s₁ s₂ : TotalMap Ident α} {x : Ident} {e₁ e₂ : α}
    (h : PubEquiv L s₁ s₂) (hx : L[x] = .secret) :
    PubEquiv L (x →ₜ e₁ ; s₁) (x →ₜ e₂ ; s₂) := by
  intro y hy
  by_cases hxy : x = y
  · subst hxy
    rw [hx] at hy
    cases hy
  · rw [TotalMap.update_neq hxy, TotalMap.update_neq hxy]
    exact h y hy

theorem pub_equiv_update_public {α : Type} {L : LabelMap}
    {s₁ s₂ : TotalMap Ident α} {x : Ident} {e₁ e₂ : α}
    (h : PubEquiv L s₁ s₂) (he : e₁ = e₂) :
    PubEquiv L (x →ₜ e₁ ; s₁) (x →ₜ e₂ ; s₂) := by
  intro y hy
  by_cases hxy : x = y
  · subst hxy
    rw [TotalMap.update_eq, TotalMap.update_eq]
    exact he
  · rw [TotalMap.update_neq hxy, TotalMap.update_neq hxy]
    exact h y hy
```,
  "cct_secure": ```lean
def CctSecure (L LA : LabelMap) (c : Com) : Prop :=
  ∀ (s₁ s₂ : State) (m₁ m₂ : Mem) (s₁' s₂' : State) (m₁' m₂' : Mem)
    (os₁ os₂ : Obs),
    PubEquiv L s₁ s₂ →
    PubEquiv LA m₁ m₂ →
    ⟨s₁, m₁⟩ =[ c ]=> ⟨s₁', m₁', os₁⟩ →
    ⟨s₂, m₂⟩ =[ c ]=> ⟨s₂', m₂', os₂⟩ →
    os₁ = os₂
```,
  // CF 보안은 만족하지만 CCT 보안은 만족하지 않는 프로그램의 예
  "cct_insecure_load": ```lean
def cctInsecureLoad : Com := com { V <- AP[W] }
```,
  "LXYZpub": ```lean
-- `⟨fun _ => .secret⟩`는 모든 이름을 `.secret`으로 보내는 맵입니다
def LXYZpub : LabelMap :=
  (X →ₜ .public ; Y →ₜ .public ; Z →ₜ .public ; ⟨fun _ => .secret⟩)

def LAPpub : LabelMap :=
  (AP →ₜ .public ; ⟨fun _ => .secret⟩)
```,
  "LXYZpub_public": ```lean
theorem LXYZpub_public {x : Ident} (h : LXYZpub[x] = .public) :
    x = X ∨ x = Y ∨ x = Z := by
  unfold LXYZpub at h
  by_cases hX : x = X
  · exact .inl hX
  rw [TotalMap.update_neq (Ne.symm hX)] at h
  by_cases hY : x = Y
  · exact .inr (.inl hY)
  rw [TotalMap.update_neq (Ne.symm hY)] at h
  by_cases hZ : x = Z
  · exact .inr (.inr hZ)
  rw [TotalMap.update_neq (Ne.symm hZ)] at h
  cases h

theorem LAPpub_public {a : Ident} (h : LAPpub[a] = .public) : a = AP := by
  unfold LAPpub at h
  by_cases ha : a = AP
  · exact ha
  rw [TotalMap.update_neq (Ne.symm ha)] at h
  cases h

theorem LXYZpubXYZ {x : Ident} (h : x = X ∨ x = Y ∨ x = Z) :
    LXYZpub[x] = .public := by
  rcases h with h | h | h <;> subst h <;> rfl
```,
  "cct_insecure_load_is_not_cct_secure": ```lean
theorem cct_insecure_load_is_not_cct_secure :
    ¬ CctSecure LXYZpub LAPpub cctInsecureLoad := by
  unfold CctSecure cctInsecureLoad
  intro hsec
  have contra : [Observation.aLoad AP 1] = [.aLoad AP 2] := by
    apply hsec (W →ₜ 1) (W →ₜ 2) (AP →ₜ [1, 2, 3]) (AP →ₜ [1, 2, 3])
    · -- 공개 변수가 동치임
      apply pub_equiv_update_secret
      · apply pub_equiv_refl
      · rfl
    · -- 공개 배열이 동치임
      apply pub_equiv_refl
    · exact .aLoad rfl (by decide)
    · exact .aLoad rfl (by decide)
  cases contra
```,
  "연습문제 cct_insecure_store_is_not_cct_secure": body => exercise(stars: 2, name: "cct_insecure_store_is_not_cct_secure", body),
  "cct_insecure_store": ```lean
def cctInsecureStore : Com := com { AS[W] <- 42 }

theorem cct_insecure_store_is_not_cct_secure :
    ¬ CctSecure LXYZpub LAPpub cctInsecureStore := by
  sorry
```,
  // 암호학적 상수 시간 프로그래밍을 위한 타입 시스템
  "암호학적 상수 시간 프로그래밍을 위한 타입 시스템 1": ```
  L ⊢ be ∈ l   L ⊢ e₁ ∈ l₁    L ⊢ e₂ ∈ l₂
--------------------------------------------  (ExpHasLabel.ctIf)
L ⊢ exp {be ? e₁ : e₂} ∈ join l (join l₁ l₂)
```,
  "암호학적 상수 시간 프로그래밍을 위한 타입 시스템 2": ```
--------------------  (ExpHasLabel.num)
L ⊢ .num n ∈ .public
```,
  "암호학적 상수 시간 프로그래밍을 위한 타입 시스템 3": ```
----------------  (ExpHasLabel.id)
L ⊢ .id X ∈ L[X]
```,
  "암호학적 상수 시간 프로그래밍을 위한 타입 시스템 4": ```
  L ⊢ e₁ ∈ l₁      L ⊢ e₂ ∈ l₂
-----------------------------  (ExpHasLabel.bin)
L ⊢ .bin o e₁ e₂ ∈ join l₁ l₂
```,
  "join": ```lean
def join (l₁ l₂ : Label) : Label :=
  match l₁ with
  | .public => l₂
  | .secret => .secret

theorem join_public {l₁ l₂ : Label} (h : join l₁ l₂ = .public) :
    l₁ = .public ∧ l₂ = .public := by
  cases l₁ <;> cases l₂ <;> first | exact ⟨rfl, rfl⟩ | cases h

theorem join_public_l {l : Label} : join .public l = l := by
  rfl

def canFlow (l₁ l₂ : Label) : Bool :=
  match l₁, l₂ with
  | .secret, .public => false
  | _, _ => true

theorem can_flow_secret_l {l : Label} (h : canFlow .secret l = true) :
    l = .secret := by
  cases l
  · cases h
  · rfl

theorem can_flow_true_iff {l₁ l₂ : Label} :
    canFlow l₁ l₂ = true ↔ l₁ = .public ∨ l₂ = .secret := by
  constructor
  · intro h
    cases l₁
    · left
      rfl
    · right
      cases l₂
      · cases h
      · rfl
  · rintro (h | h) <;> subst h
    · rfl
    · cases l₁ <;> rfl
```,
  "exp_has_label": ```lean
section
set_option hygiene false in
local notation:40 L:41 " ⊢ " e:51 " ∈ " l:51 => ExpHasLabel L e l

inductive ExpHasLabel (L : LabelMap) : Exp → Label → Prop where
  | num {n : Nat} :
      L ⊢ .num n ∈ .public
  | id {x : Ident} :
      L ⊢ .id x ∈ L[x]
  | bin {o : Binop} {e₁ e₂ : Exp} {l₁ l₂ : Label}
      (h₁ : L ⊢ e₁ ∈ l₁) (h₂ : L ⊢ e₂ ∈ l₂) :
      L ⊢ .bin o e₁ e₂ ∈ join l₁ l₂
  | ctIf {be e₁ e₂ : Exp} {l l₁ l₂ : Label}
      (h : L ⊢ be ∈ l) (h₁ : L ⊢ e₁ ∈ l₁) (h₂ : L ⊢ e₂ ∈ l₂) :
      L ⊢ exp {be ? e₁ : e₂} ∈ join l (join l₁ l₂)
end

scoped notation:40 L:41 " ⊢ " e:51 " ∈ " l:51 => ExpHasLabel L e l
```,
  "noninterferent_exp": ```lean
theorem noninterferent_exp {L : LabelMap} {s₁ s₂ : State} {e : Exp}
    (heq : PubEquiv L s₁ s₂) (ht : L ⊢ e ∈ .public) :
    e.eval s₁ = e.eval s₂ := by
  generalize hl : Label.public = l at ht
  induction ht with
  | num => rfl
  | id =>
    apply heq
    exact hl.symm
  | bin _ _ ih₁ ih₂ =>
    obtain ⟨hp₁, hp₂⟩ := join_public hl.symm
    simp only [Exp.eval]
    rw [ih₁ hp₁.symm, ih₂ hp₂.symm]
  | ctIf _ _ _ ih ih₁ ih₂ =>
    obtain ⟨hp, hp'⟩ := join_public hl.symm
    obtain ⟨hp₁, hp₂⟩ := join_public hp'
    simp only [Exp.eval]
    rw [ih hp.symm, ih₁ hp₁.symm, ih₂ hp₂.symm]
```,
  "암호학적 상수 시간 프로그래밍을 위한 타입 시스템 5": ```
-----------------  (CctWellTyped.skip)
L ;; LA ⊢ct- skip
```,
  "암호학적 상수 시간 프로그래밍을 위한 타입 시스템 6": ```
L ⊢ e ∈ l    canFlow l L[X] = true
----------------------------------  (CctWellTyped.asgn)
       L ;; LA ⊢ct- X := e
```,
  "암호학적 상수 시간 프로그래밍을 위한 타입 시스템 7": ```
L ;; LA ⊢ct- c₁    L ;; LA ⊢ct- c₂
----------------------------------  (CctWellTyped.seq)
       L ;; LA ⊢ct- c₁; c₂
```,
  "암호학적 상수 시간 프로그래밍을 위한 타입 시스템 8": ```
L ⊢ be ∈ .public    L ;; LA ⊢ct- c₁    L ;; LA ⊢ct- c₂
------------------------------------------------------  (CctWellTyped.cond)
         L ;; LA ⊢ct- if (be) {c₁} else {c₂}
```,
  "암호학적 상수 시간 프로그래밍을 위한 타입 시스템 9": ```
L ⊢ be ∈ .public    L ;; LA ⊢ct- c
----------------------------------  (CctWellTyped.whileDo)
    L ;; LA ⊢ct- while (be) {c}
```,
  "암호학적 상수 시간 프로그래밍을 위한 타입 시스템 10": ```
L ⊢ i ∈ .public   canFlow LA[a] L[x] = true
-------------------------------------------  (CctWellTyped.aLoad)
          L ;; LA ⊢ct- x <- a[i]
```,
  "암호학적 상수 시간 프로그래밍을 위한 타입 시스템 11": ```
L ⊢ i ∈ .public   L ⊢ e ∈ l   canFlow l LA[a] = true
----------------------------------------------------  (CctWellTyped.aStore)
              L ;; LA ⊢ct- a[i] <- e
```,
  "cct_well_typed": ```lean
section
set_option hygiene false in
local notation:40 L:41 " ;; " LA:41 " ⊢ct- " c:41 => CctWellTyped L LA c

inductive CctWellTyped (L LA : LabelMap) : Com → Prop where
  | skip :
      L ;; LA ⊢ct- com {skip}
  | asgn {x : Ident} {e : Exp} {l : Label}
      (he : L ⊢ e ∈ l) (hflow : canFlow l L[x] = true) :
      L ;; LA ⊢ct- com {x := e}
  | seq {c₁ c₂ : Com}
      (h₁ : L ;; LA ⊢ct- c₁) (h₂ : L ;; LA ⊢ct- c₂) :
      L ;; LA ⊢ct- com {c₁; c₂}
  | cond {b : Exp} {c₁ c₂ : Com}
      (hb : L ⊢ b ∈ .public) (h₁ : L ;; LA ⊢ct- c₁) (h₂ : L ;; LA ⊢ct- c₂) :
      L ;; LA ⊢ct- com {if (b) {c₁} else {c₂}}
  | whileDo {b : Exp} {c₁ : Com}
      (hb : L ⊢ b ∈ .public) (h₁ : L ;; LA ⊢ct- c₁) :
      L ;; LA ⊢ct- com {while (b) {c₁}}
  | aLoad {x a : Ident} {i : Exp}
      (hi : L ⊢ i ∈ .public) (hflow : canFlow LA[a] L[x] = true) :
      L ;; LA ⊢ct- com {x <- a[i]}
  | aStore {a : Ident} {i e : Exp} {l : Label}
      (hi : L ⊢ i ∈ .public) (he : L ⊢ e ∈ l)
      (hflow : canFlow l LA[a] = true) :
      L ;; LA ⊢ct- com {a[i] <- e}
end

scoped notation:40 L:41 " ;; " LA:41 " ⊢ct- " c:41 => CctWellTyped L LA c
```,
  // CCT 타입 검사기
  "label_of_exp": ```lean
def labelOfExp (L : LabelMap) (e : Exp) : Label :=
  match e with
  | .num _ => .public
  | .id x => L[x]
  | .bin _ e₁ e₂ => join (labelOfExp L e₁) (labelOfExp L e₂)
  | exp {be ? e₁ : e₂} =>
    join (labelOfExp L be) (join (labelOfExp L e₁) (labelOfExp L e₂))

theorem label_of_exp_sound (L : LabelMap) (e : Exp) :
    L ⊢ e ∈ labelOfExp L e := by
  induction e <;> constructor <;> assumption

theorem label_of_exp_unique {L : LabelMap} {e : Exp} {l : Label}
    (h : L ⊢ e ∈ l) : l = labelOfExp L e := by
  induction h with
  | num | id => rfl
  | bin _ _ ih₁ ih₂ =>
    rw [ih₁, ih₂]
    rfl
  | ctIf _ _ _ ih ih₁ ih₂ =>
    rw [ih, ih₁, ih₂]
    rfl
```,
  "cct_typechecker": ```lean
def cctTypechecker (L LA : LabelMap) (c : Com) : Bool :=
  match c with
  | com {skip} => true
  | com {x := e} => canFlow (labelOfExp L e) L[x]
  | com {c₁; c₂} => cctTypechecker L LA c₁ && cctTypechecker L LA c₂
  | com {if (b) {c₁} else {c₂}} =>
    (labelOfExp L b == .public) &&
    cctTypechecker L LA c₁ && cctTypechecker L LA c₂
  | com {while (b) {c₁}} =>
    (labelOfExp L b == .public) && cctTypechecker L LA c₁
  | com {x <- a[i]} =>
    (labelOfExp L i == .public) && canFlow LA[a] L[x]
  | com {a[i] <- e} =>
    (labelOfExp L i == .public) && canFlow (labelOfExp L e) LA[a]

theorem cct_typechecker_sound {L LA : LabelMap} {c : Com}
    (h : cctTypechecker L LA c = true) : L ;; LA ⊢ct- c := by
  induction c with
  | skip => exact .skip
  | asgn x e =>
    simp only [cctTypechecker] at h
    exact .asgn (label_of_exp_sound L e) h
  | seq c₁ c₂ ih₁ ih₂ =>
    simp only [cctTypechecker, Bool.and_eq_true] at h
    exact .seq (ih₁ h.1) (ih₂ h.2)
  | cond b c₁ c₂ ih₁ ih₂ =>
    simp only [cctTypechecker, Bool.and_eq_true, Label.eqb_eq] at h
    obtain ⟨⟨hb, h₁⟩, h₂⟩ := h
    refine .cond ?_ (ih₁ h₁) (ih₂ h₂)
    rw [← hb]
    apply label_of_exp_sound
  | whileDo b c₁ ih =>
    simp only [cctTypechecker, Bool.and_eq_true, Label.eqb_eq] at h
    obtain ⟨hb, h₁⟩ := h
    refine .whileDo ?_ (ih h₁)
    rw [← hb]
    apply label_of_exp_sound
  | aLoad x a i =>
    simp only [cctTypechecker, Bool.and_eq_true, Label.eqb_eq] at h
    obtain ⟨hi, hflow⟩ := h
    refine .aLoad ?_ hflow
    rw [← hi]
    apply label_of_exp_sound
  | aStore a i e =>
    simp only [cctTypechecker, Bool.and_eq_true, Label.eqb_eq] at h
    obtain ⟨hi, hflow⟩ := h
    refine .aStore ?_ (label_of_exp_sound L e) hflow
    rw [← hi]
    apply label_of_exp_sound

theorem cct_typechecker_complete {L LA : LabelMap} {c : Com}
    (h : cctTypechecker L LA c = false) : ¬ (L ;; LA ⊢ct- c) := by
  intro hc
  induction hc with
  | skip => cases h
  | asgn he hflow =>
    simp only [cctTypechecker] at h
    rw [← label_of_exp_unique he, hflow] at h
    cases h
  | seq _ _ ih₁ ih₂ =>
    simp only [cctTypechecker, Bool.and_eq_false_iff] at h
    rcases h with h | h
    · exact ih₁ h
    · exact ih₂ h
  | cond hb _ _ ih₁ ih₂ =>
    simp only [cctTypechecker, Bool.and_eq_false_iff, Label.eqb_neq] at h
    rcases h with (h | h) | h
    · exact h (label_of_exp_unique hb).symm
    · exact ih₁ h
    · exact ih₂ h
  | whileDo hb _ ih =>
    simp only [cctTypechecker, Bool.and_eq_false_iff, Label.eqb_neq] at h
    rcases h with h | h
    · exact h (label_of_exp_unique hb).symm
    · exact ih h
  | aLoad hi hflow =>
    simp only [cctTypechecker, Bool.and_eq_false_iff, Label.eqb_neq] at h
    rcases h with h | h
    · exact h (label_of_exp_unique hi).symm
    · rw [hflow] at h
      cases h
  | aStore hi he hflow =>
    simp only [cctTypechecker, Bool.and_eq_false_iff, Label.eqb_neq] at h
    rcases h with h | h
    · exact h (label_of_exp_unique hi).symm
    · rw [← label_of_exp_unique he, hflow] at h
      cases h
```,
  "cct_insecure_load_ill_typed": [
```lean
#print LXYZpub
#print cctInsecureLoad
#print cctInsecureStore
```

#output(severity: "information", ```
def SECF.SpecCT.LXYZpub : LabelMap :=
X →ₜ Label.public ; Y →ₜ Label.public ; Z →ₜ Label.public ; { inner := fun x => Label.secret }
```)

#output(severity: "information", ```
def SECF.SpecCT.cctInsecureLoad : Com :=
com {V <- AP[W]}
```)

#output(severity: "information", ```
def SECF.SpecCT.cctInsecureStore : Com :=
com {AS[W] <- 42}
```)

```lean
theorem cct_insecure_load_ill_typed :
    ¬ (LXYZpub ;; LAPpub ⊢ct- cctInsecureLoad) := by
  apply cct_typechecker_complete
  rfl

theorem cct_insecure_store_ill_typed :
    ¬ (LXYZpub ;; LAPpub ⊢ct- cctInsecureStore) := by
  apply cct_typechecker_complete
  rfl
```
],
  // 비간섭성 보조정리
  "cct_well_typed_noninterferent": ```lean
theorem cct_well_typed_noninterferent {L LA : LabelMap} {c : Com}
    {s₁ s₂ s₁' s₂' : State} {m₁ m₂ m₁' m₂' : Mem} {os₁ os₂ : Obs}
    (hwt : L ;; LA ⊢ct- c)
    (heq : PubEquiv L s₁ s₂) (haeq : PubEquiv LA m₁ m₂)
    (heval₁ : ⟨s₁, m₁⟩ =[ c ]=> ⟨s₁', m₁', os₁⟩)
    (heval₂ : ⟨s₂, m₂⟩ =[ c ]=> ⟨s₂', m₂', os₂⟩) :
    PubEquiv L s₁' s₂' ∧ PubEquiv LA m₁' m₂' := by
  induction heval₁ generalizing s₂ m₂ s₂' m₂' os₂ with
  -- 대부분의 경우는 `CfWellTyped`의 경우와 비슷합니다
  | skip =>
    cases heval₂
    exact ⟨heq, haeq⟩
  | asgn h₁ =>
    cases heval₂ with | asgn h₂ =>
    cases hwt with | @asgn _ _ l he hflow =>
    refine ⟨?_, haeq⟩
    subst h₁ h₂
    cases l with
    | «public» =>
      rw [noninterferent_exp heq he]
      exact pub_equiv_update_public heq rfl
    | secret =>
      exact pub_equiv_update_secret heq (can_flow_secret_l hflow)
  | seq _ _ ih₁ ih₂ =>
    cases heval₂ with | seq h₁ h₂ =>
    cases hwt with | seq hwt₁ hwt₂ =>
    obtain ⟨heq', haeq'⟩ := ih₁ hwt₁ heq haeq h₁
    exact ih₂ hwt₂ heq' haeq' h₂
  | @cond s _ _ _ be c₁ c₂ _ _ ih =>
    cases heval₂ with | cond h₂ =>
    cases hwt with | cond hb hwt₁ hwt₂ =>
    rw [← noninterferent_exp heq hb] at h₂
    apply ih _ heq haeq h₂
    split
    · exact hwt₁
    · exact hwt₂
  | whileDo _ ih =>
    cases heval₂ with | whileDo h₂ =>
    cases hwt with | whileDo hb hwt₁ =>
    exact ih (.cond hb (.seq hwt₁ (.whileDo hb hwt₁)) .skip) heq haeq h₂
  | @aLoad _ m _ a _ _ hi _ =>
    -- 새로 추가된 경우: 배열 로드
    cases heval₂ with | aLoad hi₂ _ =>
    cases hwt with | aLoad hip hflow =>
    refine ⟨?_, haeq⟩
    subst hi hi₂
    rw [noninterferent_exp heq hip]
    cases hLA : LA[a] with
    | «public» =>
      apply pub_equiv_update_public heq
      rw [haeq a hLA]
    | secret =>
      rw [hLA] at hflow
      exact pub_equiv_update_secret heq (can_flow_secret_l hflow)
  | @aStore _ m a _ _ _ _ hn hi _ =>
    -- 새로 추가된 경우: 배열 저장
    cases heval₂ with | aStore hn₂ hi₂ _ =>
    cases hwt with | @aStore _ _ _ l hip he hflow =>
    refine ⟨heq, ?_⟩
    subst hn hn₂ hi hi₂
    cases hLA : LA[a] with
    | «public» =>
      rw [haeq a hLA]
      cases l with
      | «public» =>
        apply pub_equiv_update_public haeq
        rw [noninterferent_exp heq hip, noninterferent_exp heq he]
      | secret =>
        rw [hLA] at hflow
        cases hflow
    | secret =>
      exact pub_equiv_update_secret haeq hLA
```,
  // 정리: 타이핑에 의한 암호학적 상수 시간 보안
  "cct_well_typed_secure": [
```lean
#print CctSecure
```

#output(severity: "information", ```
def SECF.SpecCT.CctSecure : LabelMap → LabelMap → Com → Prop :=
fun L LA c =>
  ∀ (s₁ s₂ : State) (m₁ m₂ : Mem) (s₁' s₂' : State) (m₁' m₂' : Mem) (os₁ os₂ : Obs),
    PubEquiv L s₁ s₂ →
      PubEquiv LA m₁ m₂ → ⟨s₁, m₁⟩ =[ c ]=> ⟨s₁', m₁', os₁⟩ → ⟨s₂, m₂⟩ =[ c ]=> ⟨s₂', m₂', os₂⟩ → os₁ = os₂
```)

```lean
theorem cct_well_typed_secure {L LA : LabelMap} {c : Com}
    (hwt : L ;; LA ⊢ct- c) : CctSecure L LA c := by
  unfold CctSecure
  intro s₁ s₂ m₁ m₂ s₁' s₂' m₁' m₂' os₁ os₂ heq haeq heval₁ heval₂
  induction heval₁ generalizing s₂ m₂ s₂' m₂' os₂ with
  | skip =>
    cases heval₂
    rfl
  | asgn =>
    cases heval₂
    rfl
  | seq h₁ _ ih₁ ih₂ =>
    cases heval₂ with | seq h₁' h₂' =>
    cases hwt with | seq hwt₁ hwt₂ =>
    obtain ⟨heq', haeq'⟩ :=
      cct_well_typed_noninterferent hwt₁ heq haeq h₁ h₁'
    rw [ih₁ hwt₁ _ _ _ _ _ heq haeq h₁', ih₂ hwt₂ _ _ _ _ _ heq' haeq' h₂']
  | @cond s _ _ _ be c₁ c₂ _ _ ih =>
    cases heval₂ with | cond h₂ =>
    cases hwt with | cond hb hwt₁ hwt₂ =>
    rw [← noninterferent_exp heq hb] at h₂ ⊢
    rw [ih _ _ _ _ _ _ heq haeq h₂]
    split
    · exact hwt₁
    · exact hwt₂
  | whileDo _ ih =>
    cases heval₂ with | whileDo h₂ =>
    cases hwt with | whileDo hb hwt₁ =>
    exact ih (.cond hb (.seq hwt₁ (.whileDo hb hwt₁)) .skip) _ _ _ _ _ heq haeq h₂
  | aLoad hi _ =>
    -- 새로 추가된 경우: 배열 로드
    cases heval₂ with | aLoad hi₂ _ =>
    cases hwt with | aLoad hip _ =>
    rw [← hi, ← hi₂, noninterferent_exp heq hip]
  | aStore _ hi _ =>
    -- 새로 추가된 경우: 배열 저장
    cases heval₂ with | aStore _ hi₂ _ =>
    cases hwt with | aStore hip _ _ =>
    rw [← hi, ← hi₂, noninterferent_exp heq hip]
```
],
  "정리: 타이핑에 의한 암호학적 상수 시간 보안 1": [
대부분의 증명 경우는 #link(<secf-StaticIFC>)[StaticIFC]에 있는 `CfWellTyped`의 보안 증명과 비슷합니다. 특히 두 증명 모두 순차 경우를 증명할 때 비간섭성 정리(여기서는 `cct_well_typed_noninterferent`)를 사용합니다.
],
  // 연습문제: CCT 위반 고치기
  "cct_insecure_branch": ```lean
def cctInsecureBranch : Com := com { if (W = 0) {V := 42} else {skip} }
```,
  "cct_insecure_branch_ill_typed": ```lean
theorem cct_insecure_branch_ill_typed :
    ¬ (LXYZpub ;; LAPpub ⊢ct- cctInsecureBranch) := by
  apply cct_typechecker_complete
  rfl
```,
  "연습문제 fixing_cct_insecure_branch": body => exercise(stars: 3, name: "fixing_cct_insecure_branch", body),
  "cct_fixed_branch": ```lean
def cctFixedBranch : Com :=
  sorry
```,
  "cct_fixed_branch_well_typed": ```lean
theorem cct_fixed_branch_well_typed :
    cctTypechecker LXYZpub LAPpub cctFixedBranch = true := by
  sorry
```,
  "cct_fixed_branch_secure": ```lean
theorem cct_fixed_branch_secure :
    CctSecure LXYZpub LAPpub cctFixedBranch := by
  apply cct_well_typed_secure
  apply cct_typechecker_sound
  apply cct_fixed_branch_well_typed
```,
  "cct_fixed_branch_equiv": ```lean
theorem cct_fixed_branch_equiv {s s' : State} {m m' : Mem} {os : Obs}
    (heval : ⟨s, m⟩ =[ cctInsecureBranch ]=> ⟨s', m', os⟩) :
    ∃ os', ⟨s, m⟩ =[ cctFixedBranch ]=> ⟨s', m', os'⟩ := by
  sorry
```,
  "cct_fixed_branch_spec": ```lean
theorem cct_fixed_branch_spec :
    cctTypechecker LXYZpub LAPpub cctFixedBranch = true ∧
    (∀ (s : State) (m : Mem) (s' : State) (m' : Mem) (os : Obs),
      ⟨s, m⟩ =[ cctInsecureBranch ]=> ⟨s', m', os⟩ →
      ∃ os', ⟨s, m⟩ =[ cctFixedBranch ]=> ⟨s', m', os'⟩) := by
  constructor
  · exact cct_fixed_branch_well_typed
  · intro s m s' m' os heval
    exact cct_fixed_branch_equiv heval
```,
  "연습문제 fixing_cct_insecure_load": body => exercise(stars: 4, name: "fixing_cct_insecure_load", level: "advanced", body),
  "연습문제: CCT 위반 고치기 1": [
```lean
#print cctInsecureLoad
```

#output(severity: "information", ```
def SECF.SpecCT.cctInsecureLoad : Com :=
com {V <- AP[W]}
```)
],
  "cct_fixed_load": ```lean
def cctFixedLoad : Com :=
  sorry
```,
  "cct_fixed_load_well_typed": ```lean
theorem cct_fixed_load_well_typed :
    cctTypechecker LXYZpub LAPpub cctFixedLoad = true := by
  sorry
```,
  "연습문제: CCT 위반 고치기 2": [
- 먼저 `cctInsecureLoad`의 평가에 `cases`를 적용하여 역전하세요. 그러면 무엇보다도 비밀 인덱스 `s[W]`가 배열의 범위 안에 있다는 것을 알 수 있습니다.
- 구체적인 변수에 대한 상태 조회와 갱신은 `simp +decide`로 계산하면 됩니다. `TotalMap.update_eq`와 `TotalMap.update_neq`가 simp 보조정리로 등록되어 있고, `+decide`가 서로 다른 변수 이름을 가려 줍니다. 식의 값을 계산하려면 `Exp.eval`처럼 필요한 정의를 함께 넘기세요.
- 마지막으로 비밀 인덱스 `s[W]`의 가능한 값에 대해 경우 분석을 하세요. 이 값은 범위 안에 있으므로 `0` 아니면 `1`뿐입니다.
],
  "cct_fixed_load_correct": ```lean
theorem cct_fixed_load_correct {s s' : State} {m : Mem} {a₀ a₁ : Nat}
    {os : Obs} (hm : m[AP] = [a₀, a₁])
    (heval : ⟨s, m⟩ =[ cctInsecureLoad ]=> ⟨s', m, os⟩) :
    ∃ s'' os', ⟨s, m⟩ =[ cctFixedLoad ]=> ⟨s'', m, os'⟩ ∧ s''[V] = s'[V] := by
  sorry
```,
  "cct_fixed_load_spec": ```lean
theorem cct_fixed_load_spec :
    cctTypechecker LXYZpub LAPpub cctFixedLoad = true ∧
    (∀ (s : State) (m : Mem) (a₀ a₁ : Nat) (s' : State) (os : Obs),
      m[AP] = [a₀, a₁] →
      ⟨s, m⟩ =[ cctInsecureLoad ]=> ⟨s', m, os⟩ →
      ∃ s'' os', ⟨s, m⟩ =[ cctFixedLoad ]=> ⟨s'', m, os'⟩ ∧
        s''[V] = s'[V]) := by
  constructor
  · exact cct_fixed_load_well_typed
  · intro s m a₀ a₁ s' os hm heval
    exact cct_fixed_load_correct hm heval
```,
  "연습문제 fixing_cct_insecure_store": body => exercise(stars: 4, name: "fixing_cct_insecure_store", level: "advanced", optional: true, body),
  "연습문제: CCT 위반 고치기 3": [
```lean
#print cctInsecureStore
```

#output(severity: "information", ```
def SECF.SpecCT.cctInsecureStore : Com :=
com {AS[W] <- 42}
```)
],
  "cct_fixed_store": ```lean
def cctFixedStore : Com :=
  sorry
```,
  "cct_fixed_store_well_typed": ```lean
theorem cct_fixed_store_well_typed :
    cctTypechecker LXYZpub LAPpub cctFixedStore = true := by
  sorry
```,
  "cct_fixed_store_correct": ```lean
theorem cct_fixed_store_correct {s s' : State} {m m' : Mem} {a₀ a₁ : Nat}
    {os : Obs} (hm : m[AS] = [a₀, a₁])
    (heval : ⟨s, m⟩ =[ cctInsecureStore ]=> ⟨s', m', os⟩) :
    ∃ s'' m'' os', ⟨s, m⟩ =[ cctFixedStore ]=> ⟨s'', m'', os'⟩ ∧
      m''[AS] = m'[AS] := by
  sorry
```,
  // 연습문제: 나눗셈(상수 시간이 아닌 연산) 추가하기
  "연습문제: 나눗셈(상수 시간이 아닌 연산) 추가하기 1": ```lean
namespace Div

inductive Com where
  | skip
  | asgn (x : Ident) (e : Exp)
  | seq (c₁ c₂ : Com)
  | cond (be : Exp) (c₁ c₂ : Com)
  | whileDo (be : Exp) (c : Com)
  | aLoad (x : Ident) (a : Ident) (i : Exp)
  | aStore (a : Ident) (i : Exp) (e : Exp)
  | div (x : Ident) (e₁ e₂ : Exp) -- <--- 새로 추가
```,
  "연습문제: 나눗셈(상수 시간이 아닌 연산) 추가하기 2": ```lean
open Lean Imp.Elab in
scoped macro_rules
  | `(com { $c }) => do
    let stx ← match c with
      | `(ct_com| skip) => ``(Com.skip)
      | `(ct_com| $x:ident) => do elabMetavarOnlyIdent "command" (← ``(Com)) x
      | `(ct_com| $c₁ ; $c₂) => ``(Com.seq (com {$c₁}) (com {$c₂}))
      | `(ct_com| $x:ident := $e) => ``(Com.asgn $(← identTerm x) (exp {$e}))
      | `(ct_com| if ($b) {$c₁} else {$c₂}) =>
        ``(Com.cond (exp {$b}) (com {$c₁}) (com {$c₂}))
      | `(ct_com| while ($b) {$c}) => ``(Com.whileDo (exp {$b}) (com {$c}))
      | `(ct_com| $x:ident <- $a:ident[$i]) =>
        ``(Com.aLoad $(← identTerm x) $(← identTerm a) (exp {$i}))
      | `(ct_com| $a:ident[$i] <- $e) =>
        ``(Com.aStore $(← identTerm a) (exp {$i}) (exp {$e}))
      | `(ct_com| ($c)) => ``(com {$c})
      | `(ct_com| ~$t) => ``(($t : Com))
      | _ => Macro.throwUnsupported
    return withSourceInfoOf c stx

attribute [app_unexpander Com.skip] Delab.unexpandSkip
attribute [app_unexpander Com.asgn] Delab.unexpandAsgn
attribute [app_unexpander Com.seq] Delab.unexpandSeq
attribute [app_unexpander Com.cond] Delab.unexpandCond
attribute [app_unexpander Com.whileDo] Delab.unexpandWhileDo
attribute [app_unexpander Com.aLoad] Delab.unexpandALoad
attribute [app_unexpander Com.aStore] Delab.unexpandAStore
```,
  "obs": ```lean
scoped syntax:max ident ppHardSpace ":=" ppHardSpace ct_exp " / " ct_exp :
  ct_com -- <--- 새로 추가

open Lean Imp.Elab in
scoped macro_rules
  | `(com { $x:ident := $e₁ / $e₂ }) => do
    ``(Com.div $(← identTerm x) (exp {$e₁}) (exp {$e₂}))

open Lean PrettyPrinter in
@[app_unexpander Com.div]
def unexpandDiv : Unexpander
  | `($_ $x $e₁ $e₂) => do
      let some x := Delab.getName? x | throw ()
      `(com { $x:ident := $(Delab.getExp e₁) / $(Delab.getExp e₂) })
  | _ => throw ()

inductive Observation where
  | branch (b : Bool)
  | aLoad (a : Ident) (i : Nat)
  | aStore (a : Ident) (i : Nat)
  | div (n₁ n₂ : Nat) -- <--- 새로 추가

abbrev Obs := List Observation
```,
  "연습문제: 나눗셈(상수 시간이 아닌 연산) 추가하기 3": ```
              e₁.eval s = n₁     e₂.eval s = n₂
-----------------------------------------------------------------  (CtEval.div)
⟨s, m⟩ =[ x := e₁ / e₂ ]=> ⟨(x →ₜ n₁ / n₂ ; s), m, [.div n₁ n₂]⟩
```,
  "연습문제: 나눗셈(상수 시간이 아닌 연산) 추가하기 4": ```lean
section
set_option hygiene false in
local macro_rules
  | `(⟨$s, $m⟩ =[ $c:ct_com ]=> ⟨$s', $m', $os⟩) =>
    `(CtEval (com { $c }) $s $m $s' $m' $os)

inductive CtEval : Com → State → Mem → State → Mem → Obs → Prop where
  | skip {s : State} {m : Mem} :
      ⟨s, m⟩ =[ skip ]=> ⟨s, m, []⟩
  | asgn {s : State} {m : Mem} {e : Exp} {n : Nat} {x : Ident}
      (h : e.eval s = n) :
      ⟨s, m⟩ =[ x := e ]=> ⟨(x →ₜ n ; s), m, []⟩
  | seq {c₁ c₂ : Com} {s s' s'' : State} {m m' m'' : Mem} {os₁ os₂ : Obs}
      (h₁ : ⟨s, m⟩ =[ c₁ ]=> ⟨s', m', os₁⟩)
      (h₂ : ⟨s', m'⟩ =[ c₂ ]=> ⟨s'', m'', os₂⟩) :
      ⟨s, m⟩ =[ c₁; c₂ ]=> ⟨s'', m'', os₁ ++ os₂⟩
  | cond {s s' : State} {m m' : Mem} {be : Exp} {c₁ c₂ : Com} {os₁ : Obs}
      (h : ⟨s, m⟩ =[ ~(if notZero (be.eval s) then c₁ else c₂) ]=> ⟨s', m', os₁⟩) :
      ⟨s, m⟩ =[ if (be) {c₁} else {c₂} ]=>
        ⟨s', m', [.branch (notZero (be.eval s))] ++ os₁⟩
  | whileDo {be : Exp} {s s' : State} {m m' : Mem} {os : Obs} {c : Com}
      (h : ⟨s, m⟩ =[ if (be) {c; while (be) {c}} else {skip} ]=> ⟨s', m', os⟩) :
      ⟨s, m⟩ =[ while (be) {c} ]=> ⟨s', m', os⟩
  | aLoad {s : State} {m : Mem} {x a : Ident} {ie : Exp} {i : Nat}
      (hi : ie.eval s = i) (hlt : i < m[a].length) :
      ⟨s, m⟩ =[ x <- a[ie] ]=> ⟨(x →ₜ m[a].[i] ; s), m, [.aLoad a i]⟩
  | aStore {s : State} {m : Mem} {a : Ident} {ie : Exp} {i : Nat} {e : Exp}
      {n : Nat}
      (hn : e.eval s = n) (hi : ie.eval s = i) (hlt : i < m[a].length) :
      ⟨s, m⟩ =[ a[ie] <- e ]=> ⟨s, (a →ₜ m[a].[i <- n] ; m), [.aStore a i]⟩
  | div {s : State} {m : Mem} {e₁ : Exp} {n₁ : Nat} {e₂ : Exp} {n₂ : Nat}
      {x : Ident} -- <--- 새로 추가
      (h₁ : e₁.eval s = n₁) (h₂ : e₂.eval s = n₂) :
      ⟨s, m⟩ =[ x := e₁ / e₂ ]=> ⟨(x →ₜ n₁ / n₂ ; s), m, [.div n₁ n₂]⟩
end

scoped macro_rules
  | `(⟨$s, $m⟩ =[ $c:ct_com ]=> ⟨$s', $m', $os⟩) =>
    ``(CtEval (com { $c }) $s $m $s' $m' $os)

attribute [app_unexpander CtEval] Delab.unexpandCtEval
```,
  "연습문제 cct_well_typed_div": body => exercise(stars: 1, name: "Div.CctWellTyped", manual: true, body),
  "manual_grade_for_cct_well_typed_div": ```lean
section
set_option hygiene false in
local macro_rules
  | `($L ;; $LA ⊢ct- $c) => `(CctWellTyped $L $LA $c)

inductive CctWellTyped (L LA : LabelMap) : Com → Prop where
  | skip :
      L ;; LA ⊢ct- com {skip}
  | asgn {x : Ident} {e : Exp} {l : Label}
      (he : L ⊢ e ∈ l) (hflow : canFlow l L[x] = true) :
      L ;; LA ⊢ct- com {x := e}
  | seq {c₁ c₂ : Com}
      (h₁ : L ;; LA ⊢ct- c₁) (h₂ : L ;; LA ⊢ct- c₂) :
      L ;; LA ⊢ct- com {c₁; c₂}
  | cond {b : Exp} {c₁ c₂ : Com}
      (hb : L ⊢ b ∈ .public) (h₁ : L ;; LA ⊢ct- c₁) (h₂ : L ;; LA ⊢ct- c₂) :
      L ;; LA ⊢ct- com {if (b) {c₁} else {c₂}}
  | whileDo {b : Exp} {c₁ : Com}
      (hb : L ⊢ b ∈ .public) (h₁ : L ;; LA ⊢ct- c₁) :
      L ;; LA ⊢ct- com {while (b) {c₁}}
  | aLoad {x a : Ident} {i : Exp}
      (hi : L ⊢ i ∈ .public) (hflow : canFlow LA[a] L[x] = true) :
      L ;; LA ⊢ct- com {x <- a[i]}
  | aStore {a : Ident} {i e : Exp} {l : Label}
      (hi : L ⊢ i ∈ .public) (he : L ⊢ e ∈ l)
      (hflow : canFlow l LA[a] = true) :
      L ;; LA ⊢ct- com {a[i] <- e}
  --  여기를 채우세요
  -- <--- 여기에 새 타이핑 규칙을 추가하세요
end

scoped macro_rules
  | `($L ;; $LA ⊢ct- $c) => ``(CctWellTyped $L $LA $c)
```,
  "연습문제: 나눗셈(상수 시간이 아닌 연산) 추가하기 5": none,
  "연습문제 cct_well_typed_div_noninterferent": body => exercise(stars: 2, name: "cct_well_typed_div_noninterferent", body),
  "cct_well_typed_div_noninterferent": ```lean
theorem cct_well_typed_div_noninterferent {L LA : LabelMap} {c : Com}
    {s₁ s₂ s₁' s₂' : State} {m₁ m₂ m₁' m₂' : Mem} {os₁ os₂ : Obs}
    (hwt : L ;; LA ⊢ct- c)
    (heq : PubEquiv L s₁ s₂) (haeq : PubEquiv LA m₁ m₂)
    (heval₁ : ⟨s₁, m₁⟩ =[ c ]=> ⟨s₁', m₁', os₁⟩)
    (heval₂ : ⟨s₂, m₂⟩ =[ c ]=> ⟨s₂', m₂', os₂⟩) :
    PubEquiv L s₁' s₂' ∧ PubEquiv LA m₁' m₂' := by
  induction heval₁ generalizing s₂ m₂ s₂' m₂' os₂ with
  | skip =>
    cases heval₂
    exact ⟨heq, haeq⟩
  | asgn h₁ =>
    cases heval₂ with | asgn h₂ =>
    cases hwt with | @asgn _ _ l he hflow =>
    refine ⟨?_, haeq⟩
    subst h₁ h₂
    cases l with
    | «public» =>
      rw [noninterferent_exp heq he]
      exact pub_equiv_update_public heq rfl
    | secret =>
      exact pub_equiv_update_secret heq (can_flow_secret_l hflow)
  | seq _ _ ih₁ ih₂ =>
    cases heval₂ with | seq h₁ h₂ =>
    cases hwt with | seq hwt₁ hwt₂ =>
    obtain ⟨heq', haeq'⟩ := ih₁ hwt₁ heq haeq h₁
    exact ih₂ hwt₂ heq' haeq' h₂
  | @cond s _ _ _ be c₁ c₂ _ _ ih =>
    cases heval₂ with | cond h₂ =>
    cases hwt with | cond hb hwt₁ hwt₂ =>
    rw [← noninterferent_exp heq hb] at h₂
    apply ih _ heq haeq h₂
    split
    · exact hwt₁
    · exact hwt₂
  | whileDo _ ih =>
    cases heval₂ with | whileDo h₂ =>
    cases hwt with | whileDo hb hwt₁ =>
    exact ih (.cond hb (.seq hwt₁ (.whileDo hb hwt₁)) .skip) heq haeq h₂
  | @aLoad _ m _ a _ _ hi _ =>
    cases heval₂ with | aLoad hi₂ _ =>
    cases hwt with | aLoad hip hflow =>
    refine ⟨?_, haeq⟩
    subst hi hi₂
    rw [noninterferent_exp heq hip]
    cases hLA : LA[a] with
    | «public» =>
      apply pub_equiv_update_public heq
      rw [haeq a hLA]
    | secret =>
      rw [hLA] at hflow
      exact pub_equiv_update_secret heq (can_flow_secret_l hflow)
  | @aStore _ m a _ _ _ _ hn hi _ =>
    cases heval₂ with | aStore hn₂ hi₂ _ =>
    cases hwt with | @aStore _ _ _ l hip he hflow =>
    refine ⟨heq, ?_⟩
    subst hn hn₂ hi hi₂
    cases hLA : LA[a] with
    | «public» =>
      rw [haeq a hLA]
      cases l with
      | «public» =>
        apply pub_equiv_update_public haeq
        rw [noninterferent_exp heq hip, noninterferent_exp heq he]
      | secret =>
        rw [hLA] at hflow
        cases hflow
    | secret =>
      exact pub_equiv_update_secret haeq hLA
  --  여기를 채우세요
  | _ => sorry
```,
  "연습문제: 나눗셈(상수 시간이 아닌 연산) 추가하기 6": ```lean
def CctSecure (L LA : LabelMap) (c : Com) : Prop :=
  ∀ (s₁ s₂ : State) (m₁ m₂ : Mem) (s₁' s₂' : State) (m₁' m₂' : Mem)
    (os₁ os₂ : Obs),
    PubEquiv L s₁ s₂ →
    PubEquiv LA m₁ m₂ →
    ⟨s₁, m₁⟩ =[ c ]=> ⟨s₁', m₁', os₁⟩ →
    ⟨s₂, m₂⟩ =[ c ]=> ⟨s₂', m₂', os₂⟩ →
    os₁ = os₂
```,
  "연습문제 cct_well_typed_div_secure": body => exercise(stars: 2, name: "cct_well_typed_div_secure", body),
  "cct_well_typed_div_secure": ```lean
theorem cct_well_typed_div_secure {L LA : LabelMap} {c : Com}
    (hwt : L ;; LA ⊢ct- c) : CctSecure L LA c := by
  unfold CctSecure
  intro s₁ s₂ m₁ m₂ s₁' s₂' m₁' m₂' os₁ os₂ heq haeq heval₁ heval₂
  induction heval₁ generalizing s₂ m₂ s₂' m₂' os₂ with
  | skip =>
    cases heval₂
    rfl
  | asgn =>
    cases heval₂
    rfl
  | seq h₁ _ ih₁ ih₂ =>
    cases heval₂ with | seq h₁' h₂' =>
    cases hwt with | seq hwt₁ hwt₂ =>
    obtain ⟨heq', haeq'⟩ :=
      cct_well_typed_div_noninterferent hwt₁ heq haeq h₁ h₁'
    rw [ih₁ hwt₁ _ _ _ _ _ heq haeq h₁', ih₂ hwt₂ _ _ _ _ _ heq' haeq' h₂']
  | @cond s _ _ _ be c₁ c₂ _ _ ih =>
    cases heval₂ with | cond h₂ =>
    cases hwt with | cond hb hwt₁ hwt₂ =>
    rw [← noninterferent_exp heq hb] at h₂ ⊢
    rw [ih _ _ _ _ _ _ heq haeq h₂]
    split
    · exact hwt₁
    · exact hwt₂
  | whileDo _ ih =>
    cases heval₂ with | whileDo h₂ =>
    cases hwt with | whileDo hb hwt₁ =>
    exact ih (.cond hb (.seq hwt₁ (.whileDo hb hwt₁)) .skip) _ _ _ _ _ heq haeq h₂
  | aLoad hi _ =>
    cases heval₂ with | aLoad hi₂ _ =>
    cases hwt with | aLoad hip _ =>
    rw [← hi, ← hi₂, noninterferent_exp heq hip]
  | aStore _ hi _ =>
    cases heval₂ with | aStore _ hi₂ _ =>
    cases hwt with | aStore hip _ _ =>
    rw [← hi, ← hi₂, noninterferent_exp heq hip]
  --  여기를 채우세요
  | _ => sorry
```,
  "연습문제: 나눗셈(상수 시간이 아닌 연산) 추가하기 7": ```lean
end Div
```,
  // 추측 상수 시간
  // CCT 프로그램도 추측 실행에서는 안전하지 않을 수 있다
  "spec_insecure_prog": ```lean
def specInsecureProg : Com := com {
  if (Y < 3) { -- <- 이 검사는 Y ≥ 3일 때 추측 실패할 수 있음!
    X <- AP[Y]; -- <- 추측에 의한 범위 밖 접근이
                --    공개 변수 X에 _비밀_을 로드함
    if (X ≤ 5) { -- <- 추측 실행 중에 X를 누출함
      X := 5
    } else { skip }
  } else { skip }
}
```,
  "spec_insecure_prog_is_ct_well_typed": ```lean
theorem spec_insecure_prog_is_ct_well_typed :
    LXYZpub ;; LAPpub ⊢ct- specInsecureProg := by
  apply cct_typechecker_sound
  rfl
```,
  "spec_insecure_prog_2": ```lean
def specInsecureProg2 : Com := com {
  X := 0;
  Y := 0;
  while (Y < 3) {
    Z <- AP[Y];
    X := X + Z;
    Y := Y + 1
  };
  if (X ≤ 5) {X := 5} else {skip}
}

theorem spec_insecure_prog_2_is_ct_well_typed :
    LXYZpub ;; LAPpub ⊢ct- specInsecureProg2 := by
  apply cct_typechecker_sound
  rfl
```,
  // 추측 의미론
  "direction": ```lean
inductive Direction where
  | step  -- 공격자가 올바른 분기를 선택함
  | force -- 공격자가 잘못된 분기를 택하도록 강제함
  | load (a : Ident) (i : Nat)  -- 추측에 의한 범위 밖(OOB) 배열 접근용
  | store (a : Ident) (i : Nat) -- 공격자가 배열과 인덱스를 선택함

abbrev Dirs := List Direction
```,
  "추측 의미론 1": ```
---------------------------------------  (SpecEval.skip)
⟨s, m, b, []⟩ =[ skip ]=> ⟨s, m, b, []⟩
```,
  "추측 의미론 2": ```
                    e.eval s = n
----------------------------------------------------  (SpecEval.asgn)
⟨s, m, b, []⟩ =[ x := e ]=> ⟨(x →ₜ n ; s), m, b, []⟩
```,
  "추측 의미론 3": ```
        ⟨s, m, b, ds₁⟩ =[ c₁ ]=> ⟨s', m', b', os₁⟩
     ⟨s', m', b', ds₂⟩ =[ c₂ ]=> ⟨s'', m'', b'', os₂⟩
--------------------------------------------------------------  (SpecEval.seq)
⟨s, m, b, ds₁ ++ ds₂⟩ =[ c₁; c₂ ]=> ⟨s'', m'', b'', os₁ ++ os₂⟩
```,
  "추측 의미론 4": ```
⟨s, m, b, ds⟩ =[ if (be) {c; while (be) {c}} else {skip} ]=>
                      ⟨s', m', b', os⟩
------------------------------------------------------------  (SpecEval.whileDo)
   ⟨s, m, b, ds⟩ =[ while (be) {c} ]=> ⟨s', m', b', os⟩
```,
  "추측 의미론 5": ```
⟨s, m, b, ds⟩ =[ ~(if notZero (be.eval s) then c₁ else c₂) ]=>
                      ⟨s', m', b', os₁⟩
-------------------------------------------------------------  (SpecEval.cond)
   ⟨s, m, b, .step :: ds⟩ =[ if (be) {c₁} else {c₂} ]=>
   ⟨s', m', b', [.branch (notZero (be.eval s))] ++ os₁⟩
```,
  "추측 의미론 6": ```
⟨s, m, true, ds⟩ =[ ~(if notZero (be.eval s) then c₂ else c₁) ]=>
                      ⟨s', m', true, os₁⟩
----------------------------------------------------------------  (SpecEval.condF)
    ⟨s, m, b, .force :: ds⟩ =[ if (be) {c₁} else {c₂} ]=>
    ⟨s', m', true, [.branch (notZero (be.eval s))] ++ os₁⟩
```,
  "추측 의미론 7": ```
    ie.eval s = i      i < m[a].length
------------------------------------------  (SpecEval.aLoad)
   ⟨s, m, b, [.step]⟩ =[ x <- a[ie] ]=>
⟨(x →ₜ m[a].[i] ; s), m, b, [.aLoad a i]⟩
```,
  "추측 의미론 8": ```
ie.eval s = i   i ≥ m[a].length   i' < m[a'].length
---------------------------------------------------  (SpecEval.aLoadU)
  ⟨s, m, true, [.load a' i']⟩ =[ x <- a[ie] ]=>
  ⟨(x →ₜ m[a'].[i'] ; s), m, true, [.aLoad a i]⟩
```,
  "추측 의미론 9": ```
e.eval s = n    ie.eval s = i    i < m[a].length
-----------------------------------------------  (SpecEval.aStore)
     ⟨s, m, b, [.step]⟩ =[ a[ie] <- e ]=>
⟨s, (a →ₜ m[a].[i <- n] ; m), b, [.aStore a i]⟩
```,
  "추측 의미론 10": ```
            e.eval s = n     ie.eval s = i
          i ≥ m[a].length   i' < m[a'].length
-----------------------------------------------------  (SpecEval.aStoreU)
    ⟨s, m, true, [.store a' i']⟩ =[ a[ie] <- e ]=>
⟨s, (a' →ₜ m[a'].[i' <- n] ; m), true, [.aStore a i]⟩
```,
  "spec_insecure_store_then_load": ```lean
def specInsecureStoreThenLoad : Com := com {
  if (Y < 2) { -- <- 이 검사는 Y ≥ 2일 때 추측 실패할 수 있음!
    AS[Y] <- W; -- <- 추측에 의한 범위 밖 저장이 비밀 W를
                --    공개 배열 AP의 인덱스 0에 쓸 수 있음
    X <- AP[0]; -- <- 그러면 이 범위 안의 공개 로드가
                --    그 비밀을 X로 로드함
    if (X ≤ 5) {X := 5} else {skip} -- <- 추측 실행 중에 X를 누출함
  } else { skip }
}
```,
  "spec_eval": ```lean
scoped syntax:max "⟨" term ", " term ", " term ", " term "⟩" " =[ " ct_com:min
  " ]=> " "⟨" term ", " term ", " term ", " term "⟩" : term

section
set_option hygiene false in
local macro_rules
  | `(⟨$s, $m, $b, $ds⟩ =[ $c:ct_com ]=> ⟨$s', $m', $b', $os⟩) =>
    `(SpecEval (com { $c }) $s $m $b $ds $s' $m' $b' $os)

inductive SpecEval :
    Com → State → Mem → Bool → Dirs → State → Mem → Bool → Obs → Prop where
  | skip {s : State} {m : Mem} {b : Bool} :
      ⟨s, m, b, []⟩ =[ skip ]=> ⟨s, m, b, []⟩
  | asgn {s : State} {m : Mem} {b : Bool} {e : Exp} {n : Nat} {x : Ident}
      (h : e.eval s = n) :
      ⟨s, m, b, []⟩ =[ x := e ]=> ⟨(x →ₜ n ; s), m, b, []⟩
  | seq {c₁ c₂ : Com} {s s' s'' : State} {m m' m'' : Mem} {b b' b'' : Bool}
      {os₁ os₂ : Obs} {ds₁ ds₂ : Dirs}
      (h₁ : ⟨s, m, b, ds₁⟩ =[ c₁ ]=> ⟨s', m', b', os₁⟩)
      (h₂ : ⟨s', m', b', ds₂⟩ =[ c₂ ]=> ⟨s'', m'', b'', os₂⟩) :
      ⟨s, m, b, ds₁ ++ ds₂⟩ =[ c₁; c₂ ]=> ⟨s'', m'', b'', os₁ ++ os₂⟩
  | cond {s s' : State} {m m' : Mem} {b b' : Bool} {be : Exp} {c₁ c₂ : Com}
      {os₁ : Obs} {ds : Dirs}
      (h : ⟨s, m, b, ds⟩ =[ ~(if notZero (be.eval s) then c₁ else c₂) ]=>
        ⟨s', m', b', os₁⟩) :
      ⟨s, m, b, .step :: ds⟩ =[ if (be) {c₁} else {c₂} ]=>
        ⟨s', m', b', [.branch (notZero (be.eval s))] ++ os₁⟩
  | condF {s s' : State} {m m' : Mem} {b : Bool} {be : Exp} {c₁ c₂ : Com}
      {os₁ : Obs} {ds : Dirs}
      -- 분기가 뒤바뀜
      (h : ⟨s, m, true, ds⟩ =[ ~(if notZero (be.eval s) then c₂ else c₁) ]=>
        ⟨s', m', true, os₁⟩) :
      ⟨s, m, b, .force :: ds⟩ =[ if (be) {c₁} else {c₂} ]=>
        ⟨s', m', true, [.branch (notZero (be.eval s))] ++ os₁⟩
  | whileDo {be : Exp} {s s' : State} {m m' : Mem} {b b' : Bool} {ds : Dirs}
      {os : Obs} {c : Com}
      (h : ⟨s, m, b, ds⟩ =[ if (be) {c; while (be) {c}} else {skip} ]=>
        ⟨s', m', b', os⟩) :
      ⟨s, m, b, ds⟩ =[ while (be) {c} ]=> ⟨s', m', b', os⟩
  | aLoad {s : State} {m : Mem} {b : Bool} {x a : Ident} {ie : Exp} {i : Nat}
      (hi : ie.eval s = i) (hlt : i < m[a].length) :
      ⟨s, m, b, [.step]⟩ =[ x <- a[ie] ]=>
        ⟨(x →ₜ m[a].[i] ; s), m, b, [.aLoad a i]⟩
  | aLoadU {s : State} {m : Mem} {x a : Ident} {ie : Exp} {i : Nat}
      {a' : Ident} {i' : Nat}
      (hi : ie.eval s = i) (hge : i ≥ m[a].length) (hlt : i' < m[a'].length) :
      ⟨s, m, true, [.load a' i']⟩ =[ x <- a[ie] ]=>
        ⟨(x →ₜ m[a'].[i'] ; s), m, true, [.aLoad a i]⟩
  | aStore {s : State} {m : Mem} {b : Bool} {a : Ident} {ie : Exp} {i : Nat}
      {e : Exp} {n : Nat}
      (hn : e.eval s = n) (hi : ie.eval s = i) (hlt : i < m[a].length) :
      ⟨s, m, b, [.step]⟩ =[ a[ie] <- e ]=>
        ⟨s, (a →ₜ m[a].[i <- n] ; m), b, [.aStore a i]⟩
  | aStoreU {s : State} {m : Mem} {a : Ident} {ie : Exp} {i : Nat} {e : Exp}
      {n : Nat} {a' : Ident} {i' : Nat}
      (hn : e.eval s = n) (hi : ie.eval s = i) (hge : i ≥ m[a].length)
      (hlt : i' < m[a'].length) :
      ⟨s, m, true, [.store a' i']⟩ =[ a[ie] <- e ]=>
        ⟨s, (a' →ₜ m[a'].[i' <- n] ; m), true, [.aStore a i]⟩
end

scoped macro_rules
  | `(⟨$s, $m, $b, $ds⟩ =[ $c:ct_com ]=> ⟨$s', $m', $b', $os⟩) =>
    ``(SpecEval (com { $c }) $s $m $b $ds $s' $m' $b' $os)

namespace Delab
open Lean PrettyPrinter

@[app_unexpander SpecEval]
def unexpandSpecEval : Unexpander
  | `($_ $c $s $m $b $ds $s' $m' $b' $os) =>
    `(⟨$s, $m, $b, $ds⟩ =[ $(getCom c) ]=> ⟨$s', $m', $b', $os⟩)
  | _ => throw ()

end Delab
```,
  // 추측 의미론의 구조적 성질
  "연습문제 speculation_bit_monotonic": body => exercise(stars: 1, name: "speculation_bit_monotonic", body),
  "speculation_bit_monotonic": ```lean
theorem speculation_bit_monotonic {c : Com} {s s' : State} {a a' : Mem}
    {b b' : Bool} {ds : Dirs} {os : Obs}
    (heval : ⟨s, a, b, ds⟩ =[ c ]=> ⟨s', a', b', os⟩)
    (hb : b = true) : b' = true := by
  sorry
```,
  "speculation_needs_force": ```lean
theorem speculation_needs_force {c : Com} {s s' : State} {a a' : Mem}
    {b b' : Bool} {ds : Dirs} {os : Obs}
    (heval : ⟨s, a, b, ds⟩ =[ c ]=> ⟨s', a', b', os⟩)
    (hb : b = false) (hb' : b' = true) : .force ∈ ds := by
  induction heval with
  | skip | asgn _ | aLoad _ _ | aStore _ _ _ =>
    subst hb
    cases hb'
  | @seq _ _ _ _ _ _ _ _ _ b' _ _ _ _ _ _ _ ih₁ ih₂ =>
    apply List.mem_append.mpr
    cases b' with
    | true => exact .inl (ih₁ hb rfl)
    | false => exact .inr (ih₂ rfl hb')
  | cond _ ih => exact List.mem_cons_of_mem _ (ih hb hb')
  | condF _ _ => exact List.mem_cons_self
  | whileDo _ ih => exact ih hb hb'
  | aLoadU _ _ _ | aStoreU _ _ _ _ => cases hb
```,
  "seq_spec_eval": ```lean
def SeqSpecEval (c : Com) (s : State) (m : Mem) (s' : State) (m' : Mem)
    (os : Obs) : Prop :=
  ∃ ds : Dirs, (∀ d ∈ ds, d = .step) ∧
    ⟨s, m, false, ds⟩ =[ c ]=> ⟨s', m', false, os⟩
```,
  "cteval_equiv_seq_spec_eval": ```lean
theorem cteval_equiv_seq_spec_eval {c : Com} {s s' : State} {m m' : Mem}
    {os : Obs} :
    SeqSpecEval c s m s' m' os ↔ ⟨s, m⟩ =[ c ]=> ⟨s', m', os⟩ := by
  unfold SeqSpecEval
  constructor
  · -- (→)
    rintro ⟨ds, hstep, heval⟩
    -- 이 방향에서는 추측 실패 비트가 쓰이지 않습니다. `induction`은 `false`
    -- 같은 상수 인덱스를 다루지 못하므로 두 비트를 일반화합니다.
    suffices key : ∀ {b b' : Bool}, ⟨s, m, b, ds⟩ =[ c ]=> ⟨s', m', b', os⟩ →
        ⟨s, m⟩ =[ c ]=> ⟨s', m', os⟩ by
      exact key heval
    clear heval
    intro b b' heval
    induction heval with
    | skip => exact .skip
    | asgn h => exact .asgn h
    | seq _ _ ih₁ ih₂ =>
      -- `SpecEval.seq`
      apply CtEval.seq
      · apply ih₁
        intro d hd
        exact hstep d (List.mem_append.mpr (.inl hd))
      · apply ih₂
        intro d hd
        exact hstep d (List.mem_append.mpr (.inr hd))
    | cond _ ih =>
      -- `SpecEval.cond`
      apply CtEval.cond
      apply ih
      intro d hd
      exact hstep d (List.mem_cons_of_mem _ hd)
    | condF _ _ =>
      -- `SpecEval.condF`: 모순
      cases hstep .force List.mem_cons_self
    | whileDo _ ih => exact .whileDo (ih hstep)
    | aLoad hi hlt => exact .aLoad hi hlt
    | aLoadU _ _ _ =>
      -- `SpecEval.aLoadU`: 모순
      cases hstep _ List.mem_cons_self
    | aStore hn hi hlt => exact .aStore hn hi hlt
    | aStoreU _ _ _ _ =>
      -- `SpecEval.aStoreU`: 모순
      cases hstep _ List.mem_cons_self
  · -- (←)
    intro h
    induction h with
    | skip =>
      -- `CtEval.skip`
      refine ⟨[], ?_, .skip⟩
      intro d hd
      cases hd
    | asgn h =>
      -- `CtEval.asgn`
      refine ⟨[], ?_, .asgn h⟩
      intro d hd
      cases hd
    | seq _ _ ih₁ ih₂ =>
      -- `CtEval.seq`
      obtain ⟨ds₁, hds₁, heval₁⟩ := ih₁
      obtain ⟨ds₂, hds₂, heval₂⟩ := ih₂
      refine ⟨ds₁ ++ ds₂, ?_, .seq heval₁ heval₂⟩
      intro d hd
      rcases List.mem_append.mp hd with hin₁ | hin₂
      · exact hds₁ d hin₁
      · exact hds₂ d hin₂
    | cond _ ih =>
      -- `CtEval.cond`
      obtain ⟨ds, hds, heval⟩ := ih
      refine ⟨.step :: ds, ?_, .cond heval⟩
      intro d hd
      cases hd with
      | head => rfl
      | tail _ hin => exact hds d hin
    | whileDo _ ih =>
      -- `CtEval.whileDo`
      obtain ⟨ds, hds, heval⟩ := ih
      exact ⟨ds, hds, .whileDo heval⟩
    | aLoad hi hlt =>
      -- `CtEval.aLoad`
      refine ⟨[.step], ?_, .aLoad hi hlt⟩
      intro d hd
      cases hd with
      | head => rfl
      | tail _ hin => cases hin
    | aStore hn hi hlt =>
      -- `CtEval.aStore`
      refine ⟨[.step], ?_, .aStore hn hi hlt⟩
      intro d hd
      cases hd with
      | head => rfl
      | tail _ hin => cases hin
```,
  "연습문제 ct_well_typed_seq_spec_eval_ct_secure": body => exercise(stars: 1, name: "ct_well_typed_seq_spec_eval_ct_secure", body),
  "ct_well_typed_seq_spec_eval_ct_secure": ```lean
theorem ct_well_typed_seq_spec_eval_ct_secure {L LA : LabelMap} {c : Com}
    {s₁ s₂ s₁' s₂' : State} {m₁ m₂ m₁' m₂' : Mem} {os₁ os₂ : Obs}
    (hwt : L ;; LA ⊢ct- c)
    (heq : PubEquiv L s₁ s₂) (haeq : PubEquiv LA m₁ m₂)
    (heval₁ : SeqSpecEval c s₁ m₁ s₁' m₁' os₁)
    (heval₂ : SeqSpecEval c s₂ m₂ s₂' m₂' os₂) :
    os₁ = os₂ := by
  sorry
```,
  // 추측 상수 시간 보안의 정의
  "spec_ct_secure": ```lean
def SpecCtSecure (L LA : LabelMap) (c : Com) : Prop :=
  ∀ (s₁ s₂ : State) (m₁ m₂ : Mem) (s₁' s₂' : State) (m₁' m₂' : Mem)
    (b₁' b₂' : Bool) (os₁ os₂ : Obs) (ds : Dirs),
    PubEquiv L s₁ s₂ →
    PubEquiv LA m₁ m₂ →
    ⟨s₁, m₁, false, ds⟩ =[ c ]=> ⟨s₁', m₁', b₁', os₁⟩ →
    ⟨s₂, m₂, false, ds⟩ =[ c ]=> ⟨s₂', m₂', b₂', os₂⟩ →
    os₁ = os₂
```,
  "추측 상수 시간 보안의 정의 1": [
```lean
#print specInsecureProg
```

#output(severity: "information", ```
def SECF.SpecCT.specInsecureProg : Com :=
com {if (Y < 3) {X <- AP[Y]; if (X ≤ 5) {X := 5} else {skip}} else {skip}}
```)
],
  "spec_insecure_prog_is_spec_insecure": ```lean
theorem spec_insecure_prog_is_spec_insecure :
    ¬ SpecCtSecure LXYZpub LAPpub specInsecureProg := by
  unfold SpecCtSecure
  intro hcs
  let s : State := (Y →ₜ 3)
  let m₁ : Mem := (AP →ₜ [0, 1, 2] ; AS →ₜ [4, 1])
  let m₂ : Mem := (AP →ₜ [0, 1, 2] ; AS →ₜ [7, 1])
  let ds : Dirs := .force :: ([.load AS 0] ++ [.step])
  have heval₁ : ⟨s, m₁, false, ds⟩ =[ specInsecureProg ]=>
      ⟨(X →ₜ 5 ; X →ₜ 4 ; s), m₁, true,
        [.branch false] ++ ([.aLoad AP 3] ++ ([.branch true] ++ []))⟩ := by
    apply SpecEval.condF
    apply SpecEval.seq
    · apply SpecEval.aLoadU <;> decide
    · apply SpecEval.cond
      apply SpecEval.asgn
      rfl
  have heval₂ : ⟨s, m₂, false, ds⟩ =[ specInsecureProg ]=>
      ⟨(X →ₜ 7 ; s), m₂, true,
        [.branch false] ++ ([.aLoad AP 3] ++ ([.branch false] ++ []))⟩ := by
    apply SpecEval.condF
    apply SpecEval.seq
    · apply SpecEval.aLoadU <;> decide
    · apply SpecEval.cond
      apply SpecEval.skip
  have contra := hcs s s m₁ m₂ _ _ _ _ _ _ _ _ ds (pub_equiv_refl _ _) ?_
    heval₁ heval₂
  · cases contra
  · apply pub_equiv_update_public _ rfl
    apply pub_equiv_update_secret (pub_equiv_refl _ _)
    rfl
```,
  "추측 상수 시간 보안의 정의 2": [
```lean
#print specInsecureStoreThenLoad
```

#output(severity: "information", ```
def SECF.SpecCT.specInsecureStoreThenLoad : Com :=
com {if (Y < 2) {AS[Y] <- W; X <- AP[0]; if (X ≤ 5) {X := 5} else {skip}} else {skip}}
```)
],
  "spec_insecure_store_then_load_is_spec_insecure": ```lean
theorem spec_insecure_store_then_load_is_spec_insecure :
    ¬ SpecCtSecure LXYZpub LAPpub specInsecureStoreThenLoad := by
  unfold SpecCtSecure
  intro hcs
  let s₁ : State := (W →ₜ 4 ; Y →ₜ 2)
  let s₂ : State := (W →ₜ 7 ; Y →ₜ 2)
  let m : Mem := (AP →ₜ [0, 1, 2] ; AS →ₜ [4, 1])
  let ds : Dirs := .force :: ([.store AP 0] ++ ([.step] ++ [.step]))
  have heval₁ : ⟨s₁, m, false, ds⟩ =[ specInsecureStoreThenLoad ]=>
      ⟨(X →ₜ 5 ; X →ₜ 4 ; s₁), (AP →ₜ [4, 1, 2] ; m), true,
        [.branch false] ++ ([.aStore AS 2] ++ ([.aLoad AP 0] ++
          ([.branch true] ++ [])))⟩ := by
    apply SpecEval.condF
    apply SpecEval.seq
    · apply SpecEval.aStoreU rfl <;> decide
    · apply SpecEval.seq
      · apply SpecEval.aLoad <;> decide
      · apply SpecEval.cond
        apply SpecEval.asgn
        rfl
  have heval₂ : ⟨s₂, m, false, ds⟩ =[ specInsecureStoreThenLoad ]=>
      ⟨(X →ₜ 7 ; s₂), (AP →ₜ [7, 1, 2] ; m), true,
        [.branch false] ++ ([.aStore AS 2] ++ ([.aLoad AP 0] ++
          ([.branch false] ++ [])))⟩ := by
    apply SpecEval.condF
    apply SpecEval.seq
    · apply SpecEval.aStoreU rfl <;> decide
    · apply SpecEval.seq
      · apply SpecEval.aLoad <;> decide
      · apply SpecEval.cond
        apply SpecEval.skip
  have contra := hcs s₁ s₂ m m _ _ _ _ _ _ _ _ ds ?_ (pub_equiv_refl _ _)
    heval₁ heval₂
  · cases contra
  · apply pub_equiv_update_secret (pub_equiv_refl _ _)
    rfl
```,
  // 선택적 SLH 변환
  "msf": ```lean
abbrev msf : Ident := "msf" -- 추측 실패 플래그 변수
```,
  "sel_slh": ```lean
def selSlh (L : LabelMap) (c : Com) : Com :=
  match c with
  | com {if (be) {c₁} else {c₂}} =>
    com {if (be) {msf := (be ? msf : 1); -- <- 플래그 추적
                  ~(selSlh L c₁)}
         else {msf := (be ? 1 : msf); -- <- 플래그 추적
               ~(selSlh L c₂)}}
  | com {while (be) {c}} =>
    com {while (be) {
           msf := (be ? msf : 1); -- <- 플래그 추적
           ~(selSlh L c)};
         msf := (be ? 1 : msf)} -- <- 플래그 추적
  | com {x <- a[i]} =>
    if L[x] == .public
    then com {x <- a[i]; -- ↓ 공개 로드 값 마스킹
              x := (msf ≠ 0) ? 0 : x}
    else com {x <- a[i]}
  | com {c₁; c₂} => com {~(selSlh L c₁); ~(selSlh L c₂)}
  | _ => c
```,
  "sel_slh_spec_insecure_prog": [
```lean
#print specInsecureProg
```

#output(severity: "information", ```
def SECF.SpecCT.specInsecureProg : Com :=
com {if (Y < 3) {X <- AP[Y]; if (X ≤ 5) {X := 5} else {skip}} else {skip}}
```)

```lean
def selSlhSpecInsecureProg : Com := com {
  if (Y < 3) {
    msf := ((Y < 3) ? msf : 1);
    (X <- AP[Y]; X := (msf ≠ 0) ? 0 : X);
    if (X ≤ 5) {
      msf := ((X ≤ 5) ? msf : 1);
      X := 5
    } else {msf := ((X ≤ 5) ? 1 : msf); skip}
  } else {msf := ((Y < 3) ? 1 : msf); skip}
}

theorem sel_slh_spec_insecure_prog_check :
    selSlh LXYZpub specInsecureProg = selSlhSpecInsecureProg := by
  rfl
```
],
  "연습문제 sel_slh_store_then_load": body => exercise(stars: 2, name: "sel_slh_store_then_load", manual: true, body),
  "sel_slh_spec_insecure_store_then_load": ```lean
def selSlhSpecInsecureStoreThenLoad : Com :=
  sorry
```,
  "선택적 SLH 변환 1": [
변환을 사용하여 여러분의 정의를 확인하세요. 위의 정의가 올바르다면 `rfl`로 증명할 수 있습니다.
],
  "sel_slh_spec_insecure_store_then_load_check": ```lean
theorem sel_slh_spec_insecure_store_then_load_check :
    selSlh LXYZpub specInsecureStoreThenLoad =
      selSlhSpecInsecureStoreThenLoad := by
  sorry
```,
  // sel_slh의 보안을 증명하는 핵심 아이디어: 이상적 의미론 사용하기
  "sel_slh의 보안을 증명하는 핵심 아이디어: 이상적 의미론 사용하기 1": ```
∀ L LA c, L ;; LA ⊢ct- c → SpecCtSecure L LA (selSlh L c),
```,
  "sel_slh의 보안을 증명하는 핵심 아이디어: 이상적 의미론 사용하기 2": ```
∀ s₁ s₂ m₁ m₂ s₁' s₂' m₁' m₂' b₁' b₂' os₁ os₂ ds,
  PubEquiv L s₁ s₂ →
  PubEquiv LA m₁ m₂ →
  ⟨s₁, m₁, false, ds⟩ =[ ~(selSlh L c) ]=> ⟨s₁', m₁', b₁', os₁⟩ →
  ⟨s₂, m₂, false, ds⟩ =[ ~(selSlh L c) ]=> ⟨s₂', m₂', b₂', os₂⟩ →
  os₁ = os₂
```,
  "sel_slh의 보안을 증명하는 핵심 아이디어: 이상적 의미론 사용하기 3": ```
⟨s, m, b, ds⟩ =[ ~(selSlh L c) ]=> ⟨s', m', b', os⟩ →
  L ⊢i ⟨s, m, b, ds⟩ =[ c ]=> ⟨(msf →ₜ s[msf] ; s'), m', b', os⟩
```,
  // 이상적 의미론의 정의
  "이상적 의미론의 정의 1": ```
           ie.eval s = i      i < m[a].length
------------------------------------------------------  (IdealEval.aLoad)
let v := if b && (L[x] == .public) then 0 else m[a].[i]
       L ⊢i ⟨s, m, b, [.step]⟩ =[ x <- a[ie] ]=>
           ⟨(x →ₜ v ; s), m, b, [.aLoad a i]⟩
```,
  "이상적 의미론의 정의 2": ```
ie.eval s = i   i ≥ m[a].length   i' < m[a'].length
---------------------------------------------------  (IdealEval.aLoadU)
let v := if L[x] == .public then 0 else m[a'].[i']
L ⊢i ⟨s, m, true, [.load a' i']⟩ =[ x <- a[ie] ]=>
       ⟨(x →ₜ v ; s), m, true, [.aLoad a i]⟩
```,
  "ideal_eval": ```lean
scoped syntax:40 term:41 " ⊢i " "⟨" term ", " term ", " term ", " term "⟩"
  " =[ " ct_com:min " ]=> " "⟨" term ", " term ", " term ", " term "⟩" : term

section
set_option hygiene false in
local macro_rules
  | `($L ⊢i ⟨$s, $m, $b, $ds⟩ =[ $c:ct_com ]=> ⟨$s', $m', $b', $os⟩) =>
    `(IdealEval $L (com { $c }) $s $m $b $ds $s' $m' $b' $os)

inductive IdealEval (L : LabelMap) :
    Com → State → Mem → Bool → Dirs → State → Mem → Bool → Obs → Prop where
  | skip {s : State} {m : Mem} {b : Bool} :
      L ⊢i ⟨s, m, b, []⟩ =[ skip ]=> ⟨s, m, b, []⟩
  | asgn {s : State} {m : Mem} {b : Bool} {e : Exp} {n : Nat} {x : Ident}
      (h : e.eval s = n) :
      L ⊢i ⟨s, m, b, []⟩ =[ x := e ]=> ⟨(x →ₜ n ; s), m, b, []⟩
  | seq {c₁ c₂ : Com} {s s' s'' : State} {m m' m'' : Mem} {b b' b'' : Bool}
      {os₁ os₂ : Obs} {ds₁ ds₂ : Dirs}
      (h₁ : L ⊢i ⟨s, m, b, ds₁⟩ =[ c₁ ]=> ⟨s', m', b', os₁⟩)
      (h₂ : L ⊢i ⟨s', m', b', ds₂⟩ =[ c₂ ]=> ⟨s'', m'', b'', os₂⟩) :
      L ⊢i ⟨s, m, b, ds₁ ++ ds₂⟩ =[ c₁; c₂ ]=> ⟨s'', m'', b'', os₁ ++ os₂⟩
  | cond {s s' : State} {m m' : Mem} {b b' : Bool} {be : Exp} {c₁ c₂ : Com}
      {os₁ : Obs} {ds : Dirs}
      (h : L ⊢i ⟨s, m, b, ds⟩ =[ ~(if notZero (be.eval s) then c₁ else c₂) ]=>
        ⟨s', m', b', os₁⟩) :
      L ⊢i ⟨s, m, b, .step :: ds⟩ =[ if (be) {c₁} else {c₂} ]=>
        ⟨s', m', b', [.branch (notZero (be.eval s))] ++ os₁⟩
  | condF {s s' : State} {m m' : Mem} {b : Bool} {be : Exp} {c₁ c₂ : Com}
      {os₁ : Obs} {ds : Dirs}
      -- 분기가 뒤바뀜
      (h : L ⊢i ⟨s, m, true, ds⟩ =[ ~(if notZero (be.eval s) then c₂ else c₁) ]=>
        ⟨s', m', true, os₁⟩) :
      L ⊢i ⟨s, m, b, .force :: ds⟩ =[ if (be) {c₁} else {c₂} ]=>
        ⟨s', m', true, [.branch (notZero (be.eval s))] ++ os₁⟩
  | whileDo {be : Exp} {s s' : State} {m m' : Mem} {b b' : Bool} {ds : Dirs}
      {os : Obs} {c : Com}
      (h : L ⊢i ⟨s, m, b, ds⟩ =[ if (be) {c; while (be) {c}} else {skip} ]=>
        ⟨s', m', b', os⟩) :
      L ⊢i ⟨s, m, b, ds⟩ =[ while (be) {c} ]=> ⟨s', m', b', os⟩
  | aLoad {s : State} {m : Mem} {b : Bool} {x a : Ident} {ie : Exp} {i : Nat}
      (hi : ie.eval s = i) (hlt : i < m[a].length) :
      L ⊢i ⟨s, m, b, [.step]⟩ =[ x <- a[ie] ]=>
        ⟨(x →ₜ (if b && (L[x] == .public) then 0 else m[a].[i]) ; s), m, b,
          [.aLoad a i]⟩
  | aLoadU {s : State} {m : Mem} {x a : Ident} {ie : Exp} {i : Nat}
      {a' : Ident} {i' : Nat}
      (hi : ie.eval s = i) (hge : i ≥ m[a].length) (hlt : i' < m[a'].length) :
      L ⊢i ⟨s, m, true, [.load a' i']⟩ =[ x <- a[ie] ]=>
        ⟨(x →ₜ (if L[x] == .public then 0 else m[a'].[i']) ; s), m, true,
          [.aLoad a i]⟩
  | aStore {s : State} {m : Mem} {b : Bool} {a : Ident} {ie : Exp} {i : Nat}
      {e : Exp} {n : Nat}
      (hn : e.eval s = n) (hi : ie.eval s = i) (hlt : i < m[a].length) :
      L ⊢i ⟨s, m, b, [.step]⟩ =[ a[ie] <- e ]=>
        ⟨s, (a →ₜ m[a].[i <- n] ; m), b, [.aStore a i]⟩
  | aStoreU {s : State} {m : Mem} {a : Ident} {ie : Exp} {i : Nat} {e : Exp}
      {n : Nat} {a' : Ident} {i' : Nat}
      (hn : e.eval s = n) (hi : ie.eval s = i) (hge : i ≥ m[a].length)
      (hlt : i' < m[a'].length) :
      L ⊢i ⟨s, m, true, [.store a' i']⟩ =[ a[ie] <- e ]=>
        ⟨s, (a' →ₜ m[a'].[i' <- n] ; m), true, [.aStore a i]⟩
end

scoped macro_rules
  | `($L ⊢i ⟨$s, $m, $b, $ds⟩ =[ $c:ct_com ]=> ⟨$s', $m', $b', $os⟩) =>
    ``(IdealEval $L (com { $c }) $s $m $b $ds $s' $m' $b' $os)

namespace Delab
open Lean PrettyPrinter

@[app_unexpander IdealEval]
def unexpandIdealEval : Unexpander
  | `($_ $L $c $s $m $b $ds $s' $m' $b' $os) =>
    `($L ⊢i ⟨$s, $m, $b, $ds⟩ =[ $(getCom c) ]=> ⟨$s', $m', $b', $os⟩)
  | _ => throw ()

end Delab
```,
  // 이상적 의미론은 추측 상수 시간을 강제한다
  "이상적 의미론은 추측 상수 시간을 강제한다 1": code-role("display")[```lean
L ;; LA ⊢ct- c →
PubEquiv L s₁ s₂ →
PubEquiv LA m₁ m₂ →
L ⊢i ⟨s₁, m₁, false, ds⟩ =[ c ]=> ⟨s₁', m₁', b₁', os₁⟩ →
L ⊢i ⟨s₂, m₂, false, ds⟩ =[ c ]=> ⟨s₂', m₂', b₂', os₂⟩ →
os₁ = os₂
```],
  "이상적 의미론은 추측 상수 시간을 강제한다 2": code-role("display")[```lean
L ;; LA ⊢ct- c →
PubEquiv L s₁ s₂ →
(b = false → PubEquiv LA m₁ m₂) →          -- <-- 일반화 1
(Prefix ds₁ ds₂ ∨ Prefix ds₂ ds₁) →         -- <-- 일반화 2
L ⊢i ⟨s₁, m₁, b, ds₁⟩ =[ c ]=> ⟨s₁', m₁', b₁', os₁⟩ →
L ⊢i ⟨s₂, m₂, b, ds₂⟩ =[ c ]=> ⟨s₂', m₂', b₂', os₂⟩ →
PubEquiv L s₁' s₂' ∧ b₁' = b₂' ∧
  (b₁' = false → PubEquiv LA m₁' m₂') ∧    -- <-- 일반화 1
  ds₁ = ds₂                                  -- <-- 일반화 2
```],
  "prefix": ```lean
def Prefix {α : Type} (xs ys : List α) : Prop :=
  ∃ zs, xs ++ zs = ys

theorem prefix_refl {α : Type} {ds : List α} : Prefix ds ds := by
  exists []
  exact List.append_nil ds

theorem prefix_nil {α : Type} (ds : List α) : Prefix [] ds := by
  unfold Prefix
  exists ds

theorem prefix_heads_and_tails {α : Type} {h₁ h₂ : α} {t₁ t₂ : List α}
    (hpre : Prefix (h₁ :: t₁) (h₂ :: t₂)) : h₁ = h₂ ∧ Prefix t₁ t₂ := by
  obtain ⟨zs, hpre⟩ := hpre
  rw [List.cons_append] at hpre
  injection hpre with hh ht
  exact ⟨hh, zs, ht⟩

theorem prefix_heads {α : Type} {h₁ h₂ : α} {t₁ t₂ : List α}
    (hpre : Prefix (h₁ :: t₁) (h₂ :: t₂)) : h₁ = h₂ := by
  exact (prefix_heads_and_tails hpre).1

theorem prefix_or_heads {α : Type} {x y : α} {xs ys : List α}
    (h : Prefix (x :: xs) (y :: ys) ∨ Prefix (y :: ys) (x :: xs)) :
    x = y := by
  rcases h with h | h
  · exact prefix_heads h
  · exact (prefix_heads h).symm

theorem prefix_cons {α : Type} {d : α} {ds₁ ds₂ : List α} :
    Prefix ds₁ ds₂ ↔ Prefix (d :: ds₁) (d :: ds₂) := by
  constructor
  · rintro ⟨zs, rfl⟩
    exists zs
  · intro h
    exact (prefix_heads_and_tails h).2

theorem prefix_app {α : Type} {ds₁ ds₂ ds₀ ds₃ : List α}
    (h : Prefix (ds₁ ++ ds₂) (ds₀ ++ ds₃)) :
    Prefix ds₁ ds₀ ∨ Prefix ds₀ ds₁ := by
  induction ds₁ generalizing ds₀ with
  | nil => exact .inl (prefix_nil _)
  | cons d₁ ds₁' ih =>
    cases ds₀ with
    | nil => exact .inr (prefix_nil _)
    | cons d₀ ds₀' =>
      rw [List.cons_append, List.cons_append] at h
      obtain ⟨heq, hpre⟩ := prefix_heads_and_tails h
      subst heq
      rcases ih hpre with h' | h'
      · exact .inl (prefix_cons.mp h')
      · exact .inr (prefix_cons.mp h')

theorem prefix_append_front {α : Type} {ds₁ ds₂ ds₃ : List α}
    (h : Prefix (ds₁ ++ ds₂) (ds₁ ++ ds₃)) : Prefix ds₂ ds₃ := by
  induction ds₁ with
  | nil => exact h
  | cons d₁ ds₁' ih =>
    rw [List.cons_append, List.cons_append] at h
    exact ih (prefix_cons.mpr h)

theorem app_eq_prefix {α : Type} {ds₁ ds₂ ds₁' ds₂' : List α}
    (h : ds₁ ++ ds₂ = ds₁' ++ ds₂') : Prefix ds₁ ds₁' ∨ Prefix ds₁' ds₁ := by
  induction ds₁ generalizing ds₁' with
  | nil => exact .inl (prefix_nil _)
  | cons h₁ t₁ ih =>
    cases ds₁' with
    | nil => exact .inr (prefix_nil _)
    | cons h₁' t₁' =>
      rw [List.cons_append, List.cons_append] at h
      injection h with hh ht
      subst hh
      rcases ih ht with h' | h'
      · exact .inl (prefix_cons.mp h')
      · exact .inr (prefix_cons.mp h')
```,
  "이상적 의미론은 추측 상수 시간을 강제한다 3": [
아래 증명에서 사용할 택틱 `split4`도 정의합니다. 네 명제의 연언으로 된 목표를 한 번에 네 하위 목표로 나눕니다.
],
  "split4": ```lean
-- 목표 `A ∧ B ∧ C ∧ D`를 네 개의 하위 목표로 나눕니다
scoped macro "split4" : tactic => `(tactic| refine ⟨?_, ?_, ?_, ?_⟩)
```,
  "ct_well_typed_ideal_noninterferent_general": ```lean
theorem ct_well_typed_ideal_noninterferent_general {L LA : LabelMap} {c : Com}
    {s₁ s₂ : State} {m₁ m₂ : Mem} {b : Bool} {s₁' s₂' : State}
    {m₁' m₂' : Mem} {b₁' b₂' : Bool} {os₁ os₂ : Obs} {ds₁ ds₂ : Dirs}
    (hwt : L ;; LA ⊢ct- c)
    (heq : PubEquiv L s₁ s₂)
    (haeq : b = false → PubEquiv LA m₁ m₂)
    (hds : Prefix ds₁ ds₂ ∨ Prefix ds₂ ds₁)
    (heval₁ : L ⊢i ⟨s₁, m₁, b, ds₁⟩ =[ c ]=> ⟨s₁', m₁', b₁', os₁⟩)
    (heval₂ : L ⊢i ⟨s₂, m₂, b, ds₂⟩ =[ c ]=> ⟨s₂', m₂', b₂', os₂⟩) :
    PubEquiv L s₁' s₂' ∧ b₁' = b₂' ∧
      (b₁' = false → PubEquiv LA m₁' m₂') ∧ ds₁ = ds₂ := by
  induction heval₁ generalizing s₂ m₂ s₂' m₂' b₂' os₂ ds₂ with
  | skip =>
    cases heval₂
    exact ⟨heq, rfl, haeq, rfl⟩
  | @asgn s m b e n x h₁ =>
    cases heval₂ with | asgn h₂ =>
    cases hwt with | @asgn _ _ l he hflow =>
    split4
    · subst h₁ h₂
      cases l with
      | «public» =>
        exact pub_equiv_update_public heq (noninterferent_exp heq he)
      | secret =>
        exact pub_equiv_update_secret heq (can_flow_secret_l hflow)
    · rfl
    · exact haeq
    · rfl
  | @seq _ _ _ _ _ _ _ _ _ _ _ _ _ ds₁ ds₂ _ _ ih₁ ih₂ =>
    cases heval₂ with | @seq _ _ _ _ _ _ _ _ _ _ _ _ _ ds₃ ds₄ h₁ h₂ =>
    cases hwt with | seq hwt₁ hwt₂ =>
    have hds₁ : Prefix ds₁ ds₃ ∨ Prefix ds₃ ds₁ := by
      rcases hds with hpre | hpre
      · exact prefix_app hpre
      · exact (prefix_app hpre).symm
    obtain ⟨heq', hb', haeq', rfl⟩ := ih₁ hwt₁ heq haeq hds₁ h₁
    subst hb'
    have hds₂ : Prefix ds₂ ds₄ ∨ Prefix ds₄ ds₂ := by
      rcases hds with hpre | hpre
      · exact .inl (prefix_append_front hpre)
      · exact .inr (prefix_append_front hpre)
    obtain ⟨heq'', hb'', haeq'', rfl⟩ := ih₂ hwt₂ heq' haeq' hds₂ h₂
    exact ⟨heq'', hb'', haeq'', rfl⟩
  | @cond s _ _ _ _ _ be c₁ c₂ _ ds _ ih =>
    cases heval₂ with
    | @cond _ _ _ _ _ _ _ _ _ _ ds' h₂ =>
      cases hwt with | cond hb hwt₁ hwt₂ =>
      have hwt' : L ;; LA ⊢ct- (if notZero (be.eval s) then c₁ else c₂) := by
        split
        · exact hwt₁
        · exact hwt₂
      have hds' : Prefix ds ds' ∨ Prefix ds' ds := by
        rcases hds with hpre | hpre
        · exact .inl (prefix_cons.mpr hpre)
        · exact .inr (prefix_cons.mpr hpre)
      rw [← noninterferent_exp heq hb] at h₂
      obtain ⟨heq', hb', haeq', rfl⟩ := ih hwt' heq haeq hds' h₂
      exact ⟨heq', hb', haeq', rfl⟩
    | condF _ =>
      -- `IdealEval.condF`: 모순
      cases prefix_or_heads hds
  | @condF s _ m _ _ be c₁ c₂ _ ds _ ih =>
    cases heval₂ with
    | cond _ =>
      -- `IdealEval.cond`: 모순
      cases prefix_or_heads hds
    | @condF _ _ _ m₂ _ _ _ _ _ ds' h₂ =>
      -- `cond`와 비슷함
      cases hwt with | cond hb hwt₁ hwt₂ =>
      have hwt' : L ;; LA ⊢ct- (if notZero (be.eval s) then c₂ else c₁) := by
        split
        · exact hwt₂
        · exact hwt₁
      have hds' : Prefix ds ds' ∨ Prefix ds' ds := by
        rcases hds with hpre | hpre
        · exact .inl (prefix_cons.mpr hpre)
        · exact .inr (prefix_cons.mpr hpre)
      rw [← noninterferent_exp heq hb] at h₂
      have haeq' : true = false → PubEquiv LA m m₂ := by -- <- 유일한 차이점
        intro hc
        cases hc
      obtain ⟨heq', hb', _, rfl⟩ := ih hwt' heq haeq' hds' h₂
      exact ⟨heq', hb', (fun hc => by cases hc), rfl⟩
  | whileDo _ ih =>
    cases heval₂ with | whileDo h₂ =>
    cases hwt with | whileDo hb hwt₁ =>
    exact ih (.cond hb (.seq hwt₁ (.whileDo hb hwt₁)) .skip) heq haeq hds h₂
  | @aLoad s m b x a ie i hi _ =>
    cases heval₂ with
    | aLoad hi₂ _ =>
      cases hwt with | aLoad hip hflow =>
      split4
      · cases hLx : L[x] with
        | «public» =>
          apply pub_equiv_update_public heq
          cases b with
          | true => rfl
          | false =>
            simp only [Bool.false_and, Bool.false_eq_true, ↓reduceIte]
            rcases can_flow_true_iff.mp hflow with hLA | hLx'
            · subst hi hi₂
              rw [haeq rfl a hLA, noninterferent_exp heq hip]
            · rw [hLx] at hLx'
              cases hLx'
        | secret => exact pub_equiv_update_secret heq hLx
      · rfl
      · exact haeq
      · rfl
    | aLoadU _ _ _ =>
      -- `IdealEval.aLoadU`: 모순
      cases prefix_or_heads hds
  | @aLoadU s m x a ie i a' i' _ _ _ =>
    cases heval₂ with
    | aLoad _ _ =>
      -- `IdealEval.aLoad`: 모순
      cases prefix_or_heads hds
    | aLoadU _ _ _ =>
      split4
      · cases hLx : L[x] with
        | «public» =>
          apply pub_equiv_update_public heq
          rfl
        | secret => exact pub_equiv_update_secret heq hLx
      · rfl
      · intro hc
        cases hc
      · rw [prefix_or_heads hds]
  | @aStore s m b a ie i e n hn hi _ =>
    cases heval₂ with
    | aStore hn₂ hi₂ _ =>
      cases hwt with | @aStore _ _ _ l hip he hflow =>
      split4
      · exact heq
      · rfl
      · intro hb
        subst hn hn₂ hi hi₂
        cases hLA : LA[a] with
        | «public» =>
          rw [haeq hb a hLA]
          cases l with
          | «public» =>
            apply pub_equiv_update_public (haeq hb)
            rw [noninterferent_exp heq hip, noninterferent_exp heq he]
          | secret =>
            rw [hLA] at hflow
            cases hflow
        | secret =>
          exact pub_equiv_update_secret (haeq hb) hLA
      · rfl
    | aStoreU _ _ _ _ =>
      -- `IdealEval.aStoreU`: 모순
      cases prefix_or_heads hds
  | aStoreU _ _ _ _ =>
    cases heval₂ with
    | aStore _ _ _ =>
      -- `IdealEval.aStore`: 모순
      cases prefix_or_heads hds
    | aStoreU _ _ _ _ =>
      split4
      · exact heq
      · rfl
      · intro hc
        cases hc
      · rw [prefix_or_heads hds]
```,
  "ct_well_typed_ideal_noninterferent": ```lean
theorem ct_well_typed_ideal_noninterferent {L LA : LabelMap} {c : Com}
    {s₁ s₂ : State} {m₁ m₂ : Mem} {b : Bool} {s₁' s₂' : State}
    {m₁' m₂' : Mem} {b₁' b₂' : Bool} {os₁ os₂ : Obs} {ds : Dirs}
    (hwt : L ;; LA ⊢ct- c)
    (heq : PubEquiv L s₁ s₂)
    (haeq : b = false → PubEquiv LA m₁ m₂)
    (heval₁ : L ⊢i ⟨s₁, m₁, b, ds⟩ =[ c ]=> ⟨s₁', m₁', b₁', os₁⟩)
    (heval₂ : L ⊢i ⟨s₂, m₂, b, ds⟩ =[ c ]=> ⟨s₂', m₂', b₂', os₂⟩) :
    PubEquiv L s₁' s₂' ∧ b₁' = b₂' ∧ (b₁' = false → PubEquiv LA m₁' m₂') := by
  obtain ⟨heq', hb', haeq', _⟩ :=
    ct_well_typed_ideal_noninterferent_general hwt heq haeq
      (.inl prefix_refl) heval₁ heval₂
  exact ⟨heq', hb', haeq'⟩
```,
  "ct_well_typed_ideal_same_dirs": ```lean
theorem ct_well_typed_ideal_same_dirs {L LA : LabelMap}
    {s₁ s₂ : State} {m₁ m₂ : Mem} {b : Bool} {ds₁ ds₂ : Dirs} {c : Com}
    {s₁' s₂' : State} {m₁' m₂' : Mem} {b₁ b₂ : Bool} {os₁ os₂ : Obs}
    {ds₁' ds₂' : Dirs}
    (hds : ds₂ ++ ds₂' = ds₁ ++ ds₁')
    (hwt : L ;; LA ⊢ct- c)
    (heq : PubEquiv L s₁ s₂)
    (haeq : b = false → PubEquiv LA m₁ m₂)
    (heval₁ : L ⊢i ⟨s₁, m₁, b, ds₁⟩ =[ c ]=> ⟨s₁', m₁', b₁, os₁⟩)
    (heval₂ : L ⊢i ⟨s₂, m₂, b, ds₂⟩ =[ c ]=> ⟨s₂', m₂', b₂, os₂⟩) :
    ds₁ = ds₂ ∧ ds₁' = ds₂' := by
  have hpre := app_eq_prefix hds.symm
  obtain ⟨_, _, _, rfl⟩ :=
    ct_well_typed_ideal_noninterferent_general hwt heq haeq hpre heval₁ heval₂
  exact ⟨rfl, (List.append_cancel_left hds).symm⟩
```,
  "ideal_spec_ct_secure": ```lean
theorem ideal_spec_ct_secure {L LA : LabelMap} {c : Com}
    {s₁ s₂ : State} {m₁ m₂ : Mem} {b : Bool} {s₁' s₂' : State}
    {m₁' m₂' : Mem} {b₁' b₂' : Bool} {os₁ os₂ : Obs} {ds : Dirs}
    (hwt : L ;; LA ⊢ct- c)
    (heq : PubEquiv L s₁ s₂)
    (haeq : b = false → PubEquiv LA m₁ m₂)
    (heval₁ : L ⊢i ⟨s₁, m₁, b, ds⟩ =[ c ]=> ⟨s₁', m₁', b₁', os₁⟩)
    (heval₂ : L ⊢i ⟨s₂, m₂, b, ds⟩ =[ c ]=> ⟨s₂', m₂', b₂', os₂⟩) :
    os₁ = os₂ := by
  induction heval₁ generalizing s₂ m₂ s₂' m₂' b₂' os₂ with
  | skip =>
    cases heval₂
    rfl
  | asgn _ =>
    cases heval₂
    rfl
  | @seq _ _ _ _ _ _ _ _ _ _ _ _ _ ds₁ ds₂ h₁ _ ih₁ ih₂ =>
    generalize hds : ds₁ ++ ds₂ = dsx at heval₂
    cases heval₂ with | seq h₁' h₂' =>
    cases hwt with | seq hwt₁ hwt₂ =>
    obtain ⟨rfl, rfl⟩ := ct_well_typed_ideal_same_dirs hds.symm hwt₁ heq haeq h₁ h₁'
    obtain ⟨heq', rfl, haeq'⟩ := ct_well_typed_ideal_noninterferent hwt₁ heq haeq h₁ h₁'
    rw [ih₁ hwt₁ heq haeq h₁', ih₂ hwt₂ heq' haeq' h₂']
  | @cond s _ _ _ _ _ be c₁ c₂ _ _ _ ih =>
    cases heval₂ with | cond h₂ =>
    cases hwt with | cond hb hwt₁ hwt₂ =>
    rw [← noninterferent_exp heq hb] at h₂ ⊢
    rw [ih _ heq haeq h₂]
    split
    · exact hwt₁
    · exact hwt₂
  | @condF s _ _ _ _ be c₁ c₂ _ _ _ ih =>
    cases heval₂ with | condF h₂ =>
    cases hwt with | cond hb hwt₁ hwt₂ =>
    rw [← noninterferent_exp heq hb] at h₂ ⊢
    rw [ih _ heq (fun hc => by cases hc) h₂]
    split
    · exact hwt₂
    · exact hwt₁
  | whileDo _ ih =>
    cases heval₂ with | whileDo h₂ =>
    cases hwt with | whileDo hb hwt₁ =>
    exact ih (.cond hb (.seq hwt₁ (.whileDo hb hwt₁)) .skip) heq haeq h₂
  | aLoad hi _ =>
    cases heval₂ with | aLoad hi₂ _ =>
    cases hwt with | aLoad hip _ =>
    rw [← hi, ← hi₂, noninterferent_exp heq hip]
  | aLoadU hi _ _ =>
    cases heval₂ with | aLoadU hi₂ _ _ =>
    cases hwt with | aLoad hip _ =>
    rw [← hi, ← hi₂, noninterferent_exp heq hip]
  | aStore _ hi _ =>
    cases heval₂ with | aStore _ hi₂ _ =>
    cases hwt with | aStore hip _ _ =>
    rw [← hi, ← hi₂, noninterferent_exp heq hip]
  | aStoreU _ hi _ _ =>
    cases heval₂ with | aStoreU _ hi₂ _ _ =>
    cases hwt with | aStore hip _ _ =>
    rw [← hi, ← hi₂, noninterferent_exp heq hip]
```,
  "이상적 의미론은 추측 상수 시간을 강제한다 4": [
=== 이상적 의미론에서 추측 의미론으로 가는 컴파일러로서 `selSlh`의 정확성 <secf-SpecCT--2-9>
],
  "이상적 의미론은 추측 상수 시간을 강제한다 5": ```
⟨s, m, b, ds⟩ =[ ~(selSlh L c) ]=> ⟨s', m', b', os⟩ →
  L ⊢i ⟨s, m, b, ds⟩ =[ c ]=> ⟨(msf →ₜ s[msf] ; s'), m', b', os⟩
```,
  "e_unused": ```lean
def EUnused (x : Ident) (e : Exp) : Prop :=
  match e with
  | .num _ => True
  | .id y => y ≠ x
  | .bin _ e₁ e₂ => EUnused x e₁ ∧ EUnused x e₂
  | exp {b ? e₁ : e₂} => EUnused x b ∧ EUnused x e₁ ∧ EUnused x e₂

def Unused (x : Ident) (c : Com) : Prop :=
  match c with
  | com {skip} => True
  | com {y := e} => y ≠ x ∧ EUnused x e
  | com {c₁; c₂} => Unused x c₁ ∧ Unused x c₂
  | com {if (be) {c₁} else {c₂}} =>
    EUnused x be ∧ Unused x c₁ ∧ Unused x c₂
  | com {while (be) {c}} => EUnused x be ∧ Unused x c
  | .aLoad y _ i => y ≠ x ∧ EUnused x i
  | .aStore _ i e => EUnused x i ∧ EUnused x e
```,
  "com_size": ```lean
def comSize (c : Com) : Nat :=
  match c with
  | com {c₁; c₂} => 1 + comSize c₁ + comSize c₂
  | .cond _ ct cf => 1 + max (comSize ct) (comSize cf)
  | .whileDo _ cw => 1 + comSize cw
  | com {skip} => 1
  | _ => 1

def size (c : Com) (ds : Dirs) : Nat := comSize c + ds.length
```,
  "size_ind": [
```lean
#check @WellFounded.induction
#check @measure

theorem size_ind (P : Com → Dirs → Prop)
    (h : ∀ c ds, (∀ c' ds', size c' ds' < size c ds → P c' ds') → P c ds)
    (c : Com) (ds : Dirs) : P c ds := by
  let P' : Com × Dirs → Prop := fun cds => P cds.1 cds.2
  show P' (c, ds)
  apply (measure fun cds : Com × Dirs => size cds.1 cds.2).wf.induction
  intro ⟨c, ds⟩ ih
  apply h
  intro c' ds' hlt
  exact ih (c', ds') hlt
```

#output(severity: "information", ```
@WellFounded.induction : ∀ {α : Sort u_1} {r : α → α → Prop},
  WellFounded r → ∀ {C : α → Prop} (a : α), (∀ (x : α), (∀ (y : α), r y x → C y) → C x) → C a
```)

#output(severity: "information", ```
@measure : {α : Sort u_1} → (α → Nat) → WellFoundedRelation α
```)
],
  "size_decreasing": ```lean
theorem size_decreasing {c₁ : Com} {ds₁ : Dirs} {c₂ : Com} {ds₂ : Dirs}
    (h : (comSize c₁ < comSize c₂ ∧ ds₁.length ≤ ds₂.length) ∨
      (comSize c₁ ≤ comSize c₂ ∧ ds₁.length < ds₂.length)) :
    size c₁ ds₁ < size c₂ ds₂ := by
  unfold size
  omega
```,
  "size_auto": ```lean
scoped macro "size_auto" : tactic => `(tactic| (
  apply size_decreasing
  first
  | (left
     constructor <;>
       (try simp only [comSize, List.length_append, List.length_cons,
         List.length_nil]) <;>
       omega)
  | (right
     constructor <;>
       (try simp only [comSize, List.length_append, List.length_cons,
         List.length_nil]) <;>
       omega)))
```,
  "sel_slh_flag_prop": ```lean
def SelSlhFlagProp (c : Com) (ds : Dirs) : Prop :=
  ∀ (L : LabelMap) (s : State) (m : Mem) (b : Bool) (s' : State) (m' : Mem)
    (b' : Bool) (os : Obs),
    Unused msf c →
    s[msf] = (if b then 1 else 0) →
    ⟨s, m, b, ds⟩ =[ ~(selSlh L c) ]=> ⟨s', m', b', os⟩ →
    s'[msf] = (if b' then 1 else 0)
```,
  "sel_slh_flag": ```lean
theorem sel_slh_flag (c : Com) (ds : Dirs) : SelSlhFlagProp c ds := by
  induction c, ds using size_ind with | h c ds ih =>
  unfold SelSlhFlagProp at ih ⊢
  intro L s m b s' m' b' os hunused hstb heval
  cases c with
  | skip =>
    cases heval
    exact hstb
  | asgn x e =>
    cases heval
    rw [TotalMap.update_neq hunused.1]
    exact hstb
  | seq c₁ c₂ =>
    cases heval with | @seq _ _ _ _ _ _ _ _ _ _ _ _ _ ds₁ ds₂ h₁ h₂ =>
    have hstb' := ih c₁ ds₁ (by size_auto) L _ _ _ _ _ _ _ hunused.1 hstb h₁
    exact ih c₂ ds₂ (by size_auto) L _ _ _ _ _ _ _ hunused.2 hstb' h₂
  | cond be c₁ c₂ =>
    cases heval with
    | cond h =>
      -- `SpecEval.cond`
      rcases Bool.eq_false_or_eq_true (notZero (be.eval s)) with hbe | hbe
      · simp only [hbe, ↓reduceIte] at h
        cases h with | @seq _ _ _ _ _ _ _ _ _ _ _ _ _ _ ds₂ h₁ h₂ =>
        cases h₁ with | asgn h₁ =>
        apply ih c₁ ds₂ (by size_auto) L _ _ _ _ _ _ _ hunused.2.1 _ h₂
        rw [TotalMap.update_eq, ← h₁]
        simp only [Exp.eval, hbe, ↓reduceIte]
        exact hstb
      · -- 참인 경우와 비슷함
        simp only [hbe, Bool.false_eq_true, ↓reduceIte] at h
        cases h with | @seq _ _ _ _ _ _ _ _ _ _ _ _ _ _ ds₂ h₁ h₂ =>
        cases h₁ with | asgn h₁ =>
        apply ih c₂ ds₂ (by size_auto) L _ _ _ _ _ _ _ hunused.2.2 _ h₂
        rw [TotalMap.update_eq, ← h₁]
        simp only [Exp.eval, hbe, Bool.false_eq_true, ↓reduceIte]
        exact hstb
    | condF h =>
      -- `SpecEval.condF`: `SpecEval.cond`의 경우와 비슷함
      rcases Bool.eq_false_or_eq_true (notZero (be.eval s)) with hbe | hbe
      · simp only [hbe, ↓reduceIte] at h
        cases h with | @seq _ _ _ _ _ _ _ _ _ _ _ _ _ _ ds₂ h₁ h₂ =>
        cases h₁ with | asgn h₁ =>
        apply ih c₂ ds₂ (by size_auto) L _ _ _ _ _ _ _ hunused.2.2 _ h₂
        rw [TotalMap.update_eq, ← h₁]
        simp only [Exp.eval, hbe, ↓reduceIte]
      · simp only [hbe, Bool.false_eq_true, ↓reduceIte] at h
        cases h with | @seq _ _ _ _ _ _ _ _ _ _ _ _ _ _ ds₂ h₁ h₂ =>
        cases h₁ with | asgn h₁ =>
        apply ih c₁ ds₂ (by size_auto) L _ _ _ _ _ _ _ hunused.2.1 _ h₂
        rw [TotalMap.update_eq, ← h₁]
        simp only [Exp.eval, hbe, Bool.false_eq_true, ↓reduceIte]
  | whileDo be c =>
    cases heval with | seq h₁ h₂ =>
    cases h₁ with | whileDo h₁ =>
    cases h₁ with
    | cond h =>
      -- 추측 실행이 아닌 경우
      rcases Bool.eq_false_or_eq_true (notZero (be.eval s)) with hbe | hbe
      · simp only [hbe, ↓reduceIte] at h
        cases h with | @seq _ _ _ _ _ _ _ _ _ _ _ _ _ ds₃ ds₄ h₃ h₄ =>
        have hwhile := SpecEval.seq h₄ h₂
        apply ih _ _ (by size_auto) L _ _ _ _ _ _ _ hunused _ hwhile
        cases h₃ with | @seq _ _ _ _ _ _ _ _ _ _ _ _ _ _ ds₆ h₅ h₆ =>
        cases h₅ with | asgn h₅ =>
        apply ih c ds₆ (by size_auto) L _ _ _ _ _ _ _ hunused.2 _ h₆
        rw [TotalMap.update_eq, ← h₅]
        simp only [Exp.eval, hbe, ↓reduceIte]
        exact hstb
      · simp only [hbe, Bool.false_eq_true, ↓reduceIte] at h
        cases h
        cases h₂ with | asgn h₂ =>
        rw [TotalMap.update_eq, ← h₂]
        simp only [Exp.eval, hbe, Bool.false_eq_true, ↓reduceIte]
        exact hstb
    | condF h =>
      -- 추측 실행인 경우: 추측 실행이 아닌 경우와 비슷함
      rcases Bool.eq_false_or_eq_true (notZero (be.eval s)) with hbe | hbe
      · simp only [hbe, ↓reduceIte] at h
        cases h
        cases h₂ with | asgn h₂ =>
        rw [TotalMap.update_eq, ← h₂]
        simp only [Exp.eval, hbe, ↓reduceIte]
      · simp only [hbe, Bool.false_eq_true, ↓reduceIte] at h
        cases h with | @seq _ _ _ _ _ _ _ _ _ _ _ _ _ ds₃ ds₄ h₃ h₄ =>
        have hwhile := SpecEval.seq h₄ h₂
        apply ih _ _ (by size_auto) L _ _ _ _ _ _ _ hunused _ hwhile
        cases h₃ with | @seq _ _ _ _ _ _ _ _ _ _ _ _ _ _ ds₆ h₅ h₆ =>
        cases h₅ with | asgn h₅ =>
        apply ih c ds₆ (by size_auto) L _ _ _ _ _ _ _ hunused.2 _ h₆
        rw [TotalMap.update_eq, ← h₅]
        simp only [Exp.eval, hbe, Bool.false_eq_true, ↓reduceIte]
  | aLoad x a i =>
    cases hLx : L[x] with
    | «public» =>
      simp only [selSlh, hLx, Label.eqb_refl, ↓reduceIte] at heval
      cases heval with | seq h₁ h₂ =>
      cases h₂
      rw [TotalMap.update_neq hunused.1]
      cases h₁ <;> (rw [TotalMap.update_neq hunused.1]; exact hstb)
    | secret =>
      simp +decide only [selSlh, hLx, ↓reduceIte] at heval
      cases heval <;> (rw [TotalMap.update_neq hunused.1]; exact hstb)
  | aStore a i e =>
    cases heval <;> exact hstb
```,
  "eval_unused_update": ```lean
theorem eval_unused_update {x : Ident} {s : State} {n : Nat} {e : Exp}
    (h : EUnused x e) : e.eval (x →ₜ n ; s) = e.eval s := by
  induction e with
  | num => rfl
  | id y => exact TotalMap.update_neq (Ne.symm h) n
  | bin _ e₁ e₂ ih₁ ih₂ =>
    obtain ⟨h₁, h₂⟩ := h
    simp only [Exp.eval]
    rw [ih₁ h₁, ih₂ h₂]
  | ctIf b e₁ e₂ ih ih₁ ih₂ =>
    obtain ⟨hb, h₁, h₂⟩ := h
    simp only [Exp.eval]
    rw [ih hb, ih₁ h₁, ih₂ h₂]

theorem ideal_unused_overwrite {L : LabelMap} {s : State} {m : Mem} {b : Bool}
    {ds : Dirs} {c : Com} {s' : State} {m' : Mem} {b' : Bool} {os : Obs}
    {x : Ident} {n : Nat}
    (hu : Unused x c)
    (h : L ⊢i ⟨s, m, b, ds⟩ =[ c ]=> ⟨s', m', b', os⟩) :
    L ⊢i ⟨(x →ₜ n ; s), m, b, ds⟩ =[ c ]=> ⟨(x →ₜ n ; s'), m', b', os⟩ := by
  induction h with
  | skip => exact .skip
  | asgn h =>
    obtain ⟨hy, he⟩ := hu
    rw [TotalMap.update_permute (Ne.symm hy)]
    apply IdealEval.asgn
    rw [eval_unused_update he]
    exact h
  | seq _ _ ih₁ ih₂ =>
    exact .seq (ih₁ hu.1) (ih₂ hu.2)
  | @cond s _ _ _ _ _ be c₁ c₂ _ _ _ ih =>
    obtain ⟨hbe, h₁, h₂⟩ := hu
    rw [← eval_unused_update (n := n) hbe]
    apply IdealEval.cond
    rw [eval_unused_update hbe]
    apply ih
    split
    · exact h₁
    · exact h₂
  | @condF s _ _ _ _ be c₁ c₂ _ _ _ ih =>
    obtain ⟨hbe, h₁, h₂⟩ := hu
    rw [← eval_unused_update (n := n) hbe]
    apply IdealEval.condF
    rw [eval_unused_update hbe]
    apply ih
    split
    · exact h₂
    · exact h₁
  | whileDo _ ih =>
    obtain ⟨hbe, hc⟩ := hu
    exact .whileDo (ih ⟨hbe, ⟨hc, hbe, hc⟩, trivial⟩)
  | aLoad hi hlt =>
    obtain ⟨hy, hie⟩ := hu
    rw [TotalMap.update_permute (Ne.symm hy)]
    apply IdealEval.aLoad _ hlt
    rw [eval_unused_update hie]
    exact hi
  | aLoadU hi hge hlt =>
    obtain ⟨hy, hie⟩ := hu
    rw [TotalMap.update_permute (Ne.symm hy)]
    apply IdealEval.aLoadU _ hge hlt
    rw [eval_unused_update hie]
    exact hi
  | aStore hn hi hlt =>
    obtain ⟨hie, he⟩ := hu
    apply IdealEval.aStore _ _ hlt
    · rw [eval_unused_update he]
      exact hn
    · rw [eval_unused_update hie]
      exact hi
  | aStoreU hn hi hge hlt =>
    obtain ⟨hie, he⟩ := hu
    apply IdealEval.aStoreU _ _ hge hlt
    · rw [eval_unused_update he]
      exact hn
    · rw [eval_unused_update hie]
      exact hi

theorem ideal_unused_update {L : LabelMap} {s : State} {m : Mem} {b : Bool}
    {ds : Dirs} {c : Com} {s' : State} {m' : Mem} {b' : Bool} {os : Obs}
    {x : Ident} {n : Nat}
    (hu : Unused x c)
    (heval : L ⊢i ⟨(x →ₜ n ; s), m, b, ds⟩ =[ c ]=> ⟨(x →ₜ n ; s'), m', b', os⟩) :
    L ⊢i ⟨s, m, b, ds⟩ =[ c ]=> ⟨(x →ₜ s[x] ; s'), m', b', os⟩ := by
  have h := ideal_unused_overwrite (n := s[x]) hu heval
  rw [TotalMap.update_shadow, TotalMap.update_shadow,
    TotalMap.update_same] at h
  exact h

theorem ideal_unused_update_rev {L : LabelMap} {s : State} {m : Mem}
    {b : Bool} {ds : Dirs} {c : Com} {s' : State} {m' : Mem} {b' : Bool}
    {os : Obs} {x : Ident} {n : Nat}
    (hu : Unused x c)
    (h : L ⊢i ⟨s, m, b, ds⟩ =[ c ]=> ⟨(x →ₜ s[x] ; s'), m', b', os⟩) :
    L ⊢i ⟨(x →ₜ n ; s), m, b, ds⟩ =[ c ]=> ⟨(x →ₜ n ; s'), m', b', os⟩ := by
  have h' := ideal_unused_overwrite (n := n) hu h
  rw [TotalMap.update_shadow] at h'
  exact h'
```,
  "sel_slh_compiler_correctness_prop": ```lean
def SelSlhCompilerCorrectnessProp (c : Com) (ds : Dirs) : Prop :=
  ∀ (L : LabelMap) (s : State) (m : Mem) (b : Bool) (s' : State) (m' : Mem)
    (b' : Bool) (os : Obs),
    Unused msf c →
    s[msf] = (if b then 1 else 0) →
    ⟨s, m, b, ds⟩ =[ ~(selSlh L c) ]=> ⟨s', m', b', os⟩ →
    L ⊢i ⟨s, m, b, ds⟩ =[ c ]=> ⟨(msf →ₜ s[msf] ; s'), m', b', os⟩

theorem sel_slh_compiler_correctness (c : Com) (ds : Dirs) :
    SelSlhCompilerCorrectnessProp c ds := by
  induction c, ds using size_ind with | h c ds ih =>
  unfold SelSlhCompilerCorrectnessProp at ih ⊢
  intro L s m b s' m' b' os hunused hstb heval
  cases c with
  | skip =>
    cases heval
    rw [TotalMap.update_same]
    exact .skip
  | asgn x e =>
    cases heval with | asgn h =>
    rw [TotalMap.update_permute (Ne.symm hunused.1), TotalMap.update_same]
    exact .asgn h
  | seq c₁ c₂ =>
    cases heval with | @seq _ _ _ _ _ _ _ _ _ _ _ _ _ ds₁ ds₂ h₁ h₂ =>
    apply IdealEval.seq
    · exact ih c₁ ds₁ (by size_auto) L _ _ _ _ _ _ _ hunused.1 hstb h₁
    · have hstb' := sel_slh_flag c₁ ds₁ L _ _ _ _ _ _ _ hunused.1 hstb h₁
      have h₂' := ih c₂ ds₂ (by size_auto) L _ _ _ _ _ _ _ hunused.2 hstb' h₂
      exact ideal_unused_update_rev hunused.2 h₂'
  | cond be c₁ c₂ =>
    cases heval with
    | cond h =>
      -- 추측 실행이 아닌 경우
      apply IdealEval.cond
      rcases Bool.eq_false_or_eq_true (notZero (be.eval s)) with hbe | hbe
      · simp only [hbe, ↓reduceIte] at h ⊢
        cases h with | @seq _ _ _ _ _ _ _ _ _ _ _ _ _ _ ds₂ h₁ h₂ =>
        cases h₁ with | asgn h₁ =>
        simp only [Exp.eval, hbe, ↓reduceIte] at h₁
        rw [← h₁, TotalMap.update_same] at h₂
        exact ih c₁ ds₂ (by size_auto) L _ _ _ _ _ _ _ hunused.2.1 hstb h₂
      · -- 참인 경우와 비슷함
        simp only [hbe, Bool.false_eq_true, ↓reduceIte] at h ⊢
        cases h with | @seq _ _ _ _ _ _ _ _ _ _ _ _ _ _ ds₂ h₁ h₂ =>
        cases h₁ with | asgn h₁ =>
        simp only [Exp.eval, hbe, Bool.false_eq_true, ↓reduceIte] at h₁
        rw [← h₁, TotalMap.update_same] at h₂
        exact ih c₂ ds₂ (by size_auto) L _ _ _ _ _ _ _ hunused.2.2 hstb h₂
    | condF h =>
      -- 추측 실행인 경우
      apply IdealEval.condF
      rcases Bool.eq_false_or_eq_true (notZero (be.eval s)) with hbe | hbe
      · simp only [hbe, ↓reduceIte] at h ⊢
        cases h with | @seq _ _ _ _ _ _ _ _ _ _ _ _ _ _ ds₂ h₁ h₂ =>
        cases h₁ with | asgn h₁ =>
        simp only [Exp.eval, hbe, ↓reduceIte] at h₁
        subst h₁
        have h₂' := ih c₂ ds₂ (by size_auto) L _ _ _ _ _ _ _ hunused.2.2
          (by rw [TotalMap.update_eq]; rfl) h₂
        rw [TotalMap.update_eq] at h₂'
        exact ideal_unused_update hunused.2.2 h₂'
      · -- 참인 경우와 비슷함
        simp only [hbe, Bool.false_eq_true, ↓reduceIte] at h ⊢
        cases h with | @seq _ _ _ _ _ _ _ _ _ _ _ _ _ _ ds₂ h₁ h₂ =>
        cases h₁ with | asgn h₁ =>
        simp only [Exp.eval, hbe, Bool.false_eq_true, ↓reduceIte] at h₁
        subst h₁
        have h₂' := ih c₁ ds₂ (by size_auto) L _ _ _ _ _ _ _ hunused.2.1
          (by rw [TotalMap.update_eq]; rfl) h₂
        rw [TotalMap.update_eq] at h₂'
        exact ideal_unused_update hunused.2.1 h₂'
  | whileDo be c =>
    cases heval with | seq h₁ h₂ =>
    apply IdealEval.whileDo
    cases h₁ with | whileDo h₁ =>
    cases h₁ with
    | cond h =>
      -- 추측 실행이 아닌 경우
      cases h₂ with | asgn h₂ =>
      rw [List.append_nil, List.append_nil]
      apply IdealEval.cond
      rcases Bool.eq_false_or_eq_true (notZero (be.eval s)) with hbe | hbe
      · simp only [hbe, ↓reduceIte] at h ⊢
        cases h with | @seq _ _ _ _ _ _ _ _ _ _ _ _ _ ds₃ ds₄ h₃ h₄ =>
        cases h₃ with | @seq _ _ _ _ _ _ _ _ _ _ _ _ _ _ ds₆ h₅ h₆ =>
        cases h₅ with | asgn h₅ =>
        simp only [Exp.eval, hbe, ↓reduceIte] at h₅
        rw [← h₅, TotalMap.update_same] at h₆
        have hwhile := SpecEval.seq h₄ (.asgn (x := msf) h₂)
        rw [List.append_nil, List.append_nil] at hwhile
        apply IdealEval.seq
        · exact ih c ds₆ (by size_auto) L _ _ _ _ _ _ _ hunused.2 hstb h₆
        · have hstb' := sel_slh_flag c ds₆ L _ _ _ _ _ _ _ hunused.2 hstb h₆
          have hwhile' := ih _ _ (by size_auto) L _ _ _ _ _ _ _ hunused hstb'
            hwhile
          exact ideal_unused_update_rev hunused hwhile'
      · simp only [hbe, Bool.false_eq_true, ↓reduceIte] at h ⊢
        cases h
        simp only [Exp.eval, hbe, Bool.false_eq_true, ↓reduceIte] at h₂
        rw [← h₂, TotalMap.update_same, TotalMap.update_same]
        exact .skip
    | condF h =>
      -- 추측 실행인 경우: 추측 실행이 아닌 경우와 비슷함
      cases h₂ with | asgn h₂ =>
      rw [List.append_nil, List.append_nil]
      apply IdealEval.condF
      rcases Bool.eq_false_or_eq_true (notZero (be.eval s)) with hbe | hbe
      · simp only [hbe, ↓reduceIte] at h ⊢
        cases h
        simp only [Exp.eval, hbe, ↓reduceIte] at h₂
        rw [← h₂, TotalMap.update_shadow, TotalMap.update_same]
        exact .skip
      · simp only [hbe, Bool.false_eq_true, ↓reduceIte] at h ⊢
        cases h with | @seq _ _ _ _ _ _ _ _ _ _ _ _ _ ds₃ ds₄ h₃ h₄ =>
        cases h₃ with | @seq _ _ _ _ _ _ _ _ _ _ _ _ _ _ ds₆ h₅ h₆ =>
        cases h₅ with | asgn h₅ =>
        simp only [Exp.eval, hbe, Bool.false_eq_true, ↓reduceIte] at h₅
        subst h₅
        have hwhile := SpecEval.seq h₄ (.asgn (x := msf) h₂)
        rw [List.append_nil, List.append_nil] at hwhile
        apply IdealEval.seq
        · have h₆' := ih c ds₆ (by size_auto) L _ _ _ _ _ _ _ hunused.2
            (by rw [TotalMap.update_eq]; rfl) h₆
          rw [TotalMap.update_eq] at h₆'
          exact ideal_unused_update hunused.2 h₆'
        · have hstb' := sel_slh_flag c ds₆ L _ _ _ _ _ _ _ hunused.2
            (by rw [TotalMap.update_eq]; rfl) h₆
          have hwhile' := ih _ _ (by size_auto) L _ _ _ _ _ _ _ hunused hstb'
            hwhile
          exact ideal_unused_update_rev hunused hwhile'
  | aLoad x a i =>
    cases hLx : L[x] with
    | «public» =>
      simp only [selSlh, hLx, Label.eqb_refl, ↓reduceIte] at heval
      cases heval with | seq h₁ h₂ =>
      cases h₂ with | asgn h₂ =>
      rw [List.append_nil, List.append_nil]
      cases h₁ with
      | @aLoad _ _ _ _ _ _ i₀ hi hlt =>
        -- `IdealEval.aLoad`
        have hmsf : (x →ₜ m[a].[i₀] ; s)[msf] = if b then 1 else 0 := by
          rw [TotalMap.update_neq hunused.1]
          exact hstb
        have hv : (exp {(msf ≠ 0) ? 0 : x}).eval (x →ₜ m[a].[i₀] ; s) =
            if b && (L[x] == .public) then 0 else m[a].[i₀] := by
          simp only [Exp.eval, Exp.neq, Exp.not, Exp.impl, Exp.eq, Exp.fls, hmsf,
            TotalMap.update_eq, hLx]
          cases b <;> rfl
        rw [← h₂, hv, TotalMap.update_shadow,
          TotalMap.update_permute (Ne.symm hunused.1), TotalMap.update_same]
        exact .aLoad hi hlt
      | @aLoadU _ _ _ _ _ _ a' i' hi hge hlt =>
        -- `IdealEval.aLoadU`
        have hmsf : (x →ₜ m[a'].[i'] ; s)[msf] = 1 := by
          rw [TotalMap.update_neq hunused.1]
          exact hstb
        have hv : (exp {(msf ≠ 0) ? 0 : x}).eval (x →ₜ m[a'].[i'] ; s) =
            if L[x] == .public then 0 else m[a'].[i'] := by
          simp only [Exp.eval, Exp.neq, Exp.not, Exp.impl, Exp.eq, Exp.fls, hmsf,
            TotalMap.update_eq, hLx]
          rfl
        rw [← h₂, hv, TotalMap.update_shadow,
          TotalMap.update_permute (Ne.symm hunused.1), TotalMap.update_same]
        exact .aLoadU hi hge hlt
    | secret =>
      simp +decide only [selSlh, hLx, ↓reduceIte] at heval
      cases heval with
      | @aLoad _ _ _ _ _ _ i₀ hi hlt =>
        -- `SpecEval.aLoad`
        have hv : (if b && (L[x] == .public) then 0 else m[a].[i₀]) = m[a].[i₀] := by
          rw [hLx]
          cases b <;> rfl
        rw [TotalMap.update_permute (Ne.symm hunused.1), TotalMap.update_same,
          ← hv]
        exact .aLoad hi hlt
      | @aLoadU _ _ _ _ _ _ a' i' hi hge hlt =>
        -- `SpecEval.aLoadU`
        have hv : (if L[x] == .public then 0 else m[a'].[i']) = m[a'].[i'] := by
          rw [hLx]
          rfl
        rw [TotalMap.update_permute (Ne.symm hunused.1), TotalMap.update_same,
          ← hv]
        exact .aLoadU hi hge hlt
  | aStore a i e =>
    cases heval with
    | aStore hn hi hlt =>
      rw [TotalMap.update_same]
      exact .aStore hn hi hlt
    | aStoreU hn hi hge hlt =>
      rw [TotalMap.update_same]
      exact .aStoreU hn hi hge hlt
```,
  // 선택적 SLH의 추측 상수 시간 보안
  "sel_slh_spec_ct_secure": ```lean
theorem sel_slh_spec_ct_secure {L LA : LabelMap} {c : Com}
    {s₁ s₂ : State} {m₁ m₂ : Mem} {s₁' s₂' : State} {m₁' m₂' : Mem}
    {b₁' b₂' : Bool} {os₁ os₂ : Obs} {ds : Dirs}
    (hwt : L ;; LA ⊢ct- c)
    (hunused : Unused msf c)
    (hs₁b : s₁[msf] = 0)
    (hs₂b : s₂[msf] = 0)
    (hequiv : PubEquiv L s₁ s₂)
    (haequiv : PubEquiv LA m₁ m₂)
    (heval₁ : ⟨s₁, m₁, false, ds⟩ =[ ~(selSlh L c) ]=> ⟨s₁', m₁', b₁', os₁⟩)
    (heval₂ : ⟨s₂, m₂, false, ds⟩ =[ ~(selSlh L c) ]=> ⟨s₂', m₂', b₂', os₂⟩) :
    os₁ = os₂ := by
  have h₁ := sel_slh_compiler_correctness c ds L _ _ _ _ _ _ _ hunused hs₁b heval₁
  have h₂ := sel_slh_compiler_correctness c ds L _ _ _ _ _ _ _ hunused hs₂b heval₂
  exact ideal_spec_ct_secure hwt hequiv (fun _ => haequiv) h₁ h₂
```,
  // 이 선택적 SLH 형식화는 이미 연구 수준입니다
  // 추측 의미론을 위한 모나드 인터프리터 (선택 사항; 설명 없음)
  "추측 의미론을 위한 모나드 인터프리터 (선택 사항; 설명 없음) 1": ```lean
namespace SpecCTInterpreter
```,
  "prog_st": ```lean
abbrev ProgSt : Type := State × Mem × Bool × Dirs × Obs

inductive OutputSt (α : Type) : Type where
  | error : OutputSt α
  | outOfFuel : OutputSt α
  | finished : α → ProgSt → OutputSt α

abbrev Evaluator (α : Type) : Type := ProgSt → OutputSt α
abbrev Interpreter : Type := Evaluator Unit

def ret {α : Type} (value : α) : Evaluator α :=
  fun pst => .finished value pst

def bind {α β : Type} (e : Evaluator α) (f : α → Evaluator β) : Evaluator β :=
  fun pst =>
    match e pst with
    | .finished value (s', m', b', ds', os₁) =>
      match f value (s', m', b', ds', os₁) with
      | .finished value (s'', m'', b'', ds'', os₂) =>
        .finished value (s'', m'', b'', ds'', os₂)
      | ret => ret
    | .error => .error
    | .outOfFuel => .outOfFuel

-- 이 이름공간 안에서는 Lean의 `>>=`와 `>>`를 위의 `bind`로 읽습니다
scoped macro_rules
  | `($e >>= $f) => ``(bind $e $f)
scoped macro_rules
  | `($e >> $f) => ``(bind $e (fun _ => $f))
```,
  // 개별 명령어를 위한 보조 함수
  "finish": ```lean
def finish : Interpreter := ret ()

def getVar (name : Ident) : Evaluator Nat :=
  fun pst =>
    let (s, _, _, _, _) := pst
    ret s[name] pst

def setVar (name : Ident) (value : Nat) : Interpreter :=
  fun pst =>
    let (s, m, b, ds, os) := pst
    let newSt := (name →ₜ value ; s)
    finish (newSt, m, b, ds, os)

def getArr (name : Ident) : Evaluator (List Nat) :=
  fun pst =>
    let (_, m, _, _, _) := pst
    ret m[name] pst

def setArr (name : Ident) (value : List Nat) : Interpreter :=
  fun pst =>
    let (s, m, b, ds, os) := pst
    let newM := (name →ₜ value ; m)
    finish (s, newM, b, ds, os)

def startSpeculating : Interpreter :=
  fun pst =>
    let (s, m, _, ds, os) := pst
    finish (s, m, true, ds, os)

def isSpeculating : Evaluator Bool :=
  fun pst =>
    let (_, _, b, _, _) := pst
    ret b pst

def evalExp (a : Exp) : Evaluator Nat :=
  fun pst =>
    let (s, _, _, _, _) := pst
    let v := a.eval s
    ret v pst

def raiseError : Interpreter :=
  fun _ => .error

def observe (o : Observation) : Interpreter :=
  fun pst =>
    let (s, m, b, ds, os) := pst
    .finished () (s, m, b, ds, os ++ [o])

def fetchDirection : Evaluator (Option Direction) :=
  fun pst =>
    let (s, m, b, ds, os) := pst
    match ds with
    | d :: ds' => ret (some d) (s, m, b, ds', os)
    | [] => ret none (s, m, b, [], os)
```,
  // 실제 추측 인터프리터
  "spec_eval_engine_aux": ```lean
def specEvalEngineAux (fuel : Nat) (c : Com) : Interpreter :=
  match fuel with
  | 0 => fun _ => .outOfFuel
  | fuel + 1 =>
    match c with
    | com {skip} => finish
    | com {x := e} => evalExp e >>= fun v => setVar x v
    | com {c₁; c₂} =>
      specEvalEngineAux fuel c₁ >>
      specEvalEngineAux fuel c₂
    | com {if (be) {ct} else {cf}} =>
      evalExp be >>= fun boolValue =>
        observe (.branch (notZero boolValue)) >> fetchDirection >>=
      fun dop =>
        match dop with
        | some .step =>
          if notZero boolValue then specEvalEngineAux fuel ct
          else specEvalEngineAux fuel cf
        | some .force =>
          startSpeculating >>
          if notZero boolValue then specEvalEngineAux fuel cf
          else specEvalEngineAux fuel ct
        | _ => raiseError
    | com {while (be) {c}} =>
      specEvalEngineAux fuel (com {if (be) {c; while (be) {c}} else {skip}})
    | com {x <- a[ie]} =>
      evalExp ie >>= fun i => observe (.aLoad a i) >> getArr a >>=
      fun arrA => isSpeculating >>= fun b => fetchDirection >>=
      fun dop =>
        match dop with
        | some .step =>
          if Nat.blt i arrA.length then setVar x arrA.[i]
          else raiseError
        | some (.load a' i') =>
          getArr a' >>= fun arrA' =>
            if !(Nat.blt i arrA.length) && Nat.blt i' arrA'.length && b then
              setVar x arrA'.[i']
            else raiseError
        | _ => raiseError
    | com {a[ie] <- e} =>
      evalExp ie >>= fun i => observe (.aStore a i) >> getArr a >>=
      fun arrA => evalExp e >>= fun n => isSpeculating >>=
      fun b => fetchDirection >>=
      fun dop =>
        match dop with
        | some .step =>
          if Nat.blt i arrA.length then setArr a arrA.[i <- n]
          else raiseError
        | some (.store a' i') =>
          getArr a' >>= fun arrA' =>
            if !(Nat.blt i arrA.length) && Nat.blt i' arrA'.length && b then
              setArr a' arrA'.[i' <- n]
            else raiseError
        | _ => raiseError

def computeFuel (c : Com) (ds : Dirs) : Nat :=
  2 +
    match ds with
    | [] => comSize c
    | _ => ds.length * comSize c

def specEvalEngine (c : Com) (s : State) (m : Mem) (b : Bool) (ds : Dirs) :
    Option (State × Mem × Bool × Obs) :=
  match specEvalEngineAux (computeFuel c ds) c (s, m, b, ds, []) with
  | .finished _ (s', m', b', ds', os) =>
    if Nat.beq ds'.length 0 then some (s', m', b', os)
    else none
  | _ => none
```,
  // 인터프리터의 건전성
  "ltb_reflect": ```lean
theorem ltb_reflect (n m : Nat) : (Nat.blt n m).Reflects (n < m) := by
  apply Bool.Reflects.of_imp <;> rw [Nat.blt_eq] <;> exact id

theorem eqb_reflect (n m : Nat) : (Nat.beq n m).Reflects (n = m) := by
  apply Bool.Reflects.of_imp <;> rw [Nat.beq_eq] <;> exact id

-- `bind`가 끝까지 실행되었다면 두 부분이 모두 끝까지 실행된 것입니다
theorem bind_eq_finished {α β : Type} {e : Evaluator α} {f : α → Evaluator β}
    {pst pst' : ProgSt} {u : β} (h : bind e f pst = .finished u pst') :
    ∃ v pst₁, e pst = .finished v pst₁ ∧ f v pst₁ = .finished u pst' := by
  unfold bind at h
  split at h
  · next he =>
    split at h
    · next hf =>
      cases h
      exact ⟨_, _, he, hf⟩
    · exact ⟨_, _, he, h⟩
  · cases h
  · cases h

theorem spec_eval_engine_aux_sound {n : Nat} {c : Com} {s : State} {m : Mem}
    {b : Bool} {ds : Dirs} {os : Obs} {s' : State} {m' : Mem} {b' : Bool}
    {ds' : Dirs} {os' : Obs} {u : Unit}
    (haux : specEvalEngineAux n c (s, m, b, ds, os) =
      .finished u (s', m', b', ds', os')) :
    ∃ dsn osn, dsn ++ ds' = ds ∧ os ++ osn = os' ∧
      ⟨s, m, b, dsn⟩ =[ c ]=> ⟨s', m', b', osn⟩ := by
  induction n generalizing c s m b ds os s' m' b' ds' os' u with
  | zero => simp [specEvalEngineAux] at haux
  | succ n ih =>
    cases c with
    | skip =>
      simp only [specEvalEngineAux, finish, ret] at haux
      cases haux
      exact ⟨[], [], rfl, List.append_nil _, .skip⟩
    | asgn x e =>
      simp only [specEvalEngineAux, bind, evalExp, ret, setVar, finish] at haux
      cases haux
      exact ⟨[], [], rfl, List.append_nil _, .asgn rfl⟩
    | seq c₁ c₂ =>
      simp only [specEvalEngineAux] at haux
      obtain ⟨_, ⟨s₁, m₁, b₁, ds₁, os₁⟩, hc₁, hc₂⟩ := bind_eq_finished haux
      obtain ⟨dsn₁, osn₁, rfl, rfl, heval₁⟩ := ih hc₁
      obtain ⟨dsn₂, osn₂, rfl, rfl, heval₂⟩ := ih hc₂
      refine ⟨dsn₁ ++ dsn₂, osn₁ ++ osn₂, ?_, ?_, .seq heval₁ heval₂⟩
      · rw [List.append_assoc]
      · rw [List.append_assoc]
    | cond be ct cf =>
      simp only [specEvalEngineAux] at haux
      obtain ⟨_, _, hv, haux⟩ := bind_eq_finished haux
      simp only [evalExp, ret] at hv
      cases hv
      obtain ⟨_, _, hdop, haux⟩ := bind_eq_finished haux
      obtain ⟨_, _, hobs, hfetch⟩ := bind_eq_finished hdop
      simp only [observe] at hobs
      cases hobs
      cases ds with
      | nil =>
        simp only [fetchDirection, ret] at hfetch
        cases hfetch
        simp [raiseError] at haux
      | cons d ds =>
        simp only [fetchDirection, ret] at hfetch
        cases hfetch
        cases d with
        | step =>
          simp only at haux
          split at haux
          · next hbe =>
            obtain ⟨dst, ost, rfl, rfl, heval⟩ := ih haux
            refine ⟨.step :: dst, [.branch (notZero (be.eval s))] ++ ost, rfl,
              (List.append_assoc _ _ _).symm, .cond ?_⟩
            simp only [hbe, ↓reduceIte]
            exact heval
          · next hbe =>
            obtain ⟨dst, ost, rfl, rfl, heval⟩ := ih haux
            refine ⟨.step :: dst, [.branch (notZero (be.eval s))] ++ ost, rfl,
              (List.append_assoc _ _ _).symm, .cond ?_⟩
            simp only [hbe]
            exact heval
        | force =>
          simp only at haux
          obtain ⟨_, _, hss, haux⟩ := bind_eq_finished haux
          simp only [startSpeculating, finish, ret] at hss
          cases hss
          split at haux
          · next hbe =>
            obtain ⟨dst, ost, rfl, rfl, heval⟩ := ih haux
            have hb' : b' = true := speculation_bit_monotonic heval rfl
            subst hb'
            refine ⟨.force :: dst, [.branch (notZero (be.eval s))] ++ ost, rfl,
              (List.append_assoc _ _ _).symm, .condF ?_⟩
            simp only [hbe, ↓reduceIte]
            exact heval
          · next hbe =>
            obtain ⟨dst, ost, rfl, rfl, heval⟩ := ih haux
            have hb' : b' = true := speculation_bit_monotonic heval rfl
            subst hb'
            refine ⟨.force :: dst, [.branch (notZero (be.eval s))] ++ ost, rfl,
              (List.append_assoc _ _ _).symm, .condF ?_⟩
            simp only [hbe]
            exact heval
        | load _ _ | store _ _ =>
          simp [raiseError] at haux
    | whileDo be c =>
      simp only [specEvalEngineAux] at haux
      obtain ⟨dst, ost, hds, hos, heval⟩ := ih haux
      exact ⟨dst, ost, hds, hos, .whileDo heval⟩
    | aLoad x a ie =>
      simp only [specEvalEngineAux] at haux
      obtain ⟨_, _, hi, haux⟩ := bind_eq_finished haux
      simp only [evalExp, ret] at hi
      cases hi
      obtain ⟨_, _, harr, haux⟩ := bind_eq_finished haux
      obtain ⟨_, _, hobs, hget⟩ := bind_eq_finished harr
      simp only [observe] at hobs
      cases hobs
      simp only [getArr, ret] at hget
      cases hget
      obtain ⟨_, _, hb, haux⟩ := bind_eq_finished haux
      simp only [isSpeculating, ret] at hb
      cases hb
      obtain ⟨_, _, hdop, haux⟩ := bind_eq_finished haux
      cases ds with
      | nil =>
        simp only [fetchDirection, ret] at hdop
        cases hdop
        simp [raiseError] at haux
      | cons d ds =>
        simp only [fetchDirection, ret] at hdop
        cases hdop
        cases d with
        | step =>
          simp only at haux
          split at haux
          · next hlt =>
            simp only [setVar, finish, ret] at haux
            cases haux
            refine ⟨[.step], [.aLoad a (ie.eval s)], rfl, rfl, .aLoad rfl ?_⟩
            have hr := ltb_reflect (ie.eval s) m[a].length
            rw [hlt] at hr
            exact hr
          · simp [raiseError] at haux
        | load a' i' =>
          simp only at haux
          obtain ⟨_, _, harr', haux⟩ := bind_eq_finished haux
          simp only [getArr, ret] at harr'
          cases harr'
          split at haux
          · next hcond =>
            simp only [Bool.and_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true]
              at hcond
            obtain ⟨⟨hge, hlt⟩, rfl⟩ := hcond
            simp only [setVar, finish, ret] at haux
            cases haux
            refine ⟨[.load a' i'], [.aLoad a (ie.eval s)], rfl, rfl,
              .aLoadU rfl ?_ ?_⟩
            · have hr := ltb_reflect (ie.eval s) m[a].length
              rw [hge] at hr
              exact Nat.not_lt.mp hr
            · have hr := ltb_reflect i' m[a'].length
              rw [hlt] at hr
              exact hr
          · simp [raiseError] at haux
        | force | store _ _ =>
          simp [raiseError] at haux
    | aStore a ie e =>
      simp only [specEvalEngineAux] at haux
      obtain ⟨_, _, hi, haux⟩ := bind_eq_finished haux
      simp only [evalExp, ret] at hi
      cases hi
      obtain ⟨_, _, harr, haux⟩ := bind_eq_finished haux
      obtain ⟨_, _, hobs, hget⟩ := bind_eq_finished harr
      simp only [observe] at hobs
      cases hobs
      simp only [getArr, ret] at hget
      cases hget
      obtain ⟨_, _, hn, haux⟩ := bind_eq_finished haux
      simp only [evalExp, ret] at hn
      cases hn
      obtain ⟨_, _, hb, haux⟩ := bind_eq_finished haux
      simp only [isSpeculating, ret] at hb
      cases hb
      obtain ⟨_, _, hdop, haux⟩ := bind_eq_finished haux
      cases ds with
      | nil =>
        simp only [fetchDirection, ret] at hdop
        cases hdop
        simp [raiseError] at haux
      | cons d ds =>
        simp only [fetchDirection, ret] at hdop
        cases hdop
        cases d with
        | step =>
          simp only at haux
          split at haux
          · next hlt =>
            simp only [setArr, finish, ret] at haux
            cases haux
            refine ⟨[.step], [.aStore a (ie.eval s)], rfl, rfl,
              .aStore rfl rfl ?_⟩
            have hr := ltb_reflect (ie.eval s) m[a].length
            rw [hlt] at hr
            exact hr
          · simp [raiseError] at haux
        | store a' i' =>
          simp only at haux
          obtain ⟨_, _, harr', haux⟩ := bind_eq_finished haux
          simp only [getArr, ret] at harr'
          cases harr'
          split at haux
          · next hcond =>
            simp only [Bool.and_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true]
              at hcond
            obtain ⟨⟨hge, hlt⟩, rfl⟩ := hcond
            simp only [setArr, finish, ret] at haux
            cases haux
            refine ⟨[.store a' i'], [.aStore a (ie.eval s)], rfl, rfl,
              .aStoreU rfl rfl ?_ ?_⟩
            · have hr := ltb_reflect (ie.eval s) m[a].length
              rw [hge] at hr
              exact Nat.not_lt.mp hr
            · have hr := ltb_reflect i' m[a'].length
              rw [hlt] at hr
              exact hr
          · simp [raiseError] at haux
        | force | load _ _ =>
          simp [raiseError] at haux

theorem spec_eval_engine_sound {c : Com} {s : State} {m : Mem} {b : Bool}
    {ds : Dirs} {s' : State} {m' : Mem} {b' : Bool} {os' : Obs}
    (hengine : specEvalEngine c s m b ds = some (s', m', b', os')) :
    ⟨s, m, b, ds⟩ =[ c ]=> ⟨s', m', b', os'⟩ := by
  unfold specEvalEngine at hengine
  split at hengine
  · next _ _ _ _ _ dst _ heqaux =>
    split at hengine
    · next hds =>
      cases hengine
      obtain ⟨dsn, osn, rfl, rfl, heval⟩ := spec_eval_engine_aux_sound heqaux
      have hr := eqb_reflect dst.length 0
      rw [hds] at hr
      rw [List.eq_nil_of_length_eq_zero hr, List.append_nil, List.nil_append]
      exact heval
    · cases hengine
  · cases hengine
```,
  // 다시 예제가 추측 상수 시간이 아님을 보이기
  "spec_insecure_prog_2_is_spec_insecure": [
```lean
#print specInsecureProg2

theorem spec_insecure_prog_2_is_spec_insecure :
    ¬ SpecCtSecure LXYZpub LAPpub specInsecureProg2 := by
  let s : State := ∅
  let m₁ : Mem := (AP →ₜ [0, 1, 2] ; AS →ₜ [0, 0, 0, 0])
  let m₂ : Mem := (AP →ₜ [0, 1, 2] ; AS →ₜ [4, 5, 6, 7])
  let ds : Dirs := [.step, .step, .step, .step, .step, .step, .force,
    .load AS 3, .step, .step]
  -- 두 관찰 기록은 마지막 분기 관찰에서만 다릅니다:
  let os₁ : Obs := [.branch true, .aLoad AP 0, .branch true, .aLoad AP 1,
    .branch true, .aLoad AP 2, .branch false, .aLoad AP 3,
    .branch false, .branch true]
  let os₂ : Obs := [.branch true, .aLoad AP 0, .branch true, .aLoad AP 1,
    .branch true, .aLoad AP 2, .branch false, .aLoad AP 3,
    .branch false, .branch false]
  intro hsecure
  -- 이번에는 인터프리터로 두 실행을 계산합니다
  have heval₁ : ∃ s₁' m₁' bt₁,
      ⟨s, m₁, false, ds⟩ =[ specInsecureProg2 ]=> ⟨s₁', m₁', bt₁, os₁⟩ := by
    exact ⟨_, _, _, spec_eval_engine_sound (by rfl)⟩
  have heval₂ : ∃ s₂' m₂' bt₂,
      ⟨s, m₂, false, ds⟩ =[ specInsecureProg2 ]=> ⟨s₂', m₂', bt₂, os₂⟩ := by
    exact ⟨_, _, _, spec_eval_engine_sound (by rfl)⟩
  obtain ⟨s₁', m₁', bt₁, heval₁⟩ := heval₁
  obtain ⟨s₂', m₂', bt₂, heval₂⟩ := heval₂
  have contra := hsecure s s m₁ m₂ _ _ _ _ _ _ _ _ ds (pub_equiv_refl _ _) ?_
    heval₁ heval₂
  · simp only [os₁, os₂] at contra
    cases contra
  · apply pub_equiv_update_public _ rfl
    apply pub_equiv_update_secret (pub_equiv_refl _ _)
    rfl
```

#output(severity: "information", ```
def SECF.SpecCT.specInsecureProg2 : Com :=
com {X := 0; Y := 0; while (Y < 3) {Z <- AP[Y]; X := X + Z; Y := Y + 1}; if (X ≤ 5) {X := 5} else {skip}}
```)
],
  "다시 예제가 추측 상수 시간이 아님을 보이기 1": [
```lean
#eval (match specEvalEngine specInsecureProg2
    ∅ (AP →ₜ [0, 1, 2] ; AS →ₜ [4, 5, 6, 7]) false
    [.step, .step, .step, .step, .step, .step, .force,
     .load AS 3, .step, .step]
  with | some (_, _, _, os) => os | none => [])
```

#output(severity: "information", ```
[SECF.SpecCT.Observation.branch true,
 SECF.SpecCT.Observation.aLoad "AP" 0,
 SECF.SpecCT.Observation.branch true,
 SECF.SpecCT.Observation.aLoad "AP" 1,
 SECF.SpecCT.Observation.branch true,
 SECF.SpecCT.Observation.aLoad "AP" 2,
 SECF.SpecCT.Observation.branch false,
 SECF.SpecCT.Observation.aLoad "AP" 3,
 SECF.SpecCT.Observation.branch false,
 SECF.SpecCT.Observation.branch false]
```)
],
  "다시 예제가 추측 상수 시간이 아님을 보이기 2": none,
  "다시 예제가 추측 상수 시간이 아님을 보이기 3": none,
  "다시 예제가 추측 상수 시간이 아님을 보이기 4": ```lean
end SpecCTInterpreter
end SECF.SpecCT
```,
)

#specct(..side(ids, parts, tokens: tokens))

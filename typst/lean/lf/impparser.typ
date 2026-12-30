// ImpParser: Rocq에서의 어휘 분석과 구문 분석: 이 판의 몫. 본문은 /common/lf/impparser.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/lf/impparser.typ": impparser
#show: chapter

#let ids = (
  "ImpParser": <lf-ImpParser>,
  "내부 구현": <lf-ImpParser--1>,
  "어휘 분석": <lf-ImpParser--1-1>,
  "구문 분석": <lf-ImpParser--1-2>,
  "오류 메시지를 담는 옵션": <lf-ImpParser--1-2-1>,
  "파서를 만들기 위한 범용 조합기": <lf-ImpParser--1-2-2>,
  "Imp를 위한 재귀 하강 파서": <lf-ImpParser--1-2-3>,
  "예제": <lf-ImpParser--2>,
)

#let tokens = (
  "option": (body: [`Option`], batchim: true),
)

#let parts = (
  // ImpParser
  "ImpParser 1": [
#link(<lf-Imp>)[Imp] 장에서 Imp 언어를 전개할 때는 `imp {…}` 같은 표기법을 Lean의 구문 확장 기능으로 정의했습니다. 이 표기법은 Lean 소스 파일 안에 쓴 Imp 프로그램을, Lean이 그 파일을 읽어 들일 때 추상 구문 트리로 옮겨 줍니다. 하지만 구체 구문 문제, 즉 프로그램이 실행되는 중에 주어지는 ASCII 문자열이 어떻게 데이터 타입 `Aexp`, `Bexp`, `Com`으로 정의된 추상 구문 트리로 번역되는가 하는 문제는 다루지 않았습니다. 이 장에서는 Lean의 함수형 프로그래밍 기능으로 간단한 어휘 분석기와 파서를 만들어서 이야기의 나머지 부분을 어떻게 채울 수 있는지 보여 줍니다.
],
  "ImpParser 2": ```lean
namespace ImpParser

open scoped Com
```,
  // 내부 구현
  // 어휘 분석
  "isWhite": [
```lean
def isWhite (c : Char) : Bool :=
  let n := c.toNat
  (n == 32 ||    -- 공백
   n == 9) ||    -- 탭
  (n == 10 ||    -- 줄 바꿈
   n == 13)      -- 캐리지 리턴.

def isUpperAlpha (c : Char) : Bool :=
  let n := c.toNat
  65 ≤ n && n ≤ 90

def isAlpha (c : Char) : Bool :=
  let n := c.toNat
  (65 ≤ n && n ≤ 90) ||
  (97 ≤ n && n ≤ 122)

def isDigit (c : Char) : Bool :=
  let n := c.toNat
  48 ≤ n && n ≤ 57

inductive CharType where
  | white
  | alpha
  | digit
  | other

def classifyChar (c : Char) : CharType :=
  if isWhite c then
    .white
  else if isAlpha c then
    .alpha
  else if isDigit c then
    .digit
  else
    .other
```

```lean
#check String.toList
#check String.ofList
```

#output(severity: "information", ```
String.toList (s : String) : List Char
```)

#output(severity: "information", ```
String.ofList (data : List Char) : String
```)

```lean
abbrev Token := String

def tokenizeHelper (cls : CharType) (acc xs : List Char) :
    List (List Char) :=
  let tk := match acc with | [] => [] | _ :: _ => [acc.reverse]
  match xs with
  | [] => tk
  | x :: xs' =>
    match cls, classifyChar x, x with
    | _, _, '(' =>
      tk ++ ['('] :: tokenizeHelper .other [] xs'
    | _, _, ')' =>
      tk ++ [')'] :: tokenizeHelper .other [] xs'
    | _, .white, _ =>
      tk ++ tokenizeHelper .white [] xs'
    | .alpha, .alpha, x =>
      tokenizeHelper .alpha (x :: acc) xs'
    | .digit, .digit, x =>
      tokenizeHelper .digit (x :: acc) xs'
    | .other, .other, x =>
      tokenizeHelper .other (x :: acc) xs'
    | _, tp, x =>
      tk ++ tokenizeHelper tp [x] xs'

def tokenize (s : String) : List String :=
  (tokenizeHelper .white [] s.toList).map String.ofList

example :
    tokenize "abc12=3  223*(3+(a+c))" =
      ["abc", "12", "=", "3", "223",
       "*", "(", "3", "+", "(",
       "a", "+", "c", ")", ")"] := by
  rfl
```
],
  // 구문 분석
  // 오류 메시지를 담는 옵션
  "optionE": ```lean
inductive OptionE (α : Type) : Type where
  | someE (x : α)
  | noneE (s : String)
  deriving Repr

open OptionE
```,
  "오류 메시지를 담는 옵션 1": [
`OptionE`에 대한 중첩된 `match` 식을 더 편하게 쓰기 위해, `OptionE`를 모나드로 만들어 `do` 표기법을 쓸 수 있게 합니다. `do` 블록 안의 `let p ← e₁`은 `e₁`이 `someE`이면 그 값을 패턴 `p`에 맞추어 계속 진행하고, `noneE`이면 그 오류 메시지를 그대로 결과로 돌려줍니다. 또 `OrElse` 인스턴스를 정의해 두면 `e₁ <|> e₂`라고 쓸 수 있는데, 이것은 먼저 `e₁`을 시도하고 그것이 실패할 때만 `e₂`를 시도합니다.
],
  "오류 메시지를 담는 옵션 2": ```lean
instance : Monad OptionE where
  pure x := someE x
  bind e₁ e₂ :=
    match e₁ with
    | someE x => e₂ x
    | noneE err => noneE err

instance {α : Type} : OrElse (OptionE α) where
  orElse e₁ e₂ :=
    match e₁ with
    | someE _ => e₁
    | noneE _ => e₂ ()
```,
  // 파서를 만들기 위한 범용 조합기
  "parser": ```lean
abbrev Parser (α : Type) :=
  List Token → OptionE (α × List Token)

def manyHelper {α : Type} (p : Parser α) (acc : List α) (steps : Nat)
    (xs : List Token) : OptionE (List α × List Token) :=
  match steps, p xs with
  | 0, _ =>
      noneE "Too many recursive calls"
  | _, noneE _ =>
      someE (acc.reverse, xs)
  | steps' + 1, someE (t, xs') =>
      manyHelper p (t :: acc) steps' xs'
```,
  "many": ```lean
def many {α : Type} (p : Parser α) (steps : Nat) : Parser (List α) :=
  manyHelper p [] steps
```,
  "firstExpect": ```lean
def firstExpect {α : Type} (t : Token) (p : Parser α) :
    Parser α :=
  fun xs => match xs with
            | x :: xs' =>
              if x = t
              then p xs'
              else noneE ("expected '" ++ t ++ "'.")
            | [] =>
              noneE ("expected '" ++ t ++ "'.")
```,
  "expect": ```lean
def expect (t : Token) : Parser Unit :=
  firstExpect t (fun xs => someE ((), xs))
```,
  // Imp를 위한 재귀 하강 파서
  "Imp를 위한 재귀 하강 파서 1": [
식별자: #link(<lf-Imp>)[Imp] 장에서처럼 Imp 변수의 이름은 대문자로 씁니다. 그래서 이 파서는 대문자로만 이루어진 낱말을 식별자로 받아들입니다.
],
  "parseIdentifier": ```lean
def parseIdentifier (xs : List Token) :
    OptionE (String × List Token) :=
  match xs with
  | [] => noneE "Expected identifier"
  | x :: xs' =>
      if x.toList.all isUpperAlpha then
        someE (x, xs')
      else
        noneE ("Illegal identifier:'" ++ x ++ "'")
```,
  "parseNumber": ```lean
def parseNumber (xs : List Token) :
    OptionE (Nat × List Token) :=
  match xs with
  | [] => noneE "Expected number"
  | x :: xs' =>
      if x.toList.all isDigit then
        someE (x.toList.foldl
                 (fun n d =>
                    10 * n + (d.toNat - '0'.toNat))
                 0,
               xs')
      else
        noneE "Expected number"
```,
  "parsePrimaryExp": ```lean
mutual
def parsePrimaryExp (steps : Nat) (xs : List Token) :
    OptionE (Aexp × List Token) :=
  match steps with
  | 0 => noneE "Too many recursive calls"
  | steps' + 1 =>
      (do
        let (i, rest) ← parseIdentifier xs
        return (Aexp.id i, rest))
      <|>
      (do
        let (n, rest) ← parseNumber xs
        return (Aexp.num n, rest))
      <|>
      (do
        let (e, rest) ← firstExpect "(" (parseSumExp steps') xs
        let (_, rest') ← expect ")" rest
        return (e, rest'))

def parseProductExp (steps : Nat) (xs : List Token) :
    OptionE (Aexp × List Token) :=
  match steps with
  | 0 => noneE "Too many recursive calls"
  | steps' + 1 => do
      let (e, rest) ← parsePrimaryExp steps' xs
      let (es, rest') ← many (firstExpect "*" (parsePrimaryExp steps'))
                             steps' rest
      return (es.foldl Aexp.mult e, rest')

def parseSumExp (steps : Nat) (xs : List Token) :
    OptionE (Aexp × List Token) :=
  match steps with
  | 0 => noneE "Too many recursive calls"
  | steps' + 1 => do
      let (e, rest) ← parseProductExp steps' xs
      let (es, rest') ←
          many (fun xs =>
                  (do
                    let (e, rest') ←
                        firstExpect "+"
                                    (parseProductExp steps') xs
                    return ((true, e), rest'))
                  <|>
                  (do
                    let (e, rest') ←
                        firstExpect "-"
                                    (parseProductExp steps') xs
                    return ((false, e), rest')))
               steps' rest
      return (es.foldl (fun e₀ term =>
                          match term with
                          | (true,  e) => Aexp.plus e₀ e
                          | (false, e) => Aexp.minus e₀ e)
                       e,
              rest')
end

def parseAExp := parseSumExp
```,
  "parseAtomicExp": [
```lean
mutual
def parseAtomicExp (steps : Nat) (xs : List Token) :
    OptionE (Bexp × List Token) :=
  match steps with
  | 0 => noneE "Too many recursive calls"
  | steps' + 1 =>
      (do
        let (_, rest) ← expect "true" xs
        return (Bexp.bool true, rest))
      <|>
      (do
        let (_, rest) ← expect "false" xs
        return (Bexp.bool false, rest))
      <|>
      (do
        let (e, rest) ← firstExpect "~"
                                    (parseAtomicExp steps')
                                    xs
        return (Bexp.not e, rest))
      <|>
      (do
        let (e, rest) ← firstExpect "("
                                    (parseConjunctionExp steps')
                                    xs
        let (_, rest') ← expect ")" rest
        return (e, rest'))
      <|>
      (do
        let (e, rest) ← parseProductExp steps' xs
        (do
          let (e', rest') ← firstExpect "="
                                        (parseAExp steps') rest
          return (Bexp.eq e e', rest'))
        <|>
        (do
          let (e', rest') ← firstExpect "<="
                                        (parseAExp steps') rest
          return (Bexp.le e e', rest'))
        <|>
        noneE "Expected '=' or '<=' after arithmetic expression")

def parseConjunctionExp (steps : Nat) (xs : List Token) :
    OptionE (Bexp × List Token) :=
  match steps with
  | 0 => noneE "Too many recursive calls"
  | steps' + 1 => do
      let (e, rest) ← parseAtomicExp steps' xs
      let (es, rest') ← many (firstExpect "&&"
                                (parseAtomicExp steps'))
                             steps' rest
      return (es.foldl Bexp.and e, rest')
end

def parseBExp := parseConjunctionExp

#check parseConjunctionExp
```

#output(severity: "information", ```
ImpParser.parseConjunctionExp (steps : Nat) (xs : List Token) : OptionE (Bexp × List Token)
```)

```lean
def testParsing {α : Type}
    (p : Nat → List Token → OptionE (α × List Token))
    (s : String) : OptionE (α × List Token) :=
  let t := tokenize s
  p 100 t

/-
deriving instance Repr for Aexp, Bexp

#eval testParsing parseProductExp "X.Y.(X.X).X"

#eval testParsing parseConjunctionExp "~(X=X&&X*X<=(X*X)*X)&&X=X"
-/
```
],
  "parseSimpleCommand": ```lean
mutual
def parseSimpleCommand (steps : Nat) (xs : List Token) :
    OptionE (Com × List Token) :=
  match steps with
  | 0 => noneE "Too many recursive calls"
  | steps' + 1 =>
      (do
        let (_, rest) ← expect "skip" xs
        return (imp {skip}, rest))
      <|>
      (do
        let (e, rest) ←
            firstExpect "if"
                        (parseBExp steps') xs
        let (c, rest') ←
            firstExpect "then"
                        (parseSequencedCommand steps') rest
        let (c', rest'') ←
            firstExpect "else"
                        (parseSequencedCommand steps') rest'
        let (_, rest''') ←
            expect "end" rest''
        return (imp {if (e) {c} else {c'}}, rest'''))
      <|>
      (do
        let (e, rest) ←
            firstExpect "while"
                        (parseBExp steps') xs
        let (c, rest') ←
            firstExpect "do"
                        (parseSequencedCommand steps') rest
        let (_, rest'') ←
            expect "end" rest'
        return (imp {while (e) {c}}, rest''))
      <|>
      (do
        let (i, rest) ← parseIdentifier xs
        let (e, rest') ← firstExpect ":=" (parseAExp steps') rest
        return (imp {i := e}, rest'))
      <|>
      noneE "Expecting a command"

def parseSequencedCommand (steps : Nat) (xs : List Token) :
    OptionE (Com × List Token) :=
  match steps with
  | 0 => noneE "Too many recursive calls"
  | steps' + 1 => do
      let (c, rest) ← parseSimpleCommand steps' xs
      (do
        let (c', rest') ←
            firstExpect ";"
                        (parseSequencedCommand steps') rest
        return (imp {c; c'}, rest'))
      <|>
      someE (c, rest)
end

def bignumber : Nat := 1000

def parse (str : String) : OptionE Com :=
  let tokens := tokenize str
  match parseSequencedCommand bignumber tokens with
  | someE (c, []) => someE c
  | someE (_, t :: _) => noneE ("Trailing tokens remaining: " ++ t)
  | noneE err => noneE err
```,
  // 예제
  "eg₁": ```lean
example :
    parse "  if X = Y + 1 + 2 - Y * 6 + 3 then    X := X * 1;    Y := 0  else    skip  end  " =
      someE (imp {
        if (X = Y + 1 + 2 - Y * 6 + 3) {
          X := X * 1;
          Y := 0
        } else {
          skip
        }
      }) := by
  rfl

example :
    parse "  skip;  Z:=X*Y*(X*X);  while X=X do    if (Z <= Z*Z) && ~(X = 2) then      X := Z;      Y := Z    else      skip    end;    skip  end;  X:=Z  " =
      someE (imp {
        skip;
        Z := X * Y * (X * X);
        while (X = X) {
          if (Z ≤ Z * Z ∧ ¬(X = 2)) {
            X := Z;
            Y := Z
          } else {
            skip
          };
          skip
        };
        X := Z
      }) := by
  rfl

end ImpParser
```,
)

#impparser(..side(ids, parts, tokens: tokens))

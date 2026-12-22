import VersoManual
import SFVerso
import LF.ImpParser.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "ImpParser: Rocq에서의 어휘 분석과 구문 분석" =>
%%%
tag := "ImpParser"
file := "ImpParser"
number := false
%%%

`Imp.v`에서 Imp 언어를 전개할 때는 구체 구문 문제, 즉 프로그래머가 작성한 ASCII 문자열이 어떻게 데이터 타입 `aexp`, `bexp`, `com`으로 정의된 추상 구문 트리로 번역되는가 하는 문제를 완전히 무시했습니다. 이 장에서는 Rocq의 함수형 프로그래밍 기능으로 간단한 어휘 분석기와 파서를 만들어서 이야기의 나머지 부분을 어떻게 채울 수 있는지 보여 줍니다.

여기 나오는 세부 사항을 모두 이해할 필요는 없습니다(그래서 설명도 꽤 간략하고 연습문제도 없습니다). 요점은 그저 이런 일이 가능하다는 것을 보여 주는 데 있습니다. 코드를 훑어보셔도 좋습니다. 대부분은 그리 복잡하지 않지만, 파서는 "모나드식" 프로그래밍 관용구를 몇 가지 사용하므로 이해하는 데 약간의 노력이 필요할 수도 있습니다. 하지만 아마 대부분의 독자는 맨 끝의 예제 절로 바로 넘어가 핵심만 확인하고 싶을 것입니다.

```coq (links := 1)
Set Warnings "-notation-overridden,-notation-incompatible-prefix".
From Stdlib Require Import Strings.String.
From Stdlib Require Import Strings.Ascii.
From Stdlib Require Import Arith.
From Stdlib Require Import Init.Nat.
From Stdlib Require Import EqNat.
From Stdlib Require Import List. Import ListNotations.
From LF Require Import Maps Imp.
Local Open Scope com_scope.
```

# 내부 구현
%%%
tag := "ImpParser-lab483"
file := "Internals"
number := false
%%%

## 어휘 분석
%%%
tag := "ImpParser-lab484"
number := false
%%%

```coq (links := 2)
Definition isWhite (c : ascii) : bool :=
  let n := nat_of_ascii c in
  orb (orb (n =? 32)   (* 공백 *)
           (n =? 9))   (* 탭 *)
      (orb (n =? 10)   (* 줄 바꿈 *)
           (n =? 13)). (* 캐리지 리턴. *)

Notation "x '<=?' y" := (x <=? y)
  (at level 70, no associativity) : nat_scope.

Definition isLowerAlpha (c : ascii) : bool :=
  let n := nat_of_ascii c in
    andb (97 <=? n) (n <=? 122).

Definition isAlpha (c : ascii) : bool :=
  let n := nat_of_ascii c in
    orb (andb (65 <=? n) (n <=? 90))
        (andb (97 <=? n) (n <=? 122)).

Definition isDigit (c : ascii) : bool :=
  let n := nat_of_ascii c in
     andb (48 <=? n) (n <=? 57).

Inductive chartype := white | alpha | digit | other.

Definition classifyChar (c : ascii) : chartype :=
  if isWhite c then
    white
  else if isAlpha c then
    alpha
  else if isDigit c then
    digit
  else
    other.

Fixpoint list_of_string (s : string) : list ascii :=
  match s with
  | EmptyString ⇒ []
  | String c s ⇒ c :: (list_of_string s)
  end.

Definition string_of_list (xs : list ascii) : string :=
  fold_right String EmptyString xs.

Definition token := string.

Fixpoint tokenize_helper (cls : chartype) (acc xs : list ascii)
                       : list (list ascii) :=
  let tk := match acc with [] ⇒ [] | _::_ ⇒ [rev acc] end in
  match xs with
  | [] ⇒ tk
  | (x::xs') ⇒
    match cls, classifyChar x, x with
    | _, _, "("      ⇒
      tk ++ ["("]::(tokenize_helper other [] xs')
    | _, _, ")"      ⇒
      tk ++ [")"]::(tokenize_helper other [] xs')
    | _, white, _    ⇒
      tk ++ (tokenize_helper white [] xs')
    | alpha,alpha,x  ⇒
      tokenize_helper alpha (x::acc) xs'
    | digit,digit,x  ⇒
      tokenize_helper digit (x::acc) xs'
    | other,other,x  ⇒
      tokenize_helper other (x::acc) xs'
    | _,tp,x         ⇒
      tk ++ (tokenize_helper tp [x] xs')
    end
  end %char.

Definition tokenize (s : string) : list string :=
  map string_of_list (tokenize_helper white [] (list_of_string s)).

Example tokenize_ex₁ :
    tokenize "abc12=3  223*(3+(a+c))" %string
  = ["abc"; "12"; "="; "3"; "223";
       "*"; "("; "3"; "+"; "(";
       "a"; "+"; "c"; ")"; ")"]%string.
Proof. reflexivity. Qed.
```

## 구문 분석
%%%
tag := "ImpParser-lab485"
number := false
%%%

### 오류 메시지를 담는 옵션
%%%
tag := "ImpParser-lab486"
number := false
%%%

오류 메시지를 담을 수 있는 `option` 타입입니다.

```coq (links := 3)
Inductive optionE (X:Type) : Type :=
  | SomeE (x : X)
  | NoneE (s : string).

Arguments SomeE {X}.
Arguments NoneE {X}.
```

optionE에 대한 중첩된 match 식을 더 편하게 쓰기 위한 문법적 설탕입니다.

```coq (links := 4)
Notation "' p <- e₁ ;; e₂"
   := (match e₁ with
       | SomeE p ⇒ e₂
       | NoneE err ⇒ NoneE err
       end)
   (right associativity, p pattern, at level 60, e₁ at next level).

Notation "'TRY' e₁ 'OR' e₂"
   := (
    let result := e₁ in
    match result with
       | SomeE _  ⇒ result
       | NoneE _ ⇒ e₂
       end)
   (right associativity,
    at level 60, e₁ at next level, e₂ at next level).
```

### 파서를 만들기 위한 범용 조합기
%%%
tag := "ImpParser-lab487"
number := false
%%%

```coq (links := 5)
Open Scope string_scope.

Definition parser (T : Type) :=
  list token → optionE (T × list token).

Fixpoint many_helper {T} (p : parser T) acc steps xs :=
  match steps, p xs with
  | 0, _ ⇒
      NoneE "Too many recursive calls"
  | _, NoneE _ ⇒
      SomeE ((rev acc), xs)
  | S steps', SomeE (t, xs') ⇒
      many_helper p (t :: acc) steps' xs'
  end.
```

`p`가 0번 이상 나오기를 기대하는 (단계 인덱스) 파서입니다.

```coq (links := 6)
Definition many {T} (p : parser T) (steps : nat) : parser (list T) :=
  many_helper p [] steps.
```

주어진 토큰 다음에 `p`가 오기를 기대하는 파서입니다.

```coq (links := 7)
Definition firstExpect {T} (t : token) (p : parser T)
                     : parser T :=
  fun xs ⇒ match xs with
            | x::xs' ⇒
              if string_dec x t
              then p xs'
              else NoneE ("expected '" ++ t ++ "'.")
            | [] ⇒
              NoneE ("expected '" ++ t ++ "'.")
            end.
```

특정 토큰 하나를 기대하는 파서입니다.

```coq (links := 8)
Definition expect (t : token) : parser unit :=
  firstExpect t (fun xs ⇒ SomeE (tt, xs)).
```

### Imp를 위한 재귀 하강 파서
%%%
tag := "ImpParser-lab488"
number := false
%%%

식별자:

```coq (links := 9)
Definition parseIdentifier (xs : list token)
                         : optionE (string × list token) :=
match xs with
| [] ⇒ NoneE "Expected identifier"
| x::xs' ⇒
    if forallb isLowerAlpha (list_of_string x) then
      SomeE (x, xs')
    else
      NoneE ("Illegal identifier:'" ++ x ++ "'")
end.
```

숫자:

```coq (links := 10)
Definition parseNumber (xs : list token)
                     : optionE (nat × list token) :=
match xs with
| [] ⇒ NoneE "Expected number"
| x::xs' ⇒
    if forallb isDigit (list_of_string x) then
      SomeE (fold_left
               (fun n d ⇒
                  10 × n + (nat_of_ascii d -
                            nat_of_ascii "0"%char))
               (list_of_string x)
               0,
             xs')
    else
      NoneE "Expected number"
end.
```

산술식 구문 분석

```coq (links := 11)
Fixpoint parsePrimaryExp (steps:nat)
                         (xs : list token)
                       : optionE (aexp × list token) :=
  match steps with
  | 0 ⇒ NoneE "Too many recursive calls"
  | S steps' ⇒
      TRY ' (i, rest) <- parseIdentifier xs ;;
          SomeE (AId i, rest)
      OR
      TRY ' (n, rest) <- parseNumber xs ;;
          SomeE (ANum n, rest)
      OR
      ' (e, rest) <- firstExpect "(" (parseSumExp steps') xs ;;
      ' (u, rest') <- expect ")" rest ;;
      SomeE (e,rest')
  end

with parseProductExp (steps:nat)
                     (xs : list token) :=
  match steps with
  | 0 ⇒ NoneE "Too many recursive calls"
  | S steps' ⇒
    ' (e, rest) <- parsePrimaryExp steps' xs ;;
    ' (es, rest') <- many (firstExpect "*" (parsePrimaryExp steps'))
                          steps' rest ;;
    SomeE (fold_left AMult es e, rest')
  end

with parseSumExp (steps:nat) (xs : list token)  :=
  match steps with
  | 0 ⇒ NoneE "Too many recursive calls"
  | S steps' ⇒
    ' (e, rest) <- parseProductExp steps' xs ;;
    ' (es, rest') <-
        many (fun xs ⇒
                TRY ' (e,rest') <-
                    firstExpect "+"
                                (parseProductExp steps') xs ;;
                    SomeE ( (true, e), rest')
                OR
                ' (e, rest') <-
                    firstExpect "-"
                                (parseProductExp steps') xs ;;
                SomeE ( (false, e), rest'))
        steps' rest ;;
      SomeE (fold_left (fun e₀ term ⇒
                          match term with
                          | (true,  e) ⇒ APlus e₀ e
                          | (false, e) ⇒ AMinus e₀ e
                          end)
                       es e,
             rest')
  end.

Definition parseAExp := parseSumExp.
```

불리언 식 구문 분석:

```coq (links := 12)
Fixpoint parseAtomicExp (steps:nat)
                        (xs : list token)  :=
match steps with
  | 0 ⇒ NoneE "Too many recursive calls"
  | S steps' ⇒
     TRY ' (u,rest) <- expect "true" xs ;;
         SomeE (BTrue,rest)
     OR
     TRY ' (u,rest) <- expect "false" xs ;;
         SomeE (BFalse,rest)
     OR
     TRY ' (e,rest) <- firstExpect "~"
                                   (parseAtomicExp steps')
                                   xs ;;
         SomeE (BNot e, rest)
     OR
     TRY ' (e,rest) <- firstExpect "("
                                   (parseConjunctionExp steps')
                                   xs ;;
         ' (u,rest') <- expect ")" rest ;;
         SomeE (e, rest')
     OR
     ' (e, rest) <- parseProductExp steps' xs ;;
     TRY ' (e', rest') <- firstExpect "="
                                  (parseAExp steps') rest ;;
         SomeE (BEq e e', rest')
     OR
     TRY ' (e', rest') <- firstExpect "<="
                                      (parseAExp steps') rest ;;
         SomeE (BLe e e', rest')
     OR
     NoneE "Expected '=' or '<=' after arithmetic expression"
end

with parseConjunctionExp (steps:nat)
                         (xs : list token) :=
  match steps with
  | 0 ⇒ NoneE "Too many recursive calls"
  | S steps' ⇒
    ' (e, rest) <- parseAtomicExp steps' xs ;;
    ' (es, rest') <- many (firstExpect "&&"
               (parseAtomicExp steps'))
            steps' rest ;;
    SomeE (fold_left BAnd es e, rest')
  end.

Definition parseBExp := parseConjunctionExp.

Check parseConjunctionExp.

Definition testParsing {X : Type}
           (p : nat →
                list token →
                optionE (X × list token))
           (s : string) :=
  let t := tokenize s in
  p 100 t.

(*
Eval compute in
  testParsing parseProductExp "x.y.(x.x).x".

Eval compute in
  testParsing parseConjunctionExp "~(x=x&&x*x<=(x*x)*x)&&x=x".
*)
```

명령 구문 분석:

```coq (links := 13)
Fixpoint parseSimpleCommand (steps:nat)
                            (xs : list token) :=
  match steps with
  | 0 ⇒ NoneE "Too many recursive calls"
  | S steps' ⇒
    TRY ' (u, rest) <- expect "skip" xs ;;
        SomeE (<{skip}>, rest)
    OR
    TRY ' (e,rest) <-
            firstExpect "if"
                        (parseBExp steps') xs ;;
        ' (c,rest') <-
            firstExpect "then"
                        (parseSequencedCommand steps') rest ;;
        ' (c',rest'') <-
            firstExpect "else"
                        (parseSequencedCommand steps') rest' ;;
        ' (tt,rest''') <-
            expect "end" rest'' ;;
       SomeE(<{if e then c else c' end}>, rest''')
    OR
    TRY ' (e,rest) <-
            firstExpect "while"
                        (parseBExp steps') xs ;;
        ' (c,rest') <-
            firstExpect "do"
                        (parseSequencedCommand steps') rest ;;
        ' (u,rest'') <-
            expect "end" rest' ;;
        SomeE(<{while e do c end}>, rest'')
    OR
    TRY ' (i, rest) <- parseIdentifier xs ;;
        ' (e, rest') <- firstExpect ":=" (parseAExp steps') rest ;;
        SomeE (<{i := e}>, rest')
    OR
        NoneE "Expecting a command"
end

with parseSequencedCommand (steps:nat)
                           (xs : list token) :=
  match steps with
  | 0 ⇒ NoneE "Too many recursive calls"
  | S steps' ⇒
    ' (c, rest) <- parseSimpleCommand steps' xs ;;
    TRY ' (c', rest') <-
            firstExpect ";"
                        (parseSequencedCommand steps') rest ;;
        SomeE (<{c ; c'}>, rest')
    OR
    SomeE (c, rest)
  end.

Definition bignumber := 1000.

Definition parse (str : string) : optionE com :=
  let tokens := tokenize str in
  match parseSequencedCommand bignumber tokens with
  | SomeE (c, []) ⇒ SomeE c
  | SomeE (_, t::_) ⇒ NoneE ("Trailing tokens remaining: " ++ t)
  | NoneE err ⇒ NoneE err
  end.
```

# 예제
%%%
tag := "ImpParser-lab489"
file := "Examples"
number := false
%%%

```coq (links := 14)
Example eg₁ : parse "  if x = y + 1 + 2 - y * 6 + 3 then    x := x * 1;    y := 0  else    skip  end  "
=
  SomeE <{
      if ("x" = ("y" + 1 + 2 - "y" × 6 + 3)) then
        "x" := "x" × 1;
        "y" := 0
      else
        skip
      end }>.
Proof. cbv. reflexivity. Qed.

Example eg₂ : parse "  skip;  z:=x*y*(x*x);  while x=x do    if (z <= z*z) && ~(x = 2) then      x := z;      y := z    else      skip    end;    skip  end;  x:=z  "
=
  SomeE <{
      skip;
      "z" := "x" × "y" × ("x" × "x");
      while ("x" = "x") do
        if ("z" ≤ "z" × "z") && ¬("x" = 2) then
          "x" := "z";
          "y" := "z"
        else
          skip
        end;
        skip
      end;
      "x" := "z" }>.
Proof. cbv. reflexivity. Qed.

(* 2026-08-24 09:55 *)
```

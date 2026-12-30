// ImpParser: Rocq에서의 어휘 분석과 구문 분석: 이 판의 몫. 본문은 /common/lf/impparser.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/lf/impparser.typ": impparser
#show: chapter
#let linked = link-table(read("impparser.links.tsv"))

#let ids = (
  "ImpParser": <lf-ImpParser>,
  "내부 구현": <lf-ImpParser-lab483>,
  "어휘 분석": <lf-ImpParser-lab484>,
  "구문 분석": <lf-ImpParser-lab485>,
  "오류 메시지를 담는 옵션": <lf-ImpParser-lab486>,
  "파서를 만들기 위한 범용 조합기": <lf-ImpParser-lab487>,
  "Imp를 위한 재귀 하강 파서": <lf-ImpParser-lab488>,
  "예제": <lf-ImpParser-lab489>,
)

#let parts = (
  // ImpParser
  "ImpParser 1": [
`Imp.v`에서 Imp 언어를 전개할 때는 구체 구문 문제, 즉 프로그래머가 작성한 ASCII 문자열이 어떻게 데이터 타입 `aexp`, `bexp`, `com`으로 정의된 추상 구문 트리로 번역되는가 하는 문제를 완전히 무시했습니다. 이 장에서는 Rocq의 함수형 프로그래밍 기능으로 간단한 어휘 분석기와 파서를 만들어서 이야기의 나머지 부분을 어떻게 채울 수 있는지 보여 줍니다.
],
  "ImpParser 2": linked(1)[```coq
Set Warnings "-notation-overridden,-notation-incompatible-prefix".
From Stdlib Require Import Strings.String.
From Stdlib Require Import Strings.Ascii.
From Stdlib Require Import Arith.
From Stdlib Require Import Init.Nat.
From Stdlib Require Import EqNat.
From Stdlib Require Import List. Import ListNotations.
From LF Require Import Maps Imp.
Local Open Scope com_scope.
```],
  // 내부 구현
  // 어휘 분석
  "isWhite": linked(2)[```coq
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
```],
  // 구문 분석
  // 오류 메시지를 담는 옵션
  "optionE": linked(3)[```coq
Inductive optionE (X:Type) : Type :=
  | SomeE (x : X)
  | NoneE (s : string).

Arguments SomeE {X}.
Arguments NoneE {X}.
```],
  "오류 메시지를 담는 옵션 1": [
optionE에 대한 중첩된 match 식을 더 편하게 쓰기 위한 문법적 설탕입니다.
],
  "오류 메시지를 담는 옵션 2": linked(4)[```coq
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
```],
  // 파서를 만들기 위한 범용 조합기
  "parser": linked(5)[```coq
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
```],
  "many": linked(6)[```coq
Definition many {T} (p : parser T) (steps : nat) : parser (list T) :=
  many_helper p [] steps.
```],
  "firstExpect": linked(7)[```coq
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
```],
  "expect": linked(8)[```coq
Definition expect (t : token) : parser unit :=
  firstExpect t (fun xs ⇒ SomeE (tt, xs)).
```],
  // Imp를 위한 재귀 하강 파서
  "Imp를 위한 재귀 하강 파서 1": [
식별자:
],
  "parseIdentifier": linked(9)[```coq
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
```],
  "parseNumber": linked(10)[```coq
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
```],
  "parsePrimaryExp": linked(11)[```coq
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
```],
  "parseAtomicExp": linked(12)[```coq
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
```],
  "parseSimpleCommand": linked(13)[```coq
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
```],
  // 예제
  "eg₁": linked(14)[```coq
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
```],
)

#impparser(..side(ids, parts))

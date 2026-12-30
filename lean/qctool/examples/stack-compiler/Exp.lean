-- 고수준 언어: 자연수 산술식과 그 최적화 (QuickChickTool 장, 원문의 Exp.v)
import Plausible

open Plausible

/-? section arithmetic_expressions -/

inductive Exp where
  | num : Nat → Exp
  | plus : Exp → Exp → Exp
  | minus : Exp → Exp → Exp
  | mult : Exp → Exp → Exp

deriving instance Repr, Arbitrary, Shrinkable for Exp

namespace Exp

def eval : Exp → Nat
  | num n => n
/-? -/
  | plus e₁ e₂ => eval e₁ + eval e₂
/-?? Plus-copy-paste-error -/
/-? | plus e₁ e₂ => eval e₁ + eval e₁ -/
  | minus e₁ e₂ => eval e₁ - eval e₂
  | mult e₁ e₂ => eval e₁ * eval e₂

/-? section optimizations extends arithmetic_expressions -/

def optimize : Exp → Exp
  | num n => num n
  | plus e (num 0) => optimize e
  | plus (num 0) e => optimize e
  | plus e₁ e₂ => plus (optimize e₁) (optimize e₂)
/-? -/
  | minus e (num 0) => optimize e
/-?? Minus-Reverse -/
/-?
  | minus (num 0) e => optimize e
-/
  | minus e₁ e₂ => minus (optimize e₁) (optimize e₂)
  | mult e₁ e₂ => mult (optimize e₁) (optimize e₂)

def optimizeCorrectProp (e : Exp) : Bool := eval (optimize e) = eval e

/-? test optimizeCorrectProp -/

end Exp

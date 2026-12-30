-- 저수준 스택 기계와 컴파일러 (QuickChickTool 장, 원문의 Stack.v)
import Exp

/-? section stack_instructions extends arithmetic_expressions -/

namespace Stack

inductive SInstr where
  | push : Nat → SInstr
  | plus : SInstr
  | minus : SInstr
  | mult : SInstr

def execute (stack : List Nat) (prog : List SInstr) : List Nat :=
  match prog, stack with
  | [], _ => stack
  | .push n :: prog', _ => execute (n :: stack) prog'
  | .plus :: prog', m :: n :: stack' => execute ((m + n) :: stack') prog'
  | .minus :: prog', m :: n :: stack' => execute ((m - n) :: stack') prog'
  | .mult :: prog', m :: n :: stack' => execute ((m * n) :: stack') prog'
  | _ :: prog', _ => execute stack prog'

def compile : Exp → List SInstr
  | .num n => [.push n]
/-? -/
  | .plus e₁ e₂ => compile e₂ ++ compile e₁ ++ [.plus]
  | .minus e₁ e₂ => compile e₂ ++ compile e₁ ++ [.minus]
  | .mult e₁ e₂ => compile e₂ ++ compile e₁ ++ [.mult]
/-?? Wrong associativity -/
/-?
  | .plus e₁ e₂ => compile e₁ ++ compile e₂ ++ [.plus]
  | .minus e₁ e₂ => compile e₁ ++ compile e₂ ++ [.minus]
  | .mult e₁ e₂ => compile e₁ ++ compile e₂ ++ [.mult]
-/

def compilesCorrectly (e : Exp) : Bool := execute [] (compile e) = [e.eval]

/-? test compilesCorrectly -/

end Stack

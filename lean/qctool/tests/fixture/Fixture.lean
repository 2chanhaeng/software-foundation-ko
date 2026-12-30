import Plausible

/-? section arith -/

namespace Fixture

def double (n : Nat) : Nat :=
/-? -/
  n + n
/-?? times-three -/
/-? n + n + n -/

def doubleEven (n : Nat) : Bool := double n % 2 = 0

/-? test doubleEven -/

/-? section order -/

def larger (a b : Nat) : Nat := if a ≤ b then b else a

/-? -/
def largerComm (a b : Nat) : Bool := larger a b = larger b a
/-?? equivalent -/
/-? def largerComm (a b : Nat) : Bool := larger b a = larger a b -/

/-? test largerComm -/

def largerLe (a b : Nat) : Prop := a ≤ larger a b

/-? test largerLe -/

end Fixture

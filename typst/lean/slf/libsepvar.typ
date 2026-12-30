// LibSepVar: 부록 - 프로그램 변수: 이 판의 몫. 본문은 /common/slf/libsepvar.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/slf/libsepvar.typ": libsepvar
#show: chapter

#let ids = (
  "LibSepVar": <slf-LibSepVar>,
  "프로그램 변수의 표현": <slf-LibSepVar--1>,
  "변수의 표현": <slf-LibSepVar--1-1>,
  "case_var 택틱": <slf-LibSepVar--1-2>,
  "변수 리스트의 표현": <slf-LibSepVar--2>,
  "서로 다른 변수의 정의": <slf-LibSepVar--2-1>,
  "서로 다른 변수 n개 생성하기": <slf-LibSepVar--2-2>,
  "프로그램 변수를 위한 표기법": <slf-LibSepVar--3>,
  "정의로 표현한 프로그램 변수": <slf-LibSepVar--3-1>,
  "따옴표 기호를 쓰는 표기법으로 표현한 프로그램 변수": <slf-LibSepVar--3-2>,
  "선택 사항": <slf-LibSepVar--4>,
  "보너스: var_neq 택틱": <slf-LibSepVar--4-1>,
)

#let tokens = (
  "vars": (body: [`Vars`], batchim: false),
  "nat": (body: [`Nat`], batchim: true),
  "name": (body: [`Var`], batchim: false),
  "simpl": (body: [`simp`], batchim: false),
)

#let parts = (
  // LibSepVar
  "LibSepVar 1": ```lean
namespace SLF.LibSepVar

open scoped SLF.TLC
```,
  // 프로그램 변수의 표현
  // 변수의 표현
  "var": ```lean
abbrev Var : Type := String
```,
  "var_eq": ```lean
def var_eq (s1 : Var) (s2 : Var) : Bool :=
  if s1 = s2 then true else false
```,
  "var_eq_spec": ```lean
theorem var_eq_spec (s1 s2 : Var) :
    var_eq s1 s2 = decide (s1 = s2) := by
  unfold var_eq
  by_cases h : s1 = s2 <;> simp [h]

-- Coq의 `Global Opaque var`에 해당하는 것은 없습니다. `Var`는 `String`의 약칭(`abbrev`)입니다.
```,
  // case_var 택틱
  "case_var 택틱 1": ```lean
/-- `case_var`: `var_eq`를 `decide`로 바꾸고 목표의 `if`를 모두 경우 분석한 뒤,
    가설끼리 모순인 경우를 지웁니다(TLC의 `case_if`처럼). -/
scoped syntax (name := caseVar) "case_var" : tactic

macro_rules
  | `(tactic| case_var) =>
    `(tactic| (simp -failIfUnchanged only [var_eq_spec, decide_eq_true_eq, ↓reduceIte] at *
               repeat' split
               all_goals try contradiction))
```,
  // 변수 리스트의 표현
  // 서로 다른 변수의 정의
  "vars": ```lean
abbrev Vars : Type := List Var
```,
  "var_fresh": ```lean
def var_fresh (y : Var) (xs : Vars) : Prop :=
  y ∉ xs
```,
  "var_fresh_mem_inv": ```lean
theorem var_fresh_mem_inv (y x : Var) (xs : Vars) :
    var_fresh x xs →
    y ∈ xs →
    x ≠ y := by
  intro H M N
  unfold var_fresh at H
  subst N
  exact H M
```,
  // 서로 다른 변수 n개 생성하기
  "dummy_char": ```lean
def dummy_char : Char :=
  Char.ofNat 0

def nat_to_var (n : Nat) : Var :=
  match n with
  | 0 => ""
  | n' + 1 => String.ofList (dummy_char :: (nat_to_var n').toList)

theorem injective_nat_to_var :
    Function.Injective nat_to_var := by
  intro n
  induction n with
  | zero =>
    intro m E
    cases m with
    | zero => rfl
    | succ m' =>
      have E := congrArg String.toList E
      simp [nat_to_var] at E
  | succ n' IH =>
    intro m E
    cases m with
    | zero =>
      have E := congrArg String.toList E
      simp [nat_to_var] at E
    | succ m' =>
      have E := congrArg String.toList E
      simp only [nat_to_var, String.toList_ofList, List.cons.injEq, true_and] at E
      rw [IH (String.ext E)]
```,
  "var_seq": ```lean
def var_seq (start : Nat) (nb : Nat) : Vars :=
  match nb with
  | 0 => []
  | nb' + 1 => (nat_to_var start) :: var_seq (start + 1) nb'
```,
  "var_fresh_var_seq_lt": ```lean
section Var_seq

theorem var_fresh_var_seq_lt (x start nb : Nat) :
    x < start →
    var_fresh (nat_to_var x) (var_seq start nb) := by
  unfold var_fresh
  induction nb generalizing start with
  | zero =>
    intro _
    simp [var_seq]
  | succ nb IHnb =>
    intro N
    simp only [var_seq, List.mem_cons, not_or]
    constructor
    · intro E
      have := injective_nat_to_var E
      math
    · apply IHnb
      math

theorem var_fresh_var_seq_ge (x start nb : Nat) :
    x ≥ start + nb →
    var_fresh (nat_to_var x) (var_seq start nb) := by
  unfold var_fresh
  induction nb generalizing start with
  | zero =>
    intro _
    simp [var_seq]
  | succ nb IHnb =>
    intro N
    simp only [var_seq, List.mem_cons, not_or]
    constructor
    · intro E
      have := injective_nat_to_var E
      math
    · apply IHnb
      math

theorem noduplicates_var_seq (start nb : Nat) :
    (var_seq start nb).Nodup := by
  induction nb generalizing start with
  | zero => simp [var_seq]
  | succ nb IHnb =>
    simp only [var_seq, List.nodup_cons]
    constructor
    · apply var_fresh_var_seq_lt
      math
    · apply IHnb

theorem length_var_seq (start nb : Nat) :
    (var_seq start nb).length = nb := by
  induction nb generalizing start with
  | zero => rfl
  | succ nb IHnb =>
    simp only [var_seq, List.length_cons]
    rw [IHnb]

end Var_seq
```,
  // 프로그램 변수를 위한 표기법
  "프로그램 변수를 위한 표기법 1": [
깊게 임베딩된(deeply-embedded) 프로그램을 작성할 때는 식별자(프로그램 변수)를 따옴표 없이 쓸 수 있으면 좋습니다. 이 장은 그렇게 하려고 식별자마다 정의를 하나씩 둡니다.
],
  // 정의로 표현한 프로그램 변수
  "정의로 표현한 프로그램 변수 1": [
이 정의들을 쓰면 문자열 표기 `"x"`를 큰따옴표 없이 쓸 수 있습니다. 하지만 지역 변수와 충돌하지 않도록 이 정의들을 이름공간 `DefinitionsForVariables`에 넣었으니, 쓰는 곳을 섹션으로 감싸고 그 안에서만 이름공간을 여십시오. 예를 들어 `section` `open DefinitionsForVariables` `(...)` `end`처럼 씁니다.
],
  "a": ```lean
namespace DefinitionsForVariables

def a : Var := "a"
def b : Var := "b"
def c : Var := "c"
def d : Var := "d"
def e : Var := "e"
def f : Var := "f"
def g : Var := "g"
def h : Var := "h"
def i : Var := "i"
def j : Var := "j"
def k : Var := "k"
def l : Var := "l"
def m : Var := "m"
def n : Var := "n"
def o : Var := "o"
def p : Var := "p"
def q : Var := "q"
def r : Var := "r"
def s : Var := "s"
def t : Var := "t"
def u : Var := "u"
def v : Var := "v"
def w : Var := "w"
def x : Var := "x"
def y : Var := "y"
def z : Var := "z"
def a1 : Var := "a1"
def b1 : Var := "b1"
def c1 : Var := "c1"
def d1 : Var := "d1"
def e1 : Var := "e1"
def f1 : Var := "f1"
def g1 : Var := "g1"
def h1 : Var := "h1"
def i1 : Var := "i1"
def j1 : Var := "j1"
def k1 : Var := "k1"
def l1 : Var := "l1"
def m1 : Var := "m1"
def n1 : Var := "n1"
def o1 : Var := "o1"
def p1 : Var := "p1"
def q1 : Var := "q1"
def r1 : Var := "r1"
def s1 : Var := "s1"
def t1 : Var := "t1"
def u1 : Var := "u1"
def v1 : Var := "v1"
def w1 : Var := "w1"
def x1 : Var := "x1"
def y1 : Var := "y1"
def z1 : Var := "z1"
def a2 : Var := "a2"
def b2 : Var := "b2"
def c2 : Var := "c2"
def d2 : Var := "d2"
def e2 : Var := "e2"
def f2 : Var := "f2"
def g2 : Var := "g2"
def h2 : Var := "h2"
def i2 : Var := "i2"
def j2 : Var := "j2"
def k2 : Var := "k2"
def l2 : Var := "l2"
def m2 : Var := "m2"
def n2 : Var := "n2"
def o2 : Var := "o2"
def p2 : Var := "p2"
def q2 : Var := "q2"
def r2 : Var := "r2"
def s2 : Var := "s2"
def t2 : Var := "t2"
def u2 : Var := "u2"
def v2 : Var := "v2"
def w2 : Var := "w2"
def x2 : Var := "x2"
def y2 : Var := "y2"
def z2 : Var := "z2"
def a3 : Var := "a3"
def b3 : Var := "b3"
def c3 : Var := "c3"
def d3 : Var := "d3"
def e3 : Var := "e3"
def f3 : Var := "f3"
def g3 : Var := "g3"
def h3 : Var := "h3"
def i3 : Var := "i3"
def j3 : Var := "j3"
def k3 : Var := "k3"
def l3 : Var := "l3"
def m3 : Var := "m3"
def n3 : Var := "n3"
def o3 : Var := "o3"
def p3 : Var := "p3"
def q3 : Var := "q3"
def r3 : Var := "r3"
def s3 : Var := "s3"
def t3 : Var := "t3"
def u3 : Var := "u3"
def v3 : Var := "v3"
def w3 : Var := "w3"
def x3 : Var := "x3"
def y3 : Var := "y3"
def z3 : Var := "z3"
```,
  "libsepvar_unfold": ```lean
/-- `libsepvar_unfold`: 위의 정의들을 펼칩니다. -/
scoped syntax (name := libsepvarUnfold) "libsepvar_unfold" : tactic

macro_rules
  | `(tactic| libsepvar_unfold) =>
    `(tactic| simp -failIfUnchanged only [
        a, b, c, d, e, f, g, h, i, j, k, l, m, n, o, p, q, r, s, t, u, v, w, x, y, z,
        a1, b1, c1, d1, e1, f1, g1, h1, i1, j1, k1, l1, m1, n1, o1, p1, q1, r1, s1, t1, u1, v1, w1, x1, y1, z1,
        a2, b2, c2, d2, e2, f2, g2, h2, i2, j2, k2, l2, m2, n2, o2, p2, q2, r2, s2, t2, u2, v2, w2, x2, y2, z2,
        a3, b3, c3, d3, e3, f3, g3, h3, i3, j3, k3, l3, m3, n3, o3, p3, q3, r3, s3, t3, u3, v3, w3, x3, y3, z3])

end DefinitionsForVariables
```,
  // 따옴표 기호를 쓰는 표기법으로 표현한 프로그램 변수
  "따옴표 기호를 쓰는 표기법으로 표현한 프로그램 변수 1": [
Coq 판은 `x`라는 이름의 변수를 가리킬 때 문자열 표기 `"x"`를 쓰지 않도록 `'x` 꼴의 표기법을 제공합니다. Lean에서는 `'x`를 토큰으로 만들 수 없습니다. 어휘 분석기가 `'x`를 닫히지 않은 문자 리터럴로 읽기 때문입니다. 그래서 Lean 판에는 이 표기법이 없고, 프로그램 변수는 위의 정의나 문자열 `"x"`로 적습니다.
],
  "따옴표 기호를 쓰는 표기법으로 표현한 프로그램 변수 2": none,
  // 선택 사항
  // 보너스: var_neq 택틱
  "보너스: var_neq 택틱 1": [
`var_neq` 택틱은 `x`와 `y`가 구체적인 두 프로그램 변수일 때 `x` `≠` `y` 꼴의 목표를 증명하는 것을 돕습니다. 실제 일은 `decide`가 합니다. Lean에는 `auto`가 쓰는 힌트 데이터베이스가 없으므로 이 택틱은 직접 호출해야 합니다.
],
  "var_neq": ```lean
/-- `var_neq`: 구체적인 두 프로그램 변수 `x`, `y`에 대해 `x ≠ y`를 증명합니다. -/
scoped syntax (name := varNeq) "var_neq" : tactic

macro_rules
  | `(tactic| var_neq) => `(tactic| decide)

end SLF.LibSepVar
```,
)

#libsepvar(..side(ids, parts, tokens: tokens))

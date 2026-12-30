// StaticIFC: 정보 흐름 제어 타입 시스템: 이 판의 몫. 본문은 /common/secf/staticifc.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/secf/staticifc.typ": staticifc
#show: chapter

#let ids = (
  "StaticIFC": <secf-StaticIFC>,
  "비간섭성 복습과 그 이상": <secf-StaticIFC--1>,
  "식에 레이블을 붙이는 타입 시스템": <secf-StaticIFC--2>,
  "레이블 결합하기": <secf-StaticIFC--2-1>,
  "산술식의 타이핑": <secf-StaticIFC--2-2>,
  "산술식의 레이블 계산하기": <secf-StaticIFC--2-3>,
  "산술식에 대한 타이핑에 의한 비간섭성": <secf-StaticIFC--2-4>,
  "불리언 식의 타이핑": <secf-StaticIFC--2-5>,
  "불리언 식의 레이블 계산하기": <secf-StaticIFC--2-6>,
  "불리언 식에 대한 타이핑에 의한 비간섭성": <secf-StaticIFC--2-7>,
  "비밀에 따른 분기를 막는 제한적인 타입 시스템": <secf-StaticIFC--3>,
  "cf_well_typed의 타입 검사기": <secf-StaticIFC--3-1>,
  "cf_well_typed인 안전한 프로그램:": <secf-StaticIFC--3-2>,
  "cf_well_typed가 막는 명시적 흐름:": <secf-StaticIFC--3-3>,
  "cf_well_typed가 막는 암묵적 흐름:": <secf-StaticIFC--3-4>,
  "cf_well_typed가 강제하는 비간섭성": <secf-StaticIFC--3-5>,
  "비간섭성만을 위해서는 너무 강한 cf_well_typed": <secf-StaticIFC--3-6>,
  "비밀에 따른 분기를 허용하는 IFC 타입 시스템": <secf-StaticIFC--4>,
  "ni_well_typed 관계의 타입 검사기": <secf-StaticIFC--4-1>,
  "서로 다른 코드를 실행하는 동기화되지 않은 실행 다루기": <secf-StaticIFC--4-2>,
  "ni_well_typed인 명령이 비간섭적임을 보이기": <secf-StaticIFC--4-3>,
  "종료 민감 비간섭성을 위한 타입 시스템": <secf-StaticIFC--5>,
  "TSNI 타입 검사기": <secf-StaticIFC--5-1>,
  "tsni와 동치인 특성화": <secf-StaticIFC--5-2>,
  "먼저 ts_well_typed가 noninterference를 강제함을 증명하기": <secf-StaticIFC--5-3>,
  "이를 이용해 ts_well_typed가 동등 종료를 강제함을 보이기": <secf-StaticIFC--5-4>,
  "모두 합쳐서 ts_well_typed가 tsni를 강제함을 증명하기": <secf-StaticIFC--5-5>,
  "프로그램 분할 (선택 사항)": <secf-StaticIFC--6>,
  "제어 흐름 보안": <secf-StaticIFC--7>,
  "분기를 기록하는 계측된 의미론": <secf-StaticIFC--7-1>,
  "제어 흐름 보안의 정의": <secf-StaticIFC--7-2>,
  "제어 흐름 보안의 증명": <secf-StaticIFC--7-3>,
  "연습문제: 공개 출력 추가하기": <secf-StaticIFC--8>,
  "Noninterference": <secf-Noninterference>,
  "secf-Bib-Sabelfeld-and_Myers_2003": <secf-Bib-Sabelfeld-and_Myers_2003>,
  "secf-Bib-Volpano-et_al_1996": <secf-Bib-Volpano-et_al_1996>,
  "secf-Bib-Volpano-and_Smith_1997": <secf-Bib-Volpano-and_Smith_1997>,
  "secf-Bib-Zdancewic-et_al_2002": <secf-Bib-Zdancewic-et_al_2002>,
  "secf-Bib-Fournet-et_al_2009": <secf-Bib-Fournet-et_al_2009>,
  "secf-Bib-Molnar-et_al_2005": <secf-Bib-Molnar-et_al_2005>,
)

#let tokens = (
  "label_map": (body: [`LabelMap`], batchim: true),
  "pub_equiv": (body: [`PubEquiv`], batchim: false),
  "secure_com": (body: [`secureCom`], batchim: true),
  "secure_com2": (body: [`secureCom2`], batchim: false),
  "secure_com3": (body: [`secureCom3`], batchim: true),
  "secure_com1'": (body: [`secureCom1'`], batchim: true),
  "insecure_com1": (body: [`insecureCom1`], batchim: true, rieul: true),
  "termination_leak": (body: [`terminationLeak`], batchim: false),
  "L ⊢a- a ∈ public": (body: [`L ⊢a- a ∈ .public`], batchim: true),
  "L ⊢a- a ∈ secret": (body: [`L ⊢a- a ∈ .secret`], batchim: true),
  "L ⊢a- n ∈ public": (body: [`L ⊢a- n ∈ .public`], batchim: true),
  "L ⊢a- X ∈ (L X)": (body: [`L ⊢a- X ∈ L[X]`], batchim: false),
  "L ⊢b- b ∈ public": (body: [`L ⊢b- b ∈ .public`], batchim: true),
  "can_flow": (body: [`canFlow`], batchim: false),
  "la = secret": (body: [`la = .secret`], batchim: true),
  "lx = public": (body: [`lx = .public`], batchim: true),
  "can_flow la (L X) = true": (body: [`canFlow la L[X] = true`], batchim: false),
  "la = public ∨ L X = secret": (body: [`la = .public ∨ L[X] = .secret`], batchim: true),
  "L X = secret": (body: [`L[X] = .secret`], batchim: true),
  "can_flow (L x) public": (body: [`canFlow L[x] .public`], batchim: true),
  "pc=secret": (body: [`pc = .secret`], batchim: true),
  "cf_well_typed": (body: [`CfWellTyped`], batchim: false),
  "ni_well_typed": (body: [`NiWellTyped`], batchim: false),
  "ts_well_typed": (body: [`TsWellTyped`], batchim: false),
  "L;; secret ⊢ts- c": (body: [`L ;; .secret ⊢ts- c`], batchim: false),
  "noninterferent": (body: [`NoninterferentCom`], batchim: true),
  "noninterferent_com": (body: [`NoninterferentCom`], batchim: true),
  "noninterference": (body: [`NoninterferentCom`], batchim: true),
  "if b then c₁ else c₂": (body: [`if (b) {c₁} else {c₂}`], batchim: false),
  "beval s₁ b = beval s₂ b": (body: [`b.eval s₁ = b.eval s₂`], batchim: false),
  "aeval s₁ a = aeval s₂ a": (body: [`a.eval s₁ = a.eval s₂`], batchim: false),
  "ceval": (body: [`Com.EvalR`], batchim: true, rieul: true),
  "tsni": (body: [`TsniCom`], batchim: true),
  "E_Seq": (body: [`Com.EvalR.seq`], batchim: true),
  "E_WhileTrue": (body: [`Com.EvalR.whileTrue`], batchim: false),
  "pub_slice": (body: [`pubSlice`], batchim: false),
  "split_state": (body: [`splitState`], batchim: false),
  "sme_com": (body: [`SmeCom`], batchim: true),
  "partition_com": (body: [`PartitionCom`], batchim: true),
  "ts_cf_secure": (body: [`TsCfSecure`], batchim: false),
  "CFE_While": (body: [`CfEvalR.whileDo`], batchim: false),
  "output_insecure_com1": (body: [`outputInsecureCom1`], batchim: true, rieul: true),
  "output_insecure_com2": (body: [`outputInsecureCom2`], batchim: false),
  "output_secure": (body: [`OutputSecure`], batchim: false),
  "Admitted": (body: [`sorry`], batchim: false),
)

#let parts = (
  // StaticIFC
  "StaticIFC 1": ```lean
namespace SECF.StaticIFC

open scoped HasEval MyGetElem Com
open Com
open SECF.Noninterference
```,
  // 비간섭성 복습과 그 이상
  "비간섭성 복습과 그 이상 1": [
```lean
#print Label
```

#output(severity: "information", ```
inductive SECF.Noninterference.Label : Type
number of parameters: 0
constructors:
SECF.Noninterference.Label.public : Label
SECF.Noninterference.Label.secret : Label
```)

```lean
#print LabelMap
```

#output(severity: "information", ```
@[reducible] def SECF.Noninterference.LabelMap : Type :=
TotalMap Ident Label
```)
],
  "비간섭성 복습과 그 이상 2": [
```lean
#print PubEquiv
```

#output(severity: "information", ```
def SECF.Noninterference.PubEquiv : LabelMap → State → State → Prop :=
fun L s₁ s₂ => ∀ (x : Ident), L[x] = Label.public → s₁[x] = s₂[x]
```)
],
  "비간섭성 복습과 그 이상 3": [
```lean
#print NoninterferentCom
```

#output(severity: "information", ```
def SECF.Noninterference.NoninterferentCom : LabelMap → Com → Prop :=
fun L c => ∀ (s₁ s₂ s₁' s₂' : State), PubEquiv L s₁ s₂ → (s₁ =[ c ]=> s₁') → (s₂ =[ c ]=> s₂') → PubEquiv L s₁' s₂'
```)
],
  "비간섭성 복습과 그 이상 4": [
```lean
#print secureCom
```

#output(severity: "information", ```
def SECF.Noninterference.secureCom : Com :=
imp {X := X + 1; Y := X - 1 + Y * 2}
```)
],
  "비간섭성 복습과 그 이상 5": [
```lean
#print LXP
```

#output(severity: "information", ```
def SECF.Noninterference.LXP : LabelMap :=
X →ₜ Label.public ; { inner := fun x => Label.secret }
```)

```lean
#check (noninterferent_secure_com_a_bit_harder :
  NoninterferentCom LXP secureCom)
```
],
  "interferent_com_insecure_com1": [
```lean
#print insecureCom1
```

#output(severity: "information", ```
def SECF.Noninterference.insecureCom1 : Com :=
imp {X := Y + 1; Y := X - 1 + Y * 2}
```)

```lean
theorem interferent_com_insecure_com1 :
    ¬ NoninterferentCom LXP insecureCom1 := by
  unfold NoninterferentCom insecureCom1
  intro hni
  have h₁ : (Y →ₜ 0) =[ X := Y + 1; Y := X - 1 + Y * 2 ]=>
      (Y →ₜ 0 ; X →ₜ 1 ; Y →ₜ 0) := by
    apply EvalR.seq <;> apply EvalR.asgn <;> rfl
  have h₂ : (Y →ₜ 1) =[ X := Y + 1; Y := X - 1 + Y * 2 ]=>
      (Y →ₜ 3 ; X →ₜ 2 ; Y →ₜ 1) := by
    apply EvalR.seq <;> apply EvalR.asgn <;> rfl
  have heq : PubEquiv LXP (Y →ₜ 0) (Y →ₜ 1) := by
    intro x hx
    apply LXP_public at hx
    subst hx
    rfl
  specialize hni _ _ _ _ heq h₁ h₂ X LXPX
  -- X의 최종 값을 계산하면 모순 1 = 2가 나옵니다
  simp +decide at hni
```
],
  "비간섭성 복습과 그 이상 6": [
```lean
#print insecureCom2
```

#output(severity: "information", ```
def SECF.Noninterference.insecureCom2 : Com :=
imp {if (Y = 0) {Y := 42} else {X := X + 1}}
```)
],
  "interferent_insecure_com2_a_bit_harder": ```lean
theorem interferent_insecure_com2_a_bit_harder :
    ¬ NoninterferentCom LXP insecureCom2 := by
  unfold NoninterferentCom insecureCom2
  intro hni
  have h₁ : (Y →ₜ 0) =[ if (Y = 0) {Y := 42} else {X := X + 1} ]=>
      (Y →ₜ 42 ; Y →ₜ 0) := by
    apply EvalR.ifTrue
    · rfl
    · apply EvalR.asgn
      rfl
  have h₂ : (Y →ₜ 1) =[ if (Y = 0) {Y := 42} else {X := X + 1} ]=>
      (X →ₜ 1 ; Y →ₜ 1) := by
    apply EvalR.ifFalse
    · rfl
    · apply EvalR.asgn
      rfl
  have heq : PubEquiv LXP (Y →ₜ 0) (Y →ₜ 1) := by
    intro x hx
    apply LXP_public at hx
    subst hx
    rfl
  specialize hni _ _ _ _ heq h₁ h₂ X LXPX
  -- X의 최종 값을 계산하면 모순 0 = 1이 나옵니다
  simp +decide at hni
```,
  "secure_com2": ```lean
def secureCom2 : Com := imp {
  if (Y = 0) {
    X := Y  -- <- 무해한 명시적 흐름
  } else {
    X := 0  -- <- 무해한 암묵적 흐름
  }
}
```,
  "secure_com2_leaves_X_eq_0": ```lean
theorem secure_com2_leaves_X_eq_0 {s s' : State}
    (h : s =[ secureCom2 ]=> s') : s'[X] = 0 := by
  unfold secureCom2 at h
  cases h with
  | ifTrue hb hc =>
    -- then 분기: X := Y이지만, 조건이 Y = 0이라고 말해 줍니다
    cases hc with | asgn ha =>
    subst ha
    simp only [Bexp.eval_eq, Aexp.eval_id, Aexp.eval_num, beq_iff_eq] at hb
    simp [hb]
  | ifFalse _ hc =>
    -- else 분기: X := 0
    cases hc with | asgn ha =>
    subst ha
    simp
```,
  "noninterference_secure_com2": ```lean
theorem noninterference_secure_com2 :
    NoninterferentCom LXP secureCom2 := by
  unfold NoninterferentCom PubEquiv
  intro s₁ s₂ s₁' s₂' h h₁ h₂ x hx
  -- LXP_public은 Noninterference 장에서 증명했습니다
  apply LXP_public at hx
  subst hx
  rw [secure_com2_leaves_X_eq_0 h₁, secure_com2_leaves_X_eq_0 h₂]
```,
  "연습문제 noninterferent_secure_com1'": body => exercise(stars: 2, name: "noninterferent_secure_com1'", body),
  "secure_com1'": ```lean
def secureCom1' : Com := imp {
  X := Y + 1;      -- <- 무해한 명시적 흐름
  Y := X + Y * 2;
  X := 42          -- <- X는 나중에 덮어쓰입니다
}
```,
  "secure_com1'_leaves_X_eq_42": ```lean
theorem secure_com1'_leaves_X_eq_42 {s s' : State}
    (h : s =[ secureCom1' ]=> s') : s'[X] = 42 := by
  sorry
```,
  "noninterferent_secure_com1'": ```lean
theorem noninterferent_secure_com1' :
    NoninterferentCom LXP secureCom1' := by
  sorry
```,
  // 식에 레이블을 붙이는 타입 시스템
  // 레이블 결합하기
  "join": ```lean
def join (l₁ l₂ : Label) : Label :=
  match l₁ with
  | .public => l₂
  | .secret => .secret
```,
  "join_public_iff": ```lean
theorem join_public_iff {l₁ l₂ : Label} :
    join l₁ l₂ = .public ↔ l₁ = .public ∧ l₂ = .public := by
  cases l₁ <;> cases l₂ <;> simp [join]
```,
  "join_commutative": ```lean
theorem join_commutative {l₁ l₂ : Label} : join l₁ l₂ = join l₂ l₁ := by
  cases l₁ <;> cases l₂ <;> rfl

theorem join_assoc {l₁ l₂ l₃ : Label} :
    join l₁ (join l₂ l₃) = join (join l₁ l₂) l₃ := by
  cases l₁ <;> rfl

theorem join_idem {l : Label} : join l l = l := by
  cases l <;> rfl

theorem join_public {l₁ l₂ : Label} (h : join l₁ l₂ = .public) :
    l₁ = .public ∧ l₂ = .public := by
  apply join_public_iff.mp
  exact h

theorem join_public_l {l : Label} : join .public l = l := by
  rfl

theorem join_public_r {l : Label} : join l .public = l := by
  rw [join_commutative]
  rfl

theorem join_secret_l {l : Label} : join .secret l = .secret := by
  rfl

theorem join_secret_r {l : Label} : join l .secret = .secret := by
  rw [join_commutative]
  rfl
```,
  // 산술식의 타이핑
  "산술식의 타이핑 1": ```
-----------------  (AexpHasLabel.num)
L ⊢a- n ∈ .public
```,
  "산술식의 타이핑 2": ```
--------------  (AexpHasLabel.id)
L ⊢a- X ∈ L[X]
```,
  "산술식의 타이핑 3": ```
L ⊢a- a₁ ∈ l₁    L ⊢a- a₂ ∈ l₂
------------------------------  (AexpHasLabel.plus)
  L ⊢a- a₁ + a₂ ∈ join l₁ l₂
```,
  "산술식의 타이핑 4": ```
L ⊢a- a₁ ∈ l₁    L ⊢a- a₂ ∈ l₂
------------------------------  (AexpHasLabel.minus)
  L ⊢a- a₁ - a₂ ∈ join l₁ l₂
```,
  "산술식의 타이핑 5": ```
L ⊢a- a₁ ∈ l₁    L ⊢a- a₂ ∈ l₂
------------------------------  (AexpHasLabel.mult)
  L ⊢a- a₁ * a₂ ∈ join l₁ l₂
```,
  "aexp_has_label": ```lean
section
set_option hygiene false in
local notation:40 L:41 " ⊢a- " a:51 " ∈ " l:51 => AexpHasLabel L a l

inductive AexpHasLabel (L : LabelMap) : Aexp → Label → Prop where
  | num {n : Nat} :
      L ⊢a- .num n ∈ .public
  | id {x : Ident} :
      L ⊢a- .id x ∈ L[x]
  | plus {a₁ a₂ : Aexp} {l₁ l₂ : Label}
      (h₁ : L ⊢a- a₁ ∈ l₁) (h₂ : L ⊢a- a₂ ∈ l₂) :
      L ⊢a- aexp {a₁ + a₂} ∈ join l₁ l₂
  | minus {a₁ a₂ : Aexp} {l₁ l₂ : Label}
      (h₁ : L ⊢a- a₁ ∈ l₁) (h₂ : L ⊢a- a₂ ∈ l₂) :
      L ⊢a- aexp {a₁ - a₂} ∈ join l₁ l₂
  | mult {a₁ a₂ : Aexp} {l₁ l₂ : Label}
      (h₁ : L ⊢a- a₁ ∈ l₁) (h₂ : L ⊢a- a₂ ∈ l₂) :
      L ⊢a- aexp {a₁ * a₂} ∈ join l₁ l₂
end

scoped notation:40 L:41 " ⊢a- " a:51 " ∈ " l:51 => AexpHasLabel L a l
```,
  // 산술식의 레이블 계산하기
  "label_of_aexp": ```lean
def labelOfAexp (L : LabelMap) (a : Aexp) : Label :=
  match a with
  | .num _ => .public
  | .id x => L[x]
  | aexp {a₁ + a₂}
  | aexp {a₁ - a₂}
  | aexp {a₁ * a₂} => join (labelOfAexp L a₁) (labelOfAexp L a₂)

theorem label_of_aexp_sound (L : LabelMap) (a : Aexp) :
    L ⊢a- a ∈ labelOfAexp L a := by
  induction a <;> constructor <;> assumption

theorem label_of_aexp_unique {L : LabelMap} {a : Aexp} {l : Label}
    (h : L ⊢a- a ∈ l) : l = labelOfAexp L a := by
  induction h <;> simp_all [labelOfAexp]
```,
  // 산술식에 대한 타이핑에 의한 비간섭성
  "noninterferent_aexp": ```lean
theorem noninterferent_aexp {L : LabelMap} {s₁ s₂ : State} {a : Aexp}
    (heq : PubEquiv L s₁ s₂) (ht : L ⊢a- a ∈ .public) :
    a.eval s₁ = a.eval s₂ := by
  generalize hl : Label.public = l at ht
  induction ht with
  | num => rfl
  | id =>
    apply heq
    exact hl.symm
  | plus _ _ ih₁ ih₂ =>
    obtain ⟨h₁, h₂⟩ := join_public hl.symm
    simp [ih₁ h₁.symm, ih₂ h₂.symm]
  | minus _ _ ih₁ ih₂ =>
    obtain ⟨h₁, h₂⟩ := join_public hl.symm
    simp [ih₁ h₁.symm, ih₂ h₂.symm]
  | mult _ _ ih₁ ih₂ =>
    obtain ⟨h₁, h₂⟩ := join_public hl.symm
    simp [ih₁ h₁.symm, ih₂ h₂.symm]
```,
  // 불리언 식의 타이핑
  "불리언 식의 타이핑 1": ```
--------------------  (BexpHasLabel.tru)
L ⊢b- true ∈ .public
```,
  "불리언 식의 타이핑 2": ```
---------------------  (BexpHasLabel.fls)
L ⊢b- false ∈ .public
```,
  "불리언 식의 타이핑 3": ```
L ⊢a- a₁ ∈ l₁    L ⊢a- a₂ ∈ l₂
------------------------------  (BexpHasLabel.eq)
  L ⊢b- a₁ = a₂ ∈ join l₁ l₂
```,
  "불리언 식의 타이핑 4": ```
    ...
L ⊢b- b ∈ l
-------------  (BexpHasLabel.not)
L ⊢b- ¬ b ∈ l
```,
  "불리언 식의 타이핑 5": ```
L ⊢b- b₁ ∈ l₁    L ⊢b- b₂ ∈ l₂
------------------------------  (BexpHasLabel.and)
  L ⊢b- b₁ ∧ b₂ ∈ join l₁ l₂
```,
  "bexp_has_label": ```lean
section
set_option hygiene false in
local notation:40 L:41 " ⊢b- " b:51 " ∈ " l:51 => BexpHasLabel L b l

inductive BexpHasLabel (L : LabelMap) : Bexp → Label → Prop where
  | tru :
      L ⊢b- bexp {true} ∈ .public
  | fls :
      L ⊢b- bexp {false} ∈ .public
  | eq {a₁ a₂ : Aexp} {l₁ l₂ : Label}
      (h₁ : L ⊢a- a₁ ∈ l₁) (h₂ : L ⊢a- a₂ ∈ l₂) :
      L ⊢b- bexp {a₁ = a₂} ∈ join l₁ l₂
  | neq {a₁ a₂ : Aexp} {l₁ l₂ : Label}
      (h₁ : L ⊢a- a₁ ∈ l₁) (h₂ : L ⊢a- a₂ ∈ l₂) :
      L ⊢b- bexp {a₁ ≠ a₂} ∈ join l₁ l₂
  | le {a₁ a₂ : Aexp} {l₁ l₂ : Label}
      (h₁ : L ⊢a- a₁ ∈ l₁) (h₂ : L ⊢a- a₂ ∈ l₂) :
      L ⊢b- bexp {a₁ ≤ a₂} ∈ join l₁ l₂
  | gt {a₁ a₂ : Aexp} {l₁ l₂ : Label}
      (h₁ : L ⊢a- a₁ ∈ l₁) (h₂ : L ⊢a- a₂ ∈ l₂) :
      L ⊢b- bexp {a₁ > a₂} ∈ join l₁ l₂
  | not {b : Bexp} {l : Label}
      (h : L ⊢b- b ∈ l) :
      L ⊢b- bexp {¬ b} ∈ l
  | and {b₁ b₂ : Bexp} {l₁ l₂ : Label}
      (h₁ : L ⊢b- b₁ ∈ l₁) (h₂ : L ⊢b- b₂ ∈ l₂) :
      L ⊢b- bexp {b₁ ∧ b₂} ∈ join l₁ l₂
end

scoped notation:40 L:41 " ⊢b- " b:51 " ∈ " l:51 => BexpHasLabel L b l
```,
  // 불리언 식의 레이블 계산하기
  "label_of_bexp": ```lean
def labelOfBexp (L : LabelMap) (b : Bexp) : Label :=
  match b with
  | bexp {true} | bexp {false} => .public
  | bexp {a₁ = a₂}
  | bexp {a₁ ≠ a₂}
  | bexp {a₁ ≤ a₂}
  | bexp {a₁ > a₂} => join (labelOfAexp L a₁) (labelOfAexp L a₂)
  | bexp {¬ b} => labelOfBexp L b
  | bexp {b₁ ∧ b₂} => join (labelOfBexp L b₁) (labelOfBexp L b₂)

theorem label_of_bexp_sound (L : LabelMap) (b : Bexp) :
    L ⊢b- b ∈ labelOfBexp L b := by
  induction b with
  | bool b => cases b <;> constructor
  | _ => constructor <;> first | assumption | apply label_of_aexp_sound

theorem label_of_bexp_unique {L : LabelMap} {b : Bexp} {l : Label}
    (h : L ⊢b- b ∈ l) : l = labelOfBexp L b := by
  induction h with
  | tru | fls => rfl
  | eq h₁ h₂ | neq h₁ h₂ | le h₁ h₂ | gt h₁ h₂ =>
    rw [label_of_aexp_unique h₁, label_of_aexp_unique h₂]
    rfl
  | not _ ih =>
    rw [ih]
    rfl
  | and _ _ ih₁ ih₂ =>
    rw [ih₁, ih₂]
    rfl
```,
  // 불리언 식에 대한 타이핑에 의한 비간섭성
  "noninterferent_bexp": ```lean
theorem noninterferent_bexp {L : LabelMap} {s₁ s₂ : State} {b : Bexp}
    (heq : PubEquiv L s₁ s₂) (ht : L ⊢b- b ∈ .public) :
    b.eval s₁ = b.eval s₂ := by
  generalize hl : Label.public = l at ht
  induction ht with
  | tru | fls => rfl
  | eq h₁ h₂ | neq h₁ h₂ | le h₁ h₂ | gt h₁ h₂ =>
    obtain ⟨hl₁, hl₂⟩ := join_public hl.symm
    subst hl₁ hl₂
    simp [noninterferent_aexp heq h₁, noninterferent_aexp heq h₂]
  | not _ ih =>
    simp [ih hl]
  | and _ _ ih₁ ih₂ =>
    obtain ⟨hl₁, hl₂⟩ := join_public hl.symm
    simp [ih₁ hl₁.symm, ih₂ hl₂.symm]
```,
  // 비밀에 따른 분기를 막는 제한적인 타입 시스템
  "can_flow": ```lean
def canFlow (la lx : Label) : Bool :=
  match la, lx with
  | .secret, .public => false
  | _, _ => true
```,
  "can_flow_true_iff": ```lean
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

theorem can_flow_secret_l {l : Label} (h : canFlow .secret l = true) :
    l = .secret := by
  cases l
  · cases h
  · rfl

theorem can_flow_refl {l : Label} : canFlow l l = true := by
  cases l <;> rfl

theorem can_flow_trans {l₁ l₂ l₃ : Label}
    (h₁₂ : canFlow l₁ l₂ = true) (h₂₃ : canFlow l₂ l₃ = true) :
    canFlow l₁ l₃ = true := by
  cases l₁ <;> cases l₂
  · rfl
  · rfl
  · cases h₁₂
  · exact h₂₃

theorem can_flow_join_1 {l₁ l₂ l : Label}
    (h : canFlow (join l₁ l₂) l = true) : canFlow l₁ l = true := by
  cases l₁
  · rfl
  · exact h

theorem can_flow_join_2 {l₁ l₂ l : Label}
    (h : canFlow (join l₁ l₂) l = true) : canFlow l₂ l = true := by
  cases l₁
  · exact h
  · cases l₂
    · rfl
    · exact h

theorem can_flow_join_l {l₁ l₂ l : Label}
    (h₁ : canFlow l₁ l = true) (h₂ : canFlow l₂ l = true) :
    canFlow (join l₁ l₂) l = true := by
  cases l₁
  · exact h₂
  · exact h₁

theorem can_flow_join_r₁ {l l₁ l₂ : Label}
    (h : canFlow l l₁ = true) : canFlow l (join l₁ l₂) = true := by
  cases l <;> cases l₁
  · rfl
  · rfl
  · cases h
  · rfl

theorem can_flow_join_r₂ {l l₁ l₂ : Label}
    (h : canFlow l l₂ = true) : canFlow l (join l₁ l₂) = true := by
  cases l <;> cases l₁
  · rfl
  · rfl
  · exact h
  · rfl
```,
  "비밀에 따른 분기를 막는 제한적인 타입 시스템 1": ```
-----------  (CfWellTyped.skip)
L ⊢cf- skip
```,
  "비밀에 따른 분기를 막는 제한적인 타입 시스템 2": ```
L ⊢a- a ∈ la   canFlow la L[X] = true
-------------------------------------  (CfWellTyped.asgn)
            L ⊢cf- X := a
```,
  "비밀에 따른 분기를 막는 제한적인 타입 시스템 3": ```
L ⊢cf- c₁    L ⊢cf- c₂
----------------------  (CfWellTyped.seq)
     L ⊢cf- c₁; c₂
```,
  "비밀에 따른 분기를 막는 제한적인 타입 시스템 4": ```
L ⊢b- b ∈ .public    L ⊢cf- c₁    L ⊢cf- c₂
-------------------------------------------  (CfWellTyped.cond)
       L ⊢cf- if (b) {c₁} else {c₂}
```,
  "비밀에 따른 분기를 막는 제한적인 타입 시스템 5": ```
L ⊢b- b ∈ .public    L ⊢cf- c
-----------------------------  (CfWellTyped.whileDo)
     L ⊢cf- while (b) {c}
```,
  "cf_well_typed": ```lean
section
set_option hygiene false in
local notation:40 L:41 " ⊢cf- " c:41 => CfWellTyped L c

inductive CfWellTyped (L : LabelMap) : Com → Prop where
  | skip :
      L ⊢cf- imp {skip}
  | asgn {x : Ident} {a : Aexp} {la : Label}
      (ha : L ⊢a- a ∈ la) (hflow : canFlow la L[x] = true) :
      L ⊢cf- imp {x := a}
  | seq {c₁ c₂ : Com}
      (h₁ : L ⊢cf- c₁) (h₂ : L ⊢cf- c₂) :
      L ⊢cf- imp {c₁; c₂}
  | cond {b : Bexp} {c₁ c₂ : Com}
      (hb : L ⊢b- b ∈ .public) (h₁ : L ⊢cf- c₁) (h₂ : L ⊢cf- c₂) :
      L ⊢cf- imp {if (b) {c₁} else {c₂}}
  | whileDo {b : Bexp} {c₁ : Com}
      (hb : L ⊢b- b ∈ .public) (h₁ : L ⊢cf- c₁) :
      L ⊢cf- imp {while (b) {c₁}}
end

scoped notation:40 L:41 " ⊢cf- " c:41 => CfWellTyped L c
```,
  // cf_well_typed의 타입 검사기
  "cf_type_checker": ```lean
def cfTypeChecker (L : LabelMap) (c : Com) : Bool :=
  match c with
  | imp {skip} => true
  | imp {x := a} => canFlow (labelOfAexp L a) L[x]
  | imp {c₁; c₂} => cfTypeChecker L c₁ && cfTypeChecker L c₂
  | imp {if (b) {c₁} else {c₂}} =>
    (labelOfBexp L b == .public) &&
    cfTypeChecker L c₁ && cfTypeChecker L c₂
  | imp {while (b) {c₁}} =>
    (labelOfBexp L b == .public) && cfTypeChecker L c₁
```,
  "cf_type_checker_sound": ```lean
theorem cf_type_checker_sound {L : LabelMap} {c : Com}
    (h : cfTypeChecker L c = true) : L ⊢cf- c := by
  induction c with
  | skip => exact .skip
  | asgn x a =>
    simp only [cfTypeChecker] at h
    exact .asgn (label_of_aexp_sound L a) h
  | seq c₁ c₂ ih₁ ih₂ =>
    simp only [cfTypeChecker, Bool.and_eq_true] at h
    exact .seq (ih₁ h.1) (ih₂ h.2)
  | cond b c₁ c₂ ih₁ ih₂ =>
    simp only [cfTypeChecker, Bool.and_eq_true, Label.eqb_eq] at h
    obtain ⟨⟨hb, h₁⟩, h₂⟩ := h
    refine .cond ?_ (ih₁ h₁) (ih₂ h₂)
    rw [← hb]
    apply label_of_bexp_sound
  | whileDo b c₁ ih =>
    simp only [cfTypeChecker, Bool.and_eq_true, Label.eqb_eq] at h
    obtain ⟨hb, h₁⟩ := h
    refine .whileDo ?_ (ih h₁)
    rw [← hb]
    apply label_of_bexp_sound
```,
  "cf_well_typed의 타입 검사기 1": [
위 증명에서는 `exact .seq (ih₁ h.1) (ih₂ h.2)`처럼 생성자를 점 표기법으로 적용합니다. 목표가 `L ⊢cf- c` 꼴이므로 Lean은 `.seq`가 `CfWellTyped.seq`임을 알아냅니다. 생성자의 암묵적 인자(예를 들어 대입 규칙의 레이블 `la`)는 단일화로 채워지므로, 그 값을 미리 밝힐 필요가 없습니다. 아직 증명하지 않은 전제는 `refine .cond ?_ (ih₁ h₁) (ih₂ h₂)`처럼 `?_`로 남겨 두면 새 목표가 되어 나중에 증명할 수 있습니다. 이 장에서는 같은 방식으로 존재 양화사의 증인도 `refine ⟨t, ?_, ?_⟩`처럼 익명 생성자로 제시하고, 증인이 단일화로 정해질 때는 `⟨_, EvalR.asgn rfl⟩`처럼 밑줄로 남겨 둡니다.
],
  "cf_type_checker_complete": ```lean
theorem cf_type_checker_complete {L : LabelMap} {c : Com}
    (h : cfTypeChecker L c = false) : ¬ (L ⊢cf- c) := by
  intro hc
  induction hc with
  | skip => cases h
  | asgn ha hflow =>
    simp only [cfTypeChecker] at h
    rw [← label_of_aexp_unique ha, hflow] at h
    cases h
  | seq _ _ ih₁ ih₂ =>
    simp only [cfTypeChecker, Bool.and_eq_false_iff] at h
    rcases h with h | h
    · exact ih₁ h
    · exact ih₂ h
  | cond hb _ _ ih₁ ih₂ =>
    simp only [cfTypeChecker, Bool.and_eq_false_iff, Label.eqb_neq] at h
    rcases h with (h | h) | h
    · exact h (label_of_bexp_unique hb).symm
    · exact ih₁ h
    · exact ih₂ h
  | whileDo hb _ ih =>
    simp only [cfTypeChecker, Bool.and_eq_false_iff, Label.eqb_neq] at h
    rcases h with h | h
    · exact h (label_of_bexp_unique hb).symm
    · exact ih h
```,
  // cf_well_typed인 안전한 프로그램:
  "cf_wt_secure_com": ```lean
theorem cf_wt_secure_com :
    LXP ⊢cf- imp {
      X := X + 1;     -- 검사: canFlow .public .public (OK!)
      Y := X + Y * 2  -- 검사: canFlow .secret .secret (OK!)
    } := by
  apply cf_type_checker_sound
  rfl
```,
  // cf_well_typed가 막는 명시적 흐름:
  "not_cf_wt_insecure_com1": ```lean
theorem not_cf_wt_insecure_com1 :
    ¬ (LXP ⊢cf- imp {
      X := Y + 1;     -- 검사: canFlow .secret .public (실패!)
      Y := X + Y * 2  -- 검사: canFlow .secret .secret (OK!)
    }) := by
  apply cf_type_checker_complete
  rfl
```,
  // cf_well_typed가 막는 암묵적 흐름:
  "not_cf_wt_insecure_com2": ```lean
theorem not_cf_wt_insecure_com2 :
    ¬ (LXP ⊢cf- imp {
      if (Y = 0) {  -- 검사: LXP ⊢b- Y = 0 ∈ .public (실패!)
        Y := 42
      } else {
        X := X + 1  -- <- 나쁜 암묵적 흐름!
      }
    }) := by
  apply cf_type_checker_complete
  rfl
```,
  // cf_well_typed가 강제하는 비간섭성
  "pub_equiv_update_same": ```lean
theorem pub_equiv_update_same {L : LabelMap} {s₁ s₂ : State}
    {x : Ident} {v : Nat}
    (heq : PubEquiv L s₁ s₂) :
    PubEquiv L (x →ₜ v ; s₁) (x →ₜ v ; s₂) := by
  intro y hy
  rw [TotalMap.update_apply, TotalMap.update_apply]
  -- 두 쪽은 else 분기에서만 다릅니다
  rw [heq y hy]

theorem pub_equiv_update_secret_l {L : LabelMap} {s₁ s₂ : State}
    {x : Ident} {v : Nat}
    (heq : PubEquiv L s₁ s₂) (hx : L[x] = .secret) :
    PubEquiv L (x →ₜ v ; s₁) s₂ := by
  intro y hy
  -- 비밀인 x는 공개인 y일 수 없습니다
  have hxy : x ≠ y := by
    intro hc
    subst hc
    rw [hy] at hx
    cases hx
  rw [TotalMap.update_neq hxy]
  exact heq y hy

theorem pub_equiv_update_secret_r {L : LabelMap} {s₁ s₂ : State}
    {x : Ident} {v : Nat}
    (heq : PubEquiv L s₁ s₂) (hx : L[x] = .secret) :
    PubEquiv L s₁ (x →ₜ v ; s₂) := by
  apply pub_equiv_sym
  apply pub_equiv_update_secret_l
  · exact pub_equiv_sym heq
  · exact hx

theorem pub_equiv_update_secret {L : LabelMap} {s₁ s₂ : State}
    {x : Ident} {v₁ v₂ : Nat}
    (heq : PubEquiv L s₁ s₂) (hx : L[x] = .secret) :
    PubEquiv L (x →ₜ v₁ ; s₁) (x →ₜ v₂ ; s₂) := by
  apply pub_equiv_update_secret_l
  · apply pub_equiv_update_secret_r
    · exact heq
    · exact hx
  · exact hx
```,
  "cf_well_typed_noninterferent": ```lean
theorem cf_well_typed_noninterferent {L : LabelMap} {c : Com}
    (hwt : L ⊢cf- c) : NoninterferentCom L c := by
  intro s₁ s₂ s₁' s₂' heq heval₁ heval₂
  induction heval₁ generalizing s₂ s₂' with
  | skip =>
    -- skip
    cases heval₂
    exact heq
  | asgn ha₁ =>
    -- 대입
    cases heval₂ with | asgn ha₂ =>
    cases hwt with | asgn hla hflow =>
    subst ha₁ ha₂
    rcases can_flow_true_iff.mp hflow with hla' | hx
    · -- la = public: 양쪽 모두 x에 같은 값을 대입합니다
      subst hla'
      rw [noninterferent_aexp heq hla]
      exact pub_equiv_update_same heq
    · -- L x = secret: 대입되는 값은 상관없습니다
      exact pub_equiv_update_secret heq hx
  | seq _ _ ih₁ ih₂ =>
    -- 순차
    cases heval₂ with | seq h₁ h₂ =>
    cases hwt with | seq hwt₁ hwt₂ =>
    exact ih₂ hwt₂ _ _ (ih₁ hwt₁ _ _ heq h₁) h₂
  | ifTrue hb₁ _ ih =>
    cases hwt with | cond hb hwt₁ _ =>
    cases heval₂ with
    | ifTrue _ h₂ =>
      -- ifTrue + ifTrue
      exact ih hwt₁ _ _ heq h₂
    | ifFalse hb₂ _ =>
      -- ifTrue + ifFalse - 모순 (타이핑이 막아 줌)
      rw [noninterferent_bexp heq hb, hb₂] at hb₁
      cases hb₁
  | ifFalse hb₁ _ ih =>
    cases hwt with | cond hb _ hwt₂ =>
    cases heval₂ with
    | ifTrue hb₂ _ =>
      -- ifFalse + ifTrue - 모순 (타이핑이 막아 줌)
      rw [noninterferent_bexp heq hb, hb₂] at hb₁
      cases hb₁
    | ifFalse _ h₂ =>
      -- ifFalse + ifFalse
      exact ih hwt₂ _ _ heq h₂
  | whileFalse hb₁ =>
    cases hwt with | whileDo hb _ =>
    cases heval₂ with
    | whileFalse _ =>
      -- whileFalse + whileFalse
      exact heq
    | whileTrue hb₂ _ _ =>
      -- whileFalse + whileTrue - 모순 (타이핑이 막아 줌)
      rw [noninterferent_bexp heq hb, hb₂] at hb₁
      cases hb₁
  | whileTrue hb₁ _ _ ih₁ ih₂ =>
    cases hwt with | whileDo hb hwt₁ =>
    cases heval₂ with
    | whileFalse hb₂ =>
      -- whileTrue + whileFalse - 모순 (타이핑이 막아 줌)
      rw [noninterferent_bexp heq hb, hb₂] at hb₁
      cases hb₁
    | whileTrue _ h₁ h₂ =>
      -- whileTrue + whileTrue
      exact ih₂ (.whileDo hb hwt₁) _ _ (ih₁ hwt₁ _ _ heq h₁) h₂
```,
  "cf_well_typed가 강제하는 비간섭성 1": ```
∀ s₁ s₂ s₁' s₂',
  PubEquiv L s₁ s₂ →
  (s₁ =[ c ]=> s₁') →
  (s₂ =[ c ]=> s₂') →
  PubEquiv L s₁' s₂'
```,
  // 비간섭성만을 위해서는 너무 강한 cf_well_typed
  "연습문제 not_cf_wt_noninterferent_com": body => exercise(stars: 1, name: "not_cf_wt_noninterferent_com", body),
  "not_cf_wt_noninterferent_com": ```lean
theorem not_cf_wt_noninterferent_com :
    ¬ (LXP ⊢cf- imp {
      if (Y = 0) {  -- 검사: LXP ⊢b- Y = 0 ∈ .public (실패!)
        Z := 0
      } else {
        skip
      }
    }) := by
  sorry
```,
  "not_cf_wt_noninterferent_com_is_noninterferent": ```lean
theorem not_cf_wt_noninterferent_com_is_noninterferent :
    NoninterferentCom LXP (imp {
      if (Y = 0) {
        Z := 0
      } else {
        skip
      }
    }) := by
  unfold NoninterferentCom
  intro s₁ s₂ s₁' s₂' h red₁ red₂
  cases red₁ with
  | ifTrue _ h₁ =>
    cases h₁ with | asgn _ =>
    cases red₂ with
    | ifTrue _ h₂ =>
      cases h₂ with | asgn _ =>
      -- 두 실행 모두 비밀인 Z에 대입합니다
      exact pub_equiv_update_secret h rfl
    | ifFalse _ h₂ =>
      cases h₂
      -- 첫 번째 실행만 Z에 대입합니다
      exact pub_equiv_update_secret_l h rfl
  | ifFalse _ h₁ =>
    cases h₁
    cases red₂ with
    | ifTrue _ h₂ =>
      cases h₂ with | asgn _ =>
      -- 두 번째 실행만 Z에 대입합니다
      exact pub_equiv_update_secret_r h rfl
    | ifFalse _ h₂ =>
      cases h₂
      -- 어느 실행도 대입하지 않으므로 상태가 바뀌지 않습니다
      exact h
```,
  // 비밀에 따른 분기를 허용하는 IFC 타입 시스템
  "비밀에 따른 분기를 허용하는 IFC 타입 시스템 1": ```
-----------------  (NiWellTyped.skip)
L ;; pc ⊢ni- skip
```,
  "비밀에 따른 분기를 허용하는 IFC 타입 시스템 2": ```
L ⊢a- a ∈ la   canFlow (join pc la) L[X] = true
-----------------------------------------------  (NiWellTyped.asgn)
              L ;; pc ⊢ni- X := a
```,
  "비밀에 따른 분기를 허용하는 IFC 타입 시스템 3": ```
L ;; pc ⊢ni- c₁    L ;; pc ⊢ni- c₂
----------------------------------  (NiWellTyped.seq)
        L ;; pc ⊢ni- c₁; c₂
```,
  "비밀에 따른 분기를 허용하는 IFC 타입 시스템 4": ```
L ⊢b- b ∈ l    L ;; join pc l ⊢ni- c₁
       L ;; join pc l ⊢ni- c₂
-------------------------------------  (NiWellTyped.cond)
  L ;; pc ⊢ni- if (b) {c₁} else {c₂}
```,
  "비밀에 따른 분기를 허용하는 IFC 타입 시스템 5": ```
L ⊢b- b ∈ l    L ;; join pc l ⊢ni- c
------------------------------------  (NiWellTyped.whileDo)
   L ;; pc ⊢ni- while (b) {c}
```,
  "비밀에 따른 분기를 허용하는 IFC 타입 시스템 6": [
순차 규칙도 겉보기보다 흥미롭습니다. `c₁`과 `c₂` 모두 순차 전체와 _같은_ `pc` 레이블 아래에서 타입 검사됩니다. 특히 `c₁` _안에서_ 비밀에 따라 분기하면 `c₁`의 분기들에 대해서만 pc 레이블이 올라갑니다. 이 분기들이 끝나면 제어 흐름은 하나의 프로그램 지점으로 다시 합쳐지고, 어느 분기를 택했든 `c₂`가 실행됩니다. 따라서 `c₁`의 분기에 영향을 받지 않는 원래의 `pc` 레이블에서 `c₂`를 타입 검사해도 괜찮습니다. 예를 들어 `if (Y = 0) {Z := 0} else {skip}; X := 42`는 타입이 올바릅니다. 공개 변수 `X`에 대한 대입은 제어 흐름이 합쳐진 뒤에야 일어나므로, 비밀 `Y`에 관한 정보를 전혀 누출하지 않습니다. 이렇게 pc 레이블을 되돌릴 수 있는 것은 Imp에 구조적 제어 흐름만 있기 때문입니다. 구조화되지 않은 점프(예를 들어 `goto`)가 있는 언어에서는 pc 레이블을 추적하기가 훨씬 어려울 것입니다.
],
  "ni_well_typed": ```lean
section
set_option hygiene false in
local notation:40 L:41 " ;; " pc:41 " ⊢ni- " c:41 => NiWellTyped L pc c

inductive NiWellTyped (L : LabelMap) : Label → Com → Prop where
  | skip {pc : Label} :
      L ;; pc ⊢ni- imp {skip}
  | asgn {pc : Label} {x : Ident} {a : Aexp} {la : Label}
      (ha : L ⊢a- a ∈ la) (hflow : canFlow (join pc la) L[x] = true) :
      L ;; pc ⊢ni- imp {x := a}
  | seq {pc : Label} {c₁ c₂ : Com}
      (h₁ : L ;; pc ⊢ni- c₁) (h₂ : L ;; pc ⊢ni- c₂) :
      L ;; pc ⊢ni- imp {c₁; c₂}
  | cond {pc : Label} {b : Bexp} {l : Label} {c₁ c₂ : Com}
      (hb : L ⊢b- b ∈ l)
      (h₁ : L ;; join pc l ⊢ni- c₁) (h₂ : L ;; join pc l ⊢ni- c₂) :
      L ;; pc ⊢ni- imp {if (b) {c₁} else {c₂}}
  | whileDo {pc : Label} {b : Bexp} {l : Label} {c₁ : Com}
      (hb : L ⊢b- b ∈ l) (h₁ : L ;; join pc l ⊢ni- c₁) :
      L ;; pc ⊢ni- imp {while (b) {c₁}}
end

scoped notation:40 L:41 " ;; " pc:41 " ⊢ni- " c:41 => NiWellTyped L pc c
```,
  // ni_well_typed 관계의 타입 검사기
  "ni_type_checker": ```lean
def niTypeChecker (L : LabelMap) (pc : Label) (c : Com) : Bool :=
  match c with
  | imp {skip} => true
  | imp {x := a} => canFlow (join pc (labelOfAexp L a)) L[x]
  | imp {c₁; c₂} => niTypeChecker L pc c₁ && niTypeChecker L pc c₂
  | imp {if (b) {c₁} else {c₂}} =>
    niTypeChecker L (join pc (labelOfBexp L b)) c₁ &&
    niTypeChecker L (join pc (labelOfBexp L b)) c₂
  | imp {while (b) {c₁}} =>
    niTypeChecker L (join pc (labelOfBexp L b)) c₁

theorem ni_type_checker_sound {L : LabelMap} {pc : Label} {c : Com}
    (h : niTypeChecker L pc c = true) : L ;; pc ⊢ni- c := by
  induction c generalizing pc with
  | skip => exact .skip
  | asgn x a =>
    simp only [niTypeChecker] at h
    exact .asgn (label_of_aexp_sound L a) h
  | seq c₁ c₂ ih₁ ih₂ =>
    simp only [niTypeChecker, Bool.and_eq_true] at h
    exact .seq (ih₁ h.1) (ih₂ h.2)
  | cond b c₁ c₂ ih₁ ih₂ =>
    simp only [niTypeChecker, Bool.and_eq_true] at h
    exact .cond (label_of_bexp_sound L b) (ih₁ h.1) (ih₂ h.2)
  | whileDo b c₁ ih =>
    simp only [niTypeChecker] at h
    exact .whileDo (label_of_bexp_sound L b) (ih h)

theorem ni_type_checker_complete {L : LabelMap} {pc : Label} {c : Com}
    (h : niTypeChecker L pc c = false) : ¬ (L ;; pc ⊢ni- c) := by
  intro hc
  induction hc with
  | skip => cases h
  | asgn ha hflow =>
    simp only [niTypeChecker] at h
    rw [← label_of_aexp_unique ha, hflow] at h
    cases h
  | seq _ _ ih₁ ih₂ =>
    simp only [niTypeChecker, Bool.and_eq_false_iff] at h
    rcases h with h | h
    · exact ih₁ h
    · exact ih₂ h
  | cond hb _ _ ih₁ ih₂ =>
    simp only [niTypeChecker, Bool.and_eq_false_iff] at h
    rw [← label_of_bexp_unique hb] at h
    rcases h with h | h
    · exact ih₁ h
    · exact ih₂ h
  | whileDo hb _ ih =>
    simp only [niTypeChecker] at h
    rw [← label_of_bexp_unique hb] at h
    exact ih h
```,
  "secure_com3": ```lean
def secureCom3 : Com := imp {
  if (Y = 0) {  -- pc 레이블을 public에서 secret으로 올립니다
    Z := 0      -- 검사: canFlow .secret .secret (OK!)
  } else {
    skip
  };
  X := 42       -- pc가 public으로 되돌아갑니다;
                -- 검사: canFlow .public .public (OK!)
}

theorem secure_com3_ni_well_typed :
    LXP ;; .public ⊢ni- secureCom3 := by
  apply ni_type_checker_sound
  rfl
```,
  "not_ni_wt_insecure_com2": ```lean
theorem not_ni_wt_insecure_com2 :
    ¬ (LXP ;; .public ⊢ni- imp {
      if (Y = 0) {  -- pc 레이블을 public에서 secret으로 올립니다
        Y := 42
      } else {
        X := X + 1  -- 검사: canFlow .secret .public (실패!)
      }
    }) := by
  apply ni_type_checker_complete
  rfl
```,
  // 서로 다른 코드를 실행하는 동기화되지 않은 실행 다루기
  "secret_run": ```lean
theorem secret_run {L : LabelMap} {c : Com} {s s' : State}
    (hwt : L ;; .secret ⊢ni- c) (heval : s =[ c ]=> s') :
    PubEquiv L s s' := by
  induction heval with
  | skip => exact pub_equiv_refl L _
  | asgn _ =>
    cases hwt with | asgn _ hflow =>
    -- 대입 경우: 암묵적 흐름을 막는 데 결정적입니다
    apply pub_equiv_update_secret_r
    · exact pub_equiv_refl L _
    · -- 타입 시스템은 비밀에 따라 분기한 뒤에
      -- 공개 변수에 대입하는 것을 막습니다
      rw [join_secret_l] at hflow
      exact can_flow_secret_l hflow
  | seq _ _ ih₁ ih₂ =>
    cases hwt with | seq hwt₁ hwt₂ =>
    exact pub_equiv_trans (ih₁ hwt₁) (ih₂ hwt₂)
  | ifTrue _ _ ih =>
    cases hwt with | cond _ hwt₁ _ =>
    exact ih hwt₁
  | ifFalse _ _ ih =>
    cases hwt with | cond _ _ hwt₂ =>
    exact ih hwt₂
  | whileFalse _ => exact pub_equiv_refl L _
  | whileTrue _ _ _ ih₁ ih₂ =>
    cases hwt with | whileDo hb hwt₁ =>
    exact pub_equiv_trans (ih₁ hwt₁) (ih₂ (.whileDo hb hwt₁))

theorem different_code {L : LabelMap} {c₁ c₂ : Com}
    {s₁ s₂ s₁' s₂' : State}
    (hwt₁ : L ;; .secret ⊢ni- c₁) (hwt₂ : L ;; .secret ⊢ni- c₂)
    (hequiv : PubEquiv L s₁ s₂)
    (heval₁ : s₁ =[ c₁ ]=> s₁') (heval₂ : s₂ =[ c₂ ]=> s₂') :
    PubEquiv L s₁' s₂' := by
  have h₁ := secret_run hwt₁ heval₁
  have h₂ := secret_run hwt₂ heval₂
  apply pub_equiv_sym at h₁
  exact pub_equiv_trans h₁ (pub_equiv_trans hequiv h₂)
```,
  // ni_well_typed인 명령이 비간섭적임을 보이기
  "ni_well_typed_noninterferent": ```lean
theorem ni_well_typed_noninterferent {L : LabelMap} {pc : Label} {c : Com}
    (hwt : L ;; pc ⊢ni- c) : NoninterferentCom L c := by
  intro s₁ s₂ s₁' s₂' heq heval₁ heval₂
  induction heval₁ generalizing pc s₂ s₂' with
  | skip =>
    cases heval₂
    exact heq
  | asgn ha₁ =>
    -- 대입
    cases heval₂ with | asgn ha₂ =>
    cases hwt with | asgn hla hflow =>
    subst ha₁ ha₂
    rcases can_flow_true_iff.mp hflow with hla' | hx
    · -- la = public: 양쪽 모두 x에 같은 값을 대입합니다
      obtain ⟨_, hla'⟩ := join_public hla'
      subst hla'
      rw [noninterferent_aexp heq hla]
      exact pub_equiv_update_same heq
    · -- L x = secret: 대입되는 값은 상관없습니다
      exact pub_equiv_update_secret heq hx
  | seq _ _ ih₁ ih₂ =>
    cases heval₂ with | seq h₁ h₂ =>
    cases hwt with | seq hwt₁ hwt₂ =>
    exact ih₂ hwt₂ _ _ (ih₁ hwt₁ _ _ heq h₁) h₂
  | ifTrue hb₁ hc₁ ih =>
    cases hwt with | @cond _ _ l _ _ hb hwt₁ hwt₂ =>
    cases heval₂ with
    | ifTrue _ h₂ =>
      -- if true-true
      exact ih hwt₁ _ _ heq h₂
    | ifFalse hb₂ h₂ =>
      -- if true-false
      cases l
      · rw [noninterferent_bexp heq hb, hb₂] at hb₁
        cases hb₁
      · rw [join_secret_r] at hwt₁ hwt₂
        exact different_code hwt₁ hwt₂ heq hc₁ h₂
  | ifFalse hb₁ hc₂ ih =>
    cases hwt with | @cond _ _ l _ _ hb hwt₁ hwt₂ =>
    cases heval₂ with
    | ifTrue hb₂ h₁ =>
      -- if false-true
      cases l
      · rw [noninterferent_bexp heq hb, hb₂] at hb₁
        cases hb₁
      · rw [join_secret_r] at hwt₁ hwt₂
        exact different_code hwt₂ hwt₁ heq hc₂ h₁
    | ifFalse _ h₂ =>
      -- if false-false
      exact ih hwt₂ _ _ heq h₂
  | whileFalse hb₁ =>
    cases hwt with | @whileDo _ _ l _ hb hwt₁ =>
    cases heval₂ with
    | whileFalse _ =>
      -- while false-false
      exact heq
    | whileTrue hb₂ h₁ h₂ =>
      -- while false-true
      cases l
      · rw [noninterferent_bexp heq hb, hb₂] at hb₁
        cases hb₁
      · rw [join_secret_r] at hwt₁
        exact different_code .skip (.seq hwt₁ (.whileDo hb hwt₁))
          heq .skip (.seq h₁ h₂)
  | whileTrue hb₁ hc hloop ih₁ ih₂ =>
    cases hwt with | @whileDo _ _ l _ hb hwt₁ =>
    cases heval₂ with
    | whileFalse hb₂ =>
      -- while true-false
      cases l
      · rw [noninterferent_bexp heq hb, hb₂] at hb₁
        cases hb₁
      · rw [join_secret_r] at hwt₁
        exact different_code (.seq hwt₁ (.whileDo hb hwt₁)) .skip
          heq (.seq hc hloop) .skip
    | whileTrue _ h₁ h₂ =>
      -- while true-true
      exact ih₂ (.whileDo hb hwt₁) _ _ (ih₁ hwt₁ _ _ heq h₁) h₂
```,
  // 종료 민감 비간섭성을 위한 타입 시스템
  "종료 민감 비간섭성을 위한 타입 시스템 1": ```
L ⊢b- b ∈ l    L ;; join pc l ⊢ni- c
------------------------------------  (NiWellTyped.whileDo)
   L ;; pc ⊢ni- while (b) {c}
```,
  "종료 민감 비간섭성을 위한 타입 시스템 2": ```
L ⊢b- b ∈ .public    L ;; .public ⊢ts- c
----------------------------------------  (TsWellTyped.whileDo)
   L ;; .public ⊢ts- while (b) {c}
```,
  "ts_well_typed": ```lean
section
set_option hygiene false in
local notation:40 L:41 " ;; " pc:41 " ⊢ts- " c:41 => TsWellTyped L pc c

inductive TsWellTyped (L : LabelMap) : Label → Com → Prop where
  | skip {pc : Label} :
      L ;; pc ⊢ts- imp {skip}
  | asgn {pc : Label} {x : Ident} {a : Aexp} {la : Label}
      (ha : L ⊢a- a ∈ la) (hflow : canFlow (join pc la) L[x] = true) :
      L ;; pc ⊢ts- imp {x := a}
  | seq {pc : Label} {c₁ c₂ : Com}
      (h₁ : L ;; pc ⊢ts- c₁) (h₂ : L ;; pc ⊢ts- c₂) :
      L ;; pc ⊢ts- imp {c₁; c₂}
  | cond {pc : Label} {b : Bexp} {l : Label} {c₁ c₂ : Com}
      (hb : L ⊢b- b ∈ l)
      (h₁ : L ;; join pc l ⊢ts- c₁) (h₂ : L ;; join pc l ⊢ts- c₂) :
      L ;; pc ⊢ts- imp {if (b) {c₁} else {c₂}}
  | whileDo {b : Bexp} {c₁ : Com}
      (hb : L ⊢b- b ∈ .public)    -- <-- 새로 추가
      (h₁ : L ;; .public ⊢ts- c₁) : -- <-- pc = public일 때만
      L ;; .public ⊢ts- imp {while (b) {c₁}}
end

scoped notation:40 L:41 " ;; " pc:41 " ⊢ts- " c:41 => TsWellTyped L pc c
```,
  // TSNI 타입 검사기
  "연습문제 ts_type_checker": body => exercise(stars: 2, name: "tsTypeChecker", body),
  "ts_type_checker": ```lean
def tsTypeChecker (L : LabelMap) (pc : Label) (c : Com) : Bool :=
  match c with
  | imp {skip} => true
  | imp {x := a} => canFlow (join pc (labelOfAexp L a)) L[x]
  | imp {c₁; c₂} => tsTypeChecker L pc c₁ && tsTypeChecker L pc c₂
  | imp {if (b) {c₁} else {c₂}} =>
    tsTypeChecker L (join pc (labelOfBexp L b)) c₁ &&
    tsTypeChecker L (join pc (labelOfBexp L b)) c₂
  --  여기를 채우세요
  | _ => false -- <--- while에 대한 타입 검사 코드를 여기에 추가하세요
```,
  "연습문제 ts_type_checker_sound": body => exercise(stars: 2, name: "ts_type_checker_sound", body),
  "ts_type_checker_sound": ```lean
theorem ts_type_checker_sound {L : LabelMap} {pc : Label} {c : Com}
    (h : tsTypeChecker L pc c = true) : L ;; pc ⊢ts- c := by
  sorry
```,
  "연습문제 ts_type_checker_complete": body => exercise(stars: 2, name: "ts_type_checker_complete", body),
  "ts_type_checker_complete": ```lean
theorem ts_type_checker_complete {L : LabelMap} {pc : Label} {c : Com}
    (h : tsTypeChecker L pc c = false) : ¬ (L ;; pc ⊢ts- c) := by
  sorry
```,
  "TSNI 타입 검사기 1": [
```lean
#print terminationLeak
```

#output(severity: "information", ```
def SECF.Noninterference.terminationLeak : Com :=
imp {if (Y = 0) {while (true) {skip}} else {skip}}
```)
],
  "ni_termination_leak": ```lean
theorem ni_termination_leak :
    LXP ;; .public ⊢ni- terminationLeak := by
  apply ni_type_checker_sound
  rfl
```,
  "연습문제 not_ts_non_termination_com": body => exercise(stars: 1, name: "not_ts_non_termination_com", body),
  "not_ts_non_termination_com": ```lean
theorem not_ts_non_termination_com :
    ¬ (LXP ;; .public ⊢ts- terminationLeak) := by
  sorry
```,
  "TSNI 타입 검사기 2": [
```lean
#print TsniComR
```

#output(severity: "information", ```
def SECF.Noninterference.TsniComR : (Com → State → State → Prop) → LabelMap → Com → Prop :=
fun R L c => ∀ (s₁ s₂ s₁' : State), R c s₁ s₁' → PubEquiv L s₁ s₂ → ∃ s₂', R c s₂ s₂' ∧ PubEquiv L s₁' s₂'
```)
],
  "tsni_com": ```lean
def TsniCom : LabelMap → Com → Prop := TsniComR Com.EvalR
```,
  // tsni와 동치인 특성화
  "pub_equiv_equiterminating": ```lean
def PubEquivEquiterminating (L : LabelMap) (c : Com) : Prop :=
  ∀ s₁ s₁',
    (s₁ =[ c ]=> s₁') →
    ∀ s₂, PubEquiv L s₁ s₂ →
    ∃ s₂', s₂ =[ c ]=> s₂'

def TsniAlt (L : LabelMap) (c : Com) : Prop :=
  NoninterferentCom L c ∧ PubEquivEquiterminating L c

theorem tsni_com_tsni_alt_same (L : LabelMap) (c : Com) :
    TsniCom L c ↔ TsniAlt L c := by
  unfold TsniCom TsniComR TsniAlt
  constructor
  -- TsniCom → TsniAlt
  · intro h
    constructor
    · -- noninterferent
      unfold NoninterferentCom
      intro s₁ s₂ s₁' s₂' peq e₁ e₂
      obtain ⟨s₂'', e₂', peq'⟩ := h s₁ s₂ s₁' e₁ peq
      -- TsniCom 정의는 Imp가 결정적이어야 함을 요구합니다.
      rw [ceval_deterministic e₂ e₂']
      exact peq'
    · -- pub_equiv_equiterminating
      unfold PubEquivEquiterminating
      intro s₁ s₁' e₁ s₂ peq₁
      obtain ⟨s₂', e₂, _⟩ := h s₁ s₂ s₁' e₁ peq₁
      exact ⟨s₂', e₂⟩
  -- TsniAlt → TsniCom
  · intro ⟨ni, eqt⟩ s₁ s₂ s₁' e₁ peq
    obtain ⟨s₂', e⟩ := eqt s₁ s₁' e₁ s₂ peq
    exact ⟨s₂', e, ni s₁ s₂ s₁' s₂' peq e₁ e⟩
```,
  // 먼저 ts_well_typed가 noninterference를 강제함을 증명하기
  "ts_well_typed_ni_well_typed": ```lean
theorem ts_well_typed_ni_well_typed {L : LabelMap} {c : Com} {pc : Label}
    (h : L ;; pc ⊢ts- c) : L ;; pc ⊢ni- c := by
  induction h <;> constructor <;> assumption

theorem ts_well_typed_noninterferent {L : LabelMap} {c : Com}
    (h : L ;; .public ⊢ts- c) : NoninterferentCom L c := by
  apply ts_well_typed_ni_well_typed at h
  apply ni_well_typed_noninterferent at h
  exact h
```,
  // 이를 이용해 ts_well_typed가 동등 종료를 강제함을 보이기
  "ts_secret_run_terminating": ```lean
theorem ts_secret_run_terminating {L : LabelMap} {c : Com} {s : State}
    (hwt : L ;; .secret ⊢ts- c) : ∃ s', s =[ c ]=> s' := by
  generalize hl : Label.secret = l at hwt
  induction hwt generalizing s with
  | skip => exact ⟨s, EvalR.skip⟩
  | asgn => exact ⟨_, EvalR.asgn rfl⟩
  | seq _ _ ih₁ ih₂ =>
    obtain ⟨s', h₁⟩ := ih₁ hl (s := s)
    obtain ⟨s'', h₂⟩ := ih₂ hl (s := s')
    exact ⟨s'', EvalR.seq h₁ h₂⟩
  | @cond pc b l c₁ c₂ _ _ _ ih₁ ih₂ =>
    subst hl
    obtain ⟨s₁, h₁⟩ := ih₁ rfl (s := s)
    obtain ⟨s₂, h₂⟩ := ih₂ rfl (s := s)
    cases hb : b.eval s
    · exact ⟨s₂, EvalR.ifFalse hb h₂⟩
    · exact ⟨s₁, EvalR.ifTrue hb h₁⟩
  | whileDo => cases hl
```,
  "ts_wt_pub_equiv_equiterminating": [
```lean
#print PubEquivEquiterminating
```

#output(severity: "information", ```
def SECF.StaticIFC.PubEquivEquiterminating : LabelMap → Com → Prop :=
fun L c => ∀ (s₁ s₁' : State), (s₁ =[ c ]=> s₁') → ∀ (s₂ : State), PubEquiv L s₁ s₂ → ∃ s₂', s₂ =[ c ]=> s₂'
```)

```lean
theorem ts_wt_pub_equiv_equiterminating {L : LabelMap} {c : Com}
    (hwt : L ;; .public ⊢ts- c) : PubEquivEquiterminating L c := by
  intro s₁ s₁' heval
  induction heval with
  | skip =>
    intro s₂ _
    exact ⟨s₂, EvalR.skip⟩
  | asgn =>
    intro s₂ _
    exact ⟨_, EvalR.asgn rfl⟩
  | seq h₁ _ ih₁ ih₂ =>
    intro s₂ heq
    cases hwt with | seq hwt₁ hwt₂ =>
    obtain ⟨s₂', e₁⟩ := ih₁ hwt₁ s₂ heq
    have heq' := ts_well_typed_noninterferent hwt₁ _ _ _ _ heq h₁ e₁
    obtain ⟨s₂'', e₂⟩ := ih₂ hwt₂ s₂' heq'
    exact ⟨s₂'', EvalR.seq e₁ e₂⟩
  | @ifTrue _ _ b _ _ hb₁ _ ih =>
    intro s₂ heq
    cases hwt with | @cond _ _ l _ _ hb hwt₁ hwt₂ =>
    rw [join_public_l] at hwt₁ hwt₂
    cases l
    · obtain ⟨s₂', e⟩ := ih hwt₁ s₂ heq
      refine ⟨s₂', EvalR.ifTrue ?_ e⟩
      rw [← noninterferent_bexp heq hb]
      exact hb₁
    · obtain ⟨s₁', e₁⟩ := ts_secret_run_terminating (s := s₂) hwt₁
      obtain ⟨s₂', e₂⟩ := ts_secret_run_terminating (s := s₂) hwt₂
      cases hb₂ : b.eval s₂
      · exact ⟨s₂', EvalR.ifFalse hb₂ e₂⟩
      · exact ⟨s₁', EvalR.ifTrue hb₂ e₁⟩
  | @ifFalse _ _ b _ _ hb₁ _ ih =>
    intro s₂ heq
    cases hwt with | @cond _ _ l _ _ hb hwt₁ hwt₂ =>
    rw [join_public_l] at hwt₁ hwt₂
    cases l
    · obtain ⟨s₂', e⟩ := ih hwt₂ s₂ heq
      refine ⟨s₂', EvalR.ifFalse ?_ e⟩
      rw [← noninterferent_bexp heq hb]
      exact hb₁
    · obtain ⟨s₁', e₁⟩ := ts_secret_run_terminating (s := s₂) hwt₁
      obtain ⟨s₂', e₂⟩ := ts_secret_run_terminating (s := s₂) hwt₂
      cases hb₂ : b.eval s₂
      · exact ⟨s₂', EvalR.ifFalse hb₂ e₂⟩
      · exact ⟨s₁', EvalR.ifTrue hb₂ e₁⟩
  | whileFalse hb₁ =>
    intro s₂ heq
    cases hwt with | whileDo hb _ =>
    rw [noninterferent_bexp heq hb] at hb₁
    exact ⟨s₂, EvalR.whileFalse hb₁⟩
  | whileTrue hb₁ h₁ _ ih₁ ih₂ =>
    intro s₂ heq
    cases hwt with | whileDo hb hwt₁ =>
    obtain ⟨s₂', e₁⟩ := ih₁ hwt₁ s₂ heq
    have heq' := ts_well_typed_noninterferent hwt₁ _ _ _ _ heq h₁ e₁
    obtain ⟨s₂'', e₂⟩ := ih₂ (.whileDo hb hwt₁) s₂' heq'
    rw [noninterferent_bexp heq hb] at hb₁
    exact ⟨s₂'', EvalR.whileTrue hb₁ e₁ e₂⟩
```
],
  // 모두 합쳐서 ts_well_typed가 tsni를 강제함을 증명하기
  "ts_well_typed_tsni": ```lean
theorem ts_well_typed_tsni {L : LabelMap} {c : Com}
    (hwt : L ;; .public ⊢ts- c) : TsniCom L c := by
  apply (tsni_com_tsni_alt_same L c).mpr
  constructor
  · exact ts_well_typed_noninterferent hwt
  · exact ts_wt_pub_equiv_equiterminating hwt
```,
  "연습문제 cf_well_typed_tsni": body => exercise(stars: 2, name: "cf_well_typed_tsni", body),
  "cf_well_typed_ts_well_typed": ```lean
theorem cf_well_typed_ts_well_typed {L : LabelMap} {c : Com}
    (hwt : L ⊢cf- c) : L ;; .public ⊢ts- c := by
  sorry
```,
  "cf_well_typed_tsni": ```lean
theorem cf_well_typed_tsni {L : LabelMap} {c : Com}
    (hwt : L ⊢cf- c) : TsniCom L c := by
  sorry
```,
  // 프로그램 분할 (선택 사항)
  "pub_slice": ```lean
def pubSlice (L : LabelMap) (c : Com) : Com :=
  match c with
  | imp {skip} => imp {skip}
  | imp {x := a} =>
    if canFlow L[x] .public then imp {x := a} else imp {skip}
  | imp {c₁; c₂} => imp {~(pubSlice L c₁); ~(pubSlice L c₂)}
  | imp {if (b) {c₁} else {c₂}} =>
    if canFlow (labelOfBexp L b) .public
    then imp {if (b) {~(pubSlice L c₁)} else {~(pubSlice L c₂)}}
    else imp {skip}
  | imp {while (b) {c₁}} =>
    if canFlow (labelOfBexp L b) .public
    then imp {while (b) {~(pubSlice L c₁)}}
    else imp {skip}
```,
  "can_flow_public": ```lean
theorem can_flow_public {l : Label} (h : canFlow l .public = true) :
    l = .public := by
  cases l
  · rfl
  · cases h
```,
  "termination_leak_ni_well_typed": [
```lean
#print terminationLeak
```

#output(severity: "information", ```
def SECF.Noninterference.terminationLeak : Com :=
imp {if (Y = 0) {while (true) {skip}} else {skip}}
```)

```lean
theorem termination_leak_ni_well_typed :
    LXP ;; .public ⊢ni- terminationLeak := by
  apply ni_type_checker_sound
  rfl
```
],
  "pub_slice_termination_leak": ```lean
def pubSliceTerminationLeak : Com := imp {skip}

theorem pub_slice_termination_leak_check :
    pubSlice LXP terminationLeak = pubSliceTerminationLeak := by
  rfl
```,
  "pub_slice_secure_com3": [
```lean
#print secureCom3
```

#output(severity: "information", ```
def SECF.StaticIFC.secureCom3 : Com :=
imp {if (Y = 0) {Z := 0} else {skip}; X := 42}
```)

```lean
def pubSliceSecureCom3 : Com := imp {skip; X := 42}

theorem pub_slice_secure_com3_check :
    pubSlice LXP secureCom3 = pubSliceSecureCom3 := by
  rfl
```
],
  "연습문제 pub_slice_secure_com": body => exercise(stars: 1, name: "pubSliceSecureCom", optional: true, body),
  "프로그램 분할 (선택 사항) 1": [
```lean
#print secureCom
```

#output(severity: "information", ```
def SECF.Noninterference.secureCom : Com :=
imp {X := X + 1; Y := X - 1 + Y * 2}
```)
],
  "secure_com_ni_well_typed": ```lean
theorem secure_com_ni_well_typed :
    LXP ;; .public ⊢ni- secureCom := by
  apply ni_type_checker_sound
  rfl

def pubSliceSecureCom : Com := sorry

theorem pub_slice_secure_com_check :
    pubSlice LXP secureCom = pubSliceSecureCom := by
  sorry
```,
  "pub_slice_fwd_correct": ```lean
theorem pub_slice_fwd_correct {L : LabelMap} {c : Com} {s s' t : State}
    (hwt : L ;; .public ⊢ni- c) (heval : s =[ c ]=> s')
    (ht : PubEquiv L s t) :
    ∃ t', (t =[ ~(pubSlice L c) ]=> t') ∧ PubEquiv L s' t' := by
  induction heval generalizing t with
  | skip =>
    -- EvalR.skip
    exact ⟨t, EvalR.skip, ht⟩
  | @asgn s a n x hae =>
    -- EvalR.asgn
    cases hwt with | asgn ha hflow =>
    subst hae
    cases hLx : L[x]
    · -- L x = public
      rw [join_public_l, hLx] at hflow
      have hla := can_flow_public hflow
      subst hla
      refine ⟨(x →ₜ a.eval t ; t), ?_, ?_⟩
      · simp only [pubSlice, hLx, canFlow, ↓reduceIte]
        exact EvalR.asgn rfl
      · rw [noninterferent_aexp ht ha]
        exact pub_equiv_update_same ht
    · -- L x = secret
      refine ⟨t, ?_, ?_⟩
      · simp only [pubSlice, hLx, canFlow]
        exact EvalR.skip
      · exact pub_equiv_update_secret_l ht hLx
  | seq _ _ ih₁ ih₂ =>
    -- EvalR.seq
    cases hwt with | seq hc₁ hc₂ =>
    obtain ⟨t₁, he₁, hq₁⟩ := ih₁ hc₁ ht
    obtain ⟨t₂, he₂, hq₂⟩ := ih₂ hc₂ hq₁
    exact ⟨t₂, EvalR.seq he₁ he₂, hq₂⟩
  | @ifTrue s s' b c₁ c₂ hbv hev ih =>
    -- EvalR.ifTrue
    cases hwt with | @cond _ _ l _ _ hb hc₁ hc₂ =>
    have hlab := label_of_bexp_unique hb
    cases l
    · -- 공개 조건
      obtain ⟨t', he, hq⟩ := ih hc₁ ht
      refine ⟨t', ?_, hq⟩
      simp only [pubSlice, ← hlab, canFlow, ↓reduceIte]
      apply EvalR.ifTrue _ he
      rw [← noninterferent_bexp ht hb]
      exact hbv
    · -- 비밀 조건
      refine ⟨t, ?_, ?_⟩
      · simp only [pubSlice, ← hlab, canFlow]
        exact EvalR.skip
      · have hconf : PubEquiv L s s' := secret_run hc₁ hev
        exact pub_equiv_trans (pub_equiv_sym hconf) ht
  | @ifFalse s s' b c₁ c₂ hbv hev ih =>
    -- EvalR.ifFalse
    cases hwt with | @cond _ _ l _ _ hb hc₁ hc₂ =>
    have hlab := label_of_bexp_unique hb
    cases l
    · obtain ⟨t', he, hq⟩ := ih hc₂ ht
      refine ⟨t', ?_, hq⟩
      simp only [pubSlice, ← hlab, canFlow, ↓reduceIte]
      apply EvalR.ifFalse _ he
      rw [← noninterferent_bexp ht hb]
      exact hbv
    · refine ⟨t, ?_, ?_⟩
      · simp only [pubSlice, ← hlab, canFlow]
        exact EvalR.skip
      · have hconf : PubEquiv L s s' := secret_run hc₂ hev
        exact pub_equiv_trans (pub_equiv_sym hconf) ht
  | @whileFalse b s c₁ hbv =>
    -- EvalR.whileFalse
    cases hwt with | @whileDo _ _ l _ hb hc₁ =>
    have hlab := label_of_bexp_unique hb
    cases l
    · refine ⟨t, ?_, ht⟩
      simp only [pubSlice, ← hlab, canFlow, ↓reduceIte]
      apply EvalR.whileFalse
      rw [← noninterferent_bexp ht hb]
      exact hbv
    · refine ⟨t, ?_, ht⟩
      simp only [pubSlice, ← hlab, canFlow]
      exact EvalR.skip
  | @whileTrue s s₁ s₂ b c₁ hbv hev1 hev2 ih₁ ih₂ =>
    -- EvalR.whileTrue
    cases hwt with | @whileDo _ _ l _ hb hc₁ =>
    have hlab := label_of_bexp_unique hb
    cases l
    · -- 공개 조건
      obtain ⟨t₁, he₁, hq₁⟩ := ih₁ hc₁ ht
      obtain ⟨t₂, he₂, hq₂⟩ := ih₂ (.whileDo hb hc₁) hq₁
      simp only [pubSlice, ← hlab, canFlow, ↓reduceIte] at he₂
      refine ⟨t₂, ?_, hq₂⟩
      simp only [pubSlice, ← hlab, canFlow, ↓reduceIte]
      apply EvalR.whileTrue _ he₁ he₂
      rw [← noninterferent_bexp ht hb]
      exact hbv
    · -- 비밀 조건
      refine ⟨t, ?_, ?_⟩
      · simp only [pubSlice, ← hlab, canFlow]
        exact EvalR.skip
      · have hwtsec : L ;; .secret ⊢ni- imp {while (b) {c₁}} :=
          .whileDo hb hc₁
        have hfull : s =[ while (b) {c₁} ]=> s₂ :=
          EvalR.whileTrue hbv hev1 hev2
        have hconf : PubEquiv L s s₂ := secret_run hwtsec hfull
        exact pub_equiv_trans (pub_equiv_sym hconf) ht
```,
  "연습문제 pub_slice_fwd_correct_split": body => exercise(stars: 1, name: "pub_slice_fwd_correct_split", optional: true, body),
  "pub_slice_fwd_correct_split": ```lean
theorem pub_slice_fwd_correct_split {L : LabelMap} {c : Com} {s s' : State}
    (hwt : L ;; .public ⊢ni- c) (heval : s =[ c ]=> s') :
    ∃ t',
      (splitState s L .public =[ ~(pubSlice L c) ]=> t') ∧
      PubEquiv L s' t' := by
  sorry
```,
  "프로그램 분할 (선택 사항) 2": [
```lean
#print secureCom2
```

#output(severity: "information", ```
def SECF.StaticIFC.secureCom2 : Com :=
imp {if (Y = 0) {X := Y} else {X := 0}}
```)
],
  "pub_slice_secure_com2": ```lean
theorem pub_slice_secure_com2 :
    pubSlice LXP secureCom2 = imp {skip} := by
  rfl
```,
  "pub_slice_secure_com2_incorrect": ```lean
theorem pub_slice_secure_com2_incorrect :
    ¬ (∀ s s' t' : State,
        (s =[ secureCom2 ]=> s') →
        (s =[ ~(pubSlice LXP secureCom2) ]=> t') →
        PubEquiv LXP s' t') := by
  intro h
  have hc : (X →ₜ 1) =[ secureCom2 ]=> (X →ₜ 0 ; X →ₜ 1) := by
    apply EvalR.ifTrue
    · rfl
    · apply EvalR.asgn
      rfl
  have hs : (X →ₜ 1) =[ ~(pubSlice LXP secureCom2) ]=> (X →ₜ 1) := by
    rw [pub_slice_secure_com2]
    exact EvalR.skip
  specialize h _ _ _ hc hs X rfl
  simp at h
```,
  "pub_slice_merge": ```lean
theorem pub_slice_merge {L : LabelMap} {c : Com} {s s' t t' : State}
    (hwt : L ;; .public ⊢ni- c) (hev : s =[ c ]=> s')
    (hpe : PubEquiv L s t) (hevp : t =[ ~(pubSlice L c) ]=> t') :
    mergeStates t' s' L = s' := by
  obtain ⟨t'', hevp', hq⟩ := pub_slice_fwd_correct hwt hev hpe
  have : t' = t'' := ceval_deterministic hevp hevp'
  subst this
  apply merge_state_pub_equiv
  exact pub_equiv_sym hq
```,
  "pub_slice_split_merge": ```lean
theorem pub_slice_split_merge {L : LabelMap} {c : Com} {s ss ps : State}
    (hwt : L ;; .public ⊢ni- c) (hev : s =[ c ]=> ss)
    (hevp : splitState s L .public =[ ~(pubSlice L c) ]=> ps) :
    mergeStates ps ss L = ss := by
  have hpe : PubEquiv L s (splitState s L .public) := by
    apply pub_equiv_sym
    apply pub_equiv_split_state
  exact pub_slice_merge hwt hev hpe hevp
```,
  "partition_com": [
```lean
#print SmeCom
```

#output(severity: "information", ```
def SECF.Noninterference.SmeCom : LabelMap → Com → State → State → Prop :=
fun L c s s' => ∃ ps ss, (splitState s L Label.public =[ c ]=> ps) ∧ (s =[ c ]=> ss) ∧ mergeStates ps ss L = s'
```)

```lean
def PartitionCom (L : LabelMap) (c : Com) (s s' : State) : Prop :=
  ∃ ps ss, (splitState s L .public =[ ~(pubSlice L c) ]=> ps) ∧
    (s =[ c ]=> ss) ∧
    mergeStates ps ss L = s'
```
],
  "연습문제 noninterferent_com_partition": body => exercise(stars: 2, name: "noninterferent_com_partition", optional: true, body),
  "noninterferent_com_partition": ```lean
theorem noninterferent_com_partition (L : LabelMap) (c : Com) :
    NoninterferentComR (PartitionCom L) L c := by
  sorry
```,
  "transparent_partition_com": ```lean
theorem transparent_partition_com {L : LabelMap} {c : Com}
    (hwt : L ;; .public ⊢ni- c) (s s' : State) :
    (s =[ c ]=> s') ↔ PartitionCom L c s s' := by
  unfold PartitionCom
  constructor
  · intro hev
    obtain ⟨ps, hp, hpe⟩ := pub_slice_fwd_correct_split hwt hev
    refine ⟨ps, s', hp, hev, ?_⟩
    apply merge_state_pub_equiv
    exact pub_equiv_sym hpe
  · intro ⟨ps, ss, hp, hs, hm⟩
    subst hm
    rw [pub_slice_split_merge hwt hs hp]
    exact hs
```,
  "tsni_com_partition": ```lean
theorem tsni_com_partition {L : LabelMap} {c : Com}
    (hwt : L ;; .public ⊢ts- c) : TsniComR (PartitionCom L) L c := by
  have hni : L ;; .public ⊢ni- c := ts_well_typed_ni_well_typed hwt
  unfold TsniComR
  intro s₁ s₂ s₁' hp₁ heq
  rw [← transparent_partition_com hni] at hp₁
  obtain ⟨s₂', hev₂, heq'⟩ := ts_well_typed_tsni hwt s₁ s₂ s₁' hp₁ heq
  refine ⟨s₂', ?_, heq'⟩
  rw [← transparent_partition_com hni]
  exact hev₂
```,
  "ts_asgn_inv": ```lean
theorem ts_asgn_inv {L : LabelMap} {pc : Label} {x : Ident} {a : Aexp}
    (h : L ;; pc ⊢ts- imp {x := a}) :
    canFlow (join pc (labelOfAexp L a)) L[x] = true := by
  cases h with | asgn ha hf =>
  rw [← label_of_aexp_unique ha]
  exact hf

theorem ts_if_inv {L : LabelMap} {pc : Label} {b : Bexp} {c₁ c₂ : Com}
    (h : L ;; pc ⊢ts- imp {if (b) {c₁} else {c₂}}) :
    L ;; join pc (labelOfBexp L b) ⊢ts- c₁ ∧
    L ;; join pc (labelOfBexp L b) ⊢ts- c₂ := by
  cases h with | cond hb h₁ h₂ =>
  rw [← label_of_bexp_unique hb]
  exact ⟨h₁, h₂⟩

theorem ts_while_inv {L : LabelMap} {pc : Label} {b : Bexp} {c₁ : Com}
    (h : L ;; pc ⊢ts- imp {while (b) {c₁}}) :
    labelOfBexp L b = .public ∧ L ;; .public ⊢ts- c₁ := by
  cases h with | whileDo hb h₁ =>
  exact ⟨(label_of_bexp_unique hb).symm, h₁⟩
```,
  "pub_slice_bwd_correct": ```lean
theorem pub_slice_bwd_correct {L : LabelMap} {c : Com} {s t t' : State}
    (hwt : L ;; .public ⊢ts- c) (heval : t =[ ~(pubSlice L c) ]=> t')
    (hs : PubEquiv L s t) :
    ∃ s', (s =[ c ]=> s') ∧ PubEquiv L s' t' := by
  generalize hc₀ : pubSlice L c = cw at heval
  induction heval generalizing c s with
  | skip =>
    cases c with
    | skip =>
      -- EvalR.skip / skip
      exact ⟨s, EvalR.skip, hs⟩
    | asgn x a =>
      -- EvalR.skip / 버려진 대입
      cases hX : canFlow L[x] .public
      · refine ⟨(x →ₜ a.eval s ; s), EvalR.asgn rfl, ?_⟩
        apply pub_equiv_update_secret_l hs
        cases hLx : L[x]
        · rw [hLx] at hX
          cases hX
        · rfl
      · simp [pubSlice, hX] at hc₀
    | cond b c₁ c₂ =>
      -- EvalR.skip / 버려진 if (비밀 조건)
      cases hg : canFlow (labelOfBexp L b) .public
      · obtain ⟨hcA, hcB⟩ := ts_if_inv hwt
        cases hlab : labelOfBexp L b
        · rw [hlab] at hg
          cases hg
        · rw [hlab] at hcA hcB
          cases hbv : b.eval s
          · obtain ⟨s', hrun⟩ := ts_secret_run_terminating (s := s) hcB
            refine ⟨s', EvalR.ifFalse hbv hrun, ?_⟩
            have hconf : PubEquiv L s s' :=
              secret_run (ts_well_typed_ni_well_typed hcB) hrun
            exact pub_equiv_trans (pub_equiv_sym hconf) hs
          · obtain ⟨s', hrun⟩ := ts_secret_run_terminating (s := s) hcA
            refine ⟨s', EvalR.ifTrue hbv hrun, ?_⟩
            have hconf : PubEquiv L s s' :=
              secret_run (ts_well_typed_ni_well_typed hcA) hrun
            exact pub_equiv_trans (pub_equiv_sym hconf) hs
      · simp [pubSlice, hg] at hc₀
    | whileDo b c₁ =>
      -- EvalR.skip / 버려진 while: ts_well_typed에서는 불가능
      cases hg : canFlow (labelOfBexp L b) .public
      · obtain ⟨hlab, _⟩ := ts_while_inv hwt
        rw [hlab] at hg
        cases hg
      · simp [pubSlice, hg] at hc₀
    | seq => simp [pubSlice] at hc₀
  | @asgn t a n x hae =>
    cases c with
    | asgn y a' =>
      -- EvalR.asgn / 유지된 대입
      cases hX : canFlow L[y] .public
      · simp [pubSlice, hX] at hc₀
      · simp only [pubSlice, hX, ↓reduceIte, Com.asgn.injEq] at hc₀
        obtain ⟨hxy, haa⟩ := hc₀
        subst x a hae
        have hwt' := ts_asgn_inv hwt
        rw [can_flow_public hX, join_public_l] at hwt'
        have hla := can_flow_public hwt'
        have ha : L ⊢a- a' ∈ .public := by
          rw [← hla]
          apply label_of_aexp_sound
        refine ⟨(y →ₜ a'.eval s ; s), EvalR.asgn rfl, ?_⟩
        rw [noninterferent_aexp hs ha]
        exact pub_equiv_update_same hs
    | cond b c₁ c₂ | whileDo b c₁ =>
      cases hg : canFlow (labelOfBexp L b) .public <;>
        simp [pubSlice, hg] at hc₀
    | _ => simp [pubSlice] at hc₀
  | seq _ _ ih₁ ih₂ =>
    cases c with
    | seq c₁ c₂ =>
      -- EvalR.seq
      simp only [pubSlice, Com.seq.injEq] at hc₀
      obtain ⟨hc₁, hc₂⟩ := hc₀
      cases hwt with | seq hwt₁ hwt₂ =>
      obtain ⟨s₁, r₁, q₁⟩ := ih₁ hwt₁ hs hc₁
      obtain ⟨s₂, r₂, q₂⟩ := ih₂ hwt₂ q₁ hc₂
      exact ⟨s₂, EvalR.seq r₁ r₂, q₂⟩
    | asgn x a =>
      cases hX : canFlow L[x] .public <;> simp [pubSlice, hX] at hc₀
    | cond b c₁ c₂ | whileDo b c₁ =>
      cases hg : canFlow (labelOfBexp L b) .public <;>
        simp [pubSlice, hg] at hc₀
    | skip => simp [pubSlice] at hc₀
  | @ifTrue t t' bw cw₁ cw₂ hbv _ ih =>
    cases c with
    | cond b c₁ c₂ =>
      -- EvalR.ifTrue / 유지된 if
      cases hg : canFlow (labelOfBexp L b) .public
      · simp [pubSlice, hg] at hc₀
      · simp only [pubSlice, hg, ↓reduceIte, Com.cond.injEq] at hc₀
        obtain ⟨hbb, hc₁, -⟩ := hc₀
        subst bw
        obtain ⟨hcA, -⟩ := ts_if_inv hwt
        rw [can_flow_public hg] at hcA
        have hb : L ⊢b- b ∈ .public := by
          rw [← can_flow_public hg]
          apply label_of_bexp_sound
        obtain ⟨s', r, q⟩ := ih hcA hs hc₁
        refine ⟨s', EvalR.ifTrue ?_ r, q⟩
        rw [noninterferent_bexp hs hb]
        exact hbv
    | asgn x a =>
      cases hX : canFlow L[x] .public <;> simp [pubSlice, hX] at hc₀
    | whileDo b c₁ =>
      cases hg : canFlow (labelOfBexp L b) .public <;>
        simp [pubSlice, hg] at hc₀
    | _ => simp [pubSlice] at hc₀
  | @ifFalse t t' bw cw₁ cw₂ hbv _ ih =>
    cases c with
    | cond b c₁ c₂ =>
      -- EvalR.ifFalse / 유지된 if
      cases hg : canFlow (labelOfBexp L b) .public
      · simp [pubSlice, hg] at hc₀
      · simp only [pubSlice, hg, ↓reduceIte, Com.cond.injEq] at hc₀
        obtain ⟨hbb, -, hc₂⟩ := hc₀
        subst bw
        obtain ⟨-, hcB⟩ := ts_if_inv hwt
        rw [can_flow_public hg] at hcB
        have hb : L ⊢b- b ∈ .public := by
          rw [← can_flow_public hg]
          apply label_of_bexp_sound
        obtain ⟨s', r, q⟩ := ih hcB hs hc₂
        refine ⟨s', EvalR.ifFalse ?_ r, q⟩
        rw [noninterferent_bexp hs hb]
        exact hbv
    | asgn x a =>
      cases hX : canFlow L[x] .public <;> simp [pubSlice, hX] at hc₀
    | whileDo b c₁ =>
      cases hg : canFlow (labelOfBexp L b) .public <;>
        simp [pubSlice, hg] at hc₀
    | _ => simp [pubSlice] at hc₀
  | @whileFalse bw t cw hbv =>
    cases c with
    | whileDo b c₁ =>
      -- EvalR.whileFalse / 유지된 while
      cases hg : canFlow (labelOfBexp L b) .public
      · simp [pubSlice, hg] at hc₀
      · simp only [pubSlice, hg, ↓reduceIte, Com.whileDo.injEq] at hc₀
        obtain ⟨hbb, -⟩ := hc₀
        subst bw
        obtain ⟨hlab, -⟩ := ts_while_inv hwt
        have hb : L ⊢b- b ∈ .public := by
          rw [← hlab]
          apply label_of_bexp_sound
        refine ⟨s, EvalR.whileFalse ?_, hs⟩
        rw [noninterferent_bexp hs hb]
        exact hbv
    | asgn x a =>
      cases hX : canFlow L[x] .public <;> simp [pubSlice, hX] at hc₀
    | cond b c₁ c₂ =>
      cases hg : canFlow (labelOfBexp L b) .public <;>
        simp [pubSlice, hg] at hc₀
    | _ => simp [pubSlice] at hc₀
  | @whileTrue t t₁ t₂ bw cw hbv _ _ ih₁ ih₂ =>
    cases c with
    | whileDo b c₁ =>
      -- EvalR.whileTrue / 유지된 while
      cases hg : canFlow (labelOfBexp L b) .public
      · simp [pubSlice, hg] at hc₀
      · simp only [pubSlice, hg, ↓reduceIte, Com.whileDo.injEq] at hc₀
        obtain ⟨hbb, hc₁⟩ := hc₀
        subst bw
        obtain ⟨hlab, hcB⟩ := ts_while_inv hwt
        have hb : L ⊢b- b ∈ .public := by
          rw [← hlab]
          apply label_of_bexp_sound
        obtain ⟨s₁, r₁, q₁⟩ := ih₁ hcB hs hc₁
        have hc₀ : pubSlice L (imp {while (b) {c₁}}) =
            imp {while (b) {cw}} := by
          simp [pubSlice, hg, hc₁]
        obtain ⟨s₂, r₂, q₂⟩ := ih₂ hwt q₁ hc₀
        refine ⟨s₂, EvalR.whileTrue ?_ r₁ r₂, q₂⟩
        rw [noninterferent_bexp hs hb]
        exact hbv
    | asgn x a =>
      cases hX : canFlow L[x] .public <;> simp [pubSlice, hX] at hc₀
    | cond b c₁ c₂ =>
      cases hg : canFlow (labelOfBexp L b) .public <;>
        simp [pubSlice, hg] at hc₀
    | _ => simp [pubSlice] at hc₀
```,
  "pub_slice_tsni": ```lean
theorem pub_slice_tsni {L : LabelMap} {c : Com} {s t : State}
    (hwt : L ;; .public ⊢ts- c) (hpe : PubEquiv L s t) :
    (∀ s', (s =[ c ]=> s') →
      ∃ t', (t =[ ~(pubSlice L c) ]=> t') ∧ PubEquiv L s' t') ∧
    (∀ t', (t =[ ~(pubSlice L c) ]=> t') →
      ∃ s', (s =[ c ]=> s') ∧ PubEquiv L s' t') := by
  constructor
  · intro s' hev
    exact pub_slice_fwd_correct (ts_well_typed_ni_well_typed hwt) hev hpe
  · intro t' hevp
    exact pub_slice_bwd_correct hwt hevp hpe
```,
  "연습문제 pub_slice_equiterminating": body => exercise(stars: 2, name: "pub_slice_equiterminating", optional: true, body),
  "pub_slice_equiterminating": ```lean
theorem pub_slice_equiterminating {L : LabelMap} {c : Com} {s t : State}
    (hwt : L ;; .public ⊢ts- c) (hpe : PubEquiv L s t) :
    (∃ s', s =[ c ]=> s') ↔ (∃ t', t =[ ~(pubSlice L c) ]=> t') := by
  sorry
```,
  // 제어 흐름 보안
  "branches": ```lean
abbrev Branches := List Bool
```,
  // 분기를 기록하는 계측된 의미론
  "분기를 기록하는 계측된 의미론 1": ```
---------------------  (CfEvalR.skip)
st =[ skip ]=> st, []
```,
  "분기를 기록하는 계측된 의미론 2": ```
           a.eval st = n
----------------------------------  (CfEvalR.asgn)
st =[ x := a ]=> (x →ₜ n ; st), []
```,
  "분기를 기록하는 계측된 의미론 3": ```
st =[ c₁ ]=> st', bs₁   st' =[ c₂ ]=> st'', bs₂
-----------------------------------------------  (CfEvalR.seq)
      st =[ c₁; c₂ ]=> st'', (bs₁ ++ bs₂)
```,
  "분기를 기록하는 계측된 의미론 4": ```
  b.eval st = true     st =[ c₁ ]=> st', bs₁
------------------------------------------------  (CfEvalR.ifTrue)
st =[ if (b) {c₁} else {c₂} ]=> st', true :: bs₁
```,
  "분기를 기록하는 계측된 의미론 5": ```
  b.eval st = false    st =[ c₂ ]=> st', bs₂
-------------------------------------------------  (CfEvalR.ifFalse)
st =[ if (b) {c₁} else {c₂} ]=> st', false :: bs₂
```,
  "분기를 기록하는 계측된 의미론 6": ```
st =[ if (b) {c; while (b) {c}} else {skip} ]=> st', bs
-------------------------------------------------------  (CfEvalR.whileDo)
             st =[ while (b) {c} ]=> st', bs
```,
  "cf_ceval": ```lean
scoped syntax:lead term " =[ " imp_com:min " ]=> " term ", " term:51 : term

section
set_option hygiene false in
local macro_rules
  | `($st =[ $c:imp_com ]=> $st', $bs) => `(CfEvalR (imp { $c }) $st $st' $bs)

inductive CfEvalR : Com → State → State → Branches → Prop where
  | skip {st : State} :
      st =[ skip ]=> st, []
  | asgn {st : State} {a : Aexp} {n : Nat} {x : Ident}
      (h : a.eval st = n) :
      st =[ x := a ]=> (x →ₜ n ; st), []
  | seq {c₁ c₂ : Com} {st st' st'' : State} {bs₁ bs₂ : Branches}
      (h₁ : st =[ c₁ ]=> st', bs₁) (h₂ : st' =[ c₂ ]=> st'', bs₂) :
      st =[ c₁; c₂ ]=> st'', (bs₁ ++ bs₂)
  | ifTrue {st st' : State} {b : Bexp} {c₁ c₂ : Com} {bs₁ : Branches}
      (hb : b.eval st = true) (hc : st =[ c₁ ]=> st', bs₁) :
      st =[ if (b) {c₁} else {c₂} ]=> st', (true :: bs₁)
  | ifFalse {st st' : State} {b : Bexp} {c₁ c₂ : Com} {bs₁ : Branches}
      (hb : b.eval st = false) (hc : st =[ c₂ ]=> st', bs₁) :
      st =[ if (b) {c₁} else {c₂} ]=> st', (false :: bs₁)
  | whileDo {b : Bexp} {st st' : State} {os : Branches} {c : Com}
      -- 멋진 트릭: while을 if+while로 평가합니다
      (h : st =[ if (b) {c; while (b) {c}} else {skip} ]=> st', os) :
      st =[ while (b) {c} ]=> st', os
end

scoped macro_rules
  | `($st =[ $c:imp_com ]=> $st', $bs) => ``(CfEvalR (imp { $c }) $st $st' $bs)

theorem cf_ceval_ceval {c : Com} {st st' : State} {bs : Branches}
    (h : st =[ c ]=> st', bs) : st =[ c ]=> st' := by
  induction h with
  | skip => exact EvalR.skip
  | asgn h => exact EvalR.asgn h
  | seq _ _ ih₁ ih₂ => exact EvalR.seq ih₁ ih₂
  | ifTrue hb _ ih => exact EvalR.ifTrue hb ih
  | ifFalse hb _ ih => exact EvalR.ifFalse hb ih
  | whileDo _ ih =>
    -- while 트릭을 정당화해야 합니다
    cases ih with
    | ifTrue hb h =>
      cases h with | seq h₁ h₂ =>
      exact EvalR.whileTrue hb h₁ h₂
    | ifFalse hb h =>
      cases h
      exact EvalR.whileFalse hb
```,
  // 제어 흐름 보안의 정의
  "cf_secure": ```lean
def CfSecure (L : LabelMap) (c : Com) : Prop :=
  ∀ s₁ s₂ s₁' s₂' bs₁ bs₂,
    PubEquiv L s₁ s₂ →
    (s₁ =[ c ]=> s₁', bs₁) →
    (s₂ =[ c ]=> s₂', bs₂) →
    bs₁ = bs₂
```,
  // 제어 흐름 보안의 증명
  "cf_well_typed_cf_secure": ```lean
theorem cf_well_typed_cf_secure {L : LabelMap} {c : Com}
    (hwt : L ⊢cf- c) : CfSecure L c := by
  intro s₁ s₂ s₁' s₂' bs₁ bs₂ heq heval₁ heval₂
  induction heval₁ generalizing bs₂ s₂ s₂' with
  | skip =>
    cases heval₂
    rfl
  | asgn =>
    cases heval₂
    rfl
  | seq h₁ _ ih₁ ih₂ =>
    cases heval₂ with | seq h₁' h₂' =>
    cases hwt with | seq hwt₁ hwt₂ =>
    rw [ih₁ hwt₁ _ _ _ heq h₁']
    -- 이 증명은 순차 경우에서 비간섭성에 실제로 기댑니다
    have heq' := cf_well_typed_noninterferent hwt₁ _ _ _ _ heq
      (cf_ceval_ceval h₁) (cf_ceval_ceval h₁')
    rw [ih₂ hwt₂ _ _ _ heq' h₂']
  | ifTrue hb₁ _ ih =>
    cases hwt with | cond hb hwt₁ _ =>
    cases heval₂ with
    | ifTrue _ h₂ =>
      rw [ih hwt₁ _ _ _ heq h₂]
    | ifFalse hb₂ _ =>
      rw [noninterferent_bexp heq hb, hb₂] at hb₁
      cases hb₁
  | ifFalse hb₁ _ ih =>
    cases hwt with | cond hb _ hwt₂ =>
    cases heval₂ with
    | ifTrue hb₂ _ =>
      rw [noninterferent_bexp heq hb, hb₂] at hb₁
      cases hb₁
    | ifFalse _ h₂ =>
      rw [ih hwt₂ _ _ _ heq h₂]
  | whileDo _ ih =>
    cases heval₂ with | whileDo h₂ =>
    cases hwt with | whileDo hb hwt₁ =>
    exact ih (.cond hb (.seq hwt₁ (.whileDo hb hwt₁)) .skip) _ _ _ heq h₂
```,
  "제어 흐름 보안의 증명 1": ```
       타이핑               |          의미론적 보안
                            |        상태          관측
   -------------------------+--------------------------------------
                            |
    CctWellTyped  ----------|-------------------->  CctSecure
        :                   |                           :
        v                   |                           v
    CfWellTyped  -----------|-------------------->  CfSecure
        |                   |
        v                   |
    TsWellTyped  -----------|------>   TsniCom
        |                   |           |
        v                   |           v
    NiWellTyped  -----------|------>  NoninterferentCom
```,
  "연습문제 cf_well_typed_ts_cf_secure": body => exercise(stars: 4, name: "cf_well_typed_ts_cf_secure", body),
  "ts_cf_secure": ```lean
def TsCfSecure (L : LabelMap) (c : Com) : Prop :=
  ∀ s₁ s₂ s₁' bs₁,
    PubEquiv L s₁ s₂ →
    (s₁ =[ c ]=> s₁', bs₁) →
    ∃ s₂', s₂ =[ c ]=> s₂', bs₁
```,
  "cf_well_typed_ts_cf_secure": ```lean
theorem cf_well_typed_ts_cf_secure {L : LabelMap} {c : Com}
    (hwt : L ⊢cf- c) : TsCfSecure L c := by
  sorry
```,
  // 연습문제: 공개 출력 추가하기
  "연습문제: 공개 출력 추가하기 1": ```lean
namespace Output
```,
  "연습문제 public_outputs": body => exercise(stars: 5, name: "public_outputs", body),
  "outputs": [
```lean
abbrev Outputs := List Nat

inductive Com where
  | skip
  | asgn (x : Ident) (a : Aexp)
  | seq (c₁ c₂ : Com)
  | cond (b : Bexp) (c₁ c₂ : Com)
  | whileDo (b : Bexp) (c : Com)
  | output (a : Aexp) -- <-- 새로 추가

scoped syntax:max "output " imp_aexp : imp_com

open Lean in
scoped macro_rules
  | `(imp { $s }) => do
    let stx ← match s with
      | `(imp_com| skip) => ``(Com.skip)
      | `(imp_com| output $a) => ``(Com.output (aexp {$a}))
      | `(imp_com| $x:ident) =>
        do Imp.Elab.elabMetavarOnlyIdent "command" (← ``(Com)) x
      | `(imp_com| $c₁ ; $c₂) =>
        ``(Com.seq (imp {$c₁}) (imp {$c₂}))
      | `(imp_com| $x:ident := $a) =>
          match Imp.Elab.classifyIdent? x with
          | some (.object, name) =>
              let nameLit : Term := ⟨Syntax.mkStrLit name⟩
              ``(Com.asgn $nameLit (aexp {$a}))
          | some (.metavar, _) => ``(Com.asgn $x (aexp {$a}))
          | none => Macro.throwErrorAt x "invalid bare identifier"
      | `(imp_com| if ($b) {$c₁} else {$c₂}) =>
        ``(Com.cond (bexp {$b}) (imp {$c₁}) (imp {$c₂}))
      | `(imp_com| while ($b) {$c}) =>
        ``(Com.whileDo (bexp {$b}) (imp {$c}))
      | `(imp_com| ~$c) => `(($c : Com))
      | _ => Macro.throwUnsupported
    return Imp.Elab.withSourceInfoOf s stx

section Delab
open Lean PrettyPrinter Imp.Delab

@[app_unexpander Com.output]
private def unexpandComOutput : Unexpander
  | `($_ $a) => `(imp { output $(getAexp a):imp_aexp })
  | _ => throw ()

attribute [app_unexpander Com.skip] unexpandComSkip
attribute [app_unexpander Com.asgn] unexpandComAsgn
attribute [app_unexpander Com.seq] unexpandComSeq
attribute [app_unexpander Com.cond] unexpandComCond
attribute [app_unexpander Com.whileDo] unexpandComWhileDo
end Delab

#check imp {skip}
#check imp {output 42}
```

#output(severity: "information", ```
imp {skip} : Com
```)

#output(severity: "information", ```
imp {output 42} : Com
```)
],
  "oceval": ```lean
section
set_option hygiene false in
local macro_rules
  | `($st =[ $c:imp_com ]=> $st', $os) =>
    `(Com.EvalR (imp { $c }) $st $st' $os)

inductive Com.EvalR : Com → State → State → Outputs → Prop where
  | skip {st : State} :
      st =[ skip ]=> st, []
  | asgn {st : State} {a : Aexp} {n : Nat} {x : Ident}
      (h : a.eval st = n) :
      st =[ x := a ]=> (x →ₜ n ; st), []
  | seq {c₁ c₂ : Com} {st st' st'' : State} {os₁ os₂ : Outputs}
      (h₁ : st =[ c₁ ]=> st', os₁) (h₂ : st' =[ c₂ ]=> st'', os₂) :
      st =[ c₁; c₂ ]=> st'', (os₁ ++ os₂)
  | cond {st st' : State} {b : Bexp} {c₁ c₂ : Com} {os : Outputs}
      -- 트릭: 두 if 분기 모두를 위한 규칙 하나
      (h : st =[ ~(if b.eval st then c₁ else c₂) ]=> st', os) :
      st =[ if (b) {c₁} else {c₂} ]=> st', os
  | whileDo {b : Bexp} {st st' : State} {os : Outputs} {c : Com}
      -- 트릭: while을 if+while로 평가합니다
      (h : st =[ if (b) {c; while (b) {c}} else {skip} ]=> st', os) :
      st =[ while (b) {c} ]=> st', os
  | output {st : State} {a : Aexp} {n : Nat} -- <-- 새로 추가
      (h : a.eval st = n) :
      st =[ output a ]=> st, [n]
end

scoped macro_rules
  | `($st =[ $c:imp_com ]=> $st', $os) =>
    ``(Com.EvalR (imp { $c }) $st $st' $os)
```,
  "noninterferent": ```lean
def Noninterferent (L : LabelMap) (c : Com) : Prop :=
  ∀ s₁ s₂ s₁' os₁ s₂' os₂,
    PubEquiv L s₁ s₂ →
    (s₁ =[ c ]=> s₁', os₁) →
    (s₂ =[ c ]=> s₂', os₂) →
    PubEquiv L s₁' s₂'

def outputInsecureCom1 : Com := imp {output Y}

theorem noninterferent_output_insecure_com1 :
    Noninterferent LXP outputInsecureCom1 := by
  unfold Noninterferent outputInsecureCom1
  intro s₁ s₂ s₁' os₁ s₂' os₂ h h₁ h₂
  cases h₁
  cases h₂
  exact h

def outputInsecureCom2 : Com := imp {if (Y = 0) {output 1} else {skip}}

theorem noninterferent_output_insecure_com2 :
    Noninterferent LXP outputInsecureCom2 := by
  unfold Noninterferent outputInsecureCom2
  intro s₁ s₂ s₁' os₁ s₂' os₂ h h₁ h₂
  cases h₁ with | cond h₁ =>
  cases h₂ with | cond h₂ =>
  split at h₁ <;> split at h₂ <;> cases h₁ <;> cases h₂ <;> exact h
```,
  "output_secure": ```lean
def OutputSecure (L : LabelMap) (c : Com) : Prop :=
  ∀ s₁ s₂ s₁' os₁ s₂' os₂,
    PubEquiv L s₁ s₂ →
    (s₁ =[ c ]=> s₁', os₁) →
    (s₂ =[ c ]=> s₂', os₂) →
    os₁ = os₂
```,
  "output_insecure_output_insecure_com1": ```lean
theorem output_insecure_output_insecure_com1 :
    ¬ OutputSecure LXP outputInsecureCom1 := by
  unfold OutputSecure outputInsecureCom1
  intro hc
  let s₁ : State := (Y →ₜ 0)
  let s₂ : State := (Y →ₜ 1)
  specialize hc s₁ s₂
  have pequiv : PubEquiv LXP s₁ s₂ := by
    intro x h
    apply LXP_public at h
    subst h
    rfl
  specialize hc s₁ [0] s₂ [1] pequiv
  have hcontra : [0] = [1] := by
    apply hc <;> exact .output rfl
  simp at hcontra

theorem output_insecure_output_insecure_com2 :
    ¬ OutputSecure LXP outputInsecureCom2 := by
  unfold OutputSecure outputInsecureCom2
  intro hc
  let s₁ : State := (Y →ₜ 0)
  let s₂ : State := (Y →ₜ 1)
  specialize hc s₁ s₂
  have pequiv : PubEquiv LXP s₁ s₂ := by
    intro x h
    apply LXP_public at h
    subst h
    rfl
  specialize hc s₁ [1] s₂ [] pequiv
  have hcontra : [1] = [] := by
    apply hc
    · exact .cond (.output rfl)
    · exact .cond .skip
  simp at hcontra
```,
  "oni_well_typed": ```lean
section
set_option hygiene false in
local notation:40 L:41 " ;; " pc:41 " ⊢ni- " c:41 => OniWellTyped L pc c

inductive OniWellTyped (L : LabelMap) : Label → Com → Prop where
  | skip {pc : Label} :
      L ;; pc ⊢ni- imp {skip}
  | asgn {pc : Label} {x : Ident} {a : Aexp} {la : Label}
      (ha : L ⊢a- a ∈ la) (hflow : canFlow (join pc la) L[x] = true) :
      L ;; pc ⊢ni- imp {x := a}
  | seq {pc : Label} {c₁ c₂ : Com}
      (h₁ : L ;; pc ⊢ni- c₁) (h₂ : L ;; pc ⊢ni- c₂) :
      L ;; pc ⊢ni- imp {c₁; c₂}
  | cond {pc : Label} {b : Bexp} {l : Label} {c₁ c₂ : Com}
      (hb : L ⊢b- b ∈ l)
      (h₁ : L ;; join pc l ⊢ni- c₁) (h₂ : L ;; join pc l ⊢ni- c₂) :
      L ;; pc ⊢ni- imp {if (b) {c₁} else {c₂}}
  | whileDo {pc : Label} {b : Bexp} {l : Label} {c₁ : Com}
      (hb : L ⊢b- b ∈ l) (h₁ : L ;; join pc l ⊢ni- c₁) :
      L ;; pc ⊢ni- imp {while (b) {c₁}}
  --  여기를 채우세요
      -- <--- output에 대한 새 타이핑 규칙을 여기에 추가하세요
end

scoped notation:40 L:41 " ;; " pc:41 " ⊢ni- " c:41 => OniWellTyped L pc c

def oniTypeChecker (L : LabelMap) (pc : Label) (c : Com) : Bool :=
  match c with
  | imp {skip} => true
  | imp {x := a} => canFlow (join pc (labelOfAexp L a)) L[x]
  | imp {c₁; c₂} => oniTypeChecker L pc c₁ && oniTypeChecker L pc c₂
  | imp {if (b) {c₁} else {c₂}} =>
    oniTypeChecker L (join pc (labelOfBexp L b)) c₁ &&
    oniTypeChecker L (join pc (labelOfBexp L b)) c₂
  | imp {while (b) {c₁}} =>
    oniTypeChecker L (join pc (labelOfBexp L b)) c₁
  --  여기를 채우세요
  | _ => false -- <--- output에 대한 새 타입 검사 코드를 여기에 추가하세요

theorem oni_type_checker_sound {L : LabelMap} {pc : Label} {c : Com}
    (h : oniTypeChecker L pc c = true) : L ;; pc ⊢ni- c := by
  induction c generalizing pc with
  | skip => exact .skip
  | asgn x a =>
    simp only [oniTypeChecker] at h
    exact .asgn (label_of_aexp_sound L a) h
  | seq c₁ c₂ ih₁ ih₂ =>
    simp only [oniTypeChecker, Bool.and_eq_true] at h
    exact .seq (ih₁ h.1) (ih₂ h.2)
  | cond b c₁ c₂ ih₁ ih₂ =>
    simp only [oniTypeChecker, Bool.and_eq_true] at h
    exact .cond (label_of_bexp_sound L b) (ih₁ h.1) (ih₂ h.2)
  | whileDo b c₁ ih =>
    simp only [oniTypeChecker] at h
    exact .whileDo (label_of_bexp_sound L b) (ih h)
  | _ => sorry

theorem oni_type_checker_complete {L : LabelMap} {pc : Label} {c : Com}
    (h : oniTypeChecker L pc c = false) : ¬ (L ;; pc ⊢ni- c) := by
  intro hc
  induction hc with
  | skip => cases h
  | asgn ha hflow =>
    simp only [oniTypeChecker] at h
    rw [← label_of_aexp_unique ha, hflow] at h
    cases h
  | seq _ _ ih₁ ih₂ =>
    simp only [oniTypeChecker, Bool.and_eq_false_iff] at h
    rcases h with h | h
    · exact ih₁ h
    · exact ih₂ h
  | cond hb _ _ ih₁ ih₂ =>
    simp only [oniTypeChecker, Bool.and_eq_false_iff] at h
    rw [← label_of_bexp_unique hb] at h
    rcases h with h | h
    · exact ih₁ h
    · exact ih₂ h
  | whileDo hb _ ih =>
    simp only [oniTypeChecker] at h
    rw [← label_of_bexp_unique hb] at h
    exact ih h
  --  여기를 채우세요

theorem not_ni_wt_output1 :
    ¬ (LXP ;; .public ⊢ni- outputInsecureCom1) := by
  sorry

theorem not_ni_wt_output2 :
    ¬ (LXP ;; .public ⊢ni- outputInsecureCom2) := by
  sorry
```,
  "different_code": ```lean
theorem secret_run {L : LabelMap} {c : Com} {s s' : State} {os : Outputs}
    (hwt : L ;; .secret ⊢ni- c) (heval : s =[ c ]=> s', os) :
    PubEquiv L s s' := by
  induction heval with
  | skip => exact pub_equiv_refl L _
  | asgn _ =>
    cases hwt with | asgn _ hflow =>
    -- 대입 경우: 암묵적 흐름을 막는 데 결정적입니다
    apply pub_equiv_update_secret_r
    · exact pub_equiv_refl L _
    · -- 타입 시스템은 공개 변수에 대입하는 것을 막습니다
      rw [join_secret_l] at hflow
      exact can_flow_secret_l hflow
  | seq _ _ ih₁ ih₂ =>
    cases hwt with | seq hwt₁ hwt₂ =>
    exact pub_equiv_trans (ih₁ hwt₁) (ih₂ hwt₂)
  | cond _ ih =>
    cases hwt with | cond _ hwt₁ hwt₂ =>
    split at ih
    · exact ih hwt₁
    · exact ih hwt₂
  | whileDo _ ih =>
    cases hwt with | whileDo hb hwt₁ =>
    rw [join_secret_l] at hwt₁
    exact ih (.cond hb (.seq hwt₁ (.whileDo hb hwt₁)) .skip)
  | «output» _ => exact pub_equiv_refl L _

theorem different_code {L : LabelMap} {c₁ c₂ : Com}
    {s₁ s₂ s₁' s₂' : State} {os₁ os₂ : Outputs}
    (hwt₁ : L ;; .secret ⊢ni- c₁) (hwt₂ : L ;; .secret ⊢ni- c₂)
    (hequiv : PubEquiv L s₁ s₂)
    (heval₁ : s₁ =[ c₁ ]=> s₁', os₁) (heval₂ : s₂ =[ c₂ ]=> s₂', os₂) :
    PubEquiv L s₁' s₂' := by
  have h₁ := secret_run hwt₁ heval₁
  have h₂ := secret_run hwt₂ heval₂
  apply pub_equiv_sym at h₁
  exact pub_equiv_trans h₁ (pub_equiv_trans hequiv h₂)

theorem oni_well_typed_noninterferent {L : LabelMap} {pc : Label} {c : Com}
    (hwt : L ;; pc ⊢ni- c) : Noninterferent L c := by
  intro s₁ s₂ s₁' os₁ s₂' os₂ heq heval₁ heval₂
  induction heval₁ generalizing pc s₂ s₂' os₂ with
  | skip =>
    cases heval₂
    exact heq
  | «output» _ =>
    cases heval₂
    exact heq
  | asgn ha₁ =>
    -- 대입
    cases heval₂ with | asgn ha₂ =>
    cases hwt with | asgn hla hflow =>
    subst ha₁ ha₂
    rcases can_flow_true_iff.mp hflow with hla' | hx
    · -- la = public: 양쪽 모두 x에 같은 값을 대입합니다
      obtain ⟨_, hla'⟩ := join_public hla'
      subst hla'
      rw [noninterferent_aexp heq hla]
      exact pub_equiv_update_same heq
    · -- L x = secret: 대입되는 값은 상관없습니다
      exact pub_equiv_update_secret heq hx
  | seq _ _ ih₁ ih₂ =>
    -- 순차
    cases heval₂ with | seq h₁ h₂ =>
    cases hwt with | seq hwt₁ hwt₂ =>
    exact ih₂ hwt₂ _ _ _ (ih₁ hwt₁ _ _ _ heq h₁) h₂
  -- 나머지 경우가 그리 어렵지 않도록 규칙 cond와 whileDo를
  -- 정의했습니다 (우리 증명에서 이 경우들은 20여 줄입니다)
  | _ => sorry
```,
  "secret_run_no_output": ```lean
theorem secret_run_no_output {L : LabelMap} {c : Com} {s s' : State}
    {os : Outputs}
    (hwt : L ;; .secret ⊢ni- c) (heval : s =[ c ]=> s', os) :
    os = [] := by
  sorry

theorem different_code_no_output {L : LabelMap} {c₁ c₂ : Com}
    {s₁ s₂ s₁' s₂' : State} {os₁ os₂ : Outputs}
    (hwt₁ : L ;; .secret ⊢ni- c₁) (hwt₂ : L ;; .secret ⊢ni- c₂)
    (_hequiv : PubEquiv L s₁ s₂)
    (heval₁ : s₁ =[ c₁ ]=> s₁', os₁) (heval₂ : s₂ =[ c₂ ]=> s₂', os₂) :
    os₁ = os₂ := by
  rw [secret_run_no_output hwt₁ heval₁, secret_run_no_output hwt₂ heval₂]

theorem oni_well_typed_output_secure {L : LabelMap} {pc : Label} {c : Com}
    (hwt : L ;; pc ⊢ni- c) : OutputSecure L c := by
  sorry
```,
  "연습문제: 공개 출력 추가하기 2": ```lean
end Output

end SECF.StaticIFC
```,
  // 이 장보다 나중에 이 판에 들어온 장으로 가는 링크
  "링크 secf-SpecCT": body => link(<secf-SpecCT>, body),
)

#staticifc(..side(ids, parts, tokens: tokens))

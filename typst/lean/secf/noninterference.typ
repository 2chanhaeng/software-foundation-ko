// Noninterference: 기밀성의 정의와 안전한 다중 실행: 이 판의 몫. 본문은 /common/secf/noninterference.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/secf/noninterference.typ": noninterference
#show: chapter

#let ids = (
  "Noninterference": <secf-Noninterference>,
  "기밀성을 정의하려는 순진한 시도": <secf-Noninterference--1>,
  "순수 함수의 비간섭성": <secf-Noninterference--2>,
  "비간섭성 연습문제": <secf-Noninterference--2-1>,
  "너무 강한 기밀성 정의": <secf-Noninterference--3>,
  "비간섭성은 분할 가능성과 같다": <secf-Noninterference--4>,
  "안전한 다중 실행(SME)": <secf-Noninterference--5>,
  "상태 변환기의 비간섭성": <secf-Noninterference--6>,
  "현재 비간섭성 정의와 이전 정의의 관계": <secf-Noninterference--6-1>,
  "상태 변환기를 위한 안전한 다중 실행": <secf-Noninterference--7>,
  "선택 사항: sme와 sme_state의 관계": <secf-Noninterference--7-1>,
  "루프가 없는 Imp 프로그램의 비간섭성": <secf-Noninterference--8>,
  "선택 사항: 루프가 없는 Imp 프로그램을 위한 SME": <secf-Noninterference--9>,
  "루프가 있는 Imp 프로그램의 비간섭성": <secf-Noninterference--10>,
  "루프가 있는 Imp 프로그램을 위한 SME": <secf-Noninterference--11>,
  "종료 민감 비간섭성": <secf-Noninterference--12>,
  "선택 사항: SME가 TSNI를 강제하지 못함을 보이는 반례": <secf-Noninterference--12-1>,
  "secf-Bib-Sabelfeld-and_Myers_2003": <secf-Bib-Sabelfeld-and_Myers_2003>,
  "secf-Bib-Zdancewic-et_al_2002": <secf-Bib-Zdancewic-et_al_2002>,
  "secf-Bib-Devriese-and_Piessens_2010": <secf-Bib-Devriese-and_Piessens_2010>,
  "Maps": <lf-Maps>,
  "secf-Bib-Barthe-et_al_2004": <secf-Bib-Barthe-et_al_2004>,
  "secf-Bib-Barthe-et_al_2011": <secf-Bib-Barthe-et_al_2011>,
  "secf-Bib-Ngo-et_al_2018": <secf-Bib-Ngo-et_al_2018>,
)

#let tokens = (
  "nat": (body: [`Nat`], batchim: true),
  "secure_f": (body: [`secureF`], batchim: false),
  "insecure_f": (body: [`insecureF`], batchim: false),
  "sme insecure_f 0": (body: [`sme 0 insecureF`], batchim: false),
  "less_obvious_f₄": (body: [`lessObviousF₄`], batchim: false),
  "less_obvious_f₅": (body: [`lessObviousF₅`], batchim: false),
  "less_obvious_f₆": (body: [`lessObviousF₆`], batchim: true),
  "noninterferent": (body: [`Noninterferent`], batchim: false),
  "noninterferent_state": (body: [`NoninterferentState`], batchim: false),
  "noninterferent_com": (body: [`NoninterferentCom`], batchim: true),
  "state→state": (body: [`State → State`], batchim: false),
  "pub_equiv": (body: [`PubEquiv`], batchim: false),
  "pub_equiv L": (body: [`PubEquiv L`], batchim: true, rieul: true),
  "pub_equiv L s₁ s₂": (body: [`PubEquiv L s₁ s₂`], batchim: false),
  "pub_equiv L s₁' s₂'": (body: [`PubEquiv L s₁' s₂'`], batchim: true),
  "L x": (body: [`L[x]`], batchim: false),
  "L x = public": (body: [`L[x] = .public`], batchim: true),
  "L x = secret": (body: [`L[x] = .secret`], batchim: true),
  "set": (body: [`let`], batchim: true),
  "split_state": (body: [`splitState`], batchim: false),
  "split_state s L public": (body: [`splitState s L .public`], batchim: true),
  "split_state s L secret": (body: [`splitState s L .secret`], batchim: true),
  "split_state _ _ public": (body: [`splitState _ _ .public`], batchim: true),
  "merge_state": (body: [`mergeStates`], batchim: false),
  "merge_states": (body: [`mergeStates`], batchim: false),
  "split_state_fun": (body: [`splitStateFun`], batchim: true),
  "merge_state_fun": (body: [`mergeStateFun`], batchim: true),
  "sme_state": (body: [`smeState`], batchim: false),
  "secure_com": (body: [`secureCom`], batchim: true),
  "insecure_com1": (body: [`insecureCom1`], batchim: true, rieul: true),
  "insecure_com2": (body: [`insecureCom2`], batchim: false),
  "insecure_com2'": (body: [`insecureCom2'`], batchim: true),
  "secure_com2": (body: [`secureCom2`], batchim: false),
  "sme_no_while": (body: [`smeNoWhile`], batchim: true, rieul: true),
  "pX": (body: [`PX`], batchim: false),
  "pY": (body: [`PY`], batchim: false),
  "ceval": (body: [`Com.EvalR`], batchim: true, rieul: true),
  "fact_in_coq": (body: [`fact_in_lean`], batchim: true),
  "while Z ≠ 0 do ...; Z := Z - 1 end": (body: [`while (Z ≠ 0) {...; Z := Z - 1}`], batchim: false),
  "sme_com": (body: [`SmeCom`], batchim: true),
  "sme_com L": (body: [`SmeCom L`], batchim: true, rieul: true),
  "termination_leak": (body: [`terminationLeak`], batchim: false),
)

#let parts = (
  // Noninterference
  "secure_f": [
```lean
namespace SECF.Noninterference

open scoped HasEval MyGetElem Com
open Com
```

```lean
def secureF (pi si : Nat) : Nat × Nat := (pi + 1, pi + si * 2)
```
],
  // 기밀성을 정의하려는 순진한 시도
  "broken_sec_def": ```lean
def BrokenSecDef (f : Nat → Nat → Nat × Nat) : Prop :=
  ∀ pi si, (f pi si).fst ≠ si
```,
  "example_secure_f": ```lean
example : secureF 7 8 = (8, 23) := by rfl

theorem broken_sec_def_rejects_secure_f : ¬ BrokenSecDef secureF := by
  intro hc
  apply hc 7 8
  rfl
```,
  "insecure_f": ```lean
def insecureF (pi si : Nat) : Nat × Nat := (si + 1, pi + si * 2)
```,
  "broken_sec_def_accepts_insecure_f": ```lean
theorem broken_sec_def_accepts_insecure_f : BrokenSecDef insecureF := by
  unfold BrokenSecDef
  intro pi si
  induction si with
  | zero =>
    intro contra
    cases contra
  | succ si' ih =>
    simp only [insecureF] at *
    intro hc
    injection hc with hc
    apply ih
    exact hc
```,
  // 순수 함수의 비간섭성
  "noninterferent": ```lean
def Noninterferent {PI SI PO SO : Type} (f : PI → SI → PO × SO) : Prop :=
  ∀ (pi : PI) (si₁ si₂ : SI), (f pi si₁).fst = (f pi si₂).fst
```,
  "순수 함수의 비간섭성 1": code-role("display")[```lean
     ┌───╮
     │ f │
pi ─>┼───┼─> po
     │╲  │
     │ ╲ │
     │  ╲│
si ─>┼───┼─> so
     └───╯
```],
  "noninterferent_secure_f": [
```lean
#print secureF
```

#output(severity: "information", ```
def SECF.Noninterference.secureF : Nat → Nat → Nat × Nat :=
fun pi si => (pi + 1, pi + si * 2)
```)

```lean
theorem noninterferent_secure_f : Noninterferent secureF := by
  unfold Noninterferent secureF
  intro pi si₁ si₂
  rfl
```

```lean
#print insecureF
```

#output(severity: "information", ```
def SECF.Noninterference.insecureF : Nat → Nat → Nat × Nat :=
fun pi si => (si + 1, pi + si * 2)
```)

```lean
theorem interferent_insecure_f : ¬ Noninterferent insecureF := by
  -- 수업 시간에 풀이함
  unfold Noninterferent insecureF
  intro contra
  specialize contra 42 3 7
  cases contra
```
],
  "less_obvious_f₁": ```lean
def lessObviousF₁ (pi si : Nat) : Nat × Nat := (si * 0, pi + si)
```,
  "noninterferent_less_obvious_f₁": ```lean
theorem noninterferent_less_obvious_f₁ : Noninterferent lessObviousF₁ := by
  unfold Noninterferent lessObviousF₁
  intro pi si₁ si₂
  rw [Nat.mul_zero, Nat.mul_zero]
```,
  "less_obvious_f₂": ```lean
def lessObviousF₂ (pi si : Nat) : Nat × Nat :=
  (if si = 1 then si * pi else pi, pi + si)
```,
  "po_equal_pi_f₂": ```lean
theorem po_equal_pi_f₂ (si pi : Nat) :
    (if si = 1 then si * pi else pi) = pi := by
  by_cases h : si = 1
  · rw [ite_eq_left h, h, Nat.one_mul]
  · rw [ite_eq_right h]

theorem noninterferent_less_obvious_f₂ : Noninterferent lessObviousF₂ := by
  unfold Noninterferent lessObviousF₂
  intro pi si₁ si₂
  rw [po_equal_pi_f₂, po_equal_pi_f₂]
```,
  "less_obvious_f₃": ```lean
def lessObviousF₃ (pi si : Nat) : Nat × Nat :=
  (if si = 0 then 1 else 0, pi + si)

theorem interferent_less_obvious_f₃ : ¬ Noninterferent lessObviousF₃ := by
  unfold Noninterferent lessObviousF₃
  intro contra
  specialize contra 42 0 10
  simp at contra
```,
  // 비간섭성 연습문제
  "연습문제 prove_or_disprove_obvious_f₁": body => exercise(stars: 1, name: "prove_or_disprove_obvious_f₁", body),
  "obvious_f₁": ```lean
def obviousF₁ (_pi _si : Nat) : Nat × Nat := (0, 0)

theorem prove_or_disprove_obvious_f₁ :
    Noninterferent obviousF₁ ∨ ¬ Noninterferent obviousF₁ := by
  sorry
```,
  "연습문제 prove_or_disprove_obvious_f₂": body => exercise(stars: 1, name: "prove_or_disprove_obvious_f₂", body),
  "obvious_f₂": ```lean
def obviousF₂ (pi si : Nat) : Nat × Nat := (pi + (2 * si), (2 * pi) + si)

theorem prove_or_disprove_obvious_f₂ :
    Noninterferent obviousF₂ ∨ ¬ Noninterferent obviousF₂ := by
  sorry
```,
  "연습문제 prove_or_disprove_less_obvious_f₄": body => exercise(stars: 2, name: "prove_or_disprove_less_obvious_f₄", body),
  "less_obvious_f₄": ```lean
def lessObviousF₄ (pi si : Nat) : Nat × Nat :=
  (if si = 0 then si * pi else pi, pi + si)
```,
  "prove_or_disprove_less_obvious_f₄": ```lean
theorem prove_or_disprove_less_obvious_f₄ :
    Noninterferent lessObviousF₄ ∨ ¬ Noninterferent lessObviousF₄ := by
  sorry
```,
  "연습문제 prove_or_disprove_less_obvious_f₅": body => exercise(stars: 2, name: "prove_or_disprove_less_obvious_f₅", body),
  "less_obvious_f₅": ```lean
def lessObviousF₅ (pi si : Nat) : Nat × Nat :=
  (if si = 0 then si + pi else pi, pi + si)
```,
  "prove_or_disprove_less_obvious_f₅": ```lean
theorem prove_or_disprove_less_obvious_f₅ :
    Noninterferent lessObviousF₅ ∨ ¬ Noninterferent lessObviousF₅ := by
  sorry
```,
  "연습문제 prove_or_disprove_less_obvious_f₆": body => exercise(stars: 2, name: "prove_or_disprove_less_obvious_f₆", body),
  "less_obvious_f₆": ```lean
def lessObviousF₆ (pi si : Nat) : Nat × Nat :=
  (if si < pi then 0 else pi, pi + si)
```,
  "prove_or_disprove_less_obvious_f₆": ```lean
theorem prove_or_disprove_less_obvious_f₆ :
    Noninterferent lessObviousF₆ ∨ ¬ Noninterferent lessObviousF₆ := by
  sorry
```,
  "연습문제 prove_or_disprove_less_obvious_f₇": body => exercise(stars: 3, name: "prove_or_disprove_less_obvious_f₇", optional: true, body),
  "less_obvious_f₇": ```lean
def lessObviousF₇ (pi si : Nat) : Nat × Nat :=
  if si + pi = 0 then (si, pi) else (pi, si)

theorem prove_or_disprove_less_obvious_f₇ :
    Noninterferent lessObviousF₇ ∨ ¬ Noninterferent lessObviousF₇ := by
  sorry
```,
  "연습문제 noninterferent_diff_si_same": body => exercise(stars: 2, name: "noninterferent_diff_si_same", body),
  "noninterferent_diff_si": ```lean
def NoninterferentDiffSi {PI SI PO SO : Type} (f : PI → SI → PO × SO) : Prop :=
  ∀ (pi : PI) (si₁ si₂ : SI), si₁ ≠ si₂ → (f pi si₁).fst = (f pi si₂).fst
```,
  "noninterferent_diff_si_same": ```lean
theorem noninterferent_diff_si_same (f : Nat → Nat → Nat × Nat) :
    NoninterferentDiffSi f ↔ Noninterferent f := by
  sorry
```,
  // 너무 강한 기밀성 정의
  "too_strong_sec_def": ```lean
def TooStrongSecDef {PI SI PO SO : Type} (f : PI → SI → PO × SO) : Prop :=
  ∀ (pi₁ pi₂ : PI) (si₁ si₂ : SI), (f pi₁ si₁).fst = (f pi₂ si₂).fst
```,
  "secure_f_rejected_again": [
```lean
#print secureF
```

#output(severity: "information", ```
def SECF.Noninterference.secureF : Nat → Nat → Nat × Nat :=
fun pi si => (pi + 1, pi + si * 2)
```)

```lean
theorem secure_f_rejected_again : ¬ TooStrongSecDef secureF := by
  unfold TooStrongSecDef secureF
  intro contra
  specialize contra 0 1 0 0
  cases contra
```
],
  // 비간섭성은 분할 가능성과 같다
  "splittable": ```lean
def Splittable {PI SI PO SO : Type} (f : PI → SI → PO × SO) : Prop :=
  ∃ (pf : PI → PO) (sf : PI → SI → SO),
    ∀ pi si, f pi si = (pf pi, sf pi si)
```,
  "splittable_noninterferent": ```lean
theorem splittable_noninterferent {PI SI PO SO : Type}
    (f : PI → SI → PO × SO) (h : Splittable f) : Noninterferent f := by
  unfold Splittable at h
  unfold Noninterferent
  obtain ⟨pf, sf, h⟩ := h
  intro pi si₁ si₂
  rw [h, h]
```,
  "noninterferent_splittable": ```lean
theorem noninterferent_splittable {PI SI PO SO : Type}
    (some_si : SI) -- SI가 원소가 있는(inhabited) 타입이어야 합니다!
    (f : PI → SI → PO × SO) (ni : Noninterferent f) : Splittable f := by
  unfold Splittable
  -- pf와 sf를 f 자신을 이용해 구성합니다
  -- pf에는 SI의 원소를 가짜 비밀 값으로 넘깁니다!
  exists (fun pi => (f pi some_si).fst), (fun pi si => (f pi si).snd)
  -- 그다음 ni를 이용해 가짜 비밀을 진짜 비밀로 바꿉니다
  intro pi si
  dsimp only
  rw [ni pi some_si si]
```,
  // 안전한 다중 실행(SME)
  "sme": ```lean
def sme {PI SI PO SO : Type} (some_si : SI)
    (f : PI → SI → PO × SO) : PI → SI → PO × SO :=
  fun pi si => ((f pi some_si).fst, (f pi si).snd)
```,
  "noninterferent_sme": ```lean
theorem noninterferent_sme {PI SI PO SO : Type} (some_si : SI)
    (f : PI → SI → PO × SO) : Noninterferent (sme some_si f) := by
  intro pi si₁ si₂
  rfl
```,
  "transparent_sme": ```lean
theorem transparent_sme {PI SI PO SO : Type} (some_si : SI)
    (f : PI → SI → PO × SO) (ni : Noninterferent f) (pi : PI) (si : SI) :
    f pi si = sme some_si f pi si := by
  unfold sme
  -- 나머지는 noninterferent_splittable 증명과 같습니다
  rw [ni pi some_si si]
```,
  "example1_sme_insecure_f": [
```lean
#print insecureF
```

#output(severity: "information", ```
def SECF.Noninterference.insecureF : Nat → Nat → Nat × Nat :=
fun pi si => (si + 1, pi + si * 2)
```)

```lean
example : sme 0 insecureF 0 0 = (1, 0) := by rfl

example : sme 0 insecureF 0 1 = (1, 2) := by rfl

example : sme 0 insecureF 1 1 = (1, 3) := by rfl
```
],
  "constant_sme_insecure_f": ```lean
theorem constant_sme_insecure_f (pi si : Nat) :
    (sme 0 insecureF pi si).fst = 1 := by
  unfold sme insecureF
  rfl
```,
  "another_insecure_f": ```lean
def anotherInsecureF (pi si : Nat) := (pi + si, pi + si)

theorem sme_another_insecure_f (pi si : Nat) :
    sme 0 anotherInsecureF pi si = (pi, pi + si) := by
  unfold sme anotherInsecureF
  rw [Nat.add_zero]
```,
  "연습문제 sme_another_insecure_f₂": body => exercise(stars: 1, name: "sme_another_insecure_f₂", body),
  "another_insecure_f₂": ```lean
def anotherInsecureF₂ (pi si : Nat) : Nat × Nat :=
  (if si = 0 then 2 * pi else pi, pi + si)

theorem sme_another_insecure_f₂ (pi si : Nat) :
    sme 0 anotherInsecureF₂ pi si = (2 * pi, pi + si) := by
  sorry
```,
  "연습문제 sme_another_insecure_f₃": body => exercise(stars: 2, name: "sme_another_insecure_f₃", body),
  "another_insecure_f₃": ```lean
def anotherInsecureF₃ (pi si : Nat) : Nat × Nat :=
  (if si = pi then si * pi else pi, pi + si)

theorem sme_another_insecure_f₃ (pi si : Nat) :
    sme 0 anotherInsecureF₃ pi si = (pi, pi + si) := by
  sorry
```,
  "연습문제 sme_correct_so": body => exercise(stars: 1, name: "sme_correct_so", body),
  "sme_correct_so": ```lean
theorem sme_correct_so {PI SI PO SO : Type} (some_si : SI)
    (f : PI → SI → PO × SO) (pi : PI) (si : SI) :
    (f pi si).snd = (sme some_si f pi si).snd := by
  sorry
```,
  // 상태 변환기의 비간섭성
  "label": [
```lean
#print State
```

#output(severity: "information", ```
@[reducible] def State : Type :=
TotalMap Ident Nat
```)

```lean
-- `public`은 Lean의 키워드이므로 생성자 이름을 «public»으로 감싸야 합니다.
-- 이 장에서는 이 생성자를 `.public`(또는 `Label.public`)이라고 씁니다.
inductive Label where
  | «public»
  | secret

abbrev LabelMap := TotalMap Ident Label -- = Ident → Label을 감싼 구조체
```

```lean
-- `⟨f⟩`처럼 함수로 직접 만든 맵에서 값을 찾으면 그 함수를 적용한 값이 나옵니다.
@[simp]
theorem TotalMap.getElem_mk {α β : Type} (f : α → β) (a : α) :
    (⟨f⟩ : TotalMap α β)[a] = f a := by
  rfl
```
],
  "상태 변환기의 비간섭성 1": [
레이블의 동등성은 결정 가능합니다. 이에 해당하는 불리언 동등성 검사 `Label.eqb`를 정의하고, `BEq` 인스턴스를 선언해 흔히 쓰는 `==` 표기법으로 쓸 수 있게 합니다. `LawfulBEq` 인스턴스도 선언해 두면 `==`가 레이블의 동등성과 일치한다는 사실을 `simp` 같은 택틱이 이용할 수 있습니다.
],
  "label_eqb": ```lean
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

-- 이 두 보조정리 덕분에 `==`가 레이블의 동등성과 일치한다는 사실을
-- `simp` 같은 택틱도 쓸 수 있게 됩니다.
instance : LawfulBEq Label where
  rfl := Label.eqb_refl
  eq_of_beq := Label.eqb_eq.mp
```,
  "pub_equiv": ```lean
def PubEquiv (L : LabelMap) (s₁ s₂ : State) : Prop :=
  ∀ x : Ident, L[x] = .public → s₁[x] = s₂[x]
```,
  "pub_equiv_refl": ```lean
theorem pub_equiv_refl (L : LabelMap) (s : State) : PubEquiv L s s := by
  intro x hx
  rfl

theorem pub_equiv_sym {L : LabelMap} {s₁ s₂ : State}
    (h : PubEquiv L s₁ s₂) : PubEquiv L s₂ s₁ := by
  unfold PubEquiv at *
  intro x px
  rw [h x px]

theorem pub_equiv_trans {L : LabelMap} {s₁ s₂ s₃ : State}
    (h₁₂ : PubEquiv L s₁ s₂) (h₂₃ : PubEquiv L s₂ s₃) :
    PubEquiv L s₁ s₃ := by
  unfold PubEquiv at *
  intro x px
  rw [h₁₂ x px, h₂₃ x px]
```,
  "noninterferent_state": ```lean
def NoninterferentState (L : LabelMap) (f : State → State) : Prop :=
  ∀ s₁ s₂, PubEquiv L s₁ s₂ → PubEquiv L (f s₁) (f s₂)
```,
  "tid": ```lean
def tid (s : State) : State := s

theorem noninterferent_tid (L : LabelMap) : NoninterferentState L tid := by
  unfold NoninterferentState
  intro s₁ s₂ peq
  unfold tid
  exact peq
```,
  "tconstX": ```lean
def tconstX (c : Nat) (s : State) : State := (X →ₜ c ; s)
```,
  "상태 변환기의 비간섭성 2": [
이는 #xlink(<lf-Typeclasses>)[Typeclasses]에 정의된, `TotalMap.update s X c`에 대한 문법적 설탕일 뿐입니다.
],
  "LXP": ```lean
-- `⟨fun _ => .secret⟩`는 모든 변수를 `.secret`으로 보내는 맵입니다
def LXP : LabelMap := (X →ₜ .public ; ⟨fun _ => .secret⟩)
```,
  "LXP_public": ```lean
theorem LXP_public (x : Ident) (hx : LXP[x] = .public) : x = X := by
  unfold LXP at hx
  by_cases h : x = X
  · exact h
  · rw [TotalMap.update_neq (Ne.symm h)] at hx
    simp only [TotalMap.getElem_mk] at hx
    cases hx
```,
  "상태 변환기의 비간섭성 3": [
위 증명에서는 #xlink(<lf-Typeclasses>)[Typeclasses]의 `TotalMap.update_neq` 보조정리와, 함수로 직접 만든 맵에 대해 앞에서 증명한 `TotalMap.getElem_mk` 보조정리를 사용합니다. 또 `x`가 `X`와 같은지에 대해 경우 분석을 하려고 `by_cases` 택틱을 사용했습니다.
],
  "noninterferent_tconstX": ```lean
theorem noninterferent_tconstX (c : Nat) :
    NoninterferentState LXP (tconstX c) := by
  unfold NoninterferentState tconstX
  intro s₁ s₂ _peq
  unfold PubEquiv
  intro x px
  apply LXP_public at px
  subst px
  rw [TotalMap.update_eq, TotalMap.update_eq]
```,
  "연습문제 noninterferent_tincX": body => exercise(stars: 2, name: "noninterferent_tincX", body),
  "tincX": ```lean
def tincX (s : State) : State := (X →ₜ s[X] + 1 ; s)

theorem noninterferent_tincX : NoninterferentState LXP tincX := by
  sorry
```,
  "연습문제 noninterferent_tincY": body => exercise(stars: 2, name: "noninterferent_tincY", body),
  "tincY": ```lean
def tincY (s : State) : State := (Y →ₜ s[Y] + 1 ; s)

theorem noninterferent_tincY : NoninterferentState LXP tincY := by
  sorry
```,
  "tYtoX": ```lean
def tYtoX (s : State) : State := (X →ₜ s[Y] ; s)
```,
  "LXPX": ```lean
theorem LXPX : LXP[X] = .public := by
  rfl

theorem interferent_YtoX : ¬ NoninterferentState LXP tYtoX := by
  unfold NoninterferentState tYtoX
  intro hc
  -- 비밀 변수 Y의 값만 다른 두 상태를 고릅니다
  let s₁ : State := (Y →ₜ 0 ; ∅)
  let s₂ : State := (Y →ₜ 1 ; ∅)
  -- 이 두 상태는 LXP에 대해 동치이므로
  -- hc를 이 두 상태로 인스턴스화할 수 있습니다
  have peq : PubEquiv LXP s₁ s₂ := by
    intro x h
    apply LXP_public at h
    subst h
    rfl
  specialize hc s₁ s₂ peq
  unfold PubEquiv at hc
  specialize hc X LXPX
  rw [TotalMap.update_eq, TotalMap.update_eq] at hc
  -- hc : s₁[Y] = s₂[Y]를 얻었지만, 이는 모순입니다
  cases hc
```,
  "연습문제 interferent_tXtimesYtoX": body => exercise(stars: 3, name: "interferent_tXtimesYtoX", body),
  "tXtimesYtoX": ```lean
def tXtimesYtoX (s : State) : State := (X →ₜ s[X] * s[Y] ; s)

theorem interferent_tXtimesYtoX : ¬ NoninterferentState LXP tXtimesYtoX := by
  sorry
```,
  // 현재 비간섭성 정의와 이전 정의의 관계
  "현재 비간섭성 정의와 이전 정의의 관계 1": [
```lean
#print NoninterferentState
```

#output(severity: "information", ```
def SECF.Noninterference.NoninterferentState : LabelMap → (State → State) → Prop :=
fun L f => ∀ (s₁ s₂ : State), PubEquiv L s₁ s₂ → PubEquiv L (f s₁) (f s₂)
```)
],
  "현재 비간섭성 정의와 이전 정의의 관계 2": [
```lean
#print Noninterferent
```

#output(severity: "information", ```
def SECF.Noninterference.Noninterferent : {PI SI PO SO : Type} → (PI → SI → PO × SO) → Prop :=
fun {PI SI PO SO} f => ∀ (pi : PI) (si₁ si₂ : SI), (f pi si₁).fst = (f pi si₂).fst
```)
],
  "split_state": ```lean
def splitState (s : State) (L : LabelMap) (l : Label) : State :=
  ⟨fun x => if L[x] == l then s[x] else 0⟩
```,
  "merge_states": ```lean
def mergeStates (ps ss : State) (L : LabelMap) : State :=
  ⟨fun x => if L[x] == .public then ps[x] else ss[x]⟩
```,
  "split_state_fun": ```lean
def splitStateFun (L : LabelMap) (mf : State → State) :=
  fun ps ss : State =>
    let ms := mf (mergeStates ps ss L)
    (splitState ms L .public, splitState ms L .secret)
```,
  "pub_equiv_split": ```lean
def PubEquivSplit (L : LabelMap) (s₁ s₂ : State) : Prop :=
  ∀ x : Ident, (splitState s₁ L .public)[x] = (splitState s₂ L .public)[x]

theorem pub_equiv_split_iff (L : LabelMap) (s₁ s₂ : State) :
    PubEquiv L s₁ s₂ ↔ PubEquivSplit L s₁ s₂ := by
  unfold PubEquiv PubEquivSplit splitState
  constructor
  · intro h x
    by_cases e : L[x] = .public
    · simp [e, h x e]
    · simp [e]
  · intro h x hx
    specialize h x
    simp [hx] at h
    exact h

theorem pub_equiv_merge_states (L : LabelMap) (ps ss₁ ss₂ : State) :
    PubEquiv L (mergeStates ps ss₁ L) (mergeStates ps ss₂ L) := by
  unfold PubEquiv mergeStates
  intro x hx
  simp [hx]

theorem merge_states_split_state (s : State) (L : LabelMap) :
    mergeStates (splitState s L .public) (splitState s L .secret) L = s := by
  unfold mergeStates splitState
  ext x
  simp only [TotalMap.getElem_mk]
  cases L[x] <;> rfl
```,
  "noninterferent_state_ni": ```lean
theorem noninterferent_state_ni (L : LabelMap) (f : State → State) :
    NoninterferentState L f ↔ Noninterferent (splitStateFun L f) := by
  unfold NoninterferentState Noninterferent splitStateFun
  constructor
  · intro h ps ss₁ ss₂
    dsimp only
    have h' : PubEquiv L (mergeStates ps ss₁ L) (mergeStates ps ss₂ L) := by
      apply pub_equiv_merge_states
    apply h at h'
    rw [pub_equiv_split_iff] at h'
    unfold PubEquivSplit at h'
    ext x
    apply h'
  · intro h s₁ s₂ hequiv
    dsimp only at h
    rw [pub_equiv_split_iff] at hequiv ⊢
    unfold PubEquivSplit at hequiv ⊢
    intro x
    specialize h (splitState s₁ L .public) (splitState s₁ L .secret)
      (splitState s₂ L .secret)
    rw [merge_states_split_state] at h
    rw [TotalMap.ext hequiv, merge_states_split_state] at h
    rw [h]
```,
  // 상태 변환기를 위한 안전한 다중 실행
  "sme_state": ```lean
def smeState (f : State → State) (L : LabelMap) :=
  fun s => mergeStates (f (splitState s L .public)) (f s) L
```,
  "noninterferent_sme_state": ```lean
theorem noninterferent_sme_state (L : LabelMap) (f : State → State) :
    NoninterferentState L (smeState f L) := by
  unfold NoninterferentState smeState
  intro s₁ s₂ hequiv
  rw [pub_equiv_split_iff] at hequiv
  unfold PubEquivSplit at hequiv
  rw [TotalMap.ext hequiv]
  apply pub_equiv_merge_states
```,
  "pub_equiv_split_state": ```lean
theorem pub_equiv_split_state (L : LabelMap) (s : State) :
    PubEquiv L (splitState s L .public) s := by
  unfold PubEquiv splitState
  intro x hx
  simp [hx]

theorem merge_state_pub_equiv {L : LabelMap} {ss ps : State}
    (h : PubEquiv L ps ss) : mergeStates ps ss L = ss := by
  unfold PubEquiv at h
  unfold mergeStates
  ext x
  simp only [TotalMap.getElem_mk]
  cases hx : L[x]
  · rw [h x hx]
    rfl
  · rfl

theorem transparent_sme_state (f : State → State) (L : LabelMap)
    (hni : NoninterferentState L f) (s : State) : f s = smeState f L s := by
  unfold smeState
  symm
  apply merge_state_pub_equiv
  apply hni
  apply pub_equiv_split_state
```,
  "split_state_public_id": ```lean
theorem split_state_public_id {s : State} {L : LabelMap} {x : Ident}
    (h : L[x] = .public) : (splitState s L .public)[x] = s[x] := by
  unfold splitState
  simp only [TotalMap.getElem_mk, h]
  rfl

theorem split_state_secret_zero {s : State} {L : LabelMap} {x : Ident}
    (h : L[x] = .secret) : (splitState s L .public)[x] = 0 := by
  unfold splitState
  simp only [TotalMap.getElem_mk, h]
  rfl
```,
  "merge_states_update_pub_fst": ```lean
theorem merge_states_update_pub_fst {L : LabelMap} {x : Ident} {v : Nat}
    {s₁ s₂ : State} (hx : L[x] = .public) :
    mergeStates (x →ₜ v ; s₁) s₂ L = (x →ₜ v ; mergeStates s₁ s₂ L) := by
  ext y
  unfold mergeStates
  by_cases hxy : x = y
  · subst hxy
    simp [hx]
  · simp [hxy]
```,
  "merge_states_update_pub_snd": ```lean
theorem merge_states_update_pub_snd {L : LabelMap} {x : Ident} {v : Nat}
    {s₁ s₂ : State} (hx : L[x] = .public) :
    mergeStates s₁ (x →ₜ v ; s₂) L = mergeStates s₁ s₂ L := by
  ext y
  unfold mergeStates
  by_cases hxy : x = y
  · subst hxy
    simp [hx]
  · simp [hxy]
```,
  "merge_states_update_sec_fst": ```lean
theorem merge_states_update_sec_fst {L : LabelMap} {x : Ident} {v : Nat}
    {s₁ s₂ : State} (hx : L[x] = .secret) :
    mergeStates (x →ₜ v ; s₁) s₂ L = mergeStates s₁ s₂ L := by
  ext y
  unfold mergeStates
  by_cases hxy : x = y
  · subst hxy
    simp [hx]
  · simp [hxy]
```,
  "merge_states_update_sec_snd": ```lean
theorem merge_states_update_sec_snd {L : LabelMap} {x : Ident} {v : Nat}
    {s₁ s₂ : State} (hx : L[x] = .secret) :
    mergeStates s₁ (x →ₜ v ; s₂) L = (x →ₜ v ; mergeStates s₁ s₂ L) := by
  ext y
  unfold mergeStates
  by_cases hxy : x = y
  · subst hxy
    simp [hx]
  · simp [hxy]
```,
  "merge_states_update_pub": ```lean
theorem merge_states_update_pub {L : LabelMap} {x : Ident} {v₁ v₂ : Nat}
    {s₁ s₂ : State} (hx : L[x] = .public) :
    mergeStates (x →ₜ v₁ ; s₁) (x →ₜ v₂ ; s₂) L
      = (x →ₜ v₁ ; mergeStates s₁ s₂ L) := by
  rw [merge_states_update_pub_fst hx]
  rw [merge_states_update_pub_snd hx]
```,
  "merge_states_update_sec": ```lean
theorem merge_states_update_sec {L : LabelMap} {x : Ident} {v₁ v₂ : Nat}
    {s₁ s₂ : State} (hx : L[x] = .secret) :
    mergeStates (x →ₜ v₁ ; s₁) (x →ₜ v₂ ; s₂) L
      = (x →ₜ v₂ ; mergeStates s₁ s₂ L) := by
  rw [merge_states_update_sec_fst hx]
  rw [merge_states_update_sec_snd hx]
```,
  "sme_state_update_pub": ```lean
theorem sme_state_update_pub {x : Ident} {e : State → Nat} {L : LabelMap}
    {s : State} (hx : L[x] = .public) :
    smeState (fun s => (x →ₜ e s ; s)) L s
      = (x →ₜ e (splitState s L .public) ; s) := by
  unfold smeState
  rw [merge_states_update_pub_fst hx]
  rw [merge_states_update_pub_snd hx]
  rw [merge_state_pub_equiv]
  apply pub_equiv_split_state
```,
  "sme_state_tYtoX": ```lean
theorem sme_state_tYtoX : smeState tYtoX LXP = tconstX 0 := by
  funext s
  unfold tYtoX tconstX
  have hX : LXP[X] = .public := by rfl
  have hY : LXP[Y] = .secret := by rfl
  rw [sme_state_update_pub hX]
  -- 공개 실행은 비밀을 0으로 만든 상태에서 Y를 읽으므로 X := 0
  rw [split_state_secret_zero hY]
```,
  "연습문제 sme_state_tXplusYtoX": body => exercise(stars: 3, name: "sme_state_tXplusYtoX", body),
  "tXplusYtoX": ```lean
def tXplusYtoX (s : State) : State := (X →ₜ s[X] + s[Y] ; s)

theorem sme_state_tXplusYtoX : smeState tXplusYtoX LXP = tid := by
  sorry
```,
  // 선택 사항: sme와 sme_state의 관계
  "split_merge_public": ```lean
theorem split_merge_public (s : State) (L : LabelMap) :
    splitState s L .public = mergeStates s ∅ L := by
  ext x
  unfold splitState mergeStates
  simp only [TotalMap.getElem_mk]
  cases L[x] <;> rfl

theorem split_merge_split_public (s s' : State) (L : LabelMap) :
    splitState (mergeStates s s' L) L .public = splitState s L .public := by
  ext x
  unfold splitState mergeStates
  simp only [TotalMap.getElem_mk]
  cases L[x] <;> rfl

theorem split_merge_split_secret (s s' : State) (L : LabelMap) :
    splitState (mergeStates s s' L) L .secret = splitState s' L .secret := by
  ext x
  unfold splitState mergeStates
  simp only [TotalMap.getElem_mk]
  cases L[x] <;> rfl

theorem merge_states_same (s : State) (L : LabelMap) :
    mergeStates s s L = s := by
  unfold mergeStates
  ext x
  simp only [TotalMap.getElem_mk]
  cases L[x] <;> rfl

theorem split_state_idem (s : State) (L : LabelMap) (l : Label) :
    splitState (splitState s L l) L l = splitState s L l := by
  unfold splitState
  ext x
  simp only [TotalMap.getElem_mk]
  cases L[x] == l <;> rfl

theorem split_state_orthogonal (s : State) (L : LabelMap) (l₁ l₂ : Label)
    (hneq : l₁ ≠ l₂) :
    splitState (splitState s L l₁) L l₂ = ∅ := by
  unfold splitState
  ext x
  simp only [TotalMap.getElem_mk]
  by_cases heq₂ : L[x] = l₂
  · by_cases heq₁ : L[x] = l₁
    · exfalso
      apply hneq
      rw [← heq₁]
      exact heq₂
    · simp [heq₁]
  · simp [heq₂]
```,
  "split_sme_state_sme": ```lean
theorem split_sme_state_sme (L : LabelMap) (f : State → State) :
    splitStateFun L (smeState f L) = sme ∅ (splitStateFun L f) := by
  funext ps ss
  unfold splitStateFun sme
  rw [Prod.mk.injEq]
  constructor
  · dsimp only
    unfold smeState
    rw [← split_merge_public]
    rw [split_merge_split_public, split_merge_split_public]
  · dsimp only
    unfold smeState
    rw [split_merge_split_secret]
```,
  "merge_state_fun": ```lean
def mergeStateFun (L : LabelMap) (sf : State → State → State × State) :=
  fun s : State =>
    let ps := sf (splitState s L .public) (splitState s L .secret)
    mergeStates ps.fst ps.snd L

theorem merge_sme_state_sme (L : LabelMap)
    (f : State → State → State × State) :
    smeState (mergeStateFun L f) L = mergeStateFun L (sme ∅ f) := by
  funext s
  ext x
  unfold mergeStateFun smeState mergeStates sme
  simp only [TotalMap.getElem_mk]
  cases L[x]
  · rw [split_state_idem]
    rw [split_state_orthogonal _ _ _ _ (by intro h; cases h)]
    rfl
  · rfl
```,
  // 루프가 없는 Imp 프로그램의 비간섭성
  "루프가 없는 Imp 프로그램의 비간섭성 1": [
루프가 없는 프로그램에서는 #xlink(<lf-Imp>)[Imp]의 "실패한 시도" 평가 함수가 잘 동작합니다. Lean은 그 함수를 받아들이지 않았지만, `while`의 경우만 가짜 결과(받은 상태를 그대로 돌려줌)로 바꾸면 받아들입니다. 이렇게 고친 함수 `Com.evalNoWhile`을 이용해 각 Imp 명령에 대한 상태 변환 함수를 쉽게 정의할 수 있습니다.
],
  "flip": ```lean
-- Imp 장에서 Lean이 거부했던 평가 함수 `Com.eval`에서 `while`의 경우만
-- 가짜 결과로 바꾼 것입니다
def Com.evalNoWhile (st : State) (c : Com) : State :=
  match c with
  | imp {skip} => st
  | imp {x := a} => (x →ₜ a.eval st ; st)
  | imp {c₁; c₂} =>
      let st' := evalNoWhile st c₁
      evalNoWhile st' c₂
  | imp {if (b) {c₁} else {c₂}} =>
      if b.eval st then evalNoWhile st c₁
      else evalNoWhile st c₂
  | .whileDo _ _ =>
      st  -- 가짜 결과

-- `flip`은 Lean 코어에 이미 정의되어 있습니다
example {α β γ : Type} (f : α → β → γ) : flip f = fun b a => f a b := by
  rfl

def cinterp : Com → State → State := flip Com.evalNoWhile

def NoninterferentNoWhile (L : LabelMap) (c : Com) : Prop :=
  NoninterferentState L (cinterp c)
```,
  "secure_com": ```lean
def secureCom : Com := imp {
  X := X + 1;
  Y := (X - 1) + Y * 2
}

theorem noninterferent_secure_com :
    NoninterferentNoWhile LXP secureCom := by
  unfold NoninterferentNoWhile NoninterferentState secureCom
  intro s₁ s₂ pequiv x hx
  -- x는 LXP에서 유일한 공개 변수이므로 x = X임을 압니다
  apply LXP_public at hx
  subst hx
  -- 공개 동치로부터 s₁[X] = s₂[X]임을 보입니다.
  specialize pequiv X LXPX
  -- 계산(cinterp 실행)을 이용해 secureCom의
  -- X가 초기 X에만 의존함을 보입니다.
  simp +decide [cinterp, flip, Com.evalNoWhile, pequiv]
```,
  "연습문제 noninterferent_secure_ex₁": body => exercise(stars: 2, name: "noninterferent_secure_ex₁", body),
  "secure_ex₁": ```lean
def secureEx₁ : Com := imp {
  Y := Y - 1;
  X := 1
}

theorem noninterferent_secure_ex₁ :
    NoninterferentNoWhile LXP secureEx₁ := by
  sorry
```,
  "연습문제 noninterferent_secure_ex₂": body => exercise(stars: 3, name: "noninterferent_secure_ex₂", optional: true, body),
  "secure_ex₂": ```lean
def secureEx₂ : Com := imp {
  if (X = 0) {
    X := X + 5
  } else {
    Y := X
  }
}

theorem noninterferent_secure_ex₂ :
    NoninterferentNoWhile LXP secureEx₂ := by
  sorry
```,
  "insecure_com1": ```lean
def insecureCom1 : Com := imp {
  X := Y + 1; -- <- 나쁜 명시적 흐름!
  Y := (X - 1) + Y * 2
}
```,
  "interferent_insecure_com1": ```lean
theorem interferent_insecure_com1 :
    ¬ NoninterferentNoWhile LXP insecureCom1 := by
  unfold NoninterferentNoWhile NoninterferentState insecureCom1
  intro hc
  -- pub_equiv이지만 비밀 변수 Y의 값은
  -- 서로 다른 s₁과 s₂를 고릅니다.
  let s₁ : State := (Y →ₜ 0)
  let s₂ : State := (Y →ₜ 1)
  have peq : PubEquiv LXP s₁ s₂ := by
    intro x h
    apply LXP_public at h
    subst h
    rfl
  specialize hc s₁ s₂ peq X LXPX
  -- 계산해 보면 insecureCom1에서 X의 최종 값이
  -- 초기 Y에 의존함이 드러납니다.
  -- 모순: 좌변은 X = 1, 우변은 X = 2를 주는데,
  --       hc는 이 둘이 같다고 주장합니다.
  simp +decide [cinterp, flip, Com.evalNoWhile, s₁, s₂] at hc
```,
  "연습문제 interferent_insecure_com_explicit": body => exercise(stars: 2, name: "interferent_insecure_com_explicit", body),
  "insecure_com_explicit": ```lean
def insecureComExplicit : Com := imp {
  X := Y * X; -- <- 나쁜 명시적 흐름!
  Y := Y - 1
}

theorem interferent_insecure_com_explicit :
    ¬ NoninterferentNoWhile LXP insecureComExplicit := by
  sorry
```,
  "insecure_com2": ```lean
def insecureCom2 : Com := imp {
  if (Y = 0) {
    Y := 42
  } else {
    X := X + 1 -- <- 나쁜 암묵적 흐름!
  }
}
```,
  "interferent_insecure_com2": ```lean
theorem interferent_insecure_com2 :
    ¬ NoninterferentNoWhile LXP insecureCom2 := by
  -- insecureCom1과 같은 증명으로 해결됩니다
  unfold NoninterferentNoWhile NoninterferentState insecureCom2
  intro hc
  -- pub_equiv이지만 비밀 입력이 서로 다른 s₁과 s₂를 고릅니다.
  let s₁ : State := (X →ₜ 0 ; Y →ₜ 0)
  let s₂ : State := (X →ₜ 0 ; Y →ₜ 1)
  specialize hc s₁ s₂
  have peq : PubEquiv LXP s₁ s₂ := by
    intro x h
    apply LXP_public at h
    subst h
    rfl
  specialize hc peq X LXPX
  -- 계산해 보면 insecureCom2의 X가 초기 Y에 의존함이 드러납니다.
  -- 모순: 좌변은 X = 0, 우변은 X = 1을 주는데,
  --       hc는 이 둘이 같다고 주장합니다.
  simp +decide [cinterp, flip, Com.evalNoWhile, s₁, s₂] at hc
```,
  "연습문제 interferent_insecure_com_implicit": body => exercise(stars: 3, name: "interferent_insecure_com_implicit", body),
  "insecure_com_implicit": ```lean
def insecureComImplicit : Com := imp {
  if (Y = 42) {
    X := X - 1 -- <- 나쁜 암묵적 흐름!
  } else {
    Y := 2 * Y
  }
}

theorem interferent_insecure_com_implicit :
    ¬ NoninterferentNoWhile LXP insecureComImplicit := by
  sorry
```,
  // 선택 사항: 루프가 없는 Imp 프로그램을 위한 SME
  "sme_no_while": [
```lean
#print smeState
```

#output(severity: "information", ```
def SECF.Noninterference.smeState : (State → State) → LabelMap → State → State :=
fun f L s => mergeStates (f (splitState s L Label.public)) (f s) L
```)

```lean
def smeNoWhile (c : Com) : LabelMap → State → State :=
  smeState (cinterp c)
```
],
  "noninterferent_sme_no_while": ```lean
theorem noninterferent_sme_no_while (c : Com) (L : LabelMap) :
    NoninterferentState L (smeNoWhile c L) := by
  apply noninterferent_sme_state

theorem transparent_sme_no_while (c : Com) (L : LabelMap)
    (ni : NoninterferentState L (cinterp c)) (s : State) :
    cinterp c s = smeNoWhile c L s := by
  unfold smeNoWhile
  apply transparent_sme_state
  apply ni
```,
  "secure_com1": [
```lean
#print insecureCom1
```

#output(severity: "information", ```
def SECF.Noninterference.insecureCom1 : Com :=
imp {X := Y + 1; Y := X - 1 + Y * 2}
```)

```lean
def secureCom1 : Com := imp {
  X := 1; -- 명시적 흐름 없음
  Y := Y * 3 -- 하지만 Y는 다른 방식으로 계산해야 함
}

theorem sme_insecure_com1 :
    smeNoWhile insecureCom1 LXP = cinterp secureCom1 := by
  funext st
  unfold smeNoWhile smeState insecureCom1 secureCom1
  simp only [cinterp, flip, Com.evalNoWhile, Aexp.eval_num, Aexp.eval_id,
    Aexp.eval_plus, Aexp.eval_minus, Aexp.eval_mult]
  have hX : LXP[X] = .public := by rfl
  have hY : LXP[Y] = .secret := by rfl
  -- 두 실행 모두 비밀 Y를 갱신하고, 합치기는 비밀 실행의 값을 유지합니다.
  rw [merge_states_update_sec hY]
  -- 두 실행 모두 공개 X를 갱신하고, 합치기는 공개 실행의 값을 유지합니다.
  rw [merge_states_update_pub hX]
  -- 공개 사영을 st와 합치면 st가 그대로 나옵니다.
  rw [merge_state_pub_equiv (pub_equiv_split_state _ _)]
  -- 양쪽 모두 st 위에서 X를 갱신한 다음 Y를 갱신합니다. X의 값은
  -- 정의상 일치하므로(둘 다 1), congr를 쓰면 Y의 값만
  -- 남는데, 두 실행에서 이 값이 같음을 보입니다:
  congr 1
  simp +decide
  lia
```
],
  "insecure_com2'": ```lean
def insecureCom2' : Com := imp {
  if (Y = 0) {
    X := 42  -- <- 나쁜 암묵적 흐름!
  } else {
    X := X + 1 -- <- 나쁜 암묵적 흐름!
  }
}

def secureCom2' : Com := imp {
  X := 42 -- <- 암묵적 흐름 없음 (분기 없음)
}

theorem sme_insecure_com2' :
    smeNoWhile insecureCom2' LXP = cinterp secureCom2' := by
  funext st
  unfold smeNoWhile smeState insecureCom2' secureCom2'
  have hX : LXP[X] = .public := by rfl
  have hY : LXP[Y] = .secret := by rfl
  simp only [cinterp, flip, Com.evalNoWhile, Bexp.eval_eq, Aexp.eval_id,
    Aexp.eval_num, split_state_secret_zero hY]
  -- 공개 실행은 (Y = 0을 보므로) then 분기를 택하고, 비밀
  -- 실행은 st[Y]에 따라 분기합니다. 어느 쪽이든 두 실행 모두 X를
  -- 갱신하며, 합치기는 공개 실행의 값 42를 유지합니다.
  by_cases hy : st[Y] = 0
  · simp only [hy, BEq.rfl, ↓reduceIte]
    rw [merge_states_update_pub hX]
    rw [merge_state_pub_equiv (pub_equiv_split_state _ _)]
  · simp only [hy, BEq.rfl, beq_iff_eq, ↓reduceIte]
    rw [merge_states_update_pub hX]
    rw [merge_state_pub_equiv (pub_equiv_split_state _ _)]
```,
  "선택 사항: 루프가 없는 Imp 프로그램을 위한 SME 1": [
```lean
#print insecureCom2
```

#output(severity: "information", ```
def SECF.Noninterference.insecureCom2 : Com :=
imp {if (Y = 0) {Y := 42} else {X := X + 1}}
```)
],
  "pX": ```lean
abbrev PX : Ident := "PX"
abbrev PY : Ident := "PY"

def secureCom2 : Com := imp {
  -- 공개 변수의 초기 값을 복사해 저장합니다
  PX := X;
  -- 비밀 실행을 흉내 내려고 원래 프로그램을 실행합니다
  if (Y = 0) { Y := 42 }
  else { X := X + 1 }; -- <- X는 나중에 덮어써짐
  -- 공개 실행을 위해 비밀 변수의 P 버전을 0으로 만듭니다
  PY := 0;
  -- P 변수를 이용해 공개 실행의 효과를 흉내 냅니다
  if (PY = 0) { PY := 42 }
  else { PX := PX + 1 }; -- <- 분기는 PY에 따라 일어남
  -- 두 실행의 결과를 합칩니다
  X := PX
}
```,
  "psecret": ```lean
def psecret : LabelMap := (PX →ₜ .secret ; PY →ₜ .secret ; ⟨fun _ => .public⟩)

theorem sme_insecure_com2 (st : State) :
    PubEquiv psecret (smeNoWhile insecureCom2 LXP st)
                     (cinterp secureCom2 st) := by
  have hX : LXP[X] = .public := by rfl
  have hY : LXP[Y] = .secret := by rfl
  -- 좌변은 곧바로 정리됩니다: 공개 실행은 then 분기를 택해
  -- 비밀 Y를 갱신하고, 합치기는 비밀 변수는 비밀 실행에서,
  -- 공개 변수는 공개 실행에서 가져옵니다.
  -- merge_states_update_* 보조정리들을 다시 사용합니다.
  have hl : smeNoWhile insecureCom2 LXP st
      = if st[Y] = 0 then (Y →ₜ 42 ; st) else st := by
    unfold smeNoWhile smeState insecureCom2
    simp only [cinterp, flip, Com.evalNoWhile, Bexp.eval_eq, Aexp.eval_id,
      Aexp.eval_num, split_state_secret_zero hY]
    by_cases hy : st[Y] = 0
    · simp only [hy, BEq.rfl, ↓reduceIte]
      rw [merge_states_update_sec hY]
      rw [merge_state_pub_equiv (pub_equiv_split_state _ _)]
    · simp only [hy, beq_iff_eq, ↓reduceIte]
      rw [merge_states_update_sec_fst hY]
      rw [merge_states_update_pub_snd hX]
      rw [merge_state_pub_equiv (pub_equiv_split_state _ _)]
  rw [hl]
  -- 남은 일은 보조 비밀 변수 PX와 PY에도 값을 쓰는
  -- secureCom2와 비교하는 것입니다. 이 부분은
  -- 변수 하나하나를 확인하는 평범한 작업입니다.
  unfold PubEquiv
  intro x psec
  have hpxy : PX ≠ x ∧ PY ≠ x := by
    unfold psecret at psec
    by_cases hpx : PX = x
    · subst hpx
      rw [TotalMap.update_eq] at psec
      cases psec
    · by_cases hpy : PY = x
      · subst hpy
        rw [TotalMap.update_neq (by decide), TotalMap.update_eq] at psec
        cases psec
      · exact ⟨hpx, hpy⟩
  obtain ⟨hpx, hpy⟩ := hpxy
  unfold secureCom2
  simp only [cinterp, flip, Com.evalNoWhile, Bexp.eval_eq, Aexp.eval_id,
    Aexp.eval_num, Aexp.eval_plus]
  -- 인터프리터의 안쪽 분기도 (PX := X를 거쳐 읽은) st[Y]를 검사합니다.
  have hcy : (PX →ₜ st[X] ; st)[Y] = st[Y] := by
    apply TotalMap.update_neq
    decide
  rw [hcy]
  -- 이제 양쪽 모두 st[Y] = 0에 따라 분기하므로, 각 변수를 확인합니다.
  by_cases hy : st[Y] = 0 <;> by_cases hxX : X = x <;> by_cases hxY : Y = x <;>
    subst_vars <;> simp_all +decide
```,
  "secure_com2_simple": ```lean
def secureCom2Simple : Com := imp {
  if (Y = 0) {
    Y := 42
  } else {
    skip -- <- 암묵적 흐름이 사라짐
  }
}

theorem sme_insecure_com2_simple :
    smeNoWhile insecureCom2 LXP = cinterp secureCom2Simple := by
  funext st
  unfold smeNoWhile smeState insecureCom2 secureCom2Simple
  have hX : LXP[X] = .public := by rfl
  have hY : LXP[Y] = .secret := by rfl
  simp only [cinterp, flip, Com.evalNoWhile, Bexp.eval_eq, Aexp.eval_id,
    Aexp.eval_num, split_state_secret_zero hY]
  -- 공개 실행은 (Y = 0을 보므로) 항상 then 분기를 택해
  -- 비밀 Y를 갱신하고, 비밀 실행은 st[Y]에 따라 분기합니다.
  by_cases hy : st[Y] = 0
  · -- 두 실행 모두 비밀 Y를 갱신하고, 합치기는 비밀 실행의 값을 유지합니다.
    simp only [hy, BEq.rfl, ↓reduceIte]
    rw [merge_states_update_sec hY]
    rw [merge_state_pub_equiv (pub_equiv_split_state _ _)]
  · -- 공개 실행은 비밀 Y를 갱신했고(합치기에서 버려짐)
    -- 비밀 실행은 공개 X를 갱신했으므로(역시 버려짐), st가 남습니다.
    simp only [hy, BEq.rfl, beq_iff_eq, ↓reduceIte]
    rw [merge_states_update_sec_fst hY]
    rw [merge_states_update_pub_snd hX]
    rw [merge_state_pub_equiv (pub_equiv_split_state _ _)]
```,
  // 루프가 있는 Imp 프로그램의 비간섭성
  "noninterferent_com": ```lean
def NoninterferentCom (L : LabelMap) (c : Com) : Prop :=
  ∀ s₁ s₂ s₁' s₂',
    PubEquiv L s₁ s₂ →
    (s₁ =[ c ]=> s₁') →
    (s₂ =[ c ]=> s₂') →
    PubEquiv L s₁' s₂'
```,
  "noninterferent_secure_com_a_bit_harder": [
```lean
#print secureCom
```

#output(severity: "information", ```
def SECF.Noninterference.secureCom : Com :=
imp {X := X + 1; Y := X - 1 + Y * 2}
```)

```lean
theorem noninterferent_secure_com_a_bit_harder :
    NoninterferentCom LXP secureCom := by
  unfold NoninterferentCom secureCom PubEquiv
  intro s₁ s₂ s₁' s₂' h h₁ h₂ x hx
  apply LXP_public at hx
  subst hx
  -- 증명은 같지만, 보기 흉한 cases가 추가로 필요합니다
  cases h₁ with | seq h₃ h₄ =>
  cases h₃ with | asgn h₅ =>
  cases h₄ with | asgn h₆ =>
  cases h₂ with | seq h₇ h₈ =>
  cases h₇ with | asgn h₉ =>
  cases h₈ with | asgn h₁₀ =>
  subst h₅ h₆ h₉ h₁₀
  simp +decide [h X LXPX]
```
],
  "연습문제 noninterferent_incX": body => exercise(stars: 2, name: "noninterferent_incX", body),
  "noninterferent_incX": ```lean
theorem noninterferent_incX :
    NoninterferentCom LXP (imp { X := X + 1 }) := by
  sorry
```,
  "연습문제 interferent_YtoX_com": body => exercise(stars: 2, name: "interferent_YtoX_com", body),
  "interferent_YtoX_com": ```lean
theorem interferent_YtoX_com :
    ¬ NoninterferentCom LXP (imp { X := Y }) := by
  sorry
```,
  "루프가 있는 Imp 프로그램의 비간섭성 1": [
예를 들어 #xlink(<lf-Imp>)[Imp]의 `subtract_slowly`가 `Z`의 초기 값을 `X`로 누출하지 않음을 증명할 수 있습니다.
],
  "루프가 있는 Imp 프로그램의 비간섭성 2": [
```lean
#print subtract_slowly
```

#output(severity: "information", ```
def subtract_slowly : Com :=
imp {while (X ≠ 0) {subtract_slowly_body}}
```)
],
  "while_ends_guard_false": ```lean
theorem while_ends_guard_false {b : Bexp} {c : Com} {s s' : State}
    (h : s =[ while (b) {c} ]=> s') : b.eval s' = false := by
  generalize eq : imp { while (b) {c} } = loopdef at h
  induction h with
  | whileFalse hb =>
    -- whileFalse: 루프가 멈췄으므로 루프 조건은 거짓
    cases eq
    exact hb
  | whileTrue _ _ _ _ ih₂ =>
    -- whileTrue: 귀납 가설에 의해 나머지 실행 뒤 루프 조건이 거짓
    exact ih₂ eq
  | skip | asgn | seq | ifTrue | ifFalse => cases eq
```,
  "subtract_slowly_leaves_X_eq_0": [
```lean
theorem subtract_slowly_leaves_X_eq_0 {s s' : State}
    (h : s =[ subtract_slowly ]=> s') : s'[X] = 0 := by
  unfold subtract_slowly at h
  apply while_ends_guard_false at h
  simp at h
  exact h

theorem noninterferent_subtract_slowly_LXP :
    NoninterferentCom LXP subtract_slowly := by
  unfold NoninterferentCom PubEquiv
  intro s₁ s₂ s₁' s₂' h h₁ h₂ x hx
  apply LXP_public at hx
  subst hx
  apply subtract_slowly_leaves_X_eq_0 at h₁
  rw [h₁]
  apply subtract_slowly_leaves_X_eq_0 at h₂
  rw [h₂]
```

```lean
#print subtract_slowly
```

#output(severity: "information", ```
def subtract_slowly : Com :=
imp {while (X ≠ 0) {subtract_slowly_body}}
```)
],
  "LZP": ```lean
def LZP : LabelMap := (Z →ₜ .public ; ⟨fun _ => .secret⟩)

theorem LZP_public (x : Ident) (hx : LZP[x] = .public) : x = Z := by
  unfold LZP at hx
  by_cases h : x = Z
  · exact h
  · rw [TotalMap.update_neq (Ne.symm h)] at hx
    simp only [TotalMap.getElem_mk] at hx
    cases hx

theorem interferent_subtract_slowly_LZP :
    ¬ NoninterferentCom LZP subtract_slowly := by
  unfold NoninterferentCom subtract_slowly PubEquiv
  intro hc
  let s₁ : State := (X →ₜ 1 ; Z →ₜ 2)
  let s₂ : State := (X →ₜ 0 ; Z →ₜ 2)
  -- (X = 1인) s₁은 루프 본문을 한 번 실행하고 s₁'에서 끝나지만...
  let s₁' : State := (X →ₜ 0 ; Z →ₜ 1 ; X →ₜ 1 ; Z →ₜ 2)
  -- ... (X = 0인) s₂는 루프에 들어가지 않으므로 s₂' = s₂입니다.
  let s₂' : State := (X →ₜ 0 ; Z →ₜ 2)
  specialize hc s₁ s₂ s₁' s₂'
  have contra : s₁'[Z] = s₂'[Z] := by
    apply hc
    · intro x h
      apply LZP_public at h
      subst h
      rfl
    · apply EvalR.whileTrue (st' := s₁')
      · rfl
      · unfold subtract_slowly_body
        apply EvalR.seq
        · apply EvalR.asgn
          rfl
        · apply EvalR.asgn
          rfl
      · apply EvalR.whileFalse
        rfl
    · apply EvalR.whileFalse
      rfl
    · rfl
  cases contra
```,
  "연습문제 noninterferent_fact_in_coq_LXP": body => exercise(stars: 2, name: "noninterferent_fact_in_lean_LXP", optional: true, body),
  "루프가 있는 Imp 프로그램의 비간섭성 3": [
연습 삼아 #xlink(<lf-Imp>)[Imp]의 `fact_in_lean`이 `Y`나 `Z`의 초기 값을 `X`로 누출하지 않음을 증명합니다.
],
  "루프가 있는 Imp 프로그램의 비간섭성 4": [
```lean
#print fact_in_lean
```

#output(severity: "information", ```
def fact_in_lean : Com :=
imp {Z := X; Y := 1; while (Z ≠ 0) {Y := Y * Z; Z := Z - 1}}
```)
],
  "assigned_in": ```lean
def assignedIn (c : Com) (x : Ident) : Bool :=
  match c with
  | .skip => false
  | .asgn y _ => x == y
  | .seq c₁ c₂ => assignedIn c₁ x || assignedIn c₂ x
  | .cond _ c₁ c₂ => assignedIn c₁ x || assignedIn c₂ x
  | .whileDo _ c₁ => assignedIn c₁ x

theorem ceval_preserves_unassigned {c : Com} {s s' : State} {x : Ident}
    (heval : s =[ c ]=> s') (hna : assignedIn c x = false) : s[x] = s'[x] := by
  induction heval with
  | skip => rfl
  | @asgn st a n y h =>
    simp only [assignedIn, beq_eq_false_iff_ne] at hna
    rw [TotalMap.update_neq (Ne.symm hna)]
  | seq h₁ h₂ ih₁ ih₂ =>
    simp only [assignedIn, Bool.or_eq_false_iff] at hna
    obtain ⟨hna₁, hna₂⟩ := hna
    rw [ih₁ hna₁]
    exact ih₂ hna₂
  | ifTrue hb hc ih =>
    simp only [assignedIn, Bool.or_eq_false_iff] at hna
    exact ih hna.1
  | ifFalse hb hc ih =>
    simp only [assignedIn, Bool.or_eq_false_iff] at hna
    exact ih hna.2
  | whileFalse hb => rfl
  | whileTrue hb hc hloop ih₁ ih₂ =>
    rw [ih₁ hna]
    exact ih₂ hna
```,
  "fact_in_coq_preserves_X": ```lean
theorem fact_in_lean_preserves_X {s s' : State}
    (h : s =[ fact_in_lean ]=> s') : s[X] = s'[X] := by
  apply ceval_preserves_unassigned
  · exact h
  · rfl

theorem noninterferent_fact_in_lean_LXP :
    NoninterferentCom LXP fact_in_lean := by
  sorry
```,
  "연습문제 noninterferent_fact_in_coq_LZP": body => exercise(stars: 2, name: "noninterferent_fact_in_lean_LZP", optional: true, body),
  "fact_in_coq_leaves_Z_eq_0": ```lean
theorem fact_in_lean_leaves_Z_eq_0 {s s' : State}
    (h : s =[ fact_in_lean ]=> s') : s'[Z] = 0 := by
  unfold fact_in_lean at h
  cases h with | seq h₁ h₂ =>
  cases h₂ with | seq h₃ h₄ =>
  apply while_ends_guard_false at h₄
  simp at h₄
  exact h₄

theorem noninterferent_fact_in_lean_LZP :
    NoninterferentCom LZP fact_in_lean := by
  sorry
```,
  // 루프가 있는 Imp 프로그램을 위한 SME
  "sme_com": ```lean
#check (Com.EvalR : Com → State → State → Prop)

def SmeCom (L : LabelMap) (c : Com) (s s' : State) : Prop :=
  ∃ ps ss, (splitState s L .public =[ c ]=> ps) ∧
    (s =[ c ]=> ss) ∧
    mergeStates ps ss L = s'
```,
  "연습문제 sme_com_YtoX": body => exercise(stars: 2, name: "sme_com_YtoX", body),
  "sme_com_YtoX": ```lean
theorem sme_com_YtoX :
    SmeCom LXP (imp { X := Y }) (Y →ₜ 5) (X →ₜ 0 ; Y →ₜ 5) := by
  sorry
```,
  "noninterferent_com_R": ```lean
def NoninterferentComR (R : Com → State → State → Prop) (L : LabelMap)
    (c : Com) : Prop :=
  ∀ s₁ s₂ s₁' s₂',
    PubEquiv L s₁ s₂ →
    R c s₁ s₁' →
    R c s₂ s₂' →
    PubEquiv L s₁' s₂'
```,
  "noninterferent_com_sme": ```lean
#check (@ceval_deterministic : ∀ {c : Com} {st st₁ st₂ : State},
    (st =[ c ]=> st₁) →
    (st =[ c ]=> st₂) →
    st₁ = st₂)

theorem noninterferent_com_sme (L : LabelMap) (c : Com) :
    NoninterferentComR (SmeCom L) L c := by
  unfold NoninterferentComR SmeCom
  rintro s₁ s₂ s₁' s₂' h ⟨ps₁, ss₁, h1p, h1s, h1m⟩ ⟨ps₂, ss₂, h2p, h2s, h2m⟩
  subst h1m h2m
  rw [pub_equiv_split_iff] at h
  unfold PubEquivSplit at h
  rw [TotalMap.ext h] at h1p
  rw [ceval_deterministic h1p h2p]
  apply pub_equiv_merge_states
```,
  "somewhat_transparent_sme_com": ```lean
theorem somewhat_transparent_sme_com (L : LabelMap) (c : Com)
    (hni : NoninterferentCom L c) (s s' : State) (h : SmeCom L c s s') :
    s =[ c ]=> s' := by
  unfold NoninterferentCom at hni
  unfold SmeCom at h
  obtain ⟨ps, ss, hp, hs, hm⟩ := h
  subst hm
  have h : PubEquiv L s (splitState s L .public) := by
    apply pub_equiv_sym
    apply pub_equiv_split_state
  specialize hni s (splitState s L .public) ss ps h hs hp
  apply pub_equiv_sym at hni
  apply merge_state_pub_equiv at hni
  rw [hni]
  exact hs
```,
  "루프가 있는 Imp 프로그램을 위한 SME 1": [
```lean
#print NoninterferentCom
```

#output(severity: "information", ```
def SECF.Noninterference.NoninterferentCom : LabelMap → Com → Prop :=
fun L c => ∀ (s₁ s₂ s₁' s₂' : State), PubEquiv L s₁ s₂ → (s₁ =[ c ]=> s₁') → (s₂ =[ c ]=> s₂') → PubEquiv L s₁' s₂'
```)
],
  "termination_leak": ```lean
def terminationLeak : Com := imp {
  if (Y = 0) {               -- Y는 비밀 변수
    while (true) { skip }    -- Y = 0이면 영원히 실행
  } else {
    skip                     -- Y ≠ 0이면 즉시 종료
  }
}
```,
  "루프가 있는 Imp 프로그램을 위한 SME 2": [
#xlink(<lf-Imp>)[Imp] 장의 선택 연습문제였던 보조정리를 사용합니다.
],
  "tini_secure_termination_leak": ```lean
#check (loop_never_stops : ∀ st st',
  ¬ (st =[ loop ]=> st'))

theorem tini_secure_termination_leak :
    NoninterferentCom LXP terminationLeak := by
  unfold NoninterferentCom terminationLeak PubEquiv
  intro s₁ s₂ s₁' s₂' h h₁ h₂ x hx
  apply LXP_public at hx
  subst hx
  specialize h X LXPX
  cases h₁ with
  | ifTrue _ h₃ =>
    apply loop_never_stops at h₃
    contradiction
  | ifFalse _ h₃ =>
    cases h₃
    cases h₂ with
    | ifTrue _ h₄ =>
      apply loop_never_stops at h₄
      contradiction
    | ifFalse _ h₄ =>
      cases h₄
      exact h
```,
  // 종료 민감 비간섭성
  "tsni_com_R": ```lean
def TsniComR (R : Com → State → State → Prop) (L : LabelMap) (c : Com) : Prop :=
  ∀ s₁ s₂ s₁',
    R c s₁ s₁' →
    PubEquiv L s₁ s₂ →
    (∃ s₂', R c s₂ s₂' ∧ PubEquiv L s₁' s₂')
```,
  "연습문제 tsni_incX": body => exercise(stars: 2, name: "tsni_incX", body),
  "tsni_incX": ```lean
theorem tsni_incX : TsniComR Com.EvalR LXP (imp { X := X + 1 }) := by
  sorry
```,
  "tsni_insecure_termination_leak": ```lean
theorem tsni_insecure_termination_leak :
    ¬ TsniComR Com.EvalR LXP terminationLeak := by
  unfold TsniComR terminationLeak
  intro hc
  specialize hc (X →ₜ 0 ; Y →ₜ 1) (X →ₜ 0 ; Y →ₜ 0) (X →ₜ 0 ; Y →ₜ 1)
  have hh : (X →ₜ 0 ; Y →ₜ 1) =[ terminationLeak ]=> (X →ₜ 0 ; Y →ₜ 1) := by
    unfold terminationLeak
    apply EvalR.ifFalse
    · rfl
    · apply EvalR.skip
  specialize hc hh
  clear hh
  have h : ∀ x : Ident, LXP[x] = .public →
      (X →ₜ 0 ; Y →ₜ 1)[x] = (X →ₜ 0 ; Y →ₜ 0)[x] := by
    intro x h
    apply LXP_public at h
    subst h
    rfl
  specialize hc h
  clear h
  obtain ⟨s₂', hc, _⟩ := hc
  cases hc with
  | ifTrue _ h₅ =>
    apply loop_never_stops at h₅
    contradiction
  | ifFalse h₄ _ =>
    cases h₄
```,
  "종료 민감 비간섭성 1": [
더 일반적으로, TSNI가 TINI(`NoninterferentCom`)보다 엄격히 더 강하다는 것을 증명할 수 있습니다.
],
  "tsni_noninterferent": ```lean
theorem tsni_noninterferent (L : LabelMap) (c : Com)
    (htsni : TsniComR Com.EvalR L c) : NoninterferentComR Com.EvalR L c := by
  unfold NoninterferentComR
  unfold TsniComR at htsni
  intro s₁ s₂ s₁' s₂' hequiv h₁ h₂
  specialize htsni s₁ s₂ s₁' h₁ hequiv
  obtain ⟨s₂'', h₂', hequiv'⟩ := htsni
  rw [ceval_deterministic h₂ h₂']
  exact hequiv'
```,
  "noninterferent_not_tsni": ```lean
theorem noninterferent_not_tsni :
    ¬ (∀ L c, NoninterferentComR Com.EvalR L c → TsniComR Com.EvalR L c) := by
  intro h
  apply tsni_insecure_termination_leak
  apply h
  apply tini_secure_termination_leak
```,
  "terminating_noninterferent_tsni": ```lean
theorem terminating_noninterferent_tsni (L : LabelMap) (c : Com)
    (hterminating : ∀ s, ∃ s', s =[ c ]=> s')
    (hni : NoninterferentComR Com.EvalR L c) : TsniComR Com.EvalR L c := by
  unfold NoninterferentComR at hni
  unfold TsniComR
  intro s₁ s₂ s₁' h eq
  obtain ⟨s₂', h'⟩ := hterminating s₂
  exists s₂'
  constructor
  · exact h'
  · apply hni s₁ s₂ <;> assumption
```,
  "subtract_slowly_terminates": ```lean
theorem subtract_slowly_terminates (s : State) :
    ∃ s', s =[ subtract_slowly ]=> s' := by
  unfold subtract_slowly
  generalize hn : s[X] = n
  induction n generalizing s with
  | zero =>
    exists s
    apply EvalR.whileFalse
    simp [hn]
  | succ n ih =>
    have hn' : (X →ₜ s[X] - 1 ; Z →ₜ s[Z] - 1 ; s)[X] = n := by
      rw [TotalMap.update_eq]
      lia
    obtain ⟨s', hs'⟩ := ih _ hn'
    exists s'
    apply EvalR.whileTrue (st' := (X →ₜ s[X] - 1 ; Z →ₜ s[Z] - 1 ; s))
    · simp [hn]
    · unfold subtract_slowly_body
      apply EvalR.seq
      · apply EvalR.asgn
        rfl
      · apply EvalR.asgn
        simp
    · exact hs'

theorem tsni_secure_subtract_slowly :
    TsniComR Com.EvalR LXP subtract_slowly := by
  apply terminating_noninterferent_tsni
  · apply subtract_slowly_terminates
  · apply noninterferent_subtract_slowly_LXP
```,
  "tsni_transparent_sme_com": ```lean
theorem tsni_transparent_sme_com (L : LabelMap) (c : Com)
    (hni : TsniComR Com.EvalR L c) (s s' : State) :
    (s =[ c ]=> s') ↔ SmeCom L c s s' := by
  unfold TsniComR at hni
  unfold SmeCom
  have hh : PubEquiv L s (splitState s L .public) := by
    apply pub_equiv_sym
    apply pub_equiv_split_state
  constructor
  · intro h
    specialize hni s (splitState s L .public) s' h hh
    obtain ⟨s'', heval, hequiv⟩ := hni
    exists s'', s'
    constructor
    · exact heval
    · constructor
      · exact h
      · apply merge_state_pub_equiv
        apply pub_equiv_sym
        exact hequiv
  · rintro ⟨ps, ss, hp, hs, hm⟩
    subst hm
    specialize hni s (splitState s L .public) ss hs hh
    obtain ⟨s', hp', hni⟩ := hni
    rw [ceval_deterministic hp hp']
    apply pub_equiv_sym at hni
    apply merge_state_pub_equiv at hni
    rw [hni]
    exact hs
```,
  // 선택 사항: SME가 TSNI를 강제하지 못함을 보이는 반례
  "counter": ```lean
namespace TsniCounter

def counter : Com := imp { while (Y = 1) { skip }; X := 1 }

def s₁ : State := (X →ₜ 0 ; Y →ₜ 0 ; ∅)
def s₂ : State := (X →ₜ 0 ; Y →ₜ 1 ; ∅)
def s₁' : State := (X →ₜ 1 ; s₁)

theorem counter_s1_terminates_s₁' : s₁ =[ counter ]=> s₁' := by
  unfold counter s₁
  apply EvalR.seq
  · apply EvalR.whileFalse
    rfl
  · apply EvalR.asgn
    rfl

theorem counter_s2_loops (s₂' : State) : ¬ (s₂ =[ counter ]=> s₂') := by
  unfold counter
  intro hcontra
  have nstop : ∀ s s' : State, s[Y] = 1 →
      (s =[ while (Y = 1) { skip } ]=> s') → False := by
    clear hcontra
    intro s s' hy h
    generalize eq : imp { while (Y = 1) { skip } } = loopdef at h
    induction h with
    -- whileFalse
    | whileFalse hb =>
      cases eq
      simp [hy] at hb
    -- whileTrue
    | whileTrue _ hc _ _ ih₂ =>
      cases eq
      cases hc
      exact ih₂ hy rfl
    | skip | asgn | seq | ifTrue | ifFalse => cases eq
  cases hcontra with | seq h₁ _ =>
  exact nstop _ _ rfl h₁

theorem initial_pub_equiv : PubEquiv LXP s₁ s₂ := by
  unfold s₁ s₂ PubEquiv
  intro x h
  apply LXP_public at h
  subst h
  rw [TotalMap.update_eq, TotalMap.update_eq]

theorem not_tsni_counter :
    ¬ (TsniComR Com.EvalR LXP counter) := by
  intro htsni
  unfold TsniComR at htsni
  specialize htsni _ _ _ counter_s1_terminates_s₁' initial_pub_equiv
  obtain ⟨s₂', d, _⟩ := htsni
  exact counter_s2_loops _ d

theorem sme_counter_s1_terminates_s₁' : SmeCom LXP counter s₁ s₁' := by
  unfold SmeCom
  exists s₁', s₁'
  refine ⟨?_, ?_, ?_⟩
  · have hsplit : splitState s₁ LXP .public = s₁ := by
      ext x
      cases hx : LXP[x]
      · apply split_state_public_id
        exact hx
      · -- x는 비밀이고, s₁은 모든 비밀 변수에서 0입니다
        rw [split_state_secret_zero hx]
        unfold s₁
        symm
        by_cases hX : X = x
        · subst hX
          apply TotalMap.update_eq
        · rw [TotalMap.update_neq hX]
          by_cases hY : Y = x
          · subst hY
            apply TotalMap.update_eq
          · rw [TotalMap.update_neq hY]
            rfl
    rw [hsplit]
    exact counter_s1_terminates_s₁'
  · exact counter_s1_terminates_s₁'
  · ext x
    unfold mergeStates
    simp only [TotalMap.getElem_mk]
    cases LXP[x] <;> rfl

theorem sme_counter_s2_loops (s₂' : State) :
    ¬ (SmeCom LXP counter s₂ s₂') := by
  unfold SmeCom
  intro h
  obtain ⟨ps, ss, _, b, _⟩ := h
  exact counter_s2_loops _ b

theorem not_tsni_sme_com :
    ¬ (TsniComR (SmeCom LXP) LXP counter) := by
  intro htsni
  unfold TsniComR at htsni
  specialize htsni _ _ _ sme_counter_s1_terminates_s₁' initial_pub_equiv
  obtain ⟨s₂', d, _⟩ := htsni
  exact sme_counter_s2_loops _ d

end TsniCounter

end SECF.Noninterference
```,
  // 이 장보다 나중에 이 판에 들어온 장으로 가는 링크
  "링크 secf-StaticIFC": body => link(<secf-StaticIFC>, body),
)

#noninterference(..side(ids, parts, tokens: tokens))

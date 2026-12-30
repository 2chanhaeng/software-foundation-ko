// HoareAsLogic: 논리로서의 호어 논리: 이 판의 몫. 본문은 /common/plf/hoareaslogic.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판이 달리 쓰는 인라인 코드(tokens), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
// Software Foundations(MIT)의 장을 이 판에서 옮겼습니다(lean/PORTING.md, §5.8). 이 판의
// Lean 코드는 lean/tools/sfl.py가 이 원고에서 읽어 검사합니다.
#import "/lib/sf.typ": *
#import "/common/plf/hoareaslogic.typ": hoareaslogic
#show: chapter

#let ids = (
  "HoareAsLogic": <plf-HoareAsLogic>,
  "호어 논리와 모델 이론": <plf-HoareAsLogic--1>,
  "호어 논리와 증명 이론": <plf-HoareAsLogic--2>,
  "유도 가능성": <plf-HoareAsLogic--3>,
  "건전성과 완전성": <plf-HoareAsLogic--4>,
  "후기: 결정 가능성": <plf-HoareAsLogic--5>,
  "Hoare": <plf-Hoare>,
  "Hoare2": <plf-Hoare2>,
)

#let tokens = (
  "valid_hoare_triple": (body: [`ValidHoareTriple`], batchim: false),
  "valid": (body: [`Valid`], batchim: false),
  "derivable": (body: [`Derivable`], batchim: true, rieul: true),
  "H_Consequence": (body: [`Derivable.consequence`], batchim: false),
  "->>": (body: [`↠`], batchim: false),
)

#let parts = (
  // HoareAsLogic
  "HoareAsLogic 1": [
이 장은 선택 사항입니다. 읽기 전에 _Logical Foundations_(_Software Foundations_ 1권)의 #xlink(<lf-ProofObjects>)[ProofObjects] 장을 먼저 읽어 두는 것이 좋습니다.
],
  "HoareAsLogic 2": ```lean
namespace HoareAsLogic

open scoped Com MyGetElem Assertion HasTriple HasEval
```,
  // 호어 논리와 모델 이론
  "호어 논리와 모델 이론 1": code-role("display")[```lean
Pre:  X = 0
Com:  X := X + 1
Post: X = 1
```],
  "호어 논리와 모델 이론 2": code-role("display")[```lean
Pre:  X = 0
Com:  skip
Post: X = 1
```],
  "valid": ```lean
def Valid (P : Assertion) (c : Com) (Q : Assertion) : Prop :=
  ∀ {st st' : State},
    (st =[ c ]=> st') →
    P st →
    Q st'
```,
  "호어 논리와 모델 이론 3": code-role("display")[```lean
Pre:  X = 0
Com:  X := X + 1
Post: X = 1
```],
  "호어 논리와 모델 이론 4": code-role("display")[```lean
Pre:  X = 0
Com:  skip
Post: X = 1
```],
  // 호어 논리와 증명 이론
  "호어 논리와 증명 이론 1": code-role("display")[```lean
       ----------------  (hoare_skip)
       {{P}} skip {{P}}

       ----------------------------- (hoare_asgn)
       {{Q [X ↦ a]}} X := a {{Q}}

         {{P}} c₁ {{Q}}
         {{Q}} c₂ {{R}}
        ------------------  (hoare_seq)
        {{P}} c₁; c₂ {{R}}

        {{P ∧   b}} c₁ {{Q}}
        {{P ∧ ¬ b}} c₂ {{Q}}
------------------------------------  (hoare_if)
{{P}} if b then c₁ else c₂ end {{Q}}

      {{P ∧ b}} c {{P}}
----------------------------- (hoare_while)
{{P}} while b do c end {{P ∧ ¬b}}

          {{P'}} c {{Q'}}
             P ↠ P'
             Q' ↠ Q
   -----------------------------   (hoare_consequence)
          {{P}} c {{Q}}
```],
  "호어 논리와 증명 이론 2": code-role("display")[```lean
                 ---------------------------  (hoare_asgn)
X=0 ↠ X+1=1      {{X+1=1}} X := X+1 {{X=1}}
-------------------------------------------------------  (hoare_consequence)
                  {{X=0}} X := X+1 {{X=1}}
```],
  "호어 논리와 증명 이론 3": [
각 단계에서 우리는 규칙 중 하나를 사용했거나, 호어 삼중쌍이 관여하지 않는 단언에 대한 추론에 기댔습니다. (위에서 `hoare_consequence`의 자명한 부분, 즉 X=1 ↠ X=1을 생략했는데, 이는 순전히 가로 공간의 제약 때문입니다. 한 줄에 그렇게 많은 글자를 넣으면서도 페이지를 읽기 좋게 유지하기는 어렵습니다. 원한다면 대신 `hoare_consequence_pre`를 사용한 것으로 생각해도 됩니다.)
],
  // 유도 가능성
  "유도 가능성 1": [
호어 삼중쌍의 유도 가능성을 형식화하기 위해, 호어 규칙을 사용한 올바른 증명 트리를 기술하는 귀납적 명제 `Derivable`을 도입합니다.
],
  "derivable": ```lean
inductive Derivable : Assertion → Com → Assertion → Prop where
  | skip (P : Assertion) :
      Derivable P (imp { skip }) P
  | asgn (Q : Assertion) (x : Ident) (a : Aexp) :
      Derivable ({{ Q [x ↦ a] }}) (imp { x := a }) Q
  | seq (P : Assertion) (c : Com) (Q : Assertion) (d : Com) (R : Assertion)
      (h₁ : Derivable Q d R) (h₂ : Derivable P c Q) :
      Derivable P (imp { c; d }) R
  | cond (P Q : Assertion) (b : Bexp) (c₁ c₂ : Com)
      (h₁ : Derivable ({{ P ∧ b }}) c₁ Q)
      (h₂ : Derivable ({{ P ∧ ¬ b }}) c₂ Q) :
      Derivable P (imp { if (b) { c₁ } else { c₂ } }) Q
  | whileDo (P : Assertion) (b : Bexp) (c : Com)
      (h : Derivable ({{ P ∧ b }}) c P) :
      Derivable P (imp { while (b) { c } }) ({{ P ∧ ¬ b }})
  | consequence (P Q P' Q' : Assertion) (c : Com)
      (h : Derivable P' c Q')
      (hpre : ∀ st : State, P st → P' st)
      (hpost : ∀ st : State, Q' st → Q st) :
      Derivable P c Q
```,
  "H_Consequence_pre": ```lean
theorem Derivable.consequence_pre {P Q P' : Assertion} {c : Com}
    (h : Derivable P' c Q) (hpre : ∀ st : State, P st → P' st) :
    Derivable P c Q := by
  apply Derivable.consequence P Q P' Q c h hpre
  intro st hQ
  exact hQ

theorem Derivable.consequence_post {P Q Q' : Assertion} {c : Com}
    (h : Derivable P c Q') (hpost : ∀ st : State, Q' st → Q st) :
    Derivable P c Q := by
  apply Derivable.consequence P Q P Q' c h _ hpost
  intro st hP
  exact hP
```,
  "sample_proof": [
#code-role("display")[```lean
  {{(X = 3) [X ↦ X + 2] [X ↦ X + 1]}}
X := X + 1;
X := X + 2
  {{X = 3}}
```]

```lean
example :
    Derivable
      ({{ (X = 3) [X ↦ X + 2] [X ↦ X + 1] }})
      (imp { X := X + 1; X := X + 2 })
      ({{ X = 3 }}) := by
  apply Derivable.seq
  · apply Derivable.asgn
  · apply Derivable.asgn
```
],
  "연습문제 provable_true_post": body => exercise(stars: 3, name: "provable_true_post", body),
  "provable_true_post": ```lean
theorem provable_true_post (c : Com) (P : Assertion) :
    Derivable P c ({{ True }}) := by
  sorry
```,
  "연습문제 provable_false_pre": body => exercise(stars: 3, name: "provable_false_pre", body),
  "provable_false_pre": ```lean
theorem provable_false_pre (c : Com) (Q : Assertion) :
    Derivable ({{ False }}) c Q := by
  sorry
```,
  // 건전성과 완전성
  "연습문제 hoare_sound": body => exercise(stars: 3, name: "hoare_sound", body),
  "건전성과 완전성 1": [
호어 삼중쌍이 유도 가능하면 타당함을 증명하세요. 이를 위한 작업은 거의 다 #link(<plf-Hoare>)[Hoare] 장에서 `hoare_skip`, `hoare_asgn` 등의 정리로 이미 해 두었으니, 그 증명들을 활용하세요. 그 정리들은 `{{P}} c {{Q}}` 표기로 진술되어 있고 `ValidHoareTriple`는 축약 불가능(irreducible)하게 만들어 두었으므로, `validHoareTriple_def`를 써서 이 표기와 `Valid`의 정의 사이를 오가면 됩니다. 삼중쌍의 유도에 대한 귀납법으로 진행하세요.
],
  "hoare_sound": ```lean
theorem hoare_sound {P : Assertion} {c : Com} {Q : Assertion}
    (h : Derivable P c Q) : Valid P c Q := by
  sorry
```,
  "wp": ```lean
def wp (c : Com) (Q : Assertion) : Assertion :=
  fun s => ∀ s', (s =[ c ]=> s') → Q s'
```,
  "wp_is_precondition": ```lean
theorem wp_is_precondition (c : Com) (Q : Assertion) :
    {{ fun st => wp c Q st }} c {{ Q }} := by
  rw [validHoareTriple_def]
  intro st st' heval hwp
  exact hwp st' heval

theorem wp_is_weakest (c : Com) (Q P' : Assertion)
    (h : {{ P' }} c {{ Q }}) :
    P' ↠ wp c Q := by
  rw [validHoareTriple_def] at h
  intro st hP st' heval
  exact h heval hP
```,
  "연습문제 wp_seq": body => exercise(stars: 1, name: "wp_seq", body),
  "wp_seq": ```lean
theorem wp_seq {P Q : Assertion} {c₁ c₂ : Com}
    (h₁ : Derivable P c₁ (wp c₂ Q))
    (h₂ : Derivable (wp c₂ Q) c₂ Q) :
    Derivable P (imp { c₁; c₂ }) Q := by
  sorry
```,
  "연습문제 wp_invariant": body => exercise(stars: 2, name: "wp_invariant", body),
  "건전성과 완전성 2": [
while 루프가 있는데 그 루프의 불변식이 없다면 어떻게 할까요? 문제없습니다. 임의의 `Q`에 대해 단언 `wp (imp { while (b) {c} }) Q`가 `while (b) {c}`의 루프 불변식임을 증명하세요.
],
  "wp_invariant": ```lean
theorem wp_invariant (b : Bexp) (c : Com) (Q : Assertion) :
    Valid ({{ (fun st => wp (imp { while (b) { c } }) Q st) ∧ b }}) c
      (wp (imp { while (b) { c } }) Q) := by
  sorry
```,
  "연습문제 hoare_complete": body => exercise(stars: 4, name: "hoare_complete", body),
  "hoare_complete": ```lean
theorem hoare_complete {P : Assertion} {c : Com} {Q : Assertion}
    (h : Valid P c Q) : Derivable P c Q := by
  unfold Valid at h
  induction c generalizing P Q with
  | skip => sorry
  | asgn x a => sorry
  | seq c₁ c₂ ih₁ ih₂ => sorry
  | cond b c₁ c₂ ih₁ ih₂ => sorry
  | whileDo b c ih => sorry
```,
  // 후기: 결정 가능성
  "후기: 결정 가능성 1": ```lean
end HoareAsLogic
```,
)

#hoareaslogic(..side(ids, parts, tokens: tokens))

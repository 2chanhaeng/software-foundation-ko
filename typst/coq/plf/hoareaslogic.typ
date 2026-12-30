// HoareAsLogic: 논리로서의 호어 논리: 이 판의 몫. 본문은 /common/plf/hoareaslogic.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/plf/hoareaslogic.typ": hoareaslogic
#show: chapter
#let linked = link-table(read("hoareaslogic.links.tsv"))

#let ids = (
  "HoareAsLogic": <plf-HoareAsLogic>,
  "호어 논리와 모델 이론": <plf-HoareAsLogic-lab134>,
  "호어 논리와 증명 이론": <plf-HoareAsLogic-lab135>,
  "유도 가능성": <plf-HoareAsLogic-lab136>,
  "건전성과 완전성": <plf-HoareAsLogic-lab139>,
  "후기: 결정 가능성": <plf-HoareAsLogic-lab144>,
  "Hoare": <plf-Hoare>,
  "Hoare2": <plf-Hoare2>,
)

#let parts = (
  // HoareAsLogic
  "HoareAsLogic 1": [
이 장은 선택 사항입니다. 읽기 전에 _Logical Foundations_(_Software Foundations_ 1권)의 #xlink(<lf-ProofObjects>)[ProofObjects] 장을 먼저 읽어 두는 것이 좋습니다.
],
  "HoareAsLogic 2": linked(1)[```coq
Set Warnings "-deprecated-hint-without-locality,-deprecated-hint-without-locality,-parsing".
From PLF Require Import Maps.
From PLF Require Import Hoare.

Hint Constructors ceval : core.
```],
  // 호어 논리와 모델 이론
  "호어 논리와 모델 이론 1": linked(2)[```coq
Pre:  X = 0
Com:  X := X + 1
Post: X = 1
```],
  "호어 논리와 모델 이론 2": linked(3)[```coq
Pre:  X = 0
Com:  skip
Post: X = 1
```],
  "valid": linked(4)[```coq
Definition valid (P : Assertion) (c : com) (Q : Assertion) : Prop :=
  ∀ st st',
     st =[ c ]=> st'  →
     P st  →
     Q st'.
```],
  "호어 논리와 모델 이론 3": linked(5)[```coq
Pre:  X = 0
Com:  X := X + 1
Post: X = 1
```],
  "호어 논리와 모델 이론 4": linked(6)[```coq
Pre:  X = 0
Com:  skip
Post: X = 1
```],
  // 호어 논리와 증명 이론
  "호어 논리와 증명 이론 1": linked(7)[```coq
       ----------------  (hoare_skip)
       {{P}} skip {{P}}

       ----------------------------- (hoare_asgn)
       {{Q [X ⊢> a]}} X := a {{Q}}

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
{{P} while b do c end {{P ∧ ¬b}}

          {{P'}} c {{Q'}}
             P ->> P'
             Q' ->> Q
   -----------------------------   (hoare_consequence)
          {{P}} c {{Q}}
```],
  "호어 논리와 증명 이론 2": linked(8)[```coq
                 ---------------------------  (hoare_asgn)
X=0 ->> X+1=1    {{X+1=1}} X := X+1 {{X=1}}
-------------------------------------------------------  (hoare_consequence)
                  {{X=0}} X := X+1 {{X=1}}
```],
  "호어 논리와 증명 이론 3": [
각 단계에서 우리는 규칙 중 하나를 사용했거나, 호어 삼중쌍이 관여하지 않는 단언에 대한 추론에 기댔습니다. (위에서 `hoare_consequence`의 자명한 부분, 즉 X=1 ->> X=1을 생략했는데, 이는 순전히 가로 공간의 제약 때문입니다. 한 줄에 그렇게 많은 글자를 넣으면서도 페이지를 읽기 좋게 유지하기는 어렵습니다. 원한다면 대신 `hoare_consequence_pre`를 사용한 것으로 생각해도 됩니다.)
],
  // 유도 가능성
  "유도 가능성 1": [
호어 삼중쌍의 유도 가능성을 형식화하기 위해, 호어 규칙을 사용한 올바른 증명 트리를 기술하는 귀납 타입 `derivable`을 도입합니다.
],
  "derivable": linked(9)[```coq
Inductive derivable : Assertion → com → Assertion → Type :=
  | H_Skip : ∀ P,
      derivable P <{skip}> P
  | H_Asgn : ∀ Q V a,
      derivable ({{Q [V ⊢> a]}}) <{V := a}> Q
  | H_Seq : ∀ P c Q d R,
      derivable Q d R → derivable P c Q → derivable P <{c;d}> R
  | H_If : ∀ P Q b c₁ c₂,
    derivable (fun st ⇒ P st ∧ bassertion b st) c₁ Q →
    derivable (fun st ⇒ P st ∧ ~(bassertion b st)) c₂ Q →
    derivable P <{if b then c₁ else c₂ end}> Q
  | H_While : ∀ P b c,
    derivable (fun st ⇒ P st ∧ bassertion b st) c P →
    derivable P <{while b do c end}> (fun st ⇒ P st ∧ ¬ (bassertion b st))
  | H_Consequence : ∀ (P Q P' Q' : Assertion) c,
    derivable P' c Q' →
    (∀ st, P st → P' st) →
    (∀ st, Q' st → Q st) →
    derivable P c Q.
```],
  "H_Consequence_pre": linked(10)[```coq
Lemma H_Consequence_pre : ∀ (P Q P': Assertion) c,
    derivable P' c Q →
    (∀ st, P st → P' st) →
    derivable P c Q.
Proof. eauto using H_Consequence. Qed.

Lemma H_Consequence_post  : ∀ (P Q Q' : Assertion) c,
    derivable P c Q' →
    (∀ st, Q' st → Q st) →
    derivable P c Q.
Proof. eauto using H_Consequence. Qed.
```],
  "sample_proof": [
#linked(11)[```coq
  {{(X=3) [X ⊢> X + 2] [X ⊢> X + 1]}}
X := X + 1;
X := X + 2
  {{X=3}}
```]

#linked(12)[```coq
Example sample_proof :
  derivable
    ({{ $(fun st:state ⇒ st X = 3)  [X ⊢> X + 2] [X ⊢> X + 1] }})
    <{ X := X + 1; X := X + 2}>
    (fun st:state ⇒ st X = 3).
Proof.
  eapply H_Seq.
  - apply H_Asgn.
  - apply H_Asgn.
Qed.
```]
],
  "연습문제 provable_true_post": body => [
=== 연습문제: 별 3개, 표준 (provable\_true\_post) <plf-HoareAsLogic-lab137>

#body
],
  "provable_true_post": linked(13)[```coq
Theorem provable_true_post : ∀ c P,
    derivable P c True.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 provable_false_pre": body => [
=== 연습문제: 별 3개, 표준 (provable\_false\_pre) <plf-HoareAsLogic-lab138>

#body
],
  "provable_false_pre": linked(14)[```coq
Theorem provable_false_pre : ∀ c Q,
    derivable False c Q.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 건전성과 완전성
  "연습문제 hoare_sound": body => [
=== 연습문제: 별 3개, 표준 (hoare\_sound) <plf-HoareAsLogic-lab140>

#body
],
  "건전성과 완전성 1": [
호어 삼중쌍이 유도 가능하면 타당함을 증명하세요. 이를 위한 작업은 거의 다 #link(<plf-Hoare>)[Hoare] 장에서 `hoare_skip`, `hoare_asgn` 등의 정리로 이미 해 두었으니, 그 증명들을 활용하세요. 삼중쌍의 유도에 대한 귀납법으로 진행하세요.
],
  "hoare_sound": linked(15)[```coq
Theorem hoare_sound : ∀ P c Q,
  derivable P c Q → valid P c Q.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "wp": linked(16)[```coq
Definition wp (c:com) (Q:Assertion) : Assertion :=
  fun s ⇒ ∀ s', s =[ c ]=> s' → Q s'.

Hint Unfold wp : core.
```],
  "wp_is_precondition": linked(17)[```coq
Theorem wp_is_precondition : ∀ c Q,
  {{$(wp c Q)}} c {{Q}}.
Proof. auto. Qed.

Theorem wp_is_weakest : ∀ c Q P',
    {{P'}} c {{Q}} →
    P' ->> (wp c Q).
Proof. eauto. Qed.
```],
  "연습문제 wp_seq": body => [
=== 연습문제: 별 1개, 표준 (wp\_seq) <plf-HoareAsLogic-lab141>

#body
],
  "wp_seq": linked(18)[```coq
Lemma wp_seq : ∀ P Q c₁ c₂,
    derivable P c₁ (wp c₂ Q) → derivable (wp c₂ Q) c₂ Q → derivable P <{c₁; c₂}> Q.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 wp_invariant": body => [
=== 연습문제: 별 2개, 표준 (wp\_invariant) <plf-HoareAsLogic-lab142>

#body
],
  "건전성과 완전성 2": [
while 루프가 있는데 그 루프의 불변식이 없다면 어떻게 할까요? 문제없습니다. 임의의 `Q`에 대해 단언 `wp` `(while` `b` `do` `c` `end)` `Q`가 `while` `b` `do` `c` `end`의 루프 불변식임을 증명하세요.
],
  "wp_invariant": linked(19)[```coq
Lemma wp_invariant : ∀ b c Q,
    valid ({{$(wp <{while b do c end}> Q) ∧ b}}) c (wp <{while b do c end}> Q).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 hoare_complete": body => [
=== 연습문제: 별 4개, 표준 (hoare\_complete) <plf-HoareAsLogic-lab143>

#body
],
  "hoare_complete": linked(20)[```coq
Theorem hoare_complete: ∀ P c Q,
  valid P c Q → derivable P c Q.
Proof.
  unfold valid. intros P c. generalize dependent P.
  induction c; intros P Q HT.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 후기: 결정 가능성
  "후기: 결정 가능성 1": ```coq
(* 2026-08-24 09:57 *)
```,
)

#hoareaslogic(..side(ids, parts))

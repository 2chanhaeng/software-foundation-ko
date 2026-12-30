// Noninterference: 기밀성의 정의와 안전한 다중 실행: 이 판의 몫. 본문은 /common/secf/noninterference.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/secf/noninterference.typ": noninterference
#show: chapter
#let linked = link-table(read("noninterference.links.tsv"))

#let ids = (
  "Noninterference": <secf-Noninterference>,
  "기밀성을 정의하려는 순진한 시도": <secf-Noninterference-lab7>,
  "순수 함수의 비간섭성": <secf-Noninterference-lab8>,
  "비간섭성 연습문제": <secf-Noninterference-lab9>,
  "너무 강한 기밀성 정의": <secf-Noninterference-lab17>,
  "비간섭성은 분할 가능성과 같다": <secf-Noninterference-lab18>,
  "안전한 다중 실행(SME)": <secf-Noninterference-lab19>,
  "상태 변환기의 비간섭성": <secf-Noninterference-lab23>,
  "현재 비간섭성 정의와 이전 정의의 관계": <secf-Noninterference-lab27>,
  "상태 변환기를 위한 안전한 다중 실행": <secf-Noninterference-lab28>,
  "선택 사항: sme와 sme_state의 관계": <secf-Noninterference-lab30>,
  "루프가 없는 Imp 프로그램의 비간섭성": <secf-Noninterference-lab31>,
  "선택 사항: 루프가 없는 Imp 프로그램을 위한 SME": <secf-Noninterference-lab36>,
  "루프가 있는 Imp 프로그램의 비간섭성": <secf-Noninterference-lab37>,
  "루프가 있는 Imp 프로그램을 위한 SME": <secf-Noninterference-lab42>,
  "종료 민감 비간섭성": <secf-Noninterference-lab44>,
  "선택 사항: SME가 TSNI를 강제하지 못함을 보이는 반례": <secf-Noninterference-lab46>,
  "secf-Bib-Sabelfeld-and_Myers_2003": <secf-Bib-Sabelfeld-and_Myers_2003>,
  "secf-Bib-Zdancewic-et_al_2002": <secf-Bib-Zdancewic-et_al_2002>,
  "secf-Bib-Devriese-and_Piessens_2010": <secf-Bib-Devriese-and_Piessens_2010>,
  "Maps": <lf-Maps>,
  "secf-Bib-Barthe-et_al_2004": <secf-Bib-Barthe-et_al_2004>,
  "secf-Bib-Barthe-et_al_2011": <secf-Bib-Barthe-et_al_2011>,
  "secf-Bib-Ngo-et_al_2018": <secf-Bib-Ngo-et_al_2018>,
)

#let parts = (
  // Noninterference
  "secure_f": linked(1)[```coq
Definition secure_f (pi si : nat) : nat×nat := (pi+1, pi+si×2).
```],
  // 기밀성을 정의하려는 순진한 시도
  "broken_sec_def": linked(2)[```coq
Definition broken_sec_def (f : nat → nat → nat×nat) :=
  ∀ pi si, fst (f pi si) ≠ si.
```],
  "example_secure_f": linked(3)[```coq
Example example_secure_f : secure_f 7 8 = (8,23).
Proof. reflexivity. Qed.

Lemma broken_sec_def_rejects_secure_f : ¬broken_sec_def secure_f.
Proof. intros Hc. apply (Hc 7 8). reflexivity. Qed.
```],
  "insecure_f": linked(4)[```coq
Definition insecure_f (pi si : nat) : nat×nat := (si+1, pi+si×2).
```],
  "broken_sec_def_accepts_insecure_f": linked(5)[```coq
Lemma broken_sec_def_accepts_insecure_f : broken_sec_def insecure_f.
Proof.
  unfold broken_sec_def. intros pi si. induction si as [| si' IH].
  - simpl. intros contra. discriminate contra.
  - simpl in ×. intro Hc. injection Hc as Hc. apply IH. apply Hc.
Qed.
```],
  // 순수 함수의 비간섭성
  "noninterferent": linked(6)[```coq
Definition noninterferent {PI SI PO SO : Type} (f:PI→SI→PO×SO) :=
  ∀ (pi:PI) (si₁ si₂:SI), fst (f pi si₁) = fst (f pi si₂).
```],
  "순수 함수의 비간섭성 1": ```coq
     ┌───╮
     │ f │
pi ─>┼───┼─> po
     │╲  │
     │ ╲ │
     │  ╲│
si ─>┼───┼─> so
     └───╯
```,
  "noninterferent_secure_f": linked(7)[```coq
Print secure_f. (* fun pi si : nat => (pi + 1, pi + si * 2) *)

Lemma noninterferent_secure_f : noninterferent secure_f.
Proof. unfold noninterferent, secure_f. simpl. reflexivity. Qed.

Print insecure_f. (* fun pi si : nat => (si + 1, pi + si * 2) *)

Lemma interferent_insecure_f : ¬noninterferent insecure_f.
Proof.
  (* 수업 시간에 풀이함 *)
  unfold noninterferent. simpl. intros contra.
  specialize (contra 42 3 7). simpl in contra. discriminate contra.
Qed.
```],
  "less_obvious_f₁": linked(8)[```coq
Definition less_obvious_f₁ (pi si : nat) : nat×nat := (si × 0, pi+si).
```],
  "noninterferent_less_obvious_f₁": linked(9)[```coq
Lemma noninterferent_less_obvious_f₁ : noninterferent less_obvious_f₁.
Proof.
  unfold noninterferent, less_obvious_f₁. intros pi si₁ si₂. simpl.
  rewrite <- mult_n_O. rewrite <- mult_n_O. reflexivity.
Qed.
```],
  "less_obvious_f₂": linked(10)[```coq
Definition less_obvious_f₂ (pi si : nat) : nat×nat :=
  (if si =? 1 then si×pi else pi, pi+si).
```],
  "po_equal_pi_f₂": linked(11)[```coq
Lemma po_equal_pi_f₂ : ∀ si pi, (if si =? 1 then si×pi else pi) = pi.
Proof.
  intros si pi. destruct (si =? 1) eqn:Eq.
  - apply Nat.eqb_eq in Eq. rewrite Eq.
    simpl. rewrite <- plus_n_O. reflexivity.
  - reflexivity.
Qed.

Lemma noninterferent_less_obvious_f₂ : noninterferent less_obvious_f₂.
Proof.
  unfold noninterferent, less_obvious_f₂. intros pi si₁ si₂.
  rewrite po_equal_pi_f₂. rewrite po_equal_pi_f₂. simpl. reflexivity.
Qed.
```],
  "less_obvious_f₃": linked(12)[```coq
Definition less_obvious_f₃ (pi si : nat) : nat×nat :=
  (if si =? 0 then 1 else 0, pi+si).

Lemma interferent_less_obvious_f₃ : ¬noninterferent less_obvious_f₃.
Proof.
  unfold noninterferent, less_obvious_f₃. simpl. intros contra.
  specialize (contra 42 0 10). simpl in contra. discriminate contra.
Qed.
```],
  // 비간섭성 연습문제
  "연습문제 prove_or_disprove_obvious_f₁": body => [
==== 연습문제: 별 1개, 표준 (prove\_or\_disprove\_obvious\_f₁) <secf-Noninterference-lab10>

#body
],
  "obvious_f₁": linked(13)[```coq
Definition obvious_f₁ (pi si : nat) : nat×nat := (0,0).

Lemma prove_or_disprove_obvious_f₁ :
  noninterferent obvious_f₁ ∨ ¬noninterferent obvious_f₁.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 prove_or_disprove_obvious_f₂": body => [
==== 연습문제: 별 1개, 표준 (prove\_or\_disprove\_obvious\_f₂) <secf-Noninterference-lab11>

#body
],
  "obvious_f₂": linked(14)[```coq
Definition obvious_f₂ (pi si : nat) : nat×nat := (pi+(2×si),(2×pi)+si).

Lemma prove_or_disprove_obvious_f₂ :
  noninterferent obvious_f₂ ∨ ¬noninterferent obvious_f₂.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 prove_or_disprove_less_obvious_f₄": body => [
==== 연습문제: 별 2개, 표준 (prove\_or\_disprove\_less\_obvious\_f₄) <secf-Noninterference-lab12>

#body
],
  "less_obvious_f₄": linked(15)[```coq
Definition less_obvious_f₄ (pi si : nat) : nat×nat :=
  (if si =? 0 then si × pi else pi, pi+si).
```],
  "prove_or_disprove_less_obvious_f₄": linked(16)[```coq
Lemma prove_or_disprove_less_obvious_f₄ :
  noninterferent less_obvious_f₄ ∨ ¬noninterferent less_obvious_f₄.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 prove_or_disprove_less_obvious_f₅": body => [
==== 연습문제: 별 2개, 표준 (prove\_or\_disprove\_less\_obvious\_f₅) <secf-Noninterference-lab13>

#body
],
  "less_obvious_f₅": linked(17)[```coq
Definition less_obvious_f₅ (pi si : nat) : nat×nat :=
  (if si =? 0 then si + pi else pi, pi+si).
```],
  "prove_or_disprove_less_obvious_f₅": linked(18)[```coq
Lemma prove_or_disprove_less_obvious_f₅ :
  noninterferent less_obvious_f₅ ∨ ¬noninterferent less_obvious_f₅.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 prove_or_disprove_less_obvious_f₆": body => [
==== 연습문제: 별 2개, 표준 (prove\_or\_disprove\_less\_obvious\_f₆) <secf-Noninterference-lab14>

#body
],
  "less_obvious_f₆": linked(19)[```coq
Definition less_obvious_f₆ (pi si : nat): nat×nat :=
  (if Nat.ltb si pi then 0 else pi, pi+si).
```],
  "prove_or_disprove_less_obvious_f₆": linked(20)[```coq
Lemma prove_or_disprove_less_obvious_f₆ :
  noninterferent less_obvious_f₆ ∨ ¬noninterferent less_obvious_f₆.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 prove_or_disprove_less_obvious_f₇": body => [
==== 연습문제: 별 3개, 표준, 선택 (prove\_or\_disprove\_less\_obvious\_f₇) <secf-Noninterference-lab15>

#body
],
  "less_obvious_f₇": linked(21)[```coq
Definition less_obvious_f₇ (pi si : nat): nat×nat :=
  if si + pi =? 0 then (si,pi) else (pi,si).

Lemma prove_or_disprove_less_obvious_f₇ :
  noninterferent less_obvious_f₇ ∨ ¬noninterferent less_obvious_f₇.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 noninterferent_diff_si_same": body => [
==== 연습문제: 별 2개, 표준 (noninterferent\_diff\_si\_same) <secf-Noninterference-lab16>

#body
],
  "noninterferent_diff_si": linked(22)[```coq
Definition noninterferent_diff_si {PI SI PO SO : Type} (f:PI→SI→PO×SO) :=
  ∀ (pi:PI) (si₁ si₂:SI), si₁ ≠ si₂ → fst (f pi si₁) = fst (f pi si₂).
```],
  "noninterferent_diff_si_same": linked(23)[```coq
Lemma noninterferent_diff_si_same : ∀ (f:nat→nat→nat×nat),
  noninterferent_diff_si f ↔ noninterferent f.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 너무 강한 기밀성 정의
  "too_strong_sec_def": linked(24)[```coq
Definition too_strong_sec_def {PI SI PO SO : Type} (f:PI→SI→PO×SO) :=
  ∀ (pi₁ pi₂:PI) (si₁ si₂:SI), fst (f pi₁ si₁) = fst (f pi₂ si₂).
```],
  "secure_f_rejected_again": linked(25)[```coq
Print secure_f. (* fun pi si : nat => (pi + 1, pi + si * 2) *)

Lemma secure_f_rejected_again : ¬too_strong_sec_def secure_f.
Proof.
  unfold too_strong_sec_def, secure_f. simpl. intros contra.
  specialize (contra 0 1 0 0). discriminate contra.
Qed.
```],
  // 비간섭성은 분할 가능성과 같다
  "splittable": linked(26)[```coq
Definition splittable {PI SI PO SO : Type} (f:PI→SI→PO×SO) :=
  ∃ (pf : PI → PO) (sf : PI → SI → SO),
    ∀ pi si , f pi si = (pf pi, sf pi si).
```],
  "splittable_noninterferent": linked(27)[```coq
Theorem splittable_noninterferent : ∀ PI SI PO SO : Type,
  ∀ f : PI → SI → PO×SO, splittable f → noninterferent f.
Proof.
  unfold splittable, noninterferent.
  intros PI SI PO SO f [pf [sf H]] pi si₁ si₂.
  rewrite H. rewrite H. simpl. reflexivity.
Qed.
```],
  "noninterferent_splittable": linked(28)[```coq
Theorem noninterferent_splittable : ∀ PI SI PO SO : Type,
  ∀ some_si : SI, (* SI가 원소가 있는(inhabited) 타입이어야 합니다! *)
  ∀ f : PI → SI → PO×SO, noninterferent f → splittable f.
Proof.
  unfold splittable, noninterferent.
  intros PI SI PO SO some_si f NI.
  (* pf와 sf를 f 자신을 이용해 구성합니다 *)
  (* pf에는 SI의 원소를 가짜 비밀 값으로 넘깁니다! *)
  ∃ (fun pi ⇒ fst (f pi some_si)).
  ∃ (fun pi si ⇒ snd (f pi si)).
  (* 그다음 NI를 이용해 가짜 비밀을 진짜 비밀로 바꿉니다 *)
  intros pi si. rewrite (NI _ _ si).
  destruct (f pi si) as [po so]. reflexivity.
Qed.
```],
  // 안전한 다중 실행(SME)
  "sme": linked(29)[```coq
Definition sme {PI SI PO SO : Type} (some_si : SI)
  (f:PI→SI→PO×SO) : PI→SI→PO×SO :=
    fun pi si ⇒ (fst (f pi some_si), snd (f pi si)).
```],
  "noninterferent_sme": linked(30)[```coq
Theorem noninterferent_sme :  ∀ PI SI PO SO : Type,
  ∀ some_si : SI,
  ∀ f : PI → SI → PO×SO,
    noninterferent (sme some_si f).
Proof. intros PI SI PO SO some_si f pi si₁ si₂. simpl. reflexivity. Qed.
```],
  "transparent_sme": linked(31)[```coq
Theorem transparent_sme : ∀ PI SI PO SO : Type,
  ∀ some_si : SI,
  ∀ f : PI → SI → PO×SO,
    noninterferent f → ∀ pi si, f pi si = sme some_si f pi si.
Proof.
  unfold noninterferent, sme. intros PI SI PO SP some_si f NI.
  (* 나머지는 noninterferent_splittable 증명과 같습니다 *)
  intros pi si. rewrite (NI _ _ si).
  destruct (f pi si) as [po so]. reflexivity.
Qed.
```],
  "example1_sme_insecure_f": linked(32)[```coq
Print insecure_f. (* fun pi si : nat => (si + 1, pi + si * 2) *)

Example example1_sme_insecure_f: sme 0 insecure_f 0 0 = (1, 0).
Proof. reflexivity. Qed.

Example example2_sme_insecure_f: sme 0 insecure_f 0 1 = (1, 2).
Proof. reflexivity. Qed.

Example example3_sme_insecure_f: sme 0 insecure_f 1 1 = (1, 3).
Proof. reflexivity. Qed.
```],
  "constant_sme_insecure_f": linked(33)[```coq
Lemma constant_sme_insecure_f: ∀ pi si,
  fst (sme 0 insecure_f pi si) = 1.
Proof. unfold sme, insecure_f. reflexivity. Qed.
```],
  "another_insecure_f": linked(34)[```coq
Definition another_insecure_f (pi si : nat) := (pi+si, pi+si).

Lemma sme_another_insecure_f : ∀ pi si,
  sme 0 (another_insecure_f) pi si = (pi,pi+si).
Proof. unfold sme, another_insecure_f.
  intros pi si. simpl. rewrite <- plus_n_O. reflexivity. Qed.
```],
  "연습문제 sme_another_insecure_f₂": body => [
=== 연습문제: 별 1개, 표준 (sme\_another\_insecure\_f₂) <secf-Noninterference-lab20>

#body
],
  "another_insecure_f₂": linked(35)[```coq
Definition another_insecure_f₂ (pi si : nat) : nat×nat :=
  (if si =? 0 then 2×pi else pi, pi+si).

Lemma sme_another_insecure_f₂ : ∀ pi si,
    sme 0 (another_insecure_f₂) pi si = (2×pi, pi+si).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 sme_another_insecure_f₃": body => [
=== 연습문제: 별 2개, 표준 (sme\_another\_insecure\_f₃) <secf-Noninterference-lab21>

#body
],
  "another_insecure_f₃": linked(36)[```coq
Definition another_insecure_f₃ (pi si : nat) : nat×nat :=
  (if si =? pi then si × pi else pi, pi+si).

Lemma sme_another_insecure_f₃ : ∀ pi si,
    sme 0 (another_insecure_f₃) pi si = (pi, pi+si).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 sme_correct_so": body => [
=== 연습문제: 별 1개, 표준 (sme\_correct\_so) <secf-Noninterference-lab22>

#body
],
  "sme_correct_so": linked(37)[```coq
Lemma sme_correct_so : ∀ PI SI PO SO : Type,
  ∀ some_si : SI,
  ∀ f : PI → SI → PO×SO,
  ∀ pi si, snd (f pi si) = snd (sme some_si f pi si).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 상태 변환기의 비간섭성
  "label": linked(38)[```coq
Print state. (* state = total_map nat = string -> nat *)

Inductive label : Type :=
  | public
  | secret.

Definition label_map := total_map label. (* = string -> label *)
```],
  "상태 변환기의 비간섭성 1": [
레이블의 동등성은 결정 가능하며, 이에 해당하는 불리언 동등성 검사에 흔히 쓰는 `=?` 표기법을 도입합니다.
],
  "label_eqb": linked(39)[```coq
Definition label_eqb (l₁ l₂ : label) : bool :=
  match l₁, l₂ with
  | public, public | secret, secret ⇒ true
  | _, _ ⇒ false
  end.

Declare Scope label_scope.
Infix "=?" := label_eqb : label_scope.
Delimit Scope label_scope with label.
Open Scope label_scope.

Lemma label_eqb_refl : ∀ {l : label}, (l =? l) = true.
Proof. intros [|]; reflexivity. Qed.

Lemma label_eqb_eq : ∀ {l₁ l₂ : label},
  (l₁ =? l₂) = true ↔ l₁ = l₂.
Proof.
  intros [|] [|]; split; intros H; try reflexivity; discriminate H.
Qed.

Lemma label_eqb_spec : ∀ l₁ l₂ : label,
  reflect (l₁ = l₂) (l₁ =? l₂).
Proof.
  intros [|] [|]; constructor; (reflexivity || discriminate).
Qed.

Lemma label_eqb_neq : ∀ {l₁ l₂ : label},
  (l₁ =? l₂) = false ↔ l₁ ≠ l₂.
Proof.
  intros l₁ l₂. destruct (label_eqb_spec l₁ l₂) as [Heq | Hneq].
  - split.
    + intros H. discriminate H.
    + intros H. exfalso. apply H. apply Heq.
  - split.
    + intros _. apply Hneq.
    + intros _. reflexivity.
Qed.
```],
  "pub_equiv": linked(40)[```coq
Definition pub_equiv (L : label_map) (s₁ s₂ : state) :=
  ∀ x:string, L x = public → s₁ x = s₂ x.
```],
  "pub_equiv_refl": linked(41)[```coq
Lemma pub_equiv_refl : ∀ (L:label_map) (s:state),
  pub_equiv L s s.
Proof. intros L s x Hx. reflexivity. Qed.

Lemma pub_equiv_sym : ∀ (L:label_map) (s₁ s₂:state),
  pub_equiv L s₁ s₂ →
  pub_equiv L s₂ s₁.
Proof. unfold pub_equiv. intros L s₁ s₂ H x Px. rewrite H; auto. Qed.

Lemma pub_equiv_trans : ∀ (L:label_map) (s₁ s₂ s₃:state),
  pub_equiv L s₁ s₂ →
  pub_equiv L s₂ s₃ →
  pub_equiv L s₁ s₃.
Proof. unfold pub_equiv. intros L s₁ s₂ s₃ H₁₂ H₂₃ x Px.
       rewrite H₁₂; try rewrite H₂₃; auto. Qed.
```],
  "noninterferent_state": linked(42)[```coq
Definition noninterferent_state L (f : state → state) :=
  ∀ s₁ s₂, pub_equiv L s₁ s₂ → pub_equiv L (f s₁) (f s₂).
```],
  "tid": linked(43)[```coq
Definition tid (s:state) : state := s.

Lemma noninterferent_tid : ∀ L : label_map,
  noninterferent_state L tid.
Proof.
  unfold noninterferent_state. intros L s₁ s₂ PEq.
  unfold tid. apply PEq.
Qed.
```],
  "tconstX": linked(44)[```coq
Definition tconstX c (s:state) : state := (X !-> c; s).
```],
  "상태 변환기의 비간섭성 2": [
이는 #xlink(<lf-Maps>)[Maps]에 정의된, `t_update` `s` `X` `c`에 대한 문법적 설탕일 뿐입니다.
],
  "LXP": linked(45)[```coq
Definition LXP : label_map := (X !-> public; __ !-> secret).
```],
  "LXP_public": linked(46)[```coq
Lemma LXP_public : ∀ x, LXP x = public → x = X.
Proof.
  unfold LXP. intros x Hx.
  destruct (String.eqb_spec x X).
  - subst. reflexivity.
  - rewrite t_update_neq in Hx.
    + rewrite t_apply_empty in Hx. discriminate.
    + intro contra. subst. contradiction.
Qed.
```],
  "상태 변환기의 비간섭성 3": [
위 증명에서는 #xlink(<lf-Maps>)[Maps]의 `t_update_neq` 보조정리와 `t_apply_empty` 보조정리를 사용합니다. 또 `x`가 `X`와 같은지에 대해 경우 분석을 하려고 `String.eqb_spec` 보조정리를 사용했습니다. 이것이 어떻게 동작하는지 더 자세히 알고 싶다면 Logical Foundations의 #xlink(<lf-IndProp>)[IndProp] 장에서 `reflect` 귀납적 술어에 대한 설명을 참고하세요.
],
  "noninterferent_tconstX": linked(47)[```coq
Lemma noninterferent_tconstX : ∀ c,
    noninterferent_state LXP (tconstX c).
Proof.
  unfold noninterferent_state, tconstX. intros c s₁ s₂ _PEq.
  unfold pub_equiv. intros x Px. apply LXP_public in Px. subst.
  repeat rewrite t_update_eq. reflexivity.
Qed.
```],
  "연습문제 noninterferent_tincX": body => [
=== 연습문제: 별 2개, 표준 (noninterferent\_tincX) <secf-Noninterference-lab24>

#body
],
  "tincX": linked(48)[```coq
Definition tincX (s:state) : state := (X !-> s X + 1; s).

Lemma noninterferent_tincX : noninterferent_state LXP tincX.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 noninterferent_tincY": body => [
=== 연습문제: 별 2개, 표준 (noninterferent\_tincY) <secf-Noninterference-lab25>

#body
],
  "tincY": linked(49)[```coq
Definition tincY (s:state) : state := (Y !-> s Y + 1; s).

Lemma noninterferent_tincY : noninterferent_state LXP tincY.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "tYtoX": linked(50)[```coq
Definition tYtoX (s:state) : state := (X !-> s Y; s).
```],
  "LXPX": linked(51)[```coq
Lemma LXPX : LXP X = public.
Proof. reflexivity. Qed.

Lemma interferent_YtoX : ¬noninterferent_state LXP tYtoX.
Proof.
  unfold noninterferent_state, tYtoX. intros Hc.
  (* 비밀 변수 Y의 값만 다른 두 상태를 고릅니다 *)
  set (s₁ := Y !-> 0; __ !-> 0).
  set (s₂ := Y !-> 1; __ !-> 0).
  (* 이 두 상태는 LXP에 대해 동치이므로
     Hc를 이 두 상태로 인스턴스화할 수 있습니다 *)
  assert (Peq: pub_equiv LXP s₁ s₂).
  { clear Hc. intros x H. apply LXP_public in H. subst. reflexivity. }
  specialize (Hc s₁ s₂ Peq). unfold pub_equiv in Hc.
  specialize (Hc X LXPX). repeat rewrite t_update_eq in Hc.
  (* Hc : s1 Y = s2 Y를 얻었지만, 이는 모순입니다 *)
  unfold s₁, s₂, t_update in Hc. simpl in Hc. discriminate Hc.
Qed.
```],
  "연습문제 interferent_tXtimesYtoX": body => [
=== 연습문제: 별 3개, 표준 (interferent\_tXtimesYtoX) <secf-Noninterference-lab26>

#body
],
  "tXtimesYtoX": linked(52)[```coq
Definition tXtimesYtoX (s:state) : state := (X !-> s X × s Y; s).

Lemma interferent_tXtimesYtoX : ¬noninterferent_state LXP tXtimesYtoX.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 현재 비간섭성 정의와 이전 정의의 관계
  "현재 비간섭성 정의와 이전 정의의 관계 1": ```coq
Print noninterferent_state.
(* fun (L : label_map) (f : state -> state) =>
   forall s1 s2 : state, pub_equiv L s1 s2 -> pub_equiv L (f s1) (f s2) *)
```,
  "현재 비간섭성 정의와 이전 정의의 관계 2": ```coq
Print noninterferent.
(* fun {PI SI PO SO : Type} (f : PI -> SI -> PO * SO) =>
   forall (pi : PI) (si1 si2 : SI), fst (f pi si1) = fst (f pi si2) *)
```,
  "split_state": linked(53)[```coq
Definition split_state (s:state) (L:label_map) (l:label) : state :=
  fun x : string ⇒ if L x =? l then s x else 0.
```],
  "merge_states": linked(54)[```coq
Definition merge_states (ps ss:state) (L:label_map) : state :=
  fun x : string ⇒ if L x =? public then ps x else ss x.
```],
  "split_state_fun": linked(55)[```coq
Definition split_state_fun (L : label_map) (mf : state → state) :=
  fun ps ss : state ⇒
    let ms := mf (merge_states ps ss L) in
    (split_state ms L public, split_state ms L secret).
```],
  "pub_equiv_split": linked(56)[```coq
Definition pub_equiv_split (L : label_map) (s₁ s₂ : state) :=
  ∀ x:string, (split_state s₁ L public) x = (split_state s₂ L public) x.

Theorem pub_equiv_split_iff : ∀ L s₁ s₂,
  pub_equiv L s₁ s₂ ↔ pub_equiv_split L s₁ s₂.
Proof.
  unfold pub_equiv, pub_equiv_split, split_state. intros. split.
  - intros H x. destruct (label_eqb_spec (L x) public).
    + apply H. apply e.
    + reflexivity.
  - intros H x. specialize (H x).
    destruct (label_eqb_spec (L x) public).
    + intros _. apply H.
    + contradiction.
Qed.

Theorem pub_equiv_merge_states : ∀ L ps ss₁ ss₂,
  pub_equiv L (merge_states ps ss₁ L) (merge_states ps ss₂ L).
Proof.
  unfold pub_equiv, merge_states. intros L ps ss₁ ss₂ x Hx.
  rewrite Hx. reflexivity.
Qed.

From Stdlib Require Import FunctionalExtensionality.

Theorem merge_states_split_state : ∀ s L,
  merge_states (split_state s L public) (split_state s L secret) L = s.
Proof.
  unfold merge_states, split_state. intros s L.
  apply functional_extensionality. intro x.
  destruct (L x) eqn:Heq; reflexivity.
Qed.
```],
  "noninterferent_state_ni": linked(57)[```coq
Theorem noninterferent_state_ni : ∀ L f,
  noninterferent_state L f ↔
  noninterferent (split_state_fun L f).
Proof.
  unfold noninterferent_state, noninterferent, split_state_fun.
  intros L f. split.
  - intros H ps ss₁ ss₂. simpl.
    assert (H' : pub_equiv L (merge_states ps ss₁ L)
                             (merge_states ps ss₂ L)).
      { apply pub_equiv_merge_states. }
    apply H in H'. rewrite pub_equiv_split_iff in H'.
    unfold pub_equiv_split in H'.
    apply functional_extensionality. apply H'.
  - intros H s₁ s₂ Hequiv. simpl in H.
    rewrite pub_equiv_split_iff in ×. unfold pub_equiv_split in ×.
    intro x.
    specialize (H (split_state s₁ L public)
                  (split_state s₁ L secret)
                  (split_state s₂ L secret)).
    rewrite merge_states_split_state in H.
    apply functional_extensionality in Hequiv. rewrite Hequiv in H.
    rewrite merge_states_split_state in H.
    rewrite H. reflexivity.
Qed.
```],
  // 상태 변환기를 위한 안전한 다중 실행
  "sme_state": linked(58)[```coq
Definition sme_state (f : state → state) (L:label_map) :=
  fun s ⇒ merge_states (f (split_state s L public)) (f s) L.
```],
  "noninterferent_sme_state": linked(59)[```coq
Theorem noninterferent_sme_state : ∀ L f,
  noninterferent_state L (sme_state f L).
Proof.
  unfold noninterferent_state, sme_state.
  intros L f s₁ s₂ Hequiv.
  rewrite pub_equiv_split_iff in Hequiv.
  unfold pub_equiv_split in Hequiv.
  apply functional_extensionality in Hequiv. rewrite Hequiv.
  apply pub_equiv_merge_states.
Qed.
```],
  "pub_equiv_split_state": linked(60)[```coq
Lemma pub_equiv_split_state : ∀ (L:label_map) s,
  pub_equiv L (split_state s L public) s.
Proof.
  unfold pub_equiv, split_state.
  intros L s x Hx. destruct (label_eqb_spec (L x) public).
  - reflexivity.
  - contradiction.
Qed.

Lemma merge_state_pub_equiv : ∀ L ss ps,
  pub_equiv L ps ss →
  merge_states ps ss L = ss.
Proof.
  unfold pub_equiv, merge_states.
  intros L ss ps H. apply functional_extensionality.
  intros x. destruct (L x) eqn:Heq.
  - rewrite H.
    + reflexivity.
    + assumption.
  - reflexivity.
Qed.

Theorem transparent_sme_state : ∀ f L,
  noninterferent_state L f → ∀ s, f s = sme_state f L s.
Proof.
  intros f L Hni s. unfold sme_state.
  symmetry. apply merge_state_pub_equiv.
  apply Hni. apply pub_equiv_split_state.
Qed.
```],
  "split_state_public_id": linked(61)[```coq
Lemma split_state_public_id : ∀ s L x,
  L x = public → split_state s L public x = s x.
Proof. intros s L x H. unfold split_state. rewrite H. reflexivity. Qed.

Lemma split_state_secret_zero : ∀ s L x,
  L x = secret → split_state s L public x = 0.
Proof. intros s L x H. unfold split_state. rewrite H. reflexivity. Qed.
```],
  "merge_states_update_pub_fst": linked(62)[```coq
Lemma merge_states_update_pub_fst : ∀ (L:label_map) x v s₁ s₂,
  L x = public →
  merge_states (x !-> v; s₁) s₂ L = (x !-> v; merge_states s₁ s₂ L).
Proof.
  intros L x v s₁ s₂ Hx. apply functional_extensionality. intros y.
  unfold merge_states. destruct (String.eqb_spec x y).
  - subst y. rewrite Hx. repeat rewrite t_update_eq. reflexivity.
  - repeat rewrite t_update_neq; try assumption. reflexivity.
Qed.
```],
  "merge_states_update_pub_snd": linked(63)[```coq
Lemma merge_states_update_pub_snd : ∀ (L:label_map) x v s₁ s₂,
  L x = public →
  merge_states s₁ (x !-> v; s₂) L = merge_states s₁ s₂ L.
Proof.
  intros L x v s₁ s₂ Hx. apply functional_extensionality. intros y.
  unfold merge_states. destruct (String.eqb_spec x y).
  - subst y. rewrite Hx. reflexivity.
  - rewrite t_update_neq; try assumption. reflexivity.
Qed.
```],
  "merge_states_update_sec_fst": linked(64)[```coq
Lemma merge_states_update_sec_fst : ∀ (L:label_map) x v s₁ s₂,
  L x = secret →
  merge_states (x !-> v; s₁) s₂ L = merge_states s₁ s₂ L.
Proof.
  intros L x v s₁ s₂ Hx. apply functional_extensionality. intros y.
  unfold merge_states. destruct (String.eqb_spec x y).
  - subst y. rewrite Hx. reflexivity.
  - rewrite t_update_neq; try assumption. reflexivity.
Qed.
```],
  "merge_states_update_sec_snd": linked(65)[```coq
Lemma merge_states_update_sec_snd : ∀ (L:label_map) x v s₁ s₂,
  L x = secret →
  merge_states s₁ (x !-> v; s₂) L = (x !-> v; merge_states s₁ s₂ L).
Proof.
  intros L x v s₁ s₂ Hx. apply functional_extensionality. intros y.
  unfold merge_states. destruct (String.eqb_spec x y).
  - subst y. rewrite Hx. repeat rewrite t_update_eq. reflexivity.
  - (repeat rewrite t_update_neq); try assumption. reflexivity.
Qed.
```],
  "merge_states_update_pub": linked(66)[```coq
Lemma merge_states_update_pub : ∀ (L:label_map) x v₁ v₂ s₁ s₂,
  L x = public →
  merge_states (x !-> v₁; s₁) (x !-> v₂; s₂) L
    = (x !-> v₁; merge_states s₁ s₂ L).
Proof.
  intros L x v₁ v₂ s₁ s₂ Hx.
  rewrite merge_states_update_pub_fst; try assumption.
  rewrite merge_states_update_pub_snd; try assumption.
  reflexivity.
Qed.
```],
  "merge_states_update_sec": linked(67)[```coq
Lemma merge_states_update_sec : ∀ (L:label_map) x v₁ v₂ s₁ s₂,
  L x = secret →
  merge_states (x !-> v₁; s₁) (x !-> v₂; s₂) L
    = (x !-> v₂; merge_states s₁ s₂ L).
Proof.
  intros L x v₁ v₂ s₁ s₂ Hx.
  rewrite merge_states_update_sec_fst; try assumption.
  rewrite merge_states_update_sec_snd; try assumption.
  reflexivity.
Qed.
```],
  "sme_state_update_pub": linked(68)[```coq
Lemma sme_state_update_pub : ∀ (x:string) (e:state→nat) (L:label_map) s,
  L x = public →
  sme_state (fun s ⇒ (x !-> e s; s)) L s
    = (x !-> e (split_state s L public); s).
Proof.
  intros x e L s Hx. unfold sme_state.
  rewrite merge_states_update_pub_fst; try assumption.
  rewrite merge_states_update_pub_snd; try assumption.
  rewrite merge_state_pub_equiv.
  - reflexivity.
  - apply pub_equiv_split_state.
Qed.
```],
  "sme_state_tYtoX": linked(69)[```coq
Lemma sme_state_tYtoX : sme_state tYtoX LXP = tconstX 0.
Proof.
  apply functional_extensionality. intros s.
  unfold tYtoX, tconstX.
  assert (HX : LXP X = public). { reflexivity. }
  assert (HY : LXP Y = secret). { reflexivity. }
  rewrite sme_state_update_pub; try assumption.
  (* 공개 실행은 비밀을 0으로 만든 상태에서 Y를 읽으므로 X := 0 *)
  rewrite split_state_secret_zero; try assumption.
  reflexivity.
Qed.
```],
  "연습문제 sme_state_tXplusYtoX": body => [
=== 연습문제: 별 3개, 표준 (sme\_state\_tXplusYtoX) <secf-Noninterference-lab29>

#body
],
  "tXplusYtoX": linked(70)[```coq
Definition tXplusYtoX (s:state) : state := (X !-> s X + s Y; s).

Lemma sme_state_tXplusYtoX : sme_state tXplusYtoX LXP = tid.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 선택 사항: sme와 sme_state의 관계
  "split_merge_public": linked(71)[```coq
Lemma split_merge_public: ∀ s L,
    split_state s L public = merge_states s (fun _ ⇒ 0) L.
Proof.
  intros. eapply functional_extensionality. intro x.
  unfold split_state, merge_states.
  destruct (L x) eqn:PUB; simpl; reflexivity.
Qed.

Lemma split_merge_split_public: ∀ s s' L,
    split_state (merge_states s s' L) L public = split_state s L public.
Proof.
  intros. eapply functional_extensionality. intro x.
  unfold split_state, merge_states.
  destruct (L x) eqn:PUB; simpl; reflexivity.
Qed.

Lemma split_merge_split_secret: ∀ s s' L,
    split_state (merge_states s s' L) L secret = split_state s' L secret.
Proof.
  intros. eapply functional_extensionality. intro x.
  unfold split_state, merge_states.
  destruct (L x) eqn:PUB; simpl; reflexivity.
Qed.

Lemma merge_states_same: ∀ s L,
    merge_states s s L = s.
Proof.
  unfold merge_states. intros.
  eapply functional_extensionality. intro x.
  destruct (L x); reflexivity.
Qed.

Lemma split_state_idem: ∀ s L l,
    split_state (split_state s L l) L l = split_state s L l.
Proof.
  unfold split_state. intros.
  eapply functional_extensionality. intro x.
  destruct (L x =? l); reflexivity.
Qed.

Lemma split_state_orthogonal: ∀ s L l₁ l₂,
    l₁ ≠ l₂ →
    split_state (split_state s L l₁) L l₂ = fun _ ⇒ 0.
Proof.
  unfold split_state. intros s L l₁ l₂ Hneq.
  eapply functional_extensionality. intro x.
  destruct (label_eqb_spec (L x) l₂) as [Heq2 | Hneq2];
    [| reflexivity].
  destruct (label_eqb_spec (L x) l₁) as [Heq1 | Hneq1];
    [| reflexivity].
  exfalso. apply Hneq. rewrite <- Heq1. apply Heq2.
Qed.
```],
  "split_sme_state_sme": linked(72)[```coq
Theorem split_sme_state_sme: ∀ L f,
    split_state_fun L (sme_state f L) = sme (fun _ ⇒ 0) (split_state_fun L f).
Proof.
  intros.
  eapply functional_extensionality. intro PI.
  eapply functional_extensionality. intro SI.
  unfold split_state_fun, sme.
  rewrite pair_equal_spec. split.
  - simpl. unfold sme_state.
    rewrite <- split_merge_public.
    repeat rewrite split_merge_split_public. reflexivity.
  - simpl. unfold sme_state.
    rewrite split_merge_split_secret. reflexivity.
Qed.
```],
  "merge_state_fun": linked(73)[```coq
Definition merge_state_fun (L : label_map) (sf : state → state → state×state) :=
  fun s : state ⇒
    let ps := sf (split_state s L public) (split_state s L secret) in
    merge_states (fst ps) (snd ps) L.

Theorem merge_sme_state_sme: ∀ L f,
    sme_state (merge_state_fun L f) L = merge_state_fun L (sme (fun _ ⇒ 0) f).
Proof.
  intros.
  eapply functional_extensionality. intro s.
  eapply functional_extensionality. intro x.
  unfold merge_state_fun. simpl.
  unfold sme_state. unfold merge_states.
  destruct (L x) eqn:PUB.
  - rewrite split_state_idem.
    rewrite split_state_orthogonal; [reflexivity | discriminate].
  - reflexivity.
Qed.
```],
  // 루프가 없는 Imp 프로그램의 비간섭성
  "루프가 없는 Imp 프로그램의 비간섭성 1": [
루프가 없는 프로그램에서는 #xlink(<lf-Imp>)[Imp]의 "실패한 시도" 평가 함수가 잘 동작하므로, 이를 이용해 각 Imp 명령에 대한 상태 변환 함수를 쉽게 정의할 수 있습니다.
],
  "flip": linked(74)[```coq
Print ceval_fun_no_while.
(* = fix ceval_fun_no_while (st : state) (c : com) : state := *)
(*   match c with                                             *)
(*     | <{ skip }> =>                                        *)
(*         st                                                 *)
(*     | <{ x := a }> =>                                      *)
(*         (x !-> aeval st a ; st)                            *)
(*     | <{ c₁ ; c₂ }> =>                                     *)
(*         let st' := ceval_fun_no_while st c1 in             *)
(*         ceval_fun_no_while st' c2                          *)
(*     | <{ if b then c1 else c2 end}> =>                     *)
(*         if (beval st b)                                    *)
(*           then ceval_fun_no_while st c1                    *)
(*           else ceval_fun_no_while st c2                    *)
(*     | <{ while b do c end }> =>                            *)
(*         st  (/* bogus */)                                  *)
(*   end.                                                     *)
Definition flip {A B C : Type} (f : A → B → C) := fun b a ⇒ f a b.
Definition cinterp : com → state → state := flip ceval_fun_no_while.

Definition noninterferent_no_while L c : Prop :=
  noninterferent_state L (cinterp c).
```],
  "secure_com": linked(75)[```coq
Definition secure_com : com :=
  <{ X := X+1;
     Y := (X-1)+Y×2 }>.

Lemma noninterferent_secure_com :
  noninterferent_no_while LXP secure_com.
Proof.
  unfold noninterferent_no_while, noninterferent_state, secure_com.
  intros s₁ s₂ PEQUIV x Hx.

  (* x는 LXP에서 유일한 공개 변수이므로 x = X임을 압니다 *)
  apply LXP_public in Hx. subst.

  (* 공개 동치로부터 s1 X = s2 X임을 보입니다. *)
  specialize (PEQUIV X LXPX).

  (* 계산(cinterp 실행)을 이용해 secure_com의
     X가 초기 X에만 의존함을 보입니다. *)
  simpl. rewrite PEQUIV. reflexivity.
Qed.
```],
  "연습문제 noninterferent_secure_ex₁": body => [
=== 연습문제: 별 2개, 표준 (noninterferent\_secure\_ex₁) <secf-Noninterference-lab32>

#body
],
  "secure_ex₁": linked(76)[```coq
Definition secure_ex₁ :=
  <{ Y := Y - 1;
     X := 1 }>.

Lemma noninterferent_secure_ex₁ :
  noninterferent_no_while LXP secure_ex₁.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 noninterferent_secure_ex₂": body => [
=== 연습문제: 별 3개, 표준, 선택 (noninterferent\_secure\_ex₂) <secf-Noninterference-lab33>

#body
],
  "secure_ex₂": linked(77)[```coq
Definition secure_ex₂ :=
  <{ if X = 0 then
       X := X + 5
     else
       Y := X
     end }>.

Lemma noninterferent_secure_ex₂ :
  noninterferent_no_while LXP secure_ex₂.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "insecure_com1": linked(78)[```coq
Definition insecure_com1 : com :=
  <{ X := Y+1; (* <- 나쁜 명시적 흐름! *)
     Y := (X-1)+Y×2 }>.
```],
  "interferent_insecure_com1": linked(79)[```coq
Lemma interferent_insecure_com1 :
  ¬noninterferent_no_while LXP insecure_com1.
Proof.
  unfold noninterferent_no_while, noninterferent_state, insecure_com1.
  intro Hc.

  (* pub_equiv이지만 비밀 변수 Y의 값은
     서로 다른 s1과 s2를 고릅니다. *)
  set (s₁ := (Y !-> 0)).
  set (s₂ := (Y !-> 1)).

  assert (PEq: pub_equiv LXP s₁ s₂).
  { clear Hc. intros x H. apply LXP_public in H. subst. reflexivity. }

  specialize (Hc s₁ s₂ PEq X LXPX).

  (* 계산해 보면 insecure_com1에서 X의 최종 값이
     초기 Y에 의존함이 드러납니다. *)
  simpl in Hc. unfold s₁, s₂, t_update in Hc. simpl in Hc.

  (* 모순: 좌변은 X = 1, 우변은 X = 2를 주는데,
                    Hc는 이 둘이 같다고 주장합니다. *)
  discriminate Hc.
Qed.
```],
  "연습문제 interferent_insecure_com_explicit": body => [
=== 연습문제: 별 2개, 표준 (interferent\_insecure\_com\_explicit) <secf-Noninterference-lab34>

#body
],
  "insecure_com_explicit": linked(80)[```coq
Definition insecure_com_explicit :=
  <{ X := Y × X; (* <- 나쁜 명시적 흐름! *)
     Y := Y - 1 }>.

Lemma interferent_insecure_com_explicit :
  ¬noninterferent_no_while LXP insecure_com_explicit.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "insecure_com2": linked(81)[```coq
Definition insecure_com2 : com :=
  <{ if Y = 0 then
       Y := 42
     else
       X := X+1 (* <- 나쁜 암묵적 흐름! *)
     end }>.
```],
  "interferent_insecure_com2": linked(82)[```coq
Lemma interferent_insecure_com2 :
  ¬noninterferent_no_while LXP insecure_com2.
Proof.
  (* insecure_com1과 같은 증명으로 해결됩니다 *)
  unfold noninterferent_no_while, noninterferent_state, insecure_com1.
  intro Hc.

  (* pub_equiv이지만 비밀 입력이 서로 다른 s1과 s2를 고릅니다. *)
  set (s₁ := (X !-> 0 ; Y !-> 0)).
  set (s₂ := (X !-> 0 ; Y !-> 1)).
  specialize (Hc s₁ s₂).

  assert (PEq: pub_equiv LXP s₁ s₂).
  { clear Hc. intros x H. apply LXP_public in H. subst. reflexivity. }

  specialize (Hc PEq X LXPX).

  (* 계산해 보면 insecure_com2의 X가 초기 Y에 의존함이 드러납니다. *)
  simpl in Hc. unfold s₁, s₂, t_update in Hc. simpl in Hc.

  (* 모순: 좌변은 X = 0, 우변은 X = 1을 주는데,
                    Hc는 이 둘이 같다고 주장합니다. *)
  discriminate Hc.
Qed.
```],
  "연습문제 interferent_insecure_com_implicit": body => [
=== 연습문제: 별 3개, 표준 (interferent\_insecure\_com\_implicit) <secf-Noninterference-lab35>

#body
],
  "insecure_com_implicit": linked(83)[```coq
Definition insecure_com_implicit :=
  <{ if Y = 42 then
       X := X - 1 (* <- 나쁜 암묵적 흐름! *)
     else
       Y := 2 × Y
     end }>.

Lemma interferent_insecure_com_implicit :
  ¬noninterferent_no_while LXP insecure_com_implicit.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 선택 사항: 루프가 없는 Imp 프로그램을 위한 SME
  "sme_no_while": linked(84)[```coq
Print sme_state.
(*  fun f L s => merge_states (f (split_state s L public)) (f s) L. *)

Definition sme_no_while (c:com) : label_map → state → state :=
  sme_state (cinterp c).
```],
  "noninterferent_sme_no_while": linked(85)[```coq
Theorem noninterferent_sme_no_while : ∀ c L,
  noninterferent_state L (sme_no_while c L).
Proof. intros c p. apply noninterferent_sme_state. Qed.

Theorem transparent_sme_no_while : ∀ c L,
    noninterferent_state L (cinterp c) →
    ∀ s, cinterp c s = sme_no_while c L s.
Proof.
  unfold sme_no_while. intros c L NI.
  apply transparent_sme_state. apply NI.
Qed.
```],
  "secure_com1": linked(86)[```coq
Print insecure_com1. (* <{ X := Y + 1; Y := X - 1 + Y * 2 }> *)
Definition secure_com1 : com :=
  <{ X := 1; (* 명시적 흐름 없음 *)
     Y := Y×3 (* 하지만 Y는 다른 방식으로 계산해야 함 *) }>.

Lemma sme_insecure_com1 :
  sme_no_while insecure_com1 LXP = cinterp secure_com1.
Proof.
  apply functional_extensionality. intros st.
  unfold sme_no_while, sme_state, insecure_com1, secure_com1. simpl.
  (* 두 실행 모두 비밀 Y를 갱신하고, 합치기는 비밀 실행의 값을 유지합니다. *)
  rewrite merge_states_update_sec; try reflexivity.
  (* 두 실행 모두 공개 X를 갱신하고, 합치기는 공개 실행의 값을 유지합니다. *)
  rewrite merge_states_update_pub; try reflexivity.
  (* 공개 사영을 st와 합치면 st가 그대로 나옵니다. *)
  rewrite merge_state_pub_equiv; try apply pub_equiv_split_state.
  (* 양쪽 모두 st 위에서 X를 갱신한 다음 Y를 갱신합니다. X의 값은
     정의상 일치하므로(둘 다 1), f_equal을 쓰면 Y의 값만
     남는데, 두 실행에서 이 값이 같음을 보입니다: *)
  f_equal.
  repeat rewrite t_update_eq.
  repeat (rewrite t_update_neq; try (intro c; discriminate)).
  lia.
Qed.
```],
  "insecure_com2'": linked(87)[```coq
Definition insecure_com2' : com :=
  <{ if Y = 0 then
       X := 42  (* <- 나쁜 암묵적 흐름! *)
     else
       X := X + 1 (* <- 나쁜 암묵적 흐름! *)
     end }>.

Definition secure_com2' : com :=
  <{ X := 42 (* <- 암묵적 흐름 없음 (분기 없음) *) }>.

Lemma sme_insecure_com2' :
  sme_no_while insecure_com2' LXP = cinterp secure_com2'.
Proof.
  apply functional_extensionality. intros st.
  unfold sme_no_while, sme_state, insecure_com2', secure_com2'. simpl.
  (* 공개 실행은 (Y = 0을 보므로) then 분기를 택하고, 비밀
     실행은 st Y에 따라 분기합니다. 어느 쪽이든 두 실행 모두 X를
     갱신하며, 합치기는 공개 실행의 값 42를 유지합니다. *)
  destruct (st Y =? 0)%nat.
  - rewrite merge_states_update_pub; [|reflexivity].
    rewrite merge_state_pub_equiv; [reflexivity|].
    apply pub_equiv_split_state.
  - rewrite merge_states_update_pub; [|reflexivity].
    rewrite merge_state_pub_equiv; [reflexivity|].
    apply pub_equiv_split_state.
Qed.
```],
  "선택 사항: 루프가 없는 Imp 프로그램을 위한 SME 1": ```coq
Print insecure_com2.
  (* <{ if Y = 0 then *)
  (*      Y := 42  <- 여기서 Y를 갱신 *)
  (*    else *)
  (*      X := X+1 <- 나쁜 암묵적 흐름! *)
  (*    end }>. *)
```,
  "pX": linked(88)[```coq
Definition pX := "pX"%string.
Definition pY := "pY"%string.
Definition secure_com2 :=
  <{ (* 공개 변수의 초기 값을 복사해 저장합니다 *)
     pX := X;
     (* 비밀 실행을 흉내 내려고 원래 프로그램을 실행합니다 *)
     if Y = 0 then Y := 42
              else X := X+1 end; (* <- X는 나중에 덮어써짐 *)
     (* 공개 실행을 위해 비밀 변수의 p 버전을 0으로 만듭니다 *)
     pY := 0;
     (* p 변수를 이용해 공개 실행의 효과를 흉내 냅니다 *)
     if pY = 0 then pY := 42
               else pX := pX+1 end; (* <- 분기는 pY에 따라 일어남 *)
     (* 두 실행의 결과를 합칩니다 *)
     X := pX
}>.
```],
  "psecret": linked(89)[```coq
Definition psecret := (pX !-> secret; pY !-> secret; __ !-> public).

Lemma sme_insecure_com2 : ∀ st,
    pub_equiv psecret (sme_no_while insecure_com2 LXP st)
                      (cinterp secure_com2 st).
Proof.
  intros st.
  (* 좌변은 곧바로 정리됩니다: 공개 실행은 then 분기를 택해
     비밀 Y를 갱신하고, 합치기는 비밀 변수는 비밀 실행에서,
     공개 변수는 공개 실행에서 가져옵니다.
     merge_states_update_× 보조정리들을 다시 사용합니다. *)
  assert (HL : sme_no_while insecure_com2 LXP st
               = if (st Y =? 0)%nat then (Y !-> 42; st) else st).
  { unfold sme_no_while, sme_state, insecure_com2. simpl.
    destruct (st Y =? 0)%nat.
    - rewrite merge_states_update_sec; [|reflexivity].
      rewrite merge_state_pub_equiv; [reflexivity|].
      apply pub_equiv_split_state.
    - rewrite merge_states_update_sec_fst; [|reflexivity].
      rewrite merge_states_update_pub_snd; [|reflexivity].
      rewrite merge_state_pub_equiv; [reflexivity|].
      apply pub_equiv_split_state. }
  rewrite HL.
  (* 남은 일은 보조 비밀 변수 pX와 pY에도 값을 쓰는
     secure_com2와 비교하는 것입니다. 이 부분은
     변수 하나하나를 확인하는 평범한 작업입니다. *)
  unfold pub_equiv. intros x PSEC.
  assert (HpXY: x ≠ pX ∧ x ≠ pY).
  { unfold psecret in PSEC.
    destruct (eqb x pX) eqn:HpX.
    - rewrite eqb_eq in HpX. subst.
      rewrite t_update_eq in PSEC. discriminate.
    - destruct (eqb x pY) eqn:HpY.
      + rewrite eqb_eq in HpY. subst.
        rewrite t_update_neq in PSEC; discriminate.
      + rewrite eqb_neq in HpX. rewrite eqb_neq in HpY. auto. }
  destruct HpXY as [HpX HpY].
  unfold secure_com2. simpl.

  (* 인터프리터의 안쪽 분기도 (pX := X를 거쳐 읽은) st Y를 검사합니다. *)
  assert (HcY : (pX !-> st X; st) Y = st Y).
  { apply t_update_neq. intro c. discriminate. }
  rewrite HcY.

  (* 이제 양쪽 모두 st Y =? 0에 따라 분기하므로, 각 변수를 확인합니다. *)
  destruct (st Y =? 0)%nat; destruct (String.eqb_spec x X);
  destruct (String.eqb_spec x Y); subst;
  (repeat rewrite t_update_eq);
  (repeat (rewrite t_update_neq; [| congruence]));
  reflexivity.
Qed.
```],
  "secure_com2_simple": linked(90)[```coq
Definition secure_com2_simple :=
  <{ if Y = 0 then
       Y := 42
     else
       skip (* <- 암묵적 흐름이 사라짐 *)
     end
}>.

Lemma sme_insecure_com2_simple :
  sme_no_while insecure_com2 LXP = cinterp secure_com2_simple.
Proof.
  apply functional_extensionality. intros st.
  unfold sme_no_while, sme_state, insecure_com2, secure_com2_simple. simpl.
  (* 공개 실행은 (Y = 0을 보므로) 항상 then 분기를 택해
     비밀 Y를 갱신하고, 비밀 실행은 st Y에 따라 분기합니다. *)
  destruct (st Y =? 0)%nat.
  - (* 두 실행 모두 비밀 Y를 갱신하고, 합치기는 비밀 실행의 값을 유지합니다. *)
    rewrite merge_states_update_sec; [|reflexivity].
    rewrite merge_state_pub_equiv; [reflexivity|].
    apply pub_equiv_split_state.
  - (* 공개 실행은 비밀 Y를 갱신했고(합치기에서 버려짐)
       비밀 실행은 공개 X를 갱신했으므로(역시 버려짐), st가 남습니다. *)
    rewrite merge_states_update_sec_fst; [|reflexivity].
    rewrite merge_states_update_pub_snd; [|reflexivity].
    rewrite merge_state_pub_equiv; [reflexivity|].
    apply pub_equiv_split_state.
Qed.
```],
  // 루프가 있는 Imp 프로그램의 비간섭성
  "noninterferent_com": linked(91)[```coq
Definition noninterferent_com L c := ∀ s₁ s₂ s₁' s₂',
  pub_equiv L s₁ s₂ →
  s₁ =[ c ]=> s₁' →
  s₂ =[ c ]=> s₂' →
  pub_equiv L s₁' s₂'.

Ltac invert H := inversion H; subst; clear H.
```],
  "noninterferent_secure_com_a_bit_harder": linked(92)[```coq
Print secure_com. (* = <{ X := X+1; Y := (X-1)+Y*2 }> *)

Lemma noninterferent_secure_com_a_bit_harder :
  noninterferent_com LXP secure_com.
Proof.
  unfold noninterferent_com, secure_com, pub_equiv.
  intros s₁ s₂ s₁' s₂' H H₁ H₂ x Hx.
  apply LXP_public in Hx. subst.
  (* 증명은 같지만, 보기 흉한 invert가 추가로 필요합니다 *)
  invert H₁. invert H₄. invert H₇.
  invert H₂. invert H₃. invert H₆. simpl.
  rewrite (H X LXPX). reflexivity.
Qed.
```],
  "연습문제 noninterferent_incX": body => [
=== 연습문제: 별 2개, 표준 (noninterferent\_incX) <secf-Noninterference-lab38>

#body
],
  "noninterferent_incX": linked(93)[```coq
Lemma noninterferent_incX :
  noninterferent_com LXP <{ X := X + 1 }>.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 interferent_YtoX_com": body => [
=== 연습문제: 별 2개, 표준 (interferent\_YtoX\_com) <secf-Noninterference-lab39>

#body
],
  "interferent_YtoX_com": linked(94)[```coq
Lemma interferent_YtoX_com :
  ¬ noninterferent_com LXP <{ X := Y }>.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "루프가 있는 Imp 프로그램의 비간섭성 1": [
예를 들어 #xlink(<lf-Imp>)[Imp]의 `subtract_slowly`가 `Z`의 초기 값을 `X`로 누출하지 않음을 증명할 수 있습니다.
],
  "루프가 있는 Imp 프로그램의 비간섭성 2": ```coq
Print subtract_slowly.
(* = <{ while X <> 0 do *)
(*        Z := Z - 1;   *)
(*        X := X - 1    *)
(*      end }>.         *)
```,
  "while_ends_guard_false": linked(95)[```coq
Lemma while_ends_guard_false : ∀ b c s s',
  s =[ while b do c end ]=> s' → beval s' b = false.
Proof.
  intros b c s s' H.
  remember <{ while b do c end }> as loopdef eqn:Eq.
  generalize dependent Eq.
  induction H; intros; try discriminate Eq.
  - (* E_WhileFalse: 루프가 멈췄으므로 루프 조건은 거짓 *)
    invert Eq. assumption.
  - (* E_WhileTrue: 귀납 가설에 의해 나머지 실행 뒤 루프 조건이 거짓 *)
    invert Eq. apply IHceval2. reflexivity.
Qed.
```],
  "subtract_slowly_leaves_X_eq_0": linked(96)[```coq
Lemma subtract_slowly_leaves_X_eq_0 : ∀ s s',
  s =[ subtract_slowly ]=> s' → s' X = 0.
Proof.
  intros s s' H. unfold subtract_slowly in H.
  apply while_ends_guard_false in H.
  simpl in H. rewrite negb_false_iff in H.
  rewrite Nat.eqb_eq in H. apply H.
Qed.

Lemma noninterferent_subtract_slowly_LXP :
  noninterferent_com LXP subtract_slowly.
Proof.
  unfold noninterferent_com, pub_equiv.
  intros s₁ s₂ s₁' s₂' H H₁ H₂ x Hx.
  apply LXP_public in Hx. subst.
  apply subtract_slowly_leaves_X_eq_0 in H₁. rewrite H₁.
  apply subtract_slowly_leaves_X_eq_0 in H₂. rewrite H₂.
  reflexivity.
Qed.

Print subtract_slowly.
(* = <{ while X <> 0 do *)
(*        Z := Z - 1;   *)
(*        X := X - 1    *)
(*      end }>.         *)
```],
  "LZP": linked(97)[```coq
Definition LZP : label_map := (Z !-> public; __ !-> secret).

Lemma LZP_public : ∀ x, LZP x = public → x = Z.
Proof.
  unfold LZP. intros x Hx.
  destruct (eqb_spec x Z).
  - subst. reflexivity.
  - rewrite t_update_neq in Hx.
    + rewrite t_apply_empty in Hx. discriminate.
    + intro contra. subst. contradiction.
Qed.

Lemma interferent_subtract_slowly_LZP :
  ¬noninterferent_com LZP subtract_slowly.
Proof.
  unfold noninterferent_com, subtract_slowly, pub_equiv.
  intros Hc.
  remember (X !-> 1; Z !-> 2) as s₁.
  remember (X !-> 0; Z !-> 2) as s₂.
  (* (X = 1인) s1은 루프 본문을 한 번 실행하고 s1'에서 끝나지만... *)
  remember (X !-> 0; Z !-> 1; X !-> 1; Z !-> 2) as s₁'.
  (* ... (X = 0인) s2는 루프에 들어가지 않으므로 s2' = s2입니다. *)
  remember (X !-> 0; Z !-> 2) as s₂'.
  specialize (Hc s₁ s₂ s₁' s₂').
  assert (contra: s₁' Z = s₂' Z).
  { eapply Hc.
    - intros. eapply LZP_public in H. subst.
      rewrite t_update_neq; [| discriminate].
      rewrite t_update_eq.
      rewrite t_update_neq; [| discriminate].
      rewrite t_update_eq. reflexivity.
    - eapply E_WhileTrue with (st':= s₁').
      + subst. simpl. reflexivity.
      + unfold subtract_slowly_body. eapply E_Seq.
        × eapply E_Asgn. reflexivity.
        × subst. simpl. eapply E_Asgn. reflexivity.
      + eapply E_WhileFalse. subst. simpl. reflexivity.
    - subst. eapply E_WhileFalse. simpl. reflexivity.
    - unfold LZP. rewrite t_update_eq. reflexivity. }
  subst. rewrite t_update_neq in contra; [| discriminate].
  rewrite t_update_eq in contra.
  rewrite t_update_neq in contra; [| discriminate].
  rewrite t_update_eq in contra. discriminate contra.
Qed.
```],
  "연습문제 noninterferent_fact_in_coq_LXP": body => [
=== 연습문제: 별 2개, 표준, 선택 (noninterferent\_fact\_in\_coq\_LXP) <secf-Noninterference-lab40>

#body
],
  "루프가 있는 Imp 프로그램의 비간섭성 3": [
연습 삼아 #xlink(<lf-Imp>)[Imp]의 `fact_in_coq`이 `Y`나 `Z`의 초기 값을 `X`로 누출하지 않음을 증명합니다.
],
  "루프가 있는 Imp 프로그램의 비간섭성 4": ```coq
Print fact_in_coq.
(* = <{ Z := X;                    *)
(*      Y := 1;                    *)
(*      while Z <> 0 do            *)
(*        Y := Y * Z;              *)
(*        Z := Z - 1               *)
(*      end }>.                    *)
```,
  "assigned_in": linked(98)[```coq
Fixpoint assigned_in (c : com) (x : string) : bool :=
  match c with
  | <{ skip }> ⇒ false
  | <{ y := _ }> ⇒ (x =? y)%string
  | <{ c₁ ; c₂ }> ⇒ assigned_in c₁ x || assigned_in c₂ x
  | <{ if _ then c₁ else c₂ end }> ⇒
      assigned_in c₁ x || assigned_in c₂ x
  | <{ while _ do c₁ end }> ⇒ assigned_in c₁ x
  end.

Lemma ceval_preserves_unassigned : ∀ c s s' x,
  s =[ c ]=> s' → assigned_in c x = false → s x = s' x.
Proof.
  intros c s s' x Heval. induction Heval; simpl; intros Hna.
  - reflexivity.
  - apply String.eqb_neq in Hna.
    rewrite t_update_neq; [reflexivity | congruence].
  - apply orb_false_iff in Hna. destruct Hna as [H₁ H₂].
    rewrite IHHeval1; [| assumption]. apply IHHeval2. assumption.
  - apply orb_false_iff in Hna. apply IHHeval. apply Hna.
  - apply orb_false_iff in Hna. apply IHHeval. apply Hna.
  - reflexivity.
  - rewrite IHHeval1; [| assumption]. apply IHHeval2. assumption.
Qed.
```],
  "fact_in_coq_preserves_X": linked(99)[```coq
Lemma fact_in_coq_preserves_X : ∀ s s',
  s =[ fact_in_coq ]=> s' → s X = s' X.
Proof.
  intros s s' H. eapply ceval_preserves_unassigned.
  - apply H.
  - reflexivity.
Qed.

Lemma noninterferent_fact_in_coq_LXP :
  noninterferent_com LXP fact_in_coq.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 noninterferent_fact_in_coq_LZP": body => [
=== 연습문제: 별 2개, 표준, 선택 (noninterferent\_fact\_in\_coq\_LZP) <secf-Noninterference-lab41>

#body
],
  "fact_in_coq_leaves_Z_eq_0": linked(100)[```coq
Lemma fact_in_coq_leaves_Z_eq_0 : ∀ s s',
  s =[ fact_in_coq ]=> s' → s' Z = 0.
Proof.
  unfold fact_in_coq. intros s s' H₀. invert H₀. invert H₅.
  apply while_ends_guard_false in H₆.
  simpl in H₆. rewrite negb_false_iff in H₆.
  rewrite Nat.eqb_eq in H₆. apply H₆.
Qed.

Lemma noninterferent_fact_in_coq_LZP :
  noninterferent_com LZP fact_in_coq.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  // 루프가 있는 Imp 프로그램을 위한 SME
  "sme_com": linked(101)[```coq
Check ceval : com → state → state → Prop.

Definition sme_com (L:label_map) (c:com) (s s':state) : Prop :=
  ∃ ps ss, split_state s L public =[ c ]=> ps ∧
    s =[ c ]=> ss ∧
    merge_states ps ss L = s'.
```],
  "연습문제 sme_com_YtoX": body => [
=== 연습문제: 별 2개, 표준 (sme\_com\_YtoX) <secf-Noninterference-lab43>

#body
],
  "sme_com_YtoX": linked(102)[```coq
Lemma sme_com_YtoX :
  sme_com LXP <{ X := Y }> (Y !-> 5) (X !-> 0; Y !-> 5).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "noninterferent_com_R": linked(103)[```coq
Definition noninterferent_com_R (R:com→state→state→Prop) L c :=
  ∀ s₁ s₂ s₁' s₂',
  pub_equiv L s₁ s₂ →
  R c s₁ s₁' →
  R c s₂ s₂' →
  pub_equiv L s₁' s₂'.
```],
  "noninterferent_com_sme": linked(104)[```coq
Check ceval_deterministic : ∀ (c : com) (st st₁ st₂ : state),
    st =[ c ]=> st₁ →
    st =[ c ]=> st₂ →
    st₁ = st₂.

Theorem noninterferent_com_sme : ∀ L c,
  noninterferent_com_R (sme_com L) L c.
Proof.
  unfold noninterferent_com_R, sme_com.
  intros L c s₁ s₂ s₁' s₂' H [ps₁ [ss₁ [H1p [H1s H1m]]]]
                             [ps₂ [ss₂ [H2p [H2s H2m]]]].
  subst. rewrite pub_equiv_split_iff in H. unfold pub_equiv_split in H.
  apply functional_extensionality in H. rewrite H in H1p.
  rewrite (ceval_deterministic _ _ _ _ H1p H2p).
  apply pub_equiv_merge_states.
Qed.
```],
  "somewhat_transparent_sme_com": linked(105)[```coq
Theorem somewhat_transparent_sme_com : ∀ L c,
  noninterferent_com L c →
  (∀ s s', (sme_com L) c s s' → s =[ c ]=> s').
Proof.
  unfold noninterferent_com, sme_com.
  intros L c Hni s s' [ps [ss [Hp [Hs Hm]]]]. subst s'.
    assert(H:pub_equiv L s (split_state s L public)).
    { apply pub_equiv_sym. apply pub_equiv_split_state. }
    specialize (Hni s (split_state s L public) ss ps H Hs Hp).
    apply pub_equiv_sym in Hni. apply merge_state_pub_equiv in Hni.
    rewrite Hni. apply Hs.
Qed.
```],
  "루프가 있는 Imp 프로그램을 위한 SME 1": ```coq
Definition noninterferent_com L c := ∀ s₁ s₂ s₁' s₂',
  pub_equiv L s₁ s₂ →
  s₁ =[ c ]=> s₁' →
  s₂ =[ c ]=> s₂' →
  pub_equiv L s₁' s₂'.
```,
  "termination_leak": linked(106)[```coq
Definition termination_leak : com :=
  <{ if Y = 0                    (* Y는 비밀 변수 *)
     then while true do skip end (* Y = 0이면 영원히 실행 *)
     else skip                   (* Y <> 0이면 즉시 종료 *)
     end }>.
```],
  "루프가 있는 Imp 프로그램을 위한 SME 2": [
Imp 장의 숙제 연습문제였던 보조정리를 사용합니다.
],
  "tini_secure_termination_leak": linked(107)[```coq
Check loop_never_stops : ∀ st st',
  ~(st =[ loop ]=> st').

Definition tini_secure_termination_leak :
  noninterferent_com LXP termination_leak.
Proof.
  unfold noninterferent_com, termination_leak, pub_equiv.
  intros s₁ s₂ s₁' s₂' H H₁ H₂ x Hx. apply LXP_public in Hx.
  subst. specialize (H X LXPX).
  invert H₁.
  + apply loop_never_stops in H₈. contradiction.
  + invert H₈. invert H₂.
    × apply loop_never_stops in H₈. contradiction.
    × invert H₈. assumption.
Qed.
```],
  // 종료 민감 비간섭성
  "tsni_com_R": linked(108)[```coq
Definition tsni_com_R (R:com→state→state→Prop) L c :=
  ∀ s₁ s₂ s₁',
  R c s₁ s₁' →
  pub_equiv L s₁ s₂ →
  (∃ s₂', R c s₂ s₂' ∧ pub_equiv L s₁' s₂').
```],
  "연습문제 tsni_incX": body => [
=== 연습문제: 별 2개, 표준 (tsni\_incX) <secf-Noninterference-lab45>

#body
],
  "tsni_incX": linked(109)[```coq
Lemma tsni_incX : tsni_com_R ceval LXP <{ X := X + 1 }>.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```],
  "tsni_insecure_termination_leak": linked(110)[```coq
Definition tsni_insecure_termination_leak :
  ¬tsni_com_R ceval LXP termination_leak.
Proof.
  unfold tsni_com_R, termination_leak.
  intros Hc.
  specialize (Hc (X !-> 0 ; Y !-> 1) (X !-> 0 ; Y !-> 0)
                 (X !-> 0 ; Y !-> 1)).
  assert (HH : (X !-> 0; Y !-> 1) =[ termination_leak ]=>
               (X !-> 0; Y !-> 1)).
  { clear. unfold termination_leak. apply E_IfFalse.
    - reflexivity.
    - apply E_Skip. }
  specialize (Hc HH). clear HH.
  assert (H: ∀ x, LXP x = public →
                       (X !-> 0; Y !-> 1) x = (X !-> 0; Y !-> 0) x).
  { clear Hc. intros x H. apply LXP_public in H. subst. reflexivity. }
  specialize (Hc H). clear H.
  destruct Hc as [s₂' [Hc _]].
  invert Hc.
  - apply loop_never_stops in H₅. contradiction.
  - simpl in H₄. discriminate.
Qed.
```],
  "종료 민감 비간섭성 1": [
더 일반적으로, TSNI가 TINI(noninterferent\_com)보다 엄격히 더 강하다는 것을 증명할 수 있습니다.
],
  "tsni_noninterferent": linked(111)[```coq
Lemma tsni_noninterferent : ∀ L c,
  tsni_com_R ceval L c →
  noninterferent_com_R ceval L c.
Proof.
  unfold noninterferent_com_R, tsni_com_R.
  intros L c Htsni s₁ s₂ s₁' s₂' Hequiv H₁ H₂.
  specialize (Htsni s₁ s₂ s₁' H₁ Hequiv).
  destruct Htsni as [s₂'' [H₂' Hequiv']].
  rewrite (ceval_deterministic _ _ _ _ H₂ H₂').
  apply Hequiv'.
Qed.
```],
  "noninterferent_not_tsni": linked(112)[```coq
Lemma noninterferent_not_tsni :
  ¬ (∀ L c, noninterferent_com_R ceval L c →
                 tsni_com_R ceval L c).
Proof.
  intros H. apply tsni_insecure_termination_leak.
  apply H. apply tini_secure_termination_leak.
Qed.
```],
  "terminating_noninterferent_tsni": linked(113)[```coq
Lemma terminating_noninterferent_tsni: ∀ L c,
  (∀ s, ∃ s', s =[ c ]=> s') →
  noninterferent_com_R ceval L c →
  tsni_com_R ceval L c.
Proof.
  unfold noninterferent_com_R, tsni_com_R.
  intros L c Hterminating Hni s₁ s₂ s₁' H Eq.
  destruct (Hterminating s₂) as [s₂' H'].
  ∃ s₂'; split; [assumption|].
  apply Hni with (s₁ := s₁) (s₂ := s₂); assumption.
Qed.
```],
  "subtract_slowly_terminates": linked(114)[```coq
Lemma subtract_slowly_terminates : ∀ s,
  ∃ s', s =[ subtract_slowly ]=> s'.
Proof.
  unfold subtract_slowly. intros s. remember (s X) as n eqn:Hn.
  generalize dependent s. induction n as [| n IH]; intros s Hn.
  - ∃ s. apply E_WhileFalse. simpl. rewrite <- Hn. reflexivity.
  - assert (Hn'' : n = (X !-> s X - 1; Z !-> s Z - 1; s) X).
    { rewrite t_update_eq. lia. }
    destruct (IH _ Hn'') as [s' Hs'].
    ∃ s'. eapply E_WhileTrue with (st' := (X !-> s X - 1; Z !-> s Z - 1; s)).
    + simpl. rewrite <- Hn. reflexivity.
    + unfold subtract_slowly_body. eapply E_Seq.
      × eapply E_Asgn. reflexivity.
      × eapply E_Asgn. reflexivity.
    + apply Hs'.
Qed.

Definition tsni_secure_subtract_slowly :
  tsni_com_R ceval LXP subtract_slowly.
Proof.
  apply terminating_noninterferent_tsni.
  - apply subtract_slowly_terminates.
  - apply noninterferent_subtract_slowly_LXP.
Qed.
```],
  "tsni_transparent_sme_com": linked(115)[```coq
Theorem tsni_transparent_sme_com : ∀ L c,
  tsni_com_R ceval L c →
  (∀ s s', s =[ c ]=> s' ↔ (sme_com L) c s s').
Proof.
  unfold tsni_com_R, sme_com.
  intros L c Hni s s'.
  assert(HH:pub_equiv L s (split_state s L public)).
    { apply pub_equiv_sym. apply pub_equiv_split_state. }
  split.
  - intros H. specialize (Hni s (split_state s L public) s' H HH).
    destruct Hni as [s'' [Heval Hequiv]].
    ∃ s''. ∃ s'. split.
    + assumption.
    + split.
      × assumption.
      × apply merge_state_pub_equiv. apply pub_equiv_sym. assumption.
  - intros [ps [ss [Hp [Hs Hm]]]]. subst s'.
    specialize (Hni s (split_state s L public) ss Hs HH).
    destruct Hni as [s' [Hp' Hni]].
    rewrite (ceval_deterministic _ _ _ _ Hp Hp').
    apply pub_equiv_sym in Hni. apply merge_state_pub_equiv in Hni.
    rewrite Hni. apply Hs.
Qed.
```],
  // 선택 사항: SME가 TSNI를 강제하지 못함을 보이는 반례
  "counter": linked(116)[```coq
Section TSNICOUNTER.

Definition counter : com := <{ while (Y = 1) do skip end; X := 1 }>.

Definition s₁: state := X !-> 0; Y !-> 0; empty_st.
Definition s₂: state := X !-> 0; Y !-> 1; empty_st.
Definition s₁': state := X !-> 1; s₁.

Lemma counter_s1_terminates_s₁': s₁ =[ counter ]=> s₁'.
Proof.
  unfold counter, s₁. eapply E_Seq.
  - eapply E_WhileFalse. simpl. reflexivity.
  - eapply E_Asgn. simpl. reflexivity.
Qed.

Lemma counter_s2_loops : ∀ s₂',
  ¬ (s₂ =[ counter ]=> s₂').
Proof.
  unfold counter. intros s₂' Hcontra.

  assert (NSTOP: ∀ s s', s Y = 1 →
                         s =[ while Y = 1 do skip end ]=> s' →
                         False).
  { clear. intros.
    remember <{ while Y = 1 do skip end }> as loopdef
             eqn:Heqloopdef.
    generalize dependent H.
    induction H₀; try (discriminate Heqloopdef).
    (* E_WhileFalse *)
    - intros HY.
      injection Heqloopdef as H₀ H₁. subst.
      simpl in H. rewrite HY in H. discriminate H.
    (* E_WhileTrue *)
    - intros HY.
      injection Heqloopdef as H₀ H₁. subst.
      inversion H0_; subst. eapply IHceval2; eauto. }

  inversion Hcontra; subst. eapply NSTOP in H₁; auto.
Qed.

Lemma initial_pub_equiv: pub_equiv LXP s₁ s₂.
Proof.
  unfold s₁, s₂, pub_equiv. intros.
  eapply LXP_public in H. subst.
  repeat rewrite t_update_eq. reflexivity.
Qed.

Lemma not_tsni_counter :
  ¬ (tsni_com_R ceval LXP counter).
Proof.
  intros Htsni. unfold tsni_com_R in Htsni.
  specialize (Htsni _ _ _ counter_s1_terminates_s₁' initial_pub_equiv).
  destruct Htsni as [s₂' [D _]].
  eapply counter_s2_loops. eassumption.
Qed.

Lemma sme_counter_s1_terminates_s₁' : sme_com LXP counter s₁ s₁'.
Proof.
  unfold sme_com, counter.
  ∃ s₁', s₁'.
  split; [|split].
  - assert (Hsplit: split_state s₁ LXP public = s₁).
    { apply functional_extensionality. intros x.
      destruct (LXP x) eqn:Hx.
      - apply split_state_public_id. assumption.
      - (* x는 비밀이고, s1은 모든 비밀 변수에서 0입니다 *)
        rewrite split_state_secret_zero; try assumption.
        unfold s₁. symmetry.
        destruct (String.eqb_spec X x).
        + subst. apply t_update_eq.
        + rewrite t_update_neq; try assumption.
          destruct (String.eqb_spec Y x).
          × subst. apply t_update_eq.
          × rewrite t_update_neq; try assumption. apply t_apply_empty. }
    rewrite Hsplit. eapply counter_s1_terminates_s₁'.
  - eapply counter_s1_terminates_s₁'.
  - eapply functional_extensionality. intros x.
    unfold merge_states, LXP.
    destruct ((X !-> public; __ !-> secret) x); reflexivity.
Qed.

Lemma sme_counter_s2_loops: ∀ s₂',
  ¬ (sme_com LXP counter s₂ s₂').
Proof.
  unfold not, sme_com. intros s₂' H.
  destruct H as [ps [ss [A [B C]]]].
  eapply counter_s2_loops. eassumption.
Qed.

Lemma not_tsni_sme_com :
  ¬ (tsni_com_R (sme_com LXP) LXP counter).
Proof.
  intros Htsni. unfold tsni_com_R in Htsni.
  specialize (Htsni _ _ _ sme_counter_s1_terminates_s₁' initial_pub_equiv).
  destruct Htsni as [s₂' [D _]].
  eapply sme_counter_s2_loops. eassumption.
Qed.

End TSNICOUNTER.

(* 2026-08-24 10:13 *)
```],
  // Lean 판에 처음에 없던 장으로 가는 링크 (Lean 판은 그 장이 들어오기 전까지 글자만 씁니다)
  "링크 secf-StaticIFC": body => link(<secf-StaticIFC>, body),
)

#noninterference(..side(ids, parts))

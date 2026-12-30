// Rules: 항 구성 요소에 대한 추론 규칙: 이 판의 몫. 본문은 /common/slf/rules.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/slf/rules.typ": rules
#show: chapter
#let linked = link-table(read("rules.links.tsv"))

#let ids = (
  "Rules": <slf-Rules>,
  "첫 번째 훑어보기": <slf-Rules-lab196>,
  "항 생성자에 대한 규칙": <slf-Rules-lab197>,
  "순차": <slf-Rules-lab198>,
  "let 바인딩": <slf-Rules-lab200>,
  "조건문": <slf-Rules-lab201>,
  "값": <slf-Rules-lab203>,
  "함수 정의": <slf-Rules-lab207>,
  "함수 호출": <slf-Rules-lab208>,
  "기본 산술 연산": <slf-Rules-lab209>,
  "덧셈": <slf-Rules-lab210>,
  "나눗셈": <slf-Rules-lab211>,
  "난수 생성": <slf-Rules-lab212>,
  "힙을 조작하는 기본 연산": <slf-Rules-lab214>,
  "할당": <slf-Rules-lab215>,
  "해제": <slf-Rules-lab216>,
  "읽기": <slf-Rules-lab218>,
  "쓰기": <slf-Rules-lab219>,
  "추론 규칙을 사용한 프로그램 검증": <slf-Rules-lab221>,
  "incr의 증명": <slf-Rules-lab222>,
  "succ_using_incr의 증명": <slf-Rules-lab223>,
  "더 자세히": <slf-Rules-lab225>,
  "의미가 같은 항에 대한 삼중쌍": <slf-Rules-lab226>,
  "let-프레임 결합 규칙": <slf-Rules-lab231>,
  "선택 사항": <slf-Rules-lab233>,
  "순수 사전 조건을 위한 또 다른 명세 스타일": <slf-Rules-lab234>,
  "결과 값을 위한 또 다른 명세 스타일": <slf-Rules-lab236>,
  "factorec의 증명": <slf-Rules-lab237>,
  "역사적 배경": <slf-Rules-lab239>,
  "Hprop": <slf-Hprop>,
  "Basic": <slf-Basic>,
)

#let parts = (
  // Rules
  "Rules 1": linked(1)[```coq
Set Implicit Arguments.

From SLF Require Export LibSepReference.
From SLF Require Basic.

Implicit Types n : int.
Implicit Types t : trm.
Implicit Types r v : val.
Implicit Types p : loc.
Implicit Types H : hprop.
Implicit Types Q : val→hprop.
```],
  // 첫 번째 훑어보기
  "triple": ```coq
Definition triple (t:trm) (H:hprop) (Q:val→hprop) : Prop :=
  ∀ s, H s → eval s t Q.
```,
  // 항 생성자에 대한 규칙
  // 순차
  "triple_seq": linked(2)[```coq
Lemma triple_seq : ∀ t₁ t₂ H Q H₁,
  triple t₁ H (fun _ ⇒ H₁) →
  triple t₂ H₁ Q →
  triple (trm_seq t₁ t₂) H Q.
```],
  "연습문제 triple_seq": body => [
===== 연습문제: 별 2개, 표준, 특히 유용 (triple\_seq) <slf-Rules-lab199>

#body
],
  "순차 1": ```coq
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```,
  // let 바인딩
  "triple_let": linked(3)[```coq
Lemma triple_let : ∀ x t₁ t₂ Q₁ H Q,
  triple t₁ H Q₁ →
  (∀ v₁, triple (subst x v₁ t₂) (Q₁ v₁) Q) →
  triple (trm_let x t₁ t₂) H Q.
Proof using. introv M₁ M₂ Hs. applys* eval_let. Qed.
```],
  // 조건문
  "triple_if_case": linked(4)[```coq
Lemma triple_if_case : ∀ b t₁ t₂ H Q,
  (b = true → triple t₁ H Q) →
  (b = false → triple t₂ H Q) →
  triple (trm_if (val_bool b) t₁ t₂) H Q.
```],
  "연습문제 triple_if_case": body => [
===== 연습문제: 별 2개, 표준, 특히 유용 (triple\_if\_case) <slf-Rules-lab202>

#body
],
  "조건문 1": ```coq
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```,
  "triple_if": linked(5)[```coq
Lemma triple_if : ∀ (b:bool) t₁ t₂ H Q,
  triple (if b then t₁ else t₂) H Q →
  triple (trm_if b t₁ t₂) H Q.
Proof using. introv M Hs. applys* eval_if. Qed.
```],
  // 값
  "triple_val": linked(6)[```coq
Lemma triple_val : ∀ v H Q,
  H ==> Q v →
  triple (trm_val v) H Q.
Proof using. introv M Hs. applys* eval_val. Qed.
```],
  "연습문제 triple_val_minimal": body => [
===== 연습문제: 별 1개, 표준, 특히 유용 (triple\_val\_minimal) <slf-Rules-lab204>

#body
],
  "triple_val_minimal": linked(7)[```coq
Lemma triple_val_minimal : ∀ v,
  triple (trm_val v) \[] (fun r ⇒ \[r = v]).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 triple_val'": body => [
===== 연습문제: 별 2개, 표준, 특히 유용 (triple\_val') <slf-Rules-lab205>

#body
],
  "triple_val'": linked(8)[```coq
Lemma triple_val' : ∀ v H Q,
  H ==> Q v →
  triple (trm_val v) H Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 triple_let_val": body => [
===== 연습문제: 별 4개, 표준, 특히 유용 (triple\_let\_val) <slf-Rules-lab206>

#body
],
  "triple_let_val": [
```coq
Lemma triple_let_val : ∀ x v₁ t₂ H Q,
  ... →
  triple (trm_let x v₁ t₂) H Q.
```

```coq
(* 여기를 채우세요 *)
☐
```
],
  // 함수 정의
  "함수 정의 1": ```
---------------------------------------------------
{\[]} (trm_fun x t₁) {fun r => \[r = val_fun x t₁]}
```,
  "triple_fun": linked(9)[```coq
Lemma triple_fun : ∀ x t₁ H Q,
  H ==> Q (val_fun x t₁) →
  triple (trm_fun x t₁) H Q.
Proof using. introv M Hs. applys* eval_fun. Qed.
```],
  "triple_fix": linked(10)[```coq
Lemma triple_fix : ∀ f x t₁ H Q,
  H ==> Q (val_fix f x t₁) →
  triple (trm_fix f x t₁) H Q.
Proof using. introv M Hs. applys* eval_fix. Qed.
```],
  // 함수 호출
  "함수 호출 1": ```
v₁ = val_fun x t₁     {H} (subst x v₂ t₁) {Q}
---------------------------------------------
           {H} (trm_app v₁ v₂) {Q}
```,
  "triple_app_fun": linked(11)[```coq
Lemma triple_app_fun : ∀ x v₁ v₂ t₁ H Q,
  v₁ = val_fun x t₁ →
  triple (subst x v₂ t₁) H Q →
  triple (trm_app v₁ v₂) H Q.
Proof using. introv E M Hs. applys* eval_app_fun. Qed.
```],
  "triple_app_fix": linked(12)[```coq
Lemma triple_app_fix : ∀ v₁ v₂ f x t₁ H Q,
  v₁ = val_fix f x t₁ →
  triple (subst x v₂ (subst f v₁ t₁)) H Q →
  triple (trm_app v₁ v₂) H Q.
Proof using. introv E M Hs. applys* eval_app_fix. Qed.
```],
  // 기본 산술 연산
  // 덧셈
  "덧셈 1": [
`val_add` `n₁` `n₂` 형태의 항을 생각해 봅시다. 강제 변환 `val_int`를 펼치면 이 항은 `trm_app` `(trm_app` `(trm_val` `val_add)` `(val_int` `n₁))` `(val_int` `n₂)`를 줄여 쓴 것입니다.
],
  "eval_add": linked(13)[```coq
Parameter eval_add : ∀ s n₁ n₂ Q,
  Q (val_int (n₁ + n₂)) s →
  eval s (val_add (val_int n₁) (val_int n₂)) Q.
```],
  "triple_add": linked(14)[```coq
Lemma triple_add : ∀ n₁ n₂,
  triple (val_add n₁ n₂)
    \[]
    (fun r ⇒ \[r = val_int (n₁ + n₂)]).
Proof using.
  introv Hs. applys* eval_add. lets ->: hempty_inv Hs.
  applys hpure_intro. auto.
Qed.
```],
  "triple_add'": linked(15)[```coq
Lemma triple_add' : ∀ H Q n₁ n₂,
  H ==> Q (val_int (n₁ + n₂)) →
  triple (val_add n₁ n₂) H Q.
Proof using.
  introv M. applys triple_conseq_frame.
  { applys triple_add. }
  { xsimpl. }
  { xpull. intros ? →. auto. }
Qed.
```],
  // 나눗셈
  "eval_div": linked(16)[```coq
Parameter eval_div : ∀ s n₁ n₂ Q,
  n₂ ≠ 0 →
  Q (val_int (Z.quot n₁ n₂)) s →
  eval s (val_div (val_int n₁) (val_int n₂)) Q.

Lemma triple_div : ∀ n₁ n₂,
  n₂ ≠ 0 →
  triple (val_div n₁ n₂)
    \[]
    (fun r ⇒ \[r = val_int (Z.quot n₁ n₂)]).
Proof using.
  introv Hn₂ Hs. applys* eval_div. lets ->: hempty_inv Hs.
  applys hpure_intro. auto.
Qed.
```],
  // 난수 생성
  "eval_rand": linked(17)[```coq
Parameter eval_rand : ∀ s n Q,
  n > 0 →
  (∀ n₁, 0 ≤ n₁ < n → Q n₁ s) →
  eval s (val_rand (val_int n)) Q.
```],
  "연습문제 triple_rand": body => [
===== 연습문제: 별 2개, 표준, 특히 유용 (triple\_rand) <slf-Rules-lab213>

#body
],
  "triple_rand": linked(18)[```coq
Lemma triple_rand : ∀ n,
  n > 0 →
  triple (val_rand n)
    \[]
    (fun r ⇒ \[∃ n₁, r = val_int n₁ ∧ 0 ≤ n₁ < n]).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 힙을 조작하는 기본 연산
  // 할당
  "triple_ref": linked(19)[```coq
Lemma triple_ref : ∀ v,
  triple (val_ref v)
    \[]
    (fun r ⇒ \∃ p, \[r = val_loc p] \* p ~~> v).
Proof using.
  intros. intros s₁ K. applys eval_ref. intros p D.
  lets ->: hempty_inv K. rewrite Fmap.update_empty.
  applys hexists_intro p. rewrite hstar_hpure_l. split*.
  applys hsingle_intro.
Qed.
```],
  "triple_ref'": linked(20)[```coq
Lemma triple_ref' : ∀ v,
  triple (val_ref v)
    \[]
    (funloc p ⇒ p ~~> v).
Proof using. apply triple_ref. Qed.
```],
  // 해제
  "연습문제 triple_free'": body => [
===== 연습문제: 별 2개, 표준, 특히 유용 (triple\_free') <slf-Rules-lab217>

#body
],
  "triple_free'": linked(21)[```coq
Lemma triple_free' : ∀ p v,
  triple (val_free (val_loc p))
    (p ~~> v)
    (fun r ⇒ \[r = val_unit]).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "triple_free": linked(22)[```coq
Lemma triple_free : ∀ p v,
  triple (val_free (val_loc p))
    (p ~~> v)
    (fun _ ⇒ \[]).
Proof using. intros. applys triple_conseq triple_free'; xsimpl*. Qed.
```],
  // 읽기
  "triple_get": linked(23)[```coq
Lemma triple_get : ∀ v p,
  triple (val_get p)
    (p ~~> v)
    (fun r ⇒ \[r = v] \* (p ~~> v)).
Proof using.
  intros. intros s K. lets ->: hsingle_inv K. applys eval_get.
  { applys* Fmap.indom_single. }
  { rewrite hstar_hpure_l. split*. rewrite* Fmap.read_single. }
Qed.
```],
  // 쓰기
  "연습문제 triple_set": body => [
===== 연습문제: 별 2개, 표준, 특히 유용 (triple\_set) <slf-Rules-lab220>

#body
],
  "triple_set": linked(24)[```coq
Lemma triple_set : ∀ w p v,
  triple (val_set (val_loc p) v)
    (p ~~> w)
    (fun r ⇒ \[r = val_unit] \* (p ~~> v)).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 추론 규칙을 사용한 프로그램 검증
  "추론 규칙을 사용한 프로그램 검증 1": linked(25)[```coq
Module ExamplePrograms.
Export ProgramSyntax.
```],
  // incr의 증명
  "incr": linked(26)[```coq
Definition incr : val :=
  val_fun "p" (
    trm_let "n" (trm_app val_get (trm_var "p")) (
    trm_let "m" (trm_app (trm_app val_add
                             (trm_var "n")) (val_int 1)) (
    trm_app (trm_app val_set (trm_var "p")) (trm_var "m")))).
```],
  "incr'": linked(27)[```coq
Definition incr' : val :=
  <{ fun 'p ⇒
       let 'n = ! 'p in
       let 'm = 'n + 1 in
       'p := 'm }>.
```],
  "incr_eq_incr'": linked(28)[```coq
Lemma incr_eq_incr' :
  incr = incr'.
Proof using. reflexivity. Qed.
```],
  "triple_incr": linked(29)[```coq
Lemma triple_incr : ∀ (p:loc) (n:int),
  triple (trm_app incr p)
    (p ~~> n)
    (fun _ ⇒ p ~~> (n+1)).
```],
  "incr의 증명 1": [
증명 스크립트를 한 단계씩 실행하면 Rocq 존재 변수, 이른바 "evar"가 들어 있는 중간 증명 의무들이 표시됩니다. 존재 변수의 이름에는 "?x"처럼 물음표가 앞에 붙습니다. 이런 자리표시자는 보통 `applys`(내부적으로 `eapply`를 호출합니다)가 도입하며, 대개 하위 목표를 풀 때 인스턴스화됩니다.
],
  "incr의 증명 2": ```coq
Proof using.
```,
  "incr의 증명 3": linked(30)[```coq
  intros. applys triple_app_fun.
```],
  "incr의 증명 4": ```coq
  { reflexivity. }
```,
  "incr의 증명 5": ```coq
  simpl.
```,
  "incr의 증명 6": [
`let` `n` `=` `..`에 대해 추론합니다. 이때 `!p`의 사후 조건을 나타내는 존재 변수 `?Q₁`이 도입된다는 점을 눈여겨보세요.
],
  "incr의 증명 7": linked(31)[```coq
  applys triple_let.
```],
  "incr의 증명 8": linked(32)[```coq
  { apply triple_get. }
```],
  "incr의 증명 9": ```coq
  intros n'.
```,
  "incr의 증명 10": ```coq
  simpl.
```,
  "incr의 증명 11": linked(33)[```coq
  apply triple_hpure. intros →.
```],
  "incr의 증명 12": [
`let` `m` `=` `..`에 대해 추론합니다. 또 다른 존재 변수 `?Q₁`이 도입되는 것을 눈여겨보세요.
],
  "incr의 증명 13": linked(34)[```coq
  applys triple_let.
```],
  "incr의 증명 14": linked(35)[```coq
  { applys triple_conseq_frame.
```],
  "incr의 증명 15": linked(36)[```coq
    { applys triple_add. }
    { xsimpl. }
    { xsimpl. } }
```],
  "incr의 증명 16": ```coq
  intros m'. simpl.
```,
  "incr의 증명 17": linked(37)[```coq
  apply triple_hpure. intros →.
```],
  "incr의 증명 18": linked(38)[```coq
  applys triple_conseq_frame.
    { applys triple_set. }
    { xsimpl. }
    { xsimpl. }
Qed.
```],
  // succ_using_incr의 증명
  "succ_using_incr": linked(39)[```coq
Definition succ_using_incr : val :=
  <{ fun 'n ⇒
       let 'r = val_ref 'n in
       incr 'r;
       let 'x = ! 'r in
       val_free 'r;
       'x }>.
```],
  "triple_succ_using_incr": linked(40)[```coq
Lemma triple_succ_using_incr : ∀ (n:int),
  triple (trm_app succ_using_incr n)
    \[]
    (fun v ⇒ \[v = val_int (n+1)]).
```],
  "연습문제 triple_succ_using_incr": body => [
===== 연습문제: 별 4개, 표준, 특히 유용 (triple\_succ\_using\_incr) <slf-Rules-lab224>

#body
],
  "succ_using_incr의 증명 1": ```coq
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```,
  "succ_using_incr의 증명 2": linked(41)[```coq
End ExamplePrograms.
```],
  // 더 자세히
  // 의미가 같은 항에 대한 삼중쌍
  "의미가 같은 항에 대한 삼중쌍 1": linked(42)[```coq
Module ProofsSameSemantics.
```],
  "eval_like": linked(43)[```coq
Definition eval_like (t₁ t₂:trm) : Prop :=
  ∀ s Q, eval s t₁ Q → eval s t₂ Q.
```],
  "연습문제 eval_like_eta_expansion": body => [
==== 연습문제: 별 1개, 표준, 특히 유용 (eval\_like\_eta\_expansion) <slf-Rules-lab227>

#body
],
  "triple_eval_like": linked(44)[```coq
Lemma triple_eval_like : ∀ t₁ t₂ H Q,
  eval_like t₁ t₂ →
  triple t₁ H Q →
  triple t₂ H Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "eval_like_eta_reduction": linked(45)[```coq
Lemma eval_like_eta_reduction : ∀ (t:trm) (x:var),
  eval_like t (trm_let x t x).
Proof using.
  introv R. applys eval_let R.
  simpl. rewrite var_eq_spec. case_if.
  introv Hv. applys eval_val Hv.
Qed.
```],
  "연습문제 eval_like_eta_expansion 2": body => [
==== 연습문제: 별 4개, 표준, 선택 (eval\_like\_eta\_expansion) <slf-Rules-lab228>

#body
],
  "eval_like_eta_expansion": linked(46)[```coq
Lemma eval_like_eta_expansion : ∀ (t:trm) (x:var),
  eval_like (trm_let x t x) t.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 eta_same_triples": body => [
==== 연습문제: 별 2개, 표준, 특히 유용 (eta\_same\_triples) <slf-Rules-lab229>

#body
],
  "eta_same_triples": linked(47)[```coq
Lemma eta_same_triples : ∀ (t:trm) (x:var) H Q,
   triple t H Q ↔ triple (trm_let x t x) H Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "의미가 같은 항에 대한 삼중쌍 2": linked(48)[```coq
Lemma triple_app_fun : ∀ x v₁ v₂ t₁ H Q,
  v₁ = val_fun x t₁ →
  triple (subst x v₂ t₁) H Q →
  triple (trm_app v₁ v₂) H Q.
Proof using.
  introv E M₁. applys triple_eval_like M₁.
  introv R. applys eval_app_fun E R.
Qed.
```],
  "연습문제 triple_trm_seq_assoc": body => [
==== 연습문제: 별 3개, 표준, 선택 (triple\_trm\_seq\_assoc) <slf-Rules-lab230>

#body
],
  "triple_trm_seq_assoc": linked(49)[```coq
Lemma triple_trm_seq_assoc : ∀ t₁ t₂ t₃ H Q,
  triple (trm_seq (trm_seq t₁ t₂) t₃) H Q →
  triple (trm_seq t₁ (trm_seq t₂ t₃)) H Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "의미가 같은 항에 대한 삼중쌍 3": linked(50)[```coq
End ProofsSameSemantics.
```],
  // let-프레임 결합 규칙
  "let-프레임 결합 규칙 1": linked(51)[```coq
Module LetFrame.
```],
  "let-프레임 결합 규칙 2": linked(52)[```coq
Parameter triple_let : ∀ x t₁ t₂ Q₁ H Q,
  triple t₁ H Q₁ →
  (∀ v₁, triple (subst x v₁ t₂) (Q₁ v₁) Q) →
  triple (trm_let x t₁ t₂) H Q.
```],
  "triple_let_frame": linked(53)[```coq
Lemma triple_let_frame : ∀ x t₁ t₂ Q₁ H H₁ H₂ Q,
  triple t₁ H₁ Q₁ →
  H ==> H₁ \* H₂ →
  (∀ v₁, triple (subst x v₁ t₂) (Q₁ v₁ \* H₂) Q) →
  triple (trm_let x t₁ t₂) H Q.
```],
  "연습문제 triple_let_frame": body => [
==== 연습문제: 별 3개, 표준, 특히 유용 (triple\_let\_frame) <slf-Rules-lab232>

#body
],
  "let-프레임 결합 규칙 3": ```coq
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```,
  "let-프레임 결합 규칙 4": linked(54)[```coq
End LetFrame.
```],
  // 선택 사항
  // 순수 사전 조건을 위한 또 다른 명세 스타일
  "순수 사전 조건을 위한 또 다른 명세 스타일 1": linked(55)[```coq
Module DivSpec.
```],
  "triple_div": linked(56)[```coq
Parameter triple_div : ∀ n₁ n₂,
  n₂ ≠ 0 →
  triple (val_div n₁ n₂)
    \[]
    (fun r ⇒ \[r = val_int (Z.quot n₁ n₂)]).
```],
  "triple_div'": linked(57)[```coq
Parameter triple_div' : ∀ n₁ n₂,
  triple (val_div n₁ n₂)
    \[n₂ ≠ 0]
    (fun r ⇒ \[r = val_int (Z.quot n₁ n₂)]).
```],
  "triple_div'_from_triple_div": linked(58)[```coq
Lemma triple_div'_from_triple_div : ∀ n₁ n₂,
  triple (val_div n₁ n₂)
    \[n₂ ≠ 0]
    (fun r ⇒ \[r = val_int (Z.quot n₁ n₂)]).
Proof using.
  intros. applys triple_hpure'. applys triple_div.
Qed.
```],
  "연습문제 triple_div_from_triple_div'": body => [
==== 연습문제: 별 2개, 표준, 특히 유용 (triple\_div\_from\_triple\_div') <slf-Rules-lab235>

#body
],
  "triple_div_from_triple_div'": linked(59)[```coq
Lemma triple_div_from_triple_div' : ∀ n₁ n₂,
  n₂ ≠ 0 →
  triple (val_div n₁ n₂)
    \[]
    (fun r ⇒ \[r = val_int (Z.quot n₁ n₂)]).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "순수 사전 조건을 위한 또 다른 명세 스타일 2": linked(60)[```coq
End DivSpec.
```],
  // 결과 값을 위한 또 다른 명세 스타일
  "결과 값을 위한 또 다른 명세 스타일 1": linked(61)[```coq
Module MatchStyle.
```],
  "결과 값을 위한 또 다른 명세 스타일 2": linked(62)[```coq
Parameter triple_ref : ∀ v,
  triple (val_ref v)
    \[]
    (fun r ⇒ \∃ p, \[r = val_loc p] \* p ~~> v).
```],
  "결과 값을 위한 또 다른 명세 스타일 3": linked(63)[```coq
Parameter triple_ref' : ∀ v,
  triple (val_ref v)
    \[]
    (fun r ⇒ match r with
              | val_loc p ⇒ (p ~~> v)
              | _ ⇒ \[False]
              end).
```],
  "결과 값을 위한 또 다른 명세 스타일 4": linked(64)[```coq
End MatchStyle.
```],
  // factorec의 증명
  "factorec의 증명 1": linked(65)[```coq
Module ExamplePrograms2.
Export ProgramSyntax.
Import Basic.Facto.
```],
  "triple_hpure'": linked(66)[```coq
Parameter triple_hpure' : ∀ t (P:Prop) Q,
  (P → triple t \[] Q) →
  triple t \[P] Q.
```],
  "factorec": linked(67)[```coq
Definition factorec : val :=
  <{ fix 'f 'n ⇒
       let 'b = ('n ≤ 1) in
       if 'b
         then 1
         else let 'x = 'n - 1 in
              let 'y = 'f 'x in
              'n * 'y }>.
```],
  "연습문제 triple_factorec": body => [
===== 연습문제: 별 4개, 표준, 특히 유용 (triple\_factorec) <slf-Rules-lab238>

#body
],
  "factorec의 증명 2": [
함수 `factorec`을 검증하세요. 힌트: 재귀 함수에 대해 추론하려면 `triple_app_fix`를 활용하세요. `triple_hpure`의 따름정리인 `triple_hpure'`을 사용하세요. 관련된 기본 연산의 동작에 대해 추론하려면 `triple_le`, `triple_sub`, `triple_mul`을 활용하세요. 조건문에 대해 추론하려면 `applys` `triple_if.` `case_if` `as` `C.`를 활용하세요. 또는 `triple_if_case`를 사용한다면, 예를 들어 식 `isTrue` `(m` `≤` `1))` `=` `true`를 단순화하기 위해 택틱 `rew_bool_eq` `in` `*`를 사용해야 합니다.
],
  "triple_factorec": linked(68)[```coq
Lemma triple_factorec : ∀ n,
  n ≥ 0 →
  triple (factorec n)
    \[]
    (fun r ⇒ \[r = facto n]).
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "factorec의 증명 3": linked(69)[```coq
End ExamplePrograms2.
```],
  // 역사적 배경
  "역사적 배경 1": ```coq
(* 2026-08-24 10:09 *)
```,
  // Lean 판에 처음에 없던 장으로 가는 링크 (Lean 판은 그 장이 들어오기 전까지 글자만 씁니다)
  "링크 slf-Triples": body => link(<slf-Triples>, body),
  "링크 slf-Affine": body => link(<slf-Affine>, body),
  "링크 slf-Bib-Gordon-1989": body => link(<slf-Bib-Gordon-1989>, body),
  "링크 slf-Bib-Yu_2c_-Hamid_2c__and_Shao_2003": body => link(<slf-Bib-Yu_2c_-Hamid_2c__and_Shao_2003>, body),
  "링크 slf-Bib-Weber-2004": body => link(<slf-Bib-Weber-2004>, body),
  "링크 slf-Preface": body => link(<slf-Preface>, body),
)

#rules(..side(ids, parts))

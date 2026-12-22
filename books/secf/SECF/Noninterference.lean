import VersoManual
import SFVerso
import SECF.Noninterference.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Noninterference: 기밀성의 정의와 안전한 다중 실행" =>
%%%
tag := "Noninterference"
file := "Noninterference"
number := false
%%%

프로그래머는 비밀 데이터가 누출되지 않도록 자신이 개발하는 소프트웨어 안에서 정보가 어떻게 흐르는지 매우 주의해야 합니다. 예를 들어 수업 관리 시스템에서 학생이 다른 학생의 성적이나 비밀번호에 관한 정보를 얻을 수 있어서는 안 됩니다.

정보 흐름 제어는 이런 비밀 정보의 누출을 막으려는 것입니다. 그렇다면 프로그램이 비밀 입력에 관한 정보를 공개 출력으로 전혀 누출하지 않는다는 것을 어떻게 형식화할 수 있을까요?

먼저 기밀성을 어떻게 정의할지라는 이 질문을, 인자 두 개를 받는 Rocq 함수라는 아주 단순한 설정에서 살펴봅니다. 두 인자 중 하나는 공개 입력, 다른 하나는 비밀 입력이라고 부릅니다. 함수는 쌍을 반환하는데, 첫 번째 원소는 공개 출력이고 두 번째 원소는 비밀 출력입니다.

자연수를 다루는 다음 함수가 있다고 해 봅시다.

```coq (links := 1)
Definition secure_f (pi si : nat) : nat×nat := (pi+1, pi+si×2).
```

이 함수는 직관적으로 안전해 보입니다. 공개라고 가정한 첫 번째 출력 `pi+1`은 공개 입력 `pi`에만 의존하고 비밀 입력 `si`에는 의존하지 않기 때문입니다. 두 번째 출력 `pi+si*2`는 공개 입력과 비밀 입력 모두에 의존하지만, 이 두 번째 출력은 비밀이라고 가정하므로 괜찮습니다.

그래도 이 함수가 안전하다는 것을 수학적으로 어떻게 정의할 수 있을까요?

# 기밀성을 정의하려는 순진한 시도
%%%
tag := "Noninterference-lab7"
file := "Naive-attempt-at-defining-secrecy"
number := false
%%%

허수아비 삼아서만 쓸 순진한 보안 정의로, 함수 `f`의 모든 입력에 대해 공개 출력이 비밀 입력과 다르기만 하면 된다고 요구하는 정의를 생각해 볼 수 있습니다.

```coq (links := 2)
Definition broken_sec_def (f : nat → nat → nat×nat) :=
  ∀ pi si, fst (f pi si) ≠ si.
```

그런데 이 잘못된 정의는 위의 `secure_f`를 안전하지 않다고 거부합니다. 반례는 다음과 같습니다.

```coq (links := 3)
Example example_secure_f : secure_f 7 8 = (8,23).
Proof. reflexivity. Qed.

Lemma broken_sec_def_rejects_secure_f : ¬broken_sec_def secure_f.
Proof. intros Hc. apply (Hc 7 8). reflexivity. Qed.
```

이 (가짜) 반례에서는 공개 출력 `8`이 우연히 비밀 입력의 값 `8`과 같습니다. 하지만 공개 출력을 계산하는 데 비밀 입력은 전혀 쓰이지 않았습니다. 공개 출력은 그저 `7+1`로 계산되었고, 여기서 `7`은 _공개_ 입력입니다. 이 값이 비밀 입력과 같은 값이라는 사실은 우연일 뿐 정보 누출이 아닙니다.

더 나쁜 것은, 이 잘못된 보안 정의가 _안전하지 않은_ 함수를 허용한다는 점입니다. 예를 들어 공개 출력이 `si+1`인 다음 함수가 그렇습니다.

```coq (links := 4)
Definition insecure_f (pi si : nat) : nat×nat := (si+1, pi+si×2).
```

이 함수의 공개 출력은 비밀 입력과 _결코 같지 않지만_, 공격자는 `1`을 빼기만 하면 한쪽에서 다른 쪽을 쉽게 계산할 수 있습니다. 즉 비밀이 통째로 누출되는데도 잘못된 정의는 이 함수를 안전하다고 받아들입니다.

```coq (links := 5)
Lemma broken_sec_def_accepts_insecure_f : broken_sec_def insecure_f.
Proof.
  unfold broken_sec_def. intros pi si. induction si as [| si' IH].
  - simpl. intros contra. discriminate contra.
  - simpl in ×. intro Hc. injection Hc as Hc. apply IH. apply Hc.
Qed.
```

프로그램을 한 번 실행할 때 입력과 출력이 어떤 관계인지만 보고 안전한 정보 흐름을 정의하려던 이 순진한 시도는 완전히 실패했습니다. 사실 형식적 보안 연구 분야에서는 안전한 정보 흐름을 프로그램 실행 하나만 보고서는 정의할 _수 없다_는 것이 잘 알려져 있습니다.

# 순수 함수의 비간섭성
%%%
tag := "Noninterference-lab8"
file := "Noninterference-for-pure-functions"
number := false
%%%

안전한 정보 흐름을 올바르게 정의하는 가장 간단한 방법은 _비간섭성(noninterference)_ {anchorRef "Bib-Sabelfeld-and_Myers_2003"}[\[Sabelfeld and Myers 2003\]]이라는 성질입니다. 가장 표준적인 형태의 비간섭성은 프로그램 실행 _두 번_을 살펴봅니다. 즉 서로 다른 두 비밀 입력에 대해 공개 출력이 바뀌지 않아야 합니다.

```coq (links := 6)
Definition noninterferent {PI SI PO SO : Type} (f:PI→SI→PO×SO) :=
  ∀ (pi:PI) (si₁ si₂:SI), fst (f pi si₁) = fst (f pi si₂).
```

이 정의는 비밀 입력의 변화가 공개 출력을 바꾸지 못하게 하므로, 비밀 입력이 어떤 식으로든 공개 출력에 간섭하는 것을 막습니다. 동시에 비밀 입력이 비밀 출력에 영향을 주는 것, 그리고 공개 입력이 공개 출력과 비밀 출력 모두에 영향을 주는 것은 허용합니다.

```coq
     ┌───╮
     │ f │
pi ─>┼───┼─> po
     │╲  │
     │ ╲ │
     │  ╲│
si ─>┼───┼─> so
     └───╯
```

위 정의는 임의의 입력·출력 타입에 대해 비간섭성을 진술하므로, 앞의 예제 함수들을 살펴볼 때는 이 타입들을 `nat`으로 인스턴스화할 수 있습니다.

```coq (links := 7)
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
```

위의 `secure_f` 함수가 비간섭적이라는 것은 꽤 분명합니다. 공개 출력을 계산하는 식 `pi+1`이 구문상 비밀 입력을 전혀 언급하지 않기 때문입니다. 하지만 비간섭성은 (구문적 성질이 아니라) 의미적 성질이므로, 공개 출력을 계산하는 식이 구문상 비밀 입력을 언급하더라도 함수가 여전히 비간섭적일 수 있습니다. 첫 번째 예는 다음과 같습니다.

```coq (links := 8)
Definition less_obvious_f₁ (pi si : nat) : nat×nat := (si × 0, pi+si).
```

이 새 함수는 비간섭적입니다. 공개 출력이 상수 `0`이므로, 구문상 `si`를 언급하더라도 `si`에 의존할 수 없습니다.

```coq (links := 9)
Lemma noninterferent_less_obvious_f₁ : noninterferent less_obvious_f₁.
Proof.
  unfold noninterferent, less_obvious_f₁. intros pi si₁ si₂. simpl.
  rewrite <- mult_n_O. rewrite <- mult_n_O. reflexivity.
Qed.
```

구문만 봐서는 분명하지 않지만 비간섭적인 함수의 예를 하나 더 들어 보겠습니다.

```coq (links := 10)
Definition less_obvious_f₂ (pi si : nat) : nat×nat :=
  (if si =? 1 then si×pi else pi, pi+si).
```

이 함수가 비간섭적임을 증명하기 위해, 먼저 이 함수의 공개 출력이 사실은 항상 공개 입력과 같다는 것을 보입니다.

```coq (links := 11)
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
```

비밀에 따라 분기하는 것은 위험합니다. `then` 분기와 `else` 분기가 모두 공개 상수이더라도 이런 식으로 비밀이 쉽게 누출될 수 있기 때문입니다. 예를 들어 다음 함수는 `si`가 0인지 아닌지를 누출하므로 안전하지 않습니다.

```coq (links := 12)
Definition less_obvious_f₃ (pi si : nat) : nat×nat :=
  (if si =? 0 then 1 else 0, pi+si).

Lemma interferent_less_obvious_f₃ : ¬noninterferent less_obvious_f₃.
Proof.
  unfold noninterferent, less_obvious_f₃. simpl. intros contra.
  specialize (contra 42 0 10). simpl in contra. discriminate contra.
Qed.
```

## 비간섭성 연습문제
%%%
tag := "Noninterference-lab9"
number := false
%%%

"비간섭성을 증명하거나 반증하기" 연습문제를 몇 개 풀어 봅시다. 이 연습문제들은 구성적으로 증명해야 합니다. 즉 배중률 같은 고전 논리 공리를 쓰면 안 됩니다.

### 연습문제: 별 1개, 표준 (prove\_or\_disprove\_obvious\_f₁)
%%%
tag := "Noninterference-lab10"
number := false
%%%

```coq (links := 13)
Definition obvious_f₁ (pi si : nat) : nat×nat := (0,0).

Lemma prove_or_disprove_obvious_f₁ :
  noninterferent obvious_f₁ ∨ ¬noninterferent obvious_f₁.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 1개, 표준 (prove\_or\_disprove\_obvious\_f₂)
%%%
tag := "Noninterference-lab11"
number := false
%%%

```coq (links := 14)
Definition obvious_f₂ (pi si : nat) : nat×nat := (pi+(2×si),(2×pi)+si).

Lemma prove_or_disprove_obvious_f₂ :
  noninterferent obvious_f₂ ∨ ¬noninterferent obvious_f₂.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준 (prove\_or\_disprove\_less\_obvious\_f₄)
%%%
tag := "Noninterference-lab12"
number := false
%%%

```coq (links := 15)
Definition less_obvious_f₄ (pi si : nat) : nat×nat :=
  (if si =? 0 then si × pi else pi, pi+si).
```

`less_obvious_f₄` 함수는 비간섭적일까요, 아닐까요?

```coq (links := 16)
Lemma prove_or_disprove_less_obvious_f₄ :
  noninterferent less_obvious_f₄ ∨ ¬noninterferent less_obvious_f₄.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준 (prove\_or\_disprove\_less\_obvious\_f₅)
%%%
tag := "Noninterference-lab13"
number := false
%%%

```coq (links := 17)
Definition less_obvious_f₅ (pi si : nat) : nat×nat :=
  (if si =? 0 then si + pi else pi, pi+si).
```

`less_obvious_f₅` 함수는 비간섭적일까요, 아닐까요?

```coq (links := 18)
Lemma prove_or_disprove_less_obvious_f₅ :
  noninterferent less_obvious_f₅ ∨ ¬noninterferent less_obvious_f₅.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준 (prove\_or\_disprove\_less\_obvious\_f₆)
%%%
tag := "Noninterference-lab14"
number := false
%%%

```coq (links := 19)
Definition less_obvious_f₆ (pi si : nat): nat×nat :=
  (if Nat.ltb si pi then 0 else pi, pi+si).
```

`less_obvious_f₆` 함수는 비간섭적일까요, 아닐까요?

```coq (links := 20)
Lemma prove_or_disprove_less_obvious_f₆ :
  noninterferent less_obvious_f₆ ∨ ¬noninterferent less_obvious_f₆.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 3개, 표준, 선택 (prove\_or\_disprove\_less\_obvious\_f₇)
%%%
tag := "Noninterference-lab15"
number := false
%%%

```coq (links := 21)
Definition less_obvious_f₇ (pi si : nat): nat×nat :=
  if si + pi =? 0 then (si,pi) else (pi,si).

Lemma prove_or_disprove_less_obvious_f₇ :
  noninterferent less_obvious_f₇ ∨ ¬noninterferent less_obvious_f₇.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

### 연습문제: 별 2개, 표준 (noninterferent\_diff\_si\_same)
%%%
tag := "Noninterference-lab16"
number := false
%%%

마지막으로, 두 비밀 입력이 서로 달라야 한다고 요구하는 다음의 대안적인 비간섭성 정의를 생각해 봅시다. 이 정의는 비밀 입력을 _바꿔도_ 공개 출력이 바뀌지 않아야 한다는 원래의 직관을 더 직접적으로 담아냅니다.

```coq (links := 22)
Definition noninterferent_diff_si {PI SI PO SO : Type} (f:PI→SI→PO×SO) :=
  ∀ (pi:PI) (si₁ si₂:SI), si₁ ≠ si₂ → fst (f pi si₁) = fst (f pi si₂).
```

이 비간섭성 정의가 원래 정의와 동치임을, 적어도 `nat` 타입에서는 증명하세요(`nat`은 결정 가능한 동등성을 지원합니다. 그렇지 않다면 이를 증명하는 데 배중률이 필요할 것입니다).

```coq (links := 23)
Lemma noninterferent_diff_si_same : ∀ (f:nat→nat→nat×nat),
  noninterferent_diff_si f ↔ noninterferent f.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

# 너무 강한 기밀성 정의
%%%
tag := "Noninterference-lab17"
file := "A-too-strong-secrecy-definition"
number := false
%%%

위의 비간섭성 정의에서는 두 실행에 같은 공개 입력을 넘기는데, 이 덕분에 공개 출력이 공개 입력에 의존할 수 있습니다. 이를 확인하기 위해 다음과 같이 지나치게 강한 보안 정의를 살펴봅시다.

```coq (links := 24)
Definition too_strong_sec_def {PI SI PO SO : Type} (f:PI→SI→PO×SO) :=
  ∀ (pi₁ pi₂:PI) (si₁ si₂:SI), fst (f pi₁ si₁) = fst (f pi₂ si₂).
```

이 정의는 요컨대 `f`의 공개 출력이 공개 입력에도, 비밀 입력에도 의존할 수 없으므로 상수여야 한다고 말하는데, 우리의 `secure_f`는 그렇지 않습니다.

```coq (links := 25)
Print secure_f. (* fun pi si : nat => (pi + 1, pi + si * 2) *)

Lemma secure_f_rejected_again : ¬too_strong_sec_def secure_f.
Proof.
  unfold too_strong_sec_def, secure_f. simpl. intros contra.
  specialize (contra 0 1 0 0). discriminate contra.
Qed.
```

# 비간섭성은 분할 가능성과 같다
%%%
tag := "Noninterference-lab18"
file := "Noninterferent-the-same-as-being-splittable"
number := false
%%%

그렇지만 비간섭성은 여전히 매우 강한 성질입니다. 특히 `f`가 비간섭적이라는 것은 `f`를 서로 다른 두 함수, 즉 비밀 입력을 받지 않는 공개 함수와 비밀 입력을 받는 비밀 함수로 분할할 수 있다는 것과 동치입니다.

```coq (links := 26)
Definition splittable {PI SI PO SO : Type} (f:PI→SI→PO×SO) :=
  ∃ (pf : PI → PO) (sf : PI → SI → SO),
    ∀ pi si , f pi si = (pf pi, sf pi si).
```

동치의 한쪽 방향은 쉽습니다.

```coq (links := 27)
Theorem splittable_noninterferent : ∀ PI SI PO SO : Type,
  ∀ f : PI → SI → PO×SO, splittable f → noninterferent f.
Proof.
  unfold splittable, noninterferent.
  intros PI SI PO SO f [pf [sf H]] pi si₁ si₂.
  rewrite H. rewrite H. simpl. reflexivity.
Qed.
```

다른 쪽 방향이 더 흥미롭습니다.

```coq (links := 28)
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
```

이 분할 가능성 결과는 정적 _프로그램 분할(program partitioning)_ {anchorRef "Bib-Zdancewic-et_al_2002"}[\[Zdancewic et al 2002\]]의 핵심 아이디어이기도 합니다. 프로그램 분할에서는 프로그램의 공개 부분이 비밀을 아예 언급하지도 않도록 프로그램을 나눕니다. 이는 변경하지 않은 프로그램을 가짜 비밀 입력으로 실행하는, 아래에서 볼 안전한 다중 실행과 대조됩니다. Imp에 대한 단순한 형태의 프로그램 분할은 {ref "StaticIFC"}[StaticIFC]의 "프로그램 분할" 절에서 형식화합니다.

# 안전한 다중 실행(SME)
%%%
tag := "Noninterference-lab19"
file := "Secure-Multi-Execution-SME"
number := false
%%%

앞의 증명은 _어떤_ 함수든 비간섭적으로 만들 수 있는 강제 메커니즘인 안전한 다중 실행(secure multi-execution, SME) {anchorRef "Bib-Devriese-and_Piessens_2010"}[\[Devriese and Piessens 2010\]]의 핵심 아이디어도 담고 있습니다. 이를 위해 SME는 함수를 두 번 실행합니다. 한 번은 가짜 비밀을 입력으로 넘겨 공개 출력을 얻고, 다른 한 번은 진짜 비밀 입력을 써서 비밀 출력을 얻습니다.

```coq (links := 29)
Definition sme {PI SI PO SO : Type} (some_si : SI)
  (f:PI→SI→PO×SO) : PI→SI→PO×SO :=
    fun pi si ⇒ (fst (f pi some_si), snd (f pi si)).
```

`sme`로 보호한 함수는 비간섭성을 만족함이 보장됩니다.

```coq (links := 30)
Theorem noninterferent_sme :  ∀ PI SI PO SO : Type,
  ∀ some_si : SI,
  ∀ f : PI → SI → PO×SO,
    noninterferent (sme some_si f).
Proof. intros PI SI PO SO some_si f pi si₁ si₂. simpl. reflexivity. Qed.
```

게다가 `sme`에 넘긴 함수가 이미 비간섭적이라면 그 동작은 바뀌지 않습니다. 그래서 `sme`를 비간섭성에 대한 _투명한_ 강제 메커니즘이라고 부릅니다.

```coq (links := 31)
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
```

`sme`가 _간섭적인_ 함수에 무엇을 하는지 살펴보는 것도 흥미롭습니다. 예를 들어 공개 출력이 비밀 입력에 `1`을 더한 값이었던 `insecure_f`를 봅시다.

```coq (links := 32)
Print insecure_f. (* fun pi si : nat => (si + 1, pi + si * 2) *)

Example example1_sme_insecure_f: sme 0 insecure_f 0 0 = (1, 0).
Proof. reflexivity. Qed.

Example example2_sme_insecure_f: sme 0 insecure_f 0 1 = (1, 2).
Proof. reflexivity. Qed.

Example example3_sme_insecure_f: sme 0 insecure_f 1 1 = (1, 3).
Proof. reflexivity. Qed.
```

이제 `sme` `insecure_f` `0`의 공개 출력은 가짜 비밀 `0`에 `1`을 더한 값이므로 항상 상수 `1`입니다.

```coq (links := 33)
Lemma constant_sme_insecure_f: ∀ pi si,
  fst (sme 0 insecure_f pi si) = 1.
Proof. unfold sme, insecure_f. reflexivity. Qed.
```

이는 안전한 동작이지만 원래 `insecure_f` 함수의 동작과는 다릅니다. 즉 보안을 위해 정확성을 어느 정도 포기하는 것입니다. 공짜 점심은 없습니다!

물론 `sme`의 공개 출력이 항상 상수가 되는 것은 아닙니다. 여전히 공개 입력을 쓰는 함수도 있기 때문입니다.

```coq (links := 34)
Definition another_insecure_f (pi si : nat) := (pi+si, pi+si).

Lemma sme_another_insecure_f : ∀ pi si,
  sme 0 (another_insecure_f) pi si = (pi,pi+si).
Proof. unfold sme, another_insecure_f.
  intros pi si. simpl. rewrite <- plus_n_O. reflexivity. Qed.
```

## 연습문제: 별 1개, 표준 (sme\_another\_insecure\_f₂)
%%%
tag := "Noninterference-lab20"
number := false
%%%

```coq (links := 35)
Definition another_insecure_f₂ (pi si : nat) : nat×nat :=
  (if si =? 0 then 2×pi else pi, pi+si).

Lemma sme_another_insecure_f₂ : ∀ pi si,
    sme 0 (another_insecure_f₂) pi si = (2×pi, pi+si).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준 (sme\_another\_insecure\_f₃)
%%%
tag := "Noninterference-lab21"
number := false
%%%

```coq (links := 36)
Definition another_insecure_f₃ (pi si : nat) : nat×nat :=
  (if si =? pi then si × pi else pi, pi+si).

Lemma sme_another_insecure_f₃ : ∀ pi si,
    sme 0 (another_insecure_f₃) pi si = (pi, pi+si).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 1개, 표준 (sme\_correct\_so)
%%%
tag := "Noninterference-lab22"
number := false
%%%

`sme`의 공개 출력은 틀릴 수 있지만, `sme`의 비밀 출력은 당연히 항상 올바릅니다.

```coq (links := 37)
Lemma sme_correct_so : ∀ PI SI PO SO : Type,
  ∀ some_si : SI,
  ∀ f : PI → SI → PO×SO,
  ∀ pi si, snd (f pi si) = snd (sme some_si f pi si).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

안전하지 않은 함수의 공개 출력에 대해 정확성을 포기한다는 점 외에도, SME의 또 다른 단점은 공개와 비밀이라는 두 보안 수준 때문에 함수를 두 번 실행해야 한다는 것입니다. 일반적으로는 보안 수준의 개수만큼 프로그램을 실행해야 하는데, 이 수는 클 수 있습니다(예를 들어 보안 수준을 사용자의 집합으로 잡으면 지수적으로 많아집니다). 이는 비효율적입니다!

다른 정보 흐름 제어 메커니즘은 이런 단점을 극복하지만 저마다 장단점이 있습니다. 예를 들면 다음과 같습니다.

* _정보 흐름 타입 시스템_({ref "StaticIFC"}[StaticIFC])은 실행 시간 오버헤드를 전혀 만들지 않지만, 정적 과대 근사를 쓰기 때문에 안전한 프로그램 일부를 거부합니다.

* _관계형 호어 논리_는 정적이면서도 정밀하지만, 프로그램마다 간단하지 않은 증명을 직접 작성해야 합니다.

* _동적 정보 흐름 제어_(동적 오염 추적(dynamic taint tracking)의 안전한 변형)는 일반적으로 SME보다 효율적이지만, 동적 과대 근사를 쓰기 때문에 누출을 막으려고 일부 프로그램의 동작을 불필요하게 바꿉니다. 예를 들어 안전한 프로그램 중 일부까지 강제로 종료시키기도 합니다(이는 투명하지 않습니다).

역시 공짜 점심은 없습니다!

# 상태 변환기의 비간섭성
%%%
tag := "Noninterference-lab23"
file := "Noninterference-for-state-transformers"
number := false
%%%

위의 비간섭성 형식화는 상태를 상태로 변환하는(`state→state` 타입의) Rocq 함수에도 맞게 고칠 수 있습니다. 이때 _레이블 맵(label map)_을 이용해 각 변수에 공개 또는 비밀 레이블을 붙입니다.

```coq (links := 38)
Print state. (* state = total_map nat = string -> nat *)

Inductive label : Type :=
  | public
  | secret.

Definition label_map := total_map label. (* = string -> label *)
```

레이블의 동등성은 결정 가능하며, 이에 해당하는 불리언 동등성 검사에 흔히 쓰는 `=?` 표기법을 도입합니다.

```coq (links := 39)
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
```

변환기가 바꾸는 상태와 달리, 변수의 레이블은 고정되어 있습니다.

비간섭성의 공격자는 레이블 맵(`L`)이 공개로 간주하는(`L` `x` `=` `public`) 변수의 최종 값만 관측할 수 있고, 비밀 변수(`L` `x` `=` `secret`)의 최종 값은 관측할 수 없습니다. 이를 모든 공개 변수의 값이 일치하는 _공개 동치인 상태(publicly equivalent states)_라는 개념으로 형식화합니다.

```coq (links := 40)
Definition pub_equiv (L : label_map) (s₁ s₂ : state) :=
  ∀ x:string, L x = public → s₁ x = s₂ x.
```

`pub_equiv` `L`은 상태에 대한 동치 관계입니다. 즉 반사적이고, 대칭적이며, 추이적입니다.

```coq (links := 41)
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
```

이 덕분에 이 비간섭성 정의는 대칭적인 형태가 됩니다. 초기 상태(즉 입력)와 최종 상태(즉 출력) 모두에 `pub_equiv`를 쓸 수 있기 때문입니다.

```coq (links := 42)
Definition noninterferent_state L (f : state → state) :=
  ∀ s₁ s₂, pub_equiv L s₁ s₂ → pub_equiv L (f s₁) (f s₂).
```

형식적으로, 상태 변환기 `f`가 공개 동치인 임의의 두 초기 상태 `s₁`과 `s₂`를 언제나 공개 동치인 최종 상태 `f` `s₁`과 `f` `s₂`로 보낸다면 `f`는 _비간섭적_입니다.

직관적으로 이는 최종 상태의 공개 변수 값이 초기 상태의 공개 변수 값에만 의존할 수 있고, 비밀 변수의 초기 값에는 의존하지 않음을 보장합니다. 특히 초기 상태에서 비밀 변수의 값을 바꾸더라도(`pub_equiv` `L` `s₁` `s₂`가 허용하는 대로), 공개 변수의 최종 값은 전혀 바뀌지 않아야 합니다(`pub_equiv` `L` `s₁'` `s₂'`가 요구하는 대로).

첫 번째 예로, 항등 상태 변환기는 비간섭적입니다.

```coq (links := 43)
Definition tid (s:state) : state := s.

Lemma noninterferent_tid : ∀ L : label_map,
  noninterferent_state L tid.
Proof.
  unfold noninterferent_state. intros L s₁ s₂ PEq.
  unfold tid. apply PEq.
Qed.
```

또 다른 간단한 예로, 공개 변수 `X`에 상수 `c`를 대입하는 변환기도 비간섭적입니다.

```coq (links := 44)
Definition tconstX c (s:state) : state := (X !-> c; s).
```

이는 [Maps](../lf/Maps/)에 정의된, `t_update` `s` `X` `c`에 대한 문법적 설탕일 뿐입니다.

이 예와 이후의 예에서는 고정된 변수 레이블 지정 `LXP`를 사용합니다. 여기서 `X`는 유일한 공개 변수이고 다른 변수는 모두 비밀입니다.

```coq (links := 45)
Definition LXP : label_map := (X !-> public; __ !-> secret).
```

`LXP` 변수 매핑에 대해 `tconstX`가 비간섭적임을 증명하기 위해, 먼저 `LXP`에 특화된 보조정리를 증명합니다.

```coq (links := 46)
Lemma LXP_public : ∀ x, LXP x = public → x = X.
Proof.
  unfold LXP. intros x Hx.
  destruct (String.eqb_spec x X).
  - subst. reflexivity.
  - rewrite t_update_neq in Hx.
    + rewrite t_apply_empty in Hx. discriminate.
    + intro contra. subst. contradiction.
Qed.
```

위 증명에서는 [Maps](../lf/Maps/)의 `t_update_neq` 보조정리와 `t_apply_empty` 보조정리를 사용합니다. 또 `x`가 `X`와 같은지에 대해 경우 분석을 하려고 `String.eqb_spec` 보조정리를 사용했습니다. 이것이 어떻게 동작하는지 더 자세히 알고 싶다면 Logical Foundations의 [IndProp](../lf/IndProp/) 장에서 `reflect` 귀납적 술어에 대한 설명을 참고하세요.

이제 `tconstX`의 비간섭성 증명으로 돌아갑시다.

```coq (links := 47)
Lemma noninterferent_tconstX : ∀ c,
    noninterferent_state LXP (tconstX c).
Proof.
  unfold noninterferent_state, tconstX. intros c s₁ s₂ _PEq.
  unfold pub_equiv. intros x Px. apply LXP_public in Px. subst.
  repeat rewrite t_update_eq. reflexivity.
Qed.
```

## 연습문제: 별 2개, 표준 (noninterferent\_tincX)
%%%
tag := "Noninterference-lab24"
number := false
%%%

`pub_equiv` 가설을 이용해, `X`를 1 증가시키는 변환기가 비간섭적임을 증명하세요.

```coq (links := 48)
Definition tincX (s:state) : state := (X !-> s X + 1; s).

Lemma noninterferent_tincX : noninterferent_state LXP tincX.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준 (noninterferent\_tincY)
%%%
tag := "Noninterference-lab25"
number := false
%%%

`Y`를 1 증가시키는 변환기도 비간섭적임을 증명하세요. 공개 변수 `X`의 값에는 영향을 주지 않기 때문입니다.

```coq (links := 49)
Definition tincY (s:state) : state := (Y !-> s Y + 1; s).

Lemma noninterferent_tincY : noninterferent_state LXP tincY.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

`Y`에 있는 비밀을 공개 변수 `X`에 복사하는 변환기는 안전하지 않습니다.

```coq (links := 50)
Definition tYtoX (s:state) : state := (X !-> s Y; s).
```

아래 증명에서 쓸 자명한 보조정리를 하나 증명합니다.

```coq (links := 51)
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
```

위 증명의 `set` 택틱은 복잡한 식에 이름을 붙일 수 있게 해 주어 증명을 더 읽기 쉽고 다루기 쉽게 만듭니다. 특정한 값을 가지고 작업해야 하는 구체적인 반례를 구성할 때 특히 유용합니다.

## 연습문제: 별 3개, 표준 (interferent\_tXtimesYtoX)
%%%
tag := "Noninterference-lab26"
number := false
%%%

`X`와 `Y`를 곱해 그 결과를 `X`에 저장하는 것도 안전하지 않음을 증명하세요. `Y`가 비밀이기 때문입니다.

```coq (links := 52)
Definition tXtimesYtoX (s:state) : state := (X !-> s X × s Y; s).

Lemma interferent_tXtimesYtoX : ¬noninterferent_state LXP tXtimesYtoX.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 현재 비간섭성 정의와 이전 정의의 관계
%%%
tag := "Noninterference-lab27"
number := false
%%%

우리의 `noninterferent_state` 정의는 `state→state` 함수에 대한 것입니다.

```coq
Print noninterferent_state.
(* fun (L : label_map) (f : state -> state) =>
   forall s1 s2 : state, pub_equiv L s1 s2 -> pub_equiv L (f s1) (f s2) *)
```

반면 원래의 `noninterferent` 정의는 쌍에 대한 함수를 위한 것이었습니다.

```coq
Print noninterferent.
(* fun {PI SI PO SO : Type} (f : PI -> SI -> PO * SO) =>
   forall (pi : PI) (si1 si2 : SI), fst (f pi si1) = fst (f pi si2) *)
```

`noninterferent_state`와 원래의 `noninterferent` 정의가 동치임을 증명할 수 있습니다. 이를 위해서는 상태를 나누고 합쳐야 합니다. 보조 보조정리도 몇 개 필요합니다.

`split_state`와 `merge_state`를 정의하는 방식은 고차 함수로 프로그래밍하는 좋은 예이며, Logical Foundations의 [Maps](../lf/Maps/) 장에 이런 예가 더 있습니다.

`split_state` 함수는 상태 `s`를 받아, `L` `x`가 인자로 받은 레이블 `l`과 다른 변수 `x`의 값을 0으로 만듭니다. 따라서 `split_state` `s` `L` `public`은 공개 변수는 유지하고 비밀 변수는 0으로 만듭니다. 반대로 `split_state` `s` `L` `secret`은 비밀 변수는 유지하고 공개 변수는 0으로 만듭니다.

```coq (links := 53)
Definition split_state (s:state) (L:label_map) (l:label) : state :=
  fun x : string ⇒ if L x =? l then s x else 0.
```

`merge_state` 함수는 두 상태 `ps`와 `ss`를 받아 `ps`의 공개 변수와 `ss`의 비밀 변수를 담은 새 상태를 만듭니다.

```coq (links := 54)
Definition merge_states (ps ss:state) (L:label_map) : state :=
  fun x : string ⇒ if L x =? public then ps x else ss x.
```

`merge_states`와 `split_state`를 이용하면 합쳐진 상태에 대해 동작하는 상태 변환기를 나뉜 상태에 대해 동작하는 함수로 바꿀 수 있습니다(이 함수로 원래의 `noninterferent` 정의를 인스턴스화할 것입니다).

```coq (links := 55)
Definition split_state_fun (L : label_map) (mf : state → state) :=
  fun ps ss : state ⇒
    let ms := mf (merge_states ps ss L) in
    (split_state ms L public, split_state ms L secret).
```

하지만 `noninterferent_state`와 원래의 `noninterferent` 정의가 동치임을 증명하는 데 필요한 기술적인 전개는 그리 흥미롭지 않으므로, 처음 읽을 때는 `noninterferent_state_ni` 진술로 바로 건너뛰어도 됩니다.

```coq (links := 56)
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
```

이제 드디어 `noninterferent_state`와 `noninterferent`의 동치 정리를 진술할 수 있습니다.

```coq (links := 57)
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
```

# 상태 변환기를 위한 안전한 다중 실행
%%%
tag := "Noninterference-lab28"
file := "Secure-Multi-Execution-for-state-transformers"
number := false
%%%

위의 `split_state` 함수와 `merge_states` 함수를 이용하면 상태 변환기에 대한 SME도 정의할 수 있습니다. 아래에서는 공개 변수의 최종 값을 얻으려고 `f`를 처음 호출하기 전에 `split_state`를 호출해 모든 비밀 변수를 0으로 만듭니다.

```coq (links := 58)
Definition sme_state (f : state → state) (L:label_map) :=
  fun s ⇒ merge_states (f (split_state s L public)) (f s) L.
```

이에 대한 예는 아래에서 보겠지만, 우선 `sme`에 대해 증명했던 두 정리를 `sme_state`에 대해서도 증명합니다. 먼저 비간섭성입니다.

```coq (links := 59)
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
```

다음으로 투명성을 증명하려면 먼저 보조정리가 몇 개 더 필요합니다.

```coq (links := 60)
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
```

구체적인 `sme_state` 예제로 넘어가기 전에, 곳곳에서 `merge_states`와 `split_state`를 손으로 펼치지 않고도 더 높은 수준에서 추론할 수 있게 해 주는 보조정리를 몇 개 더 증명합니다.

처음 두 보조정리는 `split_state` `_` `_` `public`의 성질을 규정합니다. 즉 공개 변수는 그대로 두고 비밀 변수는 0으로 만듭니다.

```coq (links := 61)
Lemma split_state_public_id : ∀ s L x,
  L x = public → split_state s L public x = s x.
Proof. intros s L x H. unfold split_state. rewrite H. reflexivity. Qed.

Lemma split_state_secret_zero : ∀ s L x,
  L x = secret → split_state s L public x = 0.
Proof. intros s L x H. unfold split_state. rewrite H. reflexivity. Qed.
```

다음 두 보조정리는 `merge_states`와 공개 변수 갱신 사이의 상호 작용을 자세히 밝힙니다. 합치기는 공개 변수를 첫 번째 인자에서, 비밀 변수를 두 번째 인자에서 가져온다는 것을 떠올려 봅시다. 따라서 첫 번째 인자에서 _공개_ 변수 `x`를 갱신한 것은 합친 뒤에도 남아 있지만...

```coq (links := 62)
Lemma merge_states_update_pub_fst : ∀ (L:label_map) x v s₁ s₂,
  L x = public →
  merge_states (x !-> v; s₁) s₂ L = (x !-> v; merge_states s₁ s₂ L).
Proof.
  intros L x v s₁ s₂ Hx. apply functional_extensionality. intros y.
  unfold merge_states. destruct (String.eqb_spec x y).
  - subst y. rewrite Hx. repeat rewrite t_update_eq. reflexivity.
  - repeat rewrite t_update_neq; try assumption. reflexivity.
Qed.
```

... 두 번째 인자에서 공개 변수 `x`를 갱신하는 것은 아무 효과가 없습니다. 합치기가 두 번째 인자에서는 공개 변수를 결코 읽지 않기 때문입니다.

```coq (links := 63)
Lemma merge_states_update_pub_snd : ∀ (L:label_map) x v s₁ s₂,
  L x = public →
  merge_states s₁ (x !-> v; s₂) L = merge_states s₁ s₂ L.
Proof.
  intros L x v s₁ s₂ Hx. apply functional_extensionality. intros y.
  unfold merge_states. destruct (String.eqb_spec x y).
  - subst y. rewrite Hx. reflexivity.
  - rewrite t_update_neq; try assumption. reflexivity.
Qed.
```

반대로 첫 번째 인자에서 _비밀_ 변수 `x`를 갱신하는 것은 아무 효과가 없지만(합치기는 첫 번째 인자에서 비밀 변수가 아니라 공개 변수를 읽습니다)...

```coq (links := 64)
Lemma merge_states_update_sec_fst : ∀ (L:label_map) x v s₁ s₂,
  L x = secret →
  merge_states (x !-> v; s₁) s₂ L = merge_states s₁ s₂ L.
Proof.
  intros L x v s₁ s₂ Hx. apply functional_extensionality. intros y.
  unfold merge_states. destruct (String.eqb_spec x y).
  - subst y. rewrite Hx. reflexivity.
  - rewrite t_update_neq; try assumption. reflexivity.
Qed.
```

... 두 번째 인자에서 비밀 변수 `x`를 갱신한 것은 합친 뒤에도 남아 있습니다.

```coq (links := 65)
Lemma merge_states_update_sec_snd : ∀ (L:label_map) x v s₁ s₂,
  L x = secret →
  merge_states s₁ (x !-> v; s₂) L = (x !-> v; merge_states s₁ s₂ L).
Proof.
  intros L x v s₁ s₂ Hx. apply functional_extensionality. intros y.
  unfold merge_states. destruct (String.eqb_spec x y).
  - subst y. rewrite Hx. repeat rewrite t_update_eq. reflexivity.
  - (repeat rewrite t_update_neq); try assumption. reflexivity.
Qed.
```

앞의 보조정리들을 조합하면, 실제로 흔히 생기는 상황인 두 실행이 _모두_ 같은 변수 `x`를 (서로 다를 수 있는 값으로) 갱신할 때 어떤 일이 일어나는지 알 수 있습니다. 공개 변수 `x`라면 합치기는 첫 번째 인자의 값을 유지하고...

```coq (links := 66)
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
```

... 비밀 변수 `x`라면 두 번째 인자의 값을 유지합니다.

```coq (links := 67)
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
```

마지막 보조정리는 _공개_ 변수 `x` 하나만 갱신하는(나머지는 전혀 건드리지 않는) 변환기에 `sme_state`가 무엇을 하는지 담아냅니다. 즉 `x`에 쓰이는 값은 전체 상태 `s`가 아니라 상태의 공개 사영 `split_state` `s` `L` `public`으로부터 계산됩니다. 이것이 바로 SME가 공개 출력이 비밀 입력에 의존하는 관계를 끊어 내는 메커니즘입니다. 위의 보조정리들을 이용하면 `merge_states`를 펼치지 않고 오로지 재작성만으로 이를 증명할 수 있습니다.

```coq (links := 68)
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
```

다음은 `sme_state`가 안전하지 않은 변환기의 동작을 바꿔서 안전하게 만드는 예입니다.

```coq (links := 69)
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
```

## 연습문제: 별 3개, 표준 (sme\_state\_tXplusYtoX)
%%%
tag := "Noninterference-lab29"
number := false
%%%

다음 변환기에 `sme_state`를 적용하면 항등 변환기가 됨을 보이세요. (힌트: 위 증명에서처럼 모든 것을 펼치는 대신 높은 수준의 보조정리를 쓰면 도움이 됩니다.)

```coq (links := 70)
Definition tXplusYtoX (s:state) : state := (X !-> s X + s Y; s).

Lemma sme_state_tXplusYtoX : sme_state tXplusYtoX LXP = tid.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 선택 사항: `sme`와 `sme_state`의 관계
%%%
tag := "Noninterference-lab30"
number := false
%%%

`sme`와 `sme_state`의 관계를 형식적으로 밝힐 수 있지만, 이는 꽤 기술적이므로 궁금한 독자는 이 소절 끝에 있는 두 정리로 바로 건너뛰어도 됩니다.

```coq (links := 71)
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
```

먼저 `split_state_fun`을 이용해 `sme`와 `sme_state` 사이의 관계를 보입니다.

```coq (links := 72)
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
```

다음으로 `merge_state_fun`을 이용해서도 `sme`와 `sme_state` 사이의 관계를 보입니다.

```coq (links := 73)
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
```

# 루프가 없는 Imp 프로그램의 비간섭성
%%%
tag := "Noninterference-lab31"
file := "Noninterference-for-Imp-programs-without-loops"
number := false
%%%

루프가 없는 프로그램에서는 [Imp](../lf/Imp/)의 "실패한 시도" 평가 함수가 잘 동작하므로, 이를 이용해 각 Imp 명령에 대한 상태 변환 함수를 쉽게 정의할 수 있습니다.

```coq (links := 74)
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
```

루프가 없는 명령 `c`는, 그 명령을 `cinterp`로 해석해 얻은 상태 변환기가 공개 동치인 상태를 공개 동치인 상태로 보낼 때 비간섭적입니다.

이 정의를 이용해 다음 명령이 비간섭적임을 증명할 수 있습니다.

```coq (links := 75)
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
```

## 연습문제: 별 2개, 표준 (noninterferent\_secure\_ex₁)
%%%
tag := "Noninterference-lab32"
number := false
%%%

```coq (links := 76)
Definition secure_ex₁ :=
  <{ Y := Y - 1;
     X := 1 }>.

Lemma noninterferent_secure_ex₁ :
  noninterferent_no_while LXP secure_ex₁.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 3개, 표준, 선택 (noninterferent\_secure\_ex₂)
%%%
tag := "Noninterference-lab33"
number := false
%%%

```coq (links := 77)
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
```

이제 안전하지 않은 명령을 몇 개 살펴봅시다.

```coq (links := 78)
Definition insecure_com1 : com :=
  <{ X := Y+1; (* <- 나쁜 명시적 흐름! *)
     Y := (X-1)+Y×2 }>.
```

_명시적 흐름(explicit flow)_이란 위의 `X` `:=` `Y+1` 대입처럼 명령이 비밀 변수에 의존하는 식을 공개 변수에 직접 대입하는 경우를 말합니다. 명시적 흐름은 자동으로 찾아내기가 비교적 쉬우며, 이것을 발견하는 데는 단순한 오염 추적만으로도 충분합니다.

`insecure_com1`이 안전하지 않음을 증명합니다.

```coq (links := 79)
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
```

## 연습문제: 별 2개, 표준 (interferent\_insecure\_com\_explicit)
%%%
tag := "Noninterference-lab34"
number := false
%%%

```coq (links := 80)
Definition insecure_com_explicit :=
  <{ X := Y × X; (* <- 나쁜 명시적 흐름! *)
     Y := Y - 1 }>.

Lemma interferent_insecure_com_explicit :
  ¬noninterferent_no_while LXP insecure_com_explicit.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

비간섭성은 명시적 흐름뿐만 아니라, 프로그램의 제어 흐름을 통해 비밀 정보를 누출하는 _암묵적 흐름(implicit flow)_에 의해서도 깨질 수 있습니다. 간단한 예는 다음과 같습니다.

```coq (links := 81)
Definition insecure_com2 : com :=
  <{ if Y = 0 then
       Y := 42
     else
       X := X+1 (* <- 나쁜 암묵적 흐름! *)
     end }>.
```

여기서 `X`에 대입하는 식 `X+1`은 공개 정보이지만, 비밀 조건 `Y` `=` `0`에 따라 분기한 뒤에 이 대입을 하므로 `Y`의 값에 관한 정보가 간접적으로 누출됩니다. 공격자는 `X`가 증가했다면 `Y`의 초기 값이 `0`이 아니었다고 추론할 수 있습니다.

```coq (links := 82)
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
```

## 연습문제: 별 3개, 표준 (interferent\_insecure\_com\_implicit)
%%%
tag := "Noninterference-lab35"
number := false
%%%

```coq (links := 83)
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
```

명시적 흐름과 암묵적 흐름은 {ref "StaticIFC"}[StaticIFC] 장에서 다시 다룹니다.

# 선택 사항: 루프가 없는 Imp 프로그램을 위한 SME
%%%
tag := "Noninterference-lab36"
file := "Optional-SME-for-Imp-programs-without-loops"
number := false
%%%

이런 안전하지 않은 프로그램에 `sme_state`를 적용하면 비간섭적인 상태 변환기를 얻을 수 있습니다. 이 변환기는 프로그램을 두 번 실행하는데, 한 번은 비밀을 0으로 만든 상태에서, 다른 한 번은 원래의 입력 상태에서 실행한 뒤 두 최종 상태를 합칩니다.

```coq (links := 84)
Print sme_state.
(*  fun f L s => merge_states (f (split_state s L public)) (f s) L. *)

Definition sme_no_while (c:com) : label_map → state → state :=
  sme_state (cinterp c).
```

프로그램에 `sme_no_while`을 적용한 결과는 프로그램이 아니라 상태 변환기입니다.

`sme_state`에 대한 비간섭성 정리와 투명성 정리를 이용해, `sme_no_while`로 얻은 상태 변환기의 비간섭성과 투명성을 증명합니다.

```coq (links := 85)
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
```

아마 더 흥미로운 것은 `sme_no_while`이 안전하지 않은 몇몇 명령의 동작을 어떻게 바꾸는지 살펴보는 일일 것입니다.

```coq (links := 86)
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
```

위 예는 `sme_no_while`을 적용한 효과를 정적으로 예측하기 어려우며, 그 효과가 원래 명령의 단순한 구문 변환이 아님을 보여 줍니다.

이를 보여 주는 또 다른 예입니다.

```coq (links := 87)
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
```

간단히 하려고 위에서는 수정한 `insecure_com2'`을 살펴보았습니다. 그렇다면 _원래의_ `insecure_com2`에 대해 `sme_no_while`은 어떤 효과를 낼까요?

```coq
Print insecure_com2.
  (* <{ if Y = 0 then *)
  (*      Y := 42  <- 여기서 Y를 갱신 *)
  (*    else *)
  (*      X := X+1 <- 나쁜 암묵적 흐름! *)
  (*    end }>. *)
```

이는 더 까다롭지만, `sme_no_while`의 효과를 하나의 프로그램으로 나타내는 일반적이고 체계적인 방법이 있습니다. _자기 합성(self-composition)_ {anchorRef "Bib-Barthe-et_al_2004"}[\[Barthe et al 2004\]]의 아이디어를 빌려, 원래 프로그램의 두 실행을 담아내는 프로그램 하나를 구성합니다. 여기서 두 실행이란 `sme_no_while`이 수행하는 실행, 즉 먼저 수정하지 않은 초기 상태에서의 비밀 실행과 그다음 비밀 변수를 0으로 만든 공개 실행입니다. 마지막으로 이 두 실행의 결과를 합칩니다.

```coq (links := 88)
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
```

우리의 단순한 Imp 언어에는 `pX`와 `pY` 변수를 원래 상태로 되돌릴 방법이 없으므로, 아래 동치 보조정리는 이 변수들의 값이 달라진다는 사실을 고려해야 합니다. 이를 위해 우리의 오랜 친구 `pub_equiv`를 다시 사용합니다.

```coq (links := 89)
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
```

위의 `secure_com2` 프로그램을 꽤 많이 최적화하면 마침내 `sme_no_while`이 `insecure_com2`에 무엇을 하는지 알아낼 수 있습니다.

```coq (links := 90)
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
```

앞에서 말했듯이 `secure_com2`를 구성할 때 자기 합성 {anchorRef "Bib-Barthe-et_al_2004"}[\[Barthe et al 2004\]]의 아이디어를 사용했습니다. 자기 합성과 그보다 일반적인 개념인 _곱 프로그램(product program)_ {anchorRef "Bib-Barthe-et_al_2011"}[\[Barthe et al 2011\]]은 그 자체로도 대체로 유용한 기법이지만(예를 들어 관계형 호어 논리로 증명하는 관계적 성질을 표준 호어 논리로 증명하는 일반 성질로 환원할 때), 여기서는 더 이상 다루지 않습니다.

# 루프가 있는 Imp 프로그램의 비간섭성
%%%
tag := "Noninterference-lab37"
file := "Noninterference-for-Imp-programs-with-loops"
number := false
%%%

루프가 있을 때는 Imp의 평가 관계(`ceval`)를 이용해 비간섭성을 정의해야 합니다.

```coq (links := 91)
Definition noninterferent_com L c := ∀ s₁ s₂ s₁' s₂',
  pub_equiv L s₁ s₂ →
  s₁ =[ c ]=> s₁' →
  s₂ =[ c ]=> s₂' →
  pub_equiv L s₁' s₂'.

Ltac invert H := inversion H; subst; clear H.
```

이 새 정의에 대해 `secure_com`의 비간섭성을 다시 증명합니다.

```coq (links := 92)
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
```

루프로 넘어가기 전에, 루프가 없는 다른 간단한 프로그램 두 개에 새 `noninterferent_com` 정의를 적용해 보는 연습문제 두 개를 풀어 봅시다.

## 연습문제: 별 2개, 표준 (noninterferent\_incX)
%%%
tag := "Noninterference-lab38"
number := false
%%%

```coq (links := 93)
Lemma noninterferent_incX :
  noninterferent_com LXP <{ X := X + 1 }>.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

## 연습문제: 별 2개, 표준 (interferent\_YtoX\_com)
%%%
tag := "Noninterference-lab39"
number := false
%%%

```coq (links := 94)
Lemma interferent_YtoX_com :
  ¬ noninterferent_com LXP <{ X := Y }>.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

새 정의의 장점은 while 루프에 적절한 의미론을 사용하므로, while 루프가 있는 프로그램에 대해서도 의미 있는 무언가를 말해 준다는 것입니다.

예를 들어 [Imp](../lf/Imp/)의 `subtract_slowly`가 `Z`의 초기 값을 `X`로 누출하지 않음을 증명할 수 있습니다.

```coq
Print subtract_slowly.
(* = <{ while X <> 0 do *)
(*        Z := Z - 1;   *)
(*        X := X - 1    *)
(*      end }>.         *)
```

이를 증명하기 위해 이 예에서 `X`의 최종 값이 상수 `0`이라는 사실을 이용합니다. 일반적으로 말하면, `while` 루프는 루프 조건이 거짓이 된 뒤에만 멈출 수 있습니다.

```coq (links := 95)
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
```

`subtract_slowly`의 루프 조건은 `X` `≠` `0`이므로, 루프가 멈추면 `X`는 `0`이어야 합니다.

```coq (links := 96)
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
```

이제 다른 레이블 맵 `LZP`로 바꿔 봅시다. 이 레이블 맵에서는 `subtract_slowly`가 안전하지 않습니다. 이는 암묵적 흐름을 통한 누출의 좋은 예입니다. 루프 반복 횟수는 비밀 `X`에 의존하고, 반복할 때마다 공개 `Z`가 감소하므로, `Z`의 최종 값이 `X`의 초기 값을 누출합니다.

```coq (links := 97)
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
```

## 연습문제: 별 2개, 표준, 선택 (noninterferent\_fact\_in\_coq\_LXP)
%%%
tag := "Noninterference-lab40"
number := false
%%%

연습 삼아 [Imp](../lf/Imp/)의 `fact_in_coq`이 `Y`나 `Z`의 초기 값을 `X`로 누출하지 않음을 증명합니다.

```coq
Print fact_in_coq.
(* = <{ Z := X;                    *)
(*      Y := 1;                    *)
(*      while Z <> 0 do            *)
(*        Y := Y * Z;              *)
(*        Z := Z - 1               *)
(*      end }>.                    *)
```

그 이유 중 하나는 변수 `X`에 값이 한 번도 대입되지 않는다는 것입니다. 이를 일반적인 형태로 한 번에 정리해 둡니다. 즉 명령은 자신이 대입하지 않는 모든 변수를 바꾸지 않고 그대로 둡니다.

```coq (links := 98)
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
```

따라서 `fact_in_coq`은 `X`를 바꾸지 않습니다. `Z`와 `Y`에만 대입하고 `X`에는 결코 대입하지 않기 때문입니다.

```coq (links := 99)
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
```

## 연습문제: 별 2개, 표준, 선택 (noninterferent\_fact\_in\_coq\_LZP)
%%%
tag := "Noninterference-lab41"
number := false
%%%

같은 `fact_in_coq`은 `Z`가 공개이고 `X`, `Y`가 비밀인 레이블 지정 `LZP`에서_도_ 비간섭적입니다. 하지만 그 이유는 `LXP`에서와 전혀 다릅니다. 여기서는 `Z`에 값이 대입_됩니다_(심지어 `Z` `:=` `X`는 비밀 `X`를 `Z`에 복사하기까지 합니다!). 그렇지만 그다음 루프 `while` `Z` `≠` `0` `do` `...;` `Z` `:=` `Z` `-` `1` `end`가 `Z`를 다시 `0`까지 끌어내리므로, 비밀이 무엇이었든 최종 `Z`는 `0`입니다. (이는 `subtract_slowly`가 `X`를 `0`으로 만들어 두는 것과 비슷합니다.)

```coq (links := 100)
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
```

# 루프가 있는 Imp 프로그램을 위한 SME
%%%
tag := "Noninterference-lab42"
file := "SME-for-Imp-programs-with-loops"
number := false
%%%

while 루프가 있을 때는 SME의 정의도 `ceval`과 비슷한 타입의 관계여야 합니다.

```coq (links := 101)
Check ceval : com → state → state → Prop.

Definition sme_com (L:label_map) (c:com) (s s':state) : Prop :=
  ∃ ps ss, split_state s L public =[ c ]=> ps ∧
    s =[ c ]=> ss ∧
    merge_states ps ss L = s'.
```

## 연습문제: 별 2개, 표준 (sme\_com\_YtoX)
%%%
tag := "Noninterference-lab43"
number := false
%%%

몸풀기로, `sme_com`이 정보를 누출하는 프로그램의 동작을 어떻게 바꾸는지 보여 주는 구체적인 계산을 살펴봅시다. SME 아래에서 `X` `:=` `Y`를 실행하면 `X`가 `0`이 됩니다. 공개 실행에서는 비밀 `Y`가 0으로 만들어지기 때문입니다.

(힌트: 더 우아하게 풀고 싶다면 `merge_states_update_pub`, `merge_state_pub_equiv`, `pub_equiv_split_state`를 이용해 마지막 `merge_states` 목표를 펼치지 않고 해결할 수 있습니다.)

```coq (links := 102)
Lemma sme_com_YtoX :
  sme_com LXP <{ X := Y }> (Y !-> 5) (X !-> 0; Y !-> 5).
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

`sme_com`이 안전하다는 것을 진술하려면 비간섭성 정의를 일반화해서 `ceval`뿐만 아니라 `sme_com` `L`을 포함한 임의의 평가 관계에 적용할 수 있게 해야 합니다.

```coq (links := 103)
Definition noninterferent_com_R (R:com→state→state→Prop) L c :=
  ∀ s₁ s₂ s₁' s₂',
  pub_equiv L s₁ s₂ →
  R c s₁ s₁' →
  R c s₂ s₂' →
  pub_equiv L s₁' s₂'.
```

`sme_com`이 비간섭적이라는 증명은 앞에서와 같지만, 이제는 `ceval`의 결정성에 기댑니다. 결정성은 상태 변환 함수에서는 자명했지만 평가 관계에서는 자명하지 않습니다.

```coq (links := 104)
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
```

알고 보면 비간섭적인 프로그램에 대해서는 약한 형태의 투명성만 증명할 수 있는데, 이는 비종료와 관련이 있습니다(나중에 더 다룹니다).

더 구체적으로 말하면, `sme_com` 실행이 `ceval` 실행을 함의한다는 것만 증명할 수 있습니다.

```coq (links := 105)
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
```

하지만 역방향 함의는 증명할 수 없습니다. 상태 `s`에서 시작할 때 종료하는 명령이 상태 `split_state` `s` `L` `public`에서 시작할 때도 반드시 종료하는 것은 아닌데, `sme_com`을 증명하려면 그래야 하기 때문입니다.

{ref "StaticIFC"}[StaticIFC]의 _프로그램 분할_ 메커니즘은 바로 이 한계를 극복합니다. 프로그램 분할은 비밀을 0으로 만든 상태에서 프로그램 전체를 실행하는 대신, 비밀로 보호되는 코드를 뺀 _공개 슬라이스(public slice)_만 실행하므로, 원래 프로그램이 종료할 때는 언제나 종료합니다. 이렇게 하면 분할 실행은 모든 프로그램에 대해 비간섭성을 강제하면서도, 타입이 올바른 프로그램에 대해서는 _완전히 투명_해집니다.

그래도 while 루프가 없는 설정에서 했던 일 대부분은, SME를 포함해(완전히 투명하지는 않을 뿐) 여전히 할 수 있는 것처럼 보입니다. 그렇다면 루프와 비종료에 무슨 특별한 점이 있을까요?

네, 있습니다! 비간섭성 정의를 다시 살펴봅시다.

```coq
Definition noninterferent_com L c := ∀ s₁ s₂ s₁' s₂',
  pub_equiv L s₁ s₂ →
  s₁ =[ c ]=> s₁' →
  s₂ =[ c ]=> s₂' →
  pub_equiv L s₁' s₂'.
```

이 정의는 _종료하는_ 임의의 두 실행에 대해, 초기 상태들의 공개 변수가 일치하면 최종 상태들의 공개 변수도 일치한다고 말합니다. 이를 전통적으로 _종료 비민감(termination-insensitive)_ 비간섭성(TINI)이라고 부르는데, 비종료를 공격자가 관측할 수 있는 것으로 보지 않기 때문입니다.

특히 다음 프로그램은 TINI에 대해 _안전_합니다.

```coq (links := 106)
Definition termination_leak : com :=
  <{ if Y = 0                    (* Y는 비밀 변수 *)
     then while true do skip end (* Y = 0이면 영원히 실행 *)
     else skip                   (* Y <> 0이면 즉시 종료 *)
     end }>.
```

Imp 장의 숙제 연습문제였던 보조정리를 사용합니다.

```coq (links := 107)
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
```

# 종료 민감 비간섭성
%%%
tag := "Noninterference-lab44"
file := "Termination-Sensitive-Noninterference"
number := false
%%%

이런 비종료를 통한 누출을 허용하지 않는 더 강한 보안 정의를 내릴 수 있습니다. 이를 전통적으로 _종료 민감 비간섭성(termination-sensitive noninterference)_(TSNI)이라고 부르며, 다음과 같이 정의합니다.

```coq (links := 108)
Definition tsni_com_R (R:com→state→state→Prop) L c :=
  ∀ s₁ s₂ s₁',
  R c s₁ s₁' →
  pub_equiv L s₁ s₂ →
  (∃ s₂', R c s₂ s₂' ∧ pub_equiv L s₁' s₂').
```

먼저 TSNI를 만족하는 간단한 프로그램을 봅시다. `noninterferent_com`과 달리, 이제는 두 번째 실행을 _직접 제시_하고 그 실행이 종료함을 보여야 한다는 점에 유의하세요(`∃` `s₂'` 부분).

## 연습문제: 별 2개, 표준 (tsni\_incX)
%%%
tag := "Noninterference-lab45"
number := false
%%%

```coq (links := 109)
Lemma tsni_incX : tsni_com_R ceval LXP <{ X := X + 1 }>.
Proof.
  (* 여기를 채우세요 *) Admitted.
☐
```

`termination_leak`가 TSNI를 만족하지 않음을 증명할 수 있습니다.

```coq (links := 110)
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
```

더 일반적으로, TSNI가 TINI(noninterferent\_com)보다 엄격히 더 강하다는 것을 증명할 수 있습니다.

```coq (links := 111)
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
```

함의의 역방향은 일반적으로 성립하지 않으며, `termination_leak`라는 프로그램이 반례라는 것은 위에서 이미 증명했습니다.

```coq (links := 112)
Lemma noninterferent_not_tsni :
  ¬ (∀ L c, noninterferent_com_R ceval L c →
                 tsni_com_R ceval L c).
Proof.
  intros H. apply tsni_insecure_termination_leak.
  apply H. apply tini_secure_termination_leak.
Qed.
```

함의의 역방향은 항상 종료하는 프로그램(`termination_leak`를 제외한 위의 간단한 예 대부분이 그렇습니다)에 대해서만 성립합니다.

```coq (links := 113)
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
```

예를 들어 `subtract_slowly`는 모든 초기 상태에서 종료하므로(`X`가 `0`까지 줄어듭니다), `terminating_noninterferent_tsni`로부터 TSNI가 따라 나옵니다.

```coq (links := 114)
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
```

이제 TSNI를 더 흥미롭게 활용해 봅시다. 알고 보면 `sme_com`은 TSNI를 만족하는 프로그램에 대해 완전히 투명합니다.

```coq (links := 115)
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
```

아쉽게도 `sme_com`은 TSNI를 _강제_하지 못하며, 현재 설정에서는 이를 고치기도 어렵습니다. 현재 설정에서 프로그램은 마지막에 결과 하나, 즉 최종 상태만 반환하는데, `sme_com`에서는 이 최종 상태가 공개 실행과 비밀 실행의 결과를 합친 것이기 때문입니다. 그 대신 SME는 흔히 대화형 입출력이 있는 설정에서 정의되는데, 이런 설정에서는 실행 도중에 공개 출력과 비밀 출력을 서로 독립적으로 수행할 수 있습니다 {anchorRef "Bib-Devriese-and_Piessens_2010"}[\[Devriese and Piessens 2010\]]. 그 설정에서는 SME의 한 버전이 간접 TSNI(Indirect TSNI)라는 형태의 비간섭성을 투명하게 강제한다는 것이 증명되었습니다 {anchorRef "Bib-Ngo-et_al_2018"}[\[Ngo et al 2018\]].

## 선택 사항: SME가 TSNI를 강제하지 못함을 보이는 반례
%%%
tag := "Noninterference-lab46"
number := false
%%%

TSNI를 만족하지 않으면서, 같은 공개 동치 초기 상태 `s₁`과 `s₂`를 이용해 `sme_com`으로 실행해도 여전히 TSNI를 만족하지 않음을 보일 수 있는 반례 명령을 만들어 봅시다.

구체적으로, 아래의 `s₁`은 명령이 종료하고, 비밀 변수 Y를 0으로 만들어도 `s₁`에 아무 영향이 없도록 고릅니다. `s₂`는 명령이 무한히 반복하도록 고르는데, 그러면 `sme_com`으로 실행할 때도 `s₂`에서 여전히 무한히 반복하게 됩니다.

```coq (links := 116)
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
```

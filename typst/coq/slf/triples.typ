// Triples: 구조 추론 규칙: 이 판의 몫. 본문은 /common/slf/triples.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/slf/triples.typ": triples
#show: chapter
#let linked = link-table(read("triples.links.tsv"))

#let ids = (
  "Triples": <slf-Triples>,
  "첫 번째 훑어보기": <slf-Triples-lab155>,
  "프로그래밍 언어 구문의 형식화": <slf-Triples-lab156>,
  "값과 항": <slf-Triples-lab157>,
  "상태": <slf-Triples-lab158>,
  "치환": <slf-Triples-lab159>,
  "암묵적 타입과 강제 변환": <slf-Triples-lab160>,
  "LibSepReference에서 정의 불러오기": <slf-Triples-lab161>,
  "프로그래밍 언어 의미론의 형식화": <slf-Triples-lab162>,
  "표준 큰 걸음 의미론": <slf-Triples-lab163>,
  "옴니 큰 걸음 의미론": <slf-Triples-lab164>,
  "삼중쌍의 정의": <slf-Triples-lab165>,
  "구조 규칙": <slf-Triples-lab166>,
  "유도된 구조 규칙": <slf-Triples-lab167>,
  "더 자세히": <slf-Triples-lab170>,
  "귀결 규칙의 증명": <slf-Triples-lab171>,
  "프레임 규칙의 증명": <slf-Triples-lab172>,
  "추출 규칙의 증명": <slf-Triples-lab173>,
  "힙에 이름을 붙이는 규칙": <slf-Triples-lab175>,
  "선택 학습 자료": <slf-Triples-lab177>,
  "존재 양화에 대한 또 다른 구조 규칙": <slf-Triples-lab178>,
  "작은 걸음 의미론": <slf-Triples-lab181>,
  "작은 걸음과 옴니 큰 걸음의 동치": <slf-Triples-lab182>,
  "작은 걸음 기반 삼중쌍": <slf-Triples-lab189>,
  "준결정적 의미론을 위한 분리 논리 삼중쌍": <slf-Triples-lab190>,
  "역사적 배경": <slf-Triples-lab195>,
  "Hprop": <slf-Hprop>,
  "Himpl": <slf-Himpl>,
)

#let parts = (
  // Triples
  "Triples 1": ```coq
Set Implicit Arguments.
```,
  "Triples 2": [
그 결과 이제는 `hstar`, `hpure` 등의 정의를 펼칠 수 없습니다. 추론하려면 그 대신 `hstar_intro`와 `hstar_elim` 같은 도입 보조정리와 제거 보조정리를 사용해야 합니다. 이 보조정리들은 추상화를 강제하여, 증명이 분리 논리를 구성하는 데 쓰인 정의를 구체적으로 어떻게 골랐는지에 의존하지 않도록 보장합니다. 예를 들어 `\[P]`가 내부적으로 `fun` `h` `⇒` `h` `=` `empty` `∧` `P`로 구현되었는지, 아니면 `\∃` `(p:P),` `\[]`로 구현되었는지에 의존해서는 안 됩니다.
],
  "Triples 3": linked(1)[```coq
From SLF Require Export LibSepReference.
From SLF Require Basic.
```],
  // 첫 번째 훑어보기
  "첫 번째 훑어보기 1": [
이 장에서는 증명을 간결하게 쓰기 위해 TLC 택틱 몇 가지를 추가로 활용합니다. `applys`는 `eapply`의 강화판으로, 보조정리나 가설 하나와 그 뒤에 오는 임의 개수의 인자를 받아 그 인자들을 처음 맞는 자리부터 보조정리에 넘겨준다는 것을 #link(<slf-Himpl>)[Himpl] 장에서 보았음을 떠올려 봅시다. 예를 들어 `applys` `L` `x` `y`는 밑줄 기호를 적절한 개수만큼 넣은 `eapply` `(L` `_` `_` `..` `_` `x` `_` `_` `..` `_` `_` `y` `_` `_` `..)`와 동치입니다.
],
  "첫 번째 훑어보기 2": [
마찬가지로 `lets`, `forwards`, `specializes` 택틱을 써서 보조정리나 기존 가설을 인스턴스화할 수 있습니다.
],
  "첫 번째 훑어보기 3": [
- `lets` `H:` `L` `x` `y`는 `H`라는 이름의 가설을 도입하는데, 그 진술은 보조정리 `L`을 인자 `x`와 `y`로 특수화한 것입니다. 이는 밑줄 기호를 적절한 개수만큼 넣은 `generalize` `(L` `_` `_` `..` `_` `x` `_` `_` `..` `_` `_` `y);` `intros` `H`와 동치입니다.
- `forwards` `H:` `L` `x` `y`는 `lets`와 아주 비슷하지만, `L`의 모든 인자를 인스턴스화하려 한다는 점이 다릅니다. 이는 `generalize` `(L` `_` `_` `..` `_` `x` `_` `_` `..` `_` `_` `y` `_` `_` `..` `_` `_);` `intros` `H`와 동치입니다.
- `specializes` `H` `x` `y`는 기존 가설 `H`를 그 자리에서 특수화합니다. 이는 `lets` `H₂:` `H` `x` `y;` `clear` `H;` `rename` `H₂` `into` `H`와 동치입니다.
],
  // 프로그래밍 언어 구문의 형식화
  "프로그래밍 언어 구문의 형식화 1": [
이제부터 프로그래밍 언어 구문의 형식화를 소개합니다. 이 내용은 `LibSepReference` 파일 내용의 상당 부분에 해당합니다. 이 파일의 뒷부분에서는 `LibSepReference`의 정의를 참조하려 하는데, 그래야 분리 논리 연산자의 구성 전체를 복사해 붙여 넣지 않아도 되기 때문입니다. 이 연산자들은 `heap` 타입에 의존하고, 따라서 프로그램 값에 대응하는 `val` 타입에도 의존합니다. 그래서 아래에 제시하는 구문 정의는 모듈 안에 감싸 둡니다.
],
  "프로그래밍 언어 구문의 형식화 2": linked(2)[```coq
Module Syntax.
```],
  // 값과 항
  "값과 항 1": [
간결함을 위해 기본 연산은 몇 개만 포함합니다. 가변 상태를 다루는 `val_ref`, `val_get`, `val_set`, `val_free`, 간단한 산술 연산을 보여 주는 `val_add`, 부분 연산을 보여 주는 `val_div`, 그리고 비결정성을 보여 주는 `val_rand`입니다.
],
  "val": linked(3)[```coq
Inductive val : Type :=
  | val_unit : val
  | val_bool : bool → val
  | val_int : int → val
  | val_loc : loc → val
  | val_fun : var → trm → val
  | val_fix : var → var → trm → val
  | val_ref : val
  | val_get : val
  | val_set : val
  | val_free : val
  | val_add : val
  | val_div : val
  | val_rand : val
```],
  "값과 항 2": linked(4)[```coq
with trm : Type :=
  | trm_val : val → trm
  | trm_var : var → trm
  | trm_fun : var → trm → trm
  | trm_fix : var → var → trm → trm
  | trm_app : trm → trm → trm
  | trm_seq : trm → trm → trm
  | trm_let : var → trm → trm → trm
  | trm_if : trm → trm → trm → trm.
```],
  // 상태
  "heap": linked(5)[```coq
Definition heap : Type := fmap loc val.
```],
  "Inhab_val": linked(6)[```coq
Global Instance Inhab_val : Inhab val.
Proof using. apply (Inhab_of_val val_unit). Qed.
```],
  // 치환
  "subst": linked(7)[```coq
Fixpoint subst (y:var) (w:val) (t:trm) : trm :=
  let aux t := subst y w t in
  let if_y_eq x t₁ t₂ := if var_eq x y then t₁ else t₂ in
  match t with
  | trm_val v ⇒ trm_val v
  | trm_var x ⇒ if_y_eq x (trm_val w) t
  | trm_fun x t₁ ⇒ trm_fun x (if_y_eq x t₁ (aux t₁))
  | trm_fix f x t₁ ⇒ trm_fix f x (if_y_eq f t₁ (if_y_eq x t₁ (aux t₁)))
  | trm_app t₁ t₂ ⇒ trm_app (aux t₁) (aux t₂)
  | trm_seq t₁ t₂ ⇒ trm_seq  (aux t₁) (aux t₂)
  | trm_let x t₁ t₂ ⇒ trm_let x (aux t₁) (if_y_eq x t₂ (aux t₂))
  | trm_if t₀ t₁ t₂ ⇒ trm_if (aux t₀) (aux t₁) (aux t₂)
  end.
```],
  "치환 1": [
==== 암묵적 타입과 강제 변환 <slf-Triples-lab160>
],
  "치환 2": [
아래 평가 규칙을 읽기 쉽게 하려고 Rocq의 _암묵적 타입(implicit types)_과 _강제 변환(coercion)_을 활용합니다.
],
  "치환 3": [
먼저 Implicit Types 선언을 몇 개 둡니다. 예를 들어 첫 번째 명령은 이름이 문자 'b'로 시작하는 변수가 기본적으로 `bool` 타입임을 나타냅니다.
],
  "치환 4": linked(8)[```coq
Implicit Types b : bool.
Implicit Types v r : val.
Implicit Types t : trm.
```],
  "치환 5": linked(9)[```coq
Coercion val_loc : loc >-> val.
Coercion val_bool : bool >-> val.
Coercion val_int : Z >-> val.
```],
  "치환 6": linked(10)[```coq
Coercion trm_val : val >-> trm.
```],
  "치환 7": [
생성자 `trm_app`은 "Funclass" 강제 변환으로 선언합니다. 이 작은 마법 덕분에 `trm_app` `t₁` `t₂`를 줄여서 `t₁` `t₂`라고 쓸 수 있습니다. `trm_app`을 `trm` 타입의 "Funclass" 강제 변환으로 지정한다는 것은, `trm` 타입의 항 `t₁`이 함수처럼 인자에 적용되면 `t₁`을 `trm_app` `t₁`로 해석해야 한다는 뜻입니다.
],
  "치환 8": linked(11)[```coq
Coercion trm_app : trm >-> Funclass.
```],
  "치환 9": [
`trm_app`에 대한 "Funclass" 강제 변환은 반복해서 적용될 수 있습니다. Rocq는 식 `t₁` `t₂` `t₃`를 `(t₁` `t₂)` `t₃`로 파싱합니다. 첫 번째 적용 `t₁` `t₂`는 `trm_app` `t₁` `t₂`로 해석됩니다. 그 자체로 `trm` 타입을 갖는 이 식이 `t₃`에 적용됩니다. 따라서 `t₁` `t₂` `t₃`는 `trm_app` `(trm_app` `t₁` `t₂)` `t₃`로 해석됩니다.
],
  // LibSepReference에서 정의 불러오기
  "LibSepReference에서 정의 불러오기 1": [
구체적으로는 `Syntax` 모듈의 스코프를 닫고, `LibSepReference`의 정의들의 스코프로 다시 들어갑니다.
],
  "LibSepReference에서 정의 불러오기 2": linked(12)[```coq
End Syntax.

Implicit Types f : var.
Implicit Types b : bool.
Implicit Types p : loc.
Implicit Types n : int.
Implicit Types v w r : val.
Implicit Types t : trm.
Implicit Types h s : heap.
Implicit Types H : hprop.
```],
  // 프로그래밍 언어 의미론의 형식화
  // 표준 큰 걸음 의미론
  "big": linked(13)[```coq
Inductive big : heap → trm → heap → val → Prop :=
```],
  "표준 큰 걸음 의미론 1": linked(14)[```coq
  | big_val : ∀ s v,
      big s (trm_val v) s v
  | big_fun : ∀ s x t₁,
      big s (trm_fun x t₁) s (val_fun x t₁)
  | big_fix : ∀ s f x t₁,
      big s (trm_fix f x t₁) s (val_fix f x t₁)
```],
  "표준 큰 걸음 의미론 2": linked(15)[```coq
  | big_app_fun : ∀ s₁ s₂ v₁ v₂ x t₁ v,
      v₁ = val_fun x t₁ →
      big s₁ (subst x v₂ t₁) s₂ v →
      big s₁ (trm_app v₁ v₂) s₂ v
  | big_app_fix : ∀ s₁ s₂ v₁ v₂ f x t₁ v,
      v₁ = val_fix f x t₁ →
      big s₁ (subst x v₂ (subst f v₁ t₁)) s₂ v →
      big s₁ (trm_app v₁ v₂) s₂ v
```],
  "표준 큰 걸음 의미론 3": linked(16)[```coq
  | big_seq : ∀ s₁ s₂ s₃ t₁ t₂ v₁ v,
      big s₁ t₁ s₂ v₁ →
      big s₂ t₂ s₃ v →
      big s₁ (trm_seq t₁ t₂) s₃ v
  | big_let : ∀ s₁ s₂ s₃ x t₁ t₂ v₁ r,
      big s₁ t₁ s₂ v₁ →
      big s₂ (subst x v₁ t₂) s₃ r →
      big s₁ (trm_let x t₁ t₂) s₃ r
```],
  "표준 큰 걸음 의미론 4": linked(17)[```coq
  | big_if : ∀ s₁ s₂ b v t₁ t₂,
      big s₁ (if b then t₁ else t₂) s₂ v →
      big s₁ (trm_if (val_bool b) t₁ t₂) s₂ v
```],
  "표준 큰 걸음 의미론 5": linked(18)[```coq
  | big_add : ∀ s n₁ n₂,
      big s (val_add (val_int n₁) (val_int n₂)) s (val_int (n₁ + n₂))
  | big_div : ∀ s n₁ n₂,
      n₂ ≠ 0 →
      big s (val_div (val_int n₁) (val_int n₂)) s (val_int (Z.quot n₁ n₂))
  | big_rand : ∀ s n n₁,
      0 ≤ n₁ < n →
      big s (val_rand (val_int n)) s (val_int n₁)
```],
  "표준 큰 걸음 의미론 6": linked(19)[```coq
  | big_ref : ∀ s v p,
      ¬ Fmap.indom s p →
      big s (val_ref v) (Fmap.update s p v) (val_loc p)
  | big_get : ∀ s p,
      Fmap.indom s p →
      big s (val_get (val_loc p)) s (Fmap.read s p)
  | big_set : ∀ s p v,
      Fmap.indom s p →
      big s (val_set (val_loc p) v) (Fmap.update s p v) val_unit
  | big_free : ∀ s p,
      Fmap.indom s p →
      big s (val_free (val_loc p)) (Fmap.remove s p) val_unit.
```],
  // 옴니 큰 걸음 의미론
  "옴니 큰 걸음 의미론 1": linked(20)[```coq
Implicit Types Q : val→heap→Prop.
```],
  "eval": linked(21)[```coq
Inductive eval : heap → trm → (val→heap→Prop) → Prop :=
```],
  "옴니 큰 걸음 의미론 2": linked(22)[```coq
  | eval_val : ∀ s v Q,
      Q v s →
      eval s (trm_val v) Q
  | eval_fun : ∀ s x t₁ Q,
      Q (val_fun x t₁) s →
      eval s (trm_fun x t₁) Q
  | eval_fix : ∀ s f x t₁ Q,
      Q (val_fix f x t₁) s →
      eval s (trm_fix f x t₁) Q
```],
  "옴니 큰 걸음 의미론 3": linked(23)[```coq
  | eval_app_fun : ∀ s₁ v₁ v₂ x t₁ Q,
      v₁ = val_fun x t₁ →
      eval s₁ (subst x v₂ t₁) Q →
      eval s₁ (trm_app v₁ v₂) Q
  | eval_app_fix : ∀ s v₁ v₂ f x t₁ Q,
      v₁ = val_fix f x t₁ →
      eval s (subst x v₂ (subst f v₁ t₁)) Q →
      eval s (trm_app v₁ v₂) Q
```],
  "옴니 큰 걸음 의미론 4": linked(24)[```coq
  | eval_seq : ∀ Q₁ s t₁ t₂ Q,
      eval s t₁ Q₁ →
      (∀ v₁ s₂, Q₁ v₁ s₂ → eval s₂ t₂ Q) →
      eval s (trm_seq t₁ t₂) Q
  | eval_let : ∀ Q₁ s x t₁ t₂ Q,
      eval s t₁ Q₁ →
      (∀ v₁ s₂, Q₁ v₁ s₂ → eval s₂ (subst x v₁ t₂) Q) →
      eval s (trm_let x t₁ t₂) Q
```],
  "옴니 큰 걸음 의미론 5": linked(25)[```coq
  | eval_if : ∀ s (b:bool) t₁ t₂ Q,
      eval s (if b then t₁ else t₂) Q →
      eval s (trm_if (val_bool b) t₁ t₂) Q
```],
  "옴니 큰 걸음 의미론 6": linked(26)[```coq
  | eval_add : ∀ s n₁ n₂ Q,
      Q (val_int (n₁ + n₂)) s →
      eval s (val_add (val_int n₁) (val_int n₂)) Q
  | eval_div : ∀ s n₁ n₂ Q,
      n₂ ≠ 0 →
      Q (val_int (Z.quot n₁ n₂)) s →
      eval s (val_div (val_int n₁) (val_int n₂)) Q
  | eval_rand : ∀ s n Q,
      n > 0 →
      (∀ n₁, 0 ≤ n₁ < n → Q n₁ s) →
      eval s (val_rand (val_int n)) Q
```],
  "옴니 큰 걸음 의미론 7": linked(27)[```coq
  | eval_ref : ∀ s v Q,
      (∀ p, ¬ Fmap.indom s p →
          Q (val_loc p) (Fmap.update s p v)) →
      eval s (val_ref v) Q
  | eval_get : ∀ s p Q,
      Fmap.indom s p →
      Q (Fmap.read s p) s →
      eval s (val_get (val_loc p)) Q
  | eval_set : ∀ s p v Q,
      Fmap.indom s p →
      Q val_unit (Fmap.update s p v) →
      eval s (val_set (val_loc p) v) Q
  | eval_free : ∀ s p Q,
      Fmap.indom s p →
      Q val_unit (Fmap.remove s p) →
      eval s (val_free (val_loc p)) Q.
```],
  // 삼중쌍의 정의
  "triple": linked(28)[```coq
Definition triple (t:trm) (H:hprop) (Q:val→hprop) : Prop :=
  ∀ s, H s → eval s t Q.
```],
  // 구조 규칙
  "구조 규칙 1": linked(29)[```coq
Module StructuralRules.
```],
  "triple_frame": linked(30)[```coq
Parameter triple_frame : ∀ t H Q H',
  triple t H Q →
  triple t (H \* H') (Q \*+ H').
```],
  "triple_conseq": linked(31)[```coq
Parameter triple_conseq : ∀ t H' Q' H Q,
  triple t H' Q' →
  H ==> H' →
  Q' ===> Q →
  triple t H Q.
```],
  "triple_hpure": linked(32)[```coq
Parameter triple_hpure : ∀ t (P:Prop) H Q,
  (P → triple t H Q) →
  triple t (\[P] \* H) Q.
```],
  "triple_hexists": linked(33)[```coq
Parameter triple_hexists : ∀ t (A:Type) (J:A→hprop) Q,
  (∀ x, triple t (J x) Q) →
  triple t (\∃ x, J x) Q.
```],
  // 유도된 구조 규칙
  "triple_conseq_frame": linked(34)[```coq
Lemma triple_conseq_frame : ∀ H₂ H₁ Q₁ t H Q,
  triple t H₁ Q₁ →
  H ==> H₁ \* H₂ →
  Q₁ \*+ H₂ ===> Q →
  triple t H Q.
```],
  "연습문제 triple_conseq_frame": body => [
==== 연습문제: 별 1개, 표준, 특히 유용 (triple\_conseq\_frame) <slf-Triples-lab168>

#body
],
  "유도된 구조 규칙 1": ```coq
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```,
  "연습문제 triple_hpure'": body => [
==== 연습문제: 별 1개, 표준, 선택 (triple\_hpure') <slf-Triples-lab169>

#body
],
  "triple_hpure'": linked(35)[```coq
Lemma triple_hpure' : ∀ t (P:Prop) Q,
  (P → triple t \[] Q) →
  triple t \[P] Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "유도된 구조 규칙 2": linked(36)[```coq
End StructuralRules.
```],
  // 더 자세히
  // 귀결 규칙의 증명
  "eval_conseq": linked(37)[```coq
Lemma eval_conseq : ∀ s t Q₁ Q₂,
  eval s t Q₁ →
  Q₁ ===> Q₂ →
  eval s t Q₂.
Proof using.
  introv M W.
  asserts W': (∀ v h, Q₁ v h → Q₂ v h). { auto. } clear W.
  induction M; try solve [ constructors* ].
Qed.
```],
  "귀결 규칙의 증명 1": linked(38)[```coq
Lemma triple_conseq : ∀ t H' Q' H Q,
  triple t H' Q' →
  H ==> H' →
  Q' ===> Q →
  triple t H Q.
Proof using. unfolds triple. introv M MH MQ HF. applys* eval_conseq. Qed.
```],
  // 프레임 규칙의 증명
  "eval_frame": linked(39)[```coq
Lemma eval_frame : ∀ h₁ h₂ t Q,
  eval h₁ t Q →
  Fmap.disjoint h₁ h₂ →
  eval (h₁ \u h₂) t (Q \*+ (= h₂)).
```],
  "프레임 규칙의 증명 1": linked(40)[```coq
Proof using.
  introv M HD. gen h₂. induction M; intros;
    try solve [ hint hstar_intro; constructors* ].
    { rename M into M₁, H into M₂, IHM into IH₁, H₀ into IH₂.
    specializes IH₁ HD. applys eval_seq IH₁. introv HK.
    lets (h₁'&h₂'&K₁'&K₂'&KD&KU): hstar_inv HK. subst. applys* IH₂. }
  { rename M into M₁, H into M₂, IHM into IH₁, H₀ into IH₂.
    specializes IH₁ HD. applys eval_let IH₁. introv HK.
    lets (h₁'&h₂'&K₁'&K₂'&KD&KU): hstar_inv HK. subst. applys* IH₂. }
  { (* 할당에 관한 흥미로운 경우가 바로 여기입니다. *)
    rename H into M. applys eval_ref. intros p Hp.
    rewrite Fmap.indom_union_eq in Hp. rew_logic in Hp.
    destruct Hp as [Hp₁ Hp₂].
    rewrite* Fmap.update_union_not_r. applys hstar_intro.
    { applys* M. } { auto. } { applys* Fmap.disjoint_update_not_r. } }
  { applys eval_get. { rewrite* Fmap.indom_union_eq. }
    { rewrite* Fmap.read_union_l. applys* hstar_intro. } }
  { applys eval_set. { rewrite* Fmap.indom_union_eq. }
    { rewrite* Fmap.update_union_l. applys hstar_intro.
      { auto. } { auto. } { applys* Fmap.disjoint_update_l. } } }
  { applys eval_free. { rewrite* Fmap.indom_union_eq. }
    { rewrite* Fmap.remove_disjoint_union_l. applys hstar_intro.
      { auto. } { auto. } { applys* Fmap.disjoint_remove_l. } } }
Qed.
```],
  "프레임 규칙의 증명 2": linked(41)[```coq
Lemma triple_frame : ∀ t H Q H',
  triple t H Q →
  triple t (H \* H') (Q \*+ H').
Proof.
  introv M. intros h HF. lets (h₁&h₂&M₁&M₂&MD&MU): hstar_inv (rm HF).
  subst. specializes M M₁. applys eval_conseq.
  { applys eval_frame M MD. } { xsimpl. intros h' →. applys M₂. }
Qed.
```],
  // 추출 규칙의 증명
  "추출 규칙의 증명 1": linked(42)[```coq
Lemma triple_hpure : ∀ t (P:Prop) H Q,
  (P → triple t H Q) →
  triple t (\[P] \* H) Q.
Proof using.
  introv M. intros h (h₁&h₂&M₁&M₂&D&U). destruct M₁ as (M₁&HP).
  lets E: hempty_inv HP. subst. rewrite Fmap.union_empty_l. applys¬M.
Qed.
```],
  "연습문제 triple_hexists": body => [
==== 연습문제: 별 1개, 표준, 특히 유용 (triple\_hexists) <slf-Triples-lab174>

#body
],
  "추출 규칙의 증명 2": linked(43)[```coq
Lemma triple_hexists : ∀ t (A:Type) (J:A→hprop) Q,
  (∀ (x:A), triple t (J x) Q) →
  triple t (hexists J) Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 힙에 이름을 붙이는 규칙
  "연습문제 triple_named_heap": body => [
==== 연습문제: 별 1개, 표준, 선택 (triple\_named\_heap) <slf-Triples-lab176>

#body
],
  "triple_named_heap": linked(44)[```coq
Lemma triple_named_heap : ∀ t H Q,
  (∀ h, H h → triple t (= h) Q) →
  triple t H Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 선택 학습 자료
  // 존재 양화에 대한 또 다른 구조 규칙
  "존재 양화에 대한 또 다른 구조 규칙 1": linked(45)[```coq
Module AlternativeExistentialRule.
```],
  "연습문제 triple_hexists2": body => [
==== 연습문제: 별 2개, 표준, 특히 유용 (triple\_hexists2) <slf-Triples-lab179>

#body
],
  "triple_hexists2": linked(46)[```coq
Lemma triple_hexists2 : ∀ A (Hof:A→hprop) (Qof:A→val→hprop) t,
  (∀ x, triple t (Hof x) (Qof x)) →
  triple t (\∃ x, Hof x) (fun v ⇒ \∃ x, Qof x v).
Proof using. (* 여기를 채우세요 *) Admitted.

(*  *)
```],
  "연습문제 triple_hexists_of_triple_hexists2": body => [
==== 연습문제: 별 2개, 표준, 특히 유용 (triple\_hexists\_of\_triple\_hexists2) <slf-Triples-lab180>

#body
],
  "triple_hexists_of_triple_hexists2": linked(47)[```coq
Lemma triple_hexists_of_triple_hexists2 : ∀ t (A:Type) (Hof:A→hprop) Q,
  (∀ x, triple t (Hof x) Q) →
  triple t (\∃ x, Hof x) Q.
Proof using. (* 여기를 채우세요 *) Admitted.

(*  *)
```],
  "존재 양화에 대한 또 다른 구조 규칙 2": linked(48)[```coq
End AlternativeExistentialRule.
```],
  // 작은 걸음 의미론
  "step": linked(49)[```coq
Inductive step : heap → trm → heap → trm → Prop :=

(* 문맥 규칙 *)
| step_seq_ctx : ∀ s₁ s₂ t₁ t₁' t₂,
    step s₁ t₁ s₂ t₁' →
    step s₁ (trm_seq t₁ t₂) s₂ (trm_seq t₁' t₂)
| step_let_ctx : ∀ s₁ s₂ x t₁ t₁' t₂,
    step s₁ t₁ s₂ t₁' →
    step s₁ (trm_let x t₁ t₂) s₂ (trm_let x t₁' t₂)

(* 축약 *)
| step_fun : ∀ s x t₁,
    step s (trm_fun x t₁) s (val_fun x t₁)
| step_fix : ∀ s f x t₁,
    step s (trm_fix f x t₁) s (val_fix f x t₁)
| step_app_fun : ∀ s v₁ v₂ x t₁,
    v₁ = val_fun x t₁ →
    step s (trm_app v₁ v₂) s (subst x v₂ t₁)
| step_app_fix : ∀ s v₁ v₂ f x t₁,
    v₁ = val_fix f x t₁ →
    step s (trm_app v₁ v₂) s (subst x v₂ (subst f v₁ t₁))
| step_if : ∀ s b t₁ t₂,
    step s (trm_if (val_bool b) t₁ t₂) s (if b then t₁ else t₂)
| step_seq : ∀ s t₂ v₁,
    step s (trm_seq v₁ t₂) s t₂
| step_let : ∀ s x t₂ v₁,
    step s (trm_let x v₁ t₂) s (subst x v₁ t₂)

(* 기본 연산 *)
| step_add : ∀ s n₁ n₂,
    step s (val_add (val_int n₁) (val_int n₂)) s (val_int (n₁ + n₂))
| step_div : ∀ s n₁ n₂,
    n₂ ≠ 0 →
    step s (val_div (val_int n₁) (val_int n₂)) s (Z.quot n₁ n₂)
| step_rand : ∀ s n n₁,
    0 ≤ n₁ < n →
    step s (val_rand (val_int n)) s (val_int n₁)
| step_ref : ∀ s v p,
    ¬ Fmap.indom s p →
    step s (val_ref v) (Fmap.update s p v) (val_loc p)
| step_get : ∀ s p,
    Fmap.indom s p →
    step s (val_get (val_loc p)) s (Fmap.read s p)
| step_set : ∀ s p v,
    Fmap.indom s p →
    step s (val_set (val_loc p) v) (Fmap.update s p v) val_unit
| step_free : ∀ s p,
    Fmap.indom s p →
    step s (val_free (val_loc p)) (Fmap.remove s p) val_unit.
```],
  "steps": linked(50)[```coq
Inductive steps : heap → trm → heap → trm → Prop :=
  | steps_refl : ∀ s t,
      steps s t s t
  | steps_step : ∀ s₁ s₂ s₃ t₁ t₂ t₃,
      step s₁ t₁ s₂ t₂ →
      steps s₂ t₂ s₃ t₃ →
      steps s₁ t₁ s₃ t₃.

Lemma steps_of_step : ∀ s₁ s₂ t₁ t₂,
  step s₁ t₁ s₂ t₂ →
  steps s₁ t₁ s₂ t₂.
Proof using. introv M. applys steps_step M. applys steps_refl. Qed.

Lemma steps_trans : ∀ s₁ s₂ s₃ t₁ t₂ t₃,
  steps s₁ t₁ s₂ t₂ →
  steps s₂ t₂ s₃ t₃ →
  steps s₁ t₁ s₃ t₃.
Proof using.
  introv M₁. induction M₁; introv M₂. { auto. } { constructors*. }
Qed.
```],
  "trm_is_val": linked(51)[```coq
Definition trm_is_val (t:trm) : Prop :=
  match t with trm_val v ⇒ True | _ ⇒ False end.
```],
  "reducible": linked(52)[```coq
Definition reducible (s:heap) (t:trm) : Prop :=
  ∃ s' t', step s t s' t'.
```],
  "reducible_val_inv": linked(53)[```coq
Lemma reducible_val_inv : ∀ s v,
  ¬ reducible s v.
Proof using. introv (s'&t'&M). inverts M. Qed.
```],
  "notstuck": linked(54)[```coq
Definition notstuck (s:heap) (t:trm) : Prop :=
  trm_is_val t ∨ reducible s t.
```],
  // 작은 걸음과 옴니 큰 걸음의 동치
  "terminates": linked(55)[```coq
Inductive terminates : heap→trm→Prop :=
  | terminates_step : ∀ s t,
      (∀ s' t', step s t s' t' → terminates s' t') →
      terminates s t.
```],
  "safe": linked(56)[```coq
Definition safe (s:heap) (t:trm) : Prop :=
  ∀ s' t', steps s t s' t' → notstuck s' t'.
```],
  "correct": linked(57)[```coq
Definition correct (s:heap) (t:trm) (Q:val→hprop) : Prop :=
  ∀ s' v, steps s t s' v → Q v s'.
```],
  "작은 걸음과 옴니 큰 걸음의 동치 1": ```coq
triple t H Q →
∀ s, H s → terminates s t ∧ safe s t ∧ correct s t Q.
```,
  "seval": linked(58)[```coq
Inductive seval : heap→trm->(val→hprop)->Prop :=
  | seval_val : ∀ s v Q,
      Q v s →
      seval s v Q
  | seval_step : ∀ s t Q,
      reducible s t → (* (exists s' t', step s t s' t') *)
      (∀ s' t', step s t s' t' → seval s' t' Q) →
      seval s t Q.
```],
  "연습문제 seval_val_inv": body => [
==== 연습문제: 별 2개, 표준, 선택 (seval\_val\_inv) <slf-Triples-lab183>

#body
],
  "seval_val_inv": linked(59)[```coq
Lemma seval_val_inv : ∀ s v Q,
  seval s v Q →
  Q v s.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 seval_terminates": body => [
==== 연습문제: 별 2개, 표준, 특히 유용 (seval\_terminates) <slf-Triples-lab184>

#body
],
  "seval_terminates": linked(60)[```coq
Lemma seval_terminates : ∀ s t Q,
  seval s t Q →
  terminates s t.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 seval_safe": body => [
==== 연습문제: 별 3개, 표준, 특히 유용 (seval\_safe) <slf-Triples-lab185>

#body
],
  "seval_safe": linked(61)[```coq
Lemma seval_safe : ∀ s t Q,
  seval s t Q →
  safe s t.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 seval_correct": body => [
==== 연습문제: 별 3개, 표준, 특히 유용 (seval\_correct) <slf-Triples-lab186>

#body
],
  "seval_correct": linked(62)[```coq
Lemma seval_correct : ∀ s t Q,
  seval s t Q →
  correct s t Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "seval_sound": linked(63)[```coq
Lemma seval_sound : ∀ s t Q,
  seval s t Q →
  terminates s t ∧ safe s t ∧ correct s t Q.
Proof using.
  introv M. splits.
  { applys* seval_terminates. }
  { applys* seval_safe. }
  { applys* seval_correct. }
Qed.
```],
  "seval_fun": linked(64)[```coq
Lemma seval_fun : ∀ s x t₁ Q,
  Q (val_fun x t₁) s →
  seval s (trm_fun x t₁) Q.
Proof using.
  introv M. applys seval_step.
  { do 2 esplit. constructor. }
  { introv R. inverts R. { applys seval_val. applys M. } }
Qed.

Lemma seval_fix : ∀ s f x t₁ Q,
  Q (val_fix f x t₁) s →
  seval s (trm_fix f x t₁) Q.
Proof using.
  introv M. applys seval_step.
  { do 2 esplit. constructor. }
  { introv R. inverts R. { applys seval_val. applys M. } }
Qed.

Lemma seval_app_fun : ∀ s x v₁ v₂ t₁ Q,
  v₁ = val_fun x t₁ →
  seval s (subst x v₂ t₁) Q →
  seval s (trm_app v₁ v₂) Q.
Proof using.
  introv E M. applys seval_step.
  { do 2 esplit. applys* step_app_fun. }
  { introv R. invert R; try solve [intros; false]. introv → → → → → R. inverts E. applys M. }
Qed.

Lemma seval_app_fix : ∀ s f x v₁ v₂ t₁ Q,
  v₁ = val_fix f x t₁ →
  seval s (subst x v₂ (subst f v₁ t₁)) Q →
  seval s (trm_app v₁ v₂) Q.
Proof using.
  introv E M. applys seval_step.
  { do 2 esplit. applys* step_app_fix. }
  { introv R. invert R; try solve [intros; false]. introv → → → → → R. inverts E. applys M. }
Qed.
```],
  "연습문제 seval_seq": body => [
==== 연습문제: 별 5개, 표준, 특히 유용 (seval\_seq) <slf-Triples-lab187>

#body
],
  "seval_seq": linked(65)[```coq
Lemma seval_seq : ∀ s t₁ t₂ Q₁ Q,
  seval s t₁ Q₁ →
  (∀ s₁ v₁, Q₁ v₁ s₁ → seval s₁ t₂ Q) →
  seval s (trm_seq t₁ t₂) Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 seval_let": body => [
==== 연습문제: 별 5개, 표준, 선택 (seval\_let) <slf-Triples-lab188>

#body
],
  "seval_let": linked(66)[```coq
Lemma seval_let : ∀ s x t₁ t₂ Q₁ Q,
  seval s t₁ Q₁ →
  (∀ s₁ v₁, Q₁ v₁ s₁ → seval s₁ (subst x v₁ t₂) Q) →
  seval s (trm_let x t₁ t₂) Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "seval_if": linked(67)[```coq
Lemma seval_if : ∀ s b t₁ t₂ Q,
  seval s (if b then t₁ else t₂) Q →
  seval s (trm_if b t₁ t₂) Q.
Proof using.
  introv M. applys seval_step.
  { do 2 esplit. constructors*. }
  { introv R. inverts R; tryfalse. { applys M. } }
Qed.
```],
  "seval_of_eval": linked(68)[```coq
Lemma seval_of_eval : ∀ s t Q,
  eval s t Q →
  seval s t Q.
Proof using.
  introv M. induction M.
  { applys* seval_val. }
  { applys* seval_fun. }
  { applys* seval_fix. }
  { applys* seval_app_fun. }
  { applys* seval_app_fix. }
  { applys* seval_seq. }
  { applys* seval_let. }
  { applys* seval_if. }
  { applys seval_step.
    { do 2 esplit. applys* step_add. }
    { introv K. inverts K. applys* seval_val. } }
  { applys seval_step.
    { do 2 esplit. applys* step_div. }
    { introv K. inverts K. applys* seval_val. } }
  { applys seval_step.
    { do 2 esplit. applys* step_rand 0. math. }
    { introv K. inverts K; tryfalse. applys* seval_val. } }
  { applys seval_step.
    { forwards¬(p&D&N): (exists_fresh null s).
      do 2 esplit. applys* step_ref. }
    { introv K. inverts K; tryfalse. applys* seval_val. } }
  { applys seval_step.
    { do 2 esplit. applys* step_get. }
    { introv K. inverts K; tryfalse. applys* seval_val. } }
  { applys seval_step.
    { do 2 esplit. applys* step_set. }
    { introv K. inverts K; tryfalse. applys* seval_val. } }
  { applys seval_step.
    { do 2 esplit. applys* step_free. }
    { introv K. inverts K; tryfalse. applys* seval_val. } }
Qed.
```],
  "soundness_small_step": linked(69)[```coq
Lemma soundness_small_step : ∀ t H Q,
  triple t H Q →
  ∀ s, H s → terminates s t ∧ safe s t ∧ correct s t Q.
Proof using.
  unfold triple. introv M Hs. specializes M Hs.
  lets R: seval_of_eval M. applys seval_sound R.
Qed.
```],
  // 작은 걸음 기반 삼중쌍
  "striple": linked(70)[```coq
Definition striple (t:trm) (H:hprop) (Q:val→hprop) : Prop :=
  ∀ (s:heap), H s → seval s t Q.
```],
  "striple_sound": linked(71)[```coq
Lemma striple_sound : ∀ t H Q,
  striple t H Q →
  ∀ s, H s → terminates s t ∧ safe s t ∧ correct s t Q.
Proof using. introv M Hs. specializes M Hs. applys seval_sound M. Qed.
```],
  "seval_conseq": linked(72)[```coq
Lemma seval_conseq : ∀ s t Q Q',
  seval s t Q' →
  Q' ===> Q →
  seval s t Q.
Proof using.
  introv M WQ. induction M.
  { applys seval_val. applys* WQ. }
  { rename H₁ into IH.
    applys seval_step.
    { auto. }
    { introv HR. applys* IH. } }
Qed.
```],
  "striple_conseq": linked(73)[```coq
Lemma striple_conseq : ∀ t H' Q' H Q,
  striple t H' Q' →
  H ==> H' →
  Q' ===> Q →
  striple t H Q.
Proof using.
  introv M MH MQ HF. applys seval_conseq M MQ. applys* MH.
Qed.
```],
  "seval_frame": linked(74)[```coq
Section stepsFrame.
Hint Constructors step.

Lemma seval_frame : ∀ h₁ h₂ t Q,
  seval h₁ t Q →
  Fmap.disjoint h₁ h₂ →
  seval (h₁ \u h₂) t (Q \*+ (= h₂)).
Proof using.
  introv M HD. gen h₂. induction M; intros.
  { applys seval_val. applys* hstar_intro. }
  { rename H into M₁, H₀ into M₂, H₁ into IH₂.
    applys seval_step.
    { unfolds reducible. clear M₂ IH₂. destruct M₁ as (s'&t'&R).
      induction R; tryfalse; try solve [ do 2 esplit; constructors* ].
      { forwards* (s'&t'&R'): IHR. }
      { forwards* (s'&t'&R'): IHR. }
      { lets (p'&F&_): exists_fresh null (Fmap.union s h₂). do 2 esplit.
        applys step_ref v p'. eauto. }
      { do 2 esplit. applys step_get. applys* Fmap.indom_union_l. }
      { do 2 esplit. applys step_set. applys* Fmap.indom_union_l. }
      { do 2 esplit. applys step_free. applys* Fmap.indom_union_l. } }
    { introv R. cuts (s₁'&E'&D'&R'):
        (∃ s₁', s' = s₁' \u h₂ ∧ Fmap.disjoint s₁' h₂ ∧ step s t s₁' t').
      { subst. applys* IH₂. }
      clear M₂ IH₂.
      gen_eq su: (s \u h₂). gen s.
      unfolds reducible. induction R; intros; subst; eauto.
      { destruct M₁ as (s₀&t₀&R₀).
        rename R into R₁. forwards* (s₁'&E&D&R₁'): IHR s.
        { inverts R₀. { eauto. } { inverts R₁. } } }
      { destruct M₁ as (s₀&t₀&R₀).
        rename R into R₁. forwards* (s₁'&E&D&R₁'): IHR s.
        { inverts R₀. { eauto. } { inverts R₁. } } }
      { rename H into D. rewrite Fmap.indom_union_eq in D. rew_logic in D.
        destruct D as (D₁&D₂). esplit. splits.
        { rewrite* Fmap.update_union_not_r. }
        { applys* Fmap.disjoint_update_not_r. }
        { eauto. } }
      { destruct M₁ as (se&te&Re). inverts Re; tryfalse.
        rewrite* Fmap.read_union_l. }
      { destruct M₁ as (se&te&Re). inverts Re; tryfalse. esplit. splits.
        { rewrite* Fmap.update_union_l. }
        { applys* Fmap.disjoint_update_l. }
        { eauto. } }
      { destruct M₁ as (se&te&Re). inverts Re; tryfalse. esplit. splits.
        { rewrite* remove_disjoint_union_l. }
        { applys* Fmap.disjoint_remove_l. }
        { eauto. } } } }
Qed.

End stepsFrame.
```],
  "striple_frame": linked(75)[```coq
Lemma striple_frame : ∀ t H Q H',
  striple t H Q →
  striple t (H \* H') (Q \*+ H').
Proof.
  introv M. intros h HF. lets (h₁&h₂&M₁&M₂&MD&MU): hstar_inv (rm HF).
  subst. specializes M M₁. applys seval_conseq.
  { applys seval_frame M MD. } { xsimpl. intros h' →. applys M₂. }
Qed.
```],
  // 준결정적 의미론을 위한 분리 논리 삼중쌍
  "준결정적 의미론을 위한 분리 논리 삼중쌍 1": linked(76)[```coq
Module BakedInFrame.
```],
  "beval": linked(77)[```coq
Parameter beval : heap → trm → heap → val → Prop.
```],
  "hoare": linked(78)[```coq
Definition hoare (t:trm) (H:hprop) (Q:val→hprop) : Prop :=
  ∀ (s:heap), H s →
  ∃ (s':heap) (v:val), beval s t s' v ∧ Q v s'.
```],
  "연습문제 hoare_conseq": body => [
==== 연습문제: 별 2개, 표준, 특히 유용 (hoare\_conseq) <slf-Triples-lab191>

#body
],
  "hoare_conseq": linked(79)[```coq
Lemma hoare_conseq : ∀ t H Q H' Q',
  hoare t H' Q' →
  H ==> H' →
  Q' ===> Q →
  hoare t H Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "btriple": linked(80)[```coq
Definition btriple (t:trm) (H:hprop) (Q:val→hprop) : Prop :=
  ∀ (H':hprop), hoare t (H \* H') (Q \*+ H').
```],
  "연습문제 btriple_frame": body => [
==== 연습문제: 별 3개, 표준, 특히 유용 (btriple\_frame) <slf-Triples-lab192>

#body
],
  "btriple_frame": linked(81)[```coq
Lemma btriple_frame : ∀ t H Q H',
  btriple t H Q →
  btriple t (H \* H') (Q \*+ H').
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "btriple_lowlevel": linked(82)[```coq
Definition btriple_lowlevel (t:trm) (H:hprop) (Q:val→hprop) : Prop :=
  ∀ h₁ h₂,
  Fmap.disjoint h₁ h₂ →
  H h₁ →
  ∃ h₁' v,
       Fmap.disjoint h₁' h₂
    ∧ beval (h₁ \u h₂) t (h₁' \u h₂) v
    ∧ Q v h₁'.
```],
  "btriple_iff_btriple_lowlevel": linked(83)[```coq
Lemma btriple_iff_btriple_lowlevel : ∀ t H Q,
  btriple t H Q ↔ btriple_lowlevel t H Q.
Proof using.
  unfold triple, btriple_lowlevel, hoare. iff M.
  { introv D P₁.
    forwards (h'&v&HR&HQ): M (=h₂) (h₁ \u h₂). { applys* hstar_intro. }
    destruct HQ as (h₁'&h₂'&N₀&N₁&N₂&N₃). subst.
    ∃ h₁' v. auto. }
  { intros H' h. introv (h₁&h₂&N₁&N₂&D&U).
    forwards (h₁'&v&D'&HR&HQ): M h₁ h₂; auto. subst.
    ∃ (h₁' \u h₂) v. split. { eauto. } { applys* hstar_intro. } }
Qed.
```],
  "beval_let": linked(84)[```coq
Parameter beval_let : ∀ s₁ s₂ s₃ v₁ v₂ x t₁ t₂,
  beval s₁ t₁ s₂ v₁ →
  beval s₂ (subst x v₁ t₂) s₃ v₂ →
  beval s₁ (trm_let x t₁ t₂) s₃ v₂.
```],
  "연습문제 hoare_let": body => [
==== 연습문제: 별 3개, 표준, 특히 유용 (hoare\_let) <slf-Triples-lab193>

#body
],
  "hoare_let": linked(85)[```coq
Lemma hoare_let : ∀ x t₁ t₂ H Q Q₁,
  hoare t₁ H Q₁ →
  (∀ v, hoare (subst x v t₂) (Q₁ v) Q) →
  hoare (trm_let x t₁ t₂) H Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 btriple_let": body => [
==== 연습문제: 별 3개, 표준, 특히 유용 (btriple\_let) <slf-Triples-lab194>

#body
],
  "btriple_let": linked(86)[```coq
Lemma btriple_let : ∀ x t₁ t₂ Q₁ H Q,
  btriple t₁ H Q₁ →
  (∀ v₁, btriple (subst x v₁ t₂) (Q₁ v₁) Q) →
  btriple (trm_let x t₁ t₂) H Q.
Proof using. (* 여기를 채우세요 *) Admitted.
☐
```],
  "준결정적 의미론을 위한 분리 논리 삼중쌍 2": linked(87)[```coq
End BakedInFrame.
```],
  // 역사적 배경
  "역사적 배경 1": ```coq
(* 2026-08-24 10:09 *)
```,
  // Lean 판에 처음에 없던 장으로 가는 링크 (Lean 판은 그 장이 들어오기 전까지 글자만 씁니다)
  "링크 slf-Rules": body => link(<slf-Rules>, body),
  "링크 slf-WPsem": body => link(<slf-WPsem>, body),
  "링크 slf-Bib-Chargu_e9_raud-et_al_2023": body => link(<slf-Bib-Chargu_e9_raud-et_al_2023>, body),
  "링크 slf-Bib-Sch_e4_fer-et_al_2016": body => link(<slf-Bib-Sch_e4_fer-et_al_2016>, body),
  "링크 slf-Bib-Birkedal_2c_-Torp-Smith_and_Yang_2006": body => link(<slf-Bib-Birkedal_2c_-Torp-Smith_and_Yang_2006>, body),
)

#triples(..side(ids, parts))

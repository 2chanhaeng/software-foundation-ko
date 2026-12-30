// AltAuto: 자동화를 간결하게 다루기: 이 판의 몫. 본문은 /common/lf/altauto.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/lf/altauto.typ": altauto
#show: chapter
#let linked = link-table(read("altauto.links.tsv"))

#let ids = (
  "AltAuto": <lf-AltAuto>,
  "택티컬": <lf-AltAuto-lab515>,
  "try 택티컬": <lf-AltAuto-lab516>,
  "순차 택티컬 ; (단순한 형태)": <lf-AltAuto-lab517>,
  "순차 택티컬 ; (국소적 형태)": <lf-AltAuto-lab519>,
  "repeat 택티컬": <lf-AltAuto-lab521>,
  "최적화 연습문제": <lf-AltAuto-lab523>,
  "이름을 언급할 필요가 없게 해 주는 택틱": <lf-AltAuto-lab525>,
  "assumption 택틱": <lf-AltAuto-lab526>,
  "contradiction 택틱": <lf-AltAuto-lab527>,
  "subst 택틱": <lf-AltAuto-lab528>,
  "constructor 택틱": <lf-AltAuto-lab529>,
  "자동 해결기": <lf-AltAuto-lab530>,
  "선형 정수 산술: lia 택틱": <lf-AltAuto-lab531>,
  "등식: congruence 택틱": <lf-AltAuto-lab532>,
  "명제: intuition 택틱": <lf-AltAuto-lab533>,
  "자동 해결기 연습문제": <lf-AltAuto-lab534>,
  "탐색 택틱": <lf-AltAuto-lab536>,
  "auto 택틱": <lf-AltAuto-lab537>,
  "eauto 변형": <lf-AltAuto-lab541>,
  "Ltac: 택틱 언어": <lf-AltAuto-lab542>,
  "Ltac 함수": <lf-AltAuto-lab543>,
  "Ltac 패턴 매칭": <lf-AltAuto-lab546>,
  "match goal로 항진식 증명하기": <lf-AltAuto-lab547>,
  "복습": <lf-AltAuto-lab549>,
  "Basics": <lf-Basics>,
)

#let parts = (
  // AltAuto
  "AltAuto 1": [
지금까지 우리는 Rocq 택틱 가운데 극히 일부만으로 모든 증명을 해 왔고, 증명의 일부를 자동으로 구성해 주는 Rocq의 강력한 기능은 완전히 무시해 왔습니다. 이 기능에 익숙해지려면 품이 좀 듭니다. Rocq의 자동화는 일종의 전동 공구이기 때문입니다. 하지만 일단 익숙해지면 지루하고 반복적인 저수준 세부 사항에 파묻히지 않고도 더 복잡한 정의와 더 흥미로운 성질로 작업 규모를 키울 수 있습니다.
],
  "AltAuto 2": [
- 택틱을 조합할 수 있게 해 주는 _택티컬_
- 가설 이름을 다루는 일을 덜 번거롭고 더 유지보수하기 쉽게 해 주는 새 택틱
- 제한된 부류의 정리를 사람의 도움 없이 증명할 수 있는 _자동 해결기_
- `auto` 택틱을 이용한 _증명 탐색_
- 택틱을 작성하는 _Ltac_ 언어
],
  "AltAuto 3": [
이 장은 #link(<lf-Imp>)[Imp] 장과 #link(<lf-Auto>)[Auto] 장을 함께 공부하는 것의 대안입니다. 그 두 장도 자동화에 관해 대략 같은 내용을 다루지만, 프로그래밍 언어 메타이론의 맥락에서 다룹니다. `auto`를 더 깊이 다룬 내용은 _Programming Language Foundations_의 #xlink(<plf-UseAuto>)[UseAuto] 장에서 찾을 수 있습니다.
],
  "AltAuto 4": linked(1)[```coq
Set Warnings "-notation-overridden,-notation-incompatible-prefix".
From Stdlib Require Import Arith List.
From LF Require Import IndProp.
```],
  "AltAuto 5": [
자동화의 이점을 간단히 보여 주기 위해, #link(<lf-IndProp>)[IndProp]에서 형식화했던 정규 표현식에 관한 문제를 하나 더 살펴봅시다. 주어진 문자열 집합은 여러 가지 서로 다른 정규 표현식으로 나타낼 수 있습니다. 예를 들어 `App` `EmptyString` `re`는 `re`와 정확히 같은 문자열들에 매치됩니다. 이 사실을 정규 표현식 전체에 걸쳐 적용하여, 임의의 정규 표현식을 더 단순할 수도 있는 정규 표현식으로 "최적화"하는 함수를 작성할 수 있습니다. (단순하게 하기 위해, 이 함수는 다른 최적화의 결과로 생겨나는 식은 최적화하지 않는다는 점에 유의하세요.)
],
  "re_opt_e": linked(2)[```coq
Fixpoint re_opt_e {T:Type} (re: reg_exp T) : reg_exp T :=
  match re with
  | App EmptyStr re₂ ⇒ re_opt_e re₂
  | App re₁ re₂ ⇒ App (re_opt_e re₁) (re_opt_e re₂)
  | Union re₁ re₂ ⇒ Union (re_opt_e re₁) (re_opt_e re₂)
  | Star re ⇒ Star (re_opt_e re)
  | _ ⇒ re
  end.
```],
  "re_opt_e_match": linked(3)[```coq
Lemma re_opt_e_match : ∀ T (re: reg_exp T) s,
  s =~ re → s =~ re_opt_e re.
Proof.
  intros T re s M.
  induction M
    as [| x'
        | s₁ re₁ s₂ re₂ Hmatch1 IH₁ Hmatch2 IH₂
        | s₁ re₁ re₂ Hmatch IH | s₂ re₁ re₂ Hmatch IH
        | re | s₁ s₂ re Hmatch1 IH₁ Hmatch2 IH₂].
  - (* MEmpty *) simpl. apply MEmpty.
  - (* MChar *) simpl. apply MChar.
  - (* MApp *) simpl.
    destruct re₁.
    + apply MApp.
      × apply IH₁.
      × apply IH₂.
    + inversion Hmatch1. simpl. apply IH₂.
    + apply MApp.
      × apply IH₁.
      × apply IH₂.
    + apply MApp.
      × apply IH₁.
      × apply IH₂.
    + apply MApp.
      × apply IH₁.
      × apply IH₂.
    + apply MApp.
      × apply IH₁.
      × apply IH₂.
  - (* MUnionL *) simpl. apply MUnionL. apply IH.
  - (* MUnionR *) simpl. apply MUnionR. apply IH.
  - (* MStar0 *) simpl. apply MStar0.
  - (* MStarApp *) simpl. apply MStarApp.
    × apply IH₁.
    × apply IH₂.
Qed.
```],
  "AltAuto 6": [
이 증명에는 짜증스러울 만큼 반복이 많습니다. 게다가 최적화 함수를 확장해 다른 비슷한 재작성 기회까지 처리하려 한다면 이는 정말로 골칫거리가 되기 시작할 것입니다. 이 증명은 _택티컬_로 간결하게 다듬을 수 있는데, 바로 다음에 이것을 살펴보겠습니다.
],
  "AltAuto 7": [
== 택티컬 <lf-AltAuto-lab515>
],
  "AltAuto 8": [
_택티컬_은 다른 택틱을 인자로 받는 택틱입니다. 굳이 말하자면 "고차 택틱"인 셈입니다.
],
  "AltAuto 9": [
=== `try` 택티컬 <lf-AltAuto-lab516>
],
  "silly1": linked(4)[```coq
Theorem silly1 : ∀ n, 1 + n = S n.
Proof. try reflexivity. (* 그냥 reflexivity를 수행합니다 *) Qed.

Theorem silly2 : ∀ (P : Prop), P → P.
Proof.
  intros P HP.
  Fail reflexivity.
  try reflexivity. (* 증명 상태는 바뀌지 않습니다 *)
  apply HP.
Qed.
```],
  "AltAuto 10": [
이렇게 완전히 수동으로 하는 증명에서는 굳이 `try`를 쓸 이유가 없지만, 다음에 소개할 `;` 택티컬과 함께 쓰면 자동화된 증명을 할 때 매우 유용합니다.
],
  "AltAuto 11": [
=== 순차 택티컬 `;` (단순한 형태) <lf-AltAuto-lab517>
],
  "AltAuto 12": [
가장 흔한 형태의 순차 택티컬은 세미콜론 `;`으로 쓰며, 택틱 두 개를 인자로 받습니다. 복합 택틱 `T;` `T'`는 먼저 `T`를 수행한 다음, `T`가 만들어 낸 _각 하위 목표_에 `T'`를 수행합니다.
],
  "simple_semi": linked(5)[```coq
Lemma simple_semi : ∀ n, (n + 1 =? 0) = false.
Proof.
  intros n.
  destruct n eqn:E.
    (* 하위 목표가 두 개 남는데, 둘 다 똑같은 방법으로 해결됩니다...  *)
    - (* n=0 *) simpl. reflexivity.
    - (* n=Sn' *) simpl. reflexivity.
Qed.
```],
  "AltAuto 13": [
`;` 택티컬을 사용하면 이 증명을 단순하게 만들 수 있습니다.
],
  "simple_semi'": linked(6)[```coq
Lemma simple_semi' : ∀ n, (n + 1 =? 0) = false.
Proof.
  intros n.
  (* 현재 목표를 destruct하고 *)
  destruct n;
  (* 그렇게 생긴 각 하위 목표에 simpl을 한 뒤 *)
  simpl;
  (* 그렇게 생긴 각 하위 목표에 reflexivity를 수행합니다 *)
  reflexivity.
Qed.
```],
  "AltAuto 14": [
더 간결하게 쓸 수도 있습니다. `intro`는 `destruct`가 대신할 수 있고, `simpl`은 생략할 수 있습니다.
],
  "simple_semi''": linked(7)[```coq
Lemma simple_semi'' : ∀ n, (n + 1 =? 0) = false.
Proof.
  destruct n; reflexivity.
Qed.
```],
  "연습문제 try_sequence": body => [
==== 연습문제: 별 3개, 표준 (try\_sequence) <lf-AltAuto-lab518>

#body
],
  "AltAuto 15": [
`try`와 `;`를 사용해 다음 정리들을 증명하세요. 위의 `simple_semi''`처럼 각 증명 스크립트는 택틱의 순차 `t₁;` `...;` `tn.` 하나여야 하며, `Proof.`와 `Qed.` 사이에는 마침표가 하나만 있어야 합니다. 이런 증명을 "한 방(one shot)" 증명이라고 부릅시다.
],
  "andb_eq_orb": linked(8)[```coq
Theorem andb_eq_orb :
  ∀ (b c : bool),
  (andb b c = orb b c) →
  b = c.
Proof. (* 여기를 채우세요 *) Admitted.

Theorem add_assoc : ∀ n m p : nat,
    n + (m + p) = (n + m) + p.
Proof. (* 여기를 채우세요 *) Admitted.

Fixpoint nonzeros (lst : list nat) :=
  match lst with
  | [] ⇒ []
  | 0 :: t ⇒ nonzeros t
  | h :: t ⇒ h :: nonzeros t
  end.

Lemma nonzeros_app : ∀ lst1 lst2 : list nat,
  nonzeros (lst1 ++ lst2) = (nonzeros lst1) ++ (nonzeros lst2).
Proof. (* 여기를 채우세요 *) Admitted.
☐
```],
  "re_opt_e_match'": linked(9)[```coq
Lemma re_opt_e_match' : ∀ T (re: reg_exp T) s,
  s =~ re → s =~ re_opt_e re.
Proof.
  intros T re s M.
  induction M
    as [| x'
        | s₁ re₁ s₂ re₂ Hmatch1 IH₁ Hmatch2 IH₂
        | s₁ re₁ re₂ Hmatch IH | s₂ re₁ re₂ Hmatch IH
        | re | s₁ s₂ re Hmatch1 IH₁ Hmatch2 IH₂];
    (* 여기서 모든 경우에 simpl을 수행합니다: *)
    simpl.
  - (* MEmpty *) apply MEmpty.
  - (* MChar *) apply MChar.
  - (* MApp *)
    destruct re₁;
    (* 대부분의 경우는 같은 공식으로 해결됩니다.  apply
       MApp이 하위 목표를 두 개 만든다는 점에 주목하세요. try apply IH1은 그 _두_
       하위 목표 모두에서 실행되어 첫 번째에서는 성공하고 두 번째에서는 실패합니다. 그다음
       남은 목표에서 apply IH2가 실행됩니다. *)
    try (apply MApp; try apply IH₁; apply IH₂).
    (* try...가 아무 일도 하지 않는 흥미로운 경우는
       re1 = EmptyStr일 때입니다. 이 경우에는 re1이 빈 문자열에만
       매치된다는 사실에 기대야 합니다: *)
    inversion Hmatch1. simpl. apply IH₂.
  - (* MUnionL *) apply MUnionL. apply IH.
  - (* MUnionR *) apply MUnionR. apply IH.
  - (* MStar0 *) apply MStar0.
  - (* MStarApp *)  apply MStarApp. apply IH₁. apply IH₂.
Qed.
```],
  "AltAuto 16": [
=== 순차 택티컬 `;` (국소적 형태) <lf-AltAuto-lab519>
],
  "AltAuto 17": [
순차 택티컬 `;`에는 위에서 본 단순한 `T;` `T'`보다 더 일반적인 형태도 있습니다. `T`, `T₁`, \..., `Tn`이 택틱이라면
],
  "AltAuto 18": [
`[` `T;` `[T₁` `|` `T₂` `|` `...` `|` `Tn]` `]`
],
  "AltAuto 19": [
는 먼저 `T`를 수행한 다음, `T`가 만들어 낸 첫 번째 하위 목표에는 `T₁`을 국소적으로 수행하고, 두 번째 하위 목표에는 `T₂`를 국소적으로 수행하는 식으로 진행하는 택틱입니다. 따라서 `T;` `T'`는 모든 하위 목표에 `T'`를 국소적으로 수행하는 것과 동치입니다.
],
  "AltAuto 20": ```coq
T; [T' | T' | ... | T']
```,
  "app_length": linked(10)[```coq
Theorem app_length : ∀ (X : Type) (lst1 lst2 : list X),
    length (lst1 ++ lst2) = (length lst1) + (length lst2).
Proof.
  intros; induction lst1;
    [reflexivity | simpl; rewrite IHlst1; reflexivity].
Qed.
```],
  "AltAuto 21": [
항등 택틱 `idtac`은 증명 상태를 바꾸지 않고 언제나 성공합니다. 이것을 이용하면 앞의 증명에서 `reflexivity`를 밖으로 빼낼 수 있습니다.
],
  "app_length'": linked(11)[```coq
Theorem app_length' : ∀ (X : Type) (lst1 lst2 : list X),
    length (lst1 ++ lst2) = (length lst1) + (length lst2).
Proof.
  intros; induction lst1;
    [idtac | simpl; rewrite IHlst1];
    reflexivity.
Qed.
```],
  "연습문제 notry_sequence": body => [
==== 연습문제: 별 1개, 표준 (notry\_sequence) <lf-AltAuto-lab520>

#body
],
  "add_assoc'": linked(12)[```coq
Theorem add_assoc' : ∀ n m p : nat,
    n + (m + p) = (n + m) + p.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```],
  "AltAuto 22": [
순차 택티컬의 국소적 형태를 사용하면 최적화 증명을 조금 더 깔끔하게 쓸 수 있습니다. 아래에 `<===`로 표시한 두 줄이 바뀝니다.
],
  "re_opt_e_match''": linked(13)[```coq
Lemma re_opt_e_match'' : ∀ T (re: reg_exp T) s,
  s =~ re → s =~ re_opt_e re.
Proof.
  intros T re s M.
  induction M
    as [| x'
        | s₁ re₁ s₂ re₂ Hmatch1 IH₁ Hmatch2 IH₂
        | s₁ re₁ re₂ Hmatch IH | s₂ re₁ re₂ Hmatch IH
        | re | s₁ s₂ re Hmatch1 IH₁ Hmatch2 IH₂];
    (* 여기서 모든 경우에 simpl을 수행합니다: *)
    simpl.
  - (* MEmpty *) apply MEmpty.
  - (* MChar *) apply MChar.
  - (* MApp *)
    destruct re₁;
    try (apply MApp; [apply IH₁ | apply IH₂]). (* <=== *)
    inversion Hmatch1. simpl. apply IH₂.
  - (* MUnionL *) apply MUnionL. apply IH.
  - (* MUnionR *) apply MUnionR. apply IH.
  - (* MStar0 *) apply MStar0.
  - (* MStarApp *)  apply MStarApp; [apply IH₁ | apply IH₂]. (* <=== *)
Qed.
```],
  "AltAuto 23": [
국소적 형태에서는 택틱 목록 중간에 `..`을 쓸 수도 있습니다.
],
  "AltAuto 24": [
`[` `T;` `[T₁` `..` `|` `Tn]` `]`
],
  "AltAuto 25": [
이렇게 하면 첫 번째 목표에는 `T₁`이, 마지막 목표에는 `Tn`이 적용되고, 첫 번째와 마지막 사이의 모든 목표에도 `T₁`이 적용됩니다.
],
  "AltAuto 26": [
`T₁`과 `..` 사이에 세로 막대가 없다는 점에 유의하세요. 하지만 막대를 넣을 수도 있습니다.
],
  "AltAuto 27": [
`[` `T;` `[T₁` `|` `..` `|` `Tn]` `]`
],
  "AltAuto 28": [
그러면 첫 번째와 마지막 사이의 목표에는 아무 택틱도 적용되지 않습니다.
],
  "AltAuto 29": [
목록에서 `..` 앞이나 뒤에 다른 택틱이 올 수도 있고, 생략될 수도 있습니다.
],
  "AltAuto 30": [
- `T;` `[T₁` `|` `T₂` `..` `|` `Tn'` `|` `Tn]`
- `T;` `[T₁` `..]`
- `T;` `[..` `|` `Tn]`
],
  "AltAuto 31": [
물론 목록에는 `..`이 하나만 나올 수 있습니다. 그렇지 않으면 택틱을 몇 번 반복해야 할지 모호해지기 때문입니다.
],
  "AltAuto 32": [
예로, #link(<lf-IndProp>)[IndProp]에서 증명했던 보조정리를 하나 봅시다.
],
  "star_app'": linked(14)[```coq
Lemma star_app': ∀ T (s₁ s₂ : list T) (re : reg_exp T),
  s₁ =~ Star re →
  s₂ =~ Star re →
  s₁ ++ s₂ =~ Star re.
Proof.
  intros T s₁ s₂ re H₁.
  remember (Star re) as re' eqn:Eq.
  induction H₁
    as [|x'|s₁ re₁ s₂' re₂ Hmatch1 IH₁ Hmatch2 IH₂
        |s₁ re₁ re₂ Hmatch IH|re₁ s₂' re₂ Hmatch IH
        |re''|s₁ s₂' re'' Hmatch1 IH₁ Hmatch2 IH₂].
  - (* MEmpty *)  discriminate.
  - (* MChar *)   discriminate.
  - (* MApp *)    discriminate.
  - (* MUnionL *) discriminate.
  - (* MUnionR *) discriminate.
  - (* MStar0 *)  intros H. apply H.
  - (* MStarApp *)
    intros H₁. rewrite <- app_assoc.
    apply MStarApp.
    + apply Hmatch1.
    + apply IH₂.
      × apply Eq.
      × apply H₁.
Qed.
```],
  "AltAuto 33": [
`..`을 사용하면 이를 다음과 같이 줄일 수 있습니다.
],
  "star_app''": linked(15)[```coq
Lemma star_app'': ∀ T (s₁ s₂ : list T) (re : reg_exp T),
  s₁ =~ Star re →
  s₂ =~ Star re →
  s₁ ++ s₂ =~ Star re.
Proof.
  intros T s₁ s₂ re H₁.
  remember (Star re) as re' eqn:Eq.
  induction H₁
    as [|x'|s₁ re₁ s₂' re₂ Hmatch1 IH₁ Hmatch2 IH₂
        |s₁ re₁ re₂ Hmatch IH|re₁ s₂' re₂ Hmatch IH
        |re''|s₁ s₂' re'' Hmatch1 IH₁ Hmatch2 IH₂];
    [discriminate .. | intros H; apply H | idtac]. (* <=== *)
  (* MStarApp *)
  intros H₁. rewrite <- app_assoc.
  apply MStarApp.
  + apply Hmatch1.
  + apply IH₂.
    × apply Eq.
    × apply H₁.
Qed.
```],
  "AltAuto 34": [
=== `repeat` 택티컬 <lf-AltAuto-lab521>
],
  "AltAuto 35": [
`repeat` 택티컬은 다른 택틱을 하나 받아서, 그 택틱이 실패하거나 더 이상 진척을 내지 못할 때까지 계속 적용합니다. 다음은 `10`이 긴 리스트 안에 있음을 보이는 예입니다.
],
  "In₁₀": linked(16)[```coq
Theorem In₁₀ : In 10 [1;2;3;4;5;6;7;8;9;10].
Proof.
  repeat (try (left; reflexivity); right).
Qed.
```],
  "In₁₀'": linked(17)[```coq
Theorem In₁₀' : In 10 [1;2;3;4;5;6;7;8;9;10].
Proof.
  repeat (left; reflexivity).
  repeat (right; try (left; reflexivity)).
Qed.
```],
  "AltAuto 36": [
`repeat` `T` 택틱은 `T`를 적용하는 횟수에 상한도 없습니다. `T`가 항상 성공하는 택틱이라면 repeat `T`는 영원히 루프를 돕니다(예를 들어 `simpl`은 항상 성공하므로 `repeat` `simpl`은 무한 루프에 빠집니다). Rocq의 항 언어인 Gallina에서의 평가는 종료가 보장되지만, 택틱의 평가는 그렇지 않습니다. 그렇다고 해서 Rocq의 논리적 일관성이 깨지지는 않습니다. `repeat`를 비롯한 택틱이 하는 일은 Rocq가 증명을 구성하도록 안내하는 것이기 때문입니다. 구성 과정이 발산한다는 것은 단지 증명을 구성하는 데 실패했다는 뜻일 뿐, 잘못된 증명을 구성했다는 뜻이 아닙니다.
],
  "연습문제 ev100": body => [
==== 연습문제: 별 1개, 표준 (ev100) <lf-AltAuto-lab522>

#body
],
  "ev100": linked(18)[```coq
Theorem ev100: ev 100.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 최적화 연습문제
  "연습문제 re_opt": body => [
==== 연습문제: 별 4개, 표준 (re\_opt) <lf-AltAuto-lab524>

#body
],
  "re_opt": linked(19)[```coq
Fixpoint re_opt {T:Type} (re: reg_exp T) : reg_exp T :=
  match re with
  | App _ EmptySet ⇒ EmptySet
  | App EmptyStr re₂ ⇒ re_opt re₂
  | App re₁ EmptyStr ⇒ re_opt re₁
  | App re₁ re₂ ⇒ App (re_opt re₁) (re_opt re₂)
  | Union EmptySet re₂ ⇒ re_opt re₂
  | Union re₁ EmptySet ⇒ re_opt re₁
  | Union re₁ re₂ ⇒ Union (re_opt re₁) (re_opt re₂)
  | Star EmptySet ⇒ EmptyStr
  | Star EmptyStr ⇒ EmptyStr
  | Star re ⇒ Star (re_opt re)
  | EmptySet ⇒ EmptySet
  | EmptyStr ⇒ EmptyStr
  | Char x ⇒ Char x
  end.

(* 다음은 이 최적화기의 정확성(의 한 방향)에 대한 믿기 힘들 만큼
   지루한 수동 증명입니다: *)

Lemma re_opt_match : ∀ T (re: reg_exp T) s,
  s =~ re → s =~ re_opt re.
Proof.
  intros T re s M.
  induction M
    as [| x'
        | s₁ re₁ s₂ re₂ Hmatch1 IH₁ Hmatch2 IH₂
        | s₁ re₁ re₂ Hmatch IH | s₂ re₁ re₂ Hmatch IH
        | re | s₁ s₂ re Hmatch1 IH₁ Hmatch2 IH₂].
  - (* MEmpty *) simpl. apply MEmpty.
  - (* MChar *) simpl. apply MChar.
  - (* MApp *) simpl.
    destruct re₁.
    + inversion IH₁.
    + inversion IH₁. simpl. destruct re₂.
      × apply IH₂.
      × apply IH₂.
      × apply IH₂.
      × apply IH₂.
      × apply IH₂.
      × apply IH₂.
    + destruct re₂.
      × inversion IH₂.
      × inversion IH₂. rewrite app_nil_r. apply IH₁.
      × apply MApp.
        -- apply IH₁.
        -- apply IH₂.
      × apply MApp.
        -- apply IH₁.
        -- apply IH₂.
      × apply MApp.
        -- apply IH₁.
        -- apply IH₂.
      × apply MApp.
        -- apply IH₁.
        -- apply IH₂.
    + destruct re₂.
      × inversion IH₂.
      × inversion IH₂. rewrite app_nil_r. apply IH₁.
      × apply MApp.
        -- apply IH₁.
        -- apply IH₂.
      × apply MApp.
        -- apply IH₁.
        -- apply IH₂.
      × apply MApp.
        -- apply IH₁.
        -- apply IH₂.
      × apply MApp.
        -- apply IH₁.
        -- apply IH₂.
    + destruct re₂.
      × inversion IH₂.
      × inversion IH₂. rewrite app_nil_r. apply IH₁.
      × apply MApp.
        -- apply IH₁.
        -- apply IH₂.
      × apply MApp.
        -- apply IH₁.
        -- apply IH₂.
      × apply MApp.
        -- apply IH₁.
        -- apply IH₂.
      × apply MApp.
        -- apply IH₁.
        -- apply IH₂.
    + destruct re₂.
      × inversion IH₂.
      × inversion IH₂. rewrite app_nil_r. apply IH₁.
      × apply MApp.
        -- apply IH₁.
        -- apply IH₂.
      × apply MApp.
        -- apply IH₁.
        -- apply IH₂.
      × apply MApp.
        -- apply IH₁.
        -- apply IH₂.
      × apply MApp.
        -- apply IH₁.
        -- apply IH₂.
  - (* MUnionL *) simpl.
    destruct re₁.
    + inversion IH.
    + destruct re₂.
      × apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
    + destruct re₂.
      × apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
    + destruct re₂.
      × apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
    + destruct re₂.
      × apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
    + destruct re₂.
      × apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
      × apply MUnionL. apply IH.
  - (* MUnionR *) simpl.
    destruct re₁.
    + apply IH.
    + destruct re₂.
      × inversion IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
    + destruct re₂.
      × inversion IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
    + destruct re₂.
      × inversion IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
    + destruct re₂.
      × inversion IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
    + destruct re₂.
      × inversion IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
      × apply MUnionR. apply IH.
 - (* MStar0 *) simpl.
    destruct re.
    + apply MEmpty.
    + apply MEmpty.
    + apply MStar0.
    + apply MStar0.
    + apply MStar0.
    + simpl.
      destruct re.
      × apply MStar0.
      × apply MStar0.
      × apply MStar0.
      × apply MStar0.
      × apply MStar0.
      × apply MStar0.
 - (* MStarApp *) simpl.
   destruct re.
   + inversion IH₁.
   + inversion IH₁. inversion IH₂. apply MEmpty.
   + apply star_app.
     × apply MStar1. apply IH₁.
     × apply IH₂.
   + apply star_app.
     × apply MStar1. apply IH₁.
     × apply IH₂.
   + apply star_app.
     × apply MStar1. apply IH₁.
     × apply IH₂.
   + apply star_app.
     × apply MStar1. apply IH₁.
     × apply IH₂.
Qed.

(* 지금까지 설명한 택티컬을 사용해 증명을 줄여 보세요. 위의
   증명은 약 200줄입니다. 이것을 비슷한 밀도로 50줄 이하로
   줄이세요. 최상위 글머리 기호 일곱 개를 각각 한 방 증명으로
   해결하세요.

   힌트: 상향식으로 접근하세요. 먼저 증명 전체를 아래에
   복사해 붙여 넣습니다. 그다음 가장 안쪽 글머리 기호부터 자동화하면서
   바깥쪽으로 나아갑니다. 증명 전체가 여전히 컴파일되는지 자주
   다시 확인하세요. 컴파일되지 않으면, 컴파일되는 증명으로 돌아갈 때까지
   가장 최근에 한 변경을 되돌리세요. *)

Lemma re_opt_match' : ∀ T (re: reg_exp T) s,
  s =~ re → s =~ re_opt re.
Proof.
(* 여기를 채우세요 *) Admitted.
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_re_opt : option (nat×string) := None.
☐
```],
  // 이름을 언급할 필요가 없게 해 주는 택틱
  "hyp_name": linked(20)[```coq
Theorem hyp_name : ∀ (P : Prop), P → P.
Proof.
  intros P HP. apply HP.
Qed.
```],
  "이름을 언급할 필요가 없게 해 주는 택틱 1": [
우리는 수고스럽게 `HP`라는 이름을 지어낸 다음, 그 이름을 기억해 두어야 했습니다. 나중에 한 곳에서 이름을 바꾸면 모든 곳에서 바꿔야 합니다. 마찬가지로 정리에 새 인자를 추가한다면 `intros` 목록도 고쳐야 합니다. 이 때문에 큰 증명을 유지보수하기가 어려워집니다. 그래서 Rocq는 이름을 하드코딩하지 않는 증명 스크립트를 쓸 수 있게 해 주는 택틱을 여럿 제공합니다.
],
  // assumption 택틱
  "no_hyp_name": linked(21)[```coq
Theorem no_hyp_name : ∀ (P : Prop), P → P.
Proof.
  intros. assumption.
Qed.
```],
  // contradiction 택틱
  "false_assumed": linked(22)[```coq
Theorem false_assumed : False → 0 = 1.
Proof.
  intros H. destruct H.
Qed.

Theorem false_assumed' : False → 0 = 1.
Proof.
  intros. contradiction.
Qed.

Theorem contras : ∀ (P : Prop), P → ¬P → 0 = 1.
Proof.
  intros P HP HNP. exfalso. apply HNP. apply HP.
Qed.

Theorem contras' : ∀ (P : Prop), P → ¬P → 0 = 1.
Proof.
  intros. contradiction.
Qed.
```],
  "contradiction 택틱 1": [
=== `subst` 택틱 <lf-AltAuto-lab528>
],
  "contradiction 택틱 2": [
`subst` 택틱은 식별자를 치환해 없앱니다. 즉 그 식별자를 모든 곳에서 대체하고 문맥에서 제거합니다. 이렇게 하면 `rewrite`에서 가설 이름을 쓰지 않아도 됩니다.
],
  "many_eq": linked(23)[```coq
Theorem many_eq : ∀ (n m o p : nat),
  n = m →
  o = p →
  [n; o] = [m; p].
Proof.
  intros n m o p Hnm Hop. rewrite Hnm. rewrite Hop. reflexivity.
Qed.

Theorem many_eq' : ∀ (n m o p : nat),
  n = m →
  o = p →
  [n; o] = [m; p].
Proof.
  intros. subst. reflexivity.
Qed.
```],
  "contradiction 택틱 3": [
사실 이 택틱에는 두 가지 형태가 있습니다.
],
  "contradiction 택틱 4": [
- `subst` `x`는 문맥에서 가정 `x` `=` `e`나 `e` `=` `x`를 찾아, 문맥과 현재 목표 전체에서 `x`를 `e`로 대체하고 그 가정을 문맥에서 제거합니다.
- `subst`는 `x` `=` `e`나 `e` `=` `x` 꼴의 가정을 _모두_ 치환해 없앱니다.
],
  // constructor 택틱
  "constructor_example": linked(24)[```coq
Check ev_0 : ev 0.
Check ev_SS : ∀ n : nat, ev n → ev (S (S n)).

Example constructor_example: ∀ (n:nat),
    ev (n + n).
Proof.
  induction n; simpl.
  - constructor. (* ev_0을 적용합니다 *)
  - rewrite add_comm. simpl. constructor. (* ev_SS를 적용합니다 *)
    assumption.
Qed.
```],
  // 자동 해결기
  // 선형 정수 산술: lia 택틱
  "선형 정수 산술: lia 택틱 1": [
- `nat`, `Z` 및 다른 정수 타입의 변수와 상수
- 산술 연산자 `+`, `-`, `×`, `^`
- 동등성 `=`과 순서 `<`, `>`, `≤`, `≥`
- 논리 연결사 `∧`, `∨`, `¬`, `→`, `↔`와 상수 `True`, `False`
],
  "lia_succeed1": linked(25)[```coq
From Stdlib Require Import Lia.

Theorem lia_succeed1 : ∀ (n : nat),
  n > 0 → n × 2 > n.
Proof. lia. Qed.

Theorem lia_succeed2 : ∀ (n m : nat),
    n × m = m × n.
Proof.
  lia. (* 비선형이지만 해결 가능 *)
Qed.

Theorem lia_fail1 : 0 = 1.
Proof.
  Fail lia. (* 목표가 타당하지 않음 *)
Abort.

Theorem lia_fail2 : ∀ (n : nat),
    n ≥ 1 → 2 ^ n = 2 × 2 ^ (n - 1).
Proof.
  Fail lia. (*목표가 비선형이고 타당하지만 lia로는 해결할 수 없음 *)
Abort.
```],
  "선형 정수 산술: lia 택틱 2": [
산술 목표를 해결할 수 있는 택틱은 이 밖에도 있습니다. 예를 들어 `ring` 택틱과 `field` 택틱은 각각 이름의 유래가 된 대수 구조인 _환_과 _체_ 위의 등식을 해결할 수 있습니다. 이 택틱들은 `intros`를 수행하지 않습니다.
],
  "mult_comm": linked(26)[```coq
From Stdlib Require Import Ring.

Theorem mult_comm : ∀ (n m : nat),
    n × m = m × n.
Proof.
  intros n m. ring.
Qed.
```],
  "선형 정수 산술: lia 택틱 3": [
=== 등식: `congruence` 택틱 <lf-AltAuto-lab532>
],
  "eq_example1": linked(27)[```coq
Theorem eq_example1 :
  ∀ (A B C : Type) (f : A → B) (g : B → C) (x : A) (y : B),
    y = f x → g y = g (f x).
Proof.
  intros. rewrite H. reflexivity.
Qed.
```],
  "선형 정수 산술: lia 택틱 4": [
위의 증명에서 `rewrite`를 할 때 우리가 사용하는 것이 바로 이 합동 성질입니다. 즉 `a` `=` `b`이면 `f` `a` `=` `f` `b`입니다. (#link(<lf-ProofObjects>)[ProofObjects] 장에서는 이 개념을 "라이프니츠 동등성"이라는 이름으로 더 깊이 살펴봅니다.)
],
  "선형 정수 산술: lia 택틱 5": [
`congruence` 택틱은 해석되지 않은 함수와 기타 기호가 포함된 동등성에 대한 결정 절차입니다.
],
  "eq_example1'": linked(28)[```coq
Theorem eq_example1' :
  ∀ (A B C : Type) (f : A → B) (g : B → C) (x : A) (y : B),
    y = f x → g y = g (f x).
Proof.
  congruence.
Qed.
```],
  "eq_example2": linked(29)[```coq
Theorem eq_example2 : ∀ (n m o p : nat),
    n = m →
    o = p →
    (n, o) = (m, p).
Proof.
  congruence.
Qed.

Theorem eq_example3 : ∀ (X : Type) (h : X) (t : list X),
    [] ≠ h :: t.
Proof.
  congruence.
Qed.
```],
  "선형 정수 산술: lia 택틱 6": [
=== 명제: `intuition` 택틱 <lf-AltAuto-lab533>
],
  "선형 정수 산술: lia 택틱 7": [
_항진식_(tautology)이란 언제나 증명 가능한 논리식입니다. 어떤 식이 양화사를 쓰지 않으면, 또는 적어도 증명을 수행하는 데 양화사를 인스턴스화할 필요가 없으면, 그 식은 _명제적_입니다. `intuition` 택틱은 Rocq의 구성적(즉 직관주의) 논리에서 명제적 항진식에 대한 결정 절차를 구현합니다. 목표가 명제적 항진식이 아니더라도 `intuition`은 그 목표를 더 단순한 하위 목표로 축약하려고 시도합니다.
],
  "intuition_succeed1": linked(30)[```coq
Theorem intuition_succeed1 : ∀ (P : Prop),
    P → P.
Proof. intuition. Qed.

Theorem intuition_succeed2 : ∀ (P Q : Prop),
    ¬ (P ∨ Q) → ¬P ∧ ¬Q.
Proof. intuition. Qed.

Theorem intuition_simplify1 : ∀ (P : Prop),
    ~~P → P.
Proof.
  intuition. (* 구성적으로 타당한 식이 아님 *)
Abort.

Theorem intuition_simplify2 : ∀ (x y : nat) (P Q : nat → Prop),
  x = y ∧ (P x → Q x) ∧ P x → Q y.
Proof.
  Fail congruence. (* 명제들 때문에 막힘 *)
  intuition. (* = 때문에 막히지만, 명제들은 단순화해 줌 *)
  congruence.
Qed.
```],
  "선형 정수 산술: lia 택틱 8": [
앞의 예에서는 `congruence`와 `intuition` 모두 혼자서는 목표를 해결하지 못합니다. 하지만 `intuition`이 목표에 포함된 명제들을 단순화하고 나면 `congruence`가 성공할 수 있습니다. 이런 상황을 위해 `intuition`은 선택적 인자를 하나 받는데, 이 인자는 `intuition`이 만들어 낸 해결되지 않은 모든 목표에 적용할 택틱입니다. 이를 이용하면 더 짧은 증명을 쓸 수 있습니다.
],
  "intuition_simplify2'": linked(31)[```coq
Theorem intuition_simplify2' : ∀ (x y : nat) (P Q : nat → Prop),
  x = y ∧ (P x → Q x) ∧ P x → Q y.
Proof.
  intuition congruence.
Qed.
```],
  // 자동 해결기 연습문제
  "연습문제 automatic_solvers": body => [
==== 연습문제: 별 2개, 표준 (automatic\_solvers) <lf-AltAuto-lab535>

#body
],
  "plus_id_exercise_from_basics": linked(32)[```coq
Theorem plus_id_exercise_from_basics : ∀ n m o : nat,
  n = m → m = o → n + m = m + o.
Proof. (* 여기를 채우세요 *) Admitted.

Theorem add_assoc_from_induction : ∀ n m p : nat,
    n + (m + p) = (n + m) + p.
Proof. (* 여기를 채우세요 *) Admitted.

Theorem S_injective_from_tactics : ∀ (n m : nat),
  S n = S m →
  n = m.
Proof. (* 여기를 채우세요 *) Admitted.

Theorem or_distributes_over_and_from_logic : ∀ P Q R : Prop,
    P ∨ (Q ∧ R) ↔ (P ∨ Q) ∧ (P ∨ R).
Proof. (* 여기를 채우세요 *) Admitted.
☐
```],
  // 탐색 택틱
  "탐색 택틱 1": [
방금 살펴본 자동 해결기는 특정 영역에서 증명을 찾아낼 수 있습니다. 그중 일부는 국소 가설을 고려하기도 하지만, 대체로 우리가 직접 증명했거나 불러온 라이브러리가 제공하는 보조정리는 전혀 활용하지 않습니다.
],
  // auto 택틱
  "auto_example_1": linked(33)[```coq
Example auto_example_1 : ∀ (P Q R: Prop),
  (P → Q) → (Q → R) → P → R.
Proof.
  intros P Q R H₁ H₂ H₃.
  apply H₂. apply H₁. apply H₃.
Qed.
```],
  "auto_example_1'": linked(34)[```coq
Example auto_example_1' : ∀ (P Q R: Prop),
  (P → Q) → (Q → R) → P → R.
Proof.
  auto.
Qed.
```],
  "auto 택틱 1": [
- `intros`
- (기본적으로는 국소 문맥에 있는 가설의) `apply`
],
  "auto 택틱 2": [
`auto`는 절대 실패하지 않고 증명 상태를 절대 바꾸지 않는다는 의미에서 언제나 "안전"합니다. 현재 목표를 완전히 해결하거나, 아니면 아무것도 하지 않습니다.
],
  "auto_example_2": linked(35)[```coq
Example auto_example_2 : ∀ P Q R S T U : Prop,
  (P → Q) →
  (P → R) →
  (T → R) →
  (S → T → U) →
  ((P → Q) → (P → S)) →
  T →
  P →
  U.
Proof. auto. Qed.
```],
  "auto_example_3": linked(36)[```coq
Example auto_example_3 : ∀ (P Q R S T U: Prop),
  (P → Q) →
  (Q → R) →
  (R → S) →
  (S → T) →
  (T → U) →
  P →
  U.
Proof.
  (* 목표를 해결할 수 없으면 auto는 아무것도 하지 않습니다 *)
  auto.
  (* 선택적 인자로 탐색 깊이를 지정합니다(기본값은 5) *)
  auto 6.
Qed.
```],
  "auto 택틱 3": [
`auto` 택틱은 현재 문맥의 가설들과 함께, 다른 보조정리와 생성자를 모아 둔 _힌트 데이터베이스_를 고려합니다. 동등성과 논리 연산자에 관한 몇몇 흔한 사실은 기본적으로 힌트 데이터베이스에 들어 있습니다.
],
  "auto_example_4": linked(37)[```coq
Example auto_example_4 : ∀ P Q R : Prop,
  Q →
  (Q → R) →
  P ∨ (Q ∧ R).
Proof. auto. Qed.
```],
  "auto 택틱 4": [
`auto`가 어떤 사실을 사용하는지 보고 싶다면 대신 `info_auto`를 쓰면 됩니다.
],
  "auto_example_5": linked(38)[```coq
Example auto_example_5 : 2 = 2.
Proof.
  (* eq_refl이 힌트 데이터베이스에 있으므로 auto는 reflexivity가
     하는 일을 포괄합니다. *)
  info_auto.
Qed.
```],
  "auto 택틱 5": [
`auto` `using` `t`라고 쓰면 `auto`를 한 번 적용하는 동안에만 정리 `t`를 힌트 데이터베이스에 추가할 수 있습니다.
],
  "le_antisym": linked(39)[```coq
Lemma le_antisym : ∀ n m: nat, (n ≤ m ∧ m ≤ n) → n = m.
Proof. intros. lia. Qed.

Example auto_example_6 : ∀ n m p : nat,
  (n ≤ p → (n ≤ m ∧ m ≤ n)) →
  n ≤ p →
  n = m.
Proof.
  auto using le_antisym.
Qed.
```],
  "auto 택틱 6": [
물론 어떤 개발에서든 증명에 아주 자주 쓰이는 특정 생성자와 보조정리가 있기 마련입니다. 이런 것들은 `db`라는 이름의 힌트 데이터베이스에 추가할 수 있습니다. 먼저
],
  "auto 택틱 7": ```coq
Create HintDb db.
```,
  "auto 택틱 8": [
로 데이터베이스를 만든 다음,
],
  "auto 택틱 9": ```coq
Hint Resolve T : db.
```,
  "auto 택틱 10": [
로 `T`를 데이터베이스에 추가합니다. 여기서 `T`는 최상위 정리이거나 귀납적으로 정의된 명제의 생성자(즉, 타입이 함의인 것이면 무엇이든)입니다. `auto`에게 그 데이터베이스를 사용하라고 하려면 `auto` `with` `db`라고 씁니다. 엄밀히 말하면 데이터베이스를 만드는 단계는 선택 사항입니다. 처음 `Hint`를 사용할 때 Rocq가 자동으로 만들어 주기 때문입니다.
],
  "auto_example_6'": linked(40)[```coq
Create HintDb le_db.
Hint Resolve le_antisym : le_db.

Example auto_example_6' : ∀ n m p : nat,
  (n ≤ p → (n ≤ m ∧ m ≤ n)) →
  n ≤ p →
  n = m.
Proof.
  auto with le_db.
Qed.
```],
  "auto 택틱 11": [
줄임 표기로
],
  "auto 택틱 12": ```coq
Hint Constructors c : db.
```,
  "auto 택틱 13": [
라고 쓰면 `c`의 귀납적 정의에 있는 생성자 _모두_에 대해 `Hint` `Resolve`를 하라고 Rocq에게 지시할 수 있습니다.
],
  "auto 택틱 14": ```coq
Hint Unfold d : db.
```,
  "auto 택틱 15": [
도 추가해야 합니다. 여기서 `d`는 정의된 기호입니다. 이렇게 하면 `auto`가 `d`가 쓰인 곳을 펼쳐야 한다는 것을 알게 되어, 자신이 아는 보조정리를 적용할 가능성이 더 넓어집니다.
],
  "is_fortytwo": linked(41)[```coq
Definition is_fortytwo x := (x = 42).

Example auto_example_7: ∀ x,
  (x ≤ 42 ∧ 42 ≤ x) → is_fortytwo x.
Proof.
  auto. (* 아무것도 하지 않음 *)
Abort.

Hint Unfold is_fortytwo : le_db.

Example auto_example_7' : ∀ x,
  (x ≤ 42 ∧ 42 ≤ x) → is_fortytwo x.
Proof. info_auto with le_db. Qed.
```],
  "auto 택틱 16": [
`auto`가 항상 사용하는 "전역" 데이터베이스의 이름은 `core`입니다. 여기에 직접 힌트를 추가할 수도 있지만, Rocq 매뉴얼은 그렇게 하지 말고 대신 특정 개발마다 전용 데이터베이스를 두라고 권합니다. 중요한 라이브러리 중 상당수는 자체 힌트 데이터베이스를 가지고 있어서 끌어다 쓸 수 있습니다. `arith`, `bool`, (리스트를 포함하는) `datatypes` 등이 있습니다.
],
  "auto_example_8": linked(42)[```coq
Example auto_example_8 : ∀ (n m : nat),
    n + m = m + n.
Proof.
  auto. (* 진척 없음 *)
  info_auto with arith. (* Nat.add_comm을 사용함 *)
Qed.
```],
  "연습문제 re_opt_match_auto": body => [
==== 연습문제: 별 3개, 표준 (re\_opt\_match\_auto) <lf-AltAuto-lab538>

#body
],
  "auto 택틱 17": [
`auto`를 사용해 `re_opt_match`의 증명을 더욱 줄여 보세요. `apply`를 모두 없애서, 정규 표현식에 관한 특정 생성자와 보조정리의 이름을 언급할 필요가 없게 하세요. 증명 스크립트의 줄 수는 그렇게 많이 줄지 않을 것입니다. `auto`는 `induction`, `destruct`, `inversion`을 써야 할 기회를 스스로 찾지 못하기 때문입니다.
],
  "re_opt_match''": linked(43)[```coq
Lemma re_opt_match'' : ∀ T (re: reg_exp T) s,
  s =~ re → s =~ re_opt re.
Proof.
(* 여기를 채우세요 *) Admitted.
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_re_opt_match'' : option (nat×string) := None.
☐
```],
  "연습문제 pumping_redux": body => [
==== 연습문제: 별 3개, 고급, 선택 (pumping\_redux) <lf-AltAuto-lab539>

#body
],
  "auto 택틱 18": [
`auto`, `lia`, 그리고 이 장에서 배운 다른 유용한 택틱을 사용해 #link(<lf-IndProp>)[IndProp]의 약한 펌핑 보조정리 연습문제에 대한 여러분의 증명(또는 "공식" 해답 증명)을 줄여 보세요.
],
  "weak_pumping": linked(44)[```coq
Import Pumping.

Lemma weak_pumping : ∀ T (re : reg_exp T) s,
    s =~ re →
    pumping_constant re ≤ length s →
    ∃ s₁ s₂ s₃,
      s = s₁ ++ s₂ ++ s₃ ∧
        s₂ ≠ [] ∧
        ∀ m, s₁ ++ napp m s₂ ++ s₃ =~ re.

Proof.
(* 여기를 채우세요 *) Admitted.
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_pumping_redux : option (nat×string) := None.
☐
```],
  "연습문제 pumping_redux_strong": body => [
==== 연습문제: 별 3개, 고급, 선택 (pumping\_redux\_strong) <lf-AltAuto-lab540>

#body
],
  "auto 택틱 19": [
`auto`, `lia`, 그리고 이 장에서 배운 다른 유용한 택틱을 사용해 #link(<lf-IndProp>)[IndProp]의 더 강한 펌핑 보조정리 연습문제에 대한 여러분의 증명(또는 "공식" 해답 증명)을 줄여 보세요.
],
  "pumping": linked(45)[```coq
Lemma pumping : ∀ T (re : reg_exp T) s,
    s =~ re →
    pumping_constant re ≤ length s →
    ∃ s₁ s₂ s₃,
      s = s₁ ++ s₂ ++ s₃ ∧
        s₂ ≠ [] ∧
        length s₁ + length s₂ ≤ pumping_constant re ∧
        ∀ m, s₁ ++ napp m s₂ ++ s₃ =~ re.

Proof.
  (* 여기를 채우세요 *) Admitted.
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_pumping_redux_strong : option (nat×string) := None.
☐
```],
  "auto 택틱 20": [
=== `eauto` 변형 <lf-AltAuto-lab541>
],
  "auto 택틱 21": [
`auto`(그리고 `apply` 같은 다른 택틱)에는 양화사의 인스턴스화를 뒤로 미룰 수 있게 해 주는 변형이 있습니다. 이 기능이 왜 필요한지 알아보기 위해 다음의 간단한 예를 다시 살펴봅시다.
],
  "trans_example1": linked(46)[```coq
Example trans_example1:  ∀ a b c d,
    a ≤ b + b × c  →
    (1 + c) × b ≤ d →
    a ≤ d.
Proof.
  intros a b c d H₁ H₂.
  apply Nat.le_trans with (b + b × c).
    (* ^ 중간 값을 직접 제공해야 합니다 *)
  - apply H₁.
  - simpl in H₂. rewrite mul_comm. apply H₂.
Qed.
```],
  "auto 택틱 22": [
증명의 첫 단계에서는 Rocq가 `le_trans` 생성자의 "숨은" 인자를 인스턴스화할 수 있도록 꽤 긴 식을 명시적으로 제공해야 했습니다. 이렇게 해야 했던 까닭은 `le_trans`의 정의가\...
],
  "auto 택틱 23": ```coq
le_trans : ∀ m n o : nat, m ≤ n → n ≤ o → m ≤ o
```,
  "auto 택틱 24": [
결론에 나타나지 않는 변수 `n`에 대해 양화되어 있어서, 결론을 목표 상태와 단일화해도 Rocq가 이 변수에 알맞은 값을 찾는 데 도움이 되지 않기 때문입니다. `with`를 빼면 이 단계는 실패합니다("Error: Unable to find an instance for the variable `n`").
],
  "auto 택틱 25": [
명시적인 `with` 절을 피하는 방법 하나는 이미 알고 있습니다. 바로 `H₁`을 `le_trans`의 (첫 번째) 명시적 인자로 넘기는 것입니다. 하지만 `eapply` `tactic`을 사용하는 다른 방법도 있습니다.
],
  "trans_example1'": linked(47)[```coq
Example trans_example1':  ∀ a b c d,
    a ≤ b + b × c  →
    (1 + c) × b ≤ d →
    a ≤ d.
Proof.
  intros a b c d H₁ H₂.
  eapply Nat.le_trans. (* 1 *)
  - apply H₁. (* 2 *)
  - simpl in H₂. rewrite mul_comm. apply H₂.
Qed.
```],
  "auto 택틱 26": [
`eapply` `H` 택틱은 `apply` `H`와 똑같이 동작합니다. 다만 목표 상태를 `H`의 결론과 단일화한 뒤에, 그 과정에서 도입된 모든 변수가 단일화 도중에 구체적인 값을 받았는지는 굳이 확인하지 않습니다.
],
  "auto 택틱 27": [
위의 증명을 한 단계씩 따라가 보면, 위치 `1`의 목표 상태에서 만들어진 두 하위 목표 모두에 _존재 변수_ `?n`이 등장하는 것을 볼 수 있습니다. 다음 단계(위치 `2`로 넘어가는 단계)는 `?n`을 구체적인 값으로 대체합니다. 두 번째 하위 목표(위치 `3`)를 다루기 시작하면, 이 하위 목표에 나타난 `?n`이 첫 번째 하위 목표에서 받은 값으로 바뀌어 있음을 확인할 수 있습니다.
],
  "auto 택틱 28": [
지금까지 본 택틱 중 `∃`, `constructor`, `auto`를 비롯한 몇몇에는 `e...` 변형이 있습니다. 예를 들어 다음은 `eauto`를 사용한 증명입니다.
],
  "trans_example2": linked(48)[```coq
Example trans_example2:  ∀ a b c d,
    a ≤ b + b × c  →
    b + b × c ≤ d →
    a ≤ d.
Proof.
  intros a b c d H₁ H₂.
  info_eauto using Nat.le_trans.
Qed.
```],
  "auto 택틱 29": [
`eauto` 택틱은 `auto`와 똑같이 동작하지만, `apply` 대신 `eapply`를 사용합니다.
],
  "auto 택틱 30": [
전문가의 팁: `eapply`와 `eauto`가 `apply`와 `auto`보다 강력하니 항상 이것들을 쓰는 편이 좋겠다고 생각할 수도 있습니다. 안타깝게도 이것들은 훨씬 느리기도 합니다. 특히 `eauto`가 그렇습니다. Rocq 전문가들은 대개 `apply`와 `auto`를 주로 쓰고, 일반 버전으로 해결되지 않을 때에만 `e` 변형으로 바꿔 씁니다.
],
  "auto 택틱 31": [
== Ltac: 택틱 언어 <lf-AltAuto-lab542>
],
  "auto 택틱 32": [
지금까지 사용해 온 택틱은 대부분 OCaml로 구현되어 있으며, 거기서는 API를 통해 Rocq의 내부 구조에 저수준으로 접근할 수 있습니다. 하지만 일반적인 Rocq 사용자에게 이런 수고는 거의 그만한 가치가 없습니다.
],
  "auto 택틱 33": [
Rocq에는 OCaml로 빠져나갈 필요 없이 Rocq 안에서 직접 새 택틱을 프로그래밍할 수 있는 Ltac이라는 고수준 언어가 있습니다. 사실 우리는 줄곧 Ltac을 써 왔습니다. 증명 모드에 있을 때마다 Ltac 프로그램을 작성하고 있었던 것입니다. 가장 기본적인 수준에서 이런 프로그램은 내장 택틱을 호출하는 것일 뿐입니다. 이 장의 앞부분에서 배운 택티컬 구문도 Ltac의 일부입니다.
],
  "auto 택틱 34": [
이제부터는 Ltac을 이용해 우리가 직접 작성해야 하는 증명 스크립트의 양을 줄이는 방법을 살펴봅니다.
],
  "auto 택틱 35": [
=== Ltac 함수 <lf-AltAuto-lab543>
],
  "auto 택틱 36": [
다음은 간단한 `Ltac` 예입니다.
],
  "simpl_and_try": ```coq
Ltac simpl_and_try tac := simpl; try tac.
```,
  "auto 택틱 37": [
이 코드는 택틱 `tac` 하나를 인자로 받는 `simpl_and_try`라는 새 택틱을 정의하며, 이 택틱은 `simpl;` `try` `tac`과 동치가 되도록 정의됩니다. 이제 증명에서 "`simpl_and_try` `reflexivity.`"라고 쓰는 것은 "`simpl;` `try` `reflexivity.`"라고 쓰는 것과 같습니다.
],
  "sat_ex₁": linked(49)[```coq
Example sat_ex₁ : 1 + 1 = 2.
Proof. simpl_and_try reflexivity. Qed.

Example sat_ex₂ : ∀ (n : nat), 1 - 1 + n + 1 = 1 + n.
Proof. simpl_and_try reflexivity. lia. Qed.
```],
  "auto 택틱 38": [
물론 이 작은 택틱은 그다지 유용하지 않습니다. 하지만 이 예는 Ltac으로 정의한 택틱을 매개변수화할 수 있고, 그 본문 자체가 증명의 문맥 안에서 실행될 택틱이라는 것을 보여 줍니다. 즉 Ltac을 이용하면 택틱에 대한 함수를 만들 수 있습니다.
],
  "auto 택틱 39": [
좀 더 유용한 택틱을 위해, #link(<lf-Basics>)[Basics]에 나온 다음 세 증명이 구조적으로 얼마나 비슷한지 살펴봅시다.
],
  "plus_1_neq_0": linked(50)[```coq
Theorem plus_1_neq_0 : ∀ n : nat,
  (n + 1) =? 0 = false.
Proof.
  intros n. destruct n.
  - reflexivity.
  - reflexivity.
Qed.

Theorem negb_involutive : ∀ b : bool,
  negb (negb b) = b.
Proof.
  intros b. destruct b.
  - reflexivity.
  - reflexivity.
Qed.

Theorem andb_commutative : ∀ b c, andb b c = andb c b.
Proof.
  intros b c. destruct b.
  - destruct c.
    + reflexivity.
    + reflexivity.
  - destruct c.
    + reflexivity.
    + reflexivity.
Qed.
```],
  "auto 택틱 40": [
- destruct를 수행한다.
- 각 갈래를 가능하다면 `reflexivity`로 마무리한다.
],
  "destructpf": linked(51)[```coq
Ltac destructpf x :=
  destruct x; try reflexivity.

Theorem plus_1_neq_0' : ∀ n : nat,
    (n + 1) =? 0 = false.
Proof. intros n; destructpf n. Qed.

Theorem negb_involutive' : ∀ b : bool,
  negb (negb b) = b.
Proof. intros b; destructpf b. Qed.

Theorem andb_commutative' : ∀ b c, andb b c = andb c b.
Proof.
  intros b c; destructpf b; destructpf c.
Qed.
```],
  "연습문제 andb3_exchange": body => [
==== 연습문제: 별 1개, 표준 (andb3\_exchange) <lf-AltAuto-lab544>

#body
],
  "andb3_exchange": linked(52)[```coq
Theorem andb3_exchange :
  ∀ b c d, andb (andb b c) d = andb (andb b d) c.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```],
  "연습문제 andb_true_elim2": body => [
==== 연습문제: 별 2개, 표준 (andb\_true\_elim2) <lf-AltAuto-lab545>

#body
],
  "auto 택틱 41": [
#link(<lf-Basics>)[Basics]에 나온 다음 정리는 `destructpf`로 증명할 수 없습니다.
],
  "andb_true_elim2": linked(53)[```coq
Theorem andb_true_elim2 : ∀ b c : bool,
  andb b c = true → c = true.
Proof.
  intros b c. destruct b eqn:Eb.
  - simpl. intros H. rewrite H. reflexivity.
  - simpl. intros H. destruct c eqn:Ec.
    + reflexivity.
    + rewrite H. reflexivity.
Qed.
```],
  "auto 택틱 42": [
아래에 있는 `destructpf'` 정의의 주석을 풀고, `destructpf`를 개선한 여러분만의 버전을 정의하세요. 그리고 그것을 사용해 이 정리를 증명하세요.
],
  "destructpf'": ```coq
(*
Ltac destructpf' x := ...
*)
```,
  "andb_true_elim2'": linked(54)[```coq
Theorem andb_true_elim2' : ∀ b c : bool,
    andb b c = true → c = true.
Proof. (* 여기를 채우세요 *) Admitted.
```],
  "andb3_exchange'": linked(55)[```coq
Theorem andb3_exchange' :
  ∀ b c d, andb (andb b c) d = andb (andb b d) c.
Proof. (* 여기를 채우세요 *) Admitted.
☐
```],
  "auto 택틱 43": [
=== Ltac 패턴 매칭 <lf-AltAuto-lab546>
],
  "app_nil_r": linked(56)[```coq
Theorem app_nil_r : ∀ (X : Type) (lst : list X),
    lst ++ [] = lst.
Proof.
  intros X lst. induction lst as [ | h t IHt].
  - reflexivity.
  - simpl. rewrite IHt. reflexivity.
Qed.
```],
  "auto 택틱 44": [
`rewrite`를 하는 시점에서는 `t`를 치환해 없앨 수 없습니다. 귀납 가설 `IHt` `:` `t` `++` `[]` `=` `t`에서 등식의 양변 모두에 `t`가 있기 때문입니다. Ltac 택틱에서 어떤 가설로 재작성할지를 어떻게 골라낼 수 있을까요?
],
  "auto 택틱 45": [
이 문제와 그 밖의 문제를 해결하기 위해 Ltac에는 패턴 매칭 택틱 `match` `goal`이 있습니다. 이 택틱을 쓰면 프로그램이 아니라 _증명 상태_에 대해 매칭할 수 있습니다.
],
  "match_ex₁": linked(57)[```coq
Theorem match_ex₁ : True.
Proof.
  match goal with
  | [ ⊢ True ] ⇒ apply I
  end.
Qed.
```],
  "auto 택틱 46": [
구문은 Gallina(Rocq의 항 언어)의 `match`와 비슷하지만, 몇 가지 새로운 기능이 있습니다.
],
  "auto 택틱 47": [
- 여기서 `goal`이라는 낱말은 매칭 대상이 되는 식이 아니라 키워드입니다. 프로그램 항이 아니라 증명 상태에 대해 매칭하라는 뜻입니다.
- 패턴을 둘러싼 대괄호는 생략할 수 있는 경우가 많지만, 대괄호가 있으면 코드의 어느 부분이 패턴인지 눈으로 구분하기 쉬워집니다.
- 턴스타일 기호 `⊢`는 (가설 패턴이 있다면) 가설 패턴과 결론 패턴을 구분합니다. 이 기호는 IDE가 증명 상태에 보여 주는 긴 가로줄을 나타냅니다. 가설은 그 왼쪽에, 결론은 오른쪽에 있습니다.
- 패턴 안의 가설이 증명 상태에 있는 모든 가설을 빠짐없이 기술할 필요는 없습니다. 증명 상태에 어떤 패턴과도 매치되지 않는 가설이 더 있어도 괜찮습니다. 핵심은 `match` `goal`로 증명 상태 전체를 명시하는 것이 아니라 관심 있는 특정 가설을 골라내는 것입니다.
- 갈래의 오른쪽은 프로그램 항이 아니라 실행할 택틱입니다.
],
  "auto 택틱 48": [
따라서 위의 유일한 갈래는 결론이 항 `True`이고 가설은 무엇이든 될 수 있는 목표에 매치하라는 뜻입니다. 그런 매치가 일어나면 `apply` `I`를 실행합니다.
],
  "match_ex₂": linked(58)[```coq
Theorem match_ex₂ : True ∧ True.
Proof.
  match goal with
  | [ ⊢ True ] ⇒ apply I
  | [ ⊢ True ∧ True ] ⇒ split; apply I
  end.
Qed.
```],
  "auto 택틱 49": [
어떤 갈래가 시도되는지 보려면 항등 택틱 `idtac`의 호출을 끼워 넣는 것이 도움이 될 수 있습니다. 이 택틱은 디버깅 정보로 출력할 인자를 선택적으로 받습니다.
],
  "match_ex₂'": linked(59)[```coq
Theorem match_ex₂' : True ∧ True.
Proof.
  match goal with
  | [ ⊢ True ] ⇒ idtac "branch 1"; apply I
  | [ ⊢ True ∧ True ] ⇒ idtac "branch 2"; split; apply I
  end.
Qed.
```],
  "auto 택틱 50": [
택틱 `match` `goal`의 의미론은 항의 `match`의 의미론과 크게 다릅니다. 항의 `match`에서는 처음으로 매치되는 패턴이 선택되고, 그 뒤의 갈래는 전혀 고려되지 않습니다. 사실 뒤의 갈래가 불필요하다는 것이 알려져 있으면 오류가 발생합니다.
],
  "auto 택틱 51": linked(60)[```coq
Fail Definition redundant_match (n : nat) : nat :=
  match n with
  | x ⇒ x
  | 0 ⇒ 1
  end.
```],
  "auto 택틱 52": [
하지만 `match` `goal`에서는 어떤 갈래의 택틱이 실패하면, 어떤 갈래가 성공하거나 모든 갈래가 실패할 때까지 다음 갈래로 넘어가 패턴 매칭을 계속합니다.
],
  "match_ex₂''": linked(61)[```coq
Theorem match_ex₂'' : True ∧ True.
Proof.
  match goal with
  | [ ⊢ _ ] ⇒ idtac "branch 1"; apply I
  | [ ⊢ True ∧ True ] ⇒ idtac "branch 2"; split; apply I
  end.
Qed.
```],
  "auto 택틱 53": [
첫 번째 갈래가 시도되었다가 실패했고, 그다음 두 번째 갈래가 시도되어 성공했습니다. 모든 갈래가 실패하면 `match` `goal`도 실패합니다.
],
  "match_ex₂'''": linked(62)[```coq
Theorem match_ex₂''' : True ∧ True.
Proof.
  Fail match goal with
  | [ ⊢ _ ] ⇒ idtac "branch 1"; apply I
  | [ ⊢ _ ] ⇒ idtac "branch 2"; apply I
  end.
Abort.
```],
  "auto 택틱 54": [
이번에는 가설에 대해 매칭해 봅시다. 아래의 `H`처럼 가설 이름을 바인딩하고, 그 이름을 갈래의 오른쪽에서 사용할 수 있습니다.
],
  "match_ex₃": linked(63)[```coq
Theorem match_ex₃ : ∀ (P : Prop), P → P.
Proof.
  intros P HP.
  match goal with
  | [ H : _ ⊢ _ ] ⇒ apply H
  end.
Qed.
```],
  "auto 택틱 55": [
가설의 실제 이름은 물론 `HP`이지만, 패턴은 이를 `H`로 바인딩합니다. `idtac`을 사용하면 실제 이름을 확인할 수도 있습니다. 다음 증명을 한 단계씩 따라가면 "HP"가 출력됩니다.
],
  "match_ex₃'": linked(64)[```coq
Theorem match_ex₃' : ∀ (P : Prop), P → P.
Proof.
  intros P HP.
  match goal with
  | [ H : _ ⊢ _ ] ⇒ idtac H; apply H
  end.
Qed.
```],
  "auto 택틱 56": [
`match` `goal`의 동작을 관찰하기 위해 당분간 `idtac`을 계속 사용하겠지만, 이어지는 예제들을 증명하는 데 이것이 꼭 필요하지는 않다는 점에 유의하세요.
],
  "auto 택틱 57": [
매치되는 가설이 여러 개라면 Ltac은 그중 어느 것을 고를까요? 여기서 항에 대한 일반 `match`와 크게 다른 점이 드러납니다. Ltac은 하나가 성공할 때까지(또는 모두 실패할 때까지) 가능한 모든 매치를 시도합니다.
],
  "match_ex₄": linked(65)[```coq
Theorem match_ex₄ : ∀ (P Q : Prop), P → Q → P.
Proof.
  intros P Q HP HQ.
  match goal with
  | [ H : _ ⊢ _ ] ⇒ idtac H; apply H
  end.
Qed.
```],
  "auto 택틱 58": [
이 예는 "HQ"를 출력한 다음 "HP"를 출력합니다. Ltac은 먼저 가장 최근에 도입된 가설 `HQ`에 매치하고 그것을 적용해 보았습니다. 하지만 그것으로는 목표가 해결되지 않았습니다. 그래서 Ltac은 _백트래킹_하여 그다음으로 최근에 도입된, 매치되는 가설인 `HP`를 시도합니다. 이것을 적용하면 성공합니다.
],
  "auto 택틱 59": [
하지만 성공하는 가설이 하나도 없다면 매치 전체가 실패합니다.
],
  "match_ex₅": linked(66)[```coq
Theorem match_ex₅ : ∀ (P Q R : Prop), P → Q → R.
Proof.
  intros P Q R HP HQ.
  Fail match goal with
  | [ H : _ ⊢ _ ] ⇒ idtac H; apply H
  end.
Abort.
```],
  "auto 택틱 60": [
지금까지는 가설을 매치하는 방법에 그다지 까다로운 조건을 두지 않았습니다. 우리가 사용한 _와일드카드_(_조커_라고도 함) 패턴은 모든 것에 매치됩니다. _메타변수_를 사용하면 더 구체적으로 지정할 수 있습니다.
],
  "auto 택틱 61": linked(67)[```coq
Theorem match_ex₅ : ∀ (P Q : Prop), P → Q → P.
Proof.
  intros P Q HP HQ.
  match goal with
  | [ H : ?X ⊢ ?X ] ⇒ idtac H; apply H
  end.
Qed.
```],
  "auto 택틱 62": [
이번에는 `idtac`이 출력하는 가설이 `HP`뿐이라는 점에 주목하세요. `HQ` 가설은 `?X` `⊢` `?X` 꼴이 아니므로 제외됩니다.
],
  "auto 택틱 63": [
이 패턴에 나오는 `?X`는 _메타변수_로서, 가설 `H`의 타입으로도, 목표의 결론으로도 나타나는 같은 항을 나타냅니다.
],
  "auto 택틱 64": [
(`match` `goal`의 구문에서는 메타변수를 스코프에 있을 수 있는 다른 식별자와 구별하기 위해 `?`를 붙여야 합니다. 하지만 `?`는 패턴에서만 씁니다. 갈래의 오른쪽에서는 오히려 `?`를 빼야 합니다.)
],
  "auto 택틱 65": [
이제 `match` `goal`과 항에 대한 일반 `match` 사이의 또 다른 차이를 보았습니다. `match` `goal`에서는 한 패턴 안에서 메타변수를 여러 번 사용할 수 있으며, 그때마다 같은 항을 나타냅니다. 일반 `match`에서는 그렇게 할 수 없습니다.
],
  "auto 택틱 66": linked(68)[```coq
Fail Definition dup_first_two_elts (lst : list nat) :=
  match lst with
  | x :: x :: _ ⇒ true
  | _ ⇒ false
  end.
```],
  "auto 택틱 67": [
이를 가리키는 전문 용어는 _선형성_(linearity)입니다. 일반 `match`는 패턴 변수가 _선형_이어야 합니다. 즉 한 번만 사용되어야 합니다. 택틱 `match` `goal`은 _비선형_ 메타변수를 허용합니다. 즉 메타변수를 한 패턴 안에서 여러 번 사용할 수 있으며, 매번 같은 항에 바인딩되어야 합니다.
],
  "auto 택틱 68": [
`match` `goal`에 대해 조금 배웠으니, 몇몇 간단한 귀납 증명에 나타나는 증명 패턴으로 돌아가 봅시다.
],
  "app_nil_r'": linked(69)[```coq
Theorem app_nil_r' : ∀ (X : Type) (lst : list X),
    lst ++ [] = lst.
Proof.
  intros X lst. induction lst as [ | h t IHt].
  - reflexivity.
  - simpl. rewrite IHt. reflexivity.
Qed.
```],
  "auto 택틱 69": [
`match` `goal`을 사용하면 그 증명 패턴을 자동화할 수 있습니다.
],
  "simple_induction": linked(70)[```coq
Ltac simple_induction t :=
  induction t; simpl;
  try match goal with
      | [H : _ = _ ⊢ _] ⇒ rewrite H
      end;
  reflexivity.

Theorem app_nil_r'' : ∀ (X : Type) (lst : list X),
    lst ++ [] = lst.
Proof.
  intros X lst. simple_induction lst.
Qed.
```],
  "add_assoc''": linked(71)[```coq
Theorem add_assoc'' : ∀ n m p : nat,
    n + (m + p) = (n + m) + p.
Proof.
  intros n m p. induction n.
  - reflexivity.
  - simpl. rewrite IHn. reflexivity.
Qed.

Theorem add_assoc''' : ∀ n m p : nat,
    n + (m + p) = (n + m) + p.
Proof.
  intros n m p. simple_induction n.
Qed.

Theorem plus_n_Sm : ∀ n m : nat,
    S (n + m) = n + (S m).
Proof.
  intros n m. induction n.
  - reflexivity.
  - simpl. rewrite IHn. reflexivity.
Qed.

Theorem plus_n_Sm' : ∀ n m : nat,
    S (n + m) = n + (S m).
Proof.
  intros n m. simple_induction n.
Qed.
```],
  "auto 택틱 70": [
=== `match` `goal`로 항진식 증명하기 <lf-AltAuto-lab547>
],
  "auto 택틱 71": [
`intuition`의 Ltac 소스 코드는 Rocq의 GitHub 저장소에 있는 `theories/Init/Tauto.v`에서 찾아볼 수 있습니다. 그 핵심은 `match` `goal`을 실행해 `apply`나 `destruct`를 할 수 있는 명제를 찾는 커다란 루프입니다.
],
  "auto 택틱 72": [
`intuition`을 단순화한 우리만의 "모조품"을 만들어 봅시다. 먼저 함의부터 시작합니다.
],
  "imp_intuition": linked(72)[```coq
Ltac imp_intuition :=
  repeat match goal with
         | [ H : ?P ⊢ ?P ] ⇒ apply H
         | [ ⊢ ∀ _, _ ] ⇒ intro
         | [ H₁ : ?P → ?Q, H₂ : ?P ⊢ _ ] ⇒ apply H₁ in H₂
         end.
```],
  "auto 택틱 73": [
이 택틱은 매치가 더 이상 진척을 내지 못할 때까지 목표에 대해 반복해서 매칭합니다. 각 단계에서 `match` `goal`은 다음 세 가지 중 하나를 합니다.
],
  "auto 택틱 74": [
- 결론이 이미 가설 안에 있음을 발견합니다. 이 경우 목표는 끝납니다.
- 결론이 양화된 식임을 발견합니다. 이 경우 그것을 도입합니다. 함의 `P` `→` `Q`는 그 자체로 양화된 식 `∀` `(_` `:` `P),` `Q`이므로, 이 경우는 함의의 도입도 처리합니다.
- `?P` `→` `?Q` 꼴과 `?P` 꼴의 두 식이 가설 안에 있음을 발견합니다. 두 가설에 대해 동시에 매칭하는 예는 이번이 처음입니다. 메타변수 `?P`가 이번에도 비선형이라는 점에 유의하세요. 같은 식이 서로 다른 두 가설에 나타나야 합니다. 이 경우 택틱은 순방향 추론을 사용해 가설 `H₂`를 `?Q`로 바꿉니다.
],
  "imp1": linked(73)[```coq
Example imp1 : ∀ (P : Prop), P → P.
Proof. imp_intuition. Qed.

Example imp2 : ∀ (P Q : Prop), P → (P → Q) → Q.
Proof. imp_intuition. Qed.

Example imp3 : ∀ (P Q R : Prop), (P → Q → R) → (Q → P → R).
Proof. imp_intuition. Qed.
```],
  "nor": linked(74)[```coq
Inductive nor (P Q : Prop) :=
| stroke : ¬P → ¬Q → nor P Q.

Theorem nor_not_or : ∀ (P Q : Prop),
    nor P Q → ¬ (P ∨ Q).
Proof.
  intros. destruct H. unfold not. intros. destruct H. auto. auto.
Qed.

Theorem nor_comm : ∀ (P Q : Prop),
    nor P Q ↔ nor Q P.
Proof.
  intros P Q. split.
  - intros H. destruct H. apply stroke; assumption.
  - intros H. destruct H. apply stroke; assumption.
Qed.

Theorem nor_not : ∀ (P : Prop),
    nor P P ↔ ¬P.
Proof.
  intros P. split.
  - intros H. destruct H. assumption.
  - intros H. apply stroke; assumption.
Qed.
```],
  "연습문제 nor_intuition": body => [
==== 연습문제: 별 4개, 고급 (nor\_intuition) <lf-AltAuto-lab548>

#body
],
  "auto 택틱 75": [
여러분만의 택틱 `nor_intuition`을 만드세요. 이 택틱은 위의 세 정리, 즉 `nor_not_and`, `nor_comm`, `nor_not`를 완전히 자동으로 증명할 수 있어야 합니다. 해답에서 `intuition`이나 다른 자동 해결기를 사용해서는 안 됩니다.
],
  "auto 택틱 76": ```coq
(* Ltac nor_intuition := ... *)
```,
  "nor_comm'": linked(75)[```coq
Theorem nor_comm' : ∀ (P Q : Prop),
    nor P Q ↔ nor Q P.
Proof. (* 여기를 채우세요 *) Admitted.

Theorem nor_not' : ∀ (P : Prop),
    nor P P ↔ ¬P.
Proof. (* 여기를 채우세요 *) Admitted.

Theorem nor_not_and' : ∀ (P Q : Prop),
    nor P Q → ¬ (P ∧ Q).
Proof. (* 여기를 채우세요 *) Admitted.
(* 다음 줄은 수정하지 마세요: *)
Definition manual_grade_for_nor_intuition : option (nat×string) := None.
☐
```],
  // 복습
  "복습 1": [
- `try`, `;`, `repeat`
- `assumption`, `contradiction`, `subst`, `constructor`
- `lia`, `congruence`, `intuition`
- `auto`, `eauto`, `eapply`
- Ltac 함수와 `match` `goal`
],
  "복습 2": ```coq
(* 2026-08-24 09:55 *)
```,
)

#altauto(..side(ids, parts))

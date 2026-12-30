// LibSepSimpl: 부록 - 함축 단순화 택틱: 이 판의 몫. 본문은 /common/slf/libsepsimpl.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/slf/libsepsimpl.typ": libsepsimpl
#show: chapter
#let linked = link-table(read("libsepsimpl.links.tsv"))

#let ids = (
  "LibSepSimpl": <slf-LibSepSimpl>,
  "분리 논리 함축을 위한 펑터": <slf-LibSepSimpl-lab594>,
  "펑터의 가정": <slf-LibSepSimpl-lab595>,
  "연산자": <slf-LibSepSimpl-lab596>,
  "표기법": <slf-LibSepSimpl-lab597>,
  "펑터가 가정하는 성질": <slf-LibSepSimpl-lab598>,
  "펑터의 본문": <slf-LibSepSimpl-lab599>,
  "himpl의 성질": <slf-LibSepSimpl-lab600>,
  "qimpl의 성질": <slf-LibSepSimpl-lab601>,
  "hstar의 성질": <slf-LibSepSimpl-lab602>,
  "표현 술어": <slf-LibSepSimpl-lab603>,
  "hstar로 이루어진 식을 정규화하는 rew_heap 택틱": <slf-LibSepSimpl-lab604>,
  "xpull과 xsimpl이 사용하는 보조 택틱": <slf-LibSepSimpl-lab605>,
  "힙 함축을 위한 xsimpl 택틱과 xpull 택틱": <slf-LibSepSimpl-lab606>,
  "xaffine 임시 정의": <slf-LibSepSimpl-lab607>,
  "xsimpl 같은 택틱을 위한 힌트": <slf-LibSepSimpl-lab608>,
  "반복된 hstar를 뒤집는 보조정리 hstars_reorder_..": <slf-LibSepSimpl-lab609>,
  "깊숙이 있는 가설을 꺼내는 보조정리 hstars_pick_...": <slf-LibSepSimpl-lab610>,
  "xsimpl 택틱에 대한 문서": <slf-LibSepSimpl-lab611>,
  "xsimpl이 사용하는 보조정리를 세우기 위한 기본 상쇄 택틱": <slf-LibSepSimpl-lab612>,
  "전이 보조정리": <slf-LibSepSimpl-lab613>,
  "상쇄할 가설을 고르는 보조정리": <slf-LibSepSimpl-lab614>,
  "택틱의 시작과 종료": <slf-LibSepSimpl-lab615>,
  "단계에 쓰이는 보조 함수": <slf-LibSepSimpl-lab616>,
  "택틱의 단계": <slf-LibSepSimpl-lab617>,
  "택틱 표기법": <slf-LibSepSimpl-lab618>,
  "xchange 택틱": <slf-LibSepSimpl-lab619>,
  "데모": <slf-LibSepSimpl-lab620>,
  "rew_heap 데모": <slf-LibSepSimpl-lab621>,
  "hstars 데모": <slf-LibSepSimpl-lab622>,
  "xsimpl_hint 데모": <slf-LibSepSimpl-lab623>,
  "hstars_pick 데모": <slf-LibSepSimpl-lab624>,
  "hstars_simpl 데모": <slf-LibSepSimpl-lab625>,
  "xsimpl_pick 데모": <slf-LibSepSimpl-lab626>,
  "xpull과 xsimpl 데모": <slf-LibSepSimpl-lab627>,
  "xchange 데모": <slf-LibSepSimpl-lab628>,
)

#let parts = (
  // LibSepSimpl
  "LibSepSimpl 1": ```coq
Set Implicit Arguments.
From SLF Require Export LibCore.
From SLF Require Export LibSepTLCbuffer.
```,
  "LibSepSimpl 2": [
== 분리 논리 함축을 위한 펑터 <slf-LibSepSimpl-lab594>
],
  "LibSepSimpl 3": [
이 파일은 함축 관계를 단순화하는 택틱을 제공하는 펑터로 이루어져 있습니다. 이 택틱은 여러 변형의 분리 논리에서 쓸 수 있다는 점에서 어느 정도 범용적입니다. 그래서 힙 술어의 추상적인 정의를 기준으로 택틱을 구현하려고 펑터를 사용합니다.
],
  "LibSepSimpl 4": [
이 파일은 펑터의 요구 사항을 만족하는 모든 분리 논리 변형에서 성립하는 여러 보조정리를 제공합니다. 또한 다음과 같은 핵심 택틱도 제공합니다.
],
  "LibSepSimpl 5": [
== 펑터의 가정 <slf-LibSepSimpl-lab595>
],
  "LibSepSimpl 6": linked(1)[```coq
Module Type XsimplParams.
```],
  // 연산자
  "hprop": linked(2)[```coq
Parameter hprop : Type.

Parameter himpl : hprop → hprop → Prop.

Definition qimpl A (Q₁ Q₂:A→hprop) :=
  ∀ r, himpl (Q₁ r) (Q₂ r).
```],
  "hempty": linked(3)[```coq
Parameter hempty : hprop.

Parameter hstar : hprop → hprop → hprop.

Parameter hpure : Prop → hprop.

Parameter htop : hprop.

Parameter hgc : hprop.

Parameter hwand : hprop → hprop → hprop.

Parameter qwand : ∀ A, (A→hprop) → (A→hprop) → hprop.

Parameter hexists : ∀ A, (A→hprop) → hprop.

Parameter hforall : ∀ A, (A→hprop) → hprop.
```],
  "haffine": linked(4)[```coq
Parameter haffine : hprop → Prop.
```],
  // 표기법
  "표기법 1": linked(5)[```coq
Declare Scope heap_scope.

Notation "H₁ ==> H₂" := (himpl H₁ H₂)
  (at level 55) : heap_scope.

Notation "Q₁ ===> Q₂" := (qimpl Q₁ Q₂)
  (at level 55) : heap_scope.

Notation "\[]" := (hempty)
  (at level 0) : heap_scope.

Notation "\[ P ]" := (hpure P)
  (at level 0, format "\[ P ]") : heap_scope.

Notation "\Top" := (htop) : heap_scope.

Notation "\GC" := (hgc) : heap_scope.

Notation "H₁ '\*' H₂" := (hstar H₁ H₂)
  (at level 41, right associativity) : heap_scope.

Notation "Q \*+ H" := (fun x ⇒ hstar (Q x) H)
  (at level 40) : heap_scope.

Notation "H₁ \−∗ H₂" := (hwand H₁ H₂)
  (at level 43, right associativity) : heap_scope.

Notation "Q₁ \−−∗ Q₂" := (qwand Q₁ Q₂)
  (at level 43) : heap_scope.

Notation "'\exists' x₁ .. xn , H" :=
  (hexists (fun x₁ ⇒ .. (hexists (fun xn ⇒ H)) ..))
  (at level 39, x₁ binder, H at level 50, right associativity,
   format "'[' '\exists' '/ '  x₁  ..  xn , '/ '  H ']'") : heap_scope.

Notation "'\forall' x₁ .. xn , H" :=
  (hforall (fun x₁ ⇒ .. (hforall (fun xn ⇒ H)) ..))
  (at level 39, x₁ binder, H at level 50, right associativity,
   format "'[' '\forall' '/ '  x₁  ..  xn , '/ '  H ']'") : heap_scope.

Local Open Scope heap_scope.
```],
  "표기법 2": [
=== 펑터가 가정하는 성질 <slf-LibSepSimpl-lab598>
],
  "표기법 3": linked(6)[```coq
Implicit Types P : Prop.
Implicit Types H : hprop.
```],
  "himpl_refl": linked(7)[```coq
Parameter himpl_refl : ∀ H,
  H ==> H.

Parameter himpl_trans : ∀ H₂ H₁ H₃,
  (H₁ ==> H₂) →
  (H₂ ==> H₃) →
  (H₁ ==> H₃).

Parameter himpl_antisym : ∀ H₁ H₂,
  (H₁ ==> H₂) →
  (H₂ ==> H₁) →
  (H₁ = H₂).
```],
  "hstar_hempty_l": linked(8)[```coq
Parameter hstar_hempty_l : ∀ H,
  \[] \* H = H.

Parameter hstar_hempty_r : ∀ H,
  H \* \[] = H.

Parameter hstar_comm : ∀ H₁ H₂,
   H₁ \* H₂ = H₂ \* H₁.

Parameter hstar_assoc : ∀ H₁ H₂ H₃,
  (H₁ \* H₂) \* H₃ = H₁ \* (H₂ \* H₃).
```],
  "himpl_frame_lr": linked(9)[```coq
Parameter himpl_frame_lr : ∀ H₁ H₁' H₂ H₂',
  H₁ ==> H₁' →
  H₂ ==> H₂' →
  (H₁ \* H₂) ==> (H₁' \* H₂').

Parameter himpl_hstar_trans_l : ∀ H₁ H₂ H₃ H₄,
  H₁ ==> H₂ →
  H₂ \* H₃ ==> H₄ →
  H₁ \* H₃ ==> H₄.
```],
  "himpl_hempty_hpure": linked(10)[```coq
Parameter himpl_hempty_hpure : ∀ P,
  P →
  \[] ==> \[P].

Parameter himpl_hstar_hpure_l : ∀ P H H',
  (P → H ==> H') →
  (\[P] \* H) ==> H'.
```],
  "himpl_hexists_l": linked(11)[```coq
Parameter himpl_hexists_l : ∀ A H (J:A→hprop),
  (∀ x, J x ==> H) →
  (hexists J) ==> H.

Parameter himpl_hexists_r : ∀ A (x:A) H J,
  (H ==> J x) →
  H ==> (hexists J).

Parameter hstar_hexists : ∀ A (J:A→hprop) H,
  (hexists J) \* H = hexists (fun x ⇒ (J x) \* H).
```],
  "himpl_hforall_r": linked(12)[```coq
Parameter himpl_hforall_r : ∀ A (J:A→hprop) H,
  (∀ x, H ==> J x) →
  H ==> (hforall J).

Parameter hstar_hforall : ∀ H A (J:A→hprop),
  (hforall J) \* H ==> hforall (J \*+ H).
```],
  "hwand_equiv": linked(13)[```coq
Parameter hwand_equiv : ∀ H₀ H₁ H₂,
  (H₀ ==> H₁ \−∗ H₂) ↔ (H₁ \* H₀ ==> H₂).

Parameter hwand_curry_eq : ∀ H₁ H₂ H₃,
  (H₁ \* H₂) \−∗ H₃ = H₁ \−∗ (H₂ \−∗ H₃).

Parameter hwand_hempty_l : ∀ H,
  (\[] \−∗ H) = H.
```],
  "qwand_equiv": linked(14)[```coq
Parameter qwand_equiv : ∀ H A (Q₁ Q₂:A→hprop),
  H ==> (Q₁ \−−∗ Q₂) ↔ (Q₁ \*+ H) ===> Q₂.

Parameter hwand_cancel : ∀ H₁ H₂,
  H₁ \* (H₁ \−∗ H₂) ==> H₂.

Parameter qwand_specialize : ∀ A (x:A) (Q₁ Q₂:A→hprop),
  (Q₁ \−−∗ Q₂) ==> (Q₁ x \−∗ Q₂ x).
```],
  "himpl_htop_r": linked(15)[```coq
Parameter himpl_htop_r : ∀ H,
  H ==> \Top.

Parameter hstar_htop_htop :
  \Top \* \Top = \Top.
```],
  "haffine_hempty": linked(16)[```coq
Parameter haffine_hempty :
  haffine \[].

Parameter himpl_hgc_r : ∀ H,
  haffine H →
  H ==> \GC.

Parameter hstar_hgc_hgc :
  \GC \* \GC = \GC.

End XsimplParams.
```],
  "표기법 4": [
== 펑터의 본문 <slf-LibSepSimpl-lab599>
],
  "표기법 5": [
펑터의 가정이 모두 만족되면 아래에 진술된 보조정리가 모두 성립하고, 아래에 정의된 택틱을 모두 사용할 수 있습니다.
],
  "표기법 6": linked(17)[```coq
Module XsimplSetup (HP : XsimplParams).
Import HP.

Local Open Scope heap_scope.

Implicit Types H : hprop.
Implicit Types P : Prop.

#[global]
Hint Resolve himpl_refl.
```],
  // himpl의 성질
  "himpl_of_eq": linked(18)[```coq
Lemma himpl_of_eq : ∀ H₁ H₂,
  H₁ = H₂ →
  H₁ ==> H₂.
Proof. intros. subst. applys¬himpl_refl. Qed.

Lemma himpl_of_eq_sym : ∀ H₁ H₂,
  H₁ = H₂ →
  H₂ ==> H₁.
Proof. intros. subst. applys¬himpl_refl. Qed.

Lemma himpl_hstar_trans_l : ∀ H₁ H₂ H₃ H₄,
  H₁ ==> H₂ →
  H₂ \* H₃ ==> H₄ →
  H₁ \* H₃ ==> H₄.
Proof using.
  introv M₁ M₂. applys himpl_trans M₂. applys* himpl_frame_lr M₁.
Qed.
```],
  // qimpl의 성질
  "qimpl_refl": linked(19)[```coq
Lemma qimpl_refl : ∀ A (Q:A→hprop),
  Q ===> Q.
Proof using. intros. hnfs*. Qed.

#[global] Hint Resolve qimpl_refl.

Lemma qimpl_trans : ∀ A (Q₂ Q₁ Q₃:A→hprop),
  (Q₁ ===> Q₂) →
  (Q₂ ===> Q₃) →
  (Q₁ ===> Q₃).
Proof using. introv M₁ M₂. intros v. applys* himpl_trans. Qed.

Lemma qimpl_antisym : ∀ A (Q₁ Q₂:A→hprop),
  (Q₁ ===> Q₂) →
  (Q₂ ===> Q₁) →
  (Q₁ = Q₂).
Proof using. introv M₁ M₂. apply fun_ext_1. intros v. applys* himpl_antisym. Qed.
```],
  // hstar의 성질
  "hstar_comm_assoc": linked(20)[```coq
Lemma hstar_comm_assoc : ∀ H₁ H₂ H₃,
  H₁ \* H₂ \* H₃ = H₂ \* H₁ \* H₃.
Proof using.
  intros. rewrite <- hstar_assoc.
  rewrite (@hstar_comm H₁ H₂). rewrite¬hstar_assoc.
Qed.
```],
  // 표현 술어
  "repr": linked(21)[```coq
Definition repr (A:Type) (S:A→hprop) (x:A) : hprop :=
  S x.

Notation "x '~>' S" := (repr S x)
  (at level 33, no associativity) : heap_scope.

Lemma repr_eq : ∀ (A:Type) (S:A→hprop) (x:A),
  (x ~> S) = (S x).
Proof using. auto. Qed.
```],
  "Id": linked(22)[```coq
Definition Id {A:Type} (X:A) (x:A) :=
  \[ X = x ].
```],
  "xrepr_clean_core": linked(23)[```coq
Ltac xrepr_clean_core tt :=
  repeat match goal with ⊢ context C [?p ~> ?E] ⇒
   match E with (fun _ ⇒ _) ⇒
     let E' := eval cbv beta in (E p) in
     let G' := context C [E'] in
     let G := match goal with ⊢ ?G ⇒ G end in
     change G with G' end end.

Tactic Notation "xrepr_clean" :=
  xrepr_clean_core tt.

Lemma repr_id : ∀ A (x X:A),
  (x ~> Id X) = \[X = x].
Proof using. intros. unfold Id. xrepr_clean. auto. Qed.
```],
  // hstar로 이루어진 식을 정규화하는 rew_heap 택틱
  "star_post_empty": linked(24)[```coq
Lemma star_post_empty : ∀ B (Q:B→hprop),
  Q \*+ \[] = Q.
Proof using. extens. intros. rewrite* hstar_hempty_r. Qed.

#[global]
Hint Rewrite hstar_hempty_l hstar_hempty_r
            hstar_assoc star_post_empty hwand_hempty_l : rew_heap.

Tactic Notation "rew_heap" :=
  autorewrite with rew_heap.
Tactic Notation "rew_heap" "in" "*" :=
  autorewrite with rew_heap in *.
Tactic Notation "rew_heap" "in" hyp(H) :=
  autorewrite with rew_heap in H.

Tactic Notation "rew_heap" "~" :=
  rew_heap; auto_tilde.
Tactic Notation "rew_heap" "~" "in" "*" :=
  rew_heap in *; auto_tilde.
Tactic Notation "rew_heap" "~" "in" hyp(H) :=
  rew_heap in H; auto_tilde.

Tactic Notation "rew_heap" "*" :=
  rew_heap; auto_star.
Tactic Notation "rew_heap" "*" "in" "*" :=
  rew_heap in *; auto_star.
Tactic Notation "rew_heap" "*" "in" hyp(H) :=
  rew_heap in H; auto_star.

#[global]
Hint Rewrite hstar_assoc : rew_heap_assoc.

Tactic Notation "rew_heap_assoc" :=
  autorewrite with rew_heap_assoc.
```],
  // xpull과 xsimpl이 사용하는 보조 택틱
  "remove_empty_heaps_from": linked(25)[```coq
Ltac remove_empty_heaps_from H :=
  match H with context[ ?H₁ \* \[] ] ⇒
    match is_evar_as_bool H₁ with
    | false ⇒ rewrite (@hstar_hempty_r H₁)
    | true ⇒ let X := fresh in
              set (X := H₁);
              rewrite (@hstar_hempty_r X);
              subst X
    end end.

Ltac remove_empty_heaps_haffine tt :=
  repeat match goal with ⊢ haffine ?H ⇒ remove_empty_heaps_from H end.

Ltac remove_empty_heaps_left tt :=
  repeat match goal with ⊢ ?H₁ ==> _ ⇒ remove_empty_heaps_from H₁ end.

Ltac remove_empty_heaps_right tt :=
  repeat match goal with ⊢ _ ==> ?H₂ ⇒ remove_empty_heaps_from H₂ end.
```],
  // 힙 함축을 위한 xsimpl 택틱과 xpull 택틱
  // xaffine 임시 정의
  "xaffine_core": linked(26)[```coq
Ltac xaffine_core tt := (* 나중에 일반화할 예정 *)
  try solve [ assumption | apply haffine_hempty ].

Tactic Notation "xaffine" :=
  xaffine_core tt.
```],
  // xsimpl 같은 택틱을 위한 힌트
  "Xsimpl_hint": linked(27)[```coq
Inductive Xsimpl_hint : list Boxer → Type :=
  | xsimpl_hint : ∀ (L:list Boxer), Xsimpl_hint L.

Ltac xsimpl_hint_put L :=
  let H := fresh "Hint" in
  generalize (xsimpl_hint L); intros H.

Ltac xsimpl_hint_next cont :=
  match goal with H: Xsimpl_hint ((boxer ?x)::?L) ⊢ _ ⇒
    clear H; xsimpl_hint_put L; cont x end.

Ltac xsimpl_hint_remove tt :=
  match goal with H: Xsimpl_hint _ ⊢ _ ⇒ clear H end.
```],
  // 반복된 hstar를 뒤집는 보조정리 hstars_reorder_..
  "반복된 hstar를 뒤집는 보조정리 hstars_reorder_.. 1": [
`hstars_flip` `tt`는 `H₁` `\*` `..` `\*` `Hn` `\*` `\[]=` `?H` 꼴의 목표에 적용되며, `H`를 `Hn` `\*` `...` `\*` `H₁` `\*` `\[]`로 인스턴스화합니다. 지원하는 최대 항수인 9를 넘어 `n` `>` `9`이면, 이 택틱은 `H`를 원래의 좌변과 단일화합니다.
],
  "hstars_flip_0": linked(28)[```coq
Lemma hstars_flip_0 :
  \[] = \[].
Proof using. auto. Qed.

Lemma hstars_flip_1 : ∀ H₁,
  H₁ \* \[] = H₁ \* \[].
Proof using. auto. Qed.

Lemma hstars_flip_2 : ∀ H₁ H₂,
  H₁ \* H₂ \* \[] = H₂ \* H₁ \* \[].
Proof using. intros. rew_heap. rewrite (hstar_comm H₂). rew_heap¬. Qed.

Lemma hstars_flip_3 : ∀ H₁ H₂ H₃,
  H₁ \* H₂ \* H₃ \* \[] = H₃ \* H₂ \* H₁ \* \[].
Proof using. intros. rewrite <- (hstars_flip_2 H₁). rew_heap. rewrite (hstar_comm H₃). rew_heap¬. Qed.

Lemma hstars_flip_4 : ∀ H₁ H₂ H₃ H₄,
  H₁ \* H₂ \* H₃ \* H₄ \* \[] = H₄ \* H₃ \* H₂ \* H₁ \* \[].
Proof using. intros. rewrite <- (hstars_flip_3 H₁). rew_heap. rewrite (hstar_comm H₄). rew_heap¬. Qed.

Lemma hstars_flip_5 : ∀ H₁ H₂ H₃ H₄ H₅,
  H₁ \* H₂ \* H₃ \* H₄ \* H₅ \* \[] = H₅ \* H₄ \* H₃ \* H₂ \* H₁ \* \[].
Proof using. intros. rewrite <- (hstars_flip_4 H₁). rew_heap. rewrite (hstar_comm H₅). rew_heap¬. Qed.

Lemma hstars_flip_6 : ∀ H₁ H₂ H₃ H₄ H₅ H₆,
    H₁ \* H₂ \* H₃ \* H₄ \* H₅ \* H₆ \* \[]
  = H₆ \* H₅ \* H₄ \* H₃ \* H₂ \* H₁ \* \[].
Proof using. intros. rewrite <- (hstars_flip_5 H₁). rew_heap. rewrite (hstar_comm H₆). rew_heap¬. Qed.

Lemma hstars_flip_7 : ∀ H₁ H₂ H₃ H₄ H₅ H₆ H₇,
    H₁ \* H₂ \* H₃ \* H₄ \* H₅ \* H₆ \* H₇ \* \[]
  = H₇ \* H₆ \* H₅ \* H₄ \* H₃ \* H₂ \* H₁ \* \[].
Proof using. intros. rewrite <- (hstars_flip_6 H₁). rew_heap. rewrite (hstar_comm H₇). rew_heap¬. Qed.

Lemma hstars_flip_8 : ∀ H₁ H₂ H₃ H₄ H₅ H₆ H₇ H₈,
    H₁ \* H₂ \* H₃ \* H₄ \* H₅ \* H₆ \* H₇ \* H₈ \* \[]
  = H₈ \* H₇ \* H₆ \* H₅ \* H₄ \* H₃ \* H₂ \* H₁ \* \[].
Proof using. intros. rewrite <- (hstars_flip_7 H₁). rew_heap. rewrite (hstar_comm H₈). rew_heap¬. Qed.

Lemma hstars_flip_9 : ∀ H₁ H₂ H₃ H₄ H₅ H₆ H₇ H₈ H₉,
    H₁ \* H₂ \* H₃ \* H₄ \* H₅ \* H₆ \* H₇ \* H₈ \* H₉ \* \[]
  = H₉ \* H₈ \* H₇ \* H₆ \* H₅ \* H₄ \* H₃ \* H₂ \* H₁ \* \[].
Proof using. intros. rewrite <- (hstars_flip_8 H₁). rew_heap. rewrite (hstar_comm H₉). rew_heap¬. Qed.

Ltac hstars_flip_lemma i :=
  match number_to_nat i with
  | 0%nat ⇒ constr:(hstars_flip_0)
  | 1%nat ⇒ constr:(hstars_flip_1)
  | 2%nat ⇒ constr:(hstars_flip_2)
  | 3%nat ⇒ constr:(hstars_flip_3)
  | 4%nat ⇒ constr:(hstars_flip_4)
  | 5%nat ⇒ constr:(hstars_flip_5)
  | 6%nat ⇒ constr:(hstars_flip_6)
  | 7%nat ⇒ constr:(hstars_flip_7)
  | 8%nat ⇒ constr:(hstars_flip_8)
  | 9%nat ⇒ constr:(hstars_flip_9)
  | _ ⇒ constr:(hstars_flip_1) (* 지원하지 않음 *)
  end.

Ltac hstars_arity i Hs :=
  match Hs with
  | \[] ⇒ constr:(i)
  | ?H₁ \* ?H₂ ⇒ hstars_arity (S i) H₂
  end.

Ltac hstars_flip_arity tt :=
  match goal with ⊢ ?HL = ?HR ⇒ hstars_arity 0%nat HL end.

Ltac hstars_flip tt :=
  let i := hstars_flip_arity tt in
  let L := hstars_flip_lemma i in
  eapply L.
```],
  // 깊숙이 있는 가설을 꺼내는 보조정리 hstars_pick_...
  "깊숙이 있는 가설을 꺼내는 보조정리 hstars_pick_... 1": [
`hstars_search` `Hs` `test`는 `H₁` `\*` `...` `\*` `Hn` `\*` `\[]` 또는 `H₁` `\*` `...` `\*` `Hn` 꼴의 식 `Hs`에 적용됩니다. 이 택틱은 택틱이 성공할 때까지 각 `Hi`에 대해 차례로 함수 `test` `i` `Hi`를 호출합니다. 끝에 `\[]` 없이 `test` `n` `Hn`을 호출하게 되는 특별한 경우에는 호출이 `test` `(hstars_last` `n)` `Hn` 꼴이 되는데, 여기서 `hstars_last`는 항등 태그입니다.
],
  "hstars_last": linked(29)[```coq
Definition hstars_last (A:Type) (X:A) := X.

Ltac hstars_search Hs test :=
  let rec aux i Hs :=
    first [ match Hs with ?H \* _ ⇒ test i H end
          | match Hs with _ \* ?Hs' ⇒ aux (S i) Hs' end
          | match Hs with ?H ⇒ test (hstars_last i) H end ] in
  aux 1%nat Hs.
```],
  "hstars_pick_1": linked(30)[```coq
Lemma hstars_pick_1 : ∀ H₁ H,
  H₁ \* H = H₁ \* H.
Proof using. auto. Qed.

Lemma hstars_pick_2 : ∀ H₁ H₂ H,
  H₁ \* H₂ \* H = H₂ \* H₁ \* H.
Proof using. intros. rewrite¬(hstar_comm_assoc H₁). Qed.

Lemma hstars_pick_3 : ∀ H₁ H₂ H₃ H,
  H₁ \* H₂ \* H₃ \* H = H₃ \* H₁ \* H₂ \* H.
Proof using. intros. rewrite¬(hstar_comm_assoc H₂). applys hstars_pick_2. Qed.

Lemma hstars_pick_4 : ∀ H₁ H₂ H₃ H₄ H,
  H₁ \* H₂ \* H₃ \* H₄ \* H = H₄ \* H₁ \* H₂ \* H₃ \* H.
Proof using. intros. rewrite¬(hstar_comm_assoc H₃). applys hstars_pick_3. Qed.

Lemma hstars_pick_5 : ∀ H₁ H₂ H₃ H₄ H₅ H,
  H₁ \* H₂ \* H₃ \* H₄ \* H₅ \* H = H₅ \* H₁ \* H₂ \* H₃ \* H₄ \* H.
Proof using. intros. rewrite¬(hstar_comm_assoc H₄). applys hstars_pick_4. Qed.

Lemma hstars_pick_6 : ∀ H₁ H₂ H₃ H₄ H₅ H₆ H,
    H₁ \* H₂ \* H₃ \* H₄ \* H₅ \* H₆ \* H
  = H₆ \* H₁ \* H₂ \* H₃ \* H₄ \* H₅ \* H.
Proof using. intros. rewrite¬(hstar_comm_assoc H₅). applys hstars_pick_5. Qed.

Lemma hstars_pick_7 : ∀ H₁ H₂ H₃ H₄ H₅ H₆ H₇ H,
    H₁ \* H₂ \* H₃ \* H₄ \* H₅ \* H₆ \* H₇ \* H
  = H₇ \* H₁ \* H₂ \* H₃ \* H₄ \* H₅ \* H₆ \* H.
Proof using. intros. rewrite¬(hstar_comm_assoc H₆). applys hstars_pick_6. Qed.

Lemma hstars_pick_8 : ∀ H₁ H₂ H₃ H₄ H₅ H₆ H₇ H₈ H,
    H₁ \* H₂ \* H₃ \* H₄ \* H₅ \* H₆ \* H₇ \* H₈ \* H
  = H₈ \* H₁ \* H₂ \* H₃ \* H₄ \* H₅ \* H₆ \* H₇ \* H.
Proof using. intros. rewrite¬(hstar_comm_assoc H₇). applys hstars_pick_7. Qed.

Lemma hstars_pick_9 : ∀ H₁ H₂ H₃ H₄ H₅ H₆ H₇ H₈ H₉ H,
    H₁ \* H₂ \* H₃ \* H₄ \* H₅ \* H₆ \* H₇ \* H₈ \* H₉ \* H
  = H₉ \* H₁ \* H₂ \* H₃ \* H₄ \* H₅ \* H₆ \* H₇ \* H₈ \* H.
Proof using. intros. rewrite¬(hstar_comm_assoc H₈). applys hstars_pick_8. Qed.

Lemma hstars_pick_last_1 : ∀ H₁,
  H₁ = H₁.
Proof using. auto. Qed.

Lemma hstars_pick_last_2 : ∀ H₁ H₂,
  H₁ \* H₂ = H₂ \* H₁.
Proof using. intros. rewrite¬(hstar_comm). Qed.

Lemma hstars_pick_last_3 : ∀ H₁ H₂ H₃,
  H₁ \* H₂ \* H₃ = H₃ \* H₁ \* H₂.
Proof using. intros. rewrite¬(hstar_comm H₂). applys hstars_pick_2. Qed.

Lemma hstars_pick_last_4 : ∀ H₁ H₂ H₃ H₄,
  H₁ \* H₂ \* H₃ \* H₄ = H₄ \* H₁ \* H₂ \* H₃.
Proof using. intros. rewrite¬(hstar_comm H₃). applys hstars_pick_3. Qed.

Lemma hstars_pick_last_5 : ∀ H₁ H₂ H₃ H₄ H₅,
  H₁ \* H₂ \* H₃ \* H₄ \* H₅ = H₅ \* H₁ \* H₂ \* H₃ \* H₄.
Proof using. intros. rewrite¬(hstar_comm H₄). applys hstars_pick_4. Qed.

Lemma hstars_pick_last_6 : ∀ H₁ H₂ H₃ H₄ H₅ H₆,
    H₁ \* H₂ \* H₃ \* H₄ \* H₅ \* H₆
  = H₆ \* H₁ \* H₂ \* H₃ \* H₄ \* H₅.
Proof using. intros. rewrite¬(hstar_comm H₅). applys hstars_pick_5. Qed.

Lemma hstars_pick_last_7 : ∀ H₁ H₂ H₃ H₄ H₅ H₆ H₇,
    H₁ \* H₂ \* H₃ \* H₄ \* H₅ \* H₆ \* H₇
  = H₇ \* H₁ \* H₂ \* H₃ \* H₄ \* H₅ \* H₆.
Proof using. intros. rewrite¬(hstar_comm H₆). applys hstars_pick_6. Qed.

Lemma hstars_pick_last_8 : ∀ H₁ H₂ H₃ H₄ H₅ H₆ H₇ H₈,
    H₁ \* H₂ \* H₃ \* H₄ \* H₅ \* H₆ \* H₇ \* H₈
  = H₈ \* H₁ \* H₂ \* H₃ \* H₄ \* H₅ \* H₆ \* H₇.
Proof using. intros. rewrite¬(hstar_comm H₇). applys hstars_pick_7. Qed.

Lemma hstars_pick_last_9 : ∀ H₁ H₂ H₃ H₄ H₅ H₆ H₇ H₈ H₉,
    H₁ \* H₂ \* H₃ \* H₄ \* H₅ \* H₆ \* H₇ \* H₈ \* H₉
  = H₉ \* H₁ \* H₂ \* H₃ \* H₄ \* H₅ \* H₆ \* H₇ \* H₈.
Proof using. intros. rewrite¬(hstar_comm H₈). applys hstars_pick_8. Qed.

Ltac hstars_pick_lemma i :=
  let unsupported tt := fail 100 "hstars_pick supports only arity up to 9" in
  match i with
  | hstars_last ?j ⇒ match number_to_nat j with
    | 1%nat ⇒ constr:(hstars_pick_last_1)
    | 2%nat ⇒ constr:(hstars_pick_last_2)
    | 3%nat ⇒ constr:(hstars_pick_last_3)
    | 4%nat ⇒ constr:(hstars_pick_last_4)
    | 5%nat ⇒ constr:(hstars_pick_last_5)
    | 6%nat ⇒ constr:(hstars_pick_last_6)
    | 7%nat ⇒ constr:(hstars_pick_last_7)
    | 8%nat ⇒ constr:(hstars_pick_last_8)
    | 9%nat ⇒ constr:(hstars_pick_last_9)
    | _ ⇒ unsupported tt
    end
  | ?j ⇒ match number_to_nat j with
    | 1%nat ⇒ constr:(hstars_pick_1)
    | 2%nat ⇒ constr:(hstars_pick_2)
    | 3%nat ⇒ constr:(hstars_pick_3)
    | 4%nat ⇒ constr:(hstars_pick_4)
    | 5%nat ⇒ constr:(hstars_pick_5)
    | 6%nat ⇒ constr:(hstars_pick_6)
    | 7%nat ⇒ constr:(hstars_pick_7)
    | 8%nat ⇒ constr:(hstars_pick_8)
    | 9%nat ⇒ constr:(hstars_pick_9)
    | _ ⇒ unsupported tt
    end
  end.
```],
  // xsimpl 택틱에 대한 문서
  "Xsimpl": linked(31)[```coq
Definition Xsimpl (HL HR:hprop*hprop*hprop) :=
  let '(Hla,Hlw,Hlt) := HL in
  let '(Hra,Hrg,Hrt) := HR in
  Hla \* Hlw \* Hlt ==> Hra \* Hrg \* Hrt.
```],
  "protect": linked(32)[```coq
Definition protect (A:Type) (X:A) : A := X.
```],
  "Xsimpl_trans_l": linked(33)[```coq
Lemma Xsimpl_trans_l : ∀ Hla1 Hlw1 Hlt1 Hla2 Hlw2 Hlt2 HR,
  Xsimpl (Hla2,Hlw2,Hlt2) HR →
  Hla1 \* Hlw1 \* Hlt1 ==> Hla2 \* Hlw2 \* Hlt2 →
  Xsimpl (Hla1,Hlw1,Hlt1) HR.
Proof using.
  introv M₁ E. destruct HR as [[Hra Hrg] Hrt]. unfolds Xsimpl.
  applys* himpl_trans M₁.
Qed.

Lemma Xsimpl_trans_r : ∀ Hra1 Hrg1 Hrt1 Hra2 Hrg2 Hrt2 HL,
  Xsimpl HL (Hra2,Hrg2,Hrt2) →
  Hra2 \* Hrg2 \* Hrt2 ==> Hra1 \* Hrg1 \* Hrt1 →
  Xsimpl HL (Hra1,Hrg1,Hrt1).
Proof using.
  introv M₁ E. destruct HL as [[Hla Hlw] Hlt]. unfolds Xsimpl.
  applys* himpl_trans M₁.
Qed.

Lemma Xsimpl_trans : ∀ Hla1 Hlw1 Hlt1 Hla2 Hlw2 Hlt2 Hra1 Hrg1 Hrt1 Hra2 Hrg2 Hrt2,
  Xsimpl (Hla2,Hlw2,Hlt2) (Hra2,Hrg2,Hrt2) →
  (Hla2 \* Hlw2 \* Hlt2 ==> Hra2 \* Hrg2 \* Hrt2 →
   Hla1 \* Hlw1 \* Hlt1 ==> Hra1 \* Hrg1 \* Hrt1) →
  Xsimpl (Hla1,Hlw1,Hlt1) (Hra1,Hrg1,Hrt1).
Proof using. introv M₁ E. unfolds Xsimpl. eauto. Qed.
```],
  // xsimpl이 사용하는 보조정리를 세우기 위한 기본 상쇄 택틱
  "hstars_simpl_start": linked(34)[```coq
Lemma hstars_simpl_start : ∀ H₁ H₂,
  H₁ \* \[] ==> \[] \* H₂ \* \[] →
  H₁ ==> H₂.
Proof using. introv M. rew_heap¬in *. Qed.

Lemma hstars_simpl_keep : ∀ H₁ Ha H Ht,
  H₁ ==> (H \* Ha) \* Ht →
  H₁ ==> Ha \* H \* Ht.
Proof using. introv M. rew_heap in *. rewrite¬hstar_comm_assoc. Qed.

Lemma hstars_simpl_cancel : ∀ H₁ Ha H Ht,
  H₁ ==> Ha \* Ht →
  H \* H₁ ==> Ha \* H \* Ht.
Proof using. introv M. rewrite hstar_comm_assoc. applys¬himpl_frame_lr. Qed.

Lemma hstars_simpl_pick_lemma : ∀ H₁ H₁' H₂,
  H₁ = H₁' →
  H₁' ==> H₂ →
  H₁ ==> H₂.
Proof using. introv M. subst¬. Qed.

Ltac hstars_simpl_pick i :=
  (* 참고: 여기서는 hstars_pick_last 보조정리들이 필요할 일이 전혀 없어야 합니다 *)
  let L := hstars_pick_lemma i in
  eapply hstars_simpl_pick_lemma; [ apply L | ].

Ltac hstars_simpl_start tt :=
  match goal with ⊢ ?H₁ ==> ?H₂ ⇒ idtac end;
  applys hstars_simpl_start;
  rew_heap_assoc.

Ltac hstars_simpl_step tt :=
  match goal with ⊢ ?Hl ==> ?Ha \* ?H \* ?H₂ ⇒
    first [
      hstars_search Hl ltac:(fun i H' ⇒
        match H' with H ⇒ hstars_simpl_pick i end);
      apply hstars_simpl_cancel
    | apply hstars_simpl_keep ]
  end.

Ltac hstars_simpl_post tt :=
  rew_heap; try apply himpl_refl.

Ltac hstars_simpl_core tt :=
  hstars_simpl_start tt;
  repeat (hstars_simpl_step tt);
  hstars_simpl_post tt.

Tactic Notation "hstars_simpl" :=
  hstars_simpl_core tt.
```],
  // 전이 보조정리
  "xpull_protect": linked(35)[```coq
Lemma xpull_protect : ∀ H₁ H₂,
  H₁ ==> protect H₂ →
  H₁ ==> H₂.
Proof using. auto. Qed.

Lemma xsimpl_start : ∀ H₁ H₂,
  Xsimpl (\[], \[], (H₁ \* \[])) (\[], \[], (H₂ \* \[])) →
  H₁ ==> H₂.
Proof using. introv M. unfolds Xsimpl. rew_heap¬in *. Qed.
(* 참고: 이 보조정리를 적용한 뒤 rewrite hstar_assoc를 반복합니다 *)
```],
  "xsimpl_l_start": linked(36)[```coq
Ltac xsimpl_l_start M :=
  introv M;
  match goal with HR: hprop*hprop*hprop ⊢ _ ⇒
    destruct HR as [[Hra Hrg] Hrt]; unfolds Xsimpl end.

Ltac xsimpl_l_start' M :=
  xsimpl_l_start M; applys himpl_trans (rm M); hstars_simpl.

Lemma xsimpl_l_hempty : ∀ Hla Hlw Hlt HR,
  Xsimpl (Hla, Hlw, Hlt) HR →
  Xsimpl (Hla, Hlw, (\[] \* Hlt)) HR.
Proof using. xsimpl_l_start' M. Qed.

Lemma xsimpl_l_hpure : ∀ P Hla Hlw Hlt HR,
  (P → Xsimpl (Hla, Hlw, Hlt) HR) →
  Xsimpl (Hla, Hlw, (\[P] \* Hlt)) HR.
Proof using.
  xsimpl_l_start M. rewrite hstars_pick_3. applys* himpl_hstar_hpure_l.
Qed.

Lemma xsimpl_l_hexists : ∀ A (J:A→hprop) Hla Hlw Hlt HR,
  (∀ x, Xsimpl (Hla, Hlw, (J x \* Hlt)) HR) →
  Xsimpl (Hla, Hlw, (hexists J \* Hlt)) HR.
Proof using.
  xsimpl_l_start M. rewrite hstars_pick_3. rewrite hstar_hexists.
  applys* himpl_hexists_l. intros. rewrite¬<- hstars_pick_3.
Qed.

Lemma xsimpl_l_acc_wand : ∀ H Hla Hlw Hlt HR,
  Xsimpl (Hla, (H \* Hlw), Hlt) HR →
  Xsimpl (Hla, Hlw, (H \* Hlt)) HR.
Proof using. xsimpl_l_start' M. Qed.

Lemma xsimpl_l_acc_other : ∀ H Hla Hlw Hlt HR,
  Xsimpl ((H \* Hla), Hlw, Hlt) HR →
  Xsimpl (Hla, Hlw, (H \* Hlt)) HR.
Proof using. xsimpl_l_start' M. Qed.
```],
  "xsimpl_l_cancel_hwand_hempty": linked(37)[```coq
Lemma xsimpl_l_cancel_hwand_hempty : ∀ H₂ Hla Hlw Hlt HR,
  Xsimpl (Hla, Hlw, (H₂ \* Hlt)) HR →
  Xsimpl (Hla, ((\[] \−∗ H₂) \* Hlw), Hlt) HR.
Proof using. xsimpl_l_start' M. Qed.

Lemma xsimpl_l_cancel_hwand : ∀ H₁ H₂ Hla Hlw Hlt HR,
  Xsimpl (\[], Hlw, (Hla \* H₂ \* Hlt)) HR →
  Xsimpl ((H₁ \* Hla), ((H₁ \−∗ H₂) \* Hlw), Hlt) HR.
Proof using. xsimpl_l_start' M. applys¬hwand_cancel. Qed.

Lemma xsimpl_l_cancel_qwand : ∀ A (x:A) (Q₁ Q₂:A→hprop) Hla Hlw Hlt HR,
  Xsimpl (\[], Hlw, (Hla \* Q₂ x \* Hlt)) HR →
  Xsimpl ((Q₁ x \* Hla), ((Q₁ \−−∗ Q₂) \* Hlw), Hlt) HR.
Proof using.
  xsimpl_l_start' M. rewrite hstar_comm. applys himpl_hstar_trans_l.
  applys qwand_specialize x. rewrite hstar_comm. applys hwand_cancel.
Qed.

Lemma xsimpl_l_keep_wand : ∀ H Hla Hlw Hlt HR,
  Xsimpl ((H \* Hla), Hlw, Hlt) HR →
  Xsimpl (Hla, (H \* Hlw), Hlt) HR.
Proof using. xsimpl_l_start' M. Qed.

Lemma xsimpl_l_hwand_reorder : ∀ H₁ H₁' H₂ Hla Hlw Hlt HR,
  H₁ = H₁' →
  Xsimpl (Hla, ((H₁' \−∗ H₂) \* Hlw), Hlt) HR →
  Xsimpl (Hla, ((H₁ \−∗ H₂) \* Hlw), Hlt) HR.
Proof using. intros. subst*. Qed.

Lemma xsimpl_l_cancel_hwand_hstar : ∀ H₁ H₂ H₃ Hla Hlw Hlt HR,
  Xsimpl (Hla, Hlw, ((H₂ \−∗ H₃) \* Hlt)) HR →
  Xsimpl ((H₁ \* Hla), (((H₁ \* H₂) \−∗ H₃) \* Hlw), Hlt) HR.
Proof using.
  xsimpl_l_start' M. rewrite hwand_curry_eq. applys hwand_cancel.
Qed.

Lemma xsimpl_l_cancel_hwand_hstar_hempty : ∀ H₂ H₃ Hla Hlw Hlt HR,
  Xsimpl (Hla, Hlw, ((H₂ \−∗ H₃) \* Hlt)) HR →
  Xsimpl (Hla, (((\[] \* H₂) \−∗ H₃) \* Hlw), Hlt) HR.
Proof using. xsimpl_l_start' M. Qed.
```],
  "xsimpl_r_start": linked(38)[```coq
Ltac xsimpl_r_start M :=
  introv M;
  match goal with HL: hprop*hprop*hprop ⊢ _ ⇒
    destruct HL as [[Hla Hlw] Hlt]; unfolds Xsimpl end.

Ltac xsimpl_r_start' M :=
  xsimpl_r_start M; applys himpl_trans (rm M); hstars_simpl.

Lemma xsimpl_r_hempty : ∀ Hra Hrg Hrt HL,
  Xsimpl HL (Hra, Hrg, Hrt) →
  Xsimpl HL (Hra, Hrg, (\[] \* Hrt)).
Proof using. xsimpl_r_start' M. Qed.

Lemma xsimpl_r_hwand_same : ∀ H Hra Hrg Hrt HL,
  Xsimpl HL (Hra, Hrg, Hrt) →
  Xsimpl HL (Hra, Hrg, ((H \−∗ H) \* Hrt)).
Proof using. xsimpl_r_start' M. rewrite hwand_equiv. rew_heap¬. Qed.

Lemma xsimpl_r_hpure : ∀ P Hra Hrg Hrt HL,
  P →
  Xsimpl HL (Hra, Hrg, Hrt) →
  Xsimpl HL (Hra, Hrg, (\[P] \* Hrt)).
Proof using.
  introv HP. xsimpl_r_start' M. applys* himpl_hempty_hpure.
Qed.

Lemma xsimpl_r_hexists : ∀ A (x:A) (J:A→hprop) Hra Hrg Hrt HL,
  Xsimpl HL (Hra, Hrg, (J x \* Hrt)) →
  Xsimpl HL (Hra, Hrg, (hexists J \* Hrt)).
Proof using. xsimpl_r_start' M. applys* himpl_hexists_r. Qed.

Lemma xsimpl_r_id : ∀ A (x X:A) Hra Hrg Hrt HL,
  (X = x) →
  Xsimpl HL (Hra, Hrg, Hrt) →
  Xsimpl HL (Hra, Hrg, (x ~> Id X \* Hrt)).
Proof using.
  introv →. xsimpl_r_start' M. rewrite repr_id.
  applys* himpl_hempty_hpure.
Qed.

Lemma xsimpl_r_id_unify : ∀ A (x:A) Hra Hrg Hrt HL,
  Xsimpl HL (Hra, Hrg, Hrt) →
  Xsimpl HL (Hra, Hrg, (x ~> Id x \* Hrt)).
Proof using. introv M. applys¬xsimpl_r_id. Qed.

Lemma xsimpl_r_keep : ∀ H Hra Hrg Hrt HL,
  Xsimpl HL ((H \* Hra), Hrg, Hrt) →
  Xsimpl HL (Hra, Hrg, (H \* Hrt)).
Proof using. xsimpl_r_start' M. Qed.
```],
  "xsimpl_r_hgc_or_htop": linked(39)[```coq
  (* H는 \GC나 \Top이어야 함 *)
Lemma xsimpl_r_hgc_or_htop : ∀ H Hra Hrg Hrt HL,
  Xsimpl HL (Hra, (H \* Hrg), Hrt) →
  Xsimpl HL (Hra, Hrg, (H \* Hrt)).
Proof using. xsimpl_r_start' M. Qed.

Lemma xsimpl_r_htop_replace_hgc : ∀ Hra Hrg Hrt HL,
  Xsimpl HL (Hra, (\Top \* Hrg), Hrt) →
  Xsimpl HL (Hra, (\GC \* Hrg), (\Top \* Hrt)).
Proof using. xsimpl_r_start' M. applys himpl_hgc_r. xaffine. Qed.

Lemma xsimpl_r_hgc_drop : ∀ Hra Hrg Hrt HL,
  Xsimpl HL (Hra, Hrg, Hrt) →
  Xsimpl HL (Hra, Hrg, (\GC \* Hrt)).
Proof using. xsimpl_r_start' M. applys himpl_hgc_r. xaffine. Qed.

Lemma xsimpl_r_htop_drop : ∀ Hra Hrg Hrt HL,
  Xsimpl HL (Hra, Hrg, Hrt) →
  Xsimpl HL (Hra, Hrg, (\Top \* Hrt)).
Proof using. xsimpl_r_start' M. applys himpl_htop_r. Qed.
```],
  "xsimpl_lr_start": linked(40)[```coq
Ltac xsimpl_lr_start M :=
  introv M; unfolds Xsimpl; rew_heap in *.

Ltac xsimpl_lr_start' M :=
  xsimpl_lr_start M; hstars_simpl;
  try (applys himpl_trans (rm M); hstars_simpl).

Lemma xsimpl_lr_cancel_same : ∀ H Hla Hlw Hlt Hra Hrg Hrt,
  Xsimpl (Hla, Hlw, Hlt) (Hra, Hrg, Hrt) →
  Xsimpl ((H \* Hla), Hlw, Hlt) (Hra, Hrg, (H \* Hrt)).
Proof using. xsimpl_lr_start' M. Qed.

Lemma xsimpl_lr_cancel_htop : ∀ H Hla Hlw Hlt Hra Hrg Hrt,
  Xsimpl (Hla, Hlw, Hlt) (Hra, (\Top \* Hrg), Hrt) →
  Xsimpl ((H \* Hla), Hlw, Hlt) (Hra, (\Top \* Hrg), Hrt).
Proof using.
  xsimpl_lr_start M. rewrite (hstar_comm_assoc Hra) in *.
  rewrite <- hstar_htop_htop. rew_heap. applys himpl_frame_lr M.
  applys himpl_htop_r.
Qed.

Lemma xsimpl_lr_cancel_hgc : ∀ Hla Hlw Hlt Hra Hrg Hrt,
  Xsimpl (Hla, Hlw, Hlt) (Hra, (\GC \* Hrg), Hrt) →
  Xsimpl ((\GC \* Hla), Hlw, Hlt) (Hra, (\GC \* Hrg), Hrt).
Proof using.
  xsimpl_lr_start M. rewrite (hstar_comm_assoc Hra).
  rewrite <- hstar_hgc_hgc at 2. rew_heap.
  applys¬himpl_frame_lr. applys himpl_trans M. hstars_simpl.
Qed.

Lemma xsimpl_lr_cancel_eq : ∀ H₁ H₂ Hla Hlw Hlt Hra Hrg Hrt,
  (H₁ = H₂) →
  Xsimpl (Hla, Hlw, Hlt) (Hra, Hrg, Hrt) →
  Xsimpl ((H₁ \* Hla), Hlw, Hlt) (Hra, Hrg, (H₂ \* Hrt)).
Proof using. introv →. apply¬xsimpl_lr_cancel_same. Qed.

Lemma xsimpl_lr_cancel_eq_repr : ∀ A p (E₁ E₂:A→hprop) Hla Hlw Hlt Hra Hrg Hrt,
  E₁ = E₂ →
  Xsimpl (Hla, Hlw, Hlt) (Hra, Hrg, Hrt) →
  Xsimpl (((p ~> E₁) \* Hla), Hlw, Hlt) (Hra, Hrg, ((p ~> E₂) \* Hrt)).
Proof using. introv M. subst. apply¬xsimpl_lr_cancel_same. Qed.

Lemma xsimpl_lr_hwand : ∀ H₁ H₂ Hla,
  Xsimpl (\[], \[], (H₁ \* Hla)) (\[], \[], H₂ \* \[]) →
  Xsimpl (Hla, \[], \[]) ((H₁ \−∗ H₂) \* \[], \[], \[]).
Proof using.
  xsimpl_lr_start' M. rewrite hwand_equiv.
  applys himpl_trans (rm M). hstars_simpl.
Qed.

Lemma xsimpl_lr_hwand_hfalse : ∀ Hla H₁,
  Xsimpl (Hla, \[], \[]) ((\[False] \−∗ H₁) \* \[], \[], \[]).
Proof using.
  intros. generalize True. xsimpl_lr_start M. rewrite hwand_equiv.
  applys himpl_hstar_hpure_l. auto_false.
Qed.

Lemma xsimpl_lr_qwand : ∀ A (Q₁ Q₂:A→hprop) Hla,
  (∀ x, Xsimpl (\[], \[], (Q₁ x \* Hla)) (\[], \[], Q₂ x \* \[])) →
  Xsimpl (Hla, \[], \[]) ((Q₁ \−−∗ Q₂) \* \[], \[], \[]).
Proof using.
  xsimpl_lr_start M. rewrite qwand_equiv. intros x.
  specializes M x. rew_heap¬in M.
Qed.

Lemma xsimpl_lr_qwand_unit : ∀ (Q₁ Q₂:unit→hprop) Hla,
  Xsimpl (\[], \[], (Q₁ tt \* Hla)) (\[], \[], (Q₂ tt \* \[])) →
  Xsimpl (Hla, \[], \[]) ((Q₁ \−−∗ Q₂) \* \[], \[], \[]).
Proof using. introv M. applys xsimpl_lr_qwand. intros []. applys M. Qed.

Lemma xsimpl_lr_hforall : ∀ A (J:A→hprop) Hla,
  (∀ x, Xsimpl (\[], \[], Hla) (\[], \[], J x \* \[])) →
  Xsimpl (Hla, \[], \[]) ((hforall J) \* \[], \[], \[]).
Proof using.
  xsimpl_lr_start M. applys himpl_hforall_r. intros x.
  specializes M x. rew_heap¬in M.
Qed.

Lemma himpl_lr_refl : ∀ Hla,
  Xsimpl (Hla, \[], \[]) (Hla, \[], \[]).
Proof using. intros. unfolds Xsimpl. hstars_simpl. Qed.

Lemma himpl_lr_qwand_unify : ∀ A (Q:A→hprop) Hla,
  Xsimpl (Hla, \[], \[]) ((Q \−−∗ (Q \*+ Hla)) \* \[], \[], \[]).
Proof using. intros. unfolds Xsimpl. hstars_simpl. rewrite¬qwand_equiv. Qed.

Lemma himpl_lr_htop : ∀ Hla Hrg,
  Xsimpl (\[], \[], \[]) (\[], Hrg, \[]) →
  Xsimpl (Hla, \[], \[]) (\[], (\Top \* Hrg), \[]).
Proof using.
  xsimpl_lr_start M. rewrite <- (hstar_hempty_l Hla).
  applys himpl_hstar_trans_l M. hstars_simpl. apply himpl_htop_r.
Qed.

Lemma himpl_lr_hgc : ∀ Hla Hrg,
  haffine Hla →
  Xsimpl (\[], \[], \[]) (\[], Hrg, \[]) →
  Xsimpl (Hla, \[], \[]) (\[], (\GC \* Hrg), \[]).
Proof using.
  introv N. xsimpl_lr_start M. rewrite <- (hstar_hempty_l Hla).
  applys himpl_hstar_trans_l M. hstars_simpl. apply* himpl_hgc_r.
Qed.

Lemma xsimpl_lr_exit_nogc : ∀ Hla Hra,
  Hla ==> Hra →
  Xsimpl (Hla, \[], \[]) (Hra, \[], \[]).
Proof using. introv M. unfolds Xsimpl. hstars_simpl. auto. Qed.

Lemma xsimpl_lr_exit : ∀ Hla Hra Hrg,
  Hla ==> Hra \* Hrg →
  Xsimpl (Hla, \[], \[]) (Hra, Hrg, \[]).
Proof using. introv M. unfolds Xsimpl. hstars_simpl. rewrite¬hstar_comm. Qed.
```],
  "xsimpl_flip_acc_l": linked(41)[```coq
Lemma xsimpl_flip_acc_l : ∀ Hla Hra Hla' Hrg,
  Hla = Hla' →
  Xsimpl (Hla', \[], \[]) (Hra, Hrg, \[]) →
  Xsimpl (Hla, \[], \[]) (Hra, Hrg, \[]).
Proof using. introv E₁ M. subst*. Qed.

Lemma xsimpl_flip_acc_r : ∀ Hla Hra Hra' Hrg,
  Hra = Hra' →
  Xsimpl (Hla, \[], \[]) (Hra', Hrg, \[]) →
  Xsimpl (Hla, \[], \[]) (Hra, Hrg, \[]).
Proof using. introv E₁ M. subst*. Qed.

Ltac xsimpl_flip_acc_l tt :=
  eapply xsimpl_flip_acc_l; [ hstars_flip tt | ].

Ltac xsimpl_flip_acc_r tt :=
  eapply xsimpl_flip_acc_r; [ hstars_flip tt | ].

Ltac xsimpl_flip_acc_lr tt :=
  xsimpl_flip_acc_l tt; xsimpl_flip_acc_r tt.
```],
  // 상쇄할 가설을 고르는 보조정리
  "xsimpl_pick_lemma": linked(42)[```coq
Lemma xsimpl_pick_lemma : ∀ Hla1 Hla2 Hlw Hlt HR,
  Hla1 = Hla2 →
  Xsimpl (Hla2, Hlw, Hlt) HR →
  Xsimpl (Hla1, Hlw, Hlt) HR.
Proof using. introv M. subst¬. Qed.

Ltac xsimpl_pick i :=
  let L := hstars_pick_lemma i in
  eapply xsimpl_pick_lemma; [ apply L | ].
```],
  "xsimpl_pick_st": linked(43)[```coq
Ltac xsimpl_pick_st f :=
  match goal with ⊢ Xsimpl (?Hla, ?Hlw, ?Hlt) ?HR ⇒
    hstars_search Hla ltac:(fun i H ⇒
      match f H with true ⇒ xsimpl_pick i end)
  end.
```],
  "xsimpl_pick_syntactically": linked(44)[```coq
Ltac xsimpl_pick_syntactically H :=
  xsimpl_pick_st ltac:(fun H' ⇒
    match H' with H ⇒ constr:(true) end).
```],
  "xsimpl_pick_unifiable": linked(45)[```coq
Ltac xsimpl_pick_unifiable H :=
  match goal with ⊢ Xsimpl (?Hla, ?Hlw, ?Hlt) ?HR ⇒
    hstars_search Hla ltac:(fun i H' ⇒
      unify H H'; xsimpl_pick i)
  end.
```],
  "xsimpl_pick_same": ```coq
Ltac xsimpl_pick_same H :=
  xsimpl_pick_unifiable H.
```,
  "xsimpl_pick_applied": linked(46)[```coq
Ltac xsimpl_pick_applied Q :=
  xsimpl_pick_st ltac:(fun H' ⇒
    match H' with Q _ ⇒ constr:(true) end).
```],
  "repr_get_predicate": linked(47)[```coq
Ltac repr_get_predicate H :=
  match H with ?p ~> ?E ⇒ get_head E end.
```],
  "xsimpl_pick_repr": linked(48)[```coq
Ltac xsimpl_pick_repr H :=
  match H with ?p ~> ?E ⇒
    let R := get_head E in
    xsimpl_pick_st ltac:(fun H' ⇒
      match H' with (p ~> ?E') ⇒
        let R' := get_head E' in
        match R' with R ⇒ constr:(true) end end)
  end.
```],
  // 택틱의 시작과 종료
  "xsimpl_handle_qimpl": linked(49)[```coq
Opaque Xsimpl.

Ltac xsimpl_handle_qimpl tt :=
  match goal with
  | ⊢ @qimpl _ _ ?Q₂ ⇒ is_evar Q₂; apply qimpl_refl
  | ⊢ @qimpl unit ?Q₁ ?Q₂ ⇒ let t := fresh "_tt" in intros t; destruct t
  | ⊢ @qimpl _ _ _ ⇒ let r := fresh "r" in intros r
  | ⊢ himpl _ ?H₂ ⇒ is_evar H₂; apply himpl_refl
  | ⊢ himpl _ _ ⇒ idtac
  | ⊢ @eq hprop _ _ ⇒ applys himpl_antisym
  | ⊢ @eq (_ → hprop) _ _ ⇒ applys fun_ext_1; applys himpl_antisym
  | _ ⇒ fail 1 "not a goal for xsimpl/xpull"
  end.

Ltac xsimpl_intro tt :=
  applys xsimpl_start.

Ltac xpull_start tt :=
  pose ltac_mark;
  intros;
  xsimpl_handle_qimpl tt;
  applys xpull_protect;
  xsimpl_intro tt.

Ltac xsimpl_start tt :=
  pose ltac_mark;
  intros;
  xsimpl_handle_qimpl tt;
  xsimpl_intro tt.

Ltac xsimpl_post_before_generalize tt :=
  idtac.

Ltac xsimpl_post_after_generalize tt :=
  idtac.

Ltac himpl_post_processing_for_hyp H :=
  idtac.

Ltac xsimpl_handle_false_subgoals tt :=
  tryfalse.

Ltac xsimpl_clean tt :=
  try remove_empty_heaps_right tt;
  try remove_empty_heaps_left tt;
  try xsimpl_hint_remove tt.

Ltac gen_until_mark_with_processing_and_cleaning cont :=
  match goal with H: ?T ⊢ _ ⇒
  match T with
  | ltac_Mark ⇒ clear H
  | _ ⇒ cont H;
         let T := type of H in
         generalize H; clear H;
         (* Prop 타입이 아닌 비의존 가설은 폐기합니다 *)
         try (match goal with ⊢ _ → _ ⇒
              match type of T with
              | Prop ⇒ idtac
              | _ ⇒ intros _
              end end);
         gen_until_mark_with_processing cont
  end end.

Ltac xsimpl_generalize tt :=
  xsimpl_post_before_generalize tt;
  xsimpl_handle_false_subgoals tt;
  gen_until_mark_with_processing_and_cleaning
    ltac:(himpl_post_processing_for_hyp);
  xsimpl_post_after_generalize tt.

Ltac xsimpl_post tt :=
  xsimpl_clean tt;
  xsimpl_generalize tt.

Ltac xpull_post tt :=
  xsimpl_clean tt;
  unfold protect;
  xsimpl_generalize tt.
```],
  // 단계에 쓰이는 보조 함수
  "단계에 쓰이는 보조 함수 1": [
`xsimpl_lr_cancel_eq_repr_post` `tt`는 `E₁`과 `E₂`가 같은 머리 기호, 즉 같은 표현 술어 `R`을 공유하는 경우에 `p` `~>` `E₁`을 `p` `~>` `E₂`와 상쇄하면서 생기는 `E₁` `=` `E₂` 꼴의 목표를 단순화하기 위한 것입니다.
],
  "xsimpl_lr_cancel_eq_repr_post": ```coq
Ltac xsimpl_lr_cancel_eq_repr_post tt :=
  try fequal; try reflexivity.
  (* 나중에 레코드에 맞게 다듬어짐 *)
```,
  "단계에 쓰이는 보조 함수 2": [
`xsimpl_r_hexists_apply` `tt`는 `xsimpl_r_hexists`를 적용하는 택틱으로, 존재 양화의 인스턴스화를 지정하는 힌트가 있으면 그것을 활용합니다(위의 힌트 절을 참고하세요).
],
  "xsimpl_r_hexists_apply": linked(50)[```coq
(* 참고: \∃ (EA:Enc ?A)를 올바르게 처리하려면 eapply 대신 nrapply를 사용해야 함 *)
Ltac xsimpl_r_hexists_apply tt :=
  first [
    xsimpl_hint_next ltac:(fun x ⇒
      match x with
      | __ ⇒ nrapply xsimpl_r_hexists
      | _ ⇒ apply (@xsimpl_r_hexists _ x)
      end)
  | nrapply xsimpl_r_hexists ].
```],
  "단계에 쓰이는 보조 함수 3": [
`xsimpl_hook` `H`는 특정 종류의 힙 술어(예를 들어 `hsingle`)의 상쇄를 처리하도록 바꿔 정의할 수 있습니다.
],
  "xsimpl_hook": ```coq
Ltac xsimpl_hook H := fail.
```,
  // 택틱의 단계
  "xsimpl_hwand_hstars_l": linked(51)[```coq
Ltac xsimpl_hwand_hstars_l tt :=
  match goal with ⊢ Xsimpl (?Hla, ((?H1s \−∗ ?H₂) \* ?Hlw), \[]) ?HR ⇒
    hstars_search H1s ltac:(fun i H ⇒
      let L := hstars_pick_lemma i in
      eapply xsimpl_l_hwand_reorder;
      [ apply L
      | match H with
        | \[] ⇒ apply xsimpl_l_cancel_hwand_hstar_hempty
        | _ ⇒ xsimpl_pick_same H; apply xsimpl_l_cancel_hwand_hstar
        end
      ])
  end.

Ltac xsimpl_step_l cancel_wands :=
  (* 다음 줄은 xsimpl_step_l tt 호출과의 하위 호환성을 위한 것입니다. *)
  let cancel_wands := match cancel_wands with tt ⇒ constr:(true) | ?x ⇒ x end in
  match goal with ⊢ Xsimpl ?HL ?HR ⇒
  match HL with
  | (?Hla, ?Hlw, (?H \* ?Hlt)) ⇒
    match H with
    | \[] ⇒ eapply xsimpl_l_hempty
    | \[?P] ⇒ eapply xsimpl_l_hpure; intro
    | ?H₁ \* ?H₂ ⇒ rewrite (@hstar_assoc H₁ H₂)
    | hexists ?J ⇒ eapply xsimpl_l_hexists; intro
    | ?H₁ \−∗ ?H₂ ⇒ eapply xsimpl_l_acc_wand
    | ?Q₁ \−−∗ ?Q₂ ⇒ eapply xsimpl_l_acc_wand
    | _ ⇒ eapply xsimpl_l_acc_other
    end
  | (?Hla, ((?H₁ \−∗ ?H₂) \* ?Hlw), \[]) ⇒
      match H₁ with
      | \[] ⇒ apply xsimpl_l_cancel_hwand_hempty
      | (_ \* _) ⇒ xsimpl_hwand_hstars_l tt
      | _ ⇒
        match cancel_wands with
        | true ⇒ xsimpl_pick_same H₁; eapply xsimpl_l_cancel_hwand (* 그렇지 않으면 계속 진행 *)
        | _ ⇒ eapply xsimpl_l_keep_wand
        end
      end
  | (?Hla, ((?Q₁ \−−∗ ?Q₂) \* ?Hlw), \[]) ⇒
        match cancel_wands with
        | true ⇒ xsimpl_pick_applied Q₁; eapply xsimpl_l_cancel_qwand (* 그렇지 않으면 계속 진행 *)
        | _ ⇒ eapply xsimpl_l_keep_wand
        end
  end end.

Ltac xsimpl_hgc_or_htop_cancel cancel_item cancel_lemma :=
  (* 다음 꼴의 목표에 적용됨:
     match goal with ⊢ Xsimpl (?Hla, \[], \[]) (?Hra, (?H \* ?Hrg), ?Hrt) ⇒ *)
  repeat (xsimpl_pick_same cancel_item; apply cancel_lemma).

Ltac xsimpl_hgc_or_htop_step tt :=
  match goal with ⊢ Xsimpl (?Hla, \[], \[]) (?Hra, ?Hrg, (?H \* ?Hrt)) ⇒
    match constr:((Hrg,H)) with
    | (\[], \GC) ⇒ applys xsimpl_r_hgc_or_htop;
                    xsimpl_hgc_or_htop_cancel (\GC) xsimpl_lr_cancel_hgc
    | (\[], \Top) ⇒ applys xsimpl_r_hgc_or_htop;
                    xsimpl_hgc_or_htop_cancel (\GC) xsimpl_lr_cancel_htop;
                    xsimpl_hgc_or_htop_cancel (\Top) xsimpl_lr_cancel_htop
    | (\GC \* \[], \Top) ⇒ applys xsimpl_r_htop_replace_hgc;
                            xsimpl_hgc_or_htop_cancel (\Top) xsimpl_lr_cancel_htop
    | (\GC \* \[], \GC) ⇒ applys xsimpl_r_hgc_drop
    | (\Top \* \[], \GC) ⇒ applys xsimpl_r_hgc_drop
    | (\Top \* \[], \Top) ⇒ applys xsimpl_r_htop_drop
    end end.

Ltac xsimpl_cancel_same H :=
  xsimpl_pick_same H; apply xsimpl_lr_cancel_same.

Ltac xsimpl_step_r tt :=
  match goal with ⊢ Xsimpl (?Hla, \[], \[]) (?Hra, ?Hrg, (?H \* ?Hrt)) ⇒
  match H with
  | ?H' ⇒ xsimpl_hook H (* 그렇지 않으면 계속 진행 *)
  | \[] ⇒ apply xsimpl_r_hempty
  | \[?P] ⇒ apply xsimpl_r_hpure
  | ?H₁ \* ?H₂ ⇒ rewrite (@hstar_assoc H₁ H₂)
  | ?H \−∗ ?H'eqH ⇒
      match H with
      | \[?P] ⇒ fail 1 (* P에 모순이 들어 있을 수 있으므로 상쇄하지 않음 *)
      | _ ⇒
        match H'eqH with
        | H ⇒ eapply xsimpl_r_hwand_same
     (* | protect H => 보호된 경우에는 일부러 단일화를 거부함*)
        end
      end
  | hexists ?J ⇒ xsimpl_r_hexists_apply tt
  | \GC ⇒ xsimpl_hgc_or_htop_step tt
  | \Top ⇒ xsimpl_hgc_or_htop_step tt
  | protect ?H' ⇒ eapply xsimpl_r_keep
  | protect ?Q' _ ⇒ eapply xsimpl_r_keep
  | ?H' ⇒ is_not_evar H;  xsimpl_cancel_same H (* 그렇지 않으면 계속 진행 *)
  | ?p ~> _ ⇒ xsimpl_pick_repr H; eapply xsimpl_lr_cancel_eq_repr;
               [ xsimpl_lr_cancel_eq_repr_post tt | ]  (* 그렇지 않으면 계속 진행 *)
  | ?x ~> Id ?X ⇒ has_no_evar x; eapply xsimpl_r_id
    | ?x ~> ?T_evar ?X_evar ⇒ has_no_evar x; is_evar T_evar; is_evar X_evar;
                           eapply xsimpl_r_id_unify
  | _ ⇒ eapply xsimpl_r_keep
  end end.

Ltac xsimpl_step_lr tt :=
  match goal with ⊢ Xsimpl (?Hla, \[], \[]) (?Hra, ?Hrg, \[]) ⇒
    match Hrg with
    | \[] ⇒
       match Hra with
       | ?H₁ \* \[] ⇒
         match H₁ with
         | ?Hra_evar ⇒ is_evar Hra_evar; rew_heap; eapply himpl_lr_refl (* 그렇지 않으면 계속 진행 *)
         | ?Q₁ \−−∗ ?Q₂ ⇒ is_evar Q₂; eapply himpl_lr_qwand_unify
         | \[False] \−∗ ?H₂ ⇒ apply xsimpl_lr_hwand_hfalse
         | ?H₁ \−∗ ?H₂ ⇒ xsimpl_flip_acc_l tt; apply xsimpl_lr_hwand
         | ?Q₁ \−−∗ ?Q₂ ⇒
             xsimpl_flip_acc_l tt;
             match H₁ with
             | @qwand unit ?Q₁' ?Q₂' ⇒ eapply xsimpl_lr_qwand_unit
             | _ ⇒ eapply xsimpl_lr_qwand; intro
             end
         | hforall _ ⇒ xsimpl_flip_acc_l tt; apply xsimpl_lr_hforall; intro
                                 end
       | \[] ⇒ eapply himpl_lr_refl
       | _ ⇒ xsimpl_flip_acc_lr tt; eapply xsimpl_lr_exit_nogc
       end
    | (\Top \* _) ⇒ eapply himpl_lr_htop
    | (\GC \* _) ⇒ eapply himpl_lr_hgc;
                    [ try remove_empty_heaps_haffine tt; xaffine | ]
    | ?Hrg' ⇒ xsimpl_flip_acc_lr tt; eapply xsimpl_lr_exit
  end end.


Ltac xsimpl_step cancel_wands :=
  first [ xsimpl_step_l cancel_wands
        | xsimpl_step_r tt
        | xsimpl_step_lr tt ].
```],
  // 택틱 표기법
  "xpull_core": linked(52)[```coq
Ltac xpull_core tt :=
  xpull_start tt;
  repeat (xsimpl_step tt);
  xpull_post tt.

Tactic Notation "xpull" := xpull_core tt.
Tactic Notation "xpull" "~" := xpull; auto_tilde.
Tactic Notation "xpull" "*" := xpull; auto_star.

Ltac xsimpl_core_mode cancel_wands :=
  xsimpl_start tt;
  repeat (xsimpl_step cancel_wands);
  xsimpl_post tt.

Ltac xsimpl_core tt := (* 마법 지팡이를 상쇄함 *)
  xsimpl_core_mode constr:(true).

Ltac xsimpl_no_cancel_wand tt := (* 마법 지팡이를 상쇄하지 않음 *)
  xsimpl_core_mode constr:(false).

Tactic Notation "xsimpl" := xsimpl_core tt.
Tactic Notation "xsimpl" "~" := xsimpl; auto_tilde.
Tactic Notation "xsimpl" "*" := xsimpl; auto_star.

Tactic Notation "xsimpl" constr(L) :=
  match type of L with
  | list Boxer ⇒ xsimpl_hint_put L
  | _ ⇒ xsimpl_hint_put (boxer L :: nil)
  end; xsimpl.
Tactic Notation "xsimpl" constr(X₁) constr(X₂) :=
  xsimpl (>> X₁ X₂).
Tactic Notation "xsimpl" constr(X₁) constr(X₂) constr(X₃) :=
  xsimpl (>> X₁ X₂ X₃).
  Tactic Notation "xsimpl" constr(X₁) constr(X₂) constr(X₃) constr(X₄):=
  xsimpl (>> X₁ X₂ X₃ X₄).
Tactic Notation "xsimpl" constr(X₁) constr(X₂) constr(X₃) constr(X₄) constr(X₅) :=
  xsimpl (>> X₁ X₂ X₃ X₄ X₅).
Tactic Notation "xsimpl" constr(X₁) constr(X₂) constr(X₃) constr(X₄) constr(X₅) constr(X₆) :=
  xsimpl (>> X₁ X₂ X₃ X₄ X₅ X₆).

Tactic Notation "xsimpl" "~" constr(L) :=
  xsimpl L; auto_tilde.
Tactic Notation "xsimpl" "~" constr(X₁) constr(X₂) :=
  xsimpl X₁ X₂; auto_tilde.
Tactic Notation "xsimpl" "~" constr(X₁) constr(X₂) constr(X₃) :=
  xsimpl X₁ X₂ X₃; auto_tilde.
Tactic Notation "xsimpl" "~" constr(X₁) constr(X₂) constr(X₃) constr(X₄):=
  xsimpl X₁ X₂ X₃ X₄; auto_tilde.
Tactic Notation "xsimpl" "~" constr(X₁) constr(X₂) constr(X₃) constr(X₄) constr(X₅) :=
  xsimpl X₁ X₂ X₃ X₄ X₅; auto_tilde.
Tactic Notation "xsimpl" "~" constr(X₁) constr(X₂) constr(X₃) constr(X₄) constr(X₅) constr(X₆) :=
  xsimpl X₁ X₂ X₃ X₄ X₅ X₆; auto_tilde.

Tactic Notation "xsimpl" "*" constr(L) :=
  xsimpl L; auto_star.
Tactic Notation "xsimpl" "*" constr(X₁) constr(X₂) :=
  xsimpl X₁ X₂; auto_star.
Tactic Notation "xsimpl" "*" constr(X₁) constr(X₂) constr(X₃) :=
  xsimpl X₁ X₂ X₃; auto_star.
Tactic Notation "xsimpl" "*" constr(X₁) constr(X₂) constr(X₃) constr(X₄):=
  xsimpl X₁ X₂ X₃ X₄; auto_star.
Tactic Notation "xsimpl" "*" constr(X₁) constr(X₂) constr(X₃) constr(X₄) constr(X₅) :=
  xsimpl X₁ X₂ X₃ X₄ X₅; auto_star.
Tactic Notation "xsimpl" "*" constr(X₁) constr(X₂) constr(X₃) constr(X₄) constr(X₅) constr(X₆) :=
  xsimpl X₁ X₂ X₃ X₄ X₅ X₆; auto_star.
```],
  // xchange 택틱
  "xchange_lemma": linked(53)[```coq
Lemma xchange_lemma : ∀ H₁ H₂ H₃ H₄,
  H₁ ==> H₂ →
  H₃ ==> H₁ \* (H₂ \−∗ protect H₄) →
  H₃ ==> H₄.
Proof using.
  introv M₁ M₂. applys himpl_trans (rm M₂).
  applys himpl_hstar_trans_l (rm M₁). applys hwand_cancel.
Qed.

Ltac xchange_apply L :=
  eapply xchange_lemma; [ eapply L | ].

(* 아래에서 modifier는 __ 또는 himpl_of_eq
   또는 himpl_of_eq_sym 중 하나입니다 *)

Ltac xchange_build_entailment modifier K :=
  match modifier with
  | __ ⇒
     match type of K with
     | _ = _ ⇒ constr:(@himpl_of_eq _ _ K)
     | _ ⇒ constr:(K)
     end
  | _ ⇒ constr:(@modifier _ _ K)
  end.

Ltac xchange_perform L modifier cont :=
  forwards_nounfold_then L ltac:(fun K ⇒
    let X := fresh "TEMP" in
    set (X := K); (* 중간에 set을 거치는 것이 필요한 듯함 *)
    let M := xchange_build_entailment modifier K in
    clear X;
    xchange_apply M;
    cont tt).

Ltac xchange_core L modifier cont :=
  pose ltac_mark;
  intros;
  match goal with
  | ⊢ _ ==> _ ⇒ idtac
  | ⊢ _ ===> _ ⇒ let x := fresh "r" in intros x
  end;
  xchange_perform L modifier cont;
  gen_until_mark.
```],
  "xchange_hidden": linked(54)[```coq
Definition xchange_hidden (P:Type) (e:P) := e.

Notation "'__XCHANGE_FAILED_TO_MATCH_PRECONDITION__'" :=
  (@xchange_hidden _ _).

Ltac xchange_report_error tt :=
  match goal with ⊢ context [?H₁ \−∗ protect ?H₂] ⇒
    change (H₁ \−∗ protect H₂) with (@xchange_hidden _ (H₁ \−∗ protect H₂)) end.

Ltac xchange_xpull_cont tt :=
  xsimpl; first
  [ xchange_report_error tt
  | unfold protect; try solve [ apply himpl_refl ] ].

Ltac xchange_xpull_cont_basic tt := (* 오류 보고가 없는 버전 *)
  xsimpl; unfold protect; try solve [ apply himpl_refl ].

Ltac xchange_xsimpl_cont tt :=
  unfold protect; xsimpl; try solve [ apply himpl_refl ].

Ltac xchange_nosimpl_base E modifier :=
  xchange_core E modifier ltac:(idcont).

Tactic Notation "xchange_nosimpl" constr(E) :=
  xchange_nosimpl_base E __.
Tactic Notation "xchange_nosimpl" "->" constr(E) :=
  xchange_nosimpl_base E himpl_of_eq.
Tactic Notation "xchange_nosimpl" "<-" constr(E) :=
  xchange_nosimpl_base himpl_of_eq_sym.

Ltac xchange_base E modif :=
  xchange_core E modif ltac:(xchange_xpull_cont).

Tactic Notation "xchange" constr(E) :=
  xchange_base E __.
Tactic Notation "xchange" "~" constr(E) :=
  xchange E; auto_tilde.
Tactic Notation "xchange" "*" constr(E) :=
  xchange E; auto_star.

Tactic Notation "xchange" "->" constr(E) :=
  xchange_base E himpl_of_eq.
Tactic Notation "xchange"  "~" "->" constr(E) :=
  xchange → E; auto_tilde.
Tactic Notation "xchange" "*" "->" constr(E) :=
  xchange → E; auto_star.

Tactic Notation "xchange" "<-" constr(E) :=
  xchange_base E himpl_of_eq_sym.
Tactic Notation "xchange" "~" "<-" constr(E) :=
  xchange <- E; auto_tilde.
Tactic Notation "xchange" "*" "<-" constr(E) :=
  xchange <- E; auto_star.

Ltac xchanges_base E modif :=
  xchange_core E modif ltac:(xchange_xsimpl_cont).

Tactic Notation "xchanges" constr(E) :=
  xchanges_base E __.
Tactic Notation "xchanges" "~" constr(E) :=
  xchanges E; auto_tilde.
Tactic Notation "xchanges" "*" constr(E) :=
  xchanges E; auto_star.

Tactic Notation "xchanges" "->" constr(E) :=
  xchanges_base E himpl_of_eq.
Tactic Notation "xchanges"  "~" "->" constr(E) :=
  xchanges → E; auto_tilde.
Tactic Notation "xchanges" "*" "->" constr(E) :=
  xchanges → E; auto_star.

Tactic Notation "xchanges" "<-" constr(E) :=
  xchanges_base E himpl_of_eq_sym.
Tactic Notation "xchanges" "~" "<-" constr(E) :=
  xchanges <- E; auto_tilde.
Tactic Notation "xchanges" "*" "<-" constr(E) :=
  xchanges <- E; auto_star.

Tactic Notation "xchange" constr(E₁) "," constr(E₂) :=
  xchange E₁; try xchange E₂.
Tactic Notation "xchange" constr(E₁) "," constr(E₂) "," constr(E₃) :=
  xchange E₁; try xchange E₂; try xchange E₃.
Tactic Notation "xchange" constr(E₁) "," constr(E₂) "," constr(E₃) "," constr(E₄) :=
  xchange E₁; try xchange E₂; try xchange E₃; try xchange E₄.
```],
  // 데모
  // rew_heap 데모
  "rew_heap_demo_with_evar": linked(55)[```coq
Lemma rew_heap_demo_with_evar : ∀ H₁ H₂ H₃,
  (∀ H, H₁ \* (H \* H₂) \* \[] = H₃ → True) → True.
Proof using.
  introv M. dup 3.
  { eapply M. rewrite hstar_assoc. rewrite hstar_assoc. demo. }
  { eapply M. rew_heap_assoc. demo. }
  { eapply M. rew_heap. demo. }
Abort.
```],
  // hstars 데모
  "hstars_flip_demo": linked(56)[```coq
Lemma hstars_flip_demo : ∀ H₁ H₂ H₃ H₄,
  (∀ H, H₁ \* H₂ \* H₃ \* H₄ \* \[] = H → H = H → True) → True.
Proof using.
  introv M. eapply M. hstars_flip tt.
Abort.

Lemma hstars_flip_demo_0 :
  (∀ H, \[] = H → H = H → True) → True.
Proof using.
  introv M. eapply M. hstars_flip tt.
Abort.
```],
  // xsimpl_hint 데모
  "xsimpl_demo_hints": linked(57)[```coq
Lemma xsimpl_demo_hints : ∃ n, n = 3.
Proof using.
  xsimpl_hint_put (>> 3 true).
  xsimpl_hint_next ltac:(fun x ⇒ ∃ x).
  xsimpl_hint_remove tt.
Abort.
```],
  // hstars_pick 데모
  "demo_hstars_pick_1": linked(58)[```coq
Lemma demo_hstars_pick_1 : ∀ H₁ H₂ H₃ H₄ Hresult,
  (∀ H, H₁ \* H₂ \* H₃ \* H₄ = H → H = Hresult → True) → True.
Proof using.
  introv M. dup 2.
  { eapply M. let L := hstars_pick_lemma 3 in eapply L. demo. }
  { eapply M. let L := hstars_pick_lemma (hstars_last 4) in eapply L. demo. }
Qed.
```],
  // hstars_simpl 데모
  "demo_hstars_simpl_1": linked(59)[```coq
Lemma demo_hstars_simpl_1 : ∀ H₁ H₂ H₃ H₄ H₅,
  H₂ ==> H₅ →
  H₁ \* H₂ \* H₃ \* H₄ ==> H₄ \* H₅ \* H₃ \* H₁.
Proof using.
  intros. dup.
  { hstars_simpl_start tt.
    hstars_simpl_step tt.
    hstars_simpl_step tt.
    hstars_simpl_step tt.
    hstars_simpl_step tt.
    hstars_simpl_post tt. auto. }
  { hstars_simpl. auto. }
Qed.

Lemma demo_hstars_simpl_2 : ∀ H₁ H₂ H₃ H₄ H₅,
  (∀ H, H \* H₂ \* H₃ \* H₄ ==> H₄ \* H₅ \* H₃ \* H₁ → True) → True.
Proof using.
  introv M. eapply M. hstars_simpl.
Abort.
```],
  // xsimpl_pick 데모
  "xsimpl_pick_demo": linked(60)[```coq
Lemma xsimpl_pick_demo : ∀ (Q:bool→hprop) (P:Prop) H₁ H₂ H₃ Hlw Hlt Hra Hrg Hrt,
  (∀ HX HY,
    Xsimpl ((H₁ \* H₂ \* H₃ \* Q true \* (\[P] \−∗ HX) \* HY \* \[]), Hlw, Hlt)
           (Hra, Hrg, Hrt)
  → True) → True.
Proof using.
  introv M. applys (rm M).
  let L := hstars_pick_lemma 2%nat in set (X:=L).
  eapply xsimpl_pick_lemma. apply X.
  xsimpl_pick 2%nat.
  xsimpl_pick_same H₃.
  xsimpl_pick_applied Q.
  xsimpl_pick_same H₂.
  xsimpl_pick_unifiable H₃.
  xsimpl_pick_unifiable \[True].
  xsimpl_pick_unifiable (\[P] \−∗ H₁).
Abort.
```],
  // xpull과 xsimpl 데모
  "xpull_demo": linked(61)[```coq
Tactic Notation "xpull0" := xpull_start tt.
Tactic Notation "xsimpl0" := xsimpl_start tt.
Tactic Notation "xsimpl1" := xsimpl_step tt.
Tactic Notation "xsimpl2" := xsimpl_post tt.
Tactic Notation "xsimpll" := xsimpl_step_l tt.
Tactic Notation "xsimplr" := xsimpl_step_r tt.
Tactic Notation "xsimpllr" := xsimpl_step_lr tt.

Declare Scope xsimpl_scope.

Notation "'HSIMPL' Hla Hlw Hlt =====> Hra Hrg Hrt" := (Xsimpl (Hla, Hlw, Hlt) (Hra, Hrg, Hrt))
  (at level 69, Hla, Hlw, Hlt, Hra, Hrg, Hrt at level 0,
   format "'[v' 'HSIMPL' '/' Hla  '/' Hlw  '/' Hlt  '/' =====> '/' Hra  '/' Hrg  '/' Hrt ']'")
  : xsimpl_scope.

Local Open Scope xsimpl_scope.

Lemma xpull_demo : ∀ H₁ H₂ H₃ H,
  (H₁ \* \[] \* (H₂ \* \∃ (y:int) z (n:nat), \[y = y + z + n]) \* H₃) ==> H.
Proof using.
  dup.
  { intros. xpull0. xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1.
    xsimpl1. xsimpl1. xsimpl2. demo. }
  { xpull. intros. demo. }
Abort.

Lemma xsimpl_demo_stars : ∀ H₁ H₂ H₃ H₄ H₅,
  H₁ \* H₂ \* H₃ \* H₄ ==> H₄ \* H₃ \* H₅ \* H₂.
Proof using.
  dup 3.
  { xpull. demo. }
  { intros. xsimpl0. xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1.
    xsimpl1. xsimpl1. xsimpl1. xsimpl1. demo. }
  { intros. xsimpl. demo. }
Abort.

Lemma xsimpl_demo_keep_order : ∀ H₁ H₂ H₃ H₄ H₅ H₆ H₇,
  H₁ \* H₂ \* H₃ \* H₄ ==> H₅ \* H₃ \* H₆ \* H₇.
Proof using. intros. xsimpl. demo. Abort.

Lemma xsimpl_demo_stars_top : ∀ H₁ H₂ H₃ H₄ H₅,
  H₁ \* H₂ \* H₃ \* H₄ \* H₅ ==> H₃ \* H₁ \* H₂ \* \Top.
Proof using.
  dup.
  { intros. xsimpl0. xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1.
    xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1.
    xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1. }
  { intros. xsimpl. }
Abort.

Lemma xsimpl_demo_hint : ∀ H₁ (Q:int→hprop),
  Q 4 ==> Q 3 →
  H₁ \* Q 4 ==> \∃ x, Q x \* H₁.
Proof using.
  introv W. dup.
  { intros. xsimpl_hint_put (>> 3).
    xsimpl0. xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1.
    xsimpl1. xsimpl1. xsimpl2. auto. }
  { xsimpl 3. auto. }
Qed.

Lemma xsimpl_demo_stars_gc : ∀ H₁ H₂,
  haffine H₂ →
  H₁ \* H₂ ==> H₁ \* \GC.
Proof using.
  dup.
  { intros. xsimpl0. xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1.
    xsimpl1. xsimpl1. xsimpl1. }
  { intros. xsimpl¬. }
Abort.

Lemma xsimpl_demo_evar_1 : ∀ H₁ H₂,
  (∀ H, H₁ \* H₂ ==> H → True) → True.
Proof using. intros. eapply H. xsimpl. Abort.

Lemma xsimpl_demo_evar_2 : ∀ H₁,
  (∀ H, H₁ ==> H₁ \* H → True) → True.
Proof using.
  introv M. dup.
  { eapply M. xsimpl0. xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1. }
  { eapply M. xsimpl¬. }
Abort.

Lemma xsimpl_demo_htop_both_sides : ∀ H₁ H₂,
  H₁ \* H₂ \* \Top ==> H₁ \* \Top.
Proof using.
  dup.
  { intros. xsimpl0. xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1.
    xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1. }
  { intros. xsimpl¬. }
Abort.

Lemma xsimpl_demo_htop_multiple : ∀ H₁ H₂,
  H₁ \* H₂ \* \Top ==> H₁ \* \Top \* \Top.
Proof using. intros. xsimpl¬. Abort.

Lemma xsimpl_demo_hgc_multiple : ∀ H₁ H₂,
  haffine H₂ →
  H₁ \* H₂ \* \GC ==> H₁ \* \GC \* \GC.
Proof using. intros. xsimpl¬. Qed.

Lemma xsimpl_demo_hwand : ∀ H₁ H₂ H₃ H₄,
  (H₁ \−∗ (H₂ \−∗ H₃)) \* H₁ \* H₄ ==> (H₂ \−∗ (H₃ \* H₄)).
Proof using.
  dup.
  { intros. xsimpl0. xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1.
    xsimpl1. xsimpl1. xsimpl1.
    xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1.
    xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1.
    xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1. }
  { intros. xsimpl¬. }
Qed.

Lemma xsimpl_demo_qwand : ∀ A (x:A) (Q₁ Q₂:A→hprop) H₁,
  H₁ \* (H₁ \−∗ (Q₁ \−−∗ Q₂)) \* (Q₁ x) ==> (Q₂ x).
Proof using. intros. xsimpl¬. Qed.

Lemma xsimpl_demo_hwand_r : ∀ H₁ H₂ H₃,
  H₁ \* H₂ ==> H₁ \* (H₃ \−∗ (H₂ \* H₃)).
Proof using. intros. xsimpl¬. Qed.

Lemma xsimpl_demo_qwand_r : ∀ A (x:A) (Q₁ Q₂:A→hprop) H₁ H₂,
  H₁ \* H₂ ==> H₁ \* (Q₁ \−−∗ (Q₁ \*+ H₂)).
Proof using. intros. xsimpl. Qed.

Lemma xsimpl_demo_hwand_multiple_1 : ∀ H₁ H₂ H₃ H₄ H₅,
  H₁ \−∗ H₄ ==> H₅ →
  (H₂ \* ((H₁ \* H₂ \* H₃) \−∗ H₄)) \* H₃ ==> H₅.
Proof using. introv M. xsimpl. auto. Qed.

Lemma xsimpl_demo_hwand_multiple_2 : ∀ H₁ H₂ H₃ H₄ H₅,
  (H₁ \* H₂ \* ((H₁ \* H₃) \−∗ (H₄ \−∗ H₅))) \* (H₂ \−∗ H₃) \* H₄ ==> H₅.
Proof using. intros. xsimpl. Qed.

Lemma xsimpl_demo_hwand_hempty : ∀ H₁ H₂ H₃,
  (\[] \−∗ H₁) \* H₂ ==> H₃.
Proof using. intros. xsimpl. Abort.

Lemma xsimpl_demo_hwand_hstar_hempty : ∀ H₀ H₁ H₂ H₃,
  ((H₀ \* \[]) \−∗ \[] \−∗ H₁) \* H₂ ==> H₃.
Proof using. intros. xsimpl. rew_heap. Abort.
(* xsimpl은 안쪽의 \[] \−∗ H1을 단순화하지 않음. 알려진 한계입니다. *)

Lemma xsimpl_demo_hwand_iter : ∀ H₁ H₂ H₃ H₄ H₅,
  H₁ \* H₂ \* ((H₁ \* H₃) \−∗ (H₄ \−∗ H₅)) \* H₄ ==> ((H₂ \−∗ H₃) \−∗ H₅).
Proof using.
  intros. dup.
  { xsimpl0. xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1.
    xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1.
    xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1.
    xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1.
    xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1. }
  { xsimpl. }
Qed.

Lemma xsimpl_demo_repr_1 : ∀ p q (R:int→int→hprop),
  p ~> R 3 \* q ~> R 4 ==> \∃ n m, p ~> R n \* q ~> R m.
Proof using.
  intros. dup.
  { xsimpl0. xsimpl1. xsimpl1. xsimpl1. xsimpl1.
    xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1. }
  { xsimpl¬. }
Qed.

Lemma xsimpl_demo_repr_2 : ∀ p (R R':int→int→hprop),
  R = R' →
  p ~> R' 3 ==> \∃ n, p ~> R n.
Proof using. introv E. xsimpl. subst R'. xsimpl. Qed.

Lemma xsimpl_demo_repr_3 : ∀ p (R:int→int→hprop),
  let R' := R in
  p ~> R' 3 ==> \∃ n, p ~> R n.
Proof using.
  intros. dup.
  { xsimpl0. xsimpl1. xsimpl1. xsimpl1. xsimpl1. }
  { xsimpl¬. }
Qed.

Lemma xsimpl_demo_repr_4 : ∀ p n m (R:int→int→hprop),
  n = m + 0 →
  p ~> R n ==> p ~> R m.
Proof using. intros. xsimpl. math. Qed.

Lemma xsimpl_demo_gc_0 : ∀ H₁ H₂,
  H₁ ==> H₂ \* \GC \* \GC.
Proof using. intros. xsimpl. Abort.

Lemma xsimpl_demo_gc_1 : ∀ H₁ H₂,
  H₁ ==> H₂ \* \GC \* \Top \* \Top \* \GC.
Proof using.
  intros. dup.
  { xsimpl0. xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1. xsimpl1.
    xsimpl1. xsimpl1. xsimpl1. xsimpl2. demo. }
  { xsimpl¬. demo. }
Abort.

Lemma xsimpl_demo_gc_2 : ∀ H₁ H₂ H₃,
  H₁ \* H₂ \* \Top \* \GC \* \Top ==> H₃ \* \GC \* \GC.
Proof using. intros. xsimpl. Abort.
  (* 우변의 \Top이나 \GC를 하나로 합치려는 시도는 전혀 하지 않는다는 점에 유의하세요.
     이들은 좌변과의 상쇄를 통해서만 처리됩니다 *)

Lemma xsimpl_demo_gc_3 : ∀ H₁ H₂,
  H₁ \* H₂ \* \GC \* \GC ==> H₂ \* \GC \* \GC \* \GC.
Proof using. intros. xsimpl. xaffine. Abort.

Lemma xsimpl_demo_gc_4 : ∀ H₁ H₂,
  H₁ \* H₂ \* \GC  ==> H₂ \* \GC \* \Top \* \Top \* \GC.
Proof using. intros. xsimpl. Abort.
```],
  // xchange 데모
  "xchange_demo_1": linked(62)[```coq
Lemma xchange_demo_1 : ∀ H₁ H₂ H₃ H₄ H₅ H₆,
  H₁ ==> H₂ \* H₃ →
  H₁ \* H₄ ==> (H₅ \−∗ H₆).
Proof using.
  introv M. dup 3.
  { xchange_nosimpl M. xsimpl. demo. }
  { xchange M. xsimpl. demo. }
  { xchanges M. demo. }
Qed.

Lemma xchange_demo_2 : ∀ A (Q:A→hprop) H₁ H₂ H₃,
  H₁ ==> \∃ x, Q x \* (H₂ \−∗ H₃) →
  H₁ \* H₂ ==> \∃ x, Q x \* H₃.
Proof using.
  introv M. dup 3.
  { xchange_nosimpl M. xsimpl. unfold protect. xsimpl. }
  { xchange M. xsimpl. }
  { xchanges M. }
Qed.

Lemma xchange_demo_4 : ∀ A (Q₁ Q₂:A→hprop) H,
  Q₁ ===> Q₂ →
  Q₁ \*+ H ===> Q₂ \*+ H.
Proof using. introv M. xchanges M. Qed.

Lemma xsimpl_demo_hfalse : ∀ H₁ H₂,
  H₁ ==> \[False] →
  H₁ \* H₂ ==> \[False].
Proof using.
  introv M. dup.
  { xchange_nosimpl M. xsimpl0. xsimpl1. xsimpl1. xsimpl1.
    xsimpl1. xsimpl1. xsimpl1. xsimpl1. }
  { xchange M. }
Qed.

Lemma xchange_demo_hforall_l :
 ∀ (hforall_specialize : ∀ A (x:A) (J:A→hprop), (hforall J) ==> (J x)),
 ∀ (Q:int→hprop) H₁,
  (\∀ x, Q x) \* H₁ ==> Q 2 \* \Top.
Proof using.
  intros. xchange (>> hforall_specialize 2). xsimpl.
Qed.

End XsimplSetup.

(* 2026-08-24 10:09 *)
```],
)

#libsepsimpl(..side(ids, parts))

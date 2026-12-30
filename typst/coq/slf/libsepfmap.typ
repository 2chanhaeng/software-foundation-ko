// LibSepFmap: 부록 - 유한 맵: 이 판의 몫. 본문은 /common/slf/libsepfmap.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/slf/libsepfmap.typ": libsepfmap
#show: chapter
#let linked = link-table(read("libsepfmap.links.tsv"))

#let ids = (
  "LibSepFmap": <slf-LibSepFmap>,
  "유한 맵의 표현": <slf-LibSepFmap-lab555>,
  "무한할 수도 있는 맵을 부분 함수로 표현하기": <slf-LibSepFmap-lab556>,
  "표현": <slf-LibSepFmap-lab557>,
  "연산": <slf-LibSepFmap-lab558>,
  "성질": <slf-LibSepFmap-lab559>,
  "유한 맵을 의존 쌍으로 표현하기": <slf-LibSepFmap-lab560>,
  "표현 (2)": <slf-LibSepFmap-lab561>,
  "연산 (2)": <slf-LibSepFmap-lab562>,
  "유한 맵에 대한 술어": <slf-LibSepFmap-lab563>,
  "유한 맵 연산의 성질": <slf-LibSepFmap-lab564>,
  "동등성": <slf-LibSepFmap-lab565>,
  "정의역": <slf-LibSepFmap-lab566>,
  "서로소성과 정의역": <slf-LibSepFmap-lab567>,
  "서로소성": <slf-LibSepFmap-lab568>,
  "합집합": <slf-LibSepFmap-lab569>,
  "호환성": <slf-LibSepFmap-lab570>,
  "읽기": <slf-LibSepFmap-lab571>,
  "갱신": <slf-LibSepFmap-lab572>,
  "제거": <slf-LibSepFmap-lab573>,
  "유한 맵을 위한 택틱": <slf-LibSepFmap-lab574>,
  "서로소성 결과를 증명하는 택틱 disjoint": <slf-LibSepFmap-lab575>,
  "식을 정규화하는 택틱 rew_map": <slf-LibSepFmap-lab576>,
  "등식을 증명하는 택틱 fmap_eq": <slf-LibSepFmap-lab577>,
  "새 위치의 존재": <slf-LibSepFmap-lab578>,
  "연속된 위치": <slf-LibSepFmap-lab579>,
  "새 위치의 존재 (2)": <slf-LibSepFmap-lab580>,
  "가장 작은 새 위치의 존재": <slf-LibSepFmap-lab581>,
  "비어 있지 않은 힙의 존재": <slf-LibSepFmap-lab582>,
)

#let parts = (
  // LibSepFmap
  "LibSepFmap 1": ```coq
Set Implicit Arguments.
From SLF Require Import LibCore.
```,
  // 유한 맵의 표현
  // 무한할 수도 있는 맵을 부분 함수로 표현하기
  // 표현
  "map": linked(1)[```coq
Definition map (A B : Type) : Type :=
  A → option B.
```],
  // 연산
  "map_union": linked(2)[```coq
Definition map_union (A B : Type) (f₁ f₂ : map A B) : map A B :=
  fun (x:A) ⇒ match f₁ x with
           | Some y ⇒ Some y
           | None ⇒ f₂ x
           end.
```],
  "map_remove": linked(3)[```coq
Definition map_remove (A B : Type) (f : map A B) (k:A) : map A B :=
  fun (x:A) ⇒ If x = k then None else f x.
```],
  "map_finite": linked(4)[```coq
Definition map_finite (A B : Type) (f : map A B) :=
  ∃ (L : list A), ∀ (x:A), f x ≠ None → mem x L.
```],
  "map_disjoint": linked(5)[```coq
Definition map_disjoint (A B : Type) (f₁ f₂ : map A B) :=
  ∀ (x:A), f₁ x = None ∨ f₂ x = None.
```],
  "map_agree": linked(6)[```coq
Definition map_agree (A B : Type) (f₁ f₂ : map A B) :=
  ∀ x v₁ v₂,
  f₁ x = Some v₁ →
  f₂ x = Some v₂ →
  v₁ = v₂.
```],
  "map_indom": linked(7)[```coq
Definition map_indom (A B : Type) (f₁ : map A B) : (A→Prop) :=
  fun (x:A) ⇒ f₁ x ≠ None.
```],
  "map_filter": linked(8)[```coq
Definition map_filter A B (F:A→B→Prop) (f:map A B) : map A B :=
  fun (x:A) ⇒ match f x with
    | None ⇒ None
    | Some y ⇒ If F x y then Some y else None
    end.
```],
  "map_map": linked(9)[```coq
Definition map_map A B₁ B₂ (F:A→B₁→B₂) (f:map A B₁) : map A B₂ :=
  fun (x:A) ⇒ match f x with
    | None ⇒ None
    | Some y ⇒ Some (F x y)
    end.
```],
  // 성질
  "성질 1": linked(10)[```coq
Section MapOps.
Variables (A B : Type).
Implicit Types f : map A B.
```],
  "map_disjoint_eq": linked(11)[```coq
Lemma map_disjoint_eq : ∀ f₁ f₂,
  map_disjoint f₁ f₂ = (∀ x, map_indom f₁ x → map_indom f₂ x → False).
Proof using.
  intros. unfold map_disjoint, map_indom. extens. iff M.
  { intros x. specializes M x. gen M. case_eq (f₁ x); case_eq (f₂ x); auto_false*. }
  { intros x. specializes M x. gen M. case_eq (f₁ x); case_eq (f₂ x); auto_false*.
    { intros. false. applys M; auto_false. } }
Qed.
```],
  "map_disjoint_sym": linked(12)[```coq
Lemma map_disjoint_sym :
  sym (@map_disjoint A B).
Proof using.
  introv H. unfolds map_disjoint. intros z. specializes H z. intuition.
Qed.
```],
  "map_union_comm": linked(13)[```coq
Lemma map_union_comm : ∀ f₁ f₂,
  map_disjoint f₁ f₂ →
  map_union f₁ f₂ = map_union f₂ f₁.
Proof using.
  introv H. unfold map.
  extens. intros x. unfolds map_disjoint, map_union.
  specializes H x. cases (f₁ x); cases (f₂ x); auto. destruct H; false.
Qed.
```],
  "map_union_finite": linked(14)[```coq
Lemma map_union_finite : ∀ f₁ f₂,
  map_finite f₁ →
  map_finite f₂ →
  map_finite (map_union f₁ f₂).
Proof using.
  introv [L₁ F₁] [L₂ F₂]. ∃ (L₁ ++ L₂). intros x M.
  specializes F₁ x. specializes F₂ x. unfold map_union in M.
  apply mem_app. destruct¬(f₁ x).
Qed.
```],
  "map_remove_finite": linked(15)[```coq
Definition map_remove_finite : ∀ x f,
  map_finite f →
  map_finite (map_remove f x).
Proof using.
  introv [L F]. ∃ L. intros x' M.
  specializes F x'. unfold map_remove in M. case_if¬.
Qed.
```],
  "map_filter_finite": linked(16)[```coq
Definition map_filter_finite : ∀ (F:A→B→Prop) f,
  map_finite f →
  map_finite (map_filter F f).
Proof using.
  introv [L N]. ∃ L. intros x' M.
  specializes N x'. unfold map_filter in M.
  destruct (f x'); tryfalse. case_if. applys N; auto_false.
Qed.
```],
  "map_map_finite": linked(17)[```coq
Definition map_map_finite : ∀ C (F:A→B→C) f,
  map_finite f →
  map_finite (map_map F f).
Proof using.
  introv [L N]. ∃ L. intros x' M.
  specializes N x'. unfold map_map in M.
  destruct (f x'); tryfalse. applys N; auto_false.
Qed.

End MapOps.
```],
  // 유한 맵을 의존 쌍으로 표현하기
  // 표현 (2)
  "fmap": linked(18)[```coq
Inductive fmap (A B : Type) : Type := make {
  fmap_data :> map A B;
  fmap_finite : map_finite fmap_data }.

Arguments make [A] [B].
```],
  // 연산 (2)
  "연산 (2) 1": ```coq
Declare Scope fmap_scope.
```,
  "indom": linked(19)[```coq
Definition indom (A B: Type) (h:fmap A B) : (A→Prop) :=
  map_indom h.
```],
  "empty": linked(20)[```coq
Program Definition empty (A B : Type) : fmap A B :=
  make (fun l ⇒ None) _.
Next Obligation. ∃ (@nil A). auto_false. Qed.

Arguments empty {A} {B}.
```],
  "single": linked(21)[```coq
Program Definition single A B (x:A) (v:B) : fmap A B :=
  make (fun x' ⇒ If x = x' then Some v else None) _.
Next Obligation.
  ∃ (x::nil). intros. case_if. subst¬.
Qed.
```],
  "union": linked(22)[```coq
Program Definition union A B (h₁ h₂:fmap A B) : fmap A B :=
  make (map_union h₁ h₂) _.
Next Obligation. destruct h₁. destruct h₂. apply¬map_union_finite. Qed.

Notation "h₁ \+ h₂" := (union h₁ h₂)
   (at level 51, right associativity) : fmap_scope.

Open Scope fmap_scope.
```],
  "update": linked(23)[```coq
Definition update A B (h:fmap A B) (x:A) (v:B) : fmap A B :=
  union (single x v) h.
  (* 참고: 합집합 연산은 첫 번째 인자에서 먼저 읽습니다. *)
```],
  "read": linked(24)[```coq
Definition read (A B : Type) {IB:Inhab B} (h:fmap A B) (x:A) : B :=
  match fmap_data h x with
  | Some y ⇒ y
  | None ⇒ arbitrary
  end.
```],
  "remove": linked(25)[```coq
Program Definition remove A B (h:fmap A B) (x:A) : fmap A B :=
  make (map_remove h x) _.
Next Obligation. destruct h. apply¬map_remove_finite. Qed.
```],
  "filter": linked(26)[```coq
Program Definition filter A B (F:A→B→Prop) (h:fmap A B) : fmap A B :=
  make (map_filter F h) _.
Next Obligation. destruct h. apply¬map_filter_finite. Qed.
```],
  "map_": linked(27)[```coq
Program Definition map_ A B₁ B₂ (F:A→B₁→B₂) (h:fmap A B₁) : fmap A B₂ :=
  make (map_map F h) _.
Next Obligation. destruct h. apply¬map_map_finite. Qed.
```],
  "Inhab_fmap": linked(28)[```coq
Global Instance Inhab_fmap A B : Inhab (fmap A B).
Proof using. intros. applys Inhab_of_val (@empty A B). Qed.
```],
  // 유한 맵에 대한 술어
  "agree": linked(29)[```coq
Definition agree A B (h₁ h₂:fmap A B) :=
  map_agree h₁ h₂.
```],
  "disjoint": linked(30)[```coq
Definition disjoint A B (h₁ h₂ : fmap A B) : Prop :=
  map_disjoint h₁ h₂.
```],
  "disjoint_3": linked(31)[```coq
Definition disjoint_3 A B (h₁ h₂ h₃ : fmap A B) :=
     disjoint h₁ h₂
  ∧ disjoint h₂ h₃
  ∧ disjoint h₁ h₃.
```],
  "유한 맵에 대한 술어 1": linked(32)[```coq
Module NotationForFmapDisjoint.

Notation "\# h₁ h₂" := (disjoint h₁ h₂)
  (at level 40, h₁ at level 0, h₂ at level 0, no associativity) : fmap_scope.

Notation "\# h₁ h₂ h₃" := (disjoint_3 h₁ h₂ h₃)
  (at level 40, h₁ at level 0, h₂ at level 0, h₃ at level 0, no associativity)
  : fmap_scope.

End NotationForFmapDisjoint.

Import NotationForFmapDisjoint.
```],
  // 유한 맵 연산의 성질
  "유한 맵 연산의 성질 1": linked(33)[```coq
Section FmapProp.
Variables (A B : Type).
Implicit Types f g h : fmap A B.
Implicit Types x : A.
Implicit Types v : B.
```],
  // 동등성
  "make_eq": linked(34)[```coq
Lemma make_eq : ∀ (f₁ f₂:map A B) F₁ F₂,
  (∀ x, f₁ x = f₂ x) →
  make f₁ F₁ = make f₂ F₂.
Proof using.
  introv H. asserts: (f₁ = f₂). { unfold map. extens¬. }
  subst. fequals. (* 참고: 증명 무관성이 쓰입니다 *)
Qed.

Lemma eq_inv_fmap_data_eq : ∀ h₁ h₂,
  h₁ = h₂ →
  ∀ x, fmap_data h₁ x = fmap_data h₂ x.
Proof using. intros. fequals. Qed.

Lemma fmap_extens : ∀ h₁ h₂,
  (∀ x, fmap_data h₁ x = fmap_data h₂ x) →
  h₁ = h₂.
Proof using. intros [f₁ F₁] [f₂ F₂] M. simpls. applys¬make_eq. Qed.
```],
  // 정의역
  "indom_single_eq": linked(35)[```coq
Lemma indom_single_eq : ∀ x y v,
  indom (single x v) y = (x = y).
Proof using.
  intros. unfold single, indom, map_indom. simpl. extens. case_if; auto_false.
Qed.

Lemma indom_single : ∀ x v,
  indom (single x v) x.
Proof using. intros. rewrite* indom_single_eq. Qed.

Lemma indom_union_eq : ∀ h₁ h₂ x,
  indom (union h₁ h₂) x = (indom h₁ x ∨ indom h₂ x).
Proof using.
  intros. extens. unfolds indom, union, map_indom, map_union. simpls.
  case_eq (fmap_data h₁ x); case_eq (fmap_data h₂ x); auto_false*.
Qed.

Lemma indom_union_l : ∀ h₁ h₂ x,
  indom h₁ x →
  indom (union h₁ h₂) x.
Proof using. intros. rewrite* indom_union_eq. Qed.

Lemma indom_union_r : ∀ h₁ h₂ x,
  indom h₂ x →
  indom (union h₁ h₂) x.
Proof using. intros. rewrite* indom_union_eq. Qed.

Lemma indom_update_eq : ∀ h x v y,
  indom (update h x v) y = (x = y ∨ indom h y).
Proof using.
  intros. unfold update. rewrite indom_union_eq, indom_single_eq. auto.
Qed.

Lemma indom_remove_eq : ∀ h x y,
  indom (remove h x) y = (x ≠ y ∧ indom h y).
Proof using.
  intros. extens. unfolds indom, remove, map_indom, map_remove. simpls.
  case_if; auto_false*.
Qed.
```],
  // 서로소성과 정의역
  "disjoint_eq": linked(36)[```coq
Lemma disjoint_eq : ∀ h₁ h₂,
  disjoint h₁ h₂ = (∀ x, indom h₁ x → indom h₂ x → False).
Proof using. intros [f₁ F₁] [f₂ F₂]. apply map_disjoint_eq. Qed.

Lemma disjoint_eq' : ∀ h₁ h₂,
  disjoint h₁ h₂ = (∀ x, indom h₁ x → indom h₂ x → False).
Proof using.
  extens. iff D E.
  { introv M₁ M₂. destruct (D x); false*. }
  { intros x. specializes E x. unfolds indom, map_indom.
    applys not_not_inv. intros N. rew_logic in N. false*. }
Qed.
Lemma disjoint_of_not_indom_both : ∀ h₁ h₂,
  (∀ x, indom h₁ x → indom h₂ x → False) →
  disjoint h₁ h₂.
Proof using. introv M. rewrite¬disjoint_eq. Qed.

Lemma disjoint_inv_not_indom_both : ∀ h₁ h₂ x,
  disjoint h₁ h₂ →
  indom h₁ x →
  indom h₂ x →
  False.
Proof using. introv. rewrite* disjoint_eq. Qed.

Lemma disjoint_single_of_not_indom : ∀ h x v,
  ¬ indom h x →
  disjoint (single x v) h.
Proof using.
  introv N. unfolds disjoint, map_disjoint. unfolds single, indom, map_indom.
  simpl. rew_logic in N. intros l'. case_if; subst; autos*.
Qed.
```],
  // 서로소성
  "disjoint_sym": linked(37)[```coq
Lemma disjoint_sym : ∀ h₁ h₂,
  \# h₁ h₂ →
  \# h₂ h₁.
Proof using. intros [f₁ F₁] [f₂ F₂]. apply map_disjoint_sym. Qed.

Lemma disjoint_comm : ∀ h₁ h₂,
  \# h₁ h₂ = \# h₂ h₁.
Proof using. lets: disjoint_sym. extens*. Qed.

Lemma disjoint_empty_l : ∀ h,
  \# empty h.
Proof using. intros [f F] x. simple¬. Qed.

Lemma disjoint_empty_r : ∀ h,
  \# h empty.
Proof using. intros [f F] x. simple¬. Qed.

Hint Immediate disjoint_sym.
Hint Resolve disjoint_empty_l disjoint_empty_r.

Lemma disjoint_union_eq_r : ∀ h₁ h₂ h₃,
  \# h₁ (h₂ \+ h₃) =
  (\# h₁ h₂ ∧ \# h₁ h₃).
Proof using.
  intros [f₁ F₁] [f₂ F₂] [f₃ F₃].
  unfolds disjoint, union. simpls.
  unfolds map_disjoint, map_union. extens. iff M [M₁ M₂].
  split; intros x; specializes M x;
   destruct (f₂ x); intuition; tryfalse.
  intros x. specializes M₁ x. specializes M₂ x.
   destruct (f₂ x); intuition.
Qed.

Lemma disjoint_union_eq_l : ∀ h₁ h₂ h₃,
  \# (h₂ \+ h₃) h₁ =
  (\# h₁ h₂ ∧ \# h₁ h₃).
Proof using.
  intros. rewrite disjoint_comm.
  apply disjoint_union_eq_r.
Qed.

Lemma disjoint_single_single : ∀ (x₁ x₂:A) (v₁ v₂:B),
  x₁ ≠ x₂ →
  \# (single x₁ v₁) (single x₂ v₂).
Proof using.
  introv N. intros x. simpls. do 2 case_if; auto.
Qed.

Lemma disjoint_single_single_same_inv : ∀ (x:A) (v₁ v₂:B),
  \# (single x v₁) (single x v₂) →
  False.
Proof using.
  introv D. specializes D x. simpls. case_if. destruct D; tryfalse.
Qed.

Lemma disjoint_3_unfold : ∀ h₁ h₂ h₃,
  \# h₁ h₂ h₃ = (\# h₁ h₂ ∧ \# h₂ h₃ ∧ \# h₁ h₃).
Proof using. auto. Qed.

Lemma disjoint_single_set : ∀ h l v₁ v₂,
  \# (single l v₁) h →
  \# (single l v₂) h.
Proof using.
  introv M. unfolds disjoint, single, map_disjoint; simpls.
  intros l'. specializes M l'. case_if¬. destruct M; auto_false.
Qed.

Lemma disjoint_update_l : ∀ h₁ h₂ x v,
  disjoint h₁ h₂ →
  indom h₁ x →
  disjoint (update h₁ x v) h₂.
Proof using.
  introv HD Hx. rewrite disjoint_eq in *. intros y Hy₁ Hy₂.
  rewrite indom_update_eq in Hy₁. destruct Hy₁.
  { subst. false*. }
  { applys* HD y. }
Qed.

Lemma disjoint_update_not_r : ∀ h₁ h₂ x v,
  disjoint h₁ h₂ →
  ¬ indom h₂ x →
  disjoint (update h₁ x v) h₂.
Proof using.
  introv HD Hx. rewrite disjoint_eq in *. intros y Hy₁ Hy₂.
  rewrite indom_update_eq in Hy₁. destruct Hy₁.
  { subst. false*. }
  { applys* HD y. }
Qed.
Lemma disjoint_remove_l : ∀ h₁ h₂ x,
  disjoint h₁ h₂ →
  disjoint (remove h₁ x) h₂.
Proof using.
  introv M. rewrite disjoint_eq in *. intros y Hy₁ Hy₂.
  rewrite* indom_remove_eq in Hy₁.
Qed.
```],
  // 합집합
  "union_self": linked(38)[```coq
Lemma union_self : ∀ h,
  h \+ h = h.
Proof using.
  intros [f F]. apply¬make_eq. simpl. intros x.
  unfold map_union. cases¬(f x).
Qed.

Lemma union_empty_l : ∀ h,
  empty \+ h = h.
Proof using.
  intros [f F]. unfold union, map_union, empty. simpl.
  apply¬make_eq.
Qed.

Lemma union_empty_r : ∀ h,
  h \+ empty = h.
Proof using.
  intros [f F]. unfold union, map_union, empty. simpl.
  apply make_eq. intros x. destruct¬(f x).
Qed.

Lemma union_eq_empty_inv_l : ∀ h₁ h₂,
  h₁ \+ h₂ = empty →
  h₁ = empty.
Proof using.
  intros (f₁&F₁) (f₂&F₂) M. inverts M as M.
  applys make_eq. intros l.
  unfolds map_union.
  lets: fun_eq_1 l M.
  cases (f₁ l); auto_false.
Qed.

Lemma union_eq_empty_inv_r : ∀ h₁ h₂,
  h₁ \+ h₂ = empty →
  h₂ = empty.
Proof using.
  intros (f₁&F₁) (f₂&F₂) M. inverts M as M.
  applys make_eq. intros l.
  unfolds map_union.
  lets: fun_eq_1 l M.
  cases (f₁ l); auto_false.
Qed.

Lemma union_comm_of_disjoint : ∀ h₁ h₂,
  \# h₁ h₂ →
  h₁ \+ h₂ = h₂ \+ h₁.
Proof using.
  intros [f₁ F₁] [f₂ F₂] H. simpls. apply make_eq. simpl.
  intros. rewrite¬map_union_comm.
Qed.

Lemma union_comm_of_agree : ∀ h₁ h₂,
  agree h₁ h₂ →
  h₁ \+ h₂ = h₂ \+ h₁.
Proof using.
  intros [f₁ F₁] [f₂ F₂] H. simpls. apply make_eq. simpl.
  intros l. specializes H l. unfolds map_union. simpls.
  cases (f₁ l); cases (f₂ l); auto. fequals. applys* H.
Qed.

Lemma union_assoc : ∀ h₁ h₂ h₃,
  (h₁ \+ h₂) \+ h₃ = h₁ \+ (h₂ \+ h₃).
Proof using.
  intros [f₁ F₁] [f₂ F₂] [f₃ F₃]. unfolds union. simpls.
  apply make_eq. intros x. unfold map_union. destruct¬(f₁ x).
Qed.

Lemma union_eq_inv_of_disjoint : ∀ h₂ h₁ h₁',
  \# h₁ h₂ →
  \# h₁' h₂ →
  h₁ \+ h₂ = h₁' \+ h₂ →
  h₁ = h₁'.
Proof using.
  intros [f₂ F₂] [f₁' F₁'] [f₁ F₁] D D' E.
  applys make_eq. intros x. specializes D x. specializes D' x.
  lets E': eq_inv_fmap_data_eq (rm E) x. simpls.
  unfolds map_union.
  cases (f₁' x); cases (f₁ x);
    destruct D; try congruence;
    destruct D'; try congruence.
Qed.
```],
  // 호환성
  "agree_refl": linked(39)[```coq
Lemma agree_refl : ∀ h,
  agree h h.
Proof using.
  intros h. introv M₁ M₂. congruence.
Qed.

Lemma agree_sym : ∀ f₁ f₂,
  agree f₁ f₂ →
  agree f₂ f₁.
Proof using.
  introv M. intros l v₁ v₂ E₁ E₂.
  specializes M l E₁.
Qed.

Lemma agree_of_disjoint : ∀ h₁ h₂,
  disjoint h₁ h₂ →
  agree h₁ h₂.
Proof using.
  introv HD. intros l v₁ v₂ M₁ M₂. destruct (HD l); false.
Qed.

Lemma agree_empty_l : ∀ h,
  agree empty h.
Proof using. intros h l v₁ v₂ E₁ E₂. simpls. false. Qed.

Lemma agree_empty_r : ∀ h,
  agree h empty.
Proof using.
  hint agree_sym, agree_empty_l. eauto.
Qed.

Lemma agree_union_l : ∀ f₁ f₂ f₃,
  agree f₁ f₃ →
  agree f₂ f₃ →
  agree (f₁ \+ f₂) f₃.
Proof using.
  introv M₁ M₂. intros l v₁ v₂ E₁ E₂.
  specializes M₁ l. specializes M₂ l.
  simpls. unfolds map_union. cases (fmap_data f₁ l).
  { inverts E₁. applys* M₁. }
  { applys* M₂. }
Qed.

Lemma agree_union_r : ∀ f₁ f₂ f₃,
  agree f₁ f₂ →
  agree f₁ f₃ →
  agree f₁ (f₂ \+ f₃).
Proof using.
  hint agree_sym, agree_union_l. eauto.
Qed.

Lemma agree_union_lr : ∀ f₁ g₁ f₂ g₂,
  agree g₁ g₂ →
  \# f₁ f₂ (g₁ \+ g₂) →
  agree (f₁ \+ g₁) (f₂ \+ g₂).
Proof using.
  introv M₁ (M2a&M2b&M2c).
  rewrite disjoint_union_eq_r in *.
  applys agree_union_l; applys agree_union_r;
    try solve [ applys* agree_of_disjoint ].
  auto.
Qed.

Lemma agree_union_ll_inv : ∀ f₁ f₂ f₃,
  agree (f₁ \+ f₂) f₃ →
  agree f₁ f₃.
Proof using.
  introv M. intros l v₁ v₂ E₁ E₂.
  specializes M l. simpls. unfolds map_union.
  rewrite E₁ in M. applys* M.
Qed.

Lemma agree_union_rl_inv : ∀ f₁ f₂ f₃,
  agree f₁ (f₂ \+ f₃) →
  agree f₁ f₂.
Proof using.
  hint agree_union_ll_inv, agree_sym. eauto.
Qed.

Lemma agree_union_lr_inv_agree_agree : ∀ f₁ f₂ f₃,
  agree (f₁ \+ f₂) f₃ →
  agree f₁ f₂ →
  agree f₂ f₃.
Proof using.
  introv M D. rewrite¬(@union_comm_of_agree f₁ f₂) in M.
  applys* agree_union_ll_inv.
Qed.

Lemma agree_union_rr_inv_agree : ∀ f₁ f₂ f₃,
  agree f₁ (f₂ \+ f₃) →
  agree f₂ f₃ →
  agree f₁ f₃.
Proof using.
  hint agree_union_lr_inv_agree_agree, agree_sym. eauto.
Qed.

Lemma agree_union_l_inv : ∀ f₁ f₂ f₃,
  agree (f₁ \+ f₂) f₃ →
  agree f₁ f₂ →
     agree f₁ f₃
  ∧ agree f₂ f₃.
Proof using.
  introv M₁ M₂. split.
  { applys* agree_union_ll_inv. }
  { applys* agree_union_lr_inv_agree_agree. }
Qed.

Lemma agree_union_r_inv : ∀ f₁ f₂ f₃,
  agree f₁ (f₂ \+ f₃) →
  agree f₂ f₃ →
     agree f₁ f₂
  ∧ agree f₁ f₃.
Proof using.
  hint agree_sym.
  intros. forwards¬(M₁&M₂): agree_union_l_inv f₂ f₃ f₁.
Qed.
```],
  // 읽기
  "read_single": linked(40)[```coq
Lemma read_single : ∀ {IB:Inhab B} x v,
  read (single x v) x = v.
Proof using.
  intros. unfold read, single. simpl. case_if¬.
Qed.

Lemma read_union_l : ∀ {IB:Inhab B} h₁ h₂ x,
  indom h₁ x →
  read (union h₁ h₂) x = read h₁ x.
Proof using.
  intros. unfold read, union, map_union. simpl.
  case_eq (fmap_data h₁ x); auto_false.
Qed.

Lemma read_union_r : ∀ {IB:Inhab B} h₁ h₂ x,
  ¬ indom h₁ x →
  read (union h₁ h₂) x = read h₂ x.
Proof using.
  intros. unfold read, union, map_union. simpl.
  case_eq (fmap_data h₁ x).
  { intros v Hv. false H. auto_false. }
  { auto_false. }
Qed.
```],
  // 갱신
  "update_eq_union_single": linked(41)[```coq
Lemma update_eq_union_single : ∀ h x v,
  update h x v = union (single x v) h.
Proof using. auto. Qed.

Lemma update_empty : ∀ x v,
  update empty x v = single x v.
Proof using.
  intros. rewrite update_eq_union_single. rewrite* union_empty_r.
Qed.

Lemma update_single : ∀ x v w,
  update (single x v) x w = single x w.
Proof using.
  intros. rewrite update_eq_union_single.
  applys make_eq. intros y.
  unfold map_union, single. simpl. case_if¬.
Qed.

Lemma update_union_l : ∀ h₁ h₂ x v,
  indom h₁ x →
  update (union h₁ h₂) x v = union (update h₁ x v) h₂.
Proof using.
  intros. do 2 rewrite update_eq_union_single.
  applys make_eq. intros y.
  unfold map_union, union, map_union. simpl. case_if¬.
Qed.

Lemma update_union_r : ∀ h₁ h₂ x v,
  ¬ indom h₁ x →
  update (union h₁ h₂) x v = union h₁ (update h₂ x v).
Proof using.
  introv M. asserts IB: (Inhab B). { applys Inhab_of_val v. }
  do 2 rewrite update_eq_union_single.
  applys make_eq. intros y.
  unfold map_union, union, map_union. simpl. case_if¬.
  { subst. case_eq (fmap_data h₁ y); auto_false.
    { intros w Hw. false M. auto_false. } }
Qed.

Lemma update_union_not_r : ∀ h₁ h₂ x v,
  ¬ indom h₂ x →
  update (union h₁ h₂) x v = union (update h₁ x v) h₂.
Proof using.
  intros. do 2 rewrite update_eq_union_single.
  applys make_eq. intros y.
  unfold map_union, union, map_union. simpl. case_if¬.
Qed.

Lemma update_union_not_l : ∀ h₁ h₂ x v,
  ¬ indom h₁ x →
  update (union h₁ h₂) x v = union h₁ (update h₂ x v).
Proof using.
  introv M. asserts IB: (Inhab B). { applys Inhab_of_val v. }
  do 2 rewrite update_eq_union_single.
  applys make_eq. intros y.
  unfold map_union, union, map_union. simpl. case_if¬.
  { subst. case_eq (fmap_data h₁ y); auto_false.
    { intros w Hw. false M. auto_false. } }
Qed.
```],
  // 제거
  "remove_single": linked(42)[```coq
Lemma remove_single : ∀ x v,
  remove (single x v) x = empty.
Proof using.
  intros. applys fmap_extens. intros y.
  unfold remove, map_remove, single, empty. simpl.
  case_if*. case_if*.
Qed.

Lemma remove_disjoint_union_l : ∀ h₁ h₂ x,
  indom h₁ x →
  disjoint h₁ h₂ →
  remove (union h₁ h₂) x = union (remove h₁ x) h₂.
Proof using.
  introv M D. applys fmap_extens. intros y.
  rewrite disjoint_eq in D. specializes D M. asserts* D': (¬ indom h₂ x).
  unfold remove, map_remove, union, map_union, single. simpls. case_if.
  { destruct h₁ as [f₁ F₁]. unfolds indom, map_indom. simpls. subst.
    rew_logic¬in D'. }
  { auto. }
Qed.

Lemma remove_union_single_l : ∀ h x v,
  ¬ indom h x →
  remove (union (single x v) h) x = h.
Proof using.
  introv M. applys fmap_extens. intros y.
  unfold remove, map_remove, union, map_union, single. simpls. case_if.
  { destruct h as [f F]. unfolds indom, map_indom. simpls. subst. rew_logic¬in M. }
  { case_if¬. }
Qed.

End FmapProp.
```],
  "제거 1": [
인자 고정하기
],
  "제거 2": linked(43)[```coq
Arguments union_assoc [A] [B].
Arguments union_comm_of_disjoint [A] [B].
Arguments union_comm_of_agree [A] [B].
```],
  // 유한 맵을 위한 택틱
  // 서로소성 결과를 증명하는 택틱 disjoint
  "fmap_disjoint_pre": linked(44)[```coq
Module Export DisjointHints.
#[export]
Hint Resolve disjoint_sym disjoint_empty_l disjoint_empty_r.
End DisjointHints.

#[global]
Hint Rewrite
  disjoint_union_eq_l
  disjoint_union_eq_r
  disjoint_3_unfold : rew_disjoint.

Tactic Notation "rew_disjoint" :=
  autorewrite with rew_disjoint in *.
Tactic Notation "rew_disjoint" "*" :=
  rew_disjoint; auto_star.

Ltac fmap_disjoint_pre tt :=
  subst; rew_disjoint; jauto_set.

Tactic Notation "fmap_disjoint" :=
  solve [ fmap_disjoint_pre tt; auto ].

Lemma disjoint_demo : ∀ A B (h₁ h₂ h₃ h₄ h₅:fmap A B),
  h₁ = h₂ \+ h₃ →
  \# h₂ h₃ →
  \# h₁ h₄ h₅ →
  \# h₃ h₂ h₅ ∧ \# h₄ h₅.
Proof using.
  intros. dup 2.
  { subst. rew_disjoint. jauto_set. auto. auto. auto. auto. }
  { fmap_disjoint. }
Qed.
```],
  // 식을 정규화하는 택틱 rew_map
  "식을 정규화하는 택틱 rew_map 1": linked(45)[```coq
#[global]
Hint Rewrite
  union_assoc
  union_empty_l
  union_empty_r : rew_fmap rew_fmap_for_fmap_eq.

Tactic Notation "rew_fmap" :=
  autorewrite with rew_fmap in *.

Tactic Notation "rew_fmap" "~" :=
  rew_fmap; auto_tilde.

Tactic Notation "rew_fmap" "*" :=
  rew_fmap; auto_star.
```],
  // 등식을 증명하는 택틱 fmap_eq
  "등식을 증명하는 택틱 fmap_eq 1": linked(46)[```coq
Section StateEq.
Variables (A B : Type).
Implicit Types h : fmap A B.
```],
  "union_eq_cancel_1": linked(47)[```coq
Lemma union_eq_cancel_1 : ∀ h₁ h₂ h₂',
  h₂ = h₂' →
  h₁ \+ h₂ = h₁ \+ h₂'.
Proof using. intros. subst. auto. Qed.

Lemma union_eq_cancel_1' : ∀ h₁,
  h₁ = h₁.
Proof using. intros. auto. Qed.

Lemma union_eq_cancel_2 : ∀ h₁ h₁' h₂ h₂',
  \# h₁ h₁' →
  h₂ = h₁' \+ h₂' →
  h₁ \+ h₂ = h₁' \+ h₁ \+ h₂'.
Proof using.
  intros. subst. rewrite <- union_assoc.
  rewrite (union_comm_of_disjoint h₁ h₁').
  rewrite¬union_assoc. auto.
Qed.

Lemma union_eq_cancel_2' : ∀ h₁ h₁' h₂,
  \# h₁ h₁' →
  h₂ = h₁' →
  h₁ \+ h₂ = h₁' \+ h₁.
Proof using.
  intros. subst. apply¬union_comm_of_disjoint.
Qed.

Lemma union_eq_cancel_3 : ∀ h₁ h₁' h₂ h₂' h₃',
  \# h₁ (h₁' \+ h₂') →
  h₂ = h₁' \+ h₂' \+ h₃' →
  h₁ \+ h₂ = h₁' \+ h₂' \+ h₁ \+ h₃'.
Proof using.
  intros. subst.
  rewrite <- (union_assoc h₁' h₂' h₃').
  rewrite <- (union_assoc h₁' h₂' (h₁ \+ h₃')).
  apply¬union_eq_cancel_2.
Qed.

Lemma union_eq_cancel_3' : ∀ h₁ h₁' h₂ h₂',
  \# h₁ (h₁' \+ h₂') →
  h₂ = h₁' \+ h₂' →
  h₁ \+ h₂ = h₁' \+ h₂' \+ h₁.
Proof using.
  intros. subst.
  rewrite <- (union_assoc h₁' h₂' h₁).
  apply¬union_eq_cancel_2'.
Qed.

Lemma union_eq_cancel_4 : ∀ h₁ h₁' h₂ h₂' h₃' h₄',
  \# h₁ ((h₁' \+ h₂') \+ h₃') →
  h₂ = h₁' \+ h₂' \+ h₃' \+ h₄' →
  h₁ \+ h₂ = h₁' \+ h₂' \+ h₃' \+ h₁ \+ h₄'.
Proof using.
  intros. subst.
  rewrite <- (union_assoc h₁' h₂' (h₃' \+ h₄')).
  rewrite <- (union_assoc h₁' h₂' (h₃' \+ h₁ \+ h₄')).
  apply¬union_eq_cancel_3.
Qed.

Lemma union_eq_cancel_4' : ∀ h₁ h₁' h₂ h₂' h₃',
  \# h₁ (h₁' \+ h₂' \+ h₃') →
  h₂ = h₁' \+ h₂' \+ h₃' →
  h₁ \+ h₂ = h₁' \+ h₂' \+ h₃' \+ h₁.
Proof using.
  intros. subst.
  rewrite <- (union_assoc h₂' h₃' h₁).
  apply¬union_eq_cancel_3'.
Qed.

End StateEq.

Ltac fmap_eq_step tt :=
  match goal with | ⊢ ?G ⇒ match G with
  | ?h₁ = ?h₁ ⇒ apply union_eq_cancel_1'
  | ?h₁ \+ ?h₂ = ?h₁ \+ ?h₂' ⇒ apply union_eq_cancel_1
  | ?h₁ \+ ?h₂ = ?h₁' \+ ?h₁ ⇒ apply union_eq_cancel_2'
  | ?h₁ \+ ?h₂ = ?h₁' \+ ?h₁ \+ ?h₂' ⇒ apply union_eq_cancel_2
  | ?h₁ \+ ?h₂ = ?h₁' \+ ?h₂' \+ ?h₁ ⇒ apply union_eq_cancel_3'
  | ?h₁ \+ ?h₂ = ?h₁' \+ ?h₂' \+ ?h₁ \+ ?h₃' ⇒ apply union_eq_cancel_3
  | ?h₁ \+ ?h₂ = ?h₁' \+ ?h₂' \+ ?h₃' \+ ?h₁ ⇒ apply union_eq_cancel_4'
  | ?h₁ \+ ?h₂ = ?h₁' \+ ?h₂' \+ ?h₃' \+ ?h₁ \+ ?h₄' ⇒ apply union_eq_cancel_4
  end end.

Tactic Notation "fmap_eq" :=
  subst;
  autorewrite with rew_fmap_for_fmap_eq;
  repeat (fmap_eq_step tt);
  try match goal with
  | ⊢ \# _ _ ⇒ fmap_disjoint
  | ⊢ \# _ _ _ ⇒ fmap_disjoint
  end.

Tactic Notation "fmap_eq" "~" :=
  fmap_eq; auto_tilde.

Tactic Notation "fmap_eq" "*" :=
  fmap_eq; auto_star.

Lemma fmap_eq_demo : ∀ A B (h₁ h₂ h₃ h₄ h₅:fmap A B),
  \# h₁ h₂ h₃ →
  \# (h₁ \+ h₂ \+ h₃) h₄ h₅ →
  h₁ = h₂ \+ h₃ →
  h₄ \+ h₁ \+ h₅ = h₂ \+ h₅ \+ h₄ \+ h₃.
Proof using.
  intros. dup 2.
  { subst. rew_fmap.
    fmap_eq_step tt. fmap_disjoint.
    fmap_eq_step tt.
    fmap_eq_step tt. fmap_disjoint. auto. }
  { fmap_eq. }
Qed.
```],
  // 새 위치의 존재
  // 연속된 위치
  "conseq": linked(48)[```coq
Fixpoint conseq (B:Type) (vs:list B) (l:nat) : fmap nat B :=
  match vs with
  | nil ⇒ empty
  | v::vs' ⇒ (single l v) \+ (conseq vs' (S l))
  end.

Lemma conseq_nil : ∀ B (l:nat),
  conseq (@nil B) l = empty.
Proof using. auto. Qed.

Lemma conseq_cons : ∀ B (l:nat) (v:B) (vs:list B),
  conseq (v::vs) l = (single l v) \+ (conseq vs (S l)).
Proof using. auto. Qed.

Lemma conseq_cons' : ∀ B (l:nat) (v:B) (vs:list B),
  conseq (v::vs) l = (single l v) \+ (conseq vs (l+1)).
Proof using. intros. math_rewrite (l+1 = S l)%nat. applys conseq_cons. Qed.

Global Opaque conseq.

#[global]
Hint Rewrite conseq_nil conseq_cons : rew_listx.
```],
  // 새 위치의 존재 (2)
  "loc_fresh_gen": linked(49)[```coq
Definition loc_fresh_gen (L : list nat) :=
  (1 + fold_right plus O L)%nat.

Lemma loc_fresh_ind : ∀ l L,
  mem l L →
  (l < loc_fresh_gen L)%nat.
Proof using.
  intros l L. unfold loc_fresh_gen.
  induction L; introv M; inverts M; rew_listx.
  { math. }
  { forwards~: IHL. math. }
Qed.

Lemma loc_fresh_nat_ge : ∀ (L:list nat),
  ∃ (l:nat), ∀ (i:nat), ¬ mem (l+i)%nat L.
Proof using.
  intros L. ∃ (loc_fresh_gen L). intros i M.
  lets: loc_fresh_ind M. math.
Qed.
```],
  "loc_fresh_nat": linked(50)[```coq
Lemma loc_fresh_nat : ∀ (L:list nat),
  ∃ (l:nat), ¬ mem l L.
Proof using.
  intros L. forwards (l&P): loc_fresh_nat_ge L.
  ∃ l. intros M. applys (P 0%nat). applys_eq M. math.
Qed.

Section FmapFresh.
Variables (B : Type).
Implicit Types h : fmap nat B.
```],
  "exists_fresh": linked(51)[```coq
Lemma exists_fresh : ∀ null h,
  ∃ l, ¬ indom h l ∧ l ≠ null.
Proof using.
  intros null (m&(L&M)). unfold indom, map_indom. simpl.
  lets (l&F): (loc_fresh_nat (null::L)).
  ∃ l. split.
  { simpl. intros l'. forwards¬E: M l. }
  { intro_subst. applys¬F. }
Qed.
```],
  "single_fresh": linked(52)[```coq
Lemma single_fresh : ∀ null h v,
  ∃ l, \# (single l v) h ∧ l ≠ null.
Proof using.
  intros. forwards (l&F&N): exists_fresh null h.
  ∃ l. split¬. applys* disjoint_single_of_not_indom.
Qed.

Lemma conseq_fresh : ∀ null h vs,
  ∃ l, \# (conseq vs l) h ∧ l ≠ null.
Proof using.
  intros null (m&(L&M)) vs.
  unfold disjoint, map_disjoint. simpl.
  lets (l&F): (loc_fresh_nat_ge (null::L)).
  ∃ l. split.
  { intros l'. gen l. induction vs as [|v vs']; intros.
    { simple¬. }
    { rewrite conseq_cons. destruct (IHvs' (S l)%nat) as [E|?].
      { intros i N. applys F (S i). applys_eq N. math. }
      { simpl. unfold map_union. case_if¬.
        { subst. right. applys not_not_inv. intros H. applys F 0%nat.
          constructor. math_rewrite (l'+0 = l')%nat. applys¬M. } }
      { auto. } } }
  { intro_subst. applys¬F 0%nat. rew_nat. auto. }
Qed.

Lemma disjoint_single_conseq : ∀ B l l' L (v:B),
  (l < l')%nat ∨ (l ≥ l'+length L)%nat →
  \# (single l v) (conseq L l').
Proof using.
  introv N. gen l'. induction L as [|L']; intros.
  { rewrite¬conseq_nil. }
  { rew_list in N. rewrite conseq_cons. rew_disjoint. split.
    { applys disjoint_single_single. destruct N; math. }
    { applys IHL. destruct N. { left. math. } { right. math. } } }
Qed.
```],
  // 가장 작은 새 위치의 존재
  "fresh": linked(53)[```coq
Definition fresh (null:nat) (h:fmap nat B) (l:nat) : Prop :=
  ¬ indom h l ∧ l ≠ null.

Definition smallest_fresh (null:nat) (h:fmap nat B) (l:nat) : Prop :=
  fresh null h l ∧ (∀ l', l' < l → ¬ fresh null h l').

Lemma exists_smallest_fresh : ∀ null h,
  ∃ l, smallest_fresh null h l.
Proof using.
  intros.
  cuts M: (∀ l₀, fresh null h l₀ →
            ∃ l, fresh null h l
                   ∧ (∀ l', l' < l → ¬ fresh null h l')).
  { lets (l₀&F&N): exists_fresh null h. applys M l₀. split*. }
  intros l₀. induction_wf IH: wf_lt l₀. intros F.
  tests C: (∀ l', l' < l₀ → ¬ fresh null h l').
  { ∃* l₀. }
  { destruct C as (l₀'&K). rew_logic in K. destruct K as (L&F').
    applys* IH l₀'. }
Qed.
```],
  // 비어 있지 않은 힙의 존재
  "exists_not_empty": linked(54)[```coq
Lemma exists_not_empty : ∀ `{IB:Inhab B},
  ∃ (h:fmap nat B), h ≠ empty.
Proof using.
  intros. sets l: 0%nat. sets h: (single l (arbitrary (A:=B))).
  ∃ h. intros N.
  sets h': (empty:fmap nat B).
  asserts M₁: (indom h l).
  { applys indom_single. }
  asserts M₂: (¬ indom h' l).
  { unfolds @indom, map_indom, @empty. simpls. auto_false. }
  rewrite N in M₁. false*.
Qed.

End FmapFresh.

(* 2026-08-24 10:09 *)
```],
)

#libsepfmap(..side(ids, parts))

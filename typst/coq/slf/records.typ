// Records: 레코드에 대한 추론: 이 판의 몫. 본문은 /common/slf/records.typ에 있고,
// 이 파일은 이 판의 레이블(ids), 이 판만의 블록(parts)을 줍니다
// (typst/README.md의 "공유 원고").
#import "/lib/sf.typ": *
#import "/common/slf/records.typ": records
#show: chapter
#let linked = link-table(read("records.links.tsv"))

#let ids = (
  "Records": <slf-Records>,
  "첫 번째 훑어보기": <slf-Records-lab456>,
  "개별 레코드 필드의 표현": <slf-Records-lab457>,
  "필드 집합의 표현": <slf-Records-lab458>,
  "레코드의 표현": <slf-Records-lab459>,
  "레코드 필드 읽기에 대한 추론": <slf-Records-lab460>,
  "레코드 필드 쓰기에 대한 추론": <slf-Records-lab461>,
  "초기값을 주는 레코드 할당에 대한 추론": <slf-Records-lab462>,
  "선택 학습 자료": <slf-Records-lab463>,
  "포인터 산술을 이용한 레코드 접근 구현": <slf-Records-lab464>,
  "hfields를 이용한 레코드 접근 명세": <slf-Records-lab465>,
  "hrecord를 이용한 레코드 접근 명세": <slf-Records-lab466>,
  "초기화 없는 레코드 할당의 구현": <slf-Records-lab467>,
  "초기화를 포함한 레코드 할당의 구현": <slf-Records-lab468>,
  "레코드 접근 연산을 지원하도록 xapp 확장하기": <slf-Records-lab469>,
  "Arrays": <slf-Arrays>,
  "Basic": <slf-Basic>,
)

#let parts = (
  // Records
  "Records 1": linked(1)[```coq
Set Implicit Arguments.
From SLF Require Import LibSepReference LibSepTLCbuffer.
From SLF Require Import Arrays. Import Realization.

Implicit Types P : Prop.
Implicit Types H : hprop.
Implicit Types Q : val→hprop.
Implicit Type p q : loc.
Implicit Type k : nat.
Implicit Type i : int.
Implicit Type n z : nat.
Implicit Type v : val.
Implicit Type L : list val.
```],
  // 첫 번째 훑어보기
  // 개별 레코드 필드의 표현
  "field": linked(2)[```coq
Definition field : Type := nat.
```],
  "hfield": linked(3)[```coq
Definition hfield (p:loc) (k:field) (v:val) : hprop :=
  (p+1+k)%nat ~~> v.

Global Opaque hfield.

Notation "p `. k '~~>' v" := (hfield p k v)
  (at level 32, k at level 0, no associativity,
   format "p `. k  '~~>'  v").
```],
  // 필드 집합의 표현
  "hrecord_field": linked(4)[```coq
Definition hrecord_field : Type := (field * val).
```],
  "hrecord_fields": linked(5)[```coq
Definition hrecord_fields : Type := list hrecord_field.
```],
  "필드 집합의 표현 1": linked(6)[```coq
Implicit Types kvs : hrecord_fields.
```],
  "hfields": linked(7)[```coq
Fixpoint hfields (kvs:hrecord_fields) (p:loc) : hprop :=
  match kvs with
  | nil ⇒ \[]
  | (k,v)::kvs' ⇒ (p`.k ~~> v) \* (hfields kvs' p)
  end.
```],
  "필드 집합의 표현 2": [
head 필드가 `x`이고 tail 필드가 `q`인 리스트 셀은 리스트 `(head,x)::(tail,q)::nil`로 표현됩니다. #raw("`{") `head` `:=` `x;` `tail` `:=` `q` `}`라는 구문을 지원하기 위해 다음 표기법을 도입합니다. 강제 변환과 관련된 기술적인 이유로, 파싱용 표기법과 출력용 표기법을 따로 정의해야 합니다. 파싱용 표기법에는 `val` 타입으로의 캐스트가 들어가고, 출력용 표기법에는 그런 캐스트가 들어가지 않습니다.
],
  "필드 집합의 표현 3": linked(8)[```coq
Notation "`{ k₁ := v₁ }" :=
  ((k₁,(v₁:val))::nil)
  (at level 0, k₁ at level 0, only parsing).

Notation "`{ k₁ := v₁ ; k₂ := v₂ }" :=
  ((k₁,(v₁:val))::(k₂,(v₂:val))::nil)
  (at level 0, k₁, k₂ at level 0, only parsing).

Notation "`{ k₁ := v₁ ; k₂ := v₂ ; k₃ := v₃ }" :=
  ((k₁,(v₁:val))::(k₂,(v₂:val))::(k₃,(v₃:val))::nil)
  (at level 0, k₁, k₂, k₃ at level 0, only parsing).

Notation "`{ k₁ := v₁ }" :=
  ((k₁,v₁)::nil)
  (at level 0, k₁ at level 0, only printing).

Notation "`{ k₁ := v₁ ; k₂ := v₂ }" :=
  ((k₁,v₁)::(k₂,v₂)::nil)
  (at level 0, k₁, k₂ at level 0, only printing).

Notation "`{ k₁ := v₁ ; k₂ := v₂ ; k₃ := v₃ }" :=
  ((k₁,v₁)::(k₂,v₂)::(k₃,v₃)::nil)
  (at level 0, k₁, k₂, k₃ at level 0, only printing).

Open Scope val_scope.
```],
  // 레코드의 표현
  "maps_all_fields": linked(9)[```coq
Definition maps_all_fields (n:nat) (kvs:hrecord_fields) : Prop :=
  LibList.map fst kvs = nat_seq 0 n.
```],
  "hrecord": linked(10)[```coq
Definition hrecord (kvs:hrecord_fields) (p:loc) : hprop :=
  \∃ n, hheader n p \* hfields kvs p \* \[maps_all_fields n kvs].
```],
  "레코드의 표현 1": linked(11)[```coq
Notation "p '~~~>' kvs" := (hrecord kvs p)
  (at level 32).
```],
  "레코드의 표현 2": [
다음 보조정리는 구체적인 `hrecord` 술어를 `hheader` 하나와 `hfield` 술어들의 논리곱으로 변환하는 데 쓸 수 있습니다. 아래 진술에서 `LibListExec.length`는 `LibList.length`의 변형으로, Rocq 안에서 `simpl` 또는 `reflexivity`로 계산됩니다.
],
  "hrecord_elim": linked(12)[```coq
Lemma hrecord_elim : ∀ p kvs,
  hrecord kvs p ==> hheader (LibListExec.length kvs) p \* hfields kvs p.
Proof using.
  intros. unfold hrecord. xpull. intros z Hz. xsimpl. xsimpl.
  rewrite LibListExec.length_eq. applys himpl_of_eq. fequal. gen Hz.
  unfold maps_all_fields. generalize 0%nat. gen z.
  induction kvs; intros; destruct z as [|z']; rew_listx in *; tryfalse.
  { math. } { inverts Hz. forwards*: IHkvs H₁. math. }
Qed.
```],
  "head": linked(13)[```coq
Definition head : field := 0%nat.
Definition tail : field := 1%nat.

Lemma demo_hrecord_intro_elim : ∀ p x q,
      p ~~~> `{ head := x ; tail := q } ==> \[].
Proof using. intros. xchange hrecord_elim; simpl. Abort.
```],
  // 레코드 필드 읽기에 대한 추론
  "레코드 필드 읽기에 대한 추론 1": ```coq
Declare Scope trm_scope_ext.
```,
  "val_get_field": linked(14)[```coq
Parameter val_get_field : field → val.
```],
  "레코드 필드 읽기에 대한 추론 2": linked(15)[```coq
Notation "t₁ '`.' k" :=
  (val_get_field k t₁)
  (in custom trm at level 56, k at level 0, format "t₁ '`.' k" )
  : trm_scope_ext.
```],
  "triple_get_field": linked(16)[```coq
Parameter triple_get_field : ∀ p k v,
  triple (val_get_field k p)
    (p`.k ~~> v)
    (fun r ⇒ \[r = v] \* (p`.k ~~> v)).
```],
  "hfields_lookup": linked(17)[```coq
Fixpoint hfields_lookup (k:field) (kvs:hrecord_fields) : option val :=
  match kvs with
  | nil ⇒ None
  | (ki,vi)::kvs' ⇒ if Nat.eq_dec k ki
                       then Some vi
                       else hfields_lookup k kvs'
  end.
```],
  "triple_get_field_hfields": linked(18)[```coq
Parameter triple_get_field_hfields : ∀ kvs p k v,
  hfields_lookup k kvs = Some v →
  triple (val_get_field k p)
    (hfields kvs p)
    (fun r ⇒ \[r = v] \* hfields kvs p).
```],
  "triple_get_field_hrecord": linked(19)[```coq
Parameter triple_get_field_hrecord : ∀ kvs p k v,
  hfields_lookup k kvs = Some v →
  triple (val_get_field k p)
    (hrecord kvs p)
    (fun r ⇒ \[r = v] \* hrecord kvs p).
```],
  // 레코드 필드 쓰기에 대한 추론
  "val_set_field": linked(20)[```coq
Parameter val_set_field : field → val.
```],
  "레코드 필드 쓰기에 대한 추론 1": [
연산 `val_set_field` `k` `p` `v`는 `Set` #raw("p`.k") `':=` `v`로 줄여 적습니다.
],
  "레코드 필드 쓰기에 대한 추론 2": linked(21)[```coq
Notation "t₁ '`.' k ':=' t₂" :=
  (val_set_field k t₁ t₂)
  (in custom trm at level 56, k at level 0, format "t₁ '`.' k  ':=' t₂")
  : trm_scope_ext.
```],
  "triple_set_field": linked(22)[```coq
Parameter triple_set_field : ∀ v p k v',
  triple (val_set_field k p v)
    (p`.k ~~> v')
    (fun _ ⇒ p`.k ~~> v).
```],
  "hfields_update": linked(23)[```coq
Fixpoint hfields_update (k:field) (v:val) (kvs:hrecord_fields)
                        : option hrecord_fields :=
  match kvs with
  | nil ⇒ None
  | (ki,vi)::kvs' ⇒ if Nat.eq_dec k ki
                       then Some ((k,v)::kvs')
                       else match hfields_update k v kvs' with
                            | None ⇒ None
                            | Some LR ⇒ Some ((ki,vi)::LR)
                            end
  end.
```],
  "triple_set_field_hfields": linked(24)[```coq
Parameter triple_set_field_hfields : ∀ kvs kvs' k p v,
  hfields_update k v kvs = Some kvs' →
  triple (val_set_field k p v)
    (hfields kvs p)
    (fun _ ⇒ hfields kvs' p).
```],
  "triple_set_field_hrecord": linked(25)[```coq
Parameter triple_set_field_hrecord : ∀ kvs kvs' k p v,
  hfields_update k v kvs = Some kvs' →
  triple (val_set_field k p v)
    (hrecord kvs p)
    (fun _ ⇒ hrecord kvs' p).
```],
  // 초기값을 주는 레코드 할당에 대한 추론
  "초기값을 주는 레코드 할당에 대한 추론 1": [
ML에서는 모든 필드를 초기화할 값을 제공해야만 레코드를 할당할 수 있습니다. 이 할당 연산은 인자 개수(arity)에 대해 일반적인 방식으로 정의할 수 있습니다. 하지만 기술적인 세부 사항을 피하기 위해, 여기서는 인자 개수가 2인 경우로 특수화한 것만 제시합니다. 예를 들어 표기법 #raw("`{") `head` `:=` `x;` `tail` `:=` `q` `}`는 항 `(val_new_hrecord_2` `head` `tail)` `x` `q`를 나타냅니다.
],
  "초기값을 주는 레코드 할당에 대한 추론 2": [
여기서 `val_new_hrecord_2`는 이름 두 개를 인자로 받아 값을 만들어 내는 Rocq 함수입니다. 예를 들어 식 `val_new_hrecord_2` `head` `tail`는 프로그램 구문 안에서 인자 두 개에 적용할 수 있는 값입니다.
],
  "val_new_hrecord_2": linked(26)[```coq
Parameter val_new_hrecord_2 : field → field → val.

Notation "`{ k₁ := v₁ ; k₂ := v₂ }" :=
  (val_new_hrecord_2 k₁ k₂ v₁ v₂)
  (in custom trm at level 65,
   k₁, k₂ at level 0,
   v₁, v₂ at level 65).
```],
  "triple_new_hrecord_2": linked(27)[```coq
Parameter triple_new_hrecord_2 : ∀ (k₁ k₂:field) (v₁ v₂:val),
  k₁ = 0%nat →
  k₂ = 1%nat →
  triple <{ `{ k₁ := v₁; k₂ := v₂ } }>
    \[]
    (funloc p ⇒ p ~~~> `{ k₁ := v₁ ; k₂ := v₂ }).
```],
  "mcons": linked(28)[```coq
Definition mcons : val :=
  val_new_hrecord_2 head tail.

Lemma triple_mcons : ∀ (x q:val),
  triple (mcons x q)
    \[]
    (funloc p ⇒ p ~~~> `{ head := x ; tail := q }).
Proof using. intros. applys* triple_new_hrecord_2. Qed.
```],
  // 선택 학습 자료
  "선택 학습 자료 1": linked(29)[```coq
Module Realization.
Import ProgramSyntax.
Open Scope trm_scope_ext.
```],
  "is_additional_arith_type": linked(30)[```coq
Global Transparent hfield.

#[local] Hint Extern 1 (_ ≥ _) ⇒ math : triple.

Ltac is_additional_arith_type T ::=
  match T with
  | loc ⇒ constr:(true)
  | field ⇒ constr:(true)
  end.
```],
  // 포인터 산술을 이용한 레코드 접근 구현
  "포인터 산술을 이용한 레코드 접근 구현 1": [
#raw("p`.k")로 적는 필드 읽기 연산은 `val_get` `(p+1+k)`로 인코딩됩니다. 아래 정의에서 `nat_to_Z` `k`를 감싼 중괄호는 Rocq 자연수 `k`를 코드 안에 끼워 넣는 데 쓰입니다. 이렇게 끼워 넣은 값은 암묵적 강제 변환 `val_int`를 통해 항의 문법 안에서 정수로 표현됩니다.
],
  "포인터 산술을 이용한 레코드 접근 구현 2": linked(31)[```coq
Definition val_get_field (k:field) : val :=
  <{ fun 'p ⇒
       let 'p₁ = val_ptr_add 'p 1 in
       let 'q = val_ptr_add 'p₁ {nat_to_Z k} in
       val_get 'q }>.

Notation "t₁ '`.' f" :=
  (val_get_field f t₁)
  (in custom trm at level 56, f at level 0, format "t₁ '`.' f" ).

#[export]Hint Resolve triple_ptr_add_nonneg : triple.

Lemma triple_get_field : ∀ p k v,
  triple ((val_get_field k) p)
    (p`.k ~~> v)
    (fun r ⇒ \[r = v] \* (p`.k ~~> v)).
Proof using.
  unfold hfield. xwp. xapp. xapp. unfolds field.
  math_rewrite (p + abs 1 + abs k = p+1+k)%nat. xapp. xsimpl*.
Qed.
```],
  "포인터 산술을 이용한 레코드 접근 구현 3": [
`Set` #raw("p`.k") `:=` `v`로 적는 필드 쓰기 연산은 `val_set` `(p+1+k)` `v`로 인코딩됩니다.
],
  "포인터 산술을 이용한 레코드 접근 구현 4": linked(32)[```coq
Definition val_set_field (k:field) : val :=
  <{ fun 'p 'v ⇒
       let 'p₁ = val_ptr_add 'p 1 in
       let 'q = val_ptr_add 'p₁ {nat_to_Z k} in
       val_set 'q 'v }>.

Lemma triple_set_field : ∀ v₁ p k v₂,
  triple ((val_set_field k) p v₂)
    (p`.k ~~> v₁)
    (fun _ ⇒ p`.k ~~> v₂).
Proof using.
  unfold hfield. intros. xwp. xapp. xapp.
  math_rewrite (p + abs 1 + abs k = p+1+k)%nat. xapp. xsimpl.
Qed.

Notation "t₁ '`.' f ':=' t₂" :=
  (val_set_field f t₁ t₂)
  (in custom trm at level 56, f at level 0, format "t₁ '`.' f  ':='  t₂").
```],
  // hfields를 이용한 레코드 접근 명세
  "hfields를 이용한 레코드 접근 명세 1": linked(33)[```coq
Lemma triple_get_field_hfields : ∀ kvs p k v,
  hfields_lookup k kvs = Some v →
  triple (val_get_field k p)
    (hfields kvs p)
    (fun r ⇒ \[r = v] \* hfields kvs p).
Proof using.
  intros L. induction L as [| [ki vi] L']; simpl; introv E.
  { inverts E. }
  { case_if.
    { inverts E. subst ki. applys triple_conseq_frame.
      { applys triple_get_field. } { xsimpl. } { xsimpl*. } }
    { applys triple_conseq_frame.
      { applys IHL' E. }
      { xsimpl. }
      { xsimpl*. } } }
Qed.

Lemma triple_set_field_hfields : ∀ kvs kvs' k p v,
  hfields_update k v kvs = Some kvs' →
  triple (val_set_field k p v)
    (hfields kvs p)
    (fun _ ⇒ hfields kvs' p).
Proof using.
  intros kvs. induction kvs as [| [ki vi] kvs']; simpl; introv E.
  { inverts E. }
  { case_if.
    { inverts E. subst ki. applys triple_conseq_frame.
      { applys triple_set_field. } { xsimpl. } { xsimpl*. } }
    { cases (hfields_update k v kvs') as C₂; tryfalse. inverts E.
      applys triple_conseq_frame. { applys IHkvs' C₂. }
      { xsimpl. } { simpl. xsimpl*. } } }
Qed.
```],
  // hrecord를 이용한 레코드 접근 명세
  "hrecord를 이용한 레코드 접근 명세 1": linked(34)[```coq
Lemma triple_get_field_hrecord : ∀ kvs p k v,
  hfields_lookup k kvs = Some v →
  triple (val_get_field k p)
    (hrecord kvs p)
    (fun r ⇒ \[r = v] \* hrecord kvs p).
Proof using.
  introv M. unfold hrecord. xtriple. xpull. intros z Hz.
  xapp (>> triple_get_field_hfields M). xsimpl*.
Qed.
```],
  "hfields_update_preserves_fields": linked(35)[```coq
Lemma hfields_update_preserves_fields : ∀ kvs kvs' k v,
  hfields_update k v kvs = Some kvs' →
  LibList.map fst kvs' = LibList.map fst kvs.
Proof using.
  intros kvs. induction kvs as [|[ki vi] kvs1]; simpl; introv E.
  { introv _ H. inverts H. }
  { case_if.
    { inverts E. rew_listx*. subst. fequals. }
    { cases (hfields_update k v kvs1).
      { inverts E. rew_listx. fequals*. }
      { inverts E. } } }
Qed.

Lemma hfields_update_preserves_maps_all_fields : ∀ kvs kvs' z k v,
  hfields_update k v kvs = Some kvs' →
  maps_all_fields z kvs = maps_all_fields z kvs'.
Proof using.
  introv M. unfold maps_all_fields. extens.
  rewrites* (>> hfields_update_preserves_fields M).
Qed.
```],
  "hrecord를 이용한 레코드 접근 명세 2": linked(36)[```coq
Lemma triple_set_field_hrecord : ∀ kvs kvs' k p v,
  hfields_update k v kvs = Some kvs' →
  triple (val_set_field k p v)
    (hrecord kvs p)
    (fun _ ⇒ hrecord kvs' p).
Proof using.
  introv M. unfold hrecord. xtriple. xpull. intros z Hz.
  xapp (>> triple_set_field_hfields M). xsimpl.
  rewrites* <- (>> hfields_update_preserves_maps_all_fields z M).
Qed.
```],
  // 초기화 없는 레코드 할당의 구현
  "초기화 없는 레코드 할당의 구현 1": [
이 절에서는 첫 번째 부분, 즉 초기화 없는 할당에 집중합니다. Rocq 값 `val_alloc_hrecord` `ks`는 필드 이름의 리스트에 의존합니다. 이 값은 유닛 인자에 적용하면 필드가 `length` `ks`개인 레코드를 할당하는 함수에 해당합니다. 연산 `(val_alloc_hrecord` `ks)` `()`는 `ks`가 펼쳤을 때 `0` `::` `1` `::` `2` `::` `...` `(n-1)` 꼴이 되는 이름 리스트일 때에만 명세됩니다.
],
  "초기화 없는 레코드 할당의 구현 2": [
이 연산의 구현은 새 위치 `p`에 크기가 `n+1`인 블록을 할당하고, 헤더 셀을 값 `n`으로 설정한 다음, 주소 `p`를 반환합니다. 아래 진술에서 중괄호로 감싼 식 `{LibListExec.length` `ks}`는 Rocq 안에서 식 `length` `ks`를 계산하고, 그 결과를 상수 정수로서, 즉 `val_int` `(LibListExec.length` `ks)` 꼴의 값으로서 코드에 삽입합니다.
],
  "val_alloc_hrecord": linked(37)[```coq
Definition val_alloc_hrecord (ks:list field) : val :=
  <{ fun 'v ⇒
       let 'm = {LibListExec.length ks} + 1 in
       let 'p = val_alloc 'm in
       val_set 'p {LibListExec.length ks};
       'p }>.
```],
  "hfields_eq_hrange": linked(38)[```coq
Lemma hfields_eq_hrange : ∀ z L p kvs,
  maps_all_fields z kvs →
  z = length L →
  L = LibList.map snd kvs →
  hfields kvs p = hrange L (p+1)%nat.
Proof using.
  asserts Ind: (∀ L p kvs o,
    LibList.map fst kvs = nat_seq o (length L) →
    L = LibList.map snd kvs →
    hfields kvs p = hrange L (p+1+o)%nat).
  { intros L. induction L as [|v L']; introv M E; rew_listx in *;
    destruct kvs as [|[k v'] kvs']; tryfalse; rew_listx in *.
    { auto. }
    { simpls. inverts M as M'. inverts E as E'. rew_listx in *.
      unfold hfield. fequals. math_rewrite (p+1+o+1=p+1+(o+1))%nat.
      applys* IHL'. math_rewrite* (o+1=S o)%nat. } }
  introv M HL E. subst z. rewrites (>> Ind M E). fequals. unfold loc. math.
Qed.
```],
  "초기화 없는 레코드 할당의 구현 3": [
`LibListExec.length`는 Rocq 안에서 (`simpl` 또는 `reflexivity`를 이용해) 계산되는 `LibList.length`의 변형임을 떠올려 봅시다. 마찬가지로 `LibListExec.map`은 `LibList.map`의 계산 가능한 버전입니다.
],
  "triple_alloc_hrecord": linked(39)[```coq
Lemma triple_alloc_hrecord : ∀ ks,
  ks = nat_seq 0 (LibListExec.length ks) →
  triple ((val_alloc_hrecord ks) ())
    \[]
    (funloc p ⇒ hrecord (LibListExec.map (fun k ⇒ (k,val_uninit)) ks) p).
Proof using.
  introv Hks. xwp. xapp. xapp. intros p Hp. unfolds field.
  rewrite LibListExec.length_eq in *. set (n := length ks) in *.
  math_rewrite (abs (n + 1) = S n). rew_listx. simpl.
  xapp. xval. xsimpl*. unfold hrecord. autorewrite with rew_list_exec.
  asserts R: (maps_all_fields n (LibList.map (fun k ⇒ (k, val_uninit)) ks)).
  { unfolds. rewrite Hks. clears ks p. generalize 0%nat as o.
    induction n as [|n']; intros; simpl; rew_listx; fequals*. }
  xsimpl* n. xchange* <- (@hfields_eq_hrange n). { rew_listx*. }
  { unfold n. clears n p. induction ks as [|ks']; rew_listx; fequals*. }
Qed.

#[global] Hint Resolve triple_alloc_hrecord : triple.
```],
  "초기화 없는 레코드 할당의 구현 4": [
함수 `length`와 `map` 대신 계산 가능한 대응 함수를 쓰면 좋은 점은, `simpl`를 호출했을 때 필드 이름으로 인덱싱된 리스트라는, 정확히 기대한 결과가 나온다는 것입니다. 예를 들어 리스트 셀의 할당은 다음과 같이 명세됩니다.
],
  "triple_alloc_mcons": linked(40)[```coq
Lemma triple_alloc_mcons :
  triple (val_alloc_hrecord (head::tail::nil) ())
    \[]
    (funloc p ⇒ p ~~~> `{ head := val_uninit ; tail := val_uninit }).
Proof using.
  dup.
  { (* 자세한 증명: *)
    applys triple_alloc_hrecord. simpl. rew_listx. reflexivity. }
  { (* 짧은 증명: *)
    applys* triple_alloc_hrecord. }
Qed.
```],
  // 초기화를 포함한 레코드 할당의 구현
  "초기화를 포함한 레코드 할당의 구현 1": [
이제 필드가 정확히 2개인 레코드라는 특수한 경우에 대해 레코드 초기화의 구현을 보여 줍니다. `val_new_hrecord_2` `k₁` `k₂`는 `val` 타입의 Rocq 값을 나타내며, 항의 문법 안에서 두 인자 `x₁`과 `x₂`에 적용할 수 있다는 것을 떠올려 봅시다. 아래 정의는 `val_new_hrecord_2`의 구현을 보여 줍니다. 이 정의에서 중괄호로 감싼 식 `val_alloc_hrecord` `(k₁::k₂::nil)`는 프로그램 항의 구문 안에 끼워 넣은 Rocq 항을 가리킵니다.
],
  "초기화를 포함한 레코드 할당의 구현 2": linked(41)[```coq
Definition val_new_hrecord_2 (k₁:field) (k₂:field) : val :=
  <{ fun 'x₁ 'x₂ ⇒
       let 'p = {val_alloc_hrecord (k₁::k₂::nil)} () in
       'p`.k₁ := 'x₁;
       'p`.k₂ := 'x₂;
       'p }>.
```],
  "초기화를 포함한 레코드 할당의 구현 3": linked(42)[```coq
Notation "`{ k₁ := v₁ ; k₂ := v₂ }" :=
  (val_new_hrecord_2 k₁ k₂ v₁ v₂)
  (in custom trm at level 65,
   k₁, k₂ at level 0,
   v₁, v₂ at level 65) : trm_scope_ext.
```],
  "초기화를 포함한 레코드 할당의 구현 4": linked(43)[```coq
Lemma triple_new_hrecord_2 : ∀ k₁ k₂ v₁ v₂,
  k₁ = 0%nat →
  k₂ = 1%nat →
  triple <{ `{ k₁ := v₁; k₂ := v₂ } }>
    \[]
    (funloc p ⇒ p ~~~> `{ k₁ := v₁ ; k₂ := v₂ }).
Proof using.
  introv → →. xwp. xapp triple_alloc_hrecord. { reflexivity. }
  intros p. simpl.
  xapp triple_set_field_hrecord. { reflexivity. }
  xapp triple_set_field_hrecord. { reflexivity. }
  xval. xsimpl*.
Qed.

End Realization.
```],
  // 레코드 접근 연산을 지원하도록 xapp 확장하기
  "레코드 접근 연산을 지원하도록 xapp 확장하기 1": [
이 절에서는 택틱 `xapp`을 일반화하여, `hrecord`로 명세된 레코드의 읽기와 쓰기에 대해 자동으로 추론할 수 있게 합니다. 보조정리 `xapp_get_field_lemma`는 명세 `triple_get_field_hrecord`를 최약 사전 조건 형태로 다시 표현합니다. 이 보조정리의 진술은 `H` `==>` `\∃` `kvs,` `(hrecord` `kvs` `p)` `\*` `(match` `...` `with` `Some` `..` `⇒` `..)` 꼴이며, 여기서 `match` 구문은 사전 조건 `hfields_lookup` `k` `kvs` `=` `Some` `v`를 반영합니다.
],
  "xapp_get_field_lemma": linked(44)[```coq
Lemma xapp_get_field_lemma : ∀ H k p Q,
  H ==> \∃ kvs, (hrecord kvs p) \*
     match hfields_lookup k kvs with
     | None ⇒ \[False]
     | Some v ⇒ ((fun r ⇒ \[r = v] \* hrecord kvs p) \−−∗ protect Q) end →
  H ==> wpgen_app (val_get_field k p) Q.
Proof using.
  introv N. xchange N. intros kvs. cases (hfields_lookup k kvs).
  { unfold wpgen_app. xsimpl.
    applys* triple_conseq_frame triple_get_field_hrecord.
    { xsimpl. }
    { xpull. intros r →. xchange (qwand_specialize v).
      rewrite* hwand_hpure_l. } }
  { xpull. }
Qed.
```],
  "xapp_set_field_lemma": linked(45)[```coq
Lemma xapp_set_field_lemma : ∀ H k p v Q,
  H ==> \∃ kvs, (hrecord kvs p) \*
     match hfields_update k v kvs with
     | None ⇒ \[False]
     | Some kvs' ⇒ ((fun _ ⇒ hrecord kvs' p) \−−∗ protect Q) end →
  H ==> wpgen_app (val_set_field k p v) Q.
Proof using.
  introv N. xchange N. intros kvs. cases (hfields_update k v kvs).
  { unfold wpgen_app. xsimpl.
    applys* triple_conseq_frame triple_set_field_hrecord.
    { xsimpl. }
    { xpull. intros r. xchange (qwand_specialize r). } }
  { xpull. }
Qed.
```],
  "xapp_nosubst_for_records": linked(46)[```coq
Ltac xapp_nosubst_for_records tt ::=
  first [ applys xapp_set_field_lemma; xsimpl; simpl; xapp_simpl
        | applys xapp_get_field_lemma; xsimpl; simpl; xapp_simpl ].
```],
  "레코드 접근 연산을 지원하도록 xapp 확장하기 2": ```coq
(* 2026-08-24 10:09 *)
```,
  // Lean 판에 처음에 없던 장으로 가는 링크 (Lean 판은 그 장이 들어오기 전까지 글자만 씁니다)
  "링크 slf-Repr": body => link(<slf-Repr>, body),
)

#records(..side(ids, parts))

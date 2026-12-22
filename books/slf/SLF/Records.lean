import VersoManual
import SFVerso
import SLF.Records.CoqLinks

open Verso.Genre Manual
open SFVerso

#doc (Manual) "Records: 레코드에 대한 추론" =>
%%%
tag := "Records"
file := "Records"
number := false
%%%

```coq (links := 1)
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
```

# 첫 번째 훑어보기
%%%
tag := "Records-lab456"
file := "First-Pass"
number := false
%%%

이 장에서는 ML 스타일 레코드에 대한 연산을 분리 논리로 명세하는 방법을 설명합니다. ML 계열 언어에서 레코드는 할당된 객체로, 그 헤더 필드에 레코드의 필드 개수가 저장됩니다. 구체적으로 말하면, 각 필드는 헤더를 기준으로 특정 오프셋(offset)에 저장됩니다. 예를 들어 위치 `p`에 할당된 가변 리스트 셀을 생각해 봅시다. 이 셀은 메모리에서 다음과 같이 표현됩니다.

* 위치 `p`에 있는 헤더. 필드 개수, 즉 값 `2`를 저장합니다.

* 위치 `p+1`에 있는 셀. head 필드의 내용을 저장합니다.

* 위치 `p+2`에 있는 셀. tail 필드의 내용을 저장합니다.

따라서 저수준에서 보면 이런 레코드는 힙 술어 `(hheader` `2` `p)` `\*` `((p+1)` `~~>` `x)` `\*` `((p+2)` `~~>` `q)`로 표현할 수 있습니다. 최종 사용자에게 포인터 산술을 드러내지 않도록, 위치 `p`에 있는 레코드에서 이름이 `k`인 필드의 내용을 기술하는 술어 `hfield` `p` `k` `v`를 도입하고, 이를 ``p`.k`` `~~>` `v`로 적습니다.

이 장은 먼저 표현 술어 `hfield`와 함께, 모든 필드를 한꺼번에 기술하는 더 고수준의 술어 `hrecord`를 소개합니다. 두 번째 부분에서는 접근 연산과 할당 연산의 명세를 제시합니다. 마지막 부분에서는 블록 할당과 포인터 산술을 이용해 이 연산들을 구현하고 검증하는 방법을 설명합니다.

## 개별 레코드 필드의 표현
%%%
tag := "Records-lab457"
number := false
%%%

각 필드 이름이 음이 아닌 오프셋 하나에 대응한다고 가정합시다. 필드 이름의 타입을 `field`로 나타내며, 이는 `nat`의 별칭입니다.

```coq (links := 2)
Definition field : Type := nat.
```

``p`.k`` `~~>` `v`로 적는 술어 `hfield` `p` `k` `v`는 레코드 `p`의 필드 `k`에 값 `v`가 저장되어 있다고 단언합니다. 이 술어는 최종 사용자에게 추상적인 술어로 제공됩니다. 내부적으로는 포인터 산술을 이용해 정의할 수 있습니다.

```coq (links := 3)
Definition hfield (p:loc) (k:field) (v:val) : hprop :=
  (p+1+k)%nat ~~> v.

Global Opaque hfield.

Notation "p `. k '~~>' v" := (hfield p k v)
  (at level 32, k at level 0, no associativity,
   format "p `. k  '~~>'  v").
```

리스트 셀 레코드를 기술하려고 `(hheader` `2` `p)` `\*` ``(p`.head`` `~~>` `x)` `\*` ``(p`.tail`` `~~>` `q)`라고 쓰는 것은 꽤 장황하고 다루기도 번거롭습니다. 이를 개선하기 위해 레코드를 위한 범용 표현 술어를 도입합니다. 이 술어를 쓰면 같은 리스트 셀을 `p` ``~~~>`{`` `head` `:=` `x;` `tail` `:=` `q` `}`처럼 훨씬 간결하게 기술할 수 있습니다.

이어서 힙 술어 `hfields`와 `hrecords`를 도입해 이 표기법을 구현하는 방법을 보이겠습니다. 이 술어들은 레코드 연산에 대한 작은 풋프린트 명세와 큰 풋프린트 명세를 모두 기술하는 데 쓰입니다.

## 필드 집합의 표현
%%%
tag := "Records-lab458"
number := false
%%%

레코드 필드 하나는 필드와 그 필드에 저장된 값의 쌍으로 기술합니다.

```coq (links := 4)
Definition hrecord_field : Type := (field * val).
```

레코드는 필드의 리스트로 기술합니다.

```coq (links := 5)
Definition hrecord_fields : Type := list hrecord_field.
```

이런 리스트를 나타내는 메타 변수로 `kvs`를 씁니다.

```coq (links := 6)
Implicit Types kvs : hrecord_fields.
```

힙 술어 `hfields` `kvs` `p`는 위치 `p`에서 리스트 `kvs`가 기술하는 필드들의 표현을 찾을 수 있다고 단언합니다. 술어 `hfields` `kvs` `p`는 리스트 `kvs`에 대해 재귀적으로 정의됩니다. `kvs`가 비어 있으면 이 술어는 빈 힙 술어를 나타냅니다. 그렇지 않으면 `kvs`는 머리 `(k,v)`와 꼬리 `kvs'`로 분해됩니다. 술어 ``p`.k`` `~~>` `v`는 오프셋 `k`에 있고 내용이 `v`인 필드를 기술합니다. 술어 `hfields` `kvs'` `p`는 나머지 필드들을 기술합니다.

```coq (links := 7)
Fixpoint hfields (kvs:hrecord_fields) (p:loc) : hprop :=
  match kvs with
  | nil ⇒ \[]
  | (k,v)::kvs' ⇒ (p`.k ~~> v) \* (hfields kvs' p)
  end.
```

head 필드가 `x`이고 tail 필드가 `q`인 리스트 셀은 리스트 `(head,x)::(tail,q)::nil`로 표현됩니다. `` `{ `` `head` `:=` `x;` `tail` `:=` `q` `}`라는 구문을 지원하기 위해 다음 표기법을 도입합니다. 강제 변환과 관련된 기술적인 이유로, 파싱용 표기법과 출력용 표기법을 따로 정의해야 합니다. 파싱용 표기법에는 `val` 타입으로의 캐스트가 들어가고, 출력용 표기법에는 그런 캐스트가 들어가지 않습니다.

```coq (links := 8)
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
```

## 레코드의 표현
%%%
tag := "Records-lab459"
number := false
%%%

힙 술어 `hrecord` `kvs` `p`는 레코드의 모든 필드뿐 아니라 헤더까지 포괄하여 레코드를 기술합니다. 셀들은 `hfields` `kvs` `p`로 기술하고, 헤더는 `hheader` `n` `p`로 기술합니다. 이때 `n`은 리스트 `kvs`의 키들이 `0` 이상 `n` 미만이 되도록 하는 값이어야 합니다.

`hrecord` `kvs` `p`를 너그럽게 정의한다면 리스트 `kvs`의 필드들이 임의로 순서를 바꾸어 나열되는 것도 허용할 것입니다. 하지만 순열과 관련된 복잡한 문제를 피하기 위해, 이 과정에서는 필드가 항상 오프셋 순서대로 나열된다는 단순화 가정을 둡니다.

보조 술어 `maps_all_fields` `z` `kvs`는 연관 리스트 `kvs`의 키들이 처음 `n`개의 자연수로 이루어진 수열, 즉 `0;` `1;` `...;` `n-1`과 정확히 일치한다고 단언합니다.

```coq (links := 9)
Definition maps_all_fields (n:nat) (kvs:hrecord_fields) : Prop :=
  LibList.map fst kvs = nat_seq 0 n.
```

술어 `hrecord` `kvs` `p`는 `maps_all_fields` `n` `kvs`를 이용해, 헤더에 저장된 값 `n`과 필드들의 내용을 기술하는 연관 리스트 `kvs`를 서로 연결합니다.

```coq (links := 10)
Definition hrecord (kvs:hrecord_fields) (p:loc) : hprop :=
  \∃ n, hheader n p \* hfields kvs p \* \[maps_all_fields n kvs].
```

`hrecord` `kvs` `p`에 대한 표기법으로 `p` `~~~>` `kvs`를 도입합니다. 이를 이용하면 예를 들어 `p` ``~~~>`{`` `head` `:=` `x;` `tail` `:=` `q` `}`처럼 쓸 수 있습니다.

```coq (links := 11)
Notation "p '~~~>' kvs" := (hrecord kvs p)
  (at level 32).
```

다음 보조정리는 구체적인 `hrecord` 술어를 `hheader` 하나와 `hfield` 술어들의 논리곱으로 변환하는 데 쓸 수 있습니다. 아래 진술에서 `LibListExec.length`는 `LibList.length`의 변형으로, Rocq 안에서 `simpl` 또는 `reflexivity`로 계산됩니다.

```coq (links := 12)
Lemma hrecord_elim : ∀ p kvs,
  hrecord kvs p ==> hheader (LibListExec.length kvs) p \* hfields kvs p.
Proof using.
  intros. unfold hrecord. xpull. intros z Hz. xsimpl. xsimpl.
  rewrite LibListExec.length_eq. applys himpl_of_eq. fequal. gen Hz.
  unfold maps_all_fields. generalize 0%nat. gen z.
  induction kvs; intros; destruct z as [|z']; rew_listx in *; tryfalse.
  { math. } { inverts Hz. forwards*: IHkvs H₁. math. }
Qed.
```

예를 들어 `p` `~~~>` `` `{ `` `head` `:=` `x` `;` `tail` `:=` `q` `}`를 `hheader` `2` `p`와 ``p`.head`` `~~>` `x`, ``p`.tail`` `~~>` `q`의 논리곱으로 변환하는 방법을 보여 봅시다.

```coq (links := 13)
Definition head : field := 0%nat.
Definition tail : field := 1%nat.

Lemma demo_hrecord_intro_elim : ∀ p x q,
      p ~~~> `{ head := x ; tail := q } ==> \[].
Proof using. intros. xchange hrecord_elim; simpl. Abort.
```

## 레코드 필드 읽기에 대한 추론
%%%
tag := "Records-lab460"
number := false
%%%

```coq
Declare Scope trm_scope_ext.
```

읽기 연산은 `val_get_field` `k` `p` 형태의 식으로 나타냅니다. 여기서 `k`는 필드 이름을, `p`는 레코드의 위치를 나타냅니다.

`k`는 `val` 타입의 프로그램 값이 _아니라_ 자연수에 붙인 이름이라는 점을 눈여겨보세요.

식 `val_get_field`의 타입은 `field` `→` `val`이며, 주어진 필드 `k`에 대해 식 `val_get_field` `k`는 값입니다. 이 값은 프로그램 구문 안에서 포인터 `p`에 적용할 수 있습니다.

```coq (links := 14)
Parameter val_get_field : field → val.
```

읽기 연산 `val_get_field` `k` `p`는 ``p`.k``로 적습니다.

```coq (links := 15)
Notation "t₁ '`.' k" :=
  (val_get_field k t₁)
  (in custom trm at level 56, k at level 0, format "t₁ '`.' k" )
  : trm_scope_ext.
```

연산 `val_get_field` `k` `p`는 세 가지 수준에서 명세할 수 있습니다.

첫째, 작은 풋프린트 명세는 ``p`.k`` `~~>` `v`로 기술되는 필드 하나의 수준에서 동작합니다. 이 명세는 `val_get`의 명세와 매우 비슷합니다. 반환값은 정확히 `v`입니다.

```coq (links := 16)
Parameter triple_get_field : ∀ p k v,
  triple (val_get_field k p)
    (p`.k ~~> v)
    (fun r ⇒ \[r = v] \* (p`.k ~~> v)).
```

둘째, 읽기 연산 `val_get_field`는 `hfields` `kvs` `p` 형태로 기술되는 필드 리스트에 대해 명세할 수 있습니다. 이를 위해 레코드 필드 리스트 `kvs`에서 필드 `k`에 연관된 값 `v`를 꺼내는 함수 `hfields_lookup`를 도입합니다. 필드 `k`가 `kvs`에 있다고 전제할 수 없으므로, 연산 `hfields_lookup` `k` `kvs`는 `option` `val`을 반환한다는 점에 유의하세요.

```coq (links := 17)
Fixpoint hfields_lookup (k:field) (kvs:hrecord_fields) : option val :=
  match kvs with
  | nil ⇒ None
  | (ki,vi)::kvs' ⇒ if Nat.eq_dec k ki
                       then Some vi
                       else hfields_lookup k kvs'
  end.
```

`hfields_lookup` `k` `kvs`가 `Some` `v`를 반환한다는 가정 아래, 읽기 연산 `val_get_field` `k` `p`는 `v`를 반환하도록 명세됩니다.

```coq (links := 18)
Parameter triple_get_field_hfields : ∀ kvs p k v,
  hfields_lookup k kvs = Some v →
  triple (val_get_field k p)
    (hfields kvs p)
    (fun r ⇒ \[r = v] \* hfields kvs p).
```

셋째, 읽기 연산 `val_get_field`는 헤더를 포함한 레코드 전체를 기술하는 술어 `hrecord` `kvs` `p`에 대해 명세할 수 있습니다. 아래에 보인 해당 명세는 `hfield`의 명세와 비슷한 형태를 따릅니다.

```coq (links := 19)
Parameter triple_get_field_hrecord : ∀ kvs p k v,
  hfields_lookup k kvs = Some v →
  triple (val_get_field k p)
    (hrecord kvs p)
    (fun r ⇒ \[r = v] \* hrecord kvs p).
```

## 레코드 필드 쓰기에 대한 추론
%%%
tag := "Records-lab461"
number := false
%%%

쓰기 연산은 `val_set_field` `k` `p` `v` 형태의 식으로 나타냅니다. 여기서 `k`는 필드 이름을, `p`는 레코드의 위치를, `v`는 그 필드에 넣을 새 값을 나타냅니다.

```coq (links := 20)
Parameter val_set_field : field → val.
```

연산 `val_set_field` `k` `p` `v`는 `Set` ``p`.k`` `':=` `v`로 줄여 적습니다.

```coq (links := 21)
Notation "t₁ '`.' k ':=' t₂" :=
  (val_set_field k t₁ t₂)
  (in custom trm at level 56, k at level 0, format "t₁ '`.' k  ':=' t₂")
  : trm_scope_ext.
```

읽기 연산과 마찬가지로 쓰기 연산도 세 가지 수준에서 명세할 수 있습니다. 첫째, 개별 필드 수준에서 명세할 수 있습니다.

```coq (links := 22)
Parameter triple_set_field : ∀ v p k v',
  triple (val_set_field k p v)
    (p`.k ~~> v')
    (fun _ ⇒ p`.k ~~> v).
```

또는 `hrecord_update`라는 보조 함수를 이용해 `hfields`나 `hrecord`로 명세할 수도 있습니다. 이 함수는 쓰기 연산의 동작을 반영하도록 갱신된 필드 리스트를 계산합니다.

구체적으로, `hrecord_update` `k` `w` `kvs`는 이름이 `k`인 필드의 내용을 값 `w`로 바꿉니다. 이 함수는 갱신 연산이 성공했을 때, 즉 갱신하려는 필드 `k`가 리스트 `kvs`에 실제로 있을 때, 레코드 필드들에 대한 기술 `kvs'`를 반환합니다.

```coq (links := 23)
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
```

`hfields`를 이용한 명세는 다음과 같습니다.

```coq (links := 24)
Parameter triple_set_field_hfields : ∀ kvs kvs' k p v,
  hfields_update k v kvs = Some kvs' →
  triple (val_set_field k p v)
    (hfields kvs p)
    (fun _ ⇒ hfields kvs' p).
```

`hrecord`를 이용한 명세도 비슷한 형태를 따릅니다.

```coq (links := 25)
Parameter triple_set_field_hrecord : ∀ kvs kvs' k p v,
  hfields_update k v kvs = Some kvs' →
  triple (val_set_field k p v)
    (hrecord kvs p)
    (fun _ ⇒ hrecord kvs' p).
```

## 초기값을 주는 레코드 할당에 대한 추론
%%%
tag := "Records-lab462"
number := false
%%%

ML에서는 모든 필드를 초기화할 값을 제공해야만 레코드를 할당할 수 있습니다. 이 할당 연산은 인자 개수(arity)에 대해 일반적인 방식으로 정의할 수 있습니다. 하지만 기술적인 세부 사항을 피하기 위해, 여기서는 인자 개수가 2인 경우로 특수화한 것만 제시합니다. 예를 들어 표기법 `` `{ `` `head` `:=` `x;` `tail` `:=` `q` `}`는 항 `(val_new_hrecord_2` `head` `tail)` `x` `q`를 나타냅니다.

여기서 `val_new_hrecord_2`는 이름 두 개를 인자로 받아 값을 만들어 내는 Rocq 함수입니다. 예를 들어 식 `val_new_hrecord_2` `head` `tail`는 프로그램 구문 안에서 인자 두 개에 적용할 수 있는 값입니다.

```coq (links := 26)
Parameter val_new_hrecord_2 : field → field → val.

Notation "`{ k₁ := v₁ ; k₂ := v₂ }" :=
  (val_new_hrecord_2 k₁ k₂ v₁ v₂)
  (in custom trm at level 65,
   k₁, k₂ at level 0,
   v₁, v₂ at level 65).
```

레코드 할당 연산 `` `{ `` `k₁` `:=` `v₁` `;` `k₂` `:=` `v₂` `}`는 다음과 같이 명세됩니다. 전제 `k₁` `=` `0`과 `k₂` `=` `1`은 필드 이름이 0부터 시작해 증가하는 순서로 주어지도록 강제합니다. 사후 조건은 술어 `p` `~~~>` `` `{ `` `k₁` `:=` `v₁` `;` `k₂` `:=` `v₂` `}`, 즉 `hrecord` `((k₁,v₁)::(k₂,v₂)::nil)` `p`를 이용해 주소 `p`에 있는 레코드를 기술합니다.

```coq (links := 27)
Parameter triple_new_hrecord_2 : ∀ (k₁ k₂:field) (v₁ v₂:val),
  k₁ = 0%nat →
  k₂ = 1%nat →
  triple <{ `{ k₁ := v₁; k₂ := v₂ } }>
    \[]
    (funloc p ⇒ p ~~~> `{ k₁ := v₁ ; k₂ := v₂ }).
```

예를 들어 연산 `mcons` `x` `q`는 머리 값이 `x`이고 꼬리 포인터가 `q`인 리스트 셀을 할당합니다.

```coq (links := 28)
Definition mcons : val :=
  val_new_hrecord_2 head tail.

Lemma triple_mcons : ∀ (x q:val),
  triple (mcons x q)
    \[]
    (funloc p ⇒ p ~~~> `{ head := x ; tail := q }).
Proof using. intros. applys* triple_new_hrecord_2. Qed.
```

이것으로 레코드에 대해 추론하는 메커니즘의 형식화를 모두 소개했습니다. 이 메커니즘들은 {ref "Repr"}[Repr] 장 전체에 걸쳐 예시로 쓰였습니다.

# 선택 학습 자료
%%%
tag := "Records-lab463"
file := "Optional-Material"
number := false
%%%

```coq (links := 29)
Module Realization.
Import ProgramSyntax.
Open Scope trm_scope_ext.
```

이 절에서는 앞의 배열 장과 같은 접근 방식을 따라, `val_get_field`, `val_set_field`, `val_new_hrecord_2`를 블록 할당과 포인터 산술로 구현하는 방법을 설명합니다. 특히 증명 준비도 앞 장과 비슷하게 합니다.

```coq (links := 30)
Global Transparent hfield.

#[local] Hint Extern 1 (_ ≥ _) ⇒ math : triple.

Ltac is_additional_arith_type T ::=
  match T with
  | loc ⇒ constr:(true)
  | field ⇒ constr:(true)
  end.
```

## 포인터 산술을 이용한 레코드 접근 구현
%%%
tag := "Records-lab464"
number := false
%%%

``p`.k``로 적는 필드 읽기 연산은 `val_get` `(p+1+k)`로 인코딩됩니다. 아래 정의에서 `nat_to_Z` `k`를 감싼 중괄호는 Rocq 자연수 `k`를 코드 안에 끼워 넣는 데 쓰입니다. 이렇게 끼워 넣은 값은 암묵적 강제 변환 `val_int`를 통해 항의 문법 안에서 정수로 표현됩니다.

```coq (links := 31)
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
```

`Set` ``p`.k`` `:=` `v`로 적는 필드 쓰기 연산은 `val_set` `(p+1+k)` `v`로 인코딩됩니다.

```coq (links := 32)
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
```

## `hfields`를 이용한 레코드 접근 명세
%%%
tag := "Records-lab465"
number := false
%%%

앞 절에서 증명한 명세 `triple_get_field`와 `triple_set_field`는 사전 조건이 필드 하나만 언급하는 작은 풋프린트 명세에 해당합니다. 이 명세들로부터, 사전 조건이 필드 리스트를 언급하는, 즉 사전 조건을 `hfields`로 표현한 따름정리들을 세울 수 있습니다.

```coq (links := 33)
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
```

## `hrecord`를 이용한 레코드 접근 명세
%%%
tag := "Records-lab466"
number := false
%%%

이 절에서는 `val_get_field`와 `val_set_field`의 명세를 한 단계 더 다듬어 `hrecord`로 표현한 명세로 만듭니다. `val_get_field`의 경우 증명은 간단합니다.

```coq (links := 34)
Lemma triple_get_field_hrecord : ∀ kvs p k v,
  hfields_lookup k kvs = Some v →
  triple (val_get_field k p)
    (hrecord kvs p)
    (fun r ⇒ \[r = v] \* hrecord kvs p).
Proof using.
  introv M. unfold hrecord. xtriple. xpull. intros z Hz.
  xapp (>> triple_get_field_hfields M). xsimpl*.
Qed.
```

하지만 `val_set_field`의 경우에는 갱신 연산이 필드 이름들을 보존한다는 것을 보이는, `hfields_update`에 대한 보조정리가 필요합니다. 이 보조정리는 두 단계에 걸쳐 세웁니다.

```coq (links := 35)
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
```

이제 `val_set_field`의 명세를 유도할 준비가 되었습니다.

```coq (links := 36)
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
```

## 초기화 없는 레코드 할당의 구현
%%%
tag := "Records-lab467"
number := false
%%%

필드가 `n`개인 레코드는 크기가 `n+1`인 메모리 블록으로 표현된다는 것을 떠올려 봅시다. 블록의 첫 번째 메모리 셀은 헤더에 해당하며, 필드 개수, 즉 값 `n`을 저장합니다. 나머지 `n`개의 셀은 각 필드에 연관된 값을 저장합니다.

새 레코드를 할당하고 특정 값으로 초기화하는 연산은 두 단계로 구현할 수 있습니다. `val_alloc_hrecord`라는 첫 번째 함수는 필드 이름 `n`개의 리스트를 받아, 내용이 "초기화되지 않음"으로 지정된 필드 `n`개짜리 레코드를 할당합니다. `val_new_hrecord`라는 두 번째 함수는 필드 이름 `n`개와 값 `n`개를 받습니다. 이 함수는 첫 번째 함수를 호출해 레코드를 할당한 뒤, 필드마다 쓰기를 한 번씩 수행하여 주어진 값들을 해당 메모리 셀에 저장합니다.

이 절에서는 첫 번째 부분, 즉 초기화 없는 할당에 집중합니다. Rocq 값 `val_alloc_hrecord` `ks`는 필드 이름의 리스트에 의존합니다. 이 값은 유닛 인자에 적용하면 필드가 `length` `ks`개인 레코드를 할당하는 함수에 해당합니다. 연산 `(val_alloc_hrecord` `ks)` `()`는 `ks`가 펼쳤을 때 `0` `::` `1` `::` `2` `::` `...` `(n-1)` 꼴이 되는 이름 리스트일 때에만 명세됩니다.

이 연산의 구현은 새 위치 `p`에 크기가 `n+1`인 블록을 할당하고, 헤더 셀을 값 `n`으로 설정한 다음, 주소 `p`를 반환합니다. 아래 진술에서 중괄호로 감싼 식 `{LibListExec.length` `ks}`는 Rocq 안에서 식 `length` `ks`를 계산하고, 그 결과를 상수 정수로서, 즉 `val_int` `(LibListExec.length` `ks)` 꼴의 값으로서 코드에 삽입합니다.

```coq (links := 37)
Definition val_alloc_hrecord (ks:list field) : val :=
  <{ fun 'v ⇒
       let 'm = {LibListExec.length ks} + 1 in
       let 'p = val_alloc 'm in
       val_set 'p {LibListExec.length ks};
       'p }>.
```

핵심이 되는 보조 결과는 다음과 같습니다. `kvs`가 키-값 쌍의 리스트이고 그 키들이 연속된 필드 이름에 대응한다면, `hfields` `kvs` `p`로 기술되는 필드 리스트는 `hrange` `(List.map` `snd` `kvs)` `(p+1)`로 기술되는 연속된 셀 범위에 해당합니다. 여기서 `hrange`는 {ref "Arrays"}[Arrays]에서 정의한 것입니다.

```coq (links := 38)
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
```

`val_alloc_hrecord` `ks`의 명세는 빈 사전 조건과 `hrecord` `kvs` `p` 꼴의 사후 조건으로 이루어집니다. 여기서 리스트 `kvs`는 `ks`의 필드 이름들을 값 `val_uninit`에 대응시킵니다. 전제 `ks` `=` `nat_seq` `0` `(length` `ks)`는 리스트 `ks`가 0부터 시작하는 연속된 오프셋들을 담고 있는지 확인합니다.

`LibListExec.length`는 Rocq 안에서 (`simpl` 또는 `reflexivity`를 이용해) 계산되는 `LibList.length`의 변형임을 떠올려 봅시다. 마찬가지로 `LibListExec.map`은 `LibList.map`의 계산 가능한 버전입니다.

```coq (links := 39)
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
```

함수 `length`와 `map` 대신 계산 가능한 대응 함수를 쓰면 좋은 점은, `simpl`를 호출했을 때 필드 이름으로 인덱싱된 리스트라는, 정확히 기대한 결과가 나온다는 것입니다. 예를 들어 리스트 셀의 할당은 다음과 같이 명세됩니다.

```coq (links := 40)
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
```

## 초기화를 포함한 레코드 할당의 구현
%%%
tag := "Records-lab468"
number := false
%%%

이제 필드가 정확히 2개인 레코드라는 특수한 경우에 대해 레코드 초기화의 구현을 보여 줍니다. `val_new_hrecord_2` `k₁` `k₂`는 `val` 타입의 Rocq 값을 나타내며, 항의 문법 안에서 두 인자 `x₁`과 `x₂`에 적용할 수 있다는 것을 떠올려 봅시다. 아래 정의는 `val_new_hrecord_2`의 구현을 보여 줍니다. 이 정의에서 중괄호로 감싼 식 `val_alloc_hrecord` `(k₁::k₂::nil)`는 프로그램 항의 구문 안에 끼워 넣은 Rocq 항을 가리킵니다.

```coq (links := 41)
Definition val_new_hrecord_2 (k₁:field) (k₂:field) : val :=
  <{ fun 'x₁ 'x₂ ⇒
       let 'p = {val_alloc_hrecord (k₁::k₂::nil)} () in
       'p`.k₁ := 'x₁;
       'p`.k₂ := 'x₂;
       'p }>.
```

가독성을 높이기 위해, 리스트 셀의 할당과 초기화를 예를 들어 `` `{ `` `head` `:=` `x;` `tail` `:=` `q` `}`처럼 쓸 수 있게 해 주는 표기법을 도입합니다.

```coq (links := 42)
Notation "`{ k₁ := v₁ ; k₂ := v₂ }" :=
  (val_new_hrecord_2 k₁ k₂ v₁ v₂)
  (in custom trm at level 65,
   k₁, k₂ at level 0,
   v₁, v₂ at level 65) : trm_scope_ext.
```

이 연산은 다음과 같이 명세됩니다.

```coq (links := 43)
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
```

이것으로 블록 할당과 포인터 산술을 이용한 레코드 연산 구현의 검증을 마칩니다. `val_new_hrecord_2`를 임의의 인자 개수를 다루도록 일반화하려면 더 기술적인 메타프로그래밍이 필요한데, 이는 이 과정의 범위를 벗어납니다.

## 레코드 접근 연산을 지원하도록 `xapp` 확장하기
%%%
tag := "Records-lab469"
number := false
%%%

이 절에서는 택틱 `xapp`을 일반화하여, `hrecord`로 명세된 레코드의 읽기와 쓰기에 대해 자동으로 추론할 수 있게 합니다. 보조정리 `xapp_get_field_lemma`는 명세 `triple_get_field_hrecord`를 최약 사전 조건 형태로 다시 표현합니다. 이 보조정리의 진술은 `H` `==>` `\∃` `kvs,` `(hrecord` `kvs` `p)` `\*` `(match` `...` `with` `Some` `..` `⇒` `..)` 꼴이며, 여기서 `match` 구문은 사전 조건 `hfields_lookup` `k` `kvs` `=` `Some` `v`를 반영합니다.

```coq (links := 44)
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
```

마찬가지로 보조정리 `xapp_set_field_lemma`는 명세 `triple_set_field_hrecord`를 다시 표현합니다. 가정 `hfields_update` `k` `v` `kvs` `=` `Some` `ks'` 역시 패턴 매칭으로 담아냅니다.

```coq (links := 45)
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
```

그런 다음 `xapp`이 호출하는 훅 `xapp_nosubst_for_records`를, 위의 두 보조정리를 `xsimpl`와 함께 활용하여 구현합니다.

```coq (links := 46)
Ltac xapp_nosubst_for_records tt ::=
  first [ applys xapp_set_field_lemma; xsimpl; simpl; xapp_simpl
        | applys xapp_get_field_lemma; xsimpl; simpl; xapp_simpl ].
```

위 정의는 `LibSepReference`에서 쓰는 정의입니다. 이 정의는 {ref "Basic"}[Basic] 장과 {ref "Repr"}[Repr] 장에서 실제로 사용되었습니다.

```coq
(* 2026-08-24 10:09 *)
```
